;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "d9259bee-0933-3b0f-4273-e49d938eee34")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 869551, a => {
    "use strict";
    var b, c, d, e, f, g = a.i(785517),
        h = a.i(643766),
        i = a.i(203450),
        j = a.i(138726),
        k = a.i(177608),
        l = a.i(796266),
        m = a.i(128252),
        n = a.i(500758),
        o = a.i(79187),
        p = a.i(134731),
        q = a.i(671376),
        r = a.i(692587),
        s = a.i(85057),
        t = a.i(745873),
        u = a.i(117236),
        v = a.i(427149),
        w = a.i(9436);
    let x = () => {
        let {
            ready: a,
            value: b
        } = (0, n.f)(w.t);
        if (a) return b
    };
    var y = a.i(119172);
    let z = "creation-",
        A = {
            [q.f.Place]: "Label.Experiences",
            [q.f.ShareLink]: "Heading.ShareLinks",
            [q.f.TShirt]: "Label.AvatarItems",
            [q.f.Decal]: "Label.DevelopmentItems",
            [q.f.Moments]: "Label.Moments"
        },
        B = "".concat(z).concat(q.f.Decal);

    function C() {
        let a = (0, m.useRouter)(),
            {
                translate: b
            } = (0, o.A)(),
            c = (0, t.W)(),
            d = x(),
            {
                value: e
            } = (0, n.f)(p.E),
            f = (0, r.d)(a.query.groupId),
            g = (0, h.useMemo)(() => u.U.filter(a => a.type !== q.f.AssetPermissionRequests || e).filter(a => v.f.isMenuItemEnabled(a, c, void 0, void 0, d)).map(a => {
                let c = A[a.type];
                return {
                    key: "".concat(z).concat(a.type),
                    label: c ? b(c) : b(a.nameKey),
                    href: (0, y.C)((0, y._)(a.type), f)
                }
            }), [c, f, e, d, b]),
            i = (0, h.useMemo)(() => {
                var b;
                let c = null != (b = (0, y.h)(a.pathname)) ? b : y.R.Experiences;
                return "".concat(z).concat(y.i[c])
            }, [a.pathname]);
        return {
            activeItem: (0, h.useMemo)(() => g.find(a => a.key === i), [i, g]),
            activeKey: i,
            homeHref: (0, y.C)(y.R.Experiences, f),
            isDevelopmentItemsActive: i === B,
            items: g
        }
    }
    let D = () => {
        let {
            translate: a
        } = (0, o.A)(), {
            activeKey: b,
            items: c
        } = C();
        return (0, g.jsx)(s.f, {
            header: a("Heading.Creations"),
            activeKey: b,
            items: c
        })
    };
    var E = a.i(249024),
        F = a.i(307640),
        G = a.i(781510),
        H = a.i(335020);
    let I = () => h.default.createElement("div", {
            className: "flex items-center justify-center shrink-0 width-600"
        }, h.default.createElement("span", {
            className: "text-body-medium content-default"
        }, "/")),
        J = a => {
            let {
                item: b,
                isActive: c
            } = a, {
                label: d,
                href: e,
                leadingIcon: f,
                mediaSrc: g,
                onClick: i
            } = b, j = h.default.createElement("div", {
                className: (0, H.U)("flex items-center gap-small shrink-0 height-600")
            }, f && h.default.createElement(E.f, {
                name: f,
                size: "XSmall",
                className: "content-emphasis"
            }), g && h.default.createElement("div", {
                className: "shrink-0 size-500"
            }, h.default.createElement(G.f, {
                src: g,
                alt: d,
                aspectRatio: "1:1",
                containerClassName: "radius-small clip"
            })), h.default.createElement("span", {
                className: (0, H.U)("text-no-wrap", {
                    "content-emphasis text-title-medium": c,
                    "content-default text-body-medium": !c
                })
            }, d));
            return e && !c ? h.default.createElement("a", {
                href: e,
                onClick: i,
                className: (0, H.U)("flex items-center shrink-0 focus-visible:outline-focus radius-small"),
                style: {
                    textDecoration: "none"
                }
            }, j) : i && !c ? h.default.createElement("button", {
                type: "button",
                onClick: i,
                className: (0, H.U)("flex items-center shrink-0 cursor-pointer padding-none bg-none focus-visible:outline-focus radius-small"),
                style: {
                    border: "none"
                }
            }, j) : h.default.createElement("div", {
                className: "flex items-center shrink-0",
                "aria-current": c ? "page" : void 0
            }, j)
        },
        K = a => {
            let {
                items: b,
                maxItems: c,
                ariaLabel: d,
                expansionAriaLabel: e,
                className: f,
                ...g
            } = a, [i, j] = (0, h.useState)(!1), k = null != c && b.length > c && !i, l = b, m = !1;
            k && (l = [b[0], b[b.length - 1]], m = !0);
            let n = () => {
                j(!0)
            };
            return h.default.createElement("nav", {
                "aria-label": d,
                className: (0, H.U)("flex items-center height-1000", f),
                ...g
            }, h.default.createElement("ol", {
                className: "flex items-center padding-none margin-none gap-none",
                style: {
                    listStyle: "none"
                }
            }, l.map((a, b) => {
                let c = b === l.length - 1;
                return h.default.createElement(h.default.Fragment, {
                    key: a.href || "".concat(a.label, "-").concat(b)
                }, m && 1 === b && h.default.createElement(h.default.Fragment, null, h.default.createElement("li", null, h.default.createElement(F.f, {
                    icon: "icon-filled-three-dots-horizontal",
                    ariaLabel: e,
                    size: "XSmall",
                    variant: "Standard",
                    onClick: n,
                    className: "size-600 min-height-600 max-height-600"
                })), h.default.createElement("li", null, h.default.createElement(I, null))), h.default.createElement("li", null, h.default.createElement(J, {
                    item: a,
                    isActive: c
                })), b < l.length - 1 && h.default.createElement("li", null, h.default.createElement(I, null)))
            })))
        };
    K.displayName = "Breadcrumbs";
    var L = a.i(725509);
    let M = a => {
        let {
            creationsHref: b,
            creationsLabel: c,
            currentLabel: d
        } = a, e = (0, m.useRouter)(), f = (0, L.f)(), i = (0, h.useMemo)(() => [{
            href: b,
            label: c,
            onClick: a => {
                a.altKey || a.ctrlKey || a.metaKey || a.shiftKey || (a.preventDefault(), e.push(b))
            }
        }, {
            label: d
        }], [b, c, d, e]);
        return (0, g.jsx)(K, {
            ariaLabel: f.breadcrumbs,
            className: "max-[600px]:[&_li:not(:first-child)]:[display:none]",
            expansionAriaLabel: f.showHiddenBreadcrumbs,
            items: i
        })
    };
    var N = a.i(376204);
    let O = a => {
            let {
                fallback: b,
                ...c
            } = a, {
                isEnabled: d
            } = (0, N.f)();
            return d ? (0, g.jsx)(M, {
                ...c
            }) : b
        },
        P = () => {
            var a;
            let {
                translate: b
            } = (0, o.A)(), {
                activeItem: c,
                homeHref: d,
                isDevelopmentItemsActive: e
            } = C(), f = b("Heading.Creations"), h = (0, g.jsx)("h1", {
                className: "text-heading-large margin-none",
                children: null != (a = null == c ? void 0 : c.label) ? a : f
            });
            return e && null != c ? (0, g.jsx)(O, {
                creationsHref: d,
                creationsLabel: f,
                currentLabel: c.label,
                fallback: h
            }) : h
        },
        Q = (0, h.createContext)({
            isResolving: !1
        });
    var R = a.i(814975),
        S = a.i(252842),
        T = a.i(533414),
        U = a.i(456810);
    let V = {
            sort: U.K,
            sortOrder: S.f.Desc,
            isArchived: !1,
            isPublishOnly: !1,
            isOnMarketplace: !1
        },
        W = a => {
            let {
                children: b
            } = a, {
                user: c
            } = (0, R.f)(), [d, e] = (0, T.j)("creationSort.".concat(null == c ? void 0 : c.id), V.sort), f = (0, h.useRef)(d), i = (0, h.useMemo)(() => {
                let a = f.current;
                return Object.keys(d).some(b => d[b] !== a[b]) && (f.current = d), f.current
            }, [d]), [j, k] = (0, T.j)("creationSortOrder.".concat(null == c ? void 0 : c.id), V.sortOrder), [l, m] = (0, h.useState)(V.isArchived), [n, o] = (0, h.useState)(!1), [p, q] = (0, h.useState)(V.isPublishOnly), [r, s] = (0, h.useState)(V.isOnMarketplace), t = (0, h.useCallback)(() => {
                e(V.sort), k(V.sortOrder), m(V.isArchived), o(!1), q(V.isPublishOnly), s(V.isOnMarketplace)
            }, [e, k]), u = (0, h.useMemo)(() => ({
                isArchived: l,
                isAgeRestrictedCollaboration: n,
                isOnMarketplace: r,
                isPublicOnly: p,
                resetAllFilters: t,
                setIsArchived: m,
                setIsAgeRestrictedCollaboration: o,
                setIsOnMarketplace: s,
                setIsPublicOnly: q,
                setSort: e,
                setSortOrder: k,
                sort: i,
                sortOrder: j
            }), [l, n, r, p, t, m, o, s, q, e, k, i, j]);
            return (0, g.jsx)(U.U.Provider, {
                value: u,
                children: b
            })
        };
    var X = a.i(637181),
        Y = a.i(593430),
        Z = a.i(37819),
        $ = a.i(865811),
        _ = a.i(870999),
        aa = a.i(714039),
        ab = a.i(71375),
        ac = a.i(780880),
        ad = a.i(881670),
        ae = a.i(927868),
        af = a.i(57798),
        ag = a.i(845592),
        ah = a.i(75325);
    let ai = new Set(null != (d = null == (f = u.U.find(a => "Label.AvatarItems" === a.nameKey)) || null == (e = f.submenuItems) ? void 0 : e.map(a => a.type)) ? d : []);

    function aj(a) {
        return ai.has(a)
    }
    var ak = a.i(215742),
        al = a.i(949599),
        am = a.i(339544),
        an = a.i(643093),
        ao = a.i(130778);
    let ap = a => void 0 === a.lookType ? void 0 : "look:".concat(a.lookType),
        aq = a => (0, ak.T)({
            assetTypeIds: a.assetTypeIds,
            bundleTypeIds: a.bundleTypeIds
        }),
        ar = {
            activeTab: ao.a,
            filterIndex: 0
        };
    var as = a.i(475642),
        at = a.i(211461),
        au = a.i(239328),
        av = a.i(418564);
    let aw = () => {
        let {
            translate: a
        } = (0, o.A)(), {
            value: b
        } = (0, n.f)(au.y), [c, d] = (0, T.j)("hasDismissedTaxonomyAnnouncementBanner", null), e = (0, h.useCallback)(() => d(!0), [d]);
        return c || !b ? null : (0, g.jsx)("div", {
            className: "padding-top-small",
            children: (0, g.jsx)(av.f, {
                allowCloseDialog: !0,
                onDismiss: e,
                linkLabel: a("Label.LearnMore"),
                externalLink: "https://create.roblox.com/docs/marketplace/categories",
                severity: "info",
                alertTitle: a("Heading.TaxonomyAnnouncement"),
                alertDescription: a("Description.TaxonomyAnnouncement")
            })
        })
    };
    var ax = a.i(903351),
        ay = a.i(536382),
        az = a.i(813428),
        aA = a.i(211388);
    let aB = "CreatorHub.MomentsCreations.local",
        aC = a => "".concat(aB, ".").concat(a),
        aD = "".concat(aB, ".__inactive__"),
        aE = "active",
        aF = "pending",
        aG = "draft",
        aH = "removed",
        aI = [aE, aG],
        aJ = [aE, aH, aG],
        aK = a => new Date(a.modifiedAt).getTime(),
        aL = "momentMedia",
        aM = new Map,
        aN = (a, b) => "".concat(a, ":").concat(b),
        aO = (a, b, c) => new Promise((b, c) => {
            if ("u" < typeof indexedDB) return void c(Error("IndexedDB is unavailable"));
            let d = indexedDB.open("".concat("CreatorHub.MomentsVideoMedia", ".").concat(a), 1);
            d.addEventListener("upgradeneeded", () => {
                let a = d.result;
                a.objectStoreNames.contains(aL) || a.createObjectStore(aL, {
                    keyPath: "momentId"
                })
            }), d.addEventListener("success", () => b(d.result)), d.addEventListener("error", () => {
                var a;
                return c(null != (a = d.error) ? a : Error("Failed to open IndexedDB"))
            })
        }).then(a => new Promise((d, e) => {
            let f = c(a.transaction(aL, b).objectStore(aL));
            f.addEventListener("success", () => d(f.result)), f.addEventListener("error", () => {
                var a;
                return e(null != (a = f.error) ? a : Error("IndexedDB request failed"))
            })
        })),
        aP = a => "object" == typeof a && null !== a && "momentId" in a && "string" == typeof a.momentId && "videoBlob" in a && a.videoBlob instanceof Blob && "thumbnailBlob" in a && a.thumbnailBlob instanceof Blob && "updatedAt" in a && "string" == typeof a.updatedAt,
        aQ = (a, b) => {
            let c = aN(a, b),
                d = aM.get(c);
            d && (URL.revokeObjectURL(d.thumbnailUrl), URL.revokeObjectURL(d.videoUrl), aM.delete(c))
        },
        aR = new Set(["QuotaExceededError", "NS_ERROR_DOM_QUOTA_REACHED"]),
        aS = a => !!(a instanceof DOMException && aR.has(a.name)) || a instanceof Error && a.message.toLowerCase().includes("quota"),
        aT = async (a, b) => {
            0 !== b.length && await Promise.all(b.map(async b => {
                aQ(a, b), await aO(a, "readwrite", a => a.delete(b))
            }))
        }, aU = {
            version: "1",
            moments: []
        }, aV = a => "object" == typeof a && null !== a && !Array.isArray(a), aW = a => aV(a) && "1" === a.version && Array.isArray(a.moments) ? a.moments : [], aX = a => "string" == typeof a ? a : void 0, aY = a => "number" == typeof a && Number.isFinite(a) ? a : void 0, aZ = new Set(Object.values(o.v)), a$ = a => aW(a).map(a => (a => {
            var b, c, d, e, f, g;
            let h;
            if (!aV(a)) return null;
            let i = null != (b = aX(a.draftId)) ? b : aX(a.id);
            return null == i || "" === i || a.status !== aG ? null : {
                draftId: i,
                status: aG,
                experienceId: null != (c = aY(a.experienceId)) ? c : 0,
                rootPlaceId: aY(a.rootPlaceId),
                experienceName: null != (d = aX(a.experienceName)) ? d : "",
                description: null != (e = aX(a.description)) ? e : "",
                modifiedAt: null != (f = aX(a.modifiedAt)) ? f : new Date(0).toISOString(),
                assetId: aY(a.assetId),
                thumbnailUrl: aX(a.thumbnailUrl),
                videoUrl: aX(a.videoUrl),
                universeId: aY(a.universeId),
                locale: "string" == typeof(h = g = a.locale) && aZ.has(h) ? g : void 0,
                ..."boolean" == typeof a.hasLocalVideo ? {
                    hasLocalVideo: a.hasLocalVideo
                } : {}
            }
        })(a)).filter(a => null != a), a_ = a => {
            if (!a) return [];
            try {
                let b = JSON.parse(a);
                return a$(b)
            } catch (a) {
                return []
            }
        }, a0 = a => ({
            version: "1",
            moments: a
        }), a1 = () => {
            let {
                user: a
            } = (0, R.f)(), b = null == a ? void 0 : a.id, c = null != b, d = c ? aC(b) : aD, [e, f] = (0, T.j)(d, aU), g = (0, h.useMemo)(() => c ? a$(e) : [], [c, e]);
            (0, h.useEffect)(() => {
                if (!c || null == b) return;
                let a = aW(e).filter(a => aV(a) && a.status !== aG).map(a => {
                    var b, c;
                    return aV(a) && null != (b = null != (c = aX(a.draftId)) ? c : aX(a.id)) ? b : ""
                }).filter(a => "" !== a);
                0 !== a.length && (f(a0(g)), aT(b, a))
            }, [c, g, e, f, b]);
            let i = (0, h.useCallback)((a, e) => {
                    var g, h, i;
                    if (!c || null == b || 0 === a.length) return {
                        moments: [],
                        evictedMediaDraftIds: []
                    };
                    let {
                        moments: j,
                        evictedMediaDraftIds: k
                    } = (i = a_(window.localStorage.getItem(d)), {
                        moments: [...a.map(a => {
                            var b;
                            return {
                                ...a,
                                status: aG,
                                hasLocalVideo: null == (b = a.hasLocalVideo) || b
                            }
                        }), ...i].sort((a, b) => aK(b) - aK(a)),
                        evictedMediaDraftIds: []
                    }), l = ((a, b) => {
                        if (0 === b.length) return [...a];
                        let c = new Set(b);
                        return a.map(a => c.has(a.draftId) ? {
                            ...a,
                            hasLocalVideo: !1
                        } : a)
                    })(j, null != (g = null == e ? void 0 : e.storageEvictedMediaDraftIds) ? g : []), m = [...new Set([...null != (h = null == e ? void 0 : e.storageEvictedMediaDraftIds) ? h : [], ...k])];
                    return f(a0(l)), m.length > 0 && aT(b, m), {
                        moments: l,
                        evictedMediaDraftIds: m
                    }
                }, [c, f, d, b]),
                j = (0, h.useCallback)((a, b) => i([a], b), [i]),
                k = (0, h.useCallback)((a, d) => {
                    if (!c || null == b) return null;
                    let e = ((a, b, c) => {
                        let d = a.findIndex(a => a.draftId === b);
                        if (-1 === d) return null;
                        let e = [...a];
                        return e[d] = {
                            ...e[d],
                            ...c,
                            modifiedAt: new Date().toISOString()
                        }, e
                    })(g, a, d);
                    return e ? (f(a0(e)), e) : null
                }, [c, g, f, b]),
                l = (0, h.useCallback)(a => {
                    if (!c || null == b) return null;
                    let d = -1 === g.findIndex(b => b.draftId === a) ? null : g.filter(b => b.draftId !== a);
                    return d ? (f(a0(d)), aT(b, [a]), d) : null
                }, [c, g, f, b]),
                m = (0, h.useCallback)(a => {
                    if (!c || null == b) return null;
                    let d = ((a, b) => {
                        let c = new Set(b);
                        if (0 === c.size) return null;
                        let d = a.filter(a => !c.has(a.draftId));
                        return d.length === a.length ? null : d
                    })(g, a);
                    if (!d) return null;
                    let e = new Set(a),
                        h = g.filter(a => e.has(a.draftId)).map(a => a.draftId);
                    return f(a0(d)), aT(b, h), d
                }, [c, g, f, b]);
            return {
                moments: g,
                addMoment: j,
                addMoments: i,
                updateMoment: k,
                removeMoment: l,
                removeMoments: m
            }
        };
    var a2 = a.i(228096),
        a3 = a.i(463146),
        a4 = a.i(900496),
        a5 = a.i(60584),
        a6 = a.i(910272),
        a7 = a.i(415858),
        a8 = function(a, b) {
            return (a8 = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, b)
        };

    function a9(a, b) {
        if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

        function c() {
            this.constructor = a
        }
        a8(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
    }

    function ba(a, b, c, d) {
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

    function bb(a, b) {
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

    function bc(a) {
        if (void 0 !== a) return null === a ? null : {
            chunkNum: a.chunkNum,
            eTag: a.eTag
        }
    }

    function bd(a) {
        if (void 0 !== a) return null === a ? null : {
            role: a.role,
            operationId: a.operationId,
            parts: void 0 === a.parts ? void 0 : null === a.parts ? null : a.parts.map(bc)
        }
    }

    function be(a) {
        if (void 0 !== a) return null === a ? null : {
            encryptedCreationContext: a.encryptedCreationContext,
            file: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    contentType: a.contentType,
                    filesizeBytes: a.filesizeBytes,
                    md5Checksum: a.md5Checksum,
                    chunkPlan: a.chunkPlan
                }
            }(a.file),
            displayName: a.displayName,
            description: a.description
        }
    }

    function bf(a) {
        if (void 0 !== a) return null === a ? null : {
            startTime: a.startTime,
            endTime: a.endTime
        }
    }

    function bg(a) {
        if (void 0 !== a) return null === a ? null : {
            position: a.position,
            rotation: a.rotation,
            scale: a.scale,
            text: a.text,
            textOverlayStyle: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    font: a.font,
                    fontColor: a.fontColor,
                    fontSize: a.fontSize,
                    textXAlignment: a.textXAlignment
                }
            }(a.textOverlayStyle),
            zIndex: a.zIndex
        }
    }

    function bh(a) {
        if (void 0 !== a) return null === a ? null : {
            text: a.text,
            voiceId: a.voiceId,
            pitch: a.pitch,
            speed: a.speed,
            startTime: a.startTime
        }
    }

    function bi(a) {
        if (void 0 !== a) return null === a ? null : {
            assetId: a.assetId,
            text: a.text,
            contentDescription: a.contentDescription,
            seekStartTimeSeconds: a.seekStartTimeSeconds,
            seekEndTimeSeconds: a.seekEndTimeSeconds,
            trimStartTimeSeconds: a.trimStartTimeSeconds,
            trimEndTimeSeconds: a.trimEndTimeSeconds
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function bj(a, b) {
        return null == a ? a : {
            assetId: (0, a7.u)(a, "assetId") ? a.assetId : void 0,
            startTime: (0, a7.u)(a, "startTime") ? a.startTime : void 0
        }
    }

    function bk(a) {
        var b;
        return null == (b = a) ? b : {
            position: (0, a7.u)(b, "position") ? b.position : void 0,
            rotation: (0, a7.u)(b, "rotation") ? b.rotation : void 0,
            stickerSize: (0, a7.u)(b, "stickerSize") ? b.stickerSize : void 0,
            scale: (0, a7.u)(b, "scale") ? b.scale : void 0,
            stickerURI: (0, a7.u)(b, "stickerURI") ? b.stickerURI : void 0,
            zIndex: (0, a7.u)(b, "zIndex") ? b.zIndex : void 0
        }
    }

    function bl(a) {
        if (void 0 !== a) return null === a ? null : {
            position: a.position,
            rotation: a.rotation,
            stickerSize: a.stickerSize,
            scale: a.scale,
            stickerURI: a.stickerURI,
            zIndex: a.zIndex
        }
    }

    function bm(a) {
        var b, c;
        return null == (b = a) ? b : {
            position: (0, a7.u)(b, "position") ? b.position : void 0,
            rotation: (0, a7.u)(b, "rotation") ? b.rotation : void 0,
            scale: (0, a7.u)(b, "scale") ? b.scale : void 0,
            text: (0, a7.u)(b, "text") ? b.text : void 0,
            textOverlayStyle: (0, a7.u)(b, "textOverlayStyle") ? null == (c = b.textOverlayStyle) ? c : {
                font: (0, a7.u)(c, "font") ? c.font : void 0,
                fontColor: (0, a7.u)(c, "fontColor") ? c.fontColor : void 0,
                fontSize: (0, a7.u)(c, "fontSize") ? c.fontSize : void 0,
                textXAlignment: (0, a7.u)(c, "textXAlignment") ? c.textXAlignment : void 0
            } : void 0,
            zIndex: (0, a7.u)(b, "zIndex") ? b.zIndex : void 0
        }
    }

    function bn(a) {
        if (void 0 !== a) return null === a ? null : {
            position: a.position,
            rotation: a.rotation,
            scale: a.scale,
            text: a.text,
            textOverlayStyle: function(a) {
                if (void 0 !== a) return null === a ? null : {
                    font: a.font,
                    fontColor: a.fontColor,
                    fontSize: a.fontSize,
                    textXAlignment: a.textXAlignment
                }
            }(a.textOverlayStyle),
            zIndex: a.zIndex
        }
    }

    function bo(a) {
        var b;
        return null == (b = a) ? b : {
            assetId: (0, a7.u)(b, "assetId") ? b.assetId : void 0,
            startTime: (0, a7.u)(b, "startTime") ? b.startTime : void 0,
            assetAccessContext: (0, a7.u)(b, "assetAccessContext") ? b.assetAccessContext : void 0
        }
    }

    function bp(a) {
        if (void 0 !== a) return null === a ? null : {
            assetId: a.assetId,
            startTime: a.startTime,
            assetAccessContext: a.assetAccessContext
        }
    }

    function bq(a) {
        var b;
        return null == (b = a) ? b : {
            httpVerb: (0, a7.u)(b, "httpVerb") ? b.httpVerb : void 0,
            url: (0, a7.u)(b, "url") ? b.url : void 0,
            chunkNum: (0, a7.u)(b, "chunkNum") ? b.chunkNum : void 0,
            contentStart: (0, a7.u)(b, "contentStart") ? b.contentStart : void 0,
            contentLength: (0, a7.u)(b, "contentLength") ? b.contentLength : void 0,
            expirationTimeMs: (0, a7.u)(b, "expirationTimeMs") ? b.expirationTimeMs : void 0
        }
    }

    function br(a) {
        var b;
        return null == (b = a) ? b : {
            role: (0, a7.u)(b, "role") ? b.role : void 0,
            operationId: (0, a7.u)(b, "operationId") ? b.operationId : void 0,
            operationPath: (0, a7.u)(b, "operationPath") ? b.operationPath : void 0,
            uploadUrls: (0, a7.u)(b, "uploadUrls") ? null === b.uploadUrls ? null : b.uploadUrls.map(bq) : void 0
        }
    }

    function bs(a, b) {
        var c, d, e;
        return null == a ? a : {
            assetId: (0, a7.u)(a, "assetId") ? a.assetId : void 0,
            assetAccessContext: (0, a7.u)(a, "assetAccessContext") ? a.assetAccessContext : void 0,
            assetTotalDuration: (0, a7.u)(a, "assetTotalDuration") ? a.assetTotalDuration : void 0,
            caption: (0, a7.u)(a, "caption") ? a.caption : void 0,
            videoContentLanguage: (0, a7.u)(a, "videoContentLanguage") ? a.videoContentLanguage : void 0,
            partnerUploadType: (0, a7.u)(a, "partnerUploadType") ? a.partnerUploadType : void 0,
            captureType: (0, a7.u)(a, "captureType") ? a.captureType : void 0,
            editsType: (0, a7.u)(a, "editsType") ? a.editsType : void 0,
            videoCaptureEdits: (0, a7.u)(a, "videoCaptureEdits") ? null == (c = a.videoCaptureEdits) ? c : {
                trim: (0, a7.u)(c, "trim") ? null == (d = c.trim) ? d : {
                    startTime: (0, a7.u)(d, "startTime") ? d.startTime : void 0,
                    endTime: (0, a7.u)(d, "endTime") ? d.endTime : void 0
                } : void 0,
                music: (0, a7.u)(c, "music") ? bj(c.music) : void 0,
                textOverlays: (0, a7.u)(c, "textOverlays") ? null === c.textOverlays ? null : c.textOverlays.map(bm) : void 0,
                stickerOverlays: (0, a7.u)(c, "stickerOverlays") ? null === c.stickerOverlays ? null : c.stickerOverlays.map(bk) : void 0,
                ttsAudios: (0, a7.u)(c, "ttsAudios") ? null === c.ttsAudios ? null : c.ttsAudios.map(bo) : void 0
            } : void 0,
            screenshotCaptureEdits: (0, a7.u)(a, "screenshotCaptureEdits") ? null == (e = a.screenshotCaptureEdits) ? e : {
                music: (0, a7.u)(e, "music") ? bj(e.music) : void 0,
                textOverlays: (0, a7.u)(e, "textOverlays") ? null === e.textOverlays ? null : e.textOverlays.map(bm) : void 0,
                ttsAudios: (0, a7.u)(e, "ttsAudios") ? null === e.ttsAudios ? null : e.ttsAudios.map(bo) : void 0
            } : void 0
        }
    }

    function bt(a, b) {
        var c;
        return null == a ? a : {
            status: (0, a7.u)(a, "status") ? a.status : void 0,
            result: (0, a7.u)(a, "result") ? null == (c = a.result) ? c : {
                assetId: (0, a7.u)(c, "assetId") ? c.assetId : void 0,
                isApproved: (0, a7.u)(c, "isApproved") ? c.isApproved : void 0,
                operationError: (0, a7.u)(c, "operationError") ? c.operationError : void 0
            } : void 0
        }
    }

    function bu(a) {
        var b;
        return null == (b = a) ? b : {
            role: (0, a7.u)(b, "role") ? b.role : void 0,
            operationId: (0, a7.u)(b, "operationId") ? b.operationId : void 0,
            operationPath: (0, a7.u)(b, "operationPath") ? b.operationPath : void 0,
            done: (0, a7.u)(b, "done") ? b.done : void 0
        }
    }

    function bv(a, b) {
        return null == a ? a : {
            generationToken: (0, a7.u)(a, "generationToken") ? a.generationToken : void 0
        }
    }

    function bw(a, b) {
        return null == a ? a : {
            count: (0, a7.u)(a, "count") ? a.count : void 0,
            countIsCapped: (0, a7.u)(a, "countIsCapped") ? a.countIsCapped : void 0,
            creatorEnabled: (0, a7.u)(a, "creatorEnabled") ? a.creatorEnabled : void 0,
            viewerCanRead: (0, a7.u)(a, "viewerCanRead") ? a.viewerCanRead : void 0,
            viewerCanWrite: (0, a7.u)(a, "viewerCanWrite") ? a.viewerCanWrite : void 0
        }
    }

    function bx(a, b) {
        return null == a ? a : {
            type: (0, a7.u)(a, "type") ? a.type : void 0,
            id: (0, a7.u)(a, "id") ? a.id : void 0
        }
    }

    function by(a, b) {
        return null == a ? a : {
            counts: (0, a7.u)(a, "counts") ? a.counts : void 0,
            userReaction: (0, a7.u)(a, "userReaction") ? a.userReaction : void 0
        }
    }

    function bz(a, b) {
        return null == a ? a : {
            shareCount: (0, a7.u)(a, "shareCount") ? a.shareCount : void 0
        }
    }

    function bA(a, b) {
        var c;
        return null == a ? a : {
            type: (0, a7.u)(a, "type") ? a.type : void 0,
            experienceCta: (0, a7.u)(a, "experienceCta") ? null == (c = a.experienceCta) ? c : {
                experienceId: (0, a7.u)(c, "experienceId") ? c.experienceId : void 0,
                placeId: (0, a7.u)(c, "placeId") ? c.placeId : void 0
            } : void 0
        }
    }

    function bB(a) {
        var b;
        return null == (b = a) ? b : {
            feedSessionId: (0, a7.u)(b, "feedSessionId") ? b.feedSessionId : void 0,
            entityId: (0, a7.u)(b, "entityId") ? b.entityId : void 0,
            entityType: (0, a7.u)(b, "entityType") ? b.entityType : void 0,
            id: (0, a7.u)(b, "id") ? b.id : void 0,
            feedItemId: (0, a7.u)(b, "feedItemId") ? b.feedItemId : void 0,
            channelId: (0, a7.u)(b, "channelId") ? b.channelId : void 0,
            type: (0, a7.u)(b, "type") ? b.type : void 0,
            captionedAssetMoment: (0, a7.u)(b, "captionedAssetMoment") ? bs(b.captionedAssetMoment) : void 0,
            primaryCta: (0, a7.u)(b, "primaryCta") ? bA(b.primaryCta) : void 0,
            owner: (0, a7.u)(b, "owner") ? bx(b.owner) : void 0,
            visibilityStatus: (0, a7.u)(b, "visibilityStatus") ? b.visibilityStatus : void 0,
            reactions: (0, a7.u)(b, "reactions") ? by(b.reactions) : void 0,
            comments: (0, a7.u)(b, "comments") ? bw(b.comments) : void 0,
            stats: (0, a7.u)(b, "stats") ? bz(b.stats) : void 0
        }
    }

    function bC(a, b) {
        return null == a ? a : {
            feedItems: (0, a7.u)(a, "feedItems") ? a.feedItems : void 0,
            loaded: (0, a7.u)(a, "loaded") ? a.loaded : void 0,
            failed: (0, a7.u)(a, "failed") ? a.failed : void 0,
            moderated: (0, a7.u)(a, "moderated") ? a.moderated : void 0
        }
    }

    function bD(a, b) {
        return null == a ? a : {
            items: (0, a7.u)(a, "items") ? null === a.items ? null : a.items.map(bB) : void 0,
            paginationContext: (0, a7.u)(a, "paginationContext") ? a.paginationContext : void 0,
            metadata: (0, a7.u)(a, "metadata") ? bC(a.metadata) : void 0
        }
    }

    function bE(a) {
        var b;
        return null == (b = a) ? b : {
            id: (0, a7.u)(b, "id") ? b.id : void 0,
            feedItemId: (0, a7.u)(b, "feedItemId") ? b.feedItemId : void 0,
            channelId: (0, a7.u)(b, "channelId") ? b.channelId : void 0,
            type: (0, a7.u)(b, "type") ? b.type : void 0,
            captionedAssetMoment: (0, a7.u)(b, "captionedAssetMoment") ? bs(b.captionedAssetMoment) : void 0,
            primaryCta: (0, a7.u)(b, "primaryCta") ? bA(b.primaryCta) : void 0,
            owner: (0, a7.u)(b, "owner") ? bx(b.owner) : void 0,
            visibilityStatus: (0, a7.u)(b, "visibilityStatus") ? b.visibilityStatus : void 0,
            reactions: (0, a7.u)(b, "reactions") ? by(b.reactions) : void 0,
            comments: (0, a7.u)(b, "comments") ? bw(b.comments) : void 0,
            stats: (0, a7.u)(b, "stats") ? bz(b.stats) : void 0
        }
    }

    function bF(a) {
        var b;
        return null == (b = a) ? b : {
            startSeconds: (0, a7.u)(b, "startSeconds") ? b.startSeconds : void 0,
            endSeconds: (0, a7.u)(b, "endSeconds") ? b.endSeconds : void 0,
            text: (0, a7.u)(b, "text") ? b.text : void 0
        }
    }

    function bG(a, b) {
        return null == a ? a : {
            signingAlgorithmVersion: (0, a7.u)(a, "signingAlgorithmVersion") ? a.signingAlgorithmVersion : void 0,
            signature: (0, a7.u)(a, "signature") ? a.signature : void 0
        }
    }
    var bH = a7._;

    function bI() {
        return null !== bH && bH.apply(this, arguments) || this
    }
    a9(bI, bH), bI.prototype.backfillTriggerB1Raw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/internal/v1/backfill/trigger-b1",
                            schemaPath: "/internal/v1/backfill/trigger-b1",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    momentId: a.momentId,
                                    creatorId: a.creatorId
                                }
                            }(a.backfillTriggerB1Request)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bI.prototype.backfillTriggerB1 = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.backfillTriggerB1Raw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    };
    var bJ = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return a9(b, a), b.prototype.contentCapturesBatchCheckExperienceUploadabilityRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.contentType && (c.contentType = a.contentType), void 0 !== a.experienceIds && (c.experienceIds = a.experienceIds), void 0 !== a.allowExternalExperiences && (c.allowExternalExperiences = a.allowExternalExperiences), d = {}, [4, this.request({
                                    path: "/v1/batch-check-experience-uploadability",
                                    schemaPath: "/v1/batch-check-experience-uploadability",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.contentCapturesBatchCheckExperienceUploadability = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesBatchCheckExperienceUploadabilityRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckMomentsEligibilityRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.experienceId && (c.experienceId = a.experienceId), void 0 !== a.contentType && (c.contentType = a.contentType), d = {}, [4, this.request({
                                    path: "/v1/check-moments-eligibility",
                                    schemaPath: "/v1/check-moments-eligibility",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return null == a ? a : {
                                        isEligible: (0, a7.u)(a, "isEligible") ? a.isEligible : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckMomentsEligibility = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesCheckMomentsEligibilityRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckUploadStatusRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.token && (c.token = a.token), d = {}, [4, this.request({
                                    path: "/v1/check-upload-status",
                                    schemaPath: "/v1/check-upload-status",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bt(a)
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckUploadStatus = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesCheckUploadStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckUploadStatusRccRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.token && (c.token = a.token), d = {}, [4, this.request({
                                    path: "/v1/check-upload-status-rcc",
                                    schemaPath: "/v1/check-upload-status-rcc",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bt(a)
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesCheckUploadStatusRcc = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesCheckUploadStatusRccRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesCreateInfluencerMomentFromVideoRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return bb(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return c = {}, d = {}, e = (0, a7.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, a.files && a.files.forEach(function(a) {
                                    e.append("files", a)
                                }), void 0 !== a.name && e.append("name", a.name), void 0 !== a.description && e.append("description", a.description), void 0 !== a.universeId && e.append("universeId", a.universeId), void 0 !== a.momentPublishData && e.append("momentPublishData", a.momentPublishData), void 0 !== a.videoContentLanguage && e.append("videoContentLanguage", a.videoContentLanguage), [4, this.request({
                                    path: "/v1/create-influencer-moment-from-video",
                                    schemaPath: "/v1/create-influencer-moment-from-video",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new a7.H(f, function(a) {
                                    return null == a ? a : {
                                        operationId: (0, a7.u)(a, "operationId") ? a.operationId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesCreateInfluencerMomentFromVideo = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesCreateInfluencerMomentFromVideoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesGrantExperiencePermissionsRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/grant-experience-permissions",
                                    schemaPath: "/v1/grant-experience-permissions",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assetId: a.assetId,
                                            universeId: a.universeId
                                        }
                                    }(a.contentCapturesGrantExperiencePermissionsRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.contentCapturesGrantExperiencePermissions = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesGrantExperiencePermissionsRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.contentCapturesSignContentAndMetadataRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/sign-content-and-metadata",
                                    schemaPath: "/v1/sign-content-and-metadata",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            userId: a.userId,
                                            content: a.content,
                                            universeId: a.universeId,
                                            placeId: a.placeId,
                                            audioAssetIds: a.audioAssetIds
                                        }
                                    }(a.contentCapturesSignContentAndMetadataRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bG(a)
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesSignContentAndMetadata = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesSignContentAndMetadataRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesSignFileAndMetadataInternalRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return bb(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return c = {}, d = {}, e = (0, a7.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, a.files && a.files.forEach(function(a) {
                                    e.append("files", a)
                                }), void 0 !== a.userId && e.append("userId", a.userId), void 0 !== a.universeId && e.append("universeId", a.universeId), void 0 !== a.placeId && e.append("placeId", a.placeId), void 0 !== a.audioAssetIds && e.append("audioAssetIds", a.audioAssetIds), [4, this.request({
                                    path: "/v1/sign-file-and-metadata-internal",
                                    schemaPath: "/v1/sign-file-and-metadata-internal",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new a7.H(f, function(a) {
                                    return bG(a)
                                })]
                        }
                    })
                })
            }, b.prototype.contentCapturesSignFileAndMetadataInternal = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesSignFileAndMetadataInternalRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.contentCapturesUploadCaptureWithAssetRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/upload-capture-with-asset",
                                    schemaPath: "/v1/upload-capture-with-asset",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            assetId: a.assetId,
                                            operationId: a.operationId,
                                            momentPublishData: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    momentId: a.momentId,
                                                    metadata: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            assetTotalDuration: a.assetTotalDuration,
                                                            captureType: a.captureType,
                                                            description: a.description,
                                                            universeId: a.universeId,
                                                            placeId: a.placeId,
                                                            videoContentLanguage: a.videoContentLanguage,
                                                            edits: function(a) {
                                                                if (void 0 !== a) return null === a ? null : {
                                                                    music: function(a) {
                                                                        if (void 0 !== a) return null === a ? null : {
                                                                            assetId: a.assetId,
                                                                            startTime: a.startTime
                                                                        }
                                                                    }(a.music),
                                                                    trim: function(a) {
                                                                        if (void 0 !== a) return null === a ? null : {
                                                                            startTime: a.startTime,
                                                                            endTime: a.endTime
                                                                        }
                                                                    }(a.trim),
                                                                    textOverlays: void 0 === a.textOverlays ? void 0 : null === a.textOverlays ? null : a.textOverlays.map(bn),
                                                                    stickerOverlays: void 0 === a.stickerOverlays ? void 0 : null === a.stickerOverlays ? null : a.stickerOverlays.map(bl),
                                                                    ttsAudios: void 0 === a.ttsAudios ? void 0 : null === a.ttsAudios ? null : a.ttsAudios.map(bp)
                                                                }
                                                            }(a.edits)
                                                        }
                                                    }(a.metadata),
                                                    feedRegistrationInfo: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            attributes: void 0 === a.attributes ? void 0 : null === a.attributes ? null : a.attributes.map(bi),
                                                            contentType: a.contentType,
                                                            customTags: a.customTags,
                                                            duration: a.duration
                                                        }
                                                    }(a.feedRegistrationInfo)
                                                }
                                            }(a.momentPublishData)
                                        }
                                    }(a.contentCapturesUploadCaptureWithAssetRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.contentCapturesUploadCaptureWithAsset = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.contentCapturesUploadCaptureWithAssetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b
        }(a7._),
        bK = (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            a9(b, a), b.prototype.moderationApplyModerationDecisionRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/moderate/decision",
                                    schemaPath: "/v1/moderate/decision",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            decision_id: a.decisionId,
                                            content: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    id: a.id,
                                                    user_id: a.userId
                                                }
                                            }(a.content)
                                        }
                                    }(a.moderationApplyModerationDecisionRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.moderationApplyModerationDecision = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.moderationApplyModerationDecisionRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.moderationReportMomentRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.momentId || void 0 === a.momentId) throw new a7.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling moderationReportMoment.");
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/moderate/report/{momentId}".replace("{".concat("momentId", "}"), encodeURIComponent(String(a.momentId))),
                                    schemaPath: "/v1/moderate/report/{momentId}",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            momentId: a.momentId,
                                            feedItemId: a.feedItemId,
                                            reportType: a.reportType
                                        }
                                    }(a.moderationReportMomentRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.moderationReportMoment = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.moderationReportMomentRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }
        }(a7._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            a9(b, a), b.prototype.momentTextGenerationCreateMomentVideoUploadUrlRaw = function(a) {
                return ba(this, void 0, void 0, function() {
                    var b, c, d;
                    return bb(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v1/create-moment-video-upload-url",
                                    schemaPath: "/v1/create-moment-video-upload-url",
                                    method: "POST",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new a7.H(d, function(a) {
                                    return null == a ? a : {
                                        uploadUrl: (0, a7.u)(a, "uploadUrl") ? a.uploadUrl : void 0,
                                        videoObjectKey: (0, a7.u)(a, "videoObjectKey") ? a.videoObjectKey : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationCreateMomentVideoUploadUrl = function(a) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.momentTextGenerationCreateMomentVideoUploadUrlRaw(a)];
                            case 1:
                                return [4, b.sent().value()];
                            case 2:
                                return [2, b.sent()]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGenerateMomentTextRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/generate-moment-text",
                                    schemaPath: "/v1/generate-moment-text",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            operationId: a.operationId,
                                            assetId: a.assetId,
                                            universeId: a.universeId,
                                            placeId: a.placeId,
                                            videoObjectKey: a.videoObjectKey,
                                            tone: a.tone,
                                            generateSegments: a.generateSegments,
                                            testOverrideText: a.testOverrideText
                                        }
                                    }(a.momentTextGenerationGenerateMomentTextRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bv(a)
                                })]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGenerateMomentText = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentTextGenerationGenerateMomentTextRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGenerateMomentTextWithVideoRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.captureType && (c.captureType = a.captureType), d = {}, [4, this.request({
                                    path: "/v1/generate-moment-text-with-video",
                                    schemaPath: "/v1/generate-moment-text-with-video",
                                    method: "POST",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bv(a)
                                })]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGenerateMomentTextWithVideo = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentTextGenerationGenerateMomentTextWithVideoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGetMomentTextGenerationStatusRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.token && (c.token = a.token), d = {}, [4, this.request({
                                    path: "/v1/moment-text-generation-status",
                                    schemaPath: "/v1/moment-text-generation-status",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        status: (0, a7.u)(a, "status") ? a.status : void 0,
                                        result: (0, a7.u)(a, "result") ? null == (b = a.result) ? b : {
                                            summary: (0, a7.u)(b, "summary") ? b.summary : void 0,
                                            description: (0, a7.u)(b, "description") ? b.description : void 0,
                                            error: (0, a7.u)(b, "error") ? b.error : void 0,
                                            segments: (0, a7.u)(b, "segments") ? null === b.segments ? null : b.segments.map(bF) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationGetMomentTextGenerationStatus = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentTextGenerationGetMomentTextGenerationStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationSubmitMomentGeneratedTextFeedbackRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/moment-generated-text-feedback",
                                    schemaPath: "/v1/moment-generated-text-feedback",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            generationToken: a.generationToken,
                                            reason: a.reason
                                        }
                                    }(a.momentTextGenerationSubmitMomentGeneratedTextFeedbackRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.momentTextGenerationSubmitMomentGeneratedTextFeedback = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentTextGenerationSubmitMomentGeneratedTextFeedbackRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }
        }(a7._), function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return a9(b, a), b.prototype.momentsCleanUserDataRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/clean-user-data",
                                    schemaPath: "/v2/moments/clean-user-data",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            NotificationId: a.notificationId,
                                            EventType: a.eventType,
                                            EventTime: void 0 === a.eventTime ? void 0 : a.eventTime.toISOString(),
                                            EventPayload: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    UserId: a.userId,
                                                    GameIds: a.gameIds
                                                }
                                            }(a.eventPayload)
                                        }
                                    }(a.momentsCleanUserDataRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        notificationId: (0, a7.u)(a, "NotificationId") ? a.NotificationId : void 0,
                                        eventType: (0, a7.u)(a, "EventType") ? a.EventType : void 0,
                                        eventTime: (0, a7.u)(a, "EventTime") ? new Date(a.EventTime) : void 0,
                                        eventPayload: (0, a7.u)(a, "EventPayload") ? null == (b = a.EventPayload) ? b : {
                                            userId: (0, a7.u)(b, "UserId") ? b.UserId : void 0,
                                            gameIds: (0, a7.u)(b, "GameIds") ? b.GameIds : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.momentsCleanUserData = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsCleanUserDataRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentsDeleteMomentRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.momentId || void 0 === a.momentId) throw new a7.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling momentsDeleteMoment.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/moments/{momentId}".replace("{".concat("momentId", "}"), encodeURIComponent(String(a.momentId))),
                                    schemaPath: "/v2/moments/{momentId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.momentsDeleteMoment = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.momentsDeleteMomentByFeedItemRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.feedItemId || void 0 === a.feedItemId) throw new a7.w("feedItemId", "Required parameter requestParameters.feedItemId was null or undefined when calling momentsDeleteMomentByFeedItem.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v2/moments/by-feed-item/{feedItemId}".replace("{".concat("feedItemId", "}"), encodeURIComponent(String(a.feedItemId))),
                                    schemaPath: "/v2/moments/by-feed-item/{feedItemId}",
                                    method: "DELETE",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.momentsDeleteMomentByFeedItem = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentByFeedItemRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.momentsGetMomentRecommendationsRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.paginationContext && (c.PaginationContext = a.paginationContext), void 0 !== a.locationId && (c.LocationId = a.locationId), void 0 !== a.count && (c.Count = a.count), void 0 !== a.signals && (c.Signals = a.signals), d = {}, [4, this.request({
                                    path: "/v2/moments/get-moment-recommendations",
                                    schemaPath: "/v2/moments/get-moment-recommendations",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bD(a)
                                })]
                        }
                    })
                })
            }, b.prototype.momentsGetMomentRecommendations = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsGetMomentRecommendationsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentsGetMomentsRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, a.ids && (c.Ids = a.ids), void 0 !== a.type && (c.type = a.type), d = {}, [4, this.request({
                                    path: "/v2/moments/get-moments",
                                    schemaPath: "/v2/moments/get-moments",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return null == a ? a : {
                                        items: (0, a7.u)(a, "items") ? null === a.items ? null : a.items.map(bE) : void 0,
                                        failedMomentIds: (0, a7.u)(a, "failedMomentIds") ? a.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, a7.u)(a, "moderatedMomentIds") ? a.moderatedMomentIds : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.momentsGetMoments = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsGetMomentsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentsGetUsersMomentsRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.targetUserId && (c.TargetUserId = a.targetUserId), void 0 !== a.paginationContext && (c.PaginationContext = a.paginationContext), void 0 !== a.count && (c.Count = a.count), a.filterBy && (c.FilterBy = a.filterBy), d = {}, [4, this.request({
                                    path: "/v2/moments/get-users-moments",
                                    schemaPath: "/v2/moments/get-users-moments",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return null == a ? a : {
                                        items: (0, a7.u)(a, "items") ? null === a.items ? null : a.items.map(bE) : void 0,
                                        failedMomentIds: (0, a7.u)(a, "failedMomentIds") ? a.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, a7.u)(a, "moderatedMomentIds") ? a.moderatedMomentIds : void 0,
                                        paginationContext: (0, a7.u)(a, "paginationContext") ? a.paginationContext : void 0,
                                        metadata: (0, a7.u)(a, "metadata") ? bC(a.metadata) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.momentsGetUsersMoments = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsGetUsersMomentsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentsReactToFeedItemRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/react-to-feed-item",
                                    schemaPath: "/v2/moments/react-to-feed-item",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            feedItemId: a.feedItemId,
                                            entityType: a.entityType,
                                            entityId: a.entityId,
                                            reactionType: a.reactionType,
                                            feedSessionId: a.feedSessionId
                                        }
                                    }(a.momentsReactToFeedItemRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.momentsReactToFeedItem = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.momentsReactToFeedItemV2Raw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/react-to-feed-item-v2",
                                    schemaPath: "/v2/moments/react-to-feed-item-v2",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            feedItemId: a.feedItemId,
                                            reactionType: a.reactionType,
                                            emoteId: a.emoteId,
                                            feedSessionId: a.feedSessionId
                                        }
                                    }(a.momentsReactToFeedItemV2Request)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.V(e)]
                        }
                    })
                })
            }, b.prototype.momentsReactToFeedItemV2 = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemV2Raw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.momentsSearchMomentsRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, void 0 !== a.q && (c.q = a.q), void 0 !== a.paginationContext && (c.paginationContext = a.paginationContext), void 0 !== a.locationId && (c.locationId = a.locationId), void 0 !== a.count && (c.count = a.count), d = {}, [4, this.request({
                                    path: "/v2/moments/search-moments",
                                    schemaPath: "/v2/moments/search-moments",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return bD(a)
                                })]
                        }
                    })
                })
            }, b.prototype.momentsSearchMoments = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.momentsSearchMomentsRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.momentsTestSuppressOwnedFeedItemsRaw = function(a) {
                return ba(this, void 0, void 0, function() {
                    var b, c, d;
                    return bb(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return b = {}, c = {}, [4, this.request({
                                    path: "/v2/moments/test/suppress-owned-feed-items",
                                    schemaPath: "/v2/moments/test/suppress-owned-feed-items",
                                    method: "POST",
                                    headers: c,
                                    query: b
                                }, a)];
                            case 1:
                                return d = e.sent(), [2, new a7.V(d)]
                        }
                    })
                })
            }, b.prototype.momentsTestSuppressOwnedFeedItems = function(a) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.momentsTestSuppressOwnedFeedItemsRaw(a)];
                            case 1:
                                return b.sent(), [2]
                        }
                    })
                })
            }, b
        }(a7._)),
        bL = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return a9(b, a), b.prototype.postsCompletePostRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/complete-post",
                                    schemaPath: "/v1/complete-post",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            uploads: void 0 === a.uploads ? void 0 : null === a.uploads ? null : a.uploads.map(bd)
                                        }
                                    }(a.postsCompletePostRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return null == a ? a : {
                                        uploads: (0, a7.u)(a, "uploads") ? null === a.uploads ? null : a.uploads.map(bu) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.postsCompletePost = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.postsCompletePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.postsCreatePostRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/create-post",
                                    schemaPath: "/v1/create-post",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: function(a) {
                                        if (void 0 !== a) return null === a ? null : {
                                            common: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    commentsEnabled: a.commentsEnabled,
                                                    caption: a.caption,
                                                    primaryCta: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            experience: function(a) {
                                                                if (void 0 !== a) return null === a ? null : {
                                                                    universeId: a.universeId,
                                                                    placeId: a.placeId
                                                                }
                                                            }(a.experience)
                                                        }
                                                    }(a.primaryCta),
                                                    music: function(a) {
                                                        if (void 0 !== a) return null === a ? null : {
                                                            assetId: a.assetId,
                                                            startTime: a.startTime
                                                        }
                                                    }(a.music),
                                                    textOverlays: void 0 === a.textOverlays ? void 0 : null === a.textOverlays ? null : a.textOverlays.map(bg),
                                                    textToSpeech: void 0 === a.textToSpeech ? void 0 : null === a.textToSpeech ? null : a.textToSpeech.map(bh),
                                                    contentLanguage: a.contentLanguage
                                                }
                                            }(a.common),
                                            videoPost: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    video: be(a.video),
                                                    durationSeconds: a.durationSeconds,
                                                    trim: bf(a.trim)
                                                }
                                            }(a.videoPost),
                                            screenshotPost: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    screenshot: be(a.screenshot),
                                                    widthPixels: a.widthPixels,
                                                    heightPixels: a.heightPixels
                                                }
                                            }(a.screenshotPost),
                                            influencerVideoPost: function(a) {
                                                if (void 0 !== a) return null === a ? null : {
                                                    video: be(a.video),
                                                    durationSeconds: a.durationSeconds,
                                                    trim: bf(a.trim)
                                                }
                                            }(a.influencerVideoPost)
                                        }
                                    }(a.postsCreatePostRequest)
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        post: (0, a7.u)(a, "post") ? null == (b = a.post) ? b : {
                                            operationId: (0, a7.u)(b, "operationId") ? b.operationId : void 0
                                        } : void 0,
                                        uploads: (0, a7.u)(a, "uploads") ? null === a.uploads ? null : a.uploads.map(br) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.postsCreatePost = function() {
                return ba(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.postsCreatePostRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.postsGetPostOperationStatusRaw = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    var c, d, e;
                    return bb(this, function(f) {
                        switch (f.label) {
                            case 0:
                                if (null === a.operationId || void 0 === a.operationId) throw new a7.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling postsGetPostOperationStatus.");
                                return c = {}, d = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}".replace("{".concat("operationId", "}"), encodeURIComponent(String(a.operationId))),
                                    schemaPath: "/v1/operations/{operationId}",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new a7.H(e, function(a) {
                                    return null == a ? a : {
                                        path: (0, a7.u)(a, "path") ? a.path : void 0,
                                        done: (0, a7.u)(a, "done") ? a.done : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.postsGetPostOperationStatus = function(a, b) {
                return ba(this, void 0, void 0, function() {
                    return bb(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.postsGetPostOperationStatusRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(a7._),
        bM = a7._;

    function bN() {
        return null !== bM && bM.apply(this, arguments) || this
    }
    a9(bN, bM), bN.prototype.testSeedCreatePostAssetRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/create-post-asset",
                            schemaPath: "/v2/moments/test/create-post-asset",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    videoAssetId: a.videoAssetId,
                                    imageAssetId: a.imageAssetId,
                                    musicAssetId: a.musicAssetId,
                                    caption: a.caption,
                                    origin: a.origin,
                                    durationSeconds: a.durationSeconds,
                                    creatorUserId: a.creatorUserId,
                                    experienceUniverseId: a.experienceUniverseId,
                                    experiencePlaceId: a.experiencePlaceId
                                }
                            }(a.testSeedCreatePostAssetRequest)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedCreatePostAsset = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedCreatePostAssetRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedInspectPostRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, void 0 !== a.id && (c.id = a.id), void 0 !== a.type && (c.type = a.type), d = {}, [4, this.request({
                            path: "/v2/moments/test/inspect-post",
                            schemaPath: "/v2/moments/test/inspect-post",
                            method: "GET",
                            headers: d,
                            query: c
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedInspectPost = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedInspectPostRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedListUserMomentsRaw = function(a) {
        return ba(this, void 0, void 0, function() {
            var b, c, d;
            return bb(this, function(e) {
                switch (e.label) {
                    case 0:
                        return b = {}, c = {}, [4, this.request({
                            path: "/v2/moments/test/list-user-moments",
                            schemaPath: "/v2/moments/test/list-user-moments",
                            method: "GET",
                            headers: c,
                            query: b
                        }, a)];
                    case 1:
                        return d = e.sent(), [2, new a7.V(d)]
                }
            })
        })
    }, bN.prototype.testSeedListUserMoments = function(a) {
        return ba(this, void 0, void 0, function() {
            return bb(this, function(b) {
                switch (b.label) {
                    case 0:
                        return [4, this.testSeedListUserMomentsRaw(a)];
                    case 1:
                        return b.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedMomentToPostRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/moment-to-post",
                            schemaPath: "/v2/moments/test/moment-to-post",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    type: a.type,
                                    id: a.id,
                                    targetUserId: a.targetUserId
                                }
                            }(a.testSeedMomentToPostRequest)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedMomentToPost = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedMomentToPostRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedSeedBatchRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/seed-batch",
                            schemaPath: "/v2/moments/test/seed-batch",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    count: a.count,
                                    captureType: a.captureType
                                }
                            }(a.testSeedSeedBatchRequest)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedSeedBatch = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedSeedBatchRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedSeedMomentRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/seed",
                            schemaPath: "/v2/moments/test/seed",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    momentId: a.momentId,
                                    assetId: a.assetId,
                                    captureType: a.captureType
                                }
                            }(a.testSeedSeedMomentRequest)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedSeedMoment = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedSeedMomentRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    }, bN.prototype.testSeedWirePostRaw = function(a, b) {
        return ba(this, void 0, void 0, function() {
            var c, d, e;
            return bb(this, function(f) {
                switch (f.label) {
                    case 0:
                        return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/wire-post",
                            schemaPath: "/v2/moments/test/wire-post",
                            method: "POST",
                            headers: d,
                            query: c,
                            body: function(a) {
                                if (void 0 !== a) return null === a ? null : {
                                    postAssetId: a.postAssetId,
                                    creatorUserId: a.creatorUserId,
                                    captureType: a.captureType
                                }
                            }(a.testSeedWirePostRequest)
                        }, b)];
                    case 1:
                        return e = f.sent(), [2, new a7.V(e)]
                }
            })
        })
    }, bN.prototype.testSeedWirePost = function() {
        return ba(this, arguments, void 0, function(a, b) {
            return void 0 === a && (a = {}), bb(this, function(c) {
                switch (c.label) {
                    case 0:
                        return [4, this.testSeedWirePostRaw(a, b)];
                    case 1:
                        return c.sent(), [2]
                }
            })
        })
    };
    var bO = a.i(272593);
    let bP = (0, bO.f)("content-captures-api", "bedev2"),
        bQ = new bJ(bP),
        bR = new bK(bP),
        bS = new bL(bP),
        bT = Object.assign(bQ, {
            momentsGetUsersMoments: a => bR.momentsGetUsersMoments(a),
            momentsDeleteMoment: a => bR.momentsDeleteMoment(a),
            momentsDeleteMomentByFeedItem: a => bR.momentsDeleteMomentByFeedItem(a),
            postsCreatePost: a => bS.postsCreatePost(a),
            postsCompletePost: a => bS.postsCompletePost(a)
        });
    var bU = a.i(773057),
        bV = a.i(227987),
        bW = a.i(889311),
        bX = a.i(215955),
        bY = ((b = {}).ListMoments = "listMoments", b.FetchNextPage = "fetchNextPage", b.UploadVideo = "uploadVideo", b.ValidateVideo = "validateVideo", b.PersistLocalVideo = "persistLocalVideo", b.PublishMoment = "publishMoment", b.DeleteMoment = "deleteMoment", b.ResolveExperience = "resolveExperience", b.LoadLocalVideoMedia = "loadLocalVideoMedia", b.EnrichExperienceNames = "enrichExperienceNames", b.CopyShareLink = "copyShareLink", b.ListViolations = "listViolations", b);
    let bZ = (a, b) => {
            let c;
            return null != b.momentId && (a.momentId = b.momentId), null != b.feedItemId && (a.feedItemId = b.feedItemId), null != b.draftId && (a.draftId = b.draftId), null != b.experienceId && (a.experienceId = String(b.experienceId)), null != b.placeId && (a.placeId = String(b.placeId)), null != b.fileCount && (a.fileCount = String(b.fileCount)), null != b.fileSize && (a.fileSize = String(b.fileSize)), null != b.fileType && b.fileType.length > 0 && (a.fileType = b.fileType), null != b.locale && b.locale.length > 0 && (a.locale = b.locale), null != b.inputValue && b.inputValue.length > 0 && (a.inputValue = (c = b.inputValue).length <= 200 ? c : c.slice(0, 200)), null != b.idType && (a.idType = b.idType), null != b.matchedId && (a.matchedId = String(b.matchedId)), null != b.isAmbiguousId && (a.isAmbiguousId = String(b.isAmbiguousId)), null != b.userId && (a.userId = String(b.userId)), null != b.pageCount && (a.pageCount = String(b.pageCount)), null != b.momentCount && (a.momentCount = String(b.momentCount)), null != b.persistedVideoCount && (a.persistedVideoCount = String(b.persistedVideoCount)), null != b.isLocalMoment && (a.isLocalMoment = String(b.isLocalMoment)), null != b.universeIdCount && (a.universeIdCount = String(b.universeIdCount)), a
        },
        b$ = function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return {
                eventName: bW.f.MomentsCreationsError,
                parameters: bZ({
                    operation: a,
                    reason: b.reason,
                    ...null != b.httpStatus ? {
                        httpStatus: String(b.httpStatus)
                    } : {},
                    ...null != b.errorCode ? {
                        errorCode: String(b.errorCode)
                    } : {}
                }, c)
            }
        },
        b_ = async function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : bX.f,
                e = await (async (a, b) => {
                    var c;
                    let d = await (0, bV.f)(a),
                        e = a instanceof Error ? a.message : "string" == typeof a ? a : "Unknown error";
                    return d ? {
                        reason: null != (c = null != b ? b : d.message) ? c : e,
                        httpStatus: d.status,
                        errorCode: d.code
                    } : {
                        reason: null != b ? b : e
                    }
                })(b, c.reason);
            d.logErrorEvent(b$(a, e, c))
        }, b0 = function(a, b) {
            let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                d = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : bX.f;
            b_(a, b, c, d)
        }, b1 = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: bW.f.MomentsCreationsAttempt,
                parameters: bZ({
                    operation: a
                }, b)
            }
        }, b2 = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: bW.f.MomentsCreationsSuccess,
                parameters: bZ({
                    operation: a
                }, b)
            }
        }, b3 = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : bX.f;
            c.logClickEvent(b1(a, b))
        }, b4 = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : bX.f;
            c.logImpressionEvent(b2(a, b))
        };
    var b5 = a.i(773595);
    let b6 = b5.W,
        b7 = new Set(b6),
        b8 = a => {
            let b = a === o.v.SimplifiedChineseJV ? o.v.SimplifiedChinese : a;
            return null != b && b7.has(b) ? b : o.v.English
        },
        b9 = a => null != a ? (0, o.t)(a) : "-",
        ca = {
            active: aE,
            captionedassetmoment: aE,
            live: aE,
            moderated: aH,
            pending: aF,
            published: aE
        },
        cb = new Date(0).toISOString(),
        cc = function(a) {
            var b, c, d, e, f, g, h, i;
            let j = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                k = null != (b = a.id) ? b : void 0,
                l = null != (c = a.feedItemId) ? c : void 0,
                m = j ? l : k;
            if (null == m || "" === m) return null;
            let n = null != (d = null == (f = a.type) ? void 0 : f.toLowerCase()) ? d : "";
            if ("draft" === n || n.includes("draft")) return null;
            let o = a.captionedAssetMoment,
                p = (a => {
                    if (!a) return aE;
                    let b = ca[a.toLowerCase()];
                    if (b) return b;
                    let c = a.toLowerCase();
                    return c.includes("pending") ? aF : (c.includes("active") || c.includes("publish") || c.includes("live"), aE)
                })(a.type);
            if (p === aE && (null == o || null == (g = o.partnerUploadType) ? void 0 : g.toLowerCase()) !== "influencer") return null;
            let q = null == (i = a.primaryCta) || null == (h = i.experienceCta) ? void 0 : h.experienceId,
                r = (a => {
                    if (null != a && "" !== a) return b5.D.get(a.toLowerCase())
                })(null == o ? void 0 : o.videoContentLanguage);
            return {
                momentId: k,
                feedItemId: l,
                assetId: null == o ? void 0 : o.assetId,
                description: null != (e = null == o ? void 0 : o.caption) ? e : "",
                experienceName: "",
                modifiedAt: cb,
                status: p,
                universeId: q,
                ...null != r ? {
                    locale: r
                } : {}
            }
        },
        cd = function(a) {
            var b;
            let c = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return (null != (b = a.items) ? b : []).map(a => cc(a, c)).filter(a => null != a)
        },
        ce = async function(a, b) {
            var c, d;
            let e = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                f = (null == b ? void 0 : b.paginationContext) != null ? bY.FetchNextPage : bY.ListMoments;
            b3(f, {
                userId: a
            });
            let g = await (async (a, b) => bT.momentsGetUsersMoments({
                    targetUserId: a,
                    paginationContext: null == b ? void 0 : b.paginationContext,
                    count: 25
                }))(a, b),
                h = cd(g, e),
                i = await (async a => {
                    let b = [...new Set(a.map(a => a.universeId).filter(a => null != a && a > 0))];
                    if (0 === b.length) return a;
                    try {
                        b3(bY.EnrichExperienceNames, {
                            universeIdCount: b.length
                        });
                        let {
                            data: c = []
                        } = await bU.f.getUniversesDetails(b), d = new Map(c.filter(a => null != a.id && "string" == typeof a.name && a.name.length > 0).map(a => [a.id, a.name])), e = a.map(a => {
                            var b;
                            let c = null != a.universeId && null != (b = d.get(a.universeId)) ? b : "";
                            return c === a.experienceName ? a : {
                                ...a,
                                experienceName: c
                            }
                        });
                        return b4(bY.EnrichExperienceNames, {
                            universeIdCount: b.length
                        }), e
                    } catch (c) {
                        return b0(bY.EnrichExperienceNames, c, {
                            universeIdCount: b.length
                        }), a
                    }
                })(h);
            return b4(f, {
                userId: a,
                pageCount: null != (c = null == b ? void 0 : b.pageNumber) ? c : 1,
                momentCount: i.length
            }), {
                moments: i,
                paginationContext: null != (d = g.paginationContext) ? d : void 0
            }
        }, cf = async a => {
            let {
                experienceId: b,
                experienceName: c,
                rootPlaceId: d,
                locale: e,
                onProgress: f
            } = a;
            for (let a = 1; a <= 10; a += 1) await new Promise(a => {
                setTimeout(a, 100)
            }), null == f || f(a / 10);
            return {
                draftId: "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : "moment-".concat(Date.now(), "-").concat(Math.random().toString(36).slice(2, 9)),
                experienceId: b,
                rootPlaceId: d,
                experienceName: c,
                description: "",
                modifiedAt: new Date().toISOString(),
                status: aG,
                ...null != e ? {
                    locale: e
                } : {}
            }
        };
    var cg = a.i(776203),
        ch = function(a, b) {
            return (ch = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(a, b) {
                a.__proto__ = b
            } || function(a, b) {
                for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
            })(a, b)
        },
        ci = function() {
            return (ci = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

    function cj(a, b, c, d) {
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

    function ck(a, b) {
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

    function cl(a) {
        return a
    }
    "function" == typeof SuppressedError && SuppressedError;

    function cm(a) {
        var b;
        return null == (b = a) ? b : {
            uid: b.uid,
            create_time: new Date(b.create_time),
            update_time: new Date(b.update_time),
            name: b.name,
            state: b.state,
            abuse_type_keys: b.abuse_type_keys,
            decision_time: (0, a7.u)(b, "decision_time") ? new Date(b.decision_time) : void 0,
            message: b.message
        }
    }

    function cn(a) {
        var b, c, d;
        return null == (b = a) ? b : {
            uid: b.uid,
            create_time: new Date(b.create_time),
            update_time: new Date(b.update_time),
            name: b.name,
            user: b.user,
            content: (0, a7.u)(b, "content") ? function(a) {
                var b, c, d, e, f, g;
                if (null == a) return a;
                switch (a.content_type) {
                    case "CONTENT_TYPE_ASSET":
                        return ci(ci({}, null == (b = a) ? b : {
                            content_type: b.content_type,
                            asset_id: b.asset_id,
                            name: b.name,
                            display_name: (0, a7.u)(b, "display_name") ? b.display_name : void 0,
                            description: (0, a7.u)(b, "description") ? b.description : void 0,
                            asset_type: b.asset_type
                        }), {
                            content_type: "CONTENT_TYPE_ASSET"
                        });
                    case "CONTENT_TYPE_AVATAR":
                        return ci(ci({}, null == (c = a) ? c : {
                            content_type: c.content_type
                        }), {
                            content_type: "CONTENT_TYPE_AVATAR"
                        });
                    case "CONTENT_TYPE_BUNDLE":
                        return ci(ci({}, null == (d = a) ? d : {
                            content_type: d.content_type,
                            bundle_id: d.bundle_id,
                            name: d.name,
                            display_name: (0, a7.u)(d, "display_name") ? d.display_name : void 0,
                            description: (0, a7.u)(d, "description") ? d.description : void 0,
                            bundle_type: d.bundle_type
                        }), {
                            content_type: "CONTENT_TYPE_BUNDLE"
                        });
                    case "CONTENT_TYPE_CHAT":
                        return ci(ci({}, null == (e = a) ? e : {
                            content_type: e.content_type,
                            chatlines: e.chatlines,
                            review_time: e.review_time,
                            is_in_app_chat: e.is_in_app_chat,
                            experience_name: (0, a7.u)(e, "experience_name") ? e.experience_name : void 0,
                            username: e.username
                        }), {
                            content_type: "CONTENT_TYPE_CHAT"
                        });
                    case "CONTENT_TYPE_LOOK":
                        return ci(ci({}, null == (f = a) ? f : {
                            content_type: f.content_type,
                            id: f.id,
                            name: (0, a7.u)(f, "name") ? f.name : void 0,
                            description: (0, a7.u)(f, "description") ? f.description : void 0
                        }), {
                            content_type: "CONTENT_TYPE_LOOK"
                        });
                    case "CONTENT_TYPE_USER_PROFILE":
                        return ci(ci({}, null == (g = a) ? g : {
                            content_type: g.content_type
                        }), {
                            content_type: "CONTENT_TYPE_USER_PROFILE"
                        });
                    default:
                        throw Error("No variant of Content exists with 'content_type=".concat(a.content_type, "'"))
                }
            }(b.content) : void 0,
            abuse_type_keys: b.abuse_type_keys,
            appeal_by_time: new Date(b.appeal_by_time),
            remaining_appeal_attempts: b.remaining_appeal_attempts,
            state: b.state,
            appeals: b.appeals.map(cm),
            allowed_appeal_types: b.allowed_appeal_types.map(cl),
            evidence: (0, a7.u)(b, "evidence") ? null == (c = b.evidence) ? c : {
                type: c.type,
                elements: (0, a7.u)(c, "elements") ? c.elements : void 0,
                elementsObj: (0, a7.u)(c, "elementsObj") ? c.elementsObj : void 0,
                display_meta: null == (d = c.display_meta) ? d : {
                    lowercase_key: (0, a7.u)(d, "lowercase_key") ? d.lowercase_key : void 0,
                    capitalized_key: (0, a7.u)(d, "capitalized_key") ? d.capitalized_key : void 0,
                    icon: (0, a7.u)(d, "icon") ? d.icon : void 0
                }
            } : void 0,
            user_note: (0, a7.u)(b, "user_note") ? b.user_note : void 0
        }
    }
    var co = function(a) {
        function b() {
            return null !== a && a.apply(this, arguments) || this
        }
        return function(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            ch(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }(b, a), b.prototype.listViolationsRaw = function(a, b) {
            return cj(this, void 0, void 0, function() {
                var c, d, e;
                return ck(this, function(f) {
                    switch (f.label) {
                        case 0:
                            if (null === a.userId || void 0 === a.userId) throw new a7.w("userId", "Required parameter requestParameters.userId was null or undefined when calling listViolations.");
                            return c = {}, void 0 !== a.pageSize && (c.page_size = a.pageSize), void 0 !== a.pageToken && (c.page_token = a.pageToken), d = {}, [4, this.request({
                                path: "/v1/users/{user_id}/violations".replace("{".concat("user_id", "}"), encodeURIComponent(String(a.userId))),
                                schemaPath: "/v1/users/{user_id}/violations",
                                method: "GET",
                                headers: d,
                                query: c
                            }, b)];
                        case 1:
                            return e = f.sent(), [2, new a7.H(e, function(a) {
                                return null == a ? a : {
                                    violations: a.violations.map(cn),
                                    next_page_token: (0, a7.u)(a, "next_page_token") ? a.next_page_token : void 0
                                }
                            })]
                    }
                })
            })
        }, b.prototype.listViolations = function(a, b) {
            return cj(this, void 0, void 0, function() {
                return ck(this, function(c) {
                    switch (c.label) {
                        case 0:
                            return [4, this.listViolationsRaw(a, b)];
                        case 1:
                            return [4, c.sent().value()];
                        case 2:
                            return [2, c.sent()]
                    }
                })
            })
        }, b
    }(a7._);
    let cp = new class {
            listViolationsRaw(a) {
                return this.violationsApi.listViolationsRaw(a)
            }
            constructor() {
                (0, cg._)(this, "violationsApi", void 0), this.violationsApi = new co((0, bO.f)("moderation-appeal-service", "bedev2"))
            }
        },
        cq = new Set(["VIOLATION_STATE_UNSPECIFIED", "VIOLATION_STATE_INITIATED", "VIOLATION_STATE_APPEAL_ACTIVE", "VIOLATION_STATE_APPEAL_ACCEPTED", "VIOLATION_STATE_APPEAL_DENIED", "VIOLATION_STATE_EDUCATIONAL_PASS", "VIOLATION_STATE_INACTIVE"]),
        cr = a => "object" == typeof a && null !== a && !Array.isArray(a),
        cs = function(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            for (let b of c) {
                let c = a[b];
                if ("string" == typeof c && "" !== c) return c
            }
        },
        ct = function(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            for (let b of c) {
                let c = a[b];
                if (cr(c)) return c
            }
        },
        cu = a => {
            var b;
            if (!cr(a)) return !1;
            let c = null != (b = ct(a, "evidence")) ? b : {},
                d = ct(c, "display_meta", "displayMeta");
            return null != d && ("Label.Type.Post" === cs(d, "capitalized_key", "capitalizedKey") || "Label.TypeLower.Post" === cs(d, "lowercase_key", "lowercaseKey"))
        },
        cv = a => {
            var b, c;
            if (!cr(a)) return null;
            let d = cs(a, "uid");
            if (null == d) return null;
            let e = null != (b = (a => {
                    let b = cs(a, "create_time", "createTime");
                    if (null == b) return;
                    let c = new Date(b).getTime();
                    return Number.isNaN(c) ? void 0 : new Date(c).toISOString()
                })(a)) ? b : (a => {
                    var b;
                    let c = null == (b = ct(a, "evidence")) ? void 0 : b.elements;
                    if (Array.isArray(c)) {
                        for (let a of c)
                            if (cr(a) && "Label.UploadTime" === a.labelKey && "number" == typeof a.unix && Number.isFinite(a.unix) && a.unix > 0) return new Date(1e3 * a.unix).toISOString()
                    }
                })(a),
                f = (a => {
                    var b, c, d;
                    let e = null == (b = ct(a, "evidence")) ? void 0 : b.elements;
                    if (Array.isArray(e)) {
                        for (let a of e)
                            if (cr(a) && "Label.MomentDescription" === a.labelKey) {
                                let b = null != (c = null == (d = cs(a, "text")) ? void 0 : d.trim()) ? c : "";
                                return b.length > 0 ? b : void 0
                            }
                    }
                })(a),
                g = cs(a, "state"),
                h = null != g && cq.has(g) ? g : void 0;
            return {
                uid: d,
                abuseTypeLabelKeys: Object.values(null != (c = ct(a, "abuse_type_keys", "abuseTypeKeys")) ? c : {}).filter(a => "string" == typeof a && "" !== a),
                ...null != e ? {
                    uploadedAt: e
                } : {},
                ...null != f ? {
                    description: f
                } : {},
                ...null != h ? {
                    state: h
                } : {}
            }
        };
    var cw = a.i(11682);
    let cx = "influencerVideo";
    var cy = a7;
    let cz = "/v2/get-or-create-static";
    class cA extends cy._ {
        async createStaticLink(a) {
            let b;
            if ("" === a.feedItemId) throw Error("Moment feed item id is required before creating a share link");
            let c = await this.request({
                    method: "POST",
                    path: cz,
                    schemaPath: cz,
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: {
                        linkType: 6,
                        targetId: a.feedItemId,
                        customData: JSON.stringify({
                            ...a.momentId ? {
                                momentId: a.momentId
                            } : {},
                            targetIdType: "feedItemId"
                        })
                    }
                }),
                d = await new cy.H(c).value();
            if ("string" != typeof d.link || 0 === d.link.length) throw Error("Moments share-link response did not contain a link");
            try {
                b = new URL(d.link)
            } catch (a) {
                throw Error("Moments share-link response contained an invalid URL")
            }
            if ("https:" !== b.protocol && "http:" !== b.protocol) throw Error("Moments share-link response contained an invalid URL");
            return d.link
        }
    }
    let cB = new cA((0, bO.f)("deeplinks", "bedev2")),
        cC = () => {
            let {
                ready: a,
                value: b
            } = (0, n.f)(w.h);
            return a && null != b && b
        },
        cD = () => {
            let {
                ready: a,
                value: b
            } = (0, n.f)(w.M);
            return a && null != b && b
        },
        cE = a => {
            var b, c;
            return a.status === aG ? a.draftId : null != (b = null != (c = a.feedItemId) ? c : a.momentId) ? b : ""
        },
        cF = a => ["momentsCreations", a],
        cG = function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return [...cF(a), b]
        },
        cH = () => {
            let {
                ready: a,
                value: b
            } = (0, n.f)(w.q);
            return a && null != b && b
        },
        cI = () => {
            let a, b, c, [{
                    momentStatus: d
                }, e] = (0, ac.f)(["momentStatus"]),
                f = (0, a2.d)(),
                {
                    user: g
                } = (0, R.f)(),
                i = cH() ? aJ : aI;
            return {
                statusTab: (b = "moderated" === (a = null == d ? void 0 : Array.isArray(d) ? d[0] : d) ? aH : a, (c = i.find(a => a === b)) || aG),
                statusTabs: i,
                setStatusTab: (0, h.useCallback)(a => {
                    e({
                        momentStatus: a
                    }), a === aE && f.invalidateQueries({
                        queryKey: cF(null == g ? void 0 : g.id)
                    })
                }, [f, e, null == g ? void 0 : g.id])
            }
        },
        cJ = async (a, b, c, d) => {
            let e = {
                draftId: b,
                fileSize: c.size,
                fileType: c.type
            };
            b3(bY.PersistLocalVideo, e);
            try {
                let f, g, {
                    evictedMediaDraftIds: h
                } = await (async (a, b, c, d) => {
                    let e = [],
                        f = async () => {
                            await (async (a, b, c) => {
                                let d = await (async a => {
                                        let b = URL.createObjectURL(a),
                                            c = document.createElement("video");
                                        try {
                                            await new Promise((a, d) => {
                                                c.preload = "metadata", c.muted = !0, c.playsInline = !0, c.addEventListener("loadeddata", () => {
                                                    c.currentTime = .1
                                                }), c.addEventListener("seeked", () => {
                                                    a()
                                                }, {
                                                    once: !0
                                                }), c.addEventListener("error", () => {
                                                    d(Error("Failed to load video for thumbnail generation"))
                                                }, {
                                                    once: !0
                                                }), c.src = b, c.load()
                                            });
                                            let a = document.createElement("canvas");
                                            a.width = c.videoWidth || 1, a.height = c.videoHeight || 1;
                                            let d = a.getContext("2d");
                                            if (!d) throw Error("Failed to create canvas context for thumbnail generation");
                                            return d.drawImage(c, 0, 0, a.width, a.height), await new Promise((b, c) => {
                                                a.toBlob(a => {
                                                    a ? b(a) : c(Error("Failed to encode video thumbnail"))
                                                }, "image/jpeg", .82)
                                            })
                                        } finally {
                                            URL.revokeObjectURL(b), c.removeAttribute("src"), c.load()
                                        }
                                    })(c),
                                    e = {
                                        momentId: b,
                                        videoBlob: c,
                                        thumbnailBlob: d,
                                        fileName: c.name,
                                        updatedAt: new Date().toISOString()
                                    };
                                aQ(a, b), await aO(a, "readwrite", a => a.put(e))
                            })(a, b, c)
                        };
                    try {
                        return await f(), {
                            evictedMediaDraftIds: e
                        }
                    } catch (a) {
                        if (!aS(a)) throw a
                    }
                    for (let c of [...d.filter(a => a.draftId !== b && !1 !== a.hasLocalVideo)].sort((a, b) => aK(a) - aK(b))) {
                        await aT(a, [c.draftId]), e.includes(c.draftId) || e.push(c.draftId);
                        try {
                            return await f(), {
                                evictedMediaDraftIds: e
                            }
                        } catch (a) {
                            if (!aS(a)) throw a
                        }
                    }
                    throw Error("Failed to store moment video locally")
                })(a, b, c, (f = a_(window.localStorage.getItem(aC(a))), g = new Set(d.map(a => a.draftId)), [...d, ...f.filter(a => !g.has(a.draftId))]));
                return b4(bY.PersistLocalVideo, e), {
                    hasLocalVideo: !0,
                    storageEvictedMediaDraftIds: h
                }
            } catch (a) {
                return b0(bY.PersistLocalVideo, a, {
                    draftId: b,
                    fileSize: c.size,
                    fileType: c.type
                }), {
                    hasLocalVideo: !1,
                    storageEvictedMediaDraftIds: []
                }
            }
        };
    var cK = a.i(137785);
    let cL = (0, o.K)(a => {
        let {
            experience: b,
            hideTitle: c = !1,
            onChangeExperience: d
        } = a, {
            translate: e
        } = (0, o.A)();
        return (0, g.jsxs)("div", {
            className: "flex flex-col gap-y-xsmall width-full",
            children: [c ? null : (0, g.jsxs)("div", {
                className: "flex flex-row items-center justify-between",
                children: [(0, g.jsx)("span", {
                    className: "text-body-small content-muted",
                    children: e("CreateMomentModal.Preview.Title")
                }), d && (0, g.jsx)(ax.f, {
                    variant: "Link",
                    size: "Small",
                    onClick: d,
                    children: e("Action.EEChange")
                })]
            }), (0, g.jsx)("div", {
                className: "padding-medium radius-medium bg-surface-200 width-full",
                children: (0, g.jsx)(cK.f, {
                    disableLink: !0,
                    target: b,
                    targetType: "Experience",
                    variant: "medium"
                })
            })]
        })
    }, [ad.f.Creations]);
    var cM = a.i(151841),
        cN = a.i(392782);
    let cO = "UniverseId",
        cP = "PlaceId",
        cQ = "UniverseOrPlaceId",
        cR = /(?:https?:\/\/)?create\.roblox\.com\/dashboard\/creations\/experiences\/(\d+)/,
        cS = /(?:https?:\/\/)?(?:www\.)?roblox\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
        cT = /^(\d+)$/,
        cU = [{
            regex: /(?:https?:\/\/)?create\.sitetest\d\.robloxlabs\.com\/dashboard\/creations\/experiences\/(\d+)/,
            idType: cO
        }, {
            regex: /(?:https?:\/\/)?(?:www\.)?sitetest\d\.robloxlabs\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
            idType: cP
        }],
        cV = async a => {
            var b;
            return null == (b = (await cN.f.multigetPlaceDetails([a]))[0]) ? void 0 : b.universeId
        }, cW = async a => {
            var b;
            return null == (b = (await cN.f.getDetails([a])).data) ? void 0 : b.find(b => b.id === a)
        }, cX = (0, o.K)(a => {
            let {
                onExperienceResolved: b,
                isDisabled: c = !1
            } = a, {
                translate: d
            } = (0, o.A)(), {
                ready: e,
                value: f
            } = (0, n.f)(w.G), [i, j] = (0, h.useState)(""), [k, l] = (0, h.useState)(!1), [m, p] = (0, h.useState)(), q = (0, h.useMemo)(() => [{
                regex: cR,
                idType: cO
            }, {
                regex: cS,
                idType: cP
            }, ...e && null != f && f ? cU : [], {
                regex: cT,
                idType: cQ
            }], [f, e]), r = (0, h.useMemo)(() => i.trim().length > 0 && q.some(a => {
                let {
                    regex: b
                } = a;
                return b.test(i.trim())
            }), [q, i]), s = (0, h.useCallback)(async () => {
                var a, c, e, f;
                let g, h = i.trim(),
                    k = q.find(a => {
                        let {
                            regex: b
                        } = a;
                        return b.test(h)
                    });
                if (!k) return;
                let m = Number(null == (a = k.regex.exec(h)) ? void 0 : a[1]);
                if (!Number.isSafeInteger(m) || m <= 0) return void p(d("Error.ExperienceNotFound"));
                let n = {
                    inputValue: h,
                    idType: k.idType,
                    matchedId: m
                };
                l(!0), p(void 0), b3(bY.ResolveExperience, n);
                try {
                    let a, h;
                    if (k.idType === cP) {
                        if (!(g = await cV(m))) {
                            b0(bY.ResolveExperience, "Experience not found", {
                                ...n,
                                placeId: m,
                                reason: "ExperienceNotFound"
                            }), p(d("Error.ExperienceNotFound")), l(!1);
                            return
                        }
                        a = await cW(g)
                    } else if (k.idType === cQ) {
                        let [b, c] = await Promise.allSettled([cW(m), cV(m)]);
                        if ("rejected" === b.status) throw b.reason;
                        if (b.value) a = b.value, "fulfilled" === c.status && (h = null != c.value && c.value !== m);
                        else {
                            if ("rejected" === c.status) throw c.reason;
                            (g = c.value) && g !== m && (a = await cW(g))
                        }
                    } else a = await cW(m);
                    if (!(null == a ? void 0 : a.id)) {
                        b0(bY.ResolveExperience, "Experience not found", {
                            ...n,
                            experienceId: null != g ? g : m,
                            placeId: null != g ? m : void 0,
                            reason: "ExperienceNotFound"
                        }), p(d("Error.ExperienceNotFound")), l(!1);
                        return
                    }
                    b({
                        id: a.id,
                        name: null != (c = a.name) ? c : void 0,
                        description: null != (e = a.description) ? e : void 0,
                        rootPlaceId: null != (f = a.rootPlaceId) ? f : void 0
                    }), b4(bY.ResolveExperience, {
                        ...n,
                        experienceId: a.id,
                        placeId: a.id === g ? m : void 0,
                        isAmbiguousId: h
                    }), j("")
                } catch (a) {
                    b0(bY.ResolveExperience, a, {
                        ...n,
                        experienceId: null != g ? g : k.idType !== cP ? m : void 0,
                        placeId: null != g || k.idType === cP ? m : void 0
                    }), p(d("Error.ExperienceNotFound"))
                } finally {
                    l(!1)
                }
            }, [b, q, d, i]), t = (0, h.useCallback)(a => {
                "Enter" === a.key && r && (s(), a.preventDefault())
            }, [r, s]);
            return (0, g.jsxs)("div", {
                className: "flex flex-row gap-x-medium items-end width-full",
                children: [(0, g.jsx)("div", {
                    className: "grow-1 min-width-0",
                    children: (0, g.jsx)(cM.f, {
                        label: d("CreateMomentModal.ExperienceInput.Label"),
                        placeholder: d("CreateMomentModal.ExperienceInput.Placeholder"),
                        value: i,
                        onChange: a => {
                            j(a.target.value), p(void 0)
                        },
                        onKeyDown: t,
                        hasError: null != m,
                        error: m,
                        isDisabled: c || k,
                        size: "Medium"
                    })
                }), (0, g.jsx)(ax.f, {
                    variant: "Emphasis",
                    size: "Medium",
                    className: m ? "margin-bottom-[22px]" : void 0,
                    isDisabled: !r || k,
                    isLoading: k,
                    onClick: () => {
                        s()
                    },
                    children: d("Action.Add")
                })]
            })
        }, [ad.f.Creations, ad.f.Controls]);
    var cY = a.i(92578),
        cZ = a.i(296699);
    let c$ = (0, o.K)(a => {
        let {
            value: b,
            onChange: c,
            isDisabled: d = !1
        } = a, {
            translate: e
        } = (0, o.A)(), f = e("CreateMomentModal.LanguageInput.Label"), i = e("CreateMomentModal.LanguageInput.Placeholder"), j = (0, h.useCallback)(a => {
            b7.has(a) && c(a)
        }, [c]);
        return (0, g.jsx)("div", {
            className: "width-full",
            "data-testid": "moments-language-select",
            children: (0, g.jsx)(cY.x, {
                className: "width-full [&_.content-system-alert]:text-caption-medium",
                size: "Medium",
                label: f,
                ariaLabel: f,
                placeholder: i,
                value: b,
                isDisabled: d,
                onValueChange: j,
                children: (0, g.jsx)(cZ.k, {
                    children: (0, g.jsx)(cZ.T, {
                        children: b6.map(a => (0, g.jsx)(cZ.d, {
                            value: a,
                            title: (0, o.t)(a)
                        }, a))
                    })
                })
            })
        })
    }, [ad.f.Creations]);
    var c_ = a.i(321211);
    let c0 = ["mp4", "mov"],
        c1 = ["video/mp4", "video/quicktime"];
    var c2 = ((c = {}).FileTooBig = "FileTooBig", c.FileWrongType = "FileWrongType", c.DurationExceeded = "DurationExceeded", c.ResolutionExceeded = "ResolutionExceeded", c.MetadataUnavailable = "MetadataUnavailable", c);
    let c3 = a => {
            var b, c;
            let d;
            return a.size > 0xc800000 ? "FileTooBig" : null != (d = null == (c = (b = a).name.split(".").pop()) ? void 0 : c.toLowerCase()) && c0.some(a => a === d) && ("" === b.type || c1.includes(b.type)) ? null : "FileWrongType"
        },
        c4 = async a => {
            try {
                let b = await new Promise((b, c) => {
                    let d = document.createElement("video");
                    d.preload = "metadata", d.muted = !0, d.playsInline = !0;
                    let e = URL.createObjectURL(a);
                    d.addEventListener("loadedmetadata", () => {
                        URL.revokeObjectURL(e);
                        let a = d.duration;
                        !Number.isFinite(a) || a <= 0 ? c(Error("Video duration is unavailable")) : b({
                            duration: a,
                            width: d.videoWidth,
                            height: d.videoHeight
                        })
                    }, {
                        once: !0
                    }), d.addEventListener("error", () => {
                        URL.revokeObjectURL(e), c(Error("Failed to load video metadata"))
                    }, {
                        once: !0
                    }), d.src = e
                });
                return (a => {
                    let {
                        duration: b,
                        width: c,
                        height: d
                    } = a;
                    return b > 180.1 ? "DurationExceeded" : c > 4096 || d > 2160 ? "ResolutionExceeded" : null
                })(b)
            } catch (a) {
                return "MetadataUnavailable"
            }
        }, c5 = c0.map(a => a.toUpperCase()).join("/"), c6 = (0, o.K)(a => {
            let {
                hasSelectedExperience: b,
                hasSelectedLanguage: c,
                selectedFiles: d,
                isUploading: e = !1,
                onFilesChange: f,
                onValidationErrorsChange: i
            } = a, {
                translate: j
            } = (0, o.A)(), [k, l] = (0, h.useState)(!1), m = j("CreateMomentModal.DropTarget.UploadButton"), n = j("CreateMomentModal.DropTarget.NoExperienceAddedText"), p = j("CreateMomentModal.DropTarget.ExperienceAddedText"), [q, r] = (0, h.useState)(!1), s = b && c, t = b ? p : n, u = (0, h.useRef)(f), v = (0, h.useRef)(i), w = (0, h.useRef)(j);
            u.current = f, v.current = i, w.current = j;
            let x = (0, h.useCallback)(async a => {
                    var b, c, d, f;
                    if (r(!1), !s || e || k) return;
                    let g = Array.from(null != a ? a : []);
                    if (0 !== g.length) {
                        null == (b = v.current) || b.call(v, []), l(!0);
                        try {
                            let {
                                validFiles: a,
                                errors: b
                            } = await (async a => {
                                let b = [],
                                    c = [];
                                for (let d of a) {
                                    let a = c3(d);
                                    if (null != a) {
                                        c.push({
                                            file: d,
                                            reason: a
                                        });
                                        continue
                                    }
                                    let e = await c4(d);
                                    if (null != e) {
                                        c.push({
                                            file: d,
                                            reason: e
                                        });
                                        continue
                                    }
                                    b.push(d)
                                }
                                return {
                                    validFiles: b,
                                    errors: c
                                }
                            })(g);
                            if (b.length > 0) {
                                for (let {
                                        file: a,
                                        reason: c
                                    }
                                    of b) b0(bY.ValidateVideo, c, {
                                    fileSize: a.size,
                                    fileType: a.type,
                                    reason: c
                                });
                                null == (c = v.current) || c.call(v, (d = w.current, f = b.map(a => {
                                    let {
                                        reason: b
                                    } = a;
                                    return b
                                }), [...new Set(f)].map(a => ((a, b) => {
                                    switch (b) {
                                        case c2.FileTooBig:
                                            return a("CreateMomentModal.Error.FileTooBigMegabytes", {
                                                maxFileSizeMB: new Intl.NumberFormat().format(200)
                                            });
                                        case c2.FileWrongType:
                                            return a("CreateMomentModal.Error.FileWrongType", {
                                                formats: c5
                                            });
                                        case c2.DurationExceeded:
                                            return a("CreateMomentModal.Error.DurationExceeded", {
                                                maxDurationMinutes: String(3)
                                            });
                                        case c2.ResolutionExceeded:
                                            return a("CreateMomentModal.Error.ResolutionExceeded", {
                                                maxWidth: String(4096),
                                                maxHeight: String(2160)
                                            });
                                        case c2.MetadataUnavailable:
                                            return a("CreateMomentModal.Error.MetadataUnavailable");
                                        default:
                                            throw Error("Unhandled Moments video reject reason: ".concat(String(b)))
                                    }
                                })(d, a))))
                            }
                            a.length > 0 && u.current(a)
                        } finally {
                            l(!1)
                        }
                    }
                }, [s, e, k]),
                y = (0, h.useCallback)(() => {
                    !s || e || k || r(!0)
                }, [s, e, k]),
                z = (0, h.useCallback)(() => {
                    r(!1)
                }, []),
                A = !s || e || k;
            return (0, g.jsx)("div", {
                className: "flex flex-col gap-y-small width-full",
                children: (0, g.jsx)(c_.f, {
                    accept: "video/mp4,video/quicktime,.mp4,.mov",
                    multiple: !0,
                    size: 0xc800000,
                    onChange: x,
                    onDragActiveHandler: y,
                    onDragLeaveHandler: z,
                    className: "width-full",
                    children: (a, b, c, f, h) => (0, g.jsxs)("div", {
                        role: "presentation",
                        onKeyDown: b,
                        onDrop: c,
                        onDragOver: f,
                        onDragLeave: h,
                        className: "flex flex-col items-center justify-center gap-y-small padding-xlarge radius-medium stroke-standard width-full min-height-250 ".concat(q ? "bg-shift-200" : "bg-surface-100"),
                        children: [(0, g.jsx)(ax.f, {
                            variant: "Standard",
                            size: "Medium",
                            type: "button",
                            icon: e || k ? void 0 : "icon-regular-arrow-up-from-line",
                            isDisabled: A,
                            onClick: a,
                            children: e || k ? (0, g.jsxs)("span", {
                                className: "inline-flex items-center gap-xsmall",
                                children: [(0, g.jsx)($.f, {
                                    ariaLabel: m,
                                    size: "Small",
                                    variant: "Indeterminate"
                                }), m]
                            }) : m
                        }), (0, g.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: t
                        }), d.map(a => (0, g.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: a.name
                        }, "".concat(a.name, "-").concat(a.lastModified)))]
                    })
                })
            })
        }, [ad.f.Creations]), c7 = (0, o.K)(a => {
            let {
                open: b,
                onOpenChange: c,
                onMomentUploaded: d
            } = a, {
                addMoments: e
            } = a1(), {
                setStatusTab: f
            } = cI(), i = cD(), {
                translate: j
            } = (0, o.A)(), {
                locale: k
            } = (0, o.z)(), l = b8(k), [m, n] = (0, h.useState)(), [p, q] = (0, h.useState)(), r = null != p ? p : l, [s, t] = (0, h.useState)([]), [u, v] = (0, h.useState)([]), w = (0, h.useRef)(0), {
                uploadVideos: x,
                isUploading: y
            } = (() => {
                let {
                    user: a
                } = (0, R.f)(), [b, c] = (0, h.useState)(!1), [d, e] = (0, h.useState)(0);
                return {
                    uploadVideo: (0, h.useCallback)(async b => {
                        let {
                            experience: d,
                            locale: f,
                            file: g
                        } = b, h = null == a ? void 0 : a.id;
                        if (null == h) throw Error("Cannot upload Moments video without a signed-in user");
                        c(!0), e(0);
                        try {
                            var i;
                            let a = await cf({
                                    experienceId: d.id,
                                    experienceName: null != (i = d.name) ? i : "",
                                    rootPlaceId: d.rootPlaceId,
                                    ...null != f ? {
                                        locale: f
                                    } : {},
                                    file: g,
                                    onProgress: e
                                }),
                                {
                                    hasLocalVideo: b
                                } = await cJ(h, a.draftId, g, []);
                            return {
                                ...a,
                                hasLocalVideo: b
                            }
                        } finally {
                            c(!1), e(0)
                        }
                    }, [null == a ? void 0 : a.id]),
                    uploadVideos: (0, h.useCallback)(async b => {
                        let {
                            experience: d,
                            locale: f,
                            files: g
                        } = b, h = null == a ? void 0 : a.id;
                        if (null == h) throw Error("Cannot upload Moments video without a signed-in user");
                        if (0 === g.length) return {
                            moments: [],
                            storageEvictedMediaDraftIds: []
                        };
                        c(!0), e(0);
                        try {
                            let a = [],
                                b = [];
                            for (let c of g) {
                                var i;
                                let g = await cf({
                                        experienceId: d.id,
                                        experienceName: null != (i = d.name) ? i : "",
                                        rootPlaceId: d.rootPlaceId,
                                        ...null != f ? {
                                            locale: f
                                        } : {},
                                        file: c,
                                        onProgress: e
                                    }),
                                    {
                                        hasLocalVideo: j,
                                        storageEvictedMediaDraftIds: k
                                    } = await cJ(h, g.draftId, c, a);
                                b.push(...k), a.push({
                                    ...g,
                                    hasLocalVideo: j
                                })
                            }
                            return {
                                moments: a,
                                storageEvictedMediaDraftIds: [...new Set(b)]
                            }
                        } finally {
                            c(!1), e(0)
                        }
                    }, [null == a ? void 0 : a.id]),
                    isUploading: b,
                    uploadProgress: d
                }
            })(), z = (0, h.useCallback)(() => {
                n(void 0), q(void 0), t([]), v([])
            }, []), A = (0, h.useCallback)(() => {
                c(!1), z()
            }, [c, z]), B = (0, h.useCallback)(a => {
                n(a)
            }, []), C = (0, h.useCallback)(a => {
                q(a)
            }, []), D = (0, h.useCallback)(() => {
                w.current += 1, t([]), v([]), n(void 0)
            }, []), E = (0, h.useCallback)(a => {
                !y && (c(a), a || z())
            }, [y, c, z]), F = (0, h.useCallback)(a => {
                v(a)
            }, []), G = (0, h.useCallback)(() => {
                v([])
            }, []), H = (0, h.useCallback)(async a => {
                var b, c, g;
                if (0 === a.length || (null == m ? void 0 : m.id) == null || i && null == r || y) return void t(a);
                let h = w.current + 1;
                w.current = h, t(a), b3(bY.UploadVideo, {
                    experienceId: m.id,
                    fileCount: a.length,
                    fileSize: a.reduce((a, b) => a + b.size, 0),
                    fileType: null == (b = a[0]) ? void 0 : b.type,
                    ...i ? {
                        locale: r
                    } : {}
                });
                try {
                    let {
                        moments: b,
                        storageEvictedMediaDraftIds: g
                    } = await x({
                        experience: m,
                        files: a,
                        ...i ? {
                            locale: r
                        } : {}
                    });
                    if (w.current !== h) return;
                    d ? b.forEach(a => {
                        d(a)
                    }) : e(b, {
                        storageEvictedMediaDraftIds: g
                    }), b4(bY.UploadVideo, {
                        experienceId: m.id,
                        fileCount: b.length,
                        persistedVideoCount: b.filter(a => a.hasLocalVideo).length,
                        fileSize: a.reduce((a, b) => a + b.size, 0),
                        fileType: null == (c = a[0]) ? void 0 : c.type,
                        ...i ? {
                            locale: r
                        } : {}
                    }), f(aG), A()
                } catch (b) {
                    if (w.current !== h) return;
                    b0(bY.UploadVideo, b, {
                        experienceId: m.id,
                        fileCount: a.length,
                        fileSize: a.reduce((a, b) => a + b.size, 0),
                        fileType: null == (g = a[0]) ? void 0 : g.type,
                        ...i ? {
                            locale: r
                        } : {}
                    }), t([])
                }
            }, [e, A, i, y, d, m, r, f, x]), I = j("CreateMomentModal.Title"), J = u[0], K = u.length > 1 ? u.slice(1).join(" ") : void 0;
            return (0, g.jsx)(az.N, {
                open: b,
                onOpenChange: E,
                size: "Large",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: j("Action.Close"),
                children: (0, g.jsx)(az.d, {
                    className: "flex flex-col min-width-0 width-[min(720px,95vw)] !max-width-[min(720px,95vw)]",
                    children: (0, g.jsxs)(az.K, {
                        className: "flex flex-col gap-y-medium",
                        children: [(0, g.jsx)(az.F, {
                            className: "text-heading-small content-emphasis margin-none",
                            children: I
                        }), null != J ? (0, g.jsx)("div", {
                            className: "width-full margin-top-small padding-bottom-small",
                            children: (0, g.jsx)(ay.f, {
                                className: "width-full",
                                variant: "Feedback",
                                severity: "Error",
                                hasCloseAffordance: !0,
                                onDismiss: G,
                                closeLabel: j("Action.Close"),
                                "data-testid": "moments-video-validation-error-banner",
                                children: (0, g.jsxs)("div", {
                                    className: "flex flex-col gap-xsmall",
                                    children: [(0, g.jsx)("span", {
                                        className: "text-label-medium content-emphasis",
                                        children: J
                                    }), null != K ? (0, g.jsx)("span", {
                                        className: "text-body-medium content-default",
                                        children: K
                                    }) : null]
                                })
                            })
                        }) : null, m ? (0, g.jsx)(cL, {
                            experience: m,
                            onChangeExperience: D
                        }) : (0, g.jsx)(cX, {
                            onExperienceResolved: B,
                            isDisabled: y
                        }), i ? (0, g.jsx)(c$, {
                            value: r,
                            onChange: C,
                            isDisabled: y
                        }) : null, (0, g.jsx)(c6, {
                            hasSelectedExperience: (null == m ? void 0 : m.id) != null,
                            hasSelectedLanguage: !i || null != r,
                            selectedFiles: s,
                            isUploading: y,
                            onFilesChange: H,
                            onValidationErrorsChange: F
                        })]
                    })
                })
            })
        }, [ad.f.Creations, ad.f.Controls]);

    function c8() {
        let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
        (0, aA.G)({
            component: c7,
            props: a,
            options: {
                mode: "standalone"
            }
        })
    }
    let c9 = () => c8(),
        da = () => {
            let {
                translate: a
            } = (0, o.A)();
            return (0, g.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, g.jsx)(ax.f, {
                    variant: "Emphasis",
                    size: "Large",
                    type: "button",
                    onClick: c9,
                    children: a("Action.CreateMoments")
                })
            })
        };
    var db = a.i(345187);
    let dc = a => {
            let {
                tabs: b = aI,
                selected: c,
                onChange: d,
                labels: e,
                groupLabel: f
            } = a;
            return (0, g.jsx)("div", {
                className: "inline-flex wrap items-center gap-small",
                "data-testid": "moments-status-filter-pills",
                role: "radiogroup",
                "aria-label": f,
                children: b.map(a => (0, g.jsx)(db.f, {
                    "data-testid": "moments-status-pill-".concat(a),
                    isChecked: c === a,
                    size: "Medium",
                    text: e[a],
                    onCheckedChange: b => {
                        b && d(a)
                    }
                }, a))
            })
        },
        dd = () => {
            let {
                translate: a
            } = (0, o.A)(), {
                statusTab: b,
                statusTabs: c,
                setStatusTab: d
            } = cI(), e = (0, h.useMemo)(() => ({
                [aE]: a("MomentsTable.Pills.Active"),
                [aG]: a("MomentsTable.Pills.Draft"),
                [aH]: a("MomentsTable.Pills.Removed")
            }), [a]);
            return (0, g.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, g.jsx)(dc, {
                    groupLabel: a("MomentsTable.Header.Status"),
                    tabs: c,
                    labels: e,
                    selected: b,
                    onChange: d
                })
            })
        };
    var de = a.i(28918),
        df = a.i(253536);
    let dg = a => {
            var b;
            let {
                data: c
            } = a, {
                translate: d
            } = (0, o.A)(), e = (null == c ? void 0 : c.accessAllowed) === !1;
            if (!e) return null;
            let f = null != (b = null == c ? void 0 : c.daysToUnblock) ? b : 0,
                h = e && -1 === f;
            return (0, g.jsx)(av.f, {
                alertTitle: h ? d("Heading.PermanentlyCreationBanned") : d("Heading.TemporaryCreationBanned", {
                    days: f.toString()
                }),
                alertDescription: d(h ? "Description.PermanentlyCreationBanned" : "Description.TemporaryCreationBanned"),
                severity: "warning",
                externalLink: df.P,
                linkLabel: d("Label.MarketplacePolicy"),
                allowCloseDialog: !1
            })
        },
        dh = () => {
            let {
                data: a,
                isPending: b,
                isError: c
            } = (() => {
                let {
                    status: a,
                    user: b
                } = (0, R.f)(), c = "success" === a ? null == b ? void 0 : b.id : void 0;
                return (0, a6.f)({
                    queryKey: ["creations", "creationAccess", c],
                    queryFn: () => de.f.checkCreationAccess(),
                    enabled: null != c,
                    staleTime: 3e5
                })
            })();
            return b || c && void 0 === a ? null : (0, g.jsx)(dg, {
                data: a
            })
        };
    var di = a.i(131385);
    let dj = a => {
        var b;
        let {
            showcases: c
        } = a, {
            translate: d
        } = (0, o.A)(), [{
            activeTab: e
        }, f] = (0, ac.f)(["activeTab", "filterIndex"]), {
            l1Options: i,
            activeL1Key: j,
            isLoading: k
        } = (0, di.f)(!0), l = (0, ao.Y)(e), m = (0, ao.Z)(e), n = (0, h.useCallback)(a => {
            a && f({
                activeTab: (0, ao.c)(a),
                filterIndex: 0
            })
        }, [f]), p = (0, h.useCallback)(() => {
            f({
                activeTab: (0, ao.c)(ao.X),
                filterIndex: 0
            })
        }, [f]), q = (0, h.useCallback)(() => {
            f({
                activeTab: (0, ao.c)(ao.w),
                filterIndex: 0
            })
        }, [f]), r = null != (b = null == c ? void 0 : c.isSelected) && b, s = null == c ? void 0 : c.onSelect, t = (0, h.useCallback)(() => {
            r || null == s || s()
        }, [r, s]), u = d("Label.Categories");
        return !k || l || r ? (0, g.jsxs)("fieldset", {
            className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
            "aria-label": u,
            children: [(0, g.jsx)(db.f, {
                text: d("Label.AllAssetTypes"),
                size: "Medium",
                variant: "Standard",
                isChecked: l,
                onCheckedChange: p
            }), (0, g.jsx)(db.f, {
                text: d("Label.Avatars"),
                size: "Medium",
                variant: "Standard",
                isChecked: m,
                onCheckedChange: q
            }), i.map(a => {
                var b;
                return (0, g.jsx)(db.f, {
                    text: (0, an.s)(a, d),
                    size: "Medium",
                    variant: "Standard",
                    isChecked: a.taxonomyKey === j,
                    onCheckedChange: () => n(a.taxonomyKey)
                }, null != (b = a.taxonomyKey) ? b : a.nameKey)
            }), c && (0, g.jsx)(db.f, {
                text: c.text,
                size: "Medium",
                variant: "Standard",
                isChecked: r,
                onCheckedChange: t
            })]
        }) : null
    };
    var dk = a.i(348558),
        dl = a.i(100226);
    let dm = a => {
            let {
                submenuItem: b,
                isSelected: c,
                onSelect: d
            } = a, {
                translate: e
            } = (0, o.A)(), f = (0, h.useCallback)(() => {
                c || d(b)
            }, [c, d, b]);
            return (0, g.jsx)(db.f, {
                text: e(b.nameKey),
                size: "Medium",
                variant: "Standard",
                isChecked: c,
                onCheckedChange: f
            })
        },
        dn = a => {
            let {
                menuState: b,
                onMenuStateChange: c,
                group: d
            } = a, {
                translate: e
            } = (0, o.A)(), {
                menuItem: f,
                submenuItem: i
            } = b, j = (0, h.useCallback)(a => {
                c({
                    menuItem: f,
                    submenuItem: a
                })
            }, [f, c]), k = ((a, b) => {
                let c = x(),
                    d = (0, dl.f)(),
                    e = (0, dk.f)(),
                    {
                        data: f
                    } = (0, a6.f)({
                        queryKey: ["avatar-items-entry-point-asset-types"],
                        queryFn: u.X,
                        staleTime: 3e5
                    });
                return (0, h.useMemo)(() => {
                    var g, h;
                    return null != (g = null == (h = a.menuItem.submenuItems) ? void 0 : h.filter(g => v.f.isMenuItemEnabled(g, b, "Label.AvatarItems" === a.menuItem.nameKey ? null == f ? void 0 : f.has(g.type) : void 0, f, c, d, e))) ? g : []
                }, [a.menuItem.submenuItems, a.menuItem.nameKey, b, f, c, d, e])
            })(b, d), l = aj(v.f.getAssetType(b)), m = k.find(a => a.type === q.f.Showcase), n = (0, h.useMemo)(() => m && {
                text: e(m.nameKey),
                isSelected: i === m,
                onSelect: () => j(m)
            }, [m, i, j, e]);
            return (0, g.jsx)("div", {
                className: "max-width-full max-large:padding-top-[24px]",
                children: l ? (0, g.jsx)(dj, {
                    showcases: n
                }) : (0, g.jsx)("fieldset", {
                    className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
                    "aria-label": e(f.nameKey),
                    children: k.map(a => (0, g.jsx)(dm, {
                        submenuItem: a,
                        isSelected: i === a,
                        onSelect: j
                    }, a.type))
                })
            })
        };
    var dp = a.i(482979),
        dq = a.i(437987),
        dr = a.i(962310),
        ds = a.i(943222),
        dt = a.i(823062),
        du = a.i(198528),
        dv = a.i(638016),
        dw = a.i(704443),
        dx = a.i(433285),
        dy = a.i(148792),
        dz = a.i(8994),
        dA = a.i(402976),
        dB = a.i(563947),
        dC = a.i(397407),
        dD = a.i(215680),
        dE = a.i(828200),
        dF = a.i(144512),
        dG = a.i(391864),
        dH = a.i(328678),
        dI = a.i(455158),
        dJ = a.i(626890),
        dK = a.i(779767),
        dL = a.i(47277),
        dM = a.i(12246),
        dN = a.i(913893),
        dO = a.i(185915);

    function dP(a) {
        if (void 0 === a.id || void 0 === a.autoPublishEnabled) throw Error("Publishing preferences response was malformed");
        return a
    }
    var dQ = a.i(812141),
        dR = a.i(696564);
    let dS = a => {
        let {
            label: b,
            children: c,
            className: d,
            labelClassName: e
        } = a;
        return (0, g.jsxs)(g.Fragment, {
            children: [(0, g.jsxs)("div", {
                className: null != d ? d : "grid [grid-template-columns:175px_1fr] items-center padding-y-large",
                children: [(0, g.jsx)("span", {
                    className: "text-label-large ".concat(null != e ? e : ""),
                    children: b
                }), (0, g.jsx)("span", {
                    className: "[display:contents]",
                    children: c
                })]
            }), (0, g.jsx)(dB.f, {})]
        })
    };

    function dT(a) {
        return 4 === a || 2 === a
    }

    function dU(a, b, c) {
        return a && b && "all" === c ? 1 : a && b && "specific" === c ? 4 : a && !b ? 3 : !a && b ? 2 : 0
    }
    let dV = a => {
            var b;
            let {
                open: c,
                onClose: d
            } = a, {
                translate: e
            } = (0, o.A)(), {
                enqueue: f
            } = (0, dM.J)(), {
                user: i
            } = (0, R.f)(), j = (0, t.W)(), k = null == j ? void 0 : j.id, {
                data: l
            } = (0, dQ.U)(dN.f), m = null != (b = null == l ? void 0 : l.maxCollectiblePrice) ? b : dR.N, [n, p] = (0, h.useState)(!0), [q, r] = (0, h.useState)(!1), [s, u] = (0, h.useState)(""), [v, w] = (0, h.useState)(""), [x, y] = (0, h.useState)(!0), [z, A] = (0, h.useState)(!0), [B, C] = (0, h.useState)(!0), [D, E] = (0, h.useState)("all"), [F, G] = (0, h.useState)(""), [H, I] = (0, h.useState)(!1);
            (0, h.useEffect)(() => {
                c && (async function(a) {
                    return dP(await dN.f.getPublishingPreferences(a))
                })(k).then(a => {
                    u(String(a.priceOffset)), w(a.priceInRobux > 0 ? String(a.priceInRobux) : ""), y(a.enableRegionalPricing);
                    let b = function(a) {
                        switch (a) {
                            case 3:
                                return {
                                    sellInMarketplace: !0, sellInExperiences: !1, experienceLocationMode: "all"
                                };
                            case 2:
                                return {
                                    sellInMarketplace: !1, sellInExperiences: !0, experienceLocationMode: "specific"
                                };
                            case 4:
                                return {
                                    sellInMarketplace: !0, sellInExperiences: !0, experienceLocationMode: "specific"
                                };
                            default:
                                return {
                                    sellInMarketplace: !0, sellInExperiences: !0, experienceLocationMode: "all"
                                }
                        }
                    }(a.saleLocationType);
                    A(b.sellInMarketplace), C(b.sellInExperiences), E(b.experienceLocationMode), a.places.length > 0 && G(a.places.join(","))
                }).catch(a => {
                    var b;
                    (null == (b = (0, dO.f)(a)) ? void 0 : b.status) !== 404 && (I(!0), f({
                        message: e("Message.ErrorProcessingRequest"),
                        autoHide: !0,
                        autoHideDuration: 3e3,
                        anchorOrigin: {
                            vertical: "bottom",
                            horizontal: "left"
                        }
                    }))
                }).finally(() => p(!1))
            }, [c, k, f, e]);
            let J = (0, h.useCallback)(async () => {
                    if (null == i ? void 0 : i.id) {
                        r(!0);
                        try {
                            let a = dU(z, B, D),
                                b = dT(a) ? F.split(",").filter(Boolean).map(a => Number(a)) : [];
                            await async function(a) {
                                return dP(await dN.f.createPublishingPreferences(a))
                            }({
                                creatorUserId: i.id,
                                creatorGroupId: k,
                                publishingType: 2,
                                saleLocationType: a,
                                places: b,
                                priceInRobux: Number(v) || 0,
                                priceOffset: Number(s),
                                isFree: !1,
                                enableRegionalPricing: x,
                                isRentalOptIn: !1,
                                autoPublishEnabled: !0
                            }), f({
                                message: e("Message.PublishingDefaultsSaved"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            }), d()
                        } catch (b) {
                            let a = await (0, bV.f)(b);
                            f({
                                message: e((null == a ? void 0 : a.code) === 9 ? "Message.UserMissingGroupPermissions" : "Message.PublishingUnsuccessful"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            })
                        } finally {
                            r(!1)
                        }
                    }
                }, [i, k, z, B, D, F, v, s, x, f, d, e]),
                K = (0, h.useCallback)(() => {
                    J()
                }, [J]),
                L = (0, h.useCallback)(a => {
                    let b = a.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === b || +b <= m) && u(b)
                }, [m]),
                M = (0, h.useCallback)(a => {
                    let b = a.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === b || +b <= m) && w(b)
                }, [m]),
                N = (0, h.useCallback)(a => {
                    let b = a.target.value.replaceAll(/[^0-9,]/g, "").replaceAll(/,{2,}/g, ",").replace(/^,/, "").split(",").map(a => a.replace(/^0+(\d)/, "$1")).filter(a => "0" !== a).join(","),
                        c = b.split(",").filter(Boolean);
                    if (!(c.length > 5)) {
                        if (5 === c.length && b.endsWith(",")) return void G(b.slice(0, -1));
                        G(b)
                    }
                }, []),
                O = n || q || H || !z && !B || "" === s || "" === v || 0 >= Number(v) || dT(dU(z, B, D)) && 0 === F.split(",").filter(Boolean).length;
            return (0, g.jsxs)(dy.f, {
                open: c,
                onClose: d,
                maxWidth: "Medium",
                color: "primaryBrand",
                PaperProps: {
                    className: "[width:580px]"
                },
                children: [(0, g.jsx)(dA.f, {
                    className: "padding-bottom-none",
                    children: (0, g.jsxs)("div", {
                        className: "flex justify-between items-start",
                        children: [(0, g.jsx)("span", {
                            className: "text-heading-small",
                            children: e("Heading.StudioPublishSettings")
                        }), (0, g.jsx)(dD.f, {
                            "aria-label": "Close",
                            onClick: d,
                            size: "small",
                            color: "inherit",
                            children: (0, g.jsx)(dE.f, {})
                        })]
                    })
                }), (0, g.jsxs)(dz.f, {
                    className: "padding-top-small",
                    children: [(0, g.jsx)(dL.f, {
                        variant: "body2",
                        className: "[opacity:0.7] padding-bottom-medium",
                        children: e("Description.StudioPublishSettingsSubtitle")
                    }), (0, g.jsx)(dS, {
                        label: e("Label.Availability"),
                        children: (0, g.jsx)("span", {
                            className: "text-label-large [margin-left:12px]",
                            children: e("Label.NonLimited")
                        })
                    }), (0, g.jsx)(dS, {
                        label: e("Label.PriceConfigurations"),
                        className: "grid [grid-template-columns:175px_1fr] padding-y-large gap-xsmall",
                        labelClassName: "padding-top-small",
                        children: (0, g.jsxs)("div", {
                            className: "flex flex-col [flex:1] gap-xsmall",
                            children: [(0, g.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, g.jsx)(dJ.f, {
                                    id: "price-offset",
                                    label: "",
                                    placeholder: e("Placeholder.AmountAbovePriceFloor"),
                                    variant: "outlined",
                                    size: "small",
                                    value: s,
                                    onChange: L,
                                    fullWidth: !0
                                }), (0, g.jsx)(dK.f, {
                                    title: e("Tooltip.AmountAbovePriceFloor"),
                                    children: (0, g.jsx)(dD.f, {
                                        "aria-label": "price offset info",
                                        size: "small",
                                        children: (0, g.jsx)(dF.f, {})
                                    })
                                })]
                            }), (0, g.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, g.jsx)(dJ.f, {
                                    id: "price-floor-minimum",
                                    label: "",
                                    placeholder: e("Placeholder.DoNotPriceBelow"),
                                    variant: "outlined",
                                    size: "small",
                                    value: v,
                                    onChange: M,
                                    fullWidth: !0
                                }), (0, g.jsx)(dK.f, {
                                    title: e("Tooltip.MinimumPriceFloor"),
                                    children: (0, g.jsx)(dD.f, {
                                        "aria-label": "minimum price info",
                                        size: "small",
                                        children: (0, g.jsx)(dF.f, {})
                                    })
                                })]
                            })]
                        })
                    }), (0, g.jsx)(dS, {
                        label: e("Label.RegionalPricing"),
                        children: (0, g.jsx)(dI.f, {
                            checked: x,
                            onChange: () => y(a => !a),
                            "aria-label": "Regional Pricing"
                        })
                    }), (0, g.jsx)(dS, {
                        label: e("Label.SellInMarketplace"),
                        children: (0, g.jsx)(dI.f, {
                            checked: z,
                            onChange: () => {
                                let a = !z;
                                a || E("specific"), A(a)
                            },
                            "aria-label": "Sell in Marketplace"
                        })
                    }), (0, g.jsx)(dS, {
                        label: e("Label.SellInExperiences"),
                        children: (0, g.jsx)(dI.f, {
                            checked: B,
                            onChange: () => C(a => !a),
                            "aria-label": "Sell in experiences"
                        })
                    }), B && (0, g.jsxs)(g.Fragment, {
                        children: [(0, g.jsx)(dB.f, {}), (0, g.jsxs)("div", {
                            className: "padding-y-large",
                            children: [(0, g.jsxs)("div", {
                                className: "grid [grid-template-columns:175px_1fr] items-center",
                                children: [(0, g.jsx)("span", {
                                    className: "text-label-large",
                                    children: e("Label.ExperienceLocations")
                                }), (0, g.jsxs)(dH.f, {
                                    row: !0,
                                    value: D,
                                    onChange: a => {
                                        let b = a.target.value;
                                        ("all" === b || "specific" === b) && E(b)
                                    },
                                    className: "flex flex-row no-wrap gap-xsmall [margin-left:12px]",
                                    children: [(0, g.jsx)(dC.f, {
                                        value: "all",
                                        disabled: !z,
                                        control: (0, g.jsx)(dG.f, {
                                            "aria-label": e("Label.AllGames"),
                                            size: "small"
                                        }),
                                        label: e("Label.AllGames"),
                                        className: "margin-right-medium"
                                    }), (0, g.jsx)(dC.f, {
                                        value: "specific",
                                        control: (0, g.jsx)(dG.f, {
                                            "aria-label": e("Label.SpecificExperiences"),
                                            size: "small"
                                        }),
                                        label: e("Label.SpecificExperiences")
                                    })]
                                })]
                            }), "specific" === D && (0, g.jsxs)("div", {
                                className: "[margin-left:187px] [margin-top:10px]",
                                children: [(0, g.jsx)(dJ.f, {
                                    id: "place-ids",
                                    label: "",
                                    placeholder: e("Placeholder.EnterExperienceIDs"),
                                    variant: "outlined",
                                    size: "small",
                                    value: F,
                                    onChange: N,
                                    fullWidth: !0
                                }), (0, g.jsx)(dL.f, {
                                    variant: "caption",
                                    className: "[opacity:0.6] block [margin-top:4px]",
                                    children: (0, g.jsx)("span", {
                                        children: "".concat(F ? F.split(",").filter(Boolean).length : 0, "/").concat(5, " ").concat(e("Label.ExperiencesCount"))
                                    })
                                })]
                            })]
                        })]
                    })]
                }), (0, g.jsxs)("div", {
                    className: "flex padding-x-large padding-y-medium gap-small",
                    children: [(0, g.jsx)(dx.f, {
                        variant: "contained",
                        color: "primaryBrand",
                        onClick: K,
                        disabled: O,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: e("Action.Save")
                    }), (0, g.jsx)(dx.f, {
                        variant: "contained",
                        color: "secondary",
                        onClick: d,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: e("Action.Cancel")
                    })]
                })]
            })
        },
        dW = Object.values(Y.V),
        dX = Object.values(dp.W),
        dY = ["publishSettings"],
        dZ = a => {
            let {
                menuState: b
            } = a, {
                translate: c
            } = (0, o.A)(), {
                unifiedLogger: d
            } = (0, dt.X)(), {
                ready: e,
                value: f
            } = (0, n.f)(au.D), {
                isFetched: i
            } = (0, t._)(), [j, k] = (0, h.useState)(!1), [l, m] = (0, h.useState)(0), [p, r] = (0, h.useState)(!1), [s, w] = (0, h.useState)(!1), {
                sort: x,
                setSort: y,
                sortOrder: z,
                setSortOrder: A,
                isArchived: B,
                setIsArchived: C,
                isAgeRestrictedCollaboration: D,
                setIsAgeRestrictedCollaboration: E,
                isPublicOnly: G,
                setIsPublicOnly: H,
                isOnMarketplace: I,
                setIsOnMarketplace: J
            } = (0, as.f)(), [{
                filterIndex: K,
                publishSettings: L
            }] = (0, ac.f)(["filterIndex", "publishSettings"]), M = (0, h.useContext)(Q).isResolving, [, N] = (0, ac.f)(dY), O = (0, h.useMemo)(() => {
                let a = v.f.getAssetType(b);
                return a !== q.f.AllCatalogAsset || Number(K) > 0 ? a : ao.K
            }, [b, K]), P = aj(v.f.getAssetType(b)), R = P && f, T = (0, du.j)(L), U = !!R && i && !M && !p && ("true" === T || "1" === T);
            (0, h.useEffect)(() => {
                e && i && !M && void 0 !== T && (U || N({
                    publishSettings: null
                }, {
                    skipHistory: !0
                }))
            }, [e, M, i, U, T, N]);
            let V = (0, h.useCallback)(() => {
                    k(!1), U && (r(!0), N({
                        publishSettings: null
                    }, {
                        skipHistory: !0
                    }))
                }, [U, N]),
                {
                    isTaxonomyView: W,
                    isAvatarLooksView: X
                } = (0, dv.f)(),
                {
                    selection: Z
                } = (0, di.f)(W),
                $ = X || (null == Z ? void 0 : Z.lookType) !== void 0,
                {
                    isSortable: _,
                    isArchivable: aa
                } = (0, h.useMemo)(() => ({
                    isSortable: v.f.isAssetTypeSortable(O),
                    isArchivable: !$ && (v.f.isAssetTypeArchivable(O) || v.f.isAssetTypeDirectlyArchivable(O))
                }), [O, $]),
                ab = aa || P;
            (0, h.useEffect)(() => {
                P && !aa && B && C(!1)
            }, [P, aa, B, C]);
            let ad = !_ && !ab && O !== q.f.MyExperiences && O !== q.f.SharedExperiences,
                ae = (0, h.useCallback)(a => {
                    if (O === q.f.MyExperiences || O === q.f.SharedExperiences) dW.includes(a) && y(b => ({
                        ...b,
                        [q.f.Place]: a
                    }));
                    else dX.includes(a) && y(b => ({
                        ...b,
                        [O]: a
                    }))
                }, [y, O]),
                af = (0, h.useCallback)(() => {
                    A(a => a === S.f.Asc ? S.f.Desc : S.f.Asc)
                }, [A]),
                ag = (0, h.useCallback)(() => {
                    let a = !D;
                    d.logClickEvent({
                        eventName: bW.f.ImpactedExperiencesFilterClick,
                        parameters: {
                            page: "creations",
                            action: a ? "enable" : "disable",
                            assetType: O.toString()
                        }
                    }), E(a => !a)
                }, [d, D, O, E]),
                ah = O === q.f.MyExperiences || O === q.f.SharedExperiences,
                ai = (0, h.useMemo)(() => ah ? Object.values(Y.V).map(a => ({
                    value: a,
                    labelKey: u.s[a]
                })) : Object.values(dp.W).map(a => ({
                    value: a,
                    labelKey: u.R[a]
                })), [ah]),
                ak = (0, h.useMemo)(() => ah ? x[q.f.Place] : (0, dw.f)(O, x), [ah, x, O]);
            if (ad) return null;
            let al = O === q.f.MyExperiences || O === q.f.SharedExperiences || ab || O === q.f.MeshPart,
                am = O === q.f.MyExperiences || O === q.f.SharedExperiences,
                an = O === q.f.Decal || O === q.f.MeshPart,
                ap = !!R,
                aq = !ap && !!(O === q.f.MyExperiences || am || ab && O);
            return (0, g.jsxs)("div", {
                className: "flex flex-row justify-start items-center gap-large [flex-wrap:wrap] padding-left-medium max-large:[flex-grow:1] max-large:justify-between",
                children: [al && (0, g.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [aq && (0, g.jsx)("span", {
                        className: "text-body-large margin-right-[16px]",
                        children: c("Label.ShowPrefix")
                    }), O === q.f.MyExperiences && (0, g.jsx)(ds.f, {
                        size: "Large",
                        placement: "Start",
                        label: c("Label.Public"),
                        isChecked: G,
                        onCheckedChange: () => H(a => !a)
                    }), am && (0, g.jsx)(ds.f, {
                        size: "Large",
                        placement: "Start",
                        label: c("Label.Impacted"),
                        isChecked: D,
                        onCheckedChange: ag
                    }), ab && O && (0, g.jsx)(ds.f, {
                        size: "Large",
                        placement: "Start",
                        label: R ? c("Action.ShowArchived") : c("Label.Archived"),
                        isChecked: aa && B,
                        isDisabled: !aa,
                        onCheckedChange: () => C(a => !a)
                    }), ap && (0, g.jsxs)(g.Fragment, {
                        children: [(0, g.jsx)("span", {
                            className: "flex [height:20px] margin-x-[12px]",
                            children: (0, g.jsx)(dq.f, {
                                orientation: "vertical"
                            })
                        }), (0, g.jsxs)(dr.V, {
                            open: s,
                            onOpenChange: w,
                            children: [(0, g.jsx)(dr.J, {
                                asChild: !0,
                                children: (0, g.jsx)(F.f, {
                                    as: "button",
                                    icon: "icon-filled-gear",
                                    size: "Medium",
                                    variant: "Utility",
                                    isCircular: !0,
                                    ariaLabel: c("Label.Settings")
                                })
                            }), (0, g.jsx)(dr.T, {
                                side: "bottom",
                                align: "end",
                                ariaLabel: c("Label.Settings"),
                                children: (0, g.jsx)(cZ.k, {
                                    size: "Medium",
                                    children: (0, g.jsx)(cZ.T, {
                                        children: R && (0, g.jsx)(cZ.d, {
                                            value: "publish-settings",
                                            title: c("Action.StudioPublishSettings"),
                                            onSelect: () => {
                                                w(!1), m(a => a + 1), k(!0)
                                            }
                                        })
                                    })
                                })
                            })]
                        })]
                    }), an && (0, g.jsx)(ds.f, {
                        size: "Large",
                        placement: "Start",
                        label: c("Label.OnCreatorStore"),
                        isChecked: I,
                        onCheckedChange: () => J(a => !a)
                    })]
                }), _ && (0, g.jsxs)("div", {
                    className: "flex flex-row items-center gap-xsmall [flex-wrap:nowrap]",
                    children: [(0, g.jsx)(cY.x, {
                        size: "Medium",
                        ariaLabel: c("Label.SortBy"),
                        placeholder: c("Label.SortBy"),
                        value: ak,
                        onValueChange: ae,
                        children: (0, g.jsx)(cZ.k, {
                            children: ai.map(a => (0, g.jsx)(cZ.d, {
                                value: a.value,
                                title: c("Label.SortByOption", {
                                    sortOption: c(a.labelKey)
                                })
                            }, a.value))
                        })
                    }), (0, g.jsx)(F.f, {
                        as: "button",
                        size: "Medium",
                        variant: "Utility",
                        icon: z === S.f.Asc ? "icon-regular-arrow-wide-up" : "icon-regular-arrow-wide-down",
                        ariaLabel: c("Heading.SortOrder"),
                        onClick: af
                    })]
                }), (0, g.jsx)(dV, {
                    open: j || U,
                    onClose: V
                }, l)]
            })
        },
        d$ = a => {
            let {
                menuState: b,
                onMenuStateChange: c,
                group: d
            } = a, e = [q.f.UpcomingEvent, q.f.PastEvent, q.f.DraftEvent], f = !!b.submenuItem && e.includes(b.submenuItem.type);
            return (0, g.jsxs)(g.Fragment, {
                children: [b.menuItem.type === q.f.TShirt && (0, g.jsx)(aw, {}), (0, g.jsxs)("div", {
                    className: "flex justify-between padding-top-small",
                    children: [b.menuItem.type === q.f.TShirt && (0, g.jsx)(dh, {}), !f && (0, g.jsx)("div", {
                        className: "flex width-full padding-bottom-large [align-content:flex-start] [row-gap:12px] justify-between flex-row items-center wrap",
                        children: b.menuItem.type === q.f.Moments ? (0, g.jsxs)(g.Fragment, {
                            children: [(0, g.jsx)(dd, {}), (0, g.jsx)(da, {})]
                        }) : (0, g.jsxs)(g.Fragment, {
                            children: [b.submenuItem && (0, g.jsx)(dn, {
                                menuState: b,
                                onMenuStateChange: c,
                                group: d
                            }), (0, g.jsx)(dZ, {
                                menuState: b
                            })]
                        })
                    })]
                })]
            })
        };
    var d_ = a.i(396875),
        d0 = a.i(83560),
        d1 = a.i(576069),
        d2 = a.i(134817);
    let d3 = [],
        d4 = new Date(0).toISOString(),
        d5 = a => a.startsWith("Label.AbuseType."),
        d6 = a => {
            var b, c;
            return {
                momentId: a.uid,
                description: null != (b = a.description) ? b : "",
                experienceName: "",
                modifiedAt: null != (c = a.uploadedAt) ? c : d4,
                status: aH,
                moderation: {
                    violationUid: a.uid,
                    abuseTypeLabelKeys: a.abuseTypeLabelKeys,
                    ...null != a.uploadedAt ? {
                        uploadedAt: a.uploadedAt
                    } : {},
                    ...null != a.state ? {
                        state: a.state
                    } : {}
                }
            }
        },
        d7 = {
            VIOLATION_STATE_INITIATED: "VIOLATION_STATE_INITIATED",
            VIOLATION_STATE_APPEAL_ACTIVE: "VIOLATION_STATE_APPEAL_ACTIVE",
            VIOLATION_STATE_APPEAL_ACCEPTED: "VIOLATION_STATE_APPEAL_ACCEPTED",
            VIOLATION_STATE_APPEAL_DENIED: "VIOLATION_STATE_APPEAL_DENIED",
            VIOLATION_STATE_UNSPECIFIED: "VIOLATION_STATE_INITIATED",
            VIOLATION_STATE_EDUCATIONAL_PASS: "VIOLATION_STATE_INITIATED",
            VIOLATION_STATE_INACTIVE: "VIOLATION_STATE_INITIATED"
        };

    function d8(a) {
        return null != a.universeId ? a.universeId : "experienceId" in a && "number" == typeof a.experienceId ? a.experienceId : void 0
    }
    var d9 = a.i(423357),
        ea = a.i(613632);
    let eb = (a, b) => {
            let {
                user: c
            } = (0, R.f)(), {
                enabled: d,
                thumbnailUrl: e,
                videoUrl: f
            } = b, g = null == c ? void 0 : c.id, i = (0, h.useMemo)(() => e || f ? {
                thumbnailUrl: null != e ? e : "",
                videoUrl: null != f ? f : ""
            } : null, [e, f]), [j, k] = (0, h.useState)(null);
            return ((0, h.useEffect)(() => {
                if (i || null == g || !d || null == a || "" === a) return;
                let b = !1;
                return (async () => {
                    let c = {
                        draftId: a,
                        userId: g
                    };
                    b3(bY.LoadLocalVideoMedia, c);
                    try {
                        let d = await (async (a, b) => {
                            let c = aN(a, b),
                                d = aM.get(c);
                            if (d) return d;
                            let e = await aO(a, "readonly", a => a.get(b));
                            if (!aP(e)) return null;
                            let f = {
                                thumbnailUrl: URL.createObjectURL(e.thumbnailBlob),
                                videoUrl: URL.createObjectURL(e.videoBlob)
                            };
                            return aM.set(c, f), f
                        })(g, a);
                        b || (k(d), null != d && b4(bY.LoadLocalVideoMedia, c))
                    } catch (c) {
                        b0(bY.LoadLocalVideoMedia, c, {
                            draftId: a
                        }), b || k(null)
                    }
                })(), () => {
                    b = !0
                }
            }, [a, d, i, g]), i) ? i : d ? j : null
        },
        ec = "block width-full height-full max-w-full max-h-full object-contain",
        ed = a => {
            let {
                children: b
            } = a;
            return (0, g.jsx)("div", {
                className: "flex items-center justify-center radius-medium bg-surface-200 width-full shrink-0 overflow-hidden h-[240px]",
                "data-testid": "moments-video-preview-container",
                children: b
            })
        },
        ee = a => {
            let {
                thumbnailUrl: b,
                videoUrl: c
            } = a;
            return c ? (0, g.jsx)(ed, {
                children: (0, g.jsx)("video", {
                    "aria-label": "Moment video preview",
                    className: "radius-medium ".concat(ec),
                    controls: !0,
                    playsInline: !0,
                    poster: b,
                    src: c,
                    children: (0, g.jsx)("track", {
                        kind: "captions"
                    })
                })
            }) : b ? (0, g.jsx)(ed, {
                children: (0, g.jsx)("img", {
                    alt: "Moment thumbnail preview",
                    className: "radius-medium ".concat(ec),
                    src: b
                })
            }) : (0, g.jsx)(ed, {})
        },
        ef = (0, o.K)(a => {
            var b, c, d;
            let {
                moment: e,
                open: f,
                onOpenChange: i,
                onMomentMetadataChange: j,
                onPublish: k,
                onDelete: l,
                publishingDraftId: m = null,
                deletingMomentKey: n = null,
                isPublishDisabled: p = !1
            } = a, {
                translate: q
            } = (0, o.A)(), {
                locale: r
            } = (0, o.z)(), s = cD(), t = b8(r), [u, v] = (0, h.useState)(() => {
                var a, b, c, d;
                let f;
                return e && ((f = {
                    id: null != (d = d8(c = e)) ? d : 0,
                    name: c.experienceName
                }).id > 0 || (null != (a = null == (b = f.name) ? void 0 : b.length) ? a : 0) > 0) ? f : void 0
            }), [w, x] = (0, h.useState)(() => {
                var a;
                return null != (a = null == e ? void 0 : e.description) ? a : ""
            }), [y, z] = (0, h.useState)(), A = null != (b = null != y ? y : null == e ? void 0 : e.locale) ? b : t, B = (null == e ? void 0 : e.status) === aG && !0 === e.hasLocalVideo, C = eb((null == e ? void 0 : e.status) === aG ? e.draftId : null, {
                enabled: f && B,
                thumbnailUrl: null == e ? void 0 : e.thumbnailUrl,
                videoUrl: null == e ? void 0 : e.videoUrl
            }), D = (0, h.useCallback)(() => {
                e && !p && null == m && (null == k || k(e))
            }, [p, e, k, m]), E = (0, h.useCallback)(() => {
                e && n !== cE(e) && (null == l || l(e))
            }, [n, e, l]), F = (0, h.useCallback)(a => {
                e && a.id && a.name && (v(a), null == j || j(e, {
                    experienceId: a.id,
                    rootPlaceId: a.rootPlaceId,
                    experienceName: a.name
                }))
            }, [e, j]), G = (0, h.useCallback)(a => {
                x(a.target.value)
            }, []), H = (0, h.useCallback)(a => {
                z(a), e && a !== e.locale && (null == j || j(e, {
                    locale: a
                }))
            }, [e, j]), I = (0, h.useCallback)(() => {
                e && w !== e.description && (null == j || j(e, {
                    description: w
                }))
            }, [w, e, j]), J = (0, h.useCallback)(() => {
                I()
            }, [I]), K = (0, h.useCallback)(a => {
                a || I(), i(a)
            }, [I, i]);
            if (!e) return null;
            let L = cE(e),
                M = null != m && m === L,
                N = null != m,
                O = null != n && n === L,
                P = e.status === aE,
                Q = e.status === aG,
                R = Q && !M,
                S = !P && null != k && (Q && B || M),
                T = null != l,
                U = w.length >= 140;
            return (0, g.jsx)(d9.q, {
                open: f,
                onOpenChange: K,
                children: (0, g.jsxs)(d9.U, {
                    closeLabel: q("Action.Close"),
                    largeScreenVariant: "side",
                    children: [(0, g.jsx)(d9.L, {
                        children: q("Heading.EditMoment")
                    }), (0, g.jsxs)(d9.O, {
                        className: "flex flex-col gap-y-medium padding-top-small padding-bottom-large",
                        children: [(0, g.jsx)(ee, {
                            thumbnailUrl: null != (c = null == C ? void 0 : C.thumbnailUrl) ? c : e.thumbnailUrl,
                            videoUrl: null != (d = null == C ? void 0 : C.videoUrl) ? d : e.videoUrl
                        }), R ? (0, g.jsx)(g.Fragment, {
                            children: u ? (0, g.jsx)(cL, {
                                experience: u,
                                onChangeExperience: () => v(void 0)
                            }) : (0, g.jsx)(cX, {
                                onExperienceResolved: F
                            })
                        }) : u ? (0, g.jsxs)("div", {
                            className: "flex flex-col gap-y-xsmall width-full margin-top-small",
                            children: [(0, g.jsx)("span", {
                                className: "text-body-small content-muted",
                                children: q("CreateMomentModal.ExperienceInput.Label")
                            }), (0, g.jsx)(cL, {
                                experience: u,
                                hideTitle: !0
                            })]
                        }) : null, s ? (0, g.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: R ? (0, g.jsx)(c$, {
                                value: A,
                                onChange: H,
                                isDisabled: M
                            }) : (0, g.jsxs)(g.Fragment, {
                                children: [(0, g.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: q("CreateMomentModal.LanguageInput.Label")
                                }), (0, g.jsx)("span", {
                                    "data-testid": "edit-moment-content-language-readonly",
                                    children: b9(e.locale)
                                })]
                            })
                        }) : null, (0, g.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: R ? (0, g.jsxs)(g.Fragment, {
                                children: [(0, g.jsx)(ea.f, {
                                    id: "edit-moment-description-".concat(L),
                                    label: q("MomentsTable.Header.Description"),
                                    rows: 3,
                                    placeholder: q("MomentsTable.Placeholders.Description"),
                                    size: "Small",
                                    value: w,
                                    maxLength: 140,
                                    onBlur: J,
                                    onChange: G
                                }), (0, g.jsx)("span", {
                                    "aria-live": "polite",
                                    className: U ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                                    "data-testid": "edit-moment-description-char-count",
                                    children: "".concat(w.length, "/").concat(140)
                                })]
                            }) : (0, g.jsxs)(g.Fragment, {
                                children: [(0, g.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: q("MomentsTable.Header.Description")
                                }), (0, g.jsx)("span", {
                                    "data-testid": "edit-moment-description-readonly",
                                    children: w || "-"
                                })]
                            })
                        })]
                    }), (0, g.jsx)(d9.$, {
                        className: "width-full",
                        children: (0, g.jsxs)("div", {
                            className: "flex gap-small width-full",
                            children: [S ? (0, g.jsx)(ax.f, {
                                variant: "Emphasis",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: p || N,
                                isLoading: M,
                                onClick: D,
                                children: q("Action.Publish")
                            }) : null, T ? (0, g.jsx)(ax.f, {
                                variant: "Standard",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: O,
                                isLoading: O,
                                onClick: E,
                                children: (0, g.jsx)("span", {
                                    className: "content-action-alert",
                                    children: q("Action.Delete")
                                })
                            }) : null]
                        })
                    })]
                })
            })
        }, [ad.f.Creations, ad.f.Controls]);
    var eg = a.i(953271),
        eh = a.i(493924);
    let ei = a => {
        let {
            onCreateClick: b
        } = a, {
            translate: c
        } = (0, o.A)();
        return (0, g.jsx)(eh.U, {
            title: c("Heading.ReachPlayersDirectlyInMoments"),
            size: "large",
            illustration: "videos",
            description: (0, g.jsxs)(g.Fragment, {
                children: [c("Description.UploadExternalVideosToMoments"), " ", (0, g.jsx)(eg.f, {
                    "aria-label": c("Label.LearnMore"),
                    href: df.T,
                    target: "_blank",
                    rel: "noopener noreferrer",
                    variant: "Inline",
                    underline: "always",
                    isExternal: !1,
                    children: c("Label.LearnMore")
                })]
            }),
            children: (0, g.jsx)(ax.f, {
                variant: "Emphasis",
                size: "Large",
                type: "button",
                onClick: b,
                children: c("Action.CreateMoments")
            })
        })
    };
    var ej = a.i(260022),
        ek = a.i(829238),
        el = a.i(590404),
        em = a.i(125677),
        en = a.i(20227),
        eo = a.i(494601);
    let ep = {
            [aE]: "bg-system-success",
            [aF]: "bg-system-warning",
            [aG]: "bg-surface-300"
        },
        eq = {
            VIOLATION_STATE_INITIATED: "bg-system-alert",
            VIOLATION_STATE_APPEAL_ACTIVE: "bg-system-warning",
            VIOLATION_STATE_APPEAL_ACCEPTED: "bg-system-success",
            VIOLATION_STATE_APPEAL_DENIED: "bg-system-alert"
        },
        er = "text/plain",
        es = a => {
            let {
                moment: b
            } = a, c = (() => {
                let {
                    ready: a,
                    value: b
                } = (0, n.f)(w.s);
                return a && null != b && b
            })(), {
                translate: d
            } = (0, o.A)(), {
                createMomentShareLink: e,
                isCreatingMomentShareLink: f
            } = function() {
                let {
                    mutateAsync: a,
                    isPending: b
                } = (0, a5.f)({
                    mutationFn: a => cB.createStaticLink(a)
                });
                return {
                    createMomentShareLink: (0, h.useCallback)(b => a(b), [a]),
                    isCreatingMomentShareLink: b
                }
            }(), i = (0, h.useRef)(!1), j = d("Action.CopyMomentLink"), k = d("Message.MomentLinkCopied"), l = d("Message.MomentLinkCopyFailed"), m = (0, h.useCallback)(async () => {
                if (i.current || b.status !== aE || !b.feedItemId) return;
                i.current = !0;
                let a = {
                    momentId: b.momentId,
                    feedItemId: b.feedItemId
                };
                b3(bY.CopyShareLink, a);
                try {
                    if (!("clipboard" in navigator)) throw Error("Clipboard API is unavailable");
                    let c = e({
                        momentId: b.momentId,
                        feedItemId: b.feedItemId
                    });
                    await Promise.all([c, (async a => {
                        if ("u" < typeof ClipboardItem || "function" != typeof navigator.clipboard.write) return a.then(a => navigator.clipboard.writeText(a));
                        let b = a.then(a => new Blob([a], {
                            type: er
                        }));
                        return b.catch(() => {}), navigator.clipboard.write([new ClipboardItem({
                            [er]: b
                        })])
                    })(c)]), b4(bY.CopyShareLink, a), (0, d0.c)({
                        title: k
                    })
                } catch (b) {
                    b0(bY.CopyShareLink, b, a), (0, d0.c)({
                        title: l
                    })
                } finally {
                    i.current = !1
                }
            }, [e, k, l, b]);
            return c && b.status === aE && b.feedItemId ? (0, g.jsx)(el.W, {
                position: "top-center",
                title: j,
                children: (0, g.jsx)(el.y, {
                    asChild: !0,
                    children: (0, g.jsx)(F.f, {
                        ariaLabel: j,
                        icon: "icon-regular-chain-link",
                        isDisabled: f,
                        size: "Small",
                        type: "button",
                        variant: "Utility",
                        onClick: m
                    })
                })
            }) : null
        },
        et = a => {
            let {
                label: b,
                dotClassName: c
            } = a;
            return (0, g.jsxs)("span", {
                className: "inline-flex items-center gap-xsmall",
                children: [(0, g.jsx)("span", {
                    "aria-hidden": !0,
                    className: "size-[8px] radius-circle shrink-0 ".concat(c),
                    "data-testid": "moment-status-dot"
                }), (0, g.jsx)("span", {
                    children: b
                })]
            })
        };
    var eu = a.i(458451),
        ev = a.i(218701),
        ew = a.i(363717);
    let ex = (0, o.K)(a => {
            let b, {
                    moment: c
                } = a,
                {
                    translate: d
                } = (0, o.A)(),
                {
                    user: e
                } = (0, eu.s)(),
                f = c.status === aG,
                i = f && !0 === c.hasLocalVideo,
                j = eb(f ? c.draftId : null, {
                    enabled: i,
                    thumbnailUrl: c.thumbnailUrl,
                    videoUrl: c.videoUrl
                }),
                {
                    assetId: k
                } = c,
                [l, m] = (0, h.useState)(!1),
                n = d("Label.MomentVideoPreview"),
                p = !!(null == j ? void 0 : j.videoUrl) || null != k,
                q = (0, h.useCallback)(() => {
                    p && m(!0)
                }, [p]),
                r = (0, h.useCallback)(() => {
                    m(!1)
                }, []);
            b = (null == j ? void 0 : j.thumbnailUrl) ? (0, g.jsx)("img", {
                alt: "",
                className: "radius-small [object-fit:cover]",
                "data-testid": "moment-video-thumbnail-image",
                height: 48,
                src: j.thumbnailUrl,
                width: 48
            }) : null != k ? (0, g.jsx)("div", {
                className: "radius-small clip size-[48px]",
                "data-testid": "moment-video-thumbnail-image",
                children: (0, g.jsx)(ev.x, {
                    alt: "",
                    containerClass: "block",
                    imgClassName: "[object-fit:cover]",
                    returnPolicy: ev.X.PlaceHolder,
                    targetId: k,
                    type: ev.V.assetThumbnail
                })
            }) : (0, g.jsx)("div", {
                "aria-hidden": !0,
                className: "radius-small bg-surface-200 size-[48px]"
            });
            let s = null;
            return ((null == j ? void 0 : j.videoUrl) ? s = (0, g.jsx)("video", {
                "aria-label": n,
                autoPlay: !0,
                className: "radius-medium block max-width-[500px] max-height-[500px]",
                loop: !0,
                muted: !0,
                playsInline: !0,
                src: j.videoUrl
            }) : null != k && (s = (0, g.jsx)("div", {
                "aria-label": n,
                className: "radius-medium clip max-width-[500px] max-height-[500px] bg-surface-200",
                children: (0, g.jsx)(ew.g, {
                    cmcdInstanceType: ew.Q.CreatorDashboard,
                    cmcdUserId: null == e ? void 0 : e.id,
                    videoAssetId: String(k),
                    environment: "production",
                    src: void 0,
                    autoPlay: !0,
                    disableControls: !0,
                    loop: !0,
                    muted: !0
                })
            })), p) ? (0, g.jsxs)(dr.V, {
                open: l,
                onOpenChange: m,
                children: [(0, g.jsx)(dr.r, {
                    asChild: !0,
                    children: (0, g.jsx)("button", {
                        "aria-label": n,
                        className: "padding-none bg-none stroke-none",
                        type: "button",
                        onPointerEnter: q,
                        onPointerLeave: r,
                        onFocus: q,
                        onBlur: r,
                        children: b
                    })
                }), (0, g.jsx)(dr.T, {
                    align: "start",
                    ariaLabel: n,
                    className: "outline-none",
                    side: "bottom",
                    children: s
                })]
            }) : b
        }, [ad.f.Creations]),
        ey = [10, 25, 50],
        ez = {
            [aE]: "MomentsTable.Pills.Active",
            [aF]: "MomentsTable.Pills.Pending",
            [aG]: "MomentsTable.Pills.Draft"
        },
        eA = {
            VIOLATION_STATE_INITIATED: "MomentsTable.Status.Removed",
            VIOLATION_STATE_APPEAL_ACTIVE: "MomentsTable.Status.AppealReceived",
            VIOLATION_STATE_APPEAL_ACCEPTED: "MomentsTable.Status.AppealAccepted",
            VIOLATION_STATE_APPEAL_DENIED: "MomentsTable.Status.AppealDenied"
        },
        eB = {
            [aE]: "MomentsTable.NoActiveMoments",
            [aG]: "MomentsTable.NoDraftMoments",
            [aH]: "MomentsTable.NoRemovedMoments"
        },
        eC = a => {
            let {
                moment: b,
                disabled: c,
                onBlur: d
            } = a, {
                translate: e
            } = (0, o.A)(), f = cE(b), [i, j] = (0, h.useState)(b.description), k = i.length >= 140, l = (0, h.useCallback)(a => {
                j(a.target.value)
            }, []), m = (0, h.useCallback)(a => {
                d(b, a)
            }, [b, d]);
            return (0, g.jsxs)("div", {
                className: "flex width-full flex-col gap-y-xsmall",
                children: [(0, g.jsx)(cM.f, {
                    id: "moment-description-".concat(f),
                    "aria-label": e("MomentsTable.Header.Description"),
                    value: i,
                    isDisabled: c,
                    maxLength: 140,
                    placeholder: e("MomentsTable.Placeholders.Description"),
                    size: "Small",
                    onBlur: m,
                    onChange: l
                }), (0, g.jsx)("span", {
                    "aria-live": "polite",
                    className: k ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                    "data-testid": "moment-description-char-count-".concat(f),
                    children: "".concat(i.length, "/").concat(140)
                })]
            })
        },
        eD = a => {
            let b, c, {
                    moment: d,
                    editLabel: e,
                    publishingDraftId: f,
                    isPublishDisabled: i,
                    showMomentDetailColumns: j,
                    showContentLanguageColumn: k,
                    showModerationColumns: l,
                    moreDetailsLabel: m,
                    reportAppealsUrl: n,
                    onEditMoment: p,
                    onDescriptionBlur: q,
                    onPublishMoment: r
                } = a,
                {
                    translate: s,
                    translateWithNamespace: t
                } = (0, o.A)(),
                {
                    locale: u
                } = (0, o.z)(),
                v = cE(d),
                w = d.status === aG,
                x = d.status === aH ? d.moderation : void 0,
                y = (0, h.useCallback)(() => {
                    p(d)
                }, [d, p]),
                z = (0, h.useCallback)(() => {
                    d.status === aG && (null == r || r(d.draftId))
                }, [d, r]),
                A = (0, h.useMemo)(() => {
                    var a;
                    if (!l) return null;
                    let b = (null != (a = null == x ? void 0 : x.abuseTypeLabelKeys) ? a : []).filter(d5);
                    return (b.length > 0 ? b : ["Label.AbuseType.Other"]).map(a => t(ad.f.NotApproved, a)).join(", ")
                }, [x, l, t]),
                B = null != x ? (b = x.violationUid, n ? "".concat(n, "#/v/").concat(encodeURIComponent(b)) : null) : null,
                C = null != (c = null == x ? void 0 : x.state) ? d7[c] : "VIOLATION_STATE_INITIATED",
                D = d.status === aH ? eA[C] : ez[d.status],
                E = d.status === aH ? eq[C] : ep[d.status],
                G = (0, g.jsx)(ek.d, {
                    children: (0, g.jsx)(et, {
                        label: s(D),
                        dotClassName: E
                    })
                });
            return (0, g.jsxs)(ek.N, {
                isHoverable: !0,
                "data-testid": "moment-row-".concat(v),
                children: [(0, g.jsx)(ek.d, {
                    children: (0, g.jsx)(ex, {
                        moment: d
                    })
                }), j ? (0, g.jsxs)(g.Fragment, {
                    children: [(0, g.jsx)(ek.d, {
                        children: d.experienceName
                    }), (0, g.jsx)(ek.d, {
                        children: d.status === aE ? (0, g.jsx)("span", {
                            "data-testid": "moment-description-".concat(v),
                            children: d.description || "-"
                        }) : (0, g.jsx)(eC, {
                            moment: d,
                            disabled: null != f && f === v,
                            onBlur: q
                        }, "moment-description-".concat(v, "-").concat(d.modifiedAt))
                    })]
                }) : null, k ? (0, g.jsx)(ek.d, {
                    children: (0, g.jsx)("span", {
                        "data-testid": "moment-content-language-".concat(v),
                        children: b9(d.locale)
                    })
                }) : null, l ? (0, g.jsxs)(g.Fragment, {
                    children: [(0, g.jsx)(ek.d, {
                        children: (0, g.jsx)("span", {
                            "data-testid": "moment-description-".concat(v),
                            children: d.description || "-"
                        })
                    }), (0, g.jsx)(ek.d, {
                        children: (0, g.jsx)("span", {
                            "data-testid": "moment-upload-time-".concat(v),
                            children: (null == x ? void 0 : x.uploadedAt) != null && ((a, b) => {
                                let c = new Date(a),
                                    d = c.getTime();
                                if (Number.isNaN(d) || 0 === d) return "";
                                let e = Intl.DateTimeFormat().resolvedOptions().timeZone,
                                    f = new Intl.DateTimeFormat(b.toString(), {
                                        weekday: "short",
                                        month: "short",
                                        day: "numeric",
                                        hour: "numeric",
                                        minute: "2-digit",
                                        hour12: !0,
                                        timeZone: e
                                    }).formatToParts(c),
                                    g = a => {
                                        var b, c;
                                        return null != (b = null == (c = f.find(b => b.type === a)) ? void 0 : c.value) ? b : ""
                                    },
                                    h = g("dayPeriod").toUpperCase();
                                return "".concat(g("weekday"), ", ").concat(g("month"), " ").concat(g("day"), ", ").concat(g("hour"), ":").concat(g("minute")).concat(h)
                            })(x.uploadedAt, null != u ? u : o.v.English) || "-"
                        })
                    }), (0, g.jsx)(ek.d, {
                        children: (0, g.jsx)("span", {
                            "data-testid": "moment-moderation-reason-".concat(v),
                            children: A
                        })
                    }), G, (0, g.jsx)(ek.d, {
                        align: "end",
                        children: null != B ? (0, g.jsx)(el.W, {
                            position: "top-center",
                            title: m,
                            children: (0, g.jsx)(el.y, {
                                asChild: !0,
                                children: (0, g.jsx)(F.f, {
                                    as: "a",
                                    href: B,
                                    target: "_blank",
                                    rel: "noopener noreferrer",
                                    ariaLabel: m,
                                    icon: "icon-regular-arrow-up-right-from-square",
                                    size: "Small",
                                    variant: "Utility",
                                    "data-testid": "moment-violation-details-".concat(v)
                                })
                            })
                        }) : null
                    })]
                }) : (0, g.jsxs)(g.Fragment, {
                    children: [G, (0, g.jsx)(ek.d, {
                        align: "end",
                        children: (0, g.jsxs)("div", {
                            className: "inline-flex items-center gap-xsmall",
                            children: [(0, g.jsx)(es, {
                                moment: d
                            }), (0, g.jsx)(el.W, {
                                position: "top-center",
                                title: e,
                                children: (0, g.jsx)(el.y, {
                                    asChild: !0,
                                    children: (0, g.jsx)(F.f, {
                                        ariaLabel: e,
                                        icon: "icon-regular-pencil",
                                        size: "Small",
                                        type: "button",
                                        variant: "Utility",
                                        onClick: y
                                    })
                                })
                            }), w && !0 === d.hasLocalVideo && r ? (0, g.jsx)(ax.f, {
                                size: "Small",
                                type: "button",
                                variant: "Standard",
                                isDisabled: i || null != f,
                                onClick: z,
                                children: s("Action.Publish")
                            }) : null]
                        })
                    })]
                })]
            })
        },
        eE = (0, o.K)(a => {
            let {
                moments: b,
                onEditMoment: c,
                onMomentMetadataChange: d,
                onPublishMoment: e,
                publishingDraftId: f = null,
                isPublishDisabled: i = !1,
                isLoadingMoreMoments: j = !1,
                hasNextPage: k = !1,
                fetchNextPage: l,
                serverPageSize: m = 25
            } = a, {
                translate: n,
                translateWithNamespace: p
            } = (0, o.A)(), {
                classes: {
                    gridContainer: q,
                    createButtonContainer: r
                }
            } = (0, eo.f)(), {
                statusTab: s
            } = cI(), t = cD(), u = s === aE, v = s === aH, w = !v, x = t && !v, y = (0, h.useMemo)(() => s === aG ? b.filter(a => a.status === aG || a.status === aF) : b.filter(a => a.status === s), [b, s]), {
                page: z,
                rowsPerPage: A,
                onPageChange: B,
                onRowsPerPageChange: C
            } = (0, en.f)({
                count: y.length,
                initialRowsPerPage: 10,
                resetKey: s
            }), {
                currentPage: D
            } = (0, em.f)(y, {
                page: z,
                rowsPerPage: A,
                hasNextPage: !!u && k,
                fetchNextPage: u ? l : void 0,
                fetchLimit: m
            }), E = (0, h.useCallback)((a, b) => {
                let c = b.target.value;
                c !== a.description && d(a, {
                    description: c
                })
            }, [d]), F = (0, h.useCallback)(a => {
                B(void 0, a)
            }, [B]), G = n("Action.Edit"), I = p(ad.f.OAuth, "Label.OAuthMoreDetails"), J = (0, ej.h)("reportAppealsUrl", "production", "global"), K = (0, g.jsx)(ek.U, {
                children: n("MomentsTable.Header.Status")
            }), L = 3 + 2 * !!w + +!!x + 3 * !!v;
            return (0, g.jsx)("div", {
                className: q,
                children: (0, g.jsx)("div", {
                    className: (0, H.q)(r, "flex flex-col gap-xlarge width-full self-stretch"),
                    children: (0, g.jsxs)("div", {
                        className: "flex flex-col gap-y-medium width-full",
                        children: [(0, g.jsxs)(ek.s, {
                            className: "width-full",
                            variant: "Framed",
                            children: [(0, g.jsx)(ek.E, {
                                children: (0, g.jsxs)(ek.N, {
                                    children: [(0, g.jsx)(ek.U, {
                                        children: n("MomentsTable.Header.Moments")
                                    }), w ? (0, g.jsxs)(g.Fragment, {
                                        children: [(0, g.jsx)(ek.U, {
                                            children: n("MomentsTable.Header.ExperienceName")
                                        }), (0, g.jsx)(ek.U, {
                                            children: n("MomentsTable.Header.Description")
                                        })]
                                    }) : null, x ? (0, g.jsx)(ek.U, {
                                        children: n("CreateMomentModal.LanguageInput.Label")
                                    }) : null, v ? (0, g.jsxs)(g.Fragment, {
                                        children: [(0, g.jsx)(ek.U, {
                                            children: n("MomentsTable.Header.Description")
                                        }), (0, g.jsx)(ek.U, {
                                            children: p(ad.f.AppealsPortal, "Label.UploadTime")
                                        }), (0, g.jsx)(ek.U, {
                                            children: n("TableHeader.Reason")
                                        }), K, (0, g.jsx)(ek.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    }) : (0, g.jsxs)(g.Fragment, {
                                        children: [K, (0, g.jsx)(ek.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    })]
                                })
                            }), (0, g.jsx)(ek.z, {
                                children: 0 === y.length ? (0, g.jsx)(ek.N, {
                                    children: (0, g.jsx)(ek.d, {
                                        colSpan: L,
                                        align: "center",
                                        className: "padding-y-xxlarge",
                                        children: j && s !== aH ? (0, g.jsx)($.f, {
                                            ariaLabel: n("Label.Loading"),
                                            size: "Medium",
                                            variant: "Indeterminate"
                                        }) : (0, g.jsx)("span", {
                                            className: "text-body-medium content-muted block padding-y-xxlarge",
                                            "data-testid": "moments-table-empty-filter-message",
                                            children: n(eB[s])
                                        })
                                    })
                                }) : D.map(a => (0, g.jsx)(eD, {
                                    moment: a,
                                    editLabel: G,
                                    publishingDraftId: f,
                                    isPublishDisabled: i,
                                    showMomentDetailColumns: w,
                                    showContentLanguageColumn: x,
                                    showModerationColumns: v,
                                    moreDetailsLabel: I,
                                    reportAppealsUrl: J,
                                    onEditMoment: c,
                                    onDescriptionBlur: E,
                                    onPublishMoment: e
                                }, cE(a)))
                            })]
                        }), y.length > 0 ? (0, g.jsx)(ek.c, {
                            paginationAriaLabel: "Pagination",
                            page: z,
                            rowsPerPage: A,
                            totalRows: y.length,
                            rowsPerPageOptions: ey,
                            onPageChange: F,
                            onRowsPerPageChange: C
                        }) : null]
                    })
                })
            })
        }, [ad.f.Creations, ad.f.Controls, ad.f.NotApproved, ad.f.AppealsPortal, ad.f.OAuth]),
        eF = (0, o.K)(a => {
            let {
                onRetry: b
            } = a, {
                translate: c
            } = (0, o.A)();
            return (0, g.jsx)(ay.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Error",
                hasCloseAffordance: !1,
                primaryActionLabel: c("Action.FailedToLoadPage"),
                onPrimaryAction: b,
                "data-testid": "moments-creator-eligibility-error-banner",
                children: (0, g.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, g.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: c("Heading.GenericError")
                    }), (0, g.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: c("Message.FailedToLoadPage")
                    })]
                })
            })
        }, [ad.f.Error]);
    var eG = a.i(917852);
    let eH = () => {
            window.open(eG.Y, "_blank", "noopener,noreferrer")
        },
        eI = (0, o.K)(() => {
            let {
                translate: a
            } = (0, o.A)();
            return (0, g.jsx)(ay.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Warning",
                hasCloseAffordance: !1,
                primaryActionLabel: a("Label.VerifyId"),
                onPrimaryAction: eH,
                "data-testid": "moments-id-verification-banner",
                children: (0, g.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, g.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: a("Heading.MomentsIdVerificationRequired")
                    }), (0, g.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: a("Message.MomentsIdVerificationRequired")
                    })]
                })
            })
        }, [ad.f.Creations]),
        eJ = () => {
            var a;
            (() => {
                let {
                    user: a
                } = (0, R.f)(), b = null == a ? void 0 : a.id;
                (0, h.useEffect)(() => () => {
                    void 0 !== b && (() => {
                        for (let a of aM.keys()) {
                            let b = aM.get(a);
                            b && (URL.revokeObjectURL(b.thumbnailUrl), URL.revokeObjectURL(b.videoUrl), aM.delete(a))
                        }
                    })()
                }, [b])
            })();
            let {
                translate: b
            } = (0, o.A)(), {
                user: c
            } = (0, R.f)(), d = null == c ? void 0 : c.id, {
                data: e,
                isLoading: f,
                isError: i,
                refetch: j
            } = (0, d1.C)(), k = null != (a = null == e ? void 0 : e.creatorEligibility.includes(d_._.IdVerified)) && a, l = f || i || !k, m = !f && !i && !k, n = (0, h.useCallback)(() => {
                j()
            }, [j]), [p, q] = (0, h.useState)(!1), [r, s] = (0, h.useState)(null), [t, u] = (0, h.useState)({}), {
                moments: v,
                updateMoment: w,
                removeMoment: x
            } = a1(), {
                publishMoment: y,
                publishingDraftId: z,
                isPublishing: A
            } = function() {
                var a;
                let {
                    translate: b
                } = (0, o.A)(), {
                    locale: c
                } = (0, o.z)(), d = cD(), {
                    user: e
                } = (0, R.f)(), f = null == e ? void 0 : e.id, {
                    mutateAsync: g,
                    isPending: i,
                    variables: j
                } = (0, a5.f)({
                    mutationFn: async a => {
                        let {
                            moment: e
                        } = a;
                        if (null == f) throw Error("Authenticated user is required to publish a moment");
                        let g = await async function(a, b) {
                            var c, d;
                            let e, f = await aO(a, "readonly", a => a.get(b));
                            if (!aP(f)) return null;
                            let {
                                videoBlob: g
                            } = f;
                            return new File([g], (e = null == (d = (c = f).fileName) ? void 0 : d.trim()) ? e : c.videoBlob.type.includes("quicktime") ? "moment.mov" : "moment.mp4", {
                                type: g.type || "video/mp4"
                            })
                        }(f, e.draftId);
                        if (!g) throw Error("Local moment video is required before publishing");
                        return await async function(a) {
                            if (!a.moment.experienceId) throw Error("Moment experience is required before publishing");
                            if (0 === a.file.size) throw Error("Moment video file must not be empty");
                            return async function(a) {
                                var b, c, d, e, f, g;
                                let {
                                    moment: h,
                                    file: i,
                                    displayName: j,
                                    uiLocale: k,
                                    sendVideoContentLanguage: l = !0
                                } = a, m = await async function(a) {
                                    let b = URL.createObjectURL(a),
                                        c = document.createElement("video");
                                    try {
                                        return await new Promise((a, d) => {
                                            c.preload = "metadata", c.muted = !0, c.playsInline = !0, c.addEventListener("loadedmetadata", () => {
                                                let b = c.duration;
                                                !Number.isFinite(b) || b <= 0 ? d(Error("Video duration is unavailable")) : a(b)
                                            }, {
                                                once: !0
                                            }), c.addEventListener("error", () => {
                                                d(Error("Failed to load video duration"))
                                            }, {
                                                once: !0
                                            }), c.src = b
                                        })
                                    } finally {
                                        URL.revokeObjectURL(b), c.removeAttribute("src"), c.load()
                                    }
                                }(i), n = await async function(a) {
                                    let b = cw.md5.create();
                                    for (let c = 0; c < a.size; c += 5242880) {
                                        let d = Math.min(c + 5242880, a.size);
                                        b.update(await a.slice(c, d).arrayBuffer())
                                    }
                                    return b.hex()
                                }(i), o = {
                                    caption: h.description,
                                    ...l ? {
                                        contentLanguage: (null != (g = h.locale) ? g : b8(k)).toLowerCase()
                                    } : {},
                                    primaryCta: {
                                        experience: {
                                            universeId: h.experienceId,
                                            placeId: h.rootPlaceId
                                        }
                                    }
                                }, p = await bT.postsCreatePost({
                                    postsCreatePostRequest: {
                                        common: o,
                                        influencerVideoPost: {
                                            video: {
                                                encryptedCreationContext: "",
                                                file: {
                                                    contentType: "" !== i.type ? i.type : i.name.toLowerCase().endsWith(".mov") ? "video/quicktime" : "video/mp4",
                                                    filesizeBytes: i.size,
                                                    md5Checksum: n,
                                                    chunkPlan: function(a) {
                                                        let b = [];
                                                        for (let c = 0; c < a; c += 5242880) b.push(Math.min(5242880, a - c));
                                                        return b
                                                    }(i.size)
                                                },
                                                displayName: j,
                                                description: h.description
                                            },
                                            durationSeconds: m
                                        }
                                    }
                                }), q = null == (d = p.post) ? void 0 : d.operationId;
                                if (null == q || "" === q) throw Error("Publish operation id is missing from the response");
                                let r = null != (b = null == (e = p.uploads) ? void 0 : e.find(a => a.role === cx)) ? b : null == (f = p.uploads) ? void 0 : f[0];
                                if (!(null == r ? void 0 : r.operationId)) throw Error("Create post response is missing the video upload target");
                                let s = null != (c = r.uploadUrls) ? c : [];
                                if (0 === s.length) throw Error("Create post response did not return any upload URLs");
                                let t = await async function(a, b) {
                                    let c = [];
                                    for (let [f, g] of a.entries()) {
                                        var d, e;
                                        let a = null != (d = g.chunkNum) ? d : f + 1;
                                        if (!g.url) throw Error("Pre-signed upload URL is missing for video chunk ".concat(a));
                                        let h = Number(g.contentStart),
                                            i = Number(g.contentLength),
                                            j = b.slice(h, h + i);
                                        if (j.size !== i) throw Error("Video chunk ".concat(a, " size mismatch: expected ").concat(i, " bytes, got ").concat(j.size));
                                        let k = await fetch(g.url, {
                                            method: null != (e = g.httpVerb) ? e : "PUT",
                                            body: j
                                        });
                                        if (!k.ok) throw Error("Failed to upload video chunk ".concat(a, ": ").concat(k.status, " ").concat(k.statusText));
                                        let l = k.headers.get("ETag");
                                        if (!l) throw Error("Missing ETag for video chunk ".concat(a));
                                        c.push({
                                            chunkNum: a,
                                            eTag: l.replaceAll(/["']/g, "")
                                        })
                                    }
                                    return c
                                }(s, i);
                                return await bT.postsCompletePost({
                                    postsCompletePostRequest: {
                                        uploads: [{
                                            role: cx,
                                            operationId: r.operationId,
                                            parts: t
                                        }]
                                    }
                                }), {
                                    operationId: q
                                }
                            }(a)
                        }({
                            moment: e,
                            file: g,
                            userId: f,
                            uiLocale: c,
                            sendVideoContentLanguage: d,
                            displayName: b("Label.PublishMomentDisplayName") || "Creator Hub Moment"
                        }), e
                    }
                });
                return {
                    publishMoment: (0, h.useCallback)(a => g({
                        moment: a
                    }), [g]),
                    publishingDraftId: i && null != (a = null == j ? void 0 : j.moment.draftId) ? a : null,
                    isPublishing: i
                }
            }(), B = (0, h.useRef)(!1), {
                deleteMoment: C,
                deletingMomentKey: D
            } = function() {
                let {
                    user: a
                } = (0, R.f)(), b = (0, a2.d)(), c = null == a ? void 0 : a.id, d = cC(), {
                    mutateAsync: e,
                    isPending: f,
                    variables: g
                } = (0, a5.f)({
                    mutationFn: a => {
                        let {
                            moment: b
                        } = a;
                        return async function(a) {
                            let {
                                feedItemId: b,
                                momentId: c,
                                useFeedItemId: d = !1
                            } = a;
                            if (d) {
                                if (null == b || "" === b) throw Error("Moment feed item id is required before deleting");
                                await bT.momentsDeleteMomentByFeedItem({
                                    feedItemId: b
                                });
                                return
                            }
                            if (null == c || "" === c) throw Error("Moment id is required before deleting");
                            await bT.momentsDeleteMoment({
                                momentId: c
                            })
                        }({
                            momentId: b.momentId,
                            feedItemId: b.feedItemId,
                            useFeedItemId: d
                        })
                    },
                    onSuccess: (a, e) => {
                        let {
                            moment: f
                        } = e;
                        null != c && function(a, b, c) {
                            let d = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                            a.setQueryData(cG(b, d), a => (null == a ? void 0 : a.pages.length) ? {
                                ...a,
                                pages: a.pages.map(a => ({
                                    ...a,
                                    moments: a.moments.filter(a => cE(a) !== c)
                                }))
                            } : a)
                        }(b, c, cE(f), d)
                    }
                });
                return {
                    deleteMoment: (0, h.useCallback)(a => e({
                        moment: a
                    }), [e]),
                    deletingMomentKey: f && null != g ? cE(g.moment) : null,
                    isDeleting: f
                }
            }(), {
                statusTab: E
            } = cI(), F = cH(), {
                serverMoments: G,
                isAllServerMomentsLoaded: H,
                hasNextPage: I,
                fetchNextPage: J,
                error: K,
                isPending: L,
                isFetchingNextPage: M,
                isFetchNextPageError: N,
                errorUpdatedAt: O,
                loadedPageCount: P,
                refetch: Q,
                serverPageSize: S
            } = function() {
                var a;
                let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 25,
                    {
                        data: c,
                        error: d,
                        isPending: e,
                        refetch: f,
                        fetchNextPage: g,
                        hasNextPage: i,
                        isFetchingNextPage: j,
                        isFetchNextPageError: k,
                        errorUpdatedAt: l
                    } = function() {
                        let {
                            user: a
                        } = (0, R.f)(), b = null == a ? void 0 : a.id, c = cC();
                        return (0, a4.f)({
                            queryKey: cG(b, c),
                            queryFn: null != b ? a => {
                                let {
                                    pageParam: d
                                } = a;
                                return ce(b, d, c)
                            } : a3.V,
                            initialPageParam: {
                                pageNumber: 1
                            },
                            getNextPageParam: (a, b) => a.paginationContext ? {
                                paginationContext: a.paginationContext,
                                pageNumber: b.length + 1
                            } : void 0,
                            enabled: null != b
                        })
                    }(),
                    m = (0, h.useMemo)(() => c ? function(a) {
                        let b = new Map;
                        for (let c of a)
                            for (let a of c.moments) b.set(cE(a), a);
                        return [...b.values()]
                    }(c.pages) : d3, [c]),
                    n = null != (a = null == c ? void 0 : c.pages.length) ? a : 0,
                    o = (0, h.useCallback)(() => {
                        g({
                            cancelRefetch: !1,
                            throwOnError: !1
                        })
                    }, [g]),
                    p = i && !k;
                (0, d2.f)({
                    hasNextPage: p,
                    fetchNextPage: o,
                    disabled: e
                });
                let q = !p && !e && !j;
                return (0, h.useMemo)(() => ({
                    serverMoments: m,
                    isAllServerMomentsLoaded: q,
                    hasNextPage: p,
                    fetchNextPage: o,
                    error: d,
                    isPending: e,
                    isFetchingNextPage: j,
                    isFetchNextPageError: k,
                    errorUpdatedAt: l,
                    loadedPageCount: n,
                    refetch: f,
                    serverPageSize: b
                }), [p, d, o, q, k, j, e, l, n, f, m, b])
            }(), T = F && E === aH, {
                data: U,
                isPending: V,
                error: W,
                refetch: X
            } = function(a) {
                let {
                    enabled: b
                } = a, {
                    user: c
                } = (0, R.f)(), d = null == c ? void 0 : c.id;
                return (0, a6.f)({
                    queryKey: ["userViolations", d],
                    queryFn: null != d && b ? () => (async a => {
                        let b, c = [];
                        for (let d = 0; d < 20; d += 1) {
                            let d = await cp.listViolationsRaw({
                                    userId: String(a),
                                    pageSize: 10,
                                    pageToken: b
                                }),
                                e = await d.raw.json();
                            if (!cr(e)) break;
                            for (let a of Array.isArray(e.violations) ? e.violations : []) {
                                if (!cu(a)) continue;
                                let b = cv(a);
                                null != b && c.push(b)
                            }
                            if (null == (b = cs(e, "next_page_token", "nextPageToken"))) break
                        }
                        return c
                    })(d) : a3.V,
                    staleTime: 1 / 0,
                    retry: !1
                })
            }({
                enabled: T
            }), Y = (0, h.useMemo)(() => (null != U ? U : []).map(d6), [U]), Z = (0, h.useCallback)(() => {
                X()
            }, [X]);
            (0, h.useEffect)(() => {
                W && b0(bY.ListViolations, W, {
                    userId: d
                })
            }, [d, W]);
            let _ = (0, h.useMemo)(() => {
                    var a;
                    return a = [...G, ...v], a.map(a => {
                        let b = t[cE(a)];
                        return b ? {
                            ...a,
                            ...b
                        } : a
                    })
                }, [v, t, G]),
                aa = (0, h.useMemo)(() => {
                    let a = _.filter(a => a.status !== aH);
                    return T ? [...a, ...Y] : a
                }, [T, Y, _]),
                ac = aa.length > 0,
                ad = (0, h.useRef)(0);
            (0, h.useEffect)(() => {
                !K || L || N || O <= ad.current || (ad.current = O, b0(bY.ListMoments, K, {
                    userId: d,
                    pageCount: P
                }))
            }, [K, O, N, L, P, d]);
            let ae = (0, h.useRef)(!1);
            (0, h.useEffect)(() => {
                if (!N || M) {
                    ae.current = !1;
                    return
                }
                K && !ae.current && (ae.current = !0, b0(bY.FetchNextPage, K, {
                    userId: d,
                    pageCount: P
                }))
            }, [K, N, M, P, d]);
            let af = (0, h.useMemo)(() => {
                    var a;
                    if (!r) return null;
                    let b = cE(r);
                    return null != (a = _.find(a => cE(a) === b)) ? a : r
                }, [r, _]),
                ag = (0, h.useCallback)(a => {
                    s(a), q(!0)
                }, []),
                ah = (0, h.useCallback)(a => {
                    q(a), a || s(null)
                }, []),
                ai = (0, h.useCallback)(() => {
                    Q()
                }, [Q]),
                aj = (0, h.useCallback)(() => {
                    (0, d0.c)({
                        title: b("Message.MomentPublishedError")
                    })
                }, [b]),
                ak = (0, h.useCallback)(() => {
                    (0, d0.c)({
                        title: b("Message.MomentUploading")
                    })
                }, [b]),
                al = (0, h.useCallback)(() => {
                    (0, d0.c)({
                        title: b("Message.MomentProcessing")
                    })
                }, [b]),
                am = (0, h.useCallback)(() => {
                    (0, d0.c)({
                        title: b("Message.MomentDeletedError")
                    })
                }, [b]),
                an = (0, h.useCallback)(async a => {
                    let b = a.status === aG,
                        c = cE(a),
                        e = {
                            ...b ? {
                                draftId: a.draftId
                            } : {
                                momentId: a.momentId,
                                feedItemId: a.feedItemId
                            },
                            experienceId: d8(a),
                            isLocalMoment: b,
                            userId: d
                        };
                    b3(bY.DeleteMoment, e);
                    try {
                        a.status === aG ? x(a.draftId) : await C(a), u(a => {
                            if (!(c in a)) return a;
                            let {
                                [c]: b, ...d
                            } = a;
                            return d
                        }), q(!1), s(null), b4(bY.DeleteMoment, e)
                    } catch (a) {
                        b0(bY.DeleteMoment, a, e), am()
                    }
                }, [C, x, am, d]),
                ao = (0, h.useCallback)((a, b) => {
                    if (a.status === aG) return void w(a.draftId, b);
                    let c = cE(a),
                        d = new Date().toISOString();
                    u(a => ({
                        ...a,
                        [c]: {
                            ...a[c],
                            ...null != b.description ? {
                                description: b.description
                            } : {},
                            ...null != b.experienceName ? {
                                experienceName: b.experienceName
                            } : {},
                            ...null != b.locale ? {
                                locale: b.locale
                            } : {},
                            modifiedAt: d
                        }
                    }))
                }, [w]),
                ap = (0, h.useCallback)(async a => {
                    if (B.current || A || l) return;
                    let b = v.find(b => b.draftId === a);
                    if (!b) return;
                    B.current = !0;
                    let c = {
                        draftId: a,
                        experienceId: d8(b),
                        isLocalMoment: !0,
                        userId: d
                    };
                    b3(bY.PublishMoment, c), ak();
                    try {
                        await y(b), x(a), q(!1), s(null), b4(bY.PublishMoment, c), al()
                    } catch (a) {
                        b0(bY.PublishMoment, a, c), aj()
                    } finally {
                        B.current = !1
                    }
                }, [l, A, v, y, x, aj, ak, al, d]),
                aq = (0, h.useCallback)(a => {
                    a.status === aG && ap(a.draftId)
                }, [ap]);
            return T && W ? (0, g.jsx)(ab.f, {
                onReload: Z
            }) : T && V ? (0, g.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, g.jsx)($.f, {
                    ariaLabel: b("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : !K || E === aG || T || ac ? !L || T || ac ? (0, g.jsxs)("div", {
                className: "flex grow-1 flex-col gap-medium self-stretch width-full",
                children: [i ? (0, g.jsx)(eF, {
                    onRetry: n
                }) : null, m ? (0, g.jsx)(eI, {}) : null, ac || T || !H ? (0, g.jsx)(eE, {
                    moments: aa,
                    isLoadingMoreMoments: !H,
                    hasNextPage: I,
                    fetchNextPage: J,
                    serverPageSize: S,
                    onEditMoment: ag,
                    onMomentMetadataChange: ao,
                    onPublishMoment: ap,
                    publishingDraftId: z,
                    isPublishDisabled: l
                }) : (0, g.jsx)("div", {
                    className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                    children: (0, g.jsx)(ei, {
                        onCreateClick: c8
                    })
                }), (0, g.jsx)(ef, {
                    moment: af,
                    open: p,
                    onOpenChange: ah,
                    onMomentMetadataChange: ao,
                    onDelete: af ? an : void 0,
                    onPublish: (null == af ? void 0 : af.status) === aG ? aq : void 0,
                    publishingDraftId: z,
                    deletingMomentKey: D,
                    isPublishDisabled: l
                }, af ? cE(af) : void 0)]
            }) : (0, g.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, g.jsx)($.f, {
                    ariaLabel: b("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : (0, g.jsx)(ab.f, {
                onReload: ai
            })
        };
    var eK = a.i(67243);
    let eL = {
            width: "100%",
            height: "100%"
        },
        eM = (0, eK.f)()(a => ({
            section: {
                ...eL
            },
            container: {
                ...eL
            },
            title: {
                marginBottom: a.spacing(1),
                [a.breakpoints.down("Medium")]: {
                    padding: a.spacing(0, 1)
                }
            },
            checkedDeleteIconContainer: {
                marginLeft: a.spacing(.5),
                marginRight: a.spacing(.25),
                padding: 0
            }
        })),
        eN = (0, X.default)(() => a.A(202045), {
            loadableGenerated: {
                modules: [623728]
            },
            ssr: !1
        }),
        eO = (0, X.default)(() => a.A(378869), {
            loadableGenerated: {
                modules: [518808]
            },
            ssr: !1
        }),
        eP = (0, X.default)(() => a.A(580854), {
            loadableGenerated: {
                modules: [427685]
            },
            ssr: !1
        }),
        eQ = (0, X.default)(() => a.A(378864), {
            loadableGenerated: {
                modules: [48220]
            },
            ssr: !1
        }),
        eR = (0, X.default)(() => a.A(114198), {
            loadableGenerated: {
                modules: [595604]
            },
            ssr: !1
        }),
        eS = (0, X.default)(() => a.A(558217), {
            loadableGenerated: {
                modules: [333771]
            },
            ssr: !1
        }),
        eT = (0, X.default)(() => a.A(546234), {
            loadableGenerated: {
                modules: [82873]
            },
            ssr: !1
        }),
        eU = (0, X.default)(() => a.A(85397), {
            loadableGenerated: {
                modules: [973472]
            },
            ssr: !1
        }),
        eV = (0, X.default)(() => a.A(890748), {
            loadableGenerated: {
                modules: [835459]
            },
            ssr: !1
        }),
        eW = (0, X.default)(() => a.A(68996), {
            loadableGenerated: {
                modules: [565869]
            },
            ssr: !1
        }),
        eX = (0, X.default)(() => a.A(441969), {
            loadableGenerated: {
                modules: [415945]
            },
            ssr: !1
        }),
        eY = (0, X.default)(() => a.A(481709), {
            loadableGenerated: {
                modules: [947274]
            },
            ssr: !1
        }),
        eZ = (0, X.default)(() => a.A(272047), {
            loadableGenerated: {
                modules: [616027]
            },
            ssr: !1
        });

    function e$(a) {
        let b = (0, r.d)(a);
        return void 0 === b ? q.f.MyExperiences : (0, ae.s)(q.f, b) ? b : q.f.MyExperiences
    }
    let e_ = (0, o.K)(a => {
            let {
                creationsSection: b = y.R.Experiences,
                currentGroup: c,
                currentUser: d
            } = a, e = (0, m.useRouter)(), [f, i] = (0, ac.f)(["activeTab", "filterIndex"]), j = (0, h.useMemo)(() => {
                var a;
                return {
                    ...f,
                    activeTab: null != (a = f.activeTab) ? a : (0, y.O)(b)
                }
            }, [f, b]), k = (0, y.n)(f.activeTab), l = (0, h.useMemo)(() => {
                if (void 0 !== k && k !== b) return {
                    pathname: y.b[k],
                    query: e.query
                };
                let a = (0, y.f)(b);
                if (null == f.activeTab && void 0 !== a.activeTab) return {
                    pathname: y.b[b],
                    query: {
                        ...a,
                        ...e.query
                    }
                }
            }, [k, f.activeTab, e.query, b]), n = void 0 !== l;
            (0, h.useEffect)(() => {
                l && e.replace(l)
            }, [l, e]);
            let p = (0, h.useCallback)(a => {
                    var c;
                    if ((null != (c = (0, y.n)(a.activeTab)) ? c : b) === b) return void i(a);
                    let d = (0, r.d)(e.query.groupId);
                    e.push((0, y.p)({
                        ...a,
                        groupId: d
                    }))
                }, [e, b, i]),
                {
                    resetAllFilters: s
                } = (0, as.f)(),
                {
                    isFetched: w
                } = (0, t._)(),
                {
                    isResolving: z
                } = (0, h.useContext)(Q),
                A = x(),
                B = (0, dk.f)(),
                C = (0, dl.f)(),
                {
                    translate: D,
                    ready: E
                } = (0, o.A)(),
                F = (0, h.useRef)(void 0),
                G = (0, h.useMemo)(() => [], []),
                H = (0, ao.z)(j.activeTab),
                I = function(a) {
                    let b = (0, r.d)(a);
                    if (void 0 !== b && (0, ae.s)(q.f, b)) return b !== q.f.Showcase && aj(b) ? b : void 0
                }(j.activeTab),
                J = H || (0, ao.q)(j.activeTab) || void 0 !== I,
                K = (0, h.useMemo)(() => v.f.getMenuState(J ? (0, ao.e)(j.activeTab) : e$(j.activeTab), G), [j.activeTab, G, J]);
            (0, h.useEffect)(() => {
                !n && (0, ao.q)(j.activeTab) && i({
                    activeTab: (0, ao.c)(ao.X),
                    filterIndex: 0
                })
            }, [n, j.activeTab, i]);
            let {
                categories: L,
                isLoading: M,
                isError: N,
                refetch: O
            } = (0, ah.U)(void 0 !== I);
            (0, h.useEffect)(() => {
                if (n || void 0 === I || M || N) return;
                let a = (0, r.d)(j.filterIndex);
                i(function(a, b, c) {
                    var d;
                    if (a === q.f.AvatarLooks) return {
                        activeTab: (0, ao.c)(ao.w),
                        filterIndex: 0
                    };
                    if (a === q.f.AllCatalogAsset) return {
                        activeTab: (0, ao.c)(ao.X),
                        filterIndex: void 0 !== b && Number.isInteger(b) && b > 0 ? b : 0
                    };
                    let e = null != (d = al.w[a]) ? d : [],
                        f = e[(0, am.f)(b, e) && null != b ? b : 0],
                        g = f ? void 0 !== f.lookType ? ap(f) : void 0 !== f.assetType ? f.assetType : void 0 !== f.bundleType ? (0, ak.L)(f.bundleType) : void 0 : void 0;
                    if (void 0 === g) return ar;
                    for (let a of c) {
                        let b = (0, an.R)(a);
                        if (0 === b.length) {
                            if (aq(a) === g) return {
                                activeTab: (0, ao.c)(a.key),
                                filterIndex: 0
                            }
                        } else {
                            let c = b.findIndex(b => (function(a, b) {
                                if (void 0 !== b.lookType) return ap(b);
                                let c = a.children.find(a => a.webStableId === b.taxonomy);
                                return c ? (0, ak.T)(c) : void 0
                            })(a, b) === g);
                            if (c >= 0) return {
                                activeTab: (0, ao.c)(a.key),
                                filterIndex: c
                            }
                        }
                    }
                    return ar
                }(I, void 0 === a ? void 0 : Number(a), L), {
                    skipHistory: !0
                })
            }, [I, M, N, L, j.filterIndex, n, i]);
            let P = (0, h.useMemo)(() => u.U.filter(a => !G.includes(a.type)), [G]),
                {
                    classes: {
                        section: R,
                        container: S
                    }
                } = eM(),
                T = (0, h.useCallback)(a => {
                    if (K.menuItem === a.menuItem && K.submenuItem === a.submenuItem) return;
                    let b = v.f.getAssetType(a);
                    K.menuItem !== a.menuItem && aj(b) ? p({
                        activeTab: ao.a,
                        filterIndex: 0
                    }) : p({
                        activeTab: b,
                        filterIndex: void 0
                    })
                }, [K.menuItem, K.submenuItem, p]),
                U = (0, h.useMemo)(() => {
                    let a = e$(j.activeTab);
                    if (void 0 === A && a === q.f.Moments || void 0 === C && a === q.f.Showcase || n) return K;
                    let b = e$(j.activeTab) === q.f.TextDocument;
                    if (void 0 === B && b) return K;
                    let d = v.f.getValidMenuState(P, K, c, void 0, void 0, A, C, B);
                    if (d !== K) {
                        if (!H) {
                            let a = v.f.getAssetType(d);
                            p(aj(a) ? {
                                activeTab: ao.a,
                                filterIndex: 0
                            } : {
                                activeTab: a,
                                filterIndex: void 0
                            })
                        }
                        return d
                    }
                    return K
                }, [P, K, H, j.activeTab, c, A, B, C, n, p]),
                V = (0, h.useMemo)(() => v.f.getAssetType(U), [U]);
            (0, h.useEffect)(() => {
                if (void 0 === F.current) {
                    F.current = V;
                    return
                }
                let a = F.current;
                a !== V && (F.current = V, (0, at.c)(a, B) && (0, at.c)(V, B) || s())
            }, [V, B, s]);
            let W = (0, at.c)(V, B),
                X = (0, h.useMemo)(() => {
                    var a, b;
                    return W ? (0, g.jsx)(eY, {
                        groupId: null == c ? void 0 : c.id,
                        useTabNavigationSpacing: !1,
                        userId: null == d ? void 0 : d.id
                    }) : V === q.f.Decal ? (0, g.jsx)(eP, {
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.Animation ? (0, g.jsx)(eO, {
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.Audio || V === q.f.Video ? (0, g.jsx)(eQ, {
                        mediaAssetType: V,
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.Plugin ? (0, g.jsx)(eT, {
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.Model ? (0, g.jsx)(eS, {
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.MeshPart ? (0, g.jsx)(eR, {
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.TextDocument ? (0, g.jsx)("div", {
                        className: "flex justify-center items-center padding-y-xxlarge",
                        children: (0, g.jsx)($.f, {
                            ariaLabel: D("Label.Loading"),
                            size: "Large",
                            variant: "Indeterminate"
                        })
                    }) : V === q.f.ShareLink ? (0, g.jsx)(eW, {}) : V === q.f.Moments ? (0, g.jsx)(eJ, {}) : V === q.f.AssetPermissionRequests ? (0, g.jsx)(eZ, {}) : V === q.f.Showcase ? (0, g.jsx)(eU, {
                        groupId: null == c ? void 0 : c.id
                    }) : aj(V) ? (0, g.jsx)(eN, {
                        assetType: V,
                        groupId: null == c ? void 0 : c.id
                    }) : V === q.f.Image || V === q.f.Mesh ? (0, g.jsx)(eV, {
                        primitiveAssetType: V,
                        groupId: null == c ? void 0 : c.id
                    }) : (0, g.jsx)(eX, {
                        assetType: V,
                        creatorType: (null == c ? void 0 : c.id) ? Y.W.Group : Y.W.User,
                        creatorTargetId: null != (a = null != (b = null == c ? void 0 : c.id) ? b : null == d ? void 0 : d.id) ? a : 0,
                        isTelemetryReady: w && E && !z && (null == d ? void 0 : d.id) !== void 0 && e$(j.activeTab) === V
                    })
                }, [V, null == c ? void 0 : c.id, null == d ? void 0 : d.id, W, D, w, E, z, j.activeTab]);
            return (0, g.jsxs)(ag.U, {
                children: [(0, g.jsx)(Z.i, {
                    title: (0, Z.t)(U.submenuItem ? D(U.submenuItem.nameKey) : D(U.menuItem.nameKey)),
                    breadcrumb: (0, Z.A)(D("Heading.Creations"), D(U.menuItem.nameKey), U.submenuItem ? D(U.submenuItem.nameKey) : void 0)
                }), (0, g.jsx)("section", {
                    className: R,
                    children: (0, g.jsxs)(_.f, {
                        container: !0,
                        direction: "column",
                        className: S,
                        children: [(0, g.jsx)(af.f, {}), (0, g.jsx)(aa.J, {
                            trackingPage: aa.e.Creations
                        }), void 0 !== I && N && !n ? (0, g.jsx)(ab.f, {
                            onReload: O
                        }) : void 0 !== I || n ? (0, g.jsx)("div", {
                            className: "flex justify-center items-center padding-y-xxlarge",
                            children: (0, g.jsx)($.f, {
                                ariaLabel: D("Label.Loading"),
                                size: "Large",
                                variant: "Indeterminate"
                            })
                        }) : (0, g.jsxs)(g.Fragment, {
                            children: [!W && (0, g.jsx)(d$, {
                                menuState: U,
                                onMenuStateChange: T,
                                group: c
                            }), X]
                        })]
                    })
                })]
            })
        }, [ad.f.AssetTypes, ad.f.Controls, ad.f.Creations, ad.f.Error, ad.f.Home, ad.f.Navigation, ad.f.ShareLinksManagement, ad.f.ExperienceReleases, ad.f.Taxonomy]),
        e0 = a => {
            let {
                creationsSection: b
            } = a, c = (0, t.W)(), {
                user: d
            } = (0, R.f)();
            return (0, g.jsx)(W, {
                children: (0, g.jsx)(e_, {
                    creationsSection: b,
                    currentGroup: c,
                    currentUser: d
                })
            })
        },
        e1 = a => {
            let {
                children: b
            } = a;
            return (0, g.jsx)(k.f, {
                title: (0, g.jsx)(P, {}),
                secondaryRail: (0, g.jsx)(D, {}),
                secondarySize: "small",
                noBreadCrumbs: !0,
                children: b
            })
        };
    a.s(["U", 0, a => {
        let {
            creationsSection: b
        } = a, {
            isResolving: c
        } = (0, l.f)(), d = (0, h.useMemo)(() => ({
            isResolving: c
        }), [c]);
        return (0, g.jsx)(j.f, {
            children: (0, g.jsx)(i.U, {
                children: (0, g.jsx)(Q.Provider, {
                    value: d,
                    children: (0, g.jsx)(e0, {
                        creationsSection: b
                    })
                })
            })
        })
    }, "g", 0, a => (0, g.jsx)(e1, {
        children: a
    })], 869551)
}]);

//# debugId=d9259bee-0933-3b0f-4273-e49d938eee34
//# sourceMappingURL=2jx8msj7itu3x.js.map