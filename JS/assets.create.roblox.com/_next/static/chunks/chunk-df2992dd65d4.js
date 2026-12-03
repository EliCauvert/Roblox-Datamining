;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "3aef1ea1-5382-bc92-c557-a2766d2e688d")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 748348, (e, t, n) => {
    let i = "/dashboard/creations";
    (window.__NEXT_P = window.__NEXT_P || []).push([i, () => e.r(962059)]), t.hot && t.hot.dispose(function() {
        window.__NEXT_P.push([i])
    })
}, 962059, e => {
    "use strict";
    var t, n, i = e.i(785517),
        a = e.i(643766),
        r = e.i(203450),
        o = e.i(138726),
        l = e.i(341260),
        s = e.i(500758),
        u = e.i(79187),
        d = e.i(134731),
        c = e.i(671376),
        m = e.i(927868),
        p = e.i(692587),
        f = e.i(85057),
        h = e.i(745873),
        v = e.i(130778),
        x = e.i(211461),
        y = e.i(117236),
        g = e.i(427149),
        b = e.i(9436);
    let I = () => {
            let {
                ready: e,
                value: t
            } = (0, s.f)(b.t);
            if (e) return t
        },
        w = "creation-",
        C = {
            [c.f.Place]: "Label.Experiences",
            [c.f.ShareLink]: "Heading.ShareLinks",
            [c.f.TShirt]: "Label.AvatarItems",
            [c.f.Decal]: "Label.DevelopmentItems",
            [c.f.Moments]: "Label.Moments"
        },
        T = "".concat(w).concat(c.f.Decal);

    function j() {
        let e = (0, l.useRouter)(),
            {
                translate: t
            } = (0, u.A)(),
            n = (0, h.W)(),
            i = I(),
            {
                value: r
            } = (0, s.f)(d.E),
            o = (0, a.useMemo)(() => (t, n, i) => {
                let a = new URLSearchParams,
                    r = (0, p.d)(e.query.groupId);
                r && a.set("groupId", r), t && a.set("activeTab", t), i && a.set("inventoryAssetTypes", i), void 0 !== n && a.set("filterIndex", String(n));
                let o = a.toString();
                return o ? "/dashboard/creations?".concat(o) : "/dashboard/creations"
            }, [e.query.groupId]),
            f = (0, a.useMemo)(() => y.U.filter(e => e.type !== c.f.AssetPermissionRequests || r).filter(e => g.f.isMenuItemEnabled(e, n, void 0, void 0, i)).map(e => {
                var n, i, a;
                let r = e.type === c.f.Decal,
                    l = null != (n = null == (a = e.submenuItems) || null == (i = a[0]) ? void 0 : i.type) ? n : e.type,
                    s = C[e.type],
                    u = e.type === c.f.TShirt;
                return {
                    key: "".concat(w).concat(e.type),
                    label: s ? t(s) : t(e.nameKey),
                    href: e.type === c.f.Place ? o() : o(u ? v.a : l, u ? 0 : void 0, r ? x.G.All : void 0)
                }
            }), [o, n, r, i, t]),
            b = (0, a.useMemo)(() => {
                var t;
                let n, i = (0, v.z)(e.query.activeTab) || (0, v.q)(e.query.activeTab),
                    a = g.f.getMenuState(i ? v.K : (t = e.query.activeTab, void 0 !== (n = (0, p.d)(t)) && (0, m.s)(c.f, n) ? n : void 0), []);
                return "".concat(w).concat(a.menuItem.type)
            }, [e.query.activeTab]);
        return {
            activeItem: (0, a.useMemo)(() => f.find(e => e.key === b), [b, f]),
            activeKey: b,
            homeHref: o(),
            isDevelopmentItemsActive: b === T,
            items: f
        }
    }
    let S = () => {
        let {
            translate: e
        } = (0, u.A)(), {
            activeKey: t,
            items: n
        } = j();
        return (0, i.jsx)(f.f, {
            header: e("Heading.Creations"),
            activeKey: t,
            items: n
        })
    };
    var M = e.i(732241),
        k = e.i(290600),
        E = e.i(59896),
        P = e.i(335020);
    let A = () => a.default.createElement("div", {
            className: "flex items-center justify-center shrink-0 width-600"
        }, a.default.createElement("span", {
            className: "text-body-medium content-default"
        }, "/")),
        L = e => {
            let {
                item: t,
                isActive: n
            } = e, {
                label: i,
                href: r,
                leadingIcon: o,
                mediaSrc: l,
                onClick: s
            } = t, u = a.default.createElement("div", {
                className: (0, P.U)("flex items-center gap-small shrink-0 height-600")
            }, o && a.default.createElement(M.f, {
                name: o,
                size: "XSmall",
                className: "content-emphasis"
            }), l && a.default.createElement("div", {
                className: "shrink-0 size-500"
            }, a.default.createElement(E.f, {
                src: l,
                alt: i,
                aspectRatio: "1:1",
                containerClassName: "radius-small clip"
            })), a.default.createElement("span", {
                className: (0, P.U)("text-no-wrap", {
                    "content-emphasis text-title-medium": n,
                    "content-default text-body-medium": !n
                })
            }, i));
            return r && !n ? a.default.createElement("a", {
                href: r,
                onClick: s,
                className: (0, P.U)("flex items-center shrink-0 focus-visible:outline-focus radius-small"),
                style: {
                    textDecoration: "none"
                }
            }, u) : s && !n ? a.default.createElement("button", {
                type: "button",
                onClick: s,
                className: (0, P.U)("flex items-center shrink-0 cursor-pointer padding-none bg-none focus-visible:outline-focus radius-small"),
                style: {
                    border: "none"
                }
            }, u) : a.default.createElement("div", {
                className: "flex items-center shrink-0",
                "aria-current": n ? "page" : void 0
            }, u)
        },
        N = e => {
            let {
                items: t,
                maxItems: n,
                ariaLabel: i,
                expansionAriaLabel: r,
                className: o,
                ...l
            } = e, [s, u] = (0, a.useState)(!1), d = null != n && t.length > n && !s, c = t, m = !1;
            d && (c = [t[0], t[t.length - 1]], m = !0);
            let p = () => {
                u(!0)
            };
            return a.default.createElement("nav", {
                "aria-label": i,
                className: (0, P.U)("flex items-center height-1000", o),
                ...l
            }, a.default.createElement("ol", {
                className: "flex items-center padding-none margin-none gap-none",
                style: {
                    listStyle: "none"
                }
            }, c.map((e, t) => {
                let n = t === c.length - 1;
                return a.default.createElement(a.default.Fragment, {
                    key: e.href || "".concat(e.label, "-").concat(t)
                }, m && 1 === t && a.default.createElement(a.default.Fragment, null, a.default.createElement("li", null, a.default.createElement(k.f, {
                    icon: "icon-filled-three-dots-horizontal",
                    ariaLabel: r,
                    size: "XSmall",
                    variant: "Standard",
                    onClick: p,
                    className: "size-600 min-height-600 max-height-600"
                })), a.default.createElement("li", null, a.default.createElement(A, null))), a.default.createElement("li", null, a.default.createElement(L, {
                    item: e,
                    isActive: n
                })), t < c.length - 1 && a.default.createElement("li", null, a.default.createElement(A, null)))
            })))
        };
    N.displayName = "Breadcrumbs";
    var R = e.i(725509);
    let U = e => {
        let {
            creationsHref: t,
            creationsLabel: n,
            currentLabel: r
        } = e, o = (0, l.useRouter)(), s = (0, R.f)(), u = (0, a.useMemo)(() => [{
            href: t,
            label: n,
            onClick: e => {
                e.altKey || e.ctrlKey || e.metaKey || e.shiftKey || (e.preventDefault(), o.push(t))
            }
        }, {
            label: r
        }], [t, n, r, o]);
        return (0, i.jsx)(N, {
            ariaLabel: s.breadcrumbs,
            className: "max-[600px]:[&_li:not(:first-child)]:[display:none]",
            expansionAriaLabel: s.showHiddenBreadcrumbs,
            items: u
        })
    };
    var _ = e.i(376204);
    let O = e => {
            let {
                fallback: t,
                ...n
            } = e, {
                isEnabled: a
            } = (0, _.f)();
            return a ? (0, i.jsx)(U, {
                ...n
            }) : t
        },
        D = () => {
            var e;
            let {
                translate: t
            } = (0, u.A)(), {
                activeItem: n,
                homeHref: a,
                isDevelopmentItemsActive: r
            } = j(), o = t("Heading.Creations"), l = (0, i.jsx)("h1", {
                className: "text-heading-large margin-none",
                children: null != (e = null == n ? void 0 : n.label) ? e : o
            });
            return r && null != n ? (0, i.jsx)(O, {
                creationsHref: a,
                creationsLabel: o,
                currentLabel: n.label,
                fallback: l
            }) : l
        },
        q = (0, a.createContext)({
            isResolving: !1
        });
    var z = e.i(814975),
        V = e.i(252842),
        F = e.i(533414),
        G = e.i(456810);
    let B = {
            sort: G.K,
            sortOrder: V.f.Desc,
            isArchived: !1,
            isPublishOnly: !1,
            isOnMarketplace: !1
        },
        K = e => {
            let {
                children: t
            } = e, {
                user: n
            } = (0, z.f)(), [r, o] = (0, F.j)("creationSort.".concat(null == n ? void 0 : n.id), B.sort), l = (0, a.useRef)(r), s = (0, a.useMemo)(() => {
                let e = l.current;
                return Object.keys(r).some(t => r[t] !== e[t]) && (l.current = r), l.current
            }, [r]), [u, d] = (0, F.j)("creationSortOrder.".concat(null == n ? void 0 : n.id), B.sortOrder), [c, m] = (0, a.useState)(B.isArchived), [p, f] = (0, a.useState)(!1), [h, v] = (0, a.useState)(B.isPublishOnly), [x, y] = (0, a.useState)(B.isOnMarketplace), g = (0, a.useCallback)(() => {
                o(B.sort), d(B.sortOrder), m(B.isArchived), f(!1), v(B.isPublishOnly), y(B.isOnMarketplace)
            }, [o, d]), b = (0, a.useMemo)(() => ({
                isArchived: c,
                isAgeRestrictedCollaboration: p,
                isOnMarketplace: x,
                isPublicOnly: h,
                resetAllFilters: g,
                setIsArchived: m,
                setIsAgeRestrictedCollaboration: f,
                setIsOnMarketplace: y,
                setIsPublicOnly: v,
                setSort: o,
                setSortOrder: d,
                sort: s,
                sortOrder: u
            }), [c, p, x, h, g, m, f, y, v, o, d, s, u]);
            return (0, i.jsx)(G.U.Provider, {
                value: b,
                children: t
            })
        };
    var H = e.i(458263),
        W = e.i(593430),
        X = e.i(37819),
        Y = e.i(943236),
        J = e.i(870999),
        Z = e.i(714039),
        Q = e.i(71375),
        $ = e.i(780880),
        ee = e.i(881670),
        et = e.i(57798),
        en = e.i(845592),
        ei = e.i(75325),
        ea = e.i(215742),
        er = e.i(949599),
        eo = e.i(339544),
        el = e.i(643093);
    let es = e => void 0 === e.lookType ? void 0 : "look:".concat(e.lookType),
        eu = e => (0, ea.T)({
            assetTypeIds: e.assetTypeIds,
            bundleTypeIds: e.bundleTypeIds
        }),
        ed = {
            activeTab: v.a,
            filterIndex: 0
        };
    var ec = e.i(475642),
        em = e.i(882782),
        ep = e.i(629683),
        ef = e.i(680241),
        eh = e.i(211388);
    let ev = "CreatorHub.MomentsCreations.local",
        ex = e => "".concat(ev, ".").concat(e),
        ey = "".concat(ev, ".__inactive__"),
        eg = "active",
        eb = "pending",
        eI = "draft",
        ew = "removed",
        eC = [eg, eI],
        eT = [eg, ew, eI],
        ej = e => new Date(e.modifiedAt).getTime(),
        eS = "momentMedia",
        eM = async e => {
            let t = URL.createObjectURL(e),
                n = document.createElement("video");
            try {
                await new Promise((e, i) => {
                    n.preload = "metadata", n.muted = !0, n.playsInline = !0, n.addEventListener("loadeddata", () => {
                        n.currentTime = .1
                    }), n.addEventListener("seeked", () => {
                        e()
                    }, {
                        once: !0
                    }), n.addEventListener("error", () => {
                        i(Error("Failed to load video for thumbnail generation"))
                    }, {
                        once: !0
                    }), n.src = t, n.load()
                });
                let e = document.createElement("canvas");
                e.width = n.videoWidth || 1, e.height = n.videoHeight || 1;
                let i = e.getContext("2d");
                if (!i) throw Error("Failed to create canvas context for thumbnail generation");
                return i.drawImage(n, 0, 0, e.width, e.height), await new Promise((t, n) => {
                    e.toBlob(e => {
                        e ? t(e) : n(Error("Failed to encode video thumbnail"))
                    }, "image/jpeg", .82)
                })
            } finally {
                URL.revokeObjectURL(t), n.removeAttribute("src"), n.load()
            }
        }, ek = new Map, eE = (e, t) => "".concat(e, ":").concat(t), eP = (e, t, n) => new Promise((t, n) => {
            if ("u" < typeof indexedDB) return void n(Error("IndexedDB is unavailable"));
            let i = indexedDB.open("".concat("CreatorHub.MomentsVideoMedia", ".").concat(e), 1);
            i.addEventListener("upgradeneeded", () => {
                let e = i.result;
                e.objectStoreNames.contains(eS) || e.createObjectStore(eS, {
                    keyPath: "momentId"
                })
            }), i.addEventListener("success", () => t(i.result)), i.addEventListener("error", () => {
                var e;
                return n(null != (e = i.error) ? e : Error("Failed to open IndexedDB"))
            })
        }).then(e => new Promise((i, a) => {
            let r = n(e.transaction(eS, t).objectStore(eS));
            r.addEventListener("success", () => i(r.result)), r.addEventListener("error", () => {
                var e;
                return a(null != (e = r.error) ? e : Error("IndexedDB request failed"))
            })
        })), eA = e => "object" == typeof e && null !== e && "momentId" in e && "string" == typeof e.momentId && "videoBlob" in e && e.videoBlob instanceof Blob && "thumbnailBlob" in e && e.thumbnailBlob instanceof Blob && "updatedAt" in e && "string" == typeof e.updatedAt, eL = (e, t) => {
            let n = eE(e, t),
                i = ek.get(n);
            i && (URL.revokeObjectURL(i.thumbnailUrl), URL.revokeObjectURL(i.videoUrl), ek.delete(n))
        }, eN = async (e, t, n) => {
            let i = await eM(n),
                a = {
                    momentId: t,
                    videoBlob: n,
                    thumbnailBlob: i,
                    fileName: n.name,
                    updatedAt: new Date().toISOString()
                };
            eL(e, t), await eP(e, "readwrite", e => e.put(a))
        }, eR = new Set(["QuotaExceededError", "NS_ERROR_DOM_QUOTA_REACHED"]), eU = e => !!(e instanceof DOMException && eR.has(e.name)) || e instanceof Error && e.message.toLowerCase().includes("quota"), e_ = async (e, t, n, i) => {
            let a = [],
                r = async () => {
                    await eN(e, t, n)
                };
            try {
                return await r(), {
                    evictedMediaDraftIds: a
                }
            } catch (e) {
                if (!eU(e)) throw e
            }
            for (let n of [...i.filter(e => e.draftId !== t && !1 !== e.hasLocalVideo)].sort((e, t) => ej(e) - ej(t))) {
                await eq(e, [n.draftId]), a.includes(n.draftId) || a.push(n.draftId);
                try {
                    return await r(), {
                        evictedMediaDraftIds: a
                    }
                } catch (e) {
                    if (!eU(e)) throw e
                }
            }
            throw Error("Failed to store moment video locally")
        };
    async function eO(e, t) {
        var n, i;
        let a, r = await eP(e, "readonly", e => e.get(t));
        if (!eA(r)) return null;
        let {
            videoBlob: o
        } = r;
        return new File([o], (a = null == (i = (n = r).fileName) ? void 0 : i.trim()) ? a : n.videoBlob.type.includes("quicktime") ? "moment.mov" : "moment.mp4", {
            type: o.type || "video/mp4"
        })
    }
    let eD = async (e, t) => {
        let n = eE(e, t),
            i = ek.get(n);
        if (i) return i;
        let a = await eP(e, "readonly", e => e.get(t));
        if (!eA(a)) return null;
        let r = {
            thumbnailUrl: URL.createObjectURL(a.thumbnailBlob),
            videoUrl: URL.createObjectURL(a.videoBlob)
        };
        return ek.set(n, r), r
    }, eq = async (e, t) => {
        0 !== t.length && await Promise.all(t.map(async t => {
            eL(e, t), await eP(e, "readwrite", e => e.delete(t))
        }))
    }, ez = {
        version: "1",
        moments: []
    }, eV = e => "object" == typeof e && null !== e && !Array.isArray(e), eF = e => eV(e) && "1" === e.version && Array.isArray(e.moments) ? e.moments : [], eG = e => "string" == typeof e ? e : void 0, eB = e => "number" == typeof e && Number.isFinite(e) ? e : void 0, eK = new Set(Object.values(u.v)), eH = e => eF(e).map(e => (e => {
        var t, n, i, a, r, o;
        let l;
        if (!eV(e)) return null;
        let s = null != (t = eG(e.draftId)) ? t : eG(e.id);
        return null == s || "" === s || e.status !== eI ? null : {
            draftId: s,
            status: eI,
            experienceId: null != (n = eB(e.experienceId)) ? n : 0,
            rootPlaceId: eB(e.rootPlaceId),
            experienceName: null != (i = eG(e.experienceName)) ? i : "",
            description: null != (a = eG(e.description)) ? a : "",
            modifiedAt: null != (r = eG(e.modifiedAt)) ? r : new Date(0).toISOString(),
            assetId: eB(e.assetId),
            thumbnailUrl: eG(e.thumbnailUrl),
            videoUrl: eG(e.videoUrl),
            universeId: eB(e.universeId),
            locale: "string" == typeof(l = o = e.locale) && eK.has(l) ? o : void 0,
            ..."boolean" == typeof e.hasLocalVideo ? {
                hasLocalVideo: e.hasLocalVideo
            } : {}
        }
    })(e)).filter(e => null != e), eW = e => {
        if (!e) return [];
        try {
            let t = JSON.parse(e);
            return eH(t)
        } catch (e) {
            return []
        }
    }, eX = e => ({
        version: "1",
        moments: e
    }), eY = () => {
        let {
            user: e
        } = (0, z.f)(), t = null == e ? void 0 : e.id, n = null != t, i = n ? ex(t) : ey, [r, o] = (0, F.j)(i, ez), l = (0, a.useMemo)(() => n ? eH(r) : [], [n, r]);
        (0, a.useEffect)(() => {
            if (!n || null == t) return;
            let e = eF(r).filter(e => eV(e) && e.status !== eI).map(e => {
                var t, n;
                return eV(e) && null != (t = null != (n = eG(e.draftId)) ? n : eG(e.id)) ? t : ""
            }).filter(e => "" !== e);
            0 !== e.length && (o(eX(l)), eq(t, e))
        }, [n, l, r, o, t]);
        let s = (0, a.useCallback)((e, a) => {
                var r, l, s;
                if (!n || null == t || 0 === e.length) return {
                    moments: [],
                    evictedMediaDraftIds: []
                };
                let {
                    moments: u,
                    evictedMediaDraftIds: d
                } = (s = eW(window.localStorage.getItem(i)), {
                    moments: [...e.map(e => {
                        var t;
                        return {
                            ...e,
                            status: eI,
                            hasLocalVideo: null == (t = e.hasLocalVideo) || t
                        }
                    }), ...s].sort((e, t) => ej(t) - ej(e)),
                    evictedMediaDraftIds: []
                }), c = ((e, t) => {
                    if (0 === t.length) return [...e];
                    let n = new Set(t);
                    return e.map(e => n.has(e.draftId) ? {
                        ...e,
                        hasLocalVideo: !1
                    } : e)
                })(u, null != (r = null == a ? void 0 : a.storageEvictedMediaDraftIds) ? r : []), m = [...new Set([...null != (l = null == a ? void 0 : a.storageEvictedMediaDraftIds) ? l : [], ...d])];
                return o(eX(c)), m.length > 0 && eq(t, m), {
                    moments: c,
                    evictedMediaDraftIds: m
                }
            }, [n, o, i, t]),
            u = (0, a.useCallback)((e, t) => s([e], t), [s]),
            d = (0, a.useCallback)((e, i) => {
                if (!n || null == t) return null;
                let a = ((e, t, n) => {
                    let i = e.findIndex(e => e.draftId === t);
                    if (-1 === i) return null;
                    let a = [...e];
                    return a[i] = {
                        ...a[i],
                        ...n,
                        modifiedAt: new Date().toISOString()
                    }, a
                })(l, e, i);
                return a ? (o(eX(a)), a) : null
            }, [n, l, o, t]),
            c = (0, a.useCallback)(e => {
                if (!n || null == t) return null;
                let i = -1 === l.findIndex(t => t.draftId === e) ? null : l.filter(t => t.draftId !== e);
                return i ? (o(eX(i)), eq(t, [e]), i) : null
            }, [n, l, o, t]),
            m = (0, a.useCallback)(e => {
                if (!n || null == t) return null;
                let i = ((e, t) => {
                    let n = new Set(t);
                    if (0 === n.size) return null;
                    let i = e.filter(e => !n.has(e.draftId));
                    return i.length === e.length ? null : i
                })(l, e);
                if (!i) return null;
                let a = new Set(e),
                    r = l.filter(e => a.has(e.draftId)).map(e => e.draftId);
                return o(eX(i)), eq(t, r), i
            }, [n, l, o, t]);
        return {
            moments: l,
            addMoment: u,
            addMoments: s,
            updateMoment: d,
            removeMoment: c,
            removeMoments: m
        }
    };
    var eJ = e.i(228096),
        eZ = e.i(463146),
        eQ = e.i(900496),
        e$ = e.i(60584),
        e0 = e.i(910272),
        e1 = e.i(415858),
        e2 = function(e, t) {
            return (e2 = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        };

    function e4(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

        function n() {
            this.constructor = e
        }
        e2(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
    }

    function e5(e, t, n, i) {
        return new(n || (n = Promise))(function(a, r) {
            function o(e) {
                try {
                    s(i.next(e))
                } catch (e) {
                    r(e)
                }
            }

            function l(e) {
                try {
                    s(i.throw(e))
                } catch (e) {
                    r(e)
                }
            }

            function s(e) {
                var t;
                e.done ? a(e.value) : ((t = e.value) instanceof n ? t : new n(function(e) {
                    e(t)
                })).then(o, l)
            }
            s((i = i.apply(e, t || [])).next())
        })
    }

    function e8(e, t) {
        var n, i, a, r = {
                label: 0,
                sent: function() {
                    if (1 & a[0]) throw a[1];
                    return a[1]
                },
                trys: [],
                ops: []
            },
            o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return o.next = l(0), o.throw = l(1), o.return = l(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
            return this
        }), o;

        function l(l) {
            return function(s) {
                var u = [l, s];
                if (n) throw TypeError("Generator is already executing.");
                for (; o && (o = 0, u[0] && (r = 0)), r;) try {
                    if (n = 1, i && (a = 2 & u[0] ? i.return : u[0] ? i.throw || ((a = i.return) && a.call(i), 0) : i.next) && !(a = a.call(i, u[1])).done) return a;
                    switch (i = 0, a && (u = [2 & u[0], a.value]), u[0]) {
                        case 0:
                        case 1:
                            a = u;
                            break;
                        case 4:
                            return r.label++, {
                                value: u[1],
                                done: !1
                            };
                        case 5:
                            r.label++, i = u[1], u = [0];
                            continue;
                        case 7:
                            u = r.ops.pop(), r.trys.pop();
                            continue;
                        default:
                            if (!(a = (a = r.trys).length > 0 && a[a.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                r = 0;
                                continue
                            }
                            if (3 === u[0] && (!a || u[1] > a[0] && u[1] < a[3])) {
                                r.label = u[1];
                                break
                            }
                            if (6 === u[0] && r.label < a[1]) {
                                r.label = a[1], a = u;
                                break
                            }
                            if (a && r.label < a[2]) {
                                r.label = a[2], r.ops.push(u);
                                break
                            }
                            a[2] && r.ops.pop(), r.trys.pop();
                            continue
                    }
                    u = t.call(e, r)
                } catch (e) {
                    u = [6, e], i = 0
                } finally {
                    n = a = 0
                }
                if (5 & u[0]) throw u[1];
                return {
                    value: u[0] ? u[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function e3(e) {
        if (void 0 !== e) return null === e ? null : {
            chunkNum: e.chunkNum,
            eTag: e.eTag
        }
    }

    function e7(e) {
        if (void 0 !== e) return null === e ? null : {
            role: e.role,
            operationId: e.operationId,
            parts: void 0 === e.parts ? void 0 : null === e.parts ? null : e.parts.map(e3)
        }
    }

    function e6(e) {
        if (void 0 !== e) return null === e ? null : {
            encryptedCreationContext: e.encryptedCreationContext,
            file: function(e) {
                if (void 0 !== e) return null === e ? null : {
                    contentType: e.contentType,
                    filesizeBytes: e.filesizeBytes,
                    md5Checksum: e.md5Checksum,
                    chunkPlan: e.chunkPlan
                }
            }(e.file),
            displayName: e.displayName,
            description: e.description
        }
    }

    function e9(e) {
        if (void 0 !== e) return null === e ? null : {
            startTime: e.startTime,
            endTime: e.endTime
        }
    }

    function te(e) {
        if (void 0 !== e) return null === e ? null : {
            position: e.position,
            rotation: e.rotation,
            scale: e.scale,
            text: e.text,
            textOverlayStyle: function(e) {
                if (void 0 !== e) return null === e ? null : {
                    font: e.font,
                    fontColor: e.fontColor,
                    fontSize: e.fontSize,
                    textXAlignment: e.textXAlignment
                }
            }(e.textOverlayStyle),
            zIndex: e.zIndex
        }
    }

    function tt(e) {
        if (void 0 !== e) return null === e ? null : {
            text: e.text,
            voiceId: e.voiceId,
            pitch: e.pitch,
            speed: e.speed,
            startTime: e.startTime
        }
    }

    function tn(e) {
        if (void 0 !== e) return null === e ? null : {
            assetId: e.assetId,
            text: e.text,
            contentDescription: e.contentDescription,
            seekStartTimeSeconds: e.seekStartTimeSeconds,
            seekEndTimeSeconds: e.seekEndTimeSeconds,
            trimStartTimeSeconds: e.trimStartTimeSeconds,
            trimEndTimeSeconds: e.trimEndTimeSeconds
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function ti(e, t) {
        return null == e ? e : {
            assetId: (0, e1.u)(e, "assetId") ? e.assetId : void 0,
            startTime: (0, e1.u)(e, "startTime") ? e.startTime : void 0
        }
    }

    function ta(e) {
        var t;
        return null == (t = e) ? t : {
            position: (0, e1.u)(t, "position") ? t.position : void 0,
            rotation: (0, e1.u)(t, "rotation") ? t.rotation : void 0,
            stickerSize: (0, e1.u)(t, "stickerSize") ? t.stickerSize : void 0,
            scale: (0, e1.u)(t, "scale") ? t.scale : void 0,
            stickerURI: (0, e1.u)(t, "stickerURI") ? t.stickerURI : void 0,
            zIndex: (0, e1.u)(t, "zIndex") ? t.zIndex : void 0
        }
    }

    function tr(e) {
        if (void 0 !== e) return null === e ? null : {
            position: e.position,
            rotation: e.rotation,
            stickerSize: e.stickerSize,
            scale: e.scale,
            stickerURI: e.stickerURI,
            zIndex: e.zIndex
        }
    }

    function to(e) {
        var t, n;
        return null == (t = e) ? t : {
            position: (0, e1.u)(t, "position") ? t.position : void 0,
            rotation: (0, e1.u)(t, "rotation") ? t.rotation : void 0,
            scale: (0, e1.u)(t, "scale") ? t.scale : void 0,
            text: (0, e1.u)(t, "text") ? t.text : void 0,
            textOverlayStyle: (0, e1.u)(t, "textOverlayStyle") ? null == (n = t.textOverlayStyle) ? n : {
                font: (0, e1.u)(n, "font") ? n.font : void 0,
                fontColor: (0, e1.u)(n, "fontColor") ? n.fontColor : void 0,
                fontSize: (0, e1.u)(n, "fontSize") ? n.fontSize : void 0,
                textXAlignment: (0, e1.u)(n, "textXAlignment") ? n.textXAlignment : void 0
            } : void 0,
            zIndex: (0, e1.u)(t, "zIndex") ? t.zIndex : void 0
        }
    }

    function tl(e) {
        if (void 0 !== e) return null === e ? null : {
            position: e.position,
            rotation: e.rotation,
            scale: e.scale,
            text: e.text,
            textOverlayStyle: function(e) {
                if (void 0 !== e) return null === e ? null : {
                    font: e.font,
                    fontColor: e.fontColor,
                    fontSize: e.fontSize,
                    textXAlignment: e.textXAlignment
                }
            }(e.textOverlayStyle),
            zIndex: e.zIndex
        }
    }

    function ts(e) {
        var t;
        return null == (t = e) ? t : {
            assetId: (0, e1.u)(t, "assetId") ? t.assetId : void 0,
            startTime: (0, e1.u)(t, "startTime") ? t.startTime : void 0,
            assetAccessContext: (0, e1.u)(t, "assetAccessContext") ? t.assetAccessContext : void 0
        }
    }

    function tu(e) {
        if (void 0 !== e) return null === e ? null : {
            assetId: e.assetId,
            startTime: e.startTime,
            assetAccessContext: e.assetAccessContext
        }
    }

    function td(e) {
        var t;
        return null == (t = e) ? t : {
            httpVerb: (0, e1.u)(t, "httpVerb") ? t.httpVerb : void 0,
            url: (0, e1.u)(t, "url") ? t.url : void 0,
            chunkNum: (0, e1.u)(t, "chunkNum") ? t.chunkNum : void 0,
            contentStart: (0, e1.u)(t, "contentStart") ? t.contentStart : void 0,
            contentLength: (0, e1.u)(t, "contentLength") ? t.contentLength : void 0,
            expirationTimeMs: (0, e1.u)(t, "expirationTimeMs") ? t.expirationTimeMs : void 0
        }
    }

    function tc(e) {
        var t;
        return null == (t = e) ? t : {
            role: (0, e1.u)(t, "role") ? t.role : void 0,
            operationId: (0, e1.u)(t, "operationId") ? t.operationId : void 0,
            operationPath: (0, e1.u)(t, "operationPath") ? t.operationPath : void 0,
            uploadUrls: (0, e1.u)(t, "uploadUrls") ? null === t.uploadUrls ? null : t.uploadUrls.map(td) : void 0
        }
    }

    function tm(e, t) {
        var n, i, a;
        return null == e ? e : {
            assetId: (0, e1.u)(e, "assetId") ? e.assetId : void 0,
            assetAccessContext: (0, e1.u)(e, "assetAccessContext") ? e.assetAccessContext : void 0,
            assetTotalDuration: (0, e1.u)(e, "assetTotalDuration") ? e.assetTotalDuration : void 0,
            caption: (0, e1.u)(e, "caption") ? e.caption : void 0,
            videoContentLanguage: (0, e1.u)(e, "videoContentLanguage") ? e.videoContentLanguage : void 0,
            partnerUploadType: (0, e1.u)(e, "partnerUploadType") ? e.partnerUploadType : void 0,
            captureType: (0, e1.u)(e, "captureType") ? e.captureType : void 0,
            editsType: (0, e1.u)(e, "editsType") ? e.editsType : void 0,
            videoCaptureEdits: (0, e1.u)(e, "videoCaptureEdits") ? null == (n = e.videoCaptureEdits) ? n : {
                trim: (0, e1.u)(n, "trim") ? null == (i = n.trim) ? i : {
                    startTime: (0, e1.u)(i, "startTime") ? i.startTime : void 0,
                    endTime: (0, e1.u)(i, "endTime") ? i.endTime : void 0
                } : void 0,
                music: (0, e1.u)(n, "music") ? ti(n.music) : void 0,
                textOverlays: (0, e1.u)(n, "textOverlays") ? null === n.textOverlays ? null : n.textOverlays.map(to) : void 0,
                stickerOverlays: (0, e1.u)(n, "stickerOverlays") ? null === n.stickerOverlays ? null : n.stickerOverlays.map(ta) : void 0,
                ttsAudios: (0, e1.u)(n, "ttsAudios") ? null === n.ttsAudios ? null : n.ttsAudios.map(ts) : void 0
            } : void 0,
            screenshotCaptureEdits: (0, e1.u)(e, "screenshotCaptureEdits") ? null == (a = e.screenshotCaptureEdits) ? a : {
                music: (0, e1.u)(a, "music") ? ti(a.music) : void 0,
                textOverlays: (0, e1.u)(a, "textOverlays") ? null === a.textOverlays ? null : a.textOverlays.map(to) : void 0,
                ttsAudios: (0, e1.u)(a, "ttsAudios") ? null === a.ttsAudios ? null : a.ttsAudios.map(ts) : void 0
            } : void 0
        }
    }

    function tp(e, t) {
        var n;
        return null == e ? e : {
            status: (0, e1.u)(e, "status") ? e.status : void 0,
            result: (0, e1.u)(e, "result") ? null == (n = e.result) ? n : {
                assetId: (0, e1.u)(n, "assetId") ? n.assetId : void 0,
                isApproved: (0, e1.u)(n, "isApproved") ? n.isApproved : void 0,
                operationError: (0, e1.u)(n, "operationError") ? n.operationError : void 0
            } : void 0
        }
    }

    function tf(e) {
        var t;
        return null == (t = e) ? t : {
            role: (0, e1.u)(t, "role") ? t.role : void 0,
            operationId: (0, e1.u)(t, "operationId") ? t.operationId : void 0,
            operationPath: (0, e1.u)(t, "operationPath") ? t.operationPath : void 0,
            done: (0, e1.u)(t, "done") ? t.done : void 0
        }
    }

    function th(e, t) {
        return null == e ? e : {
            generationToken: (0, e1.u)(e, "generationToken") ? e.generationToken : void 0
        }
    }

    function tv(e, t) {
        return null == e ? e : {
            count: (0, e1.u)(e, "count") ? e.count : void 0,
            countIsCapped: (0, e1.u)(e, "countIsCapped") ? e.countIsCapped : void 0,
            creatorEnabled: (0, e1.u)(e, "creatorEnabled") ? e.creatorEnabled : void 0,
            viewerCanRead: (0, e1.u)(e, "viewerCanRead") ? e.viewerCanRead : void 0,
            viewerCanWrite: (0, e1.u)(e, "viewerCanWrite") ? e.viewerCanWrite : void 0
        }
    }

    function tx(e, t) {
        return null == e ? e : {
            type: (0, e1.u)(e, "type") ? e.type : void 0,
            id: (0, e1.u)(e, "id") ? e.id : void 0
        }
    }

    function ty(e, t) {
        return null == e ? e : {
            counts: (0, e1.u)(e, "counts") ? e.counts : void 0,
            userReaction: (0, e1.u)(e, "userReaction") ? e.userReaction : void 0
        }
    }

    function tg(e, t) {
        return null == e ? e : {
            shareCount: (0, e1.u)(e, "shareCount") ? e.shareCount : void 0
        }
    }

    function tb(e, t) {
        var n;
        return null == e ? e : {
            type: (0, e1.u)(e, "type") ? e.type : void 0,
            experienceCta: (0, e1.u)(e, "experienceCta") ? null == (n = e.experienceCta) ? n : {
                experienceId: (0, e1.u)(n, "experienceId") ? n.experienceId : void 0,
                placeId: (0, e1.u)(n, "placeId") ? n.placeId : void 0
            } : void 0
        }
    }

    function tI(e) {
        var t;
        return null == (t = e) ? t : {
            feedSessionId: (0, e1.u)(t, "feedSessionId") ? t.feedSessionId : void 0,
            entityId: (0, e1.u)(t, "entityId") ? t.entityId : void 0,
            entityType: (0, e1.u)(t, "entityType") ? t.entityType : void 0,
            id: (0, e1.u)(t, "id") ? t.id : void 0,
            feedItemId: (0, e1.u)(t, "feedItemId") ? t.feedItemId : void 0,
            channelId: (0, e1.u)(t, "channelId") ? t.channelId : void 0,
            type: (0, e1.u)(t, "type") ? t.type : void 0,
            captionedAssetMoment: (0, e1.u)(t, "captionedAssetMoment") ? tm(t.captionedAssetMoment) : void 0,
            primaryCta: (0, e1.u)(t, "primaryCta") ? tb(t.primaryCta) : void 0,
            owner: (0, e1.u)(t, "owner") ? tx(t.owner) : void 0,
            visibilityStatus: (0, e1.u)(t, "visibilityStatus") ? t.visibilityStatus : void 0,
            reactions: (0, e1.u)(t, "reactions") ? ty(t.reactions) : void 0,
            comments: (0, e1.u)(t, "comments") ? tv(t.comments) : void 0,
            stats: (0, e1.u)(t, "stats") ? tg(t.stats) : void 0
        }
    }

    function tw(e, t) {
        return null == e ? e : {
            feedItems: (0, e1.u)(e, "feedItems") ? e.feedItems : void 0,
            loaded: (0, e1.u)(e, "loaded") ? e.loaded : void 0,
            failed: (0, e1.u)(e, "failed") ? e.failed : void 0,
            moderated: (0, e1.u)(e, "moderated") ? e.moderated : void 0
        }
    }

    function tC(e, t) {
        return null == e ? e : {
            items: (0, e1.u)(e, "items") ? null === e.items ? null : e.items.map(tI) : void 0,
            paginationContext: (0, e1.u)(e, "paginationContext") ? e.paginationContext : void 0,
            metadata: (0, e1.u)(e, "metadata") ? tw(e.metadata) : void 0
        }
    }

    function tT(e) {
        var t;
        return null == (t = e) ? t : {
            id: (0, e1.u)(t, "id") ? t.id : void 0,
            feedItemId: (0, e1.u)(t, "feedItemId") ? t.feedItemId : void 0,
            channelId: (0, e1.u)(t, "channelId") ? t.channelId : void 0,
            type: (0, e1.u)(t, "type") ? t.type : void 0,
            captionedAssetMoment: (0, e1.u)(t, "captionedAssetMoment") ? tm(t.captionedAssetMoment) : void 0,
            primaryCta: (0, e1.u)(t, "primaryCta") ? tb(t.primaryCta) : void 0,
            owner: (0, e1.u)(t, "owner") ? tx(t.owner) : void 0,
            visibilityStatus: (0, e1.u)(t, "visibilityStatus") ? t.visibilityStatus : void 0,
            reactions: (0, e1.u)(t, "reactions") ? ty(t.reactions) : void 0,
            comments: (0, e1.u)(t, "comments") ? tv(t.comments) : void 0,
            stats: (0, e1.u)(t, "stats") ? tg(t.stats) : void 0
        }
    }

    function tj(e) {
        var t;
        return null == (t = e) ? t : {
            startSeconds: (0, e1.u)(t, "startSeconds") ? t.startSeconds : void 0,
            endSeconds: (0, e1.u)(t, "endSeconds") ? t.endSeconds : void 0,
            text: (0, e1.u)(t, "text") ? t.text : void 0
        }
    }

    function tS(e, t) {
        return null == e ? e : {
            signingAlgorithmVersion: (0, e1.u)(e, "signingAlgorithmVersion") ? e.signingAlgorithmVersion : void 0,
            signature: (0, e1.u)(e, "signature") ? e.signature : void 0
        }
    }
    var tM = e1._;

    function tk() {
        return null !== tM && tM.apply(this, arguments) || this
    }
    e4(tk, tM), tk.prototype.backfillTriggerB1Raw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/internal/v1/backfill/trigger-b1",
                            schemaPath: "/internal/v1/backfill/trigger-b1",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    momentId: e.momentId,
                                    creatorId: e.creatorId
                                }
                            }(e.backfillTriggerB1Request)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tk.prototype.backfillTriggerB1 = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.backfillTriggerB1Raw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    };
    var tE = function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return e4(t, e), t.prototype.contentCapturesBatchCheckExperienceUploadabilityRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.contentType && (n.contentType = e.contentType), void 0 !== e.experienceIds && (n.experienceIds = e.experienceIds), void 0 !== e.allowExternalExperiences && (n.allowExternalExperiences = e.allowExternalExperiences), i = {}, [4, this.request({
                                    path: "/v1/batch-check-experience-uploadability",
                                    schemaPath: "/v1/batch-check-experience-uploadability",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesBatchCheckExperienceUploadability = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesBatchCheckExperienceUploadabilityRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckMomentsEligibilityRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.experienceId && (n.experienceId = e.experienceId), void 0 !== e.contentType && (n.contentType = e.contentType), i = {}, [4, this.request({
                                    path: "/v1/check-moments-eligibility",
                                    schemaPath: "/v1/check-moments-eligibility",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return null == e ? e : {
                                        isEligible: (0, e1.u)(e, "isEligible") ? e.isEligible : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckMomentsEligibility = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesCheckMomentsEligibilityRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatusRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.token && (n.token = e.token), i = {}, [4, this.request({
                                    path: "/v1/check-upload-status",
                                    schemaPath: "/v1/check-upload-status",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return tp(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatus = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesCheckUploadStatusRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatusRccRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.token && (n.token = e.token), i = {}, [4, this.request({
                                    path: "/v1/check-upload-status-rcc",
                                    schemaPath: "/v1/check-upload-status-rcc",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return tp(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatusRcc = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesCheckUploadStatusRccRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesCreateInfluencerMomentFromVideoRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a, r;
                    return e8(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return n = {}, i = {}, a = (0, e1.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, e.files && e.files.forEach(function(e) {
                                    a.append("files", e)
                                }), void 0 !== e.name && a.append("name", e.name), void 0 !== e.description && a.append("description", e.description), void 0 !== e.universeId && a.append("universeId", e.universeId), void 0 !== e.momentPublishData && a.append("momentPublishData", e.momentPublishData), void 0 !== e.videoContentLanguage && a.append("videoContentLanguage", e.videoContentLanguage), [4, this.request({
                                    path: "/v1/create-influencer-moment-from-video",
                                    schemaPath: "/v1/create-influencer-moment-from-video",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: a
                                }, t)];
                            case 1:
                                return r = o.sent(), [2, new e1.H(r, function(e) {
                                    return null == e ? e : {
                                        operationId: (0, e1.u)(e, "operationId") ? e.operationId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCreateInfluencerMomentFromVideo = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesCreateInfluencerMomentFromVideoRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesGrantExperiencePermissionsRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/grant-experience-permissions",
                                    schemaPath: "/v1/grant-experience-permissions",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            assetId: e.assetId,
                                            universeId: e.universeId
                                        }
                                    }(e.contentCapturesGrantExperiencePermissionsRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesGrantExperiencePermissions = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesGrantExperiencePermissionsRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignContentAndMetadataRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/sign-content-and-metadata",
                                    schemaPath: "/v1/sign-content-and-metadata",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            userId: e.userId,
                                            content: e.content,
                                            universeId: e.universeId,
                                            placeId: e.placeId,
                                            audioAssetIds: e.audioAssetIds
                                        }
                                    }(e.contentCapturesSignContentAndMetadataRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return tS(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignContentAndMetadata = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesSignContentAndMetadataRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignFileAndMetadataInternalRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a, r;
                    return e8(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return n = {}, i = {}, a = (0, e1.I)([{
                                    contentType: "multipart/form-data"
                                }]) ? new FormData : new URLSearchParams, e.files && e.files.forEach(function(e) {
                                    a.append("files", e)
                                }), void 0 !== e.userId && a.append("userId", e.userId), void 0 !== e.universeId && a.append("universeId", e.universeId), void 0 !== e.placeId && a.append("placeId", e.placeId), void 0 !== e.audioAssetIds && a.append("audioAssetIds", e.audioAssetIds), [4, this.request({
                                    path: "/v1/sign-file-and-metadata-internal",
                                    schemaPath: "/v1/sign-file-and-metadata-internal",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: a
                                }, t)];
                            case 1:
                                return r = o.sent(), [2, new e1.H(r, function(e) {
                                    return tS(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignFileAndMetadataInternal = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesSignFileAndMetadataInternalRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.contentCapturesUploadCaptureWithAssetRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/upload-capture-with-asset",
                                    schemaPath: "/v1/upload-capture-with-asset",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            assetId: e.assetId,
                                            operationId: e.operationId,
                                            momentPublishData: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    momentId: e.momentId,
                                                    metadata: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            assetTotalDuration: e.assetTotalDuration,
                                                            captureType: e.captureType,
                                                            description: e.description,
                                                            universeId: e.universeId,
                                                            placeId: e.placeId,
                                                            videoContentLanguage: e.videoContentLanguage,
                                                            edits: function(e) {
                                                                if (void 0 !== e) return null === e ? null : {
                                                                    music: function(e) {
                                                                        if (void 0 !== e) return null === e ? null : {
                                                                            assetId: e.assetId,
                                                                            startTime: e.startTime
                                                                        }
                                                                    }(e.music),
                                                                    trim: function(e) {
                                                                        if (void 0 !== e) return null === e ? null : {
                                                                            startTime: e.startTime,
                                                                            endTime: e.endTime
                                                                        }
                                                                    }(e.trim),
                                                                    textOverlays: void 0 === e.textOverlays ? void 0 : null === e.textOverlays ? null : e.textOverlays.map(tl),
                                                                    stickerOverlays: void 0 === e.stickerOverlays ? void 0 : null === e.stickerOverlays ? null : e.stickerOverlays.map(tr),
                                                                    ttsAudios: void 0 === e.ttsAudios ? void 0 : null === e.ttsAudios ? null : e.ttsAudios.map(tu)
                                                                }
                                                            }(e.edits)
                                                        }
                                                    }(e.metadata),
                                                    feedRegistrationInfo: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            attributes: void 0 === e.attributes ? void 0 : null === e.attributes ? null : e.attributes.map(tn),
                                                            contentType: e.contentType,
                                                            customTags: e.customTags,
                                                            duration: e.duration
                                                        }
                                                    }(e.feedRegistrationInfo)
                                                }
                                            }(e.momentPublishData)
                                        }
                                    }(e.contentCapturesUploadCaptureWithAssetRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesUploadCaptureWithAsset = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesUploadCaptureWithAssetRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t
        }(e1._),
        tP = (function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            e4(t, e), t.prototype.moderationApplyModerationDecisionRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", void 0 !== e.robloxApiKey && null !== e.robloxApiKey && (i["Roblox-Api-Key"] = String(e.robloxApiKey)), [4, this.request({
                                    path: "/v1/moderate/decision",
                                    schemaPath: "/v1/moderate/decision",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            decision_id: e.decisionId,
                                            content: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    id: e.id,
                                                    user_id: e.userId
                                                }
                                            }(e.content)
                                        }
                                    }(e.moderationApplyModerationDecisionRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.moderationApplyModerationDecision = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.moderationApplyModerationDecisionRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.moderationReportMomentRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.momentId || void 0 === e.momentId) throw new e1.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling moderationReportMoment.");
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/moderate/report/{momentId}".replace("{".concat("momentId", "}"), encodeURIComponent(String(e.momentId))),
                                    schemaPath: "/v1/moderate/report/{momentId}",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            momentId: e.momentId,
                                            feedItemId: e.feedItemId,
                                            reportType: e.reportType
                                        }
                                    }(e.moderationReportMomentRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.moderationReportMoment = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.moderationReportMomentRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }
        }(e1._), function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            e4(t, e), t.prototype.momentTextGenerationCreateMomentVideoUploadUrlRaw = function(e) {
                return e5(this, void 0, void 0, function() {
                    var t, n, i;
                    return e8(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return t = {}, n = {}, [4, this.request({
                                    path: "/v1/create-moment-video-upload-url",
                                    schemaPath: "/v1/create-moment-video-upload-url",
                                    method: "POST",
                                    headers: n,
                                    query: t
                                }, e)];
                            case 1:
                                return i = a.sent(), [2, new e1.H(i, function(e) {
                                    return null == e ? e : {
                                        uploadUrl: (0, e1.u)(e, "uploadUrl") ? e.uploadUrl : void 0,
                                        videoObjectKey: (0, e1.u)(e, "videoObjectKey") ? e.videoObjectKey : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationCreateMomentVideoUploadUrl = function(e) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.momentTextGenerationCreateMomentVideoUploadUrlRaw(e)];
                            case 1:
                                return [4, t.sent().value()];
                            case 2:
                                return [2, t.sent()]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentTextRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/generate-moment-text",
                                    schemaPath: "/v1/generate-moment-text",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            operationId: e.operationId,
                                            assetId: e.assetId,
                                            universeId: e.universeId,
                                            placeId: e.placeId,
                                            videoObjectKey: e.videoObjectKey,
                                            tone: e.tone,
                                            generateSegments: e.generateSegments,
                                            testOverrideText: e.testOverrideText
                                        }
                                    }(e.momentTextGenerationGenerateMomentTextRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return th(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentText = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentTextGenerationGenerateMomentTextRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentTextWithVideoRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.captureType && (n.captureType = e.captureType), i = {}, [4, this.request({
                                    path: "/v1/generate-moment-text-with-video",
                                    schemaPath: "/v1/generate-moment-text-with-video",
                                    method: "POST",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return th(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentTextWithVideo = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentTextGenerationGenerateMomentTextWithVideoRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGetMomentTextGenerationStatusRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.token && (n.token = e.token), i = {}, [4, this.request({
                                    path: "/v1/moment-text-generation-status",
                                    schemaPath: "/v1/moment-text-generation-status",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        status: (0, e1.u)(e, "status") ? e.status : void 0,
                                        result: (0, e1.u)(e, "result") ? null == (t = e.result) ? t : {
                                            summary: (0, e1.u)(t, "summary") ? t.summary : void 0,
                                            description: (0, e1.u)(t, "description") ? t.description : void 0,
                                            error: (0, e1.u)(t, "error") ? t.error : void 0,
                                            segments: (0, e1.u)(t, "segments") ? null === t.segments ? null : t.segments.map(tj) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGetMomentTextGenerationStatus = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentTextGenerationGetMomentTextGenerationStatusRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationSubmitMomentGeneratedTextFeedbackRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/moment-generated-text-feedback",
                                    schemaPath: "/v1/moment-generated-text-feedback",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            generationToken: e.generationToken,
                                            reason: e.reason
                                        }
                                    }(e.momentTextGenerationSubmitMomentGeneratedTextFeedbackRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationSubmitMomentGeneratedTextFeedback = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentTextGenerationSubmitMomentGeneratedTextFeedbackRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }
        }(e1._), function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return e4(t, e), t.prototype.momentsCleanUserDataRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/clean-user-data",
                                    schemaPath: "/v2/moments/clean-user-data",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            NotificationId: e.notificationId,
                                            EventType: e.eventType,
                                            EventTime: void 0 === e.eventTime ? void 0 : e.eventTime.toISOString(),
                                            EventPayload: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    UserId: e.userId,
                                                    GameIds: e.gameIds
                                                }
                                            }(e.eventPayload)
                                        }
                                    }(e.momentsCleanUserDataRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        notificationId: (0, e1.u)(e, "NotificationId") ? e.NotificationId : void 0,
                                        eventType: (0, e1.u)(e, "EventType") ? e.EventType : void 0,
                                        eventTime: (0, e1.u)(e, "EventTime") ? new Date(e.EventTime) : void 0,
                                        eventPayload: (0, e1.u)(e, "EventPayload") ? null == (t = e.EventPayload) ? t : {
                                            userId: (0, e1.u)(t, "UserId") ? t.UserId : void 0,
                                            gameIds: (0, e1.u)(t, "GameIds") ? t.GameIds : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsCleanUserData = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsCleanUserDataRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMomentRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.momentId || void 0 === e.momentId) throw new e1.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling momentsDeleteMoment.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v2/moments/{momentId}".replace("{".concat("momentId", "}"), encodeURIComponent(String(e.momentId))),
                                    schemaPath: "/v2/moments/{momentId}",
                                    method: "DELETE",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMoment = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMomentByFeedItemRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.feedItemId || void 0 === e.feedItemId) throw new e1.w("feedItemId", "Required parameter requestParameters.feedItemId was null or undefined when calling momentsDeleteMomentByFeedItem.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v2/moments/by-feed-item/{feedItemId}".replace("{".concat("feedItemId", "}"), encodeURIComponent(String(e.feedItemId))),
                                    schemaPath: "/v2/moments/by-feed-item/{feedItemId}",
                                    method: "DELETE",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMomentByFeedItem = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentByFeedItemRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsGetMomentRecommendationsRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.paginationContext && (n.PaginationContext = e.paginationContext), void 0 !== e.locationId && (n.LocationId = e.locationId), void 0 !== e.count && (n.Count = e.count), void 0 !== e.signals && (n.Signals = e.signals), i = {}, [4, this.request({
                                    path: "/v2/moments/get-moment-recommendations",
                                    schemaPath: "/v2/moments/get-moment-recommendations",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return tC(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetMomentRecommendations = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsGetMomentRecommendationsRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentsGetMomentsRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, e.ids && (n.Ids = e.ids), void 0 !== e.type && (n.type = e.type), i = {}, [4, this.request({
                                    path: "/v2/moments/get-moments",
                                    schemaPath: "/v2/moments/get-moments",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return null == e ? e : {
                                        items: (0, e1.u)(e, "items") ? null === e.items ? null : e.items.map(tT) : void 0,
                                        failedMomentIds: (0, e1.u)(e, "failedMomentIds") ? e.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, e1.u)(e, "moderatedMomentIds") ? e.moderatedMomentIds : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetMoments = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsGetMomentsRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentsGetUsersMomentsRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.targetUserId && (n.TargetUserId = e.targetUserId), void 0 !== e.paginationContext && (n.PaginationContext = e.paginationContext), void 0 !== e.count && (n.Count = e.count), e.filterBy && (n.FilterBy = e.filterBy), i = {}, [4, this.request({
                                    path: "/v2/moments/get-users-moments",
                                    schemaPath: "/v2/moments/get-users-moments",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return null == e ? e : {
                                        items: (0, e1.u)(e, "items") ? null === e.items ? null : e.items.map(tT) : void 0,
                                        failedMomentIds: (0, e1.u)(e, "failedMomentIds") ? e.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, e1.u)(e, "moderatedMomentIds") ? e.moderatedMomentIds : void 0,
                                        paginationContext: (0, e1.u)(e, "paginationContext") ? e.paginationContext : void 0,
                                        metadata: (0, e1.u)(e, "metadata") ? tw(e.metadata) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetUsersMoments = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsGetUsersMomentsRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItemRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/react-to-feed-item",
                                    schemaPath: "/v2/moments/react-to-feed-item",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            feedItemId: e.feedItemId,
                                            entityType: e.entityType,
                                            entityId: e.entityId,
                                            reactionType: e.reactionType,
                                            feedSessionId: e.feedSessionId
                                        }
                                    }(e.momentsReactToFeedItemRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItem = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItemV2Raw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v2/moments/react-to-feed-item-v2",
                                    schemaPath: "/v2/moments/react-to-feed-item-v2",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            feedItemId: e.feedItemId,
                                            reactionType: e.reactionType,
                                            emoteId: e.emoteId,
                                            feedSessionId: e.feedSessionId
                                        }
                                    }(e.momentsReactToFeedItemV2Request)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItemV2 = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemV2Raw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsSearchMomentsRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, void 0 !== e.q && (n.q = e.q), void 0 !== e.paginationContext && (n.paginationContext = e.paginationContext), void 0 !== e.locationId && (n.locationId = e.locationId), void 0 !== e.count && (n.count = e.count), i = {}, [4, this.request({
                                    path: "/v2/moments/search-moments",
                                    schemaPath: "/v2/moments/search-moments",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return tC(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentsSearchMoments = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsSearchMomentsRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.momentsTestSuppressOwnedFeedItemsRaw = function(e) {
                return e5(this, void 0, void 0, function() {
                    var t, n, i;
                    return e8(this, function(a) {
                        switch (a.label) {
                            case 0:
                                return t = {}, n = {}, [4, this.request({
                                    path: "/v2/moments/test/suppress-owned-feed-items",
                                    schemaPath: "/v2/moments/test/suppress-owned-feed-items",
                                    method: "POST",
                                    headers: n,
                                    query: t
                                }, e)];
                            case 1:
                                return i = a.sent(), [2, new e1.V(i)]
                        }
                    })
                })
            }, t.prototype.momentsTestSuppressOwnedFeedItems = function(e) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.momentsTestSuppressOwnedFeedItemsRaw(e)];
                            case 1:
                                return t.sent(), [2]
                        }
                    })
                })
            }, t
        }(e1._)),
        tA = function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return e4(t, e), t.prototype.postsCompletePostRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/complete-post",
                                    schemaPath: "/v1/complete-post",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            uploads: void 0 === e.uploads ? void 0 : null === e.uploads ? null : e.uploads.map(e7)
                                        }
                                    }(e.postsCompletePostRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return null == e ? e : {
                                        uploads: (0, e1.u)(e, "uploads") ? null === e.uploads ? null : e.uploads.map(tf) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsCompletePost = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.postsCompletePostRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.postsCreatePostRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                    path: "/v1/create-post",
                                    schemaPath: "/v1/create-post",
                                    method: "POST",
                                    headers: i,
                                    query: n,
                                    body: function(e) {
                                        if (void 0 !== e) return null === e ? null : {
                                            common: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    commentsEnabled: e.commentsEnabled,
                                                    caption: e.caption,
                                                    primaryCta: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            experience: function(e) {
                                                                if (void 0 !== e) return null === e ? null : {
                                                                    universeId: e.universeId,
                                                                    placeId: e.placeId
                                                                }
                                                            }(e.experience)
                                                        }
                                                    }(e.primaryCta),
                                                    music: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            assetId: e.assetId,
                                                            startTime: e.startTime
                                                        }
                                                    }(e.music),
                                                    textOverlays: void 0 === e.textOverlays ? void 0 : null === e.textOverlays ? null : e.textOverlays.map(te),
                                                    textToSpeech: void 0 === e.textToSpeech ? void 0 : null === e.textToSpeech ? null : e.textToSpeech.map(tt),
                                                    contentLanguage: e.contentLanguage
                                                }
                                            }(e.common),
                                            videoPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    video: e6(e.video),
                                                    durationSeconds: e.durationSeconds,
                                                    trim: e9(e.trim)
                                                }
                                            }(e.videoPost),
                                            screenshotPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    screenshot: e6(e.screenshot),
                                                    widthPixels: e.widthPixels,
                                                    heightPixels: e.heightPixels
                                                }
                                            }(e.screenshotPost),
                                            influencerVideoPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    video: e6(e.video),
                                                    durationSeconds: e.durationSeconds,
                                                    trim: e9(e.trim)
                                                }
                                            }(e.influencerVideoPost)
                                        }
                                    }(e.postsCreatePostRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        post: (0, e1.u)(e, "post") ? null == (t = e.post) ? t : {
                                            operationId: (0, e1.u)(t, "operationId") ? t.operationId : void 0
                                        } : void 0,
                                        uploads: (0, e1.u)(e, "uploads") ? null === e.uploads ? null : e.uploads.map(tc) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsCreatePost = function() {
                return e5(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.postsCreatePostRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t.prototype.postsGetPostOperationStatusRaw = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    var n, i, a;
                    return e8(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.operationId || void 0 === e.operationId) throw new e1.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling postsGetPostOperationStatus.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}".replace("{".concat("operationId", "}"), encodeURIComponent(String(e.operationId))),
                                    schemaPath: "/v1/operations/{operationId}",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e1.H(a, function(e) {
                                    return null == e ? e : {
                                        path: (0, e1.u)(e, "path") ? e.path : void 0,
                                        done: (0, e1.u)(e, "done") ? e.done : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsGetPostOperationStatus = function(e, t) {
                return e5(this, void 0, void 0, function() {
                    return e8(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.postsGetPostOperationStatusRaw(e, t)];
                            case 1:
                                return [4, n.sent().value()];
                            case 2:
                                return [2, n.sent()]
                        }
                    })
                })
            }, t
        }(e1._),
        tL = e1._;

    function tN() {
        return null !== tL && tL.apply(this, arguments) || this
    }
    e4(tN, tL), tN.prototype.testSeedCreatePostAssetRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/create-post-asset",
                            schemaPath: "/v2/moments/test/create-post-asset",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    videoAssetId: e.videoAssetId,
                                    imageAssetId: e.imageAssetId,
                                    musicAssetId: e.musicAssetId,
                                    caption: e.caption,
                                    origin: e.origin,
                                    durationSeconds: e.durationSeconds,
                                    creatorUserId: e.creatorUserId,
                                    experienceUniverseId: e.experienceUniverseId,
                                    experiencePlaceId: e.experiencePlaceId
                                }
                            }(e.testSeedCreatePostAssetRequest)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedCreatePostAsset = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedCreatePostAssetRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedInspectPostRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, void 0 !== e.id && (n.id = e.id), void 0 !== e.type && (n.type = e.type), i = {}, [4, this.request({
                            path: "/v2/moments/test/inspect-post",
                            schemaPath: "/v2/moments/test/inspect-post",
                            method: "GET",
                            headers: i,
                            query: n
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedInspectPost = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedInspectPostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedListUserMomentsRaw = function(e) {
        return e5(this, void 0, void 0, function() {
            var t, n, i;
            return e8(this, function(a) {
                switch (a.label) {
                    case 0:
                        return t = {}, n = {}, [4, this.request({
                            path: "/v2/moments/test/list-user-moments",
                            schemaPath: "/v2/moments/test/list-user-moments",
                            method: "GET",
                            headers: n,
                            query: t
                        }, e)];
                    case 1:
                        return i = a.sent(), [2, new e1.V(i)]
                }
            })
        })
    }, tN.prototype.testSeedListUserMoments = function(e) {
        return e5(this, void 0, void 0, function() {
            return e8(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, this.testSeedListUserMomentsRaw(e)];
                    case 1:
                        return t.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedMomentToPostRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/moment-to-post",
                            schemaPath: "/v2/moments/test/moment-to-post",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    type: e.type,
                                    id: e.id,
                                    targetUserId: e.targetUserId
                                }
                            }(e.testSeedMomentToPostRequest)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedMomentToPost = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedMomentToPostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedSeedBatchRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/seed-batch",
                            schemaPath: "/v2/moments/test/seed-batch",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    count: e.count,
                                    captureType: e.captureType
                                }
                            }(e.testSeedSeedBatchRequest)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedSeedBatch = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedSeedBatchRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedSeedMomentRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/seed",
                            schemaPath: "/v2/moments/test/seed",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    momentId: e.momentId,
                                    assetId: e.assetId,
                                    captureType: e.captureType
                                }
                            }(e.testSeedSeedMomentRequest)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedSeedMoment = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedSeedMomentRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tN.prototype.testSeedWirePostRaw = function(e, t) {
        return e5(this, void 0, void 0, function() {
            var n, i, a;
            return e8(this, function(r) {
                switch (r.label) {
                    case 0:
                        return n = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                            path: "/v2/moments/test/wire-post",
                            schemaPath: "/v2/moments/test/wire-post",
                            method: "POST",
                            headers: i,
                            query: n,
                            body: function(e) {
                                if (void 0 !== e) return null === e ? null : {
                                    postAssetId: e.postAssetId,
                                    creatorUserId: e.creatorUserId,
                                    captureType: e.captureType
                                }
                            }(e.testSeedWirePostRequest)
                        }, t)];
                    case 1:
                        return a = r.sent(), [2, new e1.V(a)]
                }
            })
        })
    }, tN.prototype.testSeedWirePost = function() {
        return e5(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), e8(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedWirePostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    };
    var tR = e.i(272593);
    let tU = (0, tR.f)("content-captures-api", "bedev2"),
        t_ = new tE(tU),
        tO = new tP(tU),
        tD = new tA(tU),
        tq = Object.assign(t_, {
            momentsGetUsersMoments: e => tO.momentsGetUsersMoments(e),
            momentsDeleteMoment: e => tO.momentsDeleteMoment(e),
            momentsDeleteMomentByFeedItem: e => tO.momentsDeleteMomentByFeedItem(e),
            postsCreatePost: e => tD.postsCreatePost(e),
            postsCompletePost: e => tD.postsCompletePost(e)
        });
    var tz = e.i(773057),
        tV = e.i(227987),
        tF = e.i(889311),
        tG = e.i(215955),
        tB = ((t = {}).ListMoments = "listMoments", t.FetchNextPage = "fetchNextPage", t.UploadVideo = "uploadVideo", t.ValidateVideo = "validateVideo", t.PersistLocalVideo = "persistLocalVideo", t.PublishMoment = "publishMoment", t.DeleteMoment = "deleteMoment", t.ResolveExperience = "resolveExperience", t.LoadLocalVideoMedia = "loadLocalVideoMedia", t.EnrichExperienceNames = "enrichExperienceNames", t.CopyShareLink = "copyShareLink", t.ListViolations = "listViolations", t);
    let tK = (e, t) => {
            let n;
            return null != t.momentId && (e.momentId = t.momentId), null != t.feedItemId && (e.feedItemId = t.feedItemId), null != t.draftId && (e.draftId = t.draftId), null != t.experienceId && (e.experienceId = String(t.experienceId)), null != t.placeId && (e.placeId = String(t.placeId)), null != t.fileCount && (e.fileCount = String(t.fileCount)), null != t.fileSize && (e.fileSize = String(t.fileSize)), null != t.fileType && t.fileType.length > 0 && (e.fileType = t.fileType), null != t.locale && t.locale.length > 0 && (e.locale = t.locale), null != t.inputValue && t.inputValue.length > 0 && (e.inputValue = (n = t.inputValue).length <= 200 ? n : n.slice(0, 200)), null != t.idType && (e.idType = t.idType), null != t.matchedId && (e.matchedId = String(t.matchedId)), null != t.isAmbiguousId && (e.isAmbiguousId = String(t.isAmbiguousId)), null != t.userId && (e.userId = String(t.userId)), null != t.pageCount && (e.pageCount = String(t.pageCount)), null != t.momentCount && (e.momentCount = String(t.momentCount)), null != t.persistedVideoCount && (e.persistedVideoCount = String(t.persistedVideoCount)), null != t.isLocalMoment && (e.isLocalMoment = String(t.isLocalMoment)), null != t.universeIdCount && (e.universeIdCount = String(t.universeIdCount)), e
        },
        tH = async (e, t) => {
            var n;
            let i = await (0, tV.f)(e),
                a = e instanceof Error ? e.message : "string" == typeof e ? e : "Unknown error";
            return i ? {
                reason: null != (n = null != t ? t : i.message) ? n : a,
                httpStatus: i.status,
                errorCode: i.code
            } : {
                reason: null != t ? t : a
            }
        }, tW = function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return {
                eventName: tF.f.MomentsCreationsError,
                parameters: tK({
                    operation: e,
                    reason: t.reason,
                    ...null != t.httpStatus ? {
                        httpStatus: String(t.httpStatus)
                    } : {},
                    ...null != t.errorCode ? {
                        errorCode: String(t.errorCode)
                    } : {}
                }, n)
            }
        }, tX = async function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                i = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : tG.f,
                a = await tH(t, n.reason);
            i.logErrorEvent(tW(e, a, n))
        }, tY = function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                i = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : tG.f;
            tX(e, t, n, i)
        }, tJ = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: tF.f.MomentsCreationsAttempt,
                parameters: tK({
                    operation: e
                }, t)
            }
        }, tZ = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: tF.f.MomentsCreationsSuccess,
                parameters: tK({
                    operation: e
                }, t)
            }
        }, tQ = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : tG.f;
            n.logClickEvent(tJ(e, t))
        }, t$ = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : tG.f;
            n.logImpressionEvent(tZ(e, t))
        };
    var t0 = e.i(773595);
    let t1 = t0.W,
        t2 = new Set(t1),
        t4 = e => {
            let t = e === u.v.SimplifiedChineseJV ? u.v.SimplifiedChinese : e;
            return null != t && t2.has(t) ? t : u.v.English
        },
        t5 = e => null != e ? (0, u.t)(e) : "-",
        t8 = {
            active: eg,
            captionedassetmoment: eg,
            live: eg,
            moderated: ew,
            pending: eb,
            published: eg
        },
        t3 = new Date(0).toISOString(),
        t7 = function(e) {
            var t, n, i, a, r, o, l, s;
            let u = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                d = null != (t = e.id) ? t : void 0,
                c = null != (n = e.feedItemId) ? n : void 0,
                m = u ? c : d;
            if (null == m || "" === m) return null;
            let p = null != (i = null == (r = e.type) ? void 0 : r.toLowerCase()) ? i : "";
            if ("draft" === p || p.includes("draft")) return null;
            let f = e.captionedAssetMoment,
                h = (e => {
                    if (!e) return eg;
                    let t = t8[e.toLowerCase()];
                    if (t) return t;
                    let n = e.toLowerCase();
                    return n.includes("pending") ? eb : (n.includes("active") || n.includes("publish") || n.includes("live"), eg)
                })(e.type);
            if (h === eg && (null == f || null == (o = f.partnerUploadType) ? void 0 : o.toLowerCase()) !== "influencer") return null;
            let v = null == (s = e.primaryCta) || null == (l = s.experienceCta) ? void 0 : l.experienceId,
                x = (e => {
                    if (null != e && "" !== e) return t0.D.get(e.toLowerCase())
                })(null == f ? void 0 : f.videoContentLanguage);
            return {
                momentId: d,
                feedItemId: c,
                assetId: null == f ? void 0 : f.assetId,
                description: null != (a = null == f ? void 0 : f.caption) ? a : "",
                experienceName: "",
                modifiedAt: t3,
                status: h,
                universeId: v,
                ...null != x ? {
                    locale: x
                } : {}
            }
        },
        t6 = function(e) {
            var t;
            let n = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return (null != (t = e.items) ? t : []).map(e => t7(e, n)).filter(e => null != e)
        },
        t9 = async (e, t) => tq.momentsGetUsersMoments({
            targetUserId: e,
            paginationContext: null == t ? void 0 : t.paginationContext,
            count: 25
        }), ne = async e => {
            let t = [...new Set(e.map(e => e.universeId).filter(e => null != e && e > 0))];
            if (0 === t.length) return e;
            try {
                tQ(tB.EnrichExperienceNames, {
                    universeIdCount: t.length
                });
                let {
                    data: n = []
                } = await tz.f.getUniversesDetails(t), i = new Map(n.filter(e => null != e.id && "string" == typeof e.name && e.name.length > 0).map(e => [e.id, e.name])), a = e.map(e => {
                    var t;
                    let n = null != e.universeId && null != (t = i.get(e.universeId)) ? t : "";
                    return n === e.experienceName ? e : {
                        ...e,
                        experienceName: n
                    }
                });
                return t$(tB.EnrichExperienceNames, {
                    universeIdCount: t.length
                }), a
            } catch (n) {
                return tY(tB.EnrichExperienceNames, n, {
                    universeIdCount: t.length
                }), e
            }
        }, nt = async function(e, t) {
            var n, i;
            let a = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                r = (null == t ? void 0 : t.paginationContext) != null ? tB.FetchNextPage : tB.ListMoments;
            tQ(r, {
                userId: e
            });
            let o = await t9(e, t),
                l = t6(o, a),
                s = await ne(l);
            return t$(r, {
                userId: e,
                pageCount: null != (n = null == t ? void 0 : t.pageNumber) ? n : 1,
                momentCount: s.length
            }), {
                moments: s,
                paginationContext: null != (i = o.paginationContext) ? i : void 0
            }
        }, nn = async e => {
            let {
                experienceId: t,
                experienceName: n,
                rootPlaceId: i,
                locale: a,
                onProgress: r
            } = e;
            for (let e = 1; e <= 10; e += 1) await new Promise(e => {
                setTimeout(e, 100)
            }), null == r || r(e / 10);
            return {
                draftId: "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : "moment-".concat(Date.now(), "-").concat(Math.random().toString(36).slice(2, 9)),
                experienceId: t,
                rootPlaceId: i,
                experienceName: n,
                description: "",
                modifiedAt: new Date().toISOString(),
                status: eI,
                ...null != a ? {
                    locale: a
                } : {}
            }
        };
    async function ni(e) {
        let {
            feedItemId: t,
            momentId: n,
            useFeedItemId: i = !1
        } = e;
        if (i) {
            if (null == t || "" === t) throw Error("Moment feed item id is required before deleting");
            await tq.momentsDeleteMomentByFeedItem({
                feedItemId: t
            });
            return
        }
        if (null == n || "" === n) throw Error("Moment id is required before deleting");
        await tq.momentsDeleteMoment({
            momentId: n
        })
    }
    var na = e.i(805290),
        nr = function(e, t) {
            return (nr = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        },
        no = function() {
            return (no = Object.assign || function(e) {
                for (var t, n = 1, i = arguments.length; n < i; n++)
                    for (var a in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, a) && (e[a] = t[a]);
                return e
            }).apply(this, arguments)
        };

    function nl(e, t, n, i) {
        return new(n || (n = Promise))(function(a, r) {
            function o(e) {
                try {
                    s(i.next(e))
                } catch (e) {
                    r(e)
                }
            }

            function l(e) {
                try {
                    s(i.throw(e))
                } catch (e) {
                    r(e)
                }
            }

            function s(e) {
                var t;
                e.done ? a(e.value) : ((t = e.value) instanceof n ? t : new n(function(e) {
                    e(t)
                })).then(o, l)
            }
            s((i = i.apply(e, t || [])).next())
        })
    }

    function ns(e, t) {
        var n, i, a, r = {
                label: 0,
                sent: function() {
                    if (1 & a[0]) throw a[1];
                    return a[1]
                },
                trys: [],
                ops: []
            },
            o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return o.next = l(0), o.throw = l(1), o.return = l(2), "function" == typeof Symbol && (o[Symbol.iterator] = function() {
            return this
        }), o;

        function l(l) {
            return function(s) {
                var u = [l, s];
                if (n) throw TypeError("Generator is already executing.");
                for (; o && (o = 0, u[0] && (r = 0)), r;) try {
                    if (n = 1, i && (a = 2 & u[0] ? i.return : u[0] ? i.throw || ((a = i.return) && a.call(i), 0) : i.next) && !(a = a.call(i, u[1])).done) return a;
                    switch (i = 0, a && (u = [2 & u[0], a.value]), u[0]) {
                        case 0:
                        case 1:
                            a = u;
                            break;
                        case 4:
                            return r.label++, {
                                value: u[1],
                                done: !1
                            };
                        case 5:
                            r.label++, i = u[1], u = [0];
                            continue;
                        case 7:
                            u = r.ops.pop(), r.trys.pop();
                            continue;
                        default:
                            if (!(a = (a = r.trys).length > 0 && a[a.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                r = 0;
                                continue
                            }
                            if (3 === u[0] && (!a || u[1] > a[0] && u[1] < a[3])) {
                                r.label = u[1];
                                break
                            }
                            if (6 === u[0] && r.label < a[1]) {
                                r.label = a[1], a = u;
                                break
                            }
                            if (a && r.label < a[2]) {
                                r.label = a[2], r.ops.push(u);
                                break
                            }
                            a[2] && r.ops.pop(), r.trys.pop();
                            continue
                    }
                    u = t.call(e, r)
                } catch (e) {
                    u = [6, e], i = 0
                } finally {
                    n = a = 0
                }
                if (5 & u[0]) throw u[1];
                return {
                    value: u[0] ? u[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function nu(e) {
        return e
    }
    "function" == typeof SuppressedError && SuppressedError;

    function nd(e) {
        var t;
        return null == (t = e) ? t : {
            uid: t.uid,
            create_time: new Date(t.create_time),
            update_time: new Date(t.update_time),
            name: t.name,
            state: t.state,
            abuse_type_keys: t.abuse_type_keys,
            decision_time: (0, e1.u)(t, "decision_time") ? new Date(t.decision_time) : void 0,
            message: t.message
        }
    }

    function nc(e) {
        var t, n, i;
        return null == (t = e) ? t : {
            uid: t.uid,
            create_time: new Date(t.create_time),
            update_time: new Date(t.update_time),
            name: t.name,
            user: t.user,
            content: (0, e1.u)(t, "content") ? function(e) {
                var t, n, i, a, r, o;
                if (null == e) return e;
                switch (e.content_type) {
                    case "CONTENT_TYPE_ASSET":
                        return no(no({}, null == (t = e) ? t : {
                            content_type: t.content_type,
                            asset_id: t.asset_id,
                            name: t.name,
                            display_name: (0, e1.u)(t, "display_name") ? t.display_name : void 0,
                            description: (0, e1.u)(t, "description") ? t.description : void 0,
                            asset_type: t.asset_type
                        }), {
                            content_type: "CONTENT_TYPE_ASSET"
                        });
                    case "CONTENT_TYPE_AVATAR":
                        return no(no({}, null == (n = e) ? n : {
                            content_type: n.content_type
                        }), {
                            content_type: "CONTENT_TYPE_AVATAR"
                        });
                    case "CONTENT_TYPE_BUNDLE":
                        return no(no({}, null == (i = e) ? i : {
                            content_type: i.content_type,
                            bundle_id: i.bundle_id,
                            name: i.name,
                            display_name: (0, e1.u)(i, "display_name") ? i.display_name : void 0,
                            description: (0, e1.u)(i, "description") ? i.description : void 0,
                            bundle_type: i.bundle_type
                        }), {
                            content_type: "CONTENT_TYPE_BUNDLE"
                        });
                    case "CONTENT_TYPE_CHAT":
                        return no(no({}, null == (a = e) ? a : {
                            content_type: a.content_type,
                            chatlines: a.chatlines,
                            review_time: a.review_time,
                            is_in_app_chat: a.is_in_app_chat,
                            experience_name: (0, e1.u)(a, "experience_name") ? a.experience_name : void 0,
                            username: a.username
                        }), {
                            content_type: "CONTENT_TYPE_CHAT"
                        });
                    case "CONTENT_TYPE_LOOK":
                        return no(no({}, null == (r = e) ? r : {
                            content_type: r.content_type,
                            id: r.id,
                            name: (0, e1.u)(r, "name") ? r.name : void 0,
                            description: (0, e1.u)(r, "description") ? r.description : void 0
                        }), {
                            content_type: "CONTENT_TYPE_LOOK"
                        });
                    case "CONTENT_TYPE_USER_PROFILE":
                        return no(no({}, null == (o = e) ? o : {
                            content_type: o.content_type
                        }), {
                            content_type: "CONTENT_TYPE_USER_PROFILE"
                        });
                    default:
                        throw Error("No variant of Content exists with 'content_type=".concat(e.content_type, "'"))
                }
            }(t.content) : void 0,
            abuse_type_keys: t.abuse_type_keys,
            appeal_by_time: new Date(t.appeal_by_time),
            remaining_appeal_attempts: t.remaining_appeal_attempts,
            state: t.state,
            appeals: t.appeals.map(nd),
            allowed_appeal_types: t.allowed_appeal_types.map(nu),
            evidence: (0, e1.u)(t, "evidence") ? null == (n = t.evidence) ? n : {
                type: n.type,
                elements: (0, e1.u)(n, "elements") ? n.elements : void 0,
                elementsObj: (0, e1.u)(n, "elementsObj") ? n.elementsObj : void 0,
                display_meta: null == (i = n.display_meta) ? i : {
                    lowercase_key: (0, e1.u)(i, "lowercase_key") ? i.lowercase_key : void 0,
                    capitalized_key: (0, e1.u)(i, "capitalized_key") ? i.capitalized_key : void 0,
                    icon: (0, e1.u)(i, "icon") ? i.icon : void 0
                }
            } : void 0,
            user_note: (0, e1.u)(t, "user_note") ? t.user_note : void 0
        }
    }
    var nm = function(e) {
        function t() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function n() {
                this.constructor = e
            }
            nr(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
        }(t, e), t.prototype.listViolationsRaw = function(e, t) {
            return nl(this, void 0, void 0, function() {
                var n, i, a;
                return ns(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new e1.w("userId", "Required parameter requestParameters.userId was null or undefined when calling listViolations.");
                            return n = {}, void 0 !== e.pageSize && (n.page_size = e.pageSize), void 0 !== e.pageToken && (n.page_token = e.pageToken), i = {}, [4, this.request({
                                path: "/v1/users/{user_id}/violations".replace("{".concat("user_id", "}"), encodeURIComponent(String(e.userId))),
                                schemaPath: "/v1/users/{user_id}/violations",
                                method: "GET",
                                headers: i,
                                query: n
                            }, t)];
                        case 1:
                            return a = r.sent(), [2, new e1.H(a, function(e) {
                                return null == e ? e : {
                                    violations: e.violations.map(nc),
                                    next_page_token: (0, e1.u)(e, "next_page_token") ? e.next_page_token : void 0
                                }
                            })]
                    }
                })
            })
        }, t.prototype.listViolations = function(e, t) {
            return nl(this, void 0, void 0, function() {
                return ns(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return [4, this.listViolationsRaw(e, t)];
                        case 1:
                            return [4, n.sent().value()];
                        case 2:
                            return [2, n.sent()]
                    }
                })
            })
        }, t
    }(e1._);
    let np = new class {
            listViolationsRaw(e) {
                return this.violationsApi.listViolationsRaw(e)
            }
            constructor() {
                (0, na._)(this, "violationsApi", void 0), this.violationsApi = new nm((0, tR.f)("moderation-appeal-service", "bedev2"))
            }
        },
        nf = e => "object" == typeof e && null !== e && !Array.isArray(e),
        nh = function(e) {
            for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), i = 1; i < t; i++) n[i - 1] = arguments[i];
            for (let t of n) {
                let n = e[t];
                if ("string" == typeof n && "" !== n) return n
            }
        },
        nv = function(e) {
            for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), i = 1; i < t; i++) n[i - 1] = arguments[i];
            for (let t of n) {
                let n = e[t];
                if (nf(n)) return n
            }
        },
        nx = e => {
            var t;
            if (!nf(e)) return !1;
            let n = null != (t = nv(e, "evidence")) ? t : {},
                i = nv(n, "display_meta", "displayMeta");
            return null != i && ("Label.Type.Post" === nh(i, "capitalized_key", "capitalizedKey") || "Label.TypeLower.Post" === nh(i, "lowercase_key", "lowercaseKey"))
        },
        ny = e => {
            var t, n;
            if (!nf(e)) return null;
            let i = nh(e, "uid");
            if (null == i) return null;
            let a = null != (t = (e => {
                    let t = nh(e, "create_time", "createTime");
                    if (null == t) return;
                    let n = new Date(t).getTime();
                    return Number.isNaN(n) ? void 0 : new Date(n).toISOString()
                })(e)) ? t : (e => {
                    var t;
                    let n = null == (t = nv(e, "evidence")) ? void 0 : t.elements;
                    if (Array.isArray(n)) {
                        for (let e of n)
                            if (nf(e) && "Label.UploadTime" === e.labelKey && "number" == typeof e.unix && Number.isFinite(e.unix) && e.unix > 0) return new Date(1e3 * e.unix).toISOString()
                    }
                })(e),
                r = (e => {
                    var t, n, i;
                    let a = null == (t = nv(e, "evidence")) ? void 0 : t.elements;
                    if (Array.isArray(a)) {
                        for (let e of a)
                            if (nf(e) && "Label.MomentDescription" === e.labelKey) {
                                let t = null != (n = null == (i = nh(e, "text")) ? void 0 : i.trim()) ? n : "";
                                return t.length > 0 ? t : void 0
                            }
                    }
                })(e);
            return {
                uid: i,
                abuseTypeLabelKeys: Object.values(null != (n = nv(e, "abuse_type_keys", "abuseTypeKeys")) ? n : {}).filter(e => "string" == typeof e && "" !== e),
                ...null != a ? {
                    uploadedAt: a
                } : {},
                ...null != r ? {
                    description: r
                } : {}
            }
        },
        ng = async e => {
            let t, n = [];
            for (let i = 0; i < 20; i += 1) {
                let i = await np.listViolationsRaw({
                        userId: String(e),
                        pageSize: 10,
                        pageToken: t
                    }),
                    a = await i.raw.json();
                if (!nf(a)) break;
                for (let e of Array.isArray(a.violations) ? a.violations : []) {
                    if (!nx(e)) continue;
                    let t = ny(e);
                    null != t && n.push(t)
                }
                if (null == (t = nh(a, "next_page_token", "nextPageToken"))) break
            }
            return n
        };
    var nb = e.i(11682);
    async function nI(e) {
        let t = URL.createObjectURL(e),
            n = document.createElement("video");
        try {
            return await new Promise((e, i) => {
                n.preload = "metadata", n.muted = !0, n.playsInline = !0, n.addEventListener("loadedmetadata", () => {
                    let t = n.duration;
                    !Number.isFinite(t) || t <= 0 ? i(Error("Video duration is unavailable")) : e(t)
                }, {
                    once: !0
                }), n.addEventListener("error", () => {
                    i(Error("Failed to load video duration"))
                }, {
                    once: !0
                }), n.src = t
            })
        } finally {
            URL.revokeObjectURL(t), n.removeAttribute("src"), n.load()
        }
    }
    let nw = "influencerVideo";
    async function nC(e) {
        let t = nb.md5.create();
        for (let n = 0; n < e.size; n += 5242880) {
            let i = Math.min(n + 5242880, e.size);
            t.update(await e.slice(n, i).arrayBuffer())
        }
        return t.hex()
    }
    async function nT(e, t) {
        let n = [];
        for (let [r, o] of e.entries()) {
            var i, a;
            let e = null != (i = o.chunkNum) ? i : r + 1;
            if (!o.url) throw Error("Pre-signed upload URL is missing for video chunk ".concat(e));
            let l = Number(o.contentStart),
                s = Number(o.contentLength),
                u = t.slice(l, l + s);
            if (u.size !== s) throw Error("Video chunk ".concat(e, " size mismatch: expected ").concat(s, " bytes, got ").concat(u.size));
            let d = await fetch(o.url, {
                method: null != (a = o.httpVerb) ? a : "PUT",
                body: u
            });
            if (!d.ok) throw Error("Failed to upload video chunk ".concat(e, ": ").concat(d.status, " ").concat(d.statusText));
            let c = d.headers.get("ETag");
            if (!c) throw Error("Missing ETag for video chunk ".concat(e));
            n.push({
                chunkNum: e,
                eTag: c.replaceAll(/["']/g, "")
            })
        }
        return n
    }
    async function nj(e) {
        var t, n, i, a, r, o;
        let {
            moment: l,
            file: s,
            displayName: u,
            uiLocale: d,
            sendVideoContentLanguage: c = !0
        } = e, m = await nI(s), p = await nC(s), f = {
            caption: l.description,
            ...c ? {
                contentLanguage: (null != (o = l.locale) ? o : t4(d)).toLowerCase()
            } : {},
            primaryCta: {
                experience: {
                    universeId: l.experienceId,
                    placeId: l.rootPlaceId
                }
            }
        }, h = await tq.postsCreatePost({
            postsCreatePostRequest: {
                common: f,
                influencerVideoPost: {
                    video: {
                        encryptedCreationContext: "",
                        file: {
                            contentType: "" !== s.type ? s.type : s.name.toLowerCase().endsWith(".mov") ? "video/quicktime" : "video/mp4",
                            filesizeBytes: s.size,
                            md5Checksum: p,
                            chunkPlan: function(e) {
                                let t = [];
                                for (let n = 0; n < e; n += 5242880) t.push(Math.min(5242880, e - n));
                                return t
                            }(s.size)
                        },
                        displayName: u,
                        description: l.description
                    },
                    durationSeconds: m
                }
            }
        }), v = null == (i = h.post) ? void 0 : i.operationId;
        if (null == v || "" === v) throw Error("Publish operation id is missing from the response");
        let x = null != (t = null == (a = h.uploads) ? void 0 : a.find(e => e.role === nw)) ? t : null == (r = h.uploads) ? void 0 : r[0];
        if (!(null == x ? void 0 : x.operationId)) throw Error("Create post response is missing the video upload target");
        let y = null != (n = x.uploadUrls) ? n : [];
        if (0 === y.length) throw Error("Create post response did not return any upload URLs");
        let g = await nT(y, s);
        return await tq.postsCompletePost({
            postsCompletePostRequest: {
                uploads: [{
                    role: nw,
                    operationId: x.operationId,
                    parts: g
                }]
            }
        }), {
            operationId: v
        }
    }
    async function nS(e) {
        if (!e.moment.experienceId) throw Error("Moment experience is required before publishing");
        if (0 === e.file.size) throw Error("Moment video file must not be empty");
        return nj(e)
    }
    var nM = e1;
    let nk = "/v2/get-or-create-static";
    class nE extends nM._ {
        async createStaticLink(e) {
            let t;
            if ("" === e.feedItemId) throw Error("Moment feed item id is required before creating a share link");
            let n = await this.request({
                    method: "POST",
                    path: nk,
                    schemaPath: nk,
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: {
                        linkType: 6,
                        targetId: e.feedItemId,
                        customData: JSON.stringify({
                            ...e.momentId ? {
                                momentId: e.momentId
                            } : {},
                            targetIdType: "feedItemId"
                        })
                    }
                }),
                i = await new nM.H(n).value();
            if ("string" != typeof i.link || 0 === i.link.length) throw Error("Moments share-link response did not contain a link");
            try {
                t = new URL(i.link)
            } catch (e) {
                throw Error("Moments share-link response contained an invalid URL")
            }
            if ("https:" !== t.protocol && "http:" !== t.protocol) throw Error("Moments share-link response contained an invalid URL");
            return i.link
        }
    }
    let nP = new nE((0, tR.f)("deeplinks", "bedev2")),
        nA = () => {
            let {
                ready: e,
                value: t
            } = (0, s.f)(b.h);
            return e && null != t && t
        },
        nL = () => {
            let {
                ready: e,
                value: t
            } = (0, s.f)(b.M);
            return e && null != t && t
        },
        nN = e => {
            var t, n;
            return e.status === eI ? e.draftId : null != (t = null != (n = e.feedItemId) ? n : e.momentId) ? t : ""
        },
        nR = e => ["momentsCreations", e],
        nU = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return [...nR(e), t]
        },
        n_ = () => {
            let {
                ready: e,
                value: t
            } = (0, s.f)(b.q);
            return e && null != t && t
        },
        nO = () => {
            let e, t, n, [{
                    momentStatus: i
                }, r] = (0, $.f)(["momentStatus"]),
                o = (0, eJ.d)(),
                {
                    user: l
                } = (0, z.f)(),
                s = n_() ? eT : eC;
            return {
                statusTab: (t = "moderated" === (e = null == i ? void 0 : Array.isArray(i) ? i[0] : i) ? ew : e, (n = s.find(e => e === t)) || eI),
                statusTabs: s,
                setStatusTab: (0, a.useCallback)(e => {
                    r({
                        momentStatus: e
                    }), e === eg && o.invalidateQueries({
                        queryKey: nR(null == l ? void 0 : l.id)
                    })
                }, [o, r, null == l ? void 0 : l.id])
            }
        },
        nD = async (e, t, n, i) => {
            let a = {
                draftId: t,
                fileSize: n.size,
                fileType: n.type
            };
            tQ(tB.PersistLocalVideo, a);
            try {
                let r, o, {
                    evictedMediaDraftIds: l
                } = await e_(e, t, n, (r = eW(window.localStorage.getItem(ex(e))), o = new Set(i.map(e => e.draftId)), [...i, ...r.filter(e => !o.has(e.draftId))]));
                return t$(tB.PersistLocalVideo, a), {
                    hasLocalVideo: !0,
                    storageEvictedMediaDraftIds: l
                }
            } catch (e) {
                return tY(tB.PersistLocalVideo, e, {
                    draftId: t,
                    fileSize: n.size,
                    fileType: n.type
                }), {
                    hasLocalVideo: !1,
                    storageEvictedMediaDraftIds: []
                }
            }
        };
    var nq = e.i(137785);
    let nz = (0, u.K)(e => {
        let {
            experience: t,
            hideTitle: n = !1,
            onChangeExperience: a
        } = e, {
            translate: r
        } = (0, u.A)();
        return (0, i.jsxs)("div", {
            className: "flex flex-col gap-y-xsmall width-full",
            children: [n ? null : (0, i.jsxs)("div", {
                className: "flex flex-row items-center justify-between",
                children: [(0, i.jsx)("span", {
                    className: "text-body-small content-muted",
                    children: r("CreateMomentModal.Preview.Title")
                }), a && (0, i.jsx)(em.f, {
                    variant: "Link",
                    size: "Small",
                    onClick: a,
                    children: r("Action.EEChange")
                })]
            }), (0, i.jsx)("div", {
                className: "padding-medium radius-medium bg-surface-200 width-full",
                children: (0, i.jsx)(nq.f, {
                    disableLink: !0,
                    target: t,
                    targetType: "Experience",
                    variant: "medium"
                })
            })]
        })
    }, [ee.f.Creations]);
    var nV = e.i(463693),
        nF = e.i(392782);
    let nG = "UniverseId",
        nB = "PlaceId",
        nK = "UniverseOrPlaceId",
        nH = /(?:https?:\/\/)?create\.roblox\.com\/dashboard\/creations\/experiences\/(\d+)/,
        nW = /(?:https?:\/\/)?(?:www\.)?roblox\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
        nX = /^(\d+)$/,
        nY = [{
            regex: /(?:https?:\/\/)?create\.sitetest\d\.robloxlabs\.com\/dashboard\/creations\/experiences\/(\d+)/,
            idType: nG
        }, {
            regex: /(?:https?:\/\/)?(?:www\.)?sitetest\d\.robloxlabs\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
            idType: nB
        }],
        nJ = async e => {
            var t;
            return null == (t = (await nF.f.multigetPlaceDetails([e]))[0]) ? void 0 : t.universeId
        }, nZ = async e => {
            var t;
            return null == (t = (await nF.f.getDetails([e])).data) ? void 0 : t.find(t => t.id === e)
        }, nQ = (0, u.K)(e => {
            let {
                onExperienceResolved: t,
                isDisabled: n = !1
            } = e, {
                translate: r
            } = (0, u.A)(), {
                ready: o,
                value: l
            } = (0, s.f)(b.G), [d, c] = (0, a.useState)(""), [m, p] = (0, a.useState)(!1), [f, h] = (0, a.useState)(), v = (0, a.useMemo)(() => [{
                regex: nH,
                idType: nG
            }, {
                regex: nW,
                idType: nB
            }, ...o && null != l && l ? nY : [], {
                regex: nX,
                idType: nK
            }], [l, o]), x = (0, a.useMemo)(() => d.trim().length > 0 && v.some(e => {
                let {
                    regex: t
                } = e;
                return t.test(d.trim())
            }), [v, d]), y = (0, a.useCallback)(async () => {
                var e, n, i, a;
                let o, l = d.trim(),
                    s = v.find(e => {
                        let {
                            regex: t
                        } = e;
                        return t.test(l)
                    });
                if (!s) return;
                let u = Number(null == (e = s.regex.exec(l)) ? void 0 : e[1]);
                if (!Number.isSafeInteger(u) || u <= 0) return void h(r("Error.ExperienceNotFound"));
                let m = {
                    inputValue: l,
                    idType: s.idType,
                    matchedId: u
                };
                p(!0), h(void 0), tQ(tB.ResolveExperience, m);
                try {
                    let e, l;
                    if (s.idType === nB) {
                        if (!(o = await nJ(u))) {
                            tY(tB.ResolveExperience, "Experience not found", {
                                ...m,
                                placeId: u,
                                reason: "ExperienceNotFound"
                            }), h(r("Error.ExperienceNotFound")), p(!1);
                            return
                        }
                        e = await nZ(o)
                    } else if (s.idType === nK) {
                        let [t, n] = await Promise.allSettled([nZ(u), nJ(u)]);
                        if ("rejected" === t.status) throw t.reason;
                        if (t.value) e = t.value, "fulfilled" === n.status && (l = null != n.value && n.value !== u);
                        else {
                            if ("rejected" === n.status) throw n.reason;
                            (o = n.value) && o !== u && (e = await nZ(o))
                        }
                    } else e = await nZ(u);
                    if (!(null == e ? void 0 : e.id)) {
                        tY(tB.ResolveExperience, "Experience not found", {
                            ...m,
                            experienceId: null != o ? o : u,
                            placeId: null != o ? u : void 0,
                            reason: "ExperienceNotFound"
                        }), h(r("Error.ExperienceNotFound")), p(!1);
                        return
                    }
                    t({
                        id: e.id,
                        name: null != (n = e.name) ? n : void 0,
                        description: null != (i = e.description) ? i : void 0,
                        rootPlaceId: null != (a = e.rootPlaceId) ? a : void 0
                    }), t$(tB.ResolveExperience, {
                        ...m,
                        experienceId: e.id,
                        placeId: e.id === o ? u : void 0,
                        isAmbiguousId: l
                    }), c("")
                } catch (e) {
                    tY(tB.ResolveExperience, e, {
                        ...m,
                        experienceId: null != o ? o : s.idType !== nB ? u : void 0,
                        placeId: null != o || s.idType === nB ? u : void 0
                    }), h(r("Error.ExperienceNotFound"))
                } finally {
                    p(!1)
                }
            }, [t, v, r, d]), g = (0, a.useCallback)(e => {
                "Enter" === e.key && x && (y(), e.preventDefault())
            }, [x, y]);
            return (0, i.jsxs)("div", {
                className: "flex flex-row gap-x-medium items-end width-full",
                children: [(0, i.jsx)("div", {
                    className: "grow-1 min-width-0",
                    children: (0, i.jsx)(nV.f, {
                        label: r("CreateMomentModal.ExperienceInput.Label"),
                        placeholder: r("CreateMomentModal.ExperienceInput.Placeholder"),
                        value: d,
                        onChange: e => {
                            c(e.target.value), h(void 0)
                        },
                        onKeyDown: g,
                        hasError: null != f,
                        error: f,
                        isDisabled: n || m,
                        size: "Medium"
                    })
                }), (0, i.jsx)(em.f, {
                    variant: "Emphasis",
                    size: "Medium",
                    className: f ? "margin-bottom-[22px]" : void 0,
                    isDisabled: !x || m,
                    isLoading: m,
                    onClick: () => {
                        y()
                    },
                    children: r("Action.Add")
                })]
            })
        }, [ee.f.Creations, ee.f.Controls]);
    var n$ = e.i(209431),
        n0 = e.i(180763);
    let n1 = (0, u.K)(e => {
        let {
            value: t,
            onChange: n,
            isDisabled: r = !1
        } = e, {
            translate: o
        } = (0, u.A)(), l = o("CreateMomentModal.LanguageInput.Label"), s = o("CreateMomentModal.LanguageInput.Placeholder"), d = (0, a.useCallback)(e => {
            t2.has(e) && n(e)
        }, [n]);
        return (0, i.jsx)("div", {
            className: "width-full",
            "data-testid": "moments-language-select",
            children: (0, i.jsx)(n$.x, {
                className: "width-full [&_.content-system-alert]:text-caption-medium",
                size: "Medium",
                label: l,
                ariaLabel: l,
                placeholder: s,
                value: t,
                isDisabled: r,
                onValueChange: d,
                children: (0, i.jsx)(n0.k, {
                    children: (0, i.jsx)(n0.T, {
                        children: t1.map(e => (0, i.jsx)(n0.d, {
                            value: e,
                            title: (0, u.t)(e)
                        }, e))
                    })
                })
            })
        })
    }, [ee.f.Creations]);
    var n2 = e.i(321211);
    let n4 = ["mp4", "mov"],
        n5 = ["video/mp4", "video/quicktime"];
    var n8 = ((n = {}).FileTooBig = "FileTooBig", n.FileWrongType = "FileWrongType", n.DurationExceeded = "DurationExceeded", n.ResolutionExceeded = "ResolutionExceeded", n.MetadataUnavailable = "MetadataUnavailable", n);
    let n3 = e => {
            var t, n;
            let i;
            return e.size > 0xc800000 ? "FileTooBig" : null != (i = null == (n = (t = e).name.split(".").pop()) ? void 0 : n.toLowerCase()) && n4.some(e => e === i) && ("" === t.type || n5.includes(t.type)) ? null : "FileWrongType"
        },
        n7 = async e => {
            try {
                let t = await new Promise((t, n) => {
                    let i = document.createElement("video");
                    i.preload = "metadata", i.muted = !0, i.playsInline = !0;
                    let a = URL.createObjectURL(e);
                    i.addEventListener("loadedmetadata", () => {
                        URL.revokeObjectURL(a);
                        let e = i.duration;
                        !Number.isFinite(e) || e <= 0 ? n(Error("Video duration is unavailable")) : t({
                            duration: e,
                            width: i.videoWidth,
                            height: i.videoHeight
                        })
                    }, {
                        once: !0
                    }), i.addEventListener("error", () => {
                        URL.revokeObjectURL(a), n(Error("Failed to load video metadata"))
                    }, {
                        once: !0
                    }), i.src = a
                });
                return (e => {
                    let {
                        duration: t,
                        width: n,
                        height: i
                    } = e;
                    return t > 180.1 ? "DurationExceeded" : n > 4096 || i > 2160 ? "ResolutionExceeded" : null
                })(t)
            } catch (e) {
                return "MetadataUnavailable"
            }
        }, n6 = async e => {
            let t = [],
                n = [];
            for (let i of e) {
                let e = n3(i);
                if (null != e) {
                    n.push({
                        file: i,
                        reason: e
                    });
                    continue
                }
                let a = await n7(i);
                if (null != a) {
                    n.push({
                        file: i,
                        reason: a
                    });
                    continue
                }
                t.push(i)
            }
            return {
                validFiles: t,
                errors: n
            }
        }, n9 = n4.map(e => e.toUpperCase()).join("/"), ie = (0, u.K)(e => {
            let {
                hasSelectedExperience: t,
                hasSelectedLanguage: n,
                selectedFiles: r,
                isUploading: o = !1,
                onFilesChange: l,
                onValidationErrorsChange: s
            } = e, {
                translate: d
            } = (0, u.A)(), [c, m] = (0, a.useState)(!1), p = d("CreateMomentModal.DropTarget.UploadButton"), f = d("CreateMomentModal.DropTarget.NoExperienceAddedText"), h = d("CreateMomentModal.DropTarget.ExperienceAddedText"), [v, x] = (0, a.useState)(!1), y = t && n, g = t ? h : f, b = (0, a.useRef)(l), I = (0, a.useRef)(s), w = (0, a.useRef)(d);
            b.current = l, I.current = s, w.current = d;
            let C = (0, a.useCallback)(async e => {
                    var t, n, i, a;
                    if (x(!1), !y || o || c) return;
                    let r = Array.from(null != e ? e : []);
                    if (0 !== r.length) {
                        null == (t = I.current) || t.call(I, []), m(!0);
                        try {
                            let {
                                validFiles: e,
                                errors: t
                            } = await n6(r);
                            if (t.length > 0) {
                                for (let {
                                        file: e,
                                        reason: n
                                    }
                                    of t) tY(tB.ValidateVideo, n, {
                                    fileSize: e.size,
                                    fileType: e.type,
                                    reason: n
                                });
                                null == (n = I.current) || n.call(I, (i = w.current, a = t.map(e => {
                                    let {
                                        reason: t
                                    } = e;
                                    return t
                                }), [...new Set(a)].map(e => ((e, t) => {
                                    switch (t) {
                                        case n8.FileTooBig:
                                            return e("CreateMomentModal.Error.FileTooBigMegabytes", {
                                                maxFileSizeMB: new Intl.NumberFormat().format(200)
                                            });
                                        case n8.FileWrongType:
                                            return e("CreateMomentModal.Error.FileWrongType", {
                                                formats: n9
                                            });
                                        case n8.DurationExceeded:
                                            return e("CreateMomentModal.Error.DurationExceeded", {
                                                maxDurationMinutes: String(3)
                                            });
                                        case n8.ResolutionExceeded:
                                            return e("CreateMomentModal.Error.ResolutionExceeded", {
                                                maxWidth: String(4096),
                                                maxHeight: String(2160)
                                            });
                                        case n8.MetadataUnavailable:
                                            return e("CreateMomentModal.Error.MetadataUnavailable");
                                        default:
                                            throw Error("Unhandled Moments video reject reason: ".concat(String(t)))
                                    }
                                })(i, e))))
                            }
                            e.length > 0 && b.current(e)
                        } finally {
                            m(!1)
                        }
                    }
                }, [y, o, c]),
                T = (0, a.useCallback)(() => {
                    !y || o || c || x(!0)
                }, [y, o, c]),
                j = (0, a.useCallback)(() => {
                    x(!1)
                }, []),
                S = !y || o || c;
            return (0, i.jsx)("div", {
                className: "flex flex-col gap-y-small width-full",
                children: (0, i.jsx)(n2.f, {
                    accept: "video/mp4,video/quicktime,.mp4,.mov",
                    multiple: !0,
                    size: 0xc800000,
                    onChange: C,
                    onDragActiveHandler: T,
                    onDragLeaveHandler: j,
                    className: "width-full",
                    children: (e, t, n, a, l) => (0, i.jsxs)("div", {
                        role: "presentation",
                        onKeyDown: t,
                        onDrop: n,
                        onDragOver: a,
                        onDragLeave: l,
                        className: "flex flex-col items-center justify-center gap-y-small padding-xlarge radius-medium stroke-standard width-full min-height-250 ".concat(v ? "bg-shift-200" : "bg-surface-100"),
                        children: [(0, i.jsx)(em.f, {
                            variant: "Standard",
                            size: "Medium",
                            type: "button",
                            icon: o || c ? void 0 : "icon-regular-arrow-up-from-line",
                            isDisabled: S,
                            onClick: e,
                            children: o || c ? (0, i.jsxs)("span", {
                                className: "inline-flex items-center gap-xsmall",
                                children: [(0, i.jsx)(Y.f, {
                                    ariaLabel: p,
                                    size: "Small",
                                    variant: "Indeterminate"
                                }), p]
                            }) : p
                        }), (0, i.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: g
                        }), r.map(e => (0, i.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: e.name
                        }, "".concat(e.name, "-").concat(e.lastModified)))]
                    })
                })
            })
        }, [ee.f.Creations]), it = (0, u.K)(e => {
            let {
                open: t,
                onOpenChange: n,
                onMomentUploaded: r
            } = e, {
                addMoments: o
            } = eY(), {
                setStatusTab: l
            } = nO(), s = nL(), {
                translate: d
            } = (0, u.A)(), {
                locale: c
            } = (0, u.z)(), m = t4(c), [p, f] = (0, a.useState)(), [h, v] = (0, a.useState)(), x = null != h ? h : m, [y, g] = (0, a.useState)([]), [b, I] = (0, a.useState)([]), w = (0, a.useRef)(0), {
                uploadVideos: C,
                isUploading: T
            } = (() => {
                let {
                    user: e
                } = (0, z.f)(), [t, n] = (0, a.useState)(!1), [i, r] = (0, a.useState)(0);
                return {
                    uploadVideo: (0, a.useCallback)(async t => {
                        let {
                            experience: i,
                            locale: a,
                            file: o
                        } = t, l = null == e ? void 0 : e.id;
                        if (null == l) throw Error("Cannot upload Moments video without a signed-in user");
                        n(!0), r(0);
                        try {
                            var s;
                            let e = await nn({
                                    experienceId: i.id,
                                    experienceName: null != (s = i.name) ? s : "",
                                    rootPlaceId: i.rootPlaceId,
                                    ...null != a ? {
                                        locale: a
                                    } : {},
                                    file: o,
                                    onProgress: r
                                }),
                                {
                                    hasLocalVideo: t
                                } = await nD(l, e.draftId, o, []);
                            return {
                                ...e,
                                hasLocalVideo: t
                            }
                        } finally {
                            n(!1), r(0)
                        }
                    }, [null == e ? void 0 : e.id]),
                    uploadVideos: (0, a.useCallback)(async t => {
                        let {
                            experience: i,
                            locale: a,
                            files: o
                        } = t, l = null == e ? void 0 : e.id;
                        if (null == l) throw Error("Cannot upload Moments video without a signed-in user");
                        if (0 === o.length) return {
                            moments: [],
                            storageEvictedMediaDraftIds: []
                        };
                        n(!0), r(0);
                        try {
                            let e = [],
                                t = [];
                            for (let n of o) {
                                var s;
                                let o = await nn({
                                        experienceId: i.id,
                                        experienceName: null != (s = i.name) ? s : "",
                                        rootPlaceId: i.rootPlaceId,
                                        ...null != a ? {
                                            locale: a
                                        } : {},
                                        file: n,
                                        onProgress: r
                                    }),
                                    {
                                        hasLocalVideo: u,
                                        storageEvictedMediaDraftIds: d
                                    } = await nD(l, o.draftId, n, e);
                                t.push(...d), e.push({
                                    ...o,
                                    hasLocalVideo: u
                                })
                            }
                            return {
                                moments: e,
                                storageEvictedMediaDraftIds: [...new Set(t)]
                            }
                        } finally {
                            n(!1), r(0)
                        }
                    }, [null == e ? void 0 : e.id]),
                    isUploading: t,
                    uploadProgress: i
                }
            })(), j = (0, a.useCallback)(() => {
                f(void 0), v(void 0), g([]), I([])
            }, []), S = (0, a.useCallback)(() => {
                n(!1), j()
            }, [n, j]), M = (0, a.useCallback)(e => {
                f(e)
            }, []), k = (0, a.useCallback)(e => {
                v(e)
            }, []), E = (0, a.useCallback)(() => {
                w.current += 1, g([]), I([]), f(void 0)
            }, []), P = (0, a.useCallback)(e => {
                !T && (n(e), e || j())
            }, [T, n, j]), A = (0, a.useCallback)(e => {
                I(e)
            }, []), L = (0, a.useCallback)(() => {
                I([])
            }, []), N = (0, a.useCallback)(async e => {
                var t, n, i;
                if (0 === e.length || (null == p ? void 0 : p.id) == null || s && null == x || T) return void g(e);
                let a = w.current + 1;
                w.current = a, g(e), tQ(tB.UploadVideo, {
                    experienceId: p.id,
                    fileCount: e.length,
                    fileSize: e.reduce((e, t) => e + t.size, 0),
                    fileType: null == (t = e[0]) ? void 0 : t.type,
                    ...s ? {
                        locale: x
                    } : {}
                });
                try {
                    let {
                        moments: t,
                        storageEvictedMediaDraftIds: i
                    } = await C({
                        experience: p,
                        files: e,
                        ...s ? {
                            locale: x
                        } : {}
                    });
                    if (w.current !== a) return;
                    r ? t.forEach(e => {
                        r(e)
                    }) : o(t, {
                        storageEvictedMediaDraftIds: i
                    }), t$(tB.UploadVideo, {
                        experienceId: p.id,
                        fileCount: t.length,
                        persistedVideoCount: t.filter(e => e.hasLocalVideo).length,
                        fileSize: e.reduce((e, t) => e + t.size, 0),
                        fileType: null == (n = e[0]) ? void 0 : n.type,
                        ...s ? {
                            locale: x
                        } : {}
                    }), l(eI), S()
                } catch (t) {
                    if (w.current !== a) return;
                    tY(tB.UploadVideo, t, {
                        experienceId: p.id,
                        fileCount: e.length,
                        fileSize: e.reduce((e, t) => e + t.size, 0),
                        fileType: null == (i = e[0]) ? void 0 : i.type,
                        ...s ? {
                            locale: x
                        } : {}
                    }), g([])
                }
            }, [o, S, s, T, r, p, x, l, C]), R = d("CreateMomentModal.Title"), U = b[0], _ = b.length > 1 ? b.slice(1).join(" ") : void 0;
            return (0, i.jsx)(ef.N, {
                open: t,
                onOpenChange: P,
                size: "Large",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: d("Action.Close"),
                children: (0, i.jsx)(ef.d, {
                    className: "flex flex-col min-width-0 width-[min(720px,95vw)] !max-width-[min(720px,95vw)]",
                    children: (0, i.jsxs)(ef.K, {
                        className: "flex flex-col gap-y-medium",
                        children: [(0, i.jsx)(ef.F, {
                            className: "text-heading-small content-emphasis margin-none",
                            children: R
                        }), null != U ? (0, i.jsx)("div", {
                            className: "width-full margin-top-small padding-bottom-small",
                            children: (0, i.jsx)(ep.f, {
                                className: "width-full",
                                variant: "Feedback",
                                severity: "Error",
                                hasCloseAffordance: !0,
                                onDismiss: L,
                                closeLabel: d("Action.Close"),
                                "data-testid": "moments-video-validation-error-banner",
                                children: (0, i.jsxs)("div", {
                                    className: "flex flex-col gap-xsmall",
                                    children: [(0, i.jsx)("span", {
                                        className: "text-label-medium content-emphasis",
                                        children: U
                                    }), null != _ ? (0, i.jsx)("span", {
                                        className: "text-body-medium content-default",
                                        children: _
                                    }) : null]
                                })
                            })
                        }) : null, p ? (0, i.jsx)(nz, {
                            experience: p,
                            onChangeExperience: E
                        }) : (0, i.jsx)(nQ, {
                            onExperienceResolved: M,
                            isDisabled: T
                        }), s ? (0, i.jsx)(n1, {
                            value: x,
                            onChange: k,
                            isDisabled: T
                        }) : null, (0, i.jsx)(ie, {
                            hasSelectedExperience: (null == p ? void 0 : p.id) != null,
                            hasSelectedLanguage: !s || null != x,
                            selectedFiles: y,
                            isUploading: T,
                            onFilesChange: N,
                            onValidationErrorsChange: A
                        })]
                    })
                })
            })
        }, [ee.f.Creations, ee.f.Controls]);

    function ii() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
        (0, eh.G)({
            component: it,
            props: e,
            options: {
                mode: "standalone"
            }
        })
    }
    let ia = () => ii(),
        ir = () => {
            let {
                translate: e
            } = (0, u.A)();
            return (0, i.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, i.jsx)(em.f, {
                    variant: "Emphasis",
                    size: "Large",
                    type: "button",
                    onClick: ia,
                    children: e("Action.CreateMoments")
                })
            })
        };
    var io = e.i(589611);
    let il = e => {
            let {
                tabs: t = eC,
                selected: n,
                onChange: a,
                labels: r,
                groupLabel: o
            } = e;
            return (0, i.jsx)("div", {
                className: "inline-flex wrap items-center gap-small",
                "data-testid": "moments-status-filter-pills",
                role: "radiogroup",
                "aria-label": o,
                children: t.map(e => (0, i.jsx)(io.f, {
                    "data-testid": "moments-status-pill-".concat(e),
                    isChecked: n === e,
                    size: "Medium",
                    text: r[e],
                    onCheckedChange: t => {
                        t && a(e)
                    }
                }, e))
            })
        },
        is = () => {
            let {
                translate: e
            } = (0, u.A)(), {
                statusTab: t,
                statusTabs: n,
                setStatusTab: r
            } = nO(), o = (0, a.useMemo)(() => ({
                [eg]: e("MomentsTable.Pills.Active"),
                [eI]: e("MomentsTable.Pills.Draft"),
                [ew]: e("MomentsTable.Pills.Removed")
            }), [e]);
            return (0, i.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, i.jsx)(il, {
                    groupLabel: e("MomentsTable.Header.Status"),
                    tabs: n,
                    labels: o,
                    selected: t,
                    onChange: r
                })
            })
        };
    var iu = e.i(28918),
        id = e.i(253536),
        ic = e.i(418564);
    let im = e => {
            var t;
            let {
                data: n
            } = e, {
                translate: a
            } = (0, u.A)(), r = (null == n ? void 0 : n.accessAllowed) === !1;
            if (!r) return null;
            let o = null != (t = null == n ? void 0 : n.daysToUnblock) ? t : 0,
                l = r && -1 === o;
            return (0, i.jsx)(ic.f, {
                alertTitle: l ? a("Heading.PermanentlyCreationBanned") : a("Heading.TemporaryCreationBanned", {
                    days: o.toString()
                }),
                alertDescription: a(l ? "Description.PermanentlyCreationBanned" : "Description.TemporaryCreationBanned"),
                severity: "warning",
                externalLink: id.P,
                linkLabel: a("Label.MarketplacePolicy"),
                allowCloseDialog: !1
            })
        },
        ip = () => {
            let {
                data: e,
                isPending: t,
                isError: n
            } = (() => {
                let {
                    status: e,
                    user: t
                } = (0, z.f)(), n = "success" === e ? null == t ? void 0 : t.id : void 0;
                return (0, e0.f)({
                    queryKey: ["creations", "creationAccess", n],
                    queryFn: () => iu.f.checkCreationAccess(),
                    enabled: null != n,
                    staleTime: 3e5
                })
            })();
            return t || n && void 0 === e ? null : (0, i.jsx)(im, {
                data: e
            })
        };
    var ih = e.i(131385);
    let iv = e => {
        var t;
        let {
            showcases: n
        } = e, {
            translate: r
        } = (0, u.A)(), [{
            activeTab: o
        }, l] = (0, $.f)(["activeTab", "filterIndex"]), {
            l1Options: s,
            activeL1Key: d,
            isLoading: c
        } = (0, ih.f)(!0), m = (0, v.Y)(o), p = (0, v.Z)(o), f = (0, a.useCallback)(e => {
            e && l({
                activeTab: (0, v.c)(e),
                filterIndex: 0
            })
        }, [l]), h = (0, a.useCallback)(() => {
            l({
                activeTab: (0, v.c)(v.X),
                filterIndex: 0
            })
        }, [l]), x = (0, a.useCallback)(() => {
            l({
                activeTab: (0, v.c)(v.w),
                filterIndex: 0
            })
        }, [l]), y = null != (t = null == n ? void 0 : n.isSelected) && t, g = null == n ? void 0 : n.onSelect, b = (0, a.useCallback)(() => {
            y || null == g || g()
        }, [y, g]), I = r("Label.Categories");
        return !c || m || y ? (0, i.jsxs)("fieldset", {
            className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
            "aria-label": I,
            children: [(0, i.jsx)(io.f, {
                text: r("Label.AllAssetTypes"),
                size: "Medium",
                variant: "Standard",
                isChecked: m,
                onCheckedChange: h
            }), (0, i.jsx)(io.f, {
                text: r("Label.Avatars"),
                size: "Medium",
                variant: "Standard",
                isChecked: p,
                onCheckedChange: x
            }), s.map(e => {
                var t;
                return (0, i.jsx)(io.f, {
                    text: (0, el.s)(e, r),
                    size: "Medium",
                    variant: "Standard",
                    isChecked: e.taxonomyKey === d,
                    onCheckedChange: () => f(e.taxonomyKey)
                }, null != (t = e.taxonomyKey) ? t : e.nameKey)
            }), n && (0, i.jsx)(io.f, {
                text: n.text,
                size: "Medium",
                variant: "Standard",
                isChecked: y,
                onCheckedChange: b
            })]
        }) : null
    };
    var ix = e.i(348558),
        iy = e.i(100226);
    let ig = e => {
            let {
                submenuItem: t,
                isSelected: n,
                onSelect: r
            } = e, {
                translate: o
            } = (0, u.A)(), l = (0, a.useCallback)(() => {
                n || r(t)
            }, [n, r, t]);
            return (0, i.jsx)(io.f, {
                text: o(t.nameKey),
                size: "Medium",
                variant: "Standard",
                isChecked: n,
                onCheckedChange: l
            })
        },
        ib = e => {
            let {
                menuState: t,
                onMenuStateChange: n,
                group: r
            } = e, {
                translate: o
            } = (0, u.A)(), {
                menuItem: l,
                submenuItem: s
            } = t, d = (0, a.useCallback)(e => {
                n({
                    menuItem: l,
                    submenuItem: e
                })
            }, [l, n]), m = ((e, t) => {
                let n = I(),
                    i = (0, iy.f)(),
                    r = (0, ix.f)(),
                    {
                        data: o
                    } = (0, e0.f)({
                        queryKey: ["avatar-items-entry-point-asset-types"],
                        queryFn: y.X,
                        staleTime: 3e5
                    });
                return (0, a.useMemo)(() => {
                    var a, l;
                    return null != (a = null == (l = e.menuItem.submenuItems) ? void 0 : l.filter(a => g.f.isMenuItemEnabled(a, t, "Label.AvatarItems" === e.menuItem.nameKey ? null == o ? void 0 : o.has(a.type) : void 0, o, n, i, r))) ? a : []
                }, [e.menuItem.submenuItems, e.menuItem.nameKey, t, o, n, i, r])
            })(t, r), p = (0, v.k)(g.f.getAssetType(t)), f = m.find(e => e.type === c.f.Showcase), h = (0, a.useMemo)(() => f && {
                text: o(f.nameKey),
                isSelected: s === f,
                onSelect: () => d(f)
            }, [f, s, d, o]);
            return (0, i.jsx)("div", {
                className: "max-width-full max-large:padding-top-[24px]",
                children: p ? (0, i.jsx)(iv, {
                    showcases: h
                }) : (0, i.jsx)("fieldset", {
                    className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
                    "aria-label": o(l.nameKey),
                    children: m.map(e => (0, i.jsx)(ig, {
                        submenuItem: e,
                        isSelected: s === e,
                        onSelect: d
                    }, e.type))
                })
            })
        };
    var iI = e.i(482979),
        iw = e.i(188906),
        iC = e.i(864201),
        iT = e.i(849641),
        ij = e.i(239328),
        iS = e.i(823062),
        iM = e.i(198528),
        ik = e.i(638016),
        iE = e.i(704443),
        iP = e.i(433285),
        iA = e.i(148792),
        iL = e.i(8994),
        iN = e.i(402976),
        iR = e.i(563947),
        iU = e.i(397407),
        i_ = e.i(215680),
        iO = e.i(828200),
        iD = e.i(144512),
        iq = e.i(391864),
        iz = e.i(328678),
        iV = e.i(455158),
        iF = e.i(626890),
        iG = e.i(779767),
        iB = e.i(47277),
        iK = e.i(12246),
        iH = e.i(913893),
        iW = e.i(185915);

    function iX(e) {
        if (void 0 === e.id || void 0 === e.autoPublishEnabled) throw Error("Publishing preferences response was malformed");
        return e
    }
    async function iY(e) {
        return iX(await iH.f.getPublishingPreferences(e))
    }
    async function iJ(e) {
        return iX(await iH.f.createPublishingPreferences(e))
    }
    var iZ = e.i(812141),
        iQ = e.i(696564);
    let i$ = e => {
        let {
            label: t,
            children: n,
            className: a,
            labelClassName: r
        } = e;
        return (0, i.jsxs)(i.Fragment, {
            children: [(0, i.jsxs)("div", {
                className: null != a ? a : "grid [grid-template-columns:175px_1fr] items-center padding-y-large",
                children: [(0, i.jsx)("span", {
                    className: "text-label-large ".concat(null != r ? r : ""),
                    children: t
                }), (0, i.jsx)("span", {
                    className: "[display:contents]",
                    children: n
                })]
            }), (0, i.jsx)(iR.f, {})]
        })
    };

    function i0(e) {
        return 4 === e || 2 === e
    }

    function i1(e, t, n) {
        return e && t && "all" === n ? 1 : e && t && "specific" === n ? 4 : e && !t ? 3 : !e && t ? 2 : 0
    }
    let i2 = e => {
            var t;
            let {
                open: n,
                onClose: r
            } = e, {
                translate: o
            } = (0, u.A)(), {
                enqueue: l
            } = (0, iK.J)(), {
                user: s
            } = (0, z.f)(), d = (0, h.W)(), c = null == d ? void 0 : d.id, {
                data: m
            } = (0, iZ.U)(iH.f), p = null != (t = null == m ? void 0 : m.maxCollectiblePrice) ? t : iQ.N, [f, v] = (0, a.useState)(!0), [x, y] = (0, a.useState)(!1), [g, b] = (0, a.useState)(""), [I, w] = (0, a.useState)(""), [C, T] = (0, a.useState)(!0), [j, S] = (0, a.useState)(!0), [M, k] = (0, a.useState)(!0), [E, P] = (0, a.useState)("all"), [A, L] = (0, a.useState)(""), [N, R] = (0, a.useState)(!1);
            (0, a.useEffect)(() => {
                n && iY(c).then(e => {
                    b(String(e.priceOffset)), w(e.priceInRobux > 0 ? String(e.priceInRobux) : ""), T(e.enableRegionalPricing);
                    let t = function(e) {
                        switch (e) {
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
                    }(e.saleLocationType);
                    S(t.sellInMarketplace), k(t.sellInExperiences), P(t.experienceLocationMode), e.places.length > 0 && L(e.places.join(","))
                }).catch(e => {
                    var t;
                    (null == (t = (0, iW.f)(e)) ? void 0 : t.status) !== 404 && (R(!0), l({
                        message: o("Message.ErrorProcessingRequest"),
                        autoHide: !0,
                        autoHideDuration: 3e3,
                        anchorOrigin: {
                            vertical: "bottom",
                            horizontal: "left"
                        }
                    }))
                }).finally(() => v(!1))
            }, [n, c, l, o]);
            let U = (0, a.useCallback)(async () => {
                    if (null == s ? void 0 : s.id) {
                        y(!0);
                        try {
                            let e = i1(j, M, E),
                                t = i0(e) ? A.split(",").filter(Boolean).map(e => Number(e)) : [];
                            await iJ({
                                creatorUserId: s.id,
                                creatorGroupId: c,
                                publishingType: 2,
                                saleLocationType: e,
                                places: t,
                                priceInRobux: Number(I) || 0,
                                priceOffset: Number(g),
                                isFree: !1,
                                enableRegionalPricing: C,
                                isRentalOptIn: !1,
                                autoPublishEnabled: !0
                            }), l({
                                message: o("Message.PublishingDefaultsSaved"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            }), r()
                        } catch (t) {
                            let e = await (0, tV.f)(t);
                            l({
                                message: o((null == e ? void 0 : e.code) === 9 ? "Message.UserMissingGroupPermissions" : "Message.PublishingUnsuccessful"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            })
                        } finally {
                            y(!1)
                        }
                    }
                }, [s, c, j, M, E, A, I, g, C, l, r, o]),
                _ = (0, a.useCallback)(() => {
                    U()
                }, [U]),
                O = (0, a.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === t || +t <= p) && b(t)
                }, [p]),
                D = (0, a.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === t || +t <= p) && w(t)
                }, [p]),
                q = (0, a.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9,]/g, "").replaceAll(/,{2,}/g, ",").replace(/^,/, "").split(",").map(e => e.replace(/^0+(\d)/, "$1")).filter(e => "0" !== e).join(","),
                        n = t.split(",").filter(Boolean);
                    if (!(n.length > 5)) {
                        if (5 === n.length && t.endsWith(",")) return void L(t.slice(0, -1));
                        L(t)
                    }
                }, []),
                V = f || x || N || !j && !M || "" === g || "" === I || 0 >= Number(I) || i0(i1(j, M, E)) && 0 === A.split(",").filter(Boolean).length;
            return (0, i.jsxs)(iA.f, {
                open: n,
                onClose: r,
                maxWidth: "Medium",
                color: "primaryBrand",
                PaperProps: {
                    className: "[width:580px]"
                },
                children: [(0, i.jsx)(iN.f, {
                    className: "padding-bottom-none",
                    children: (0, i.jsxs)("div", {
                        className: "flex justify-between items-start",
                        children: [(0, i.jsx)("span", {
                            className: "text-heading-small",
                            children: o("Heading.StudioPublishSettings")
                        }), (0, i.jsx)(i_.f, {
                            "aria-label": "Close",
                            onClick: r,
                            size: "small",
                            color: "inherit",
                            children: (0, i.jsx)(iO.f, {})
                        })]
                    })
                }), (0, i.jsxs)(iL.f, {
                    className: "padding-top-small",
                    children: [(0, i.jsx)(iB.f, {
                        variant: "body2",
                        className: "[opacity:0.7] padding-bottom-medium",
                        children: o("Description.StudioPublishSettingsSubtitle")
                    }), (0, i.jsx)(i$, {
                        label: o("Label.Availability"),
                        children: (0, i.jsx)("span", {
                            className: "text-label-large [margin-left:12px]",
                            children: o("Label.NonLimited")
                        })
                    }), (0, i.jsx)(i$, {
                        label: o("Label.PriceConfigurations"),
                        className: "grid [grid-template-columns:175px_1fr] padding-y-large gap-xsmall",
                        labelClassName: "padding-top-small",
                        children: (0, i.jsxs)("div", {
                            className: "flex flex-col [flex:1] gap-xsmall",
                            children: [(0, i.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, i.jsx)(iF.f, {
                                    id: "price-offset",
                                    label: "",
                                    placeholder: o("Placeholder.AmountAbovePriceFloor"),
                                    variant: "outlined",
                                    size: "small",
                                    value: g,
                                    onChange: O,
                                    fullWidth: !0
                                }), (0, i.jsx)(iG.f, {
                                    title: o("Tooltip.AmountAbovePriceFloor"),
                                    children: (0, i.jsx)(i_.f, {
                                        "aria-label": "price offset info",
                                        size: "small",
                                        children: (0, i.jsx)(iD.f, {})
                                    })
                                })]
                            }), (0, i.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, i.jsx)(iF.f, {
                                    id: "price-floor-minimum",
                                    label: "",
                                    placeholder: o("Placeholder.DoNotPriceBelow"),
                                    variant: "outlined",
                                    size: "small",
                                    value: I,
                                    onChange: D,
                                    fullWidth: !0
                                }), (0, i.jsx)(iG.f, {
                                    title: o("Tooltip.MinimumPriceFloor"),
                                    children: (0, i.jsx)(i_.f, {
                                        "aria-label": "minimum price info",
                                        size: "small",
                                        children: (0, i.jsx)(iD.f, {})
                                    })
                                })]
                            })]
                        })
                    }), (0, i.jsx)(i$, {
                        label: o("Label.RegionalPricing"),
                        children: (0, i.jsx)(iV.f, {
                            checked: C,
                            onChange: () => T(e => !e),
                            "aria-label": "Regional Pricing"
                        })
                    }), (0, i.jsx)(i$, {
                        label: o("Label.SellInMarketplace"),
                        children: (0, i.jsx)(iV.f, {
                            checked: j,
                            onChange: () => {
                                let e = !j;
                                e || P("specific"), S(e)
                            },
                            "aria-label": "Sell in Marketplace"
                        })
                    }), (0, i.jsx)(i$, {
                        label: o("Label.SellInExperiences"),
                        children: (0, i.jsx)(iV.f, {
                            checked: M,
                            onChange: () => k(e => !e),
                            "aria-label": "Sell in experiences"
                        })
                    }), M && (0, i.jsxs)(i.Fragment, {
                        children: [(0, i.jsx)(iR.f, {}), (0, i.jsxs)("div", {
                            className: "padding-y-large",
                            children: [(0, i.jsxs)("div", {
                                className: "grid [grid-template-columns:175px_1fr] items-center",
                                children: [(0, i.jsx)("span", {
                                    className: "text-label-large",
                                    children: o("Label.ExperienceLocations")
                                }), (0, i.jsxs)(iz.f, {
                                    row: !0,
                                    value: E,
                                    onChange: e => {
                                        let t = e.target.value;
                                        ("all" === t || "specific" === t) && P(t)
                                    },
                                    className: "flex flex-row no-wrap gap-xsmall [margin-left:12px]",
                                    children: [(0, i.jsx)(iU.f, {
                                        value: "all",
                                        disabled: !j,
                                        control: (0, i.jsx)(iq.f, {
                                            "aria-label": o("Label.AllGames"),
                                            size: "small"
                                        }),
                                        label: o("Label.AllGames"),
                                        className: "margin-right-medium"
                                    }), (0, i.jsx)(iU.f, {
                                        value: "specific",
                                        control: (0, i.jsx)(iq.f, {
                                            "aria-label": o("Label.SpecificExperiences"),
                                            size: "small"
                                        }),
                                        label: o("Label.SpecificExperiences")
                                    })]
                                })]
                            }), "specific" === E && (0, i.jsxs)("div", {
                                className: "[margin-left:187px] [margin-top:10px]",
                                children: [(0, i.jsx)(iF.f, {
                                    id: "place-ids",
                                    label: "",
                                    placeholder: o("Placeholder.EnterExperienceIDs"),
                                    variant: "outlined",
                                    size: "small",
                                    value: A,
                                    onChange: q,
                                    fullWidth: !0
                                }), (0, i.jsx)(iB.f, {
                                    variant: "caption",
                                    className: "[opacity:0.6] block [margin-top:4px]",
                                    children: (0, i.jsx)("span", {
                                        children: "".concat(A ? A.split(",").filter(Boolean).length : 0, "/").concat(5, " ").concat(o("Label.ExperiencesCount"))
                                    })
                                })]
                            })]
                        })]
                    })]
                }), (0, i.jsxs)("div", {
                    className: "flex padding-x-large padding-y-medium gap-small",
                    children: [(0, i.jsx)(iP.f, {
                        variant: "contained",
                        color: "primaryBrand",
                        onClick: _,
                        disabled: V,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: o("Action.Save")
                    }), (0, i.jsx)(iP.f, {
                        variant: "contained",
                        color: "secondary",
                        onClick: r,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: o("Action.Cancel")
                    })]
                })]
            })
        },
        i4 = Object.values(W.V),
        i5 = Object.values(iI.W),
        i8 = ["publishSettings"],
        i3 = e => {
            let {
                menuState: t
            } = e, {
                translate: n
            } = (0, u.A)(), {
                unifiedLogger: r
            } = (0, iS.X)(), {
                ready: o,
                value: l
            } = (0, s.f)(ij.D), {
                isFetched: d
            } = (0, h._)(), [m, p] = (0, a.useState)(!1), [f, x] = (0, a.useState)(0), [b, I] = (0, a.useState)(!1), [w, C] = (0, a.useState)(!1), {
                sort: T,
                setSort: j,
                sortOrder: S,
                setSortOrder: M,
                isArchived: E,
                setIsArchived: P,
                isAgeRestrictedCollaboration: A,
                setIsAgeRestrictedCollaboration: L,
                isPublicOnly: N,
                setIsPublicOnly: R,
                isOnMarketplace: U,
                setIsOnMarketplace: _
            } = (0, ec.f)(), [{
                filterIndex: O,
                publishSettings: D
            }] = (0, $.f)(["filterIndex", "publishSettings"]), z = (0, a.useContext)(q).isResolving, [, F] = (0, $.f)(i8), G = (0, a.useMemo)(() => {
                let e = g.f.getAssetType(t);
                return e !== c.f.AllCatalogAsset || Number(O) > 0 ? e : v.K
            }, [t, O]), B = (0, v.k)(g.f.getAssetType(t)), K = B && l, H = (0, iM.j)(D), X = !!K && d && !z && !b && ("true" === H || "1" === H);
            (0, a.useEffect)(() => {
                o && d && !z && void 0 !== H && (X || F({
                    publishSettings: null
                }, {
                    skipHistory: !0
                }))
            }, [o, z, d, X, H, F]);
            let Y = (0, a.useCallback)(() => {
                    p(!1), X && (I(!0), F({
                        publishSettings: null
                    }, {
                        skipHistory: !0
                    }))
                }, [X, F]),
                {
                    isTaxonomyView: J,
                    isAvatarLooksView: Z
                } = (0, ik.f)(),
                {
                    selection: Q
                } = (0, ih.f)(J),
                ee = Z || (null == Q ? void 0 : Q.lookType) !== void 0,
                {
                    isSortable: et,
                    isArchivable: en
                } = (0, a.useMemo)(() => ({
                    isSortable: g.f.isAssetTypeSortable(G),
                    isArchivable: !ee && (g.f.isAssetTypeArchivable(G) || g.f.isAssetTypeDirectlyArchivable(G))
                }), [G, ee]),
                ei = en || B;
            (0, a.useEffect)(() => {
                B && !en && E && P(!1)
            }, [B, en, E, P]);
            let ea = !et && !ei && G !== c.f.MyExperiences && G !== c.f.SharedExperiences,
                er = (0, a.useCallback)(e => {
                    if (G === c.f.MyExperiences || G === c.f.SharedExperiences) i4.includes(e) && j(t => ({
                        ...t,
                        [c.f.Place]: e
                    }));
                    else i5.includes(e) && j(t => ({
                        ...t,
                        [G]: e
                    }))
                }, [j, G]),
                eo = (0, a.useCallback)(() => {
                    M(e => e === V.f.Asc ? V.f.Desc : V.f.Asc)
                }, [M]),
                el = (0, a.useCallback)(() => {
                    let e = !A;
                    r.logClickEvent({
                        eventName: tF.f.ImpactedExperiencesFilterClick,
                        parameters: {
                            page: "creations",
                            action: e ? "enable" : "disable",
                            assetType: G.toString()
                        }
                    }), L(e => !e)
                }, [r, A, G, L]),
                es = G === c.f.MyExperiences || G === c.f.SharedExperiences,
                eu = (0, a.useMemo)(() => es ? Object.values(W.V).map(e => ({
                    value: e,
                    labelKey: y.s[e]
                })) : Object.values(iI.W).map(e => ({
                    value: e,
                    labelKey: y.R[e]
                })), [es]),
                ed = (0, a.useMemo)(() => es ? T[c.f.Place] : (0, iE.f)(G, T), [es, T, G]);
            if (ea) return null;
            let em = G === c.f.MyExperiences || G === c.f.SharedExperiences || ei || G === c.f.MeshPart,
                ep = G === c.f.MyExperiences || G === c.f.SharedExperiences,
                ef = G === c.f.Decal || G === c.f.MeshPart,
                eh = !!K,
                ev = !eh && !!(G === c.f.MyExperiences || ep || ei && G);
            return (0, i.jsxs)("div", {
                className: "flex flex-row justify-start items-center gap-large [flex-wrap:wrap] padding-left-medium max-large:[flex-grow:1] max-large:justify-between",
                children: [em && (0, i.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [ev && (0, i.jsx)("span", {
                        className: "text-body-large margin-right-[16px]",
                        children: n("Label.ShowPrefix")
                    }), G === c.f.MyExperiences && (0, i.jsx)(iT.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.Public"),
                        isChecked: N,
                        onCheckedChange: () => R(e => !e)
                    }), ep && (0, i.jsx)(iT.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.Impacted"),
                        isChecked: A,
                        onCheckedChange: el
                    }), ei && G && (0, i.jsx)(iT.f, {
                        size: "Large",
                        placement: "Start",
                        label: K ? n("Action.ShowArchived") : n("Label.Archived"),
                        isChecked: en && E,
                        isDisabled: !en,
                        onCheckedChange: () => P(e => !e)
                    }), eh && (0, i.jsxs)(i.Fragment, {
                        children: [(0, i.jsx)("span", {
                            className: "flex [height:20px] margin-x-[12px]",
                            children: (0, i.jsx)(iw.f, {
                                orientation: "vertical"
                            })
                        }), (0, i.jsxs)(iC.V, {
                            open: w,
                            onOpenChange: C,
                            children: [(0, i.jsx)(iC.J, {
                                asChild: !0,
                                children: (0, i.jsx)(k.f, {
                                    as: "button",
                                    icon: "icon-filled-gear",
                                    size: "Medium",
                                    variant: "Utility",
                                    isCircular: !0,
                                    ariaLabel: n("Label.Settings")
                                })
                            }), (0, i.jsx)(iC.T, {
                                side: "bottom",
                                align: "end",
                                ariaLabel: n("Label.Settings"),
                                children: (0, i.jsx)(n0.k, {
                                    size: "Medium",
                                    children: (0, i.jsx)(n0.T, {
                                        children: K && (0, i.jsx)(n0.d, {
                                            value: "publish-settings",
                                            title: n("Action.StudioPublishSettings"),
                                            onSelect: () => {
                                                C(!1), x(e => e + 1), p(!0)
                                            }
                                        })
                                    })
                                })
                            })]
                        })]
                    }), ef && (0, i.jsx)(iT.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.OnCreatorStore"),
                        isChecked: U,
                        onCheckedChange: () => _(e => !e)
                    })]
                }), et && (0, i.jsxs)("div", {
                    className: "flex flex-row items-center gap-xsmall [flex-wrap:nowrap]",
                    children: [(0, i.jsx)(n$.x, {
                        size: "Medium",
                        ariaLabel: n("Label.SortBy"),
                        placeholder: n("Label.SortBy"),
                        value: ed,
                        onValueChange: er,
                        children: (0, i.jsx)(n0.k, {
                            children: eu.map(e => (0, i.jsx)(n0.d, {
                                value: e.value,
                                title: n("Label.SortByOption", {
                                    sortOption: n(e.labelKey)
                                })
                            }, e.value))
                        })
                    }), (0, i.jsx)(k.f, {
                        as: "button",
                        size: "Medium",
                        variant: "Utility",
                        icon: S === V.f.Asc ? "icon-regular-arrow-wide-up" : "icon-regular-arrow-wide-down",
                        ariaLabel: n("Heading.SortOrder"),
                        onClick: eo
                    })]
                }), (0, i.jsx)(i2, {
                    open: m || X,
                    onClose: Y
                }, f)]
            })
        },
        i7 = e => {
            let {
                menuState: t,
                onMenuStateChange: n,
                group: a
            } = e, r = [c.f.UpcomingEvent, c.f.PastEvent, c.f.DraftEvent], o = !!t.submenuItem && r.includes(t.submenuItem.type);
            return (0, i.jsxs)("div", {
                className: "flex justify-between padding-top-small",
                children: [t.menuItem.type === c.f.TShirt && (0, i.jsx)(ip, {}), !o && (0, i.jsx)("div", {
                    className: "flex width-full padding-bottom-large [align-content:flex-start] [row-gap:12px] justify-between flex-row items-center wrap",
                    children: t.menuItem.type === c.f.Moments ? (0, i.jsxs)(i.Fragment, {
                        children: [(0, i.jsx)(is, {}), (0, i.jsx)(ir, {})]
                    }) : (0, i.jsxs)(i.Fragment, {
                        children: [t.submenuItem && (0, i.jsx)(ib, {
                            menuState: t,
                            onMenuStateChange: n,
                            group: a
                        }), (0, i.jsx)(i3, {
                            menuState: t
                        })]
                    })
                })]
            })
        };
    var i6 = e.i(396875),
        i9 = e.i(83560),
        ae = e.i(576069),
        at = e.i(134817);
    let an = [],
        ai = new Date(0).toISOString(),
        aa = e => e.startsWith("Label.AbuseType."),
        ar = e => {
            var t, n;
            return {
                momentId: e.uid,
                description: null != (t = e.description) ? t : "",
                experienceName: "",
                modifiedAt: null != (n = e.uploadedAt) ? n : ai,
                status: ew,
                moderation: {
                    violationUid: e.uid,
                    abuseTypeLabelKeys: e.abuseTypeLabelKeys,
                    ...null != e.uploadedAt ? {
                        uploadedAt: e.uploadedAt
                    } : {}
                }
            }
        };

    function ao(e) {
        return null != e.universeId ? e.universeId : "experienceId" in e && "number" == typeof e.experienceId ? e.experienceId : void 0
    }
    var al = e.i(151249),
        as = e.i(490311);
    let au = (e, t) => {
            let {
                user: n
            } = (0, z.f)(), {
                enabled: i,
                thumbnailUrl: r,
                videoUrl: o
            } = t, l = null == n ? void 0 : n.id, s = (0, a.useMemo)(() => r || o ? {
                thumbnailUrl: null != r ? r : "",
                videoUrl: null != o ? o : ""
            } : null, [r, o]), [u, d] = (0, a.useState)(null);
            return ((0, a.useEffect)(() => {
                if (s || null == l || !i || null == e || "" === e) return;
                let t = !1;
                return (async () => {
                    let n = {
                        draftId: e,
                        userId: l
                    };
                    tQ(tB.LoadLocalVideoMedia, n);
                    try {
                        let i = await eD(l, e);
                        t || (d(i), null != i && t$(tB.LoadLocalVideoMedia, n))
                    } catch (n) {
                        tY(tB.LoadLocalVideoMedia, n, {
                            draftId: e
                        }), t || d(null)
                    }
                })(), () => {
                    t = !0
                }
            }, [e, i, s, l]), s) ? s : i ? u : null
        },
        ad = "block width-full height-full max-w-full max-h-full object-contain",
        ac = e => {
            let {
                children: t
            } = e;
            return (0, i.jsx)("div", {
                className: "flex items-center justify-center radius-medium bg-surface-200 width-full shrink-0 overflow-hidden h-[240px]",
                "data-testid": "moments-video-preview-container",
                children: t
            })
        },
        am = e => {
            let {
                thumbnailUrl: t,
                videoUrl: n
            } = e;
            return n ? (0, i.jsx)(ac, {
                children: (0, i.jsx)("video", {
                    "aria-label": "Moment video preview",
                    className: "radius-medium ".concat(ad),
                    controls: !0,
                    playsInline: !0,
                    poster: t,
                    src: n,
                    children: (0, i.jsx)("track", {
                        kind: "captions"
                    })
                })
            }) : t ? (0, i.jsx)(ac, {
                children: (0, i.jsx)("img", {
                    alt: "Moment thumbnail preview",
                    className: "radius-medium ".concat(ad),
                    src: t
                })
            }) : (0, i.jsx)(ac, {})
        },
        ap = (0, u.K)(e => {
            var t, n, r;
            let {
                moment: o,
                open: l,
                onOpenChange: s,
                onMomentMetadataChange: d,
                onPublish: c,
                onDelete: m,
                publishingDraftId: p = null,
                deletingMomentKey: f = null,
                isPublishDisabled: h = !1
            } = e, {
                translate: v
            } = (0, u.A)(), {
                locale: x
            } = (0, u.z)(), y = nL(), g = t4(x), [b, I] = (0, a.useState)(() => {
                var e, t, n, i;
                let a;
                return o && ((a = {
                    id: null != (i = ao(n = o)) ? i : 0,
                    name: n.experienceName
                }).id > 0 || (null != (e = null == (t = a.name) ? void 0 : t.length) ? e : 0) > 0) ? a : void 0
            }), [w, C] = (0, a.useState)(() => {
                var e;
                return null != (e = null == o ? void 0 : o.description) ? e : ""
            }), [T, j] = (0, a.useState)(), S = null != (t = null != T ? T : null == o ? void 0 : o.locale) ? t : g, M = (null == o ? void 0 : o.status) === eI && !0 === o.hasLocalVideo, k = au((null == o ? void 0 : o.status) === eI ? o.draftId : null, {
                enabled: l && M,
                thumbnailUrl: null == o ? void 0 : o.thumbnailUrl,
                videoUrl: null == o ? void 0 : o.videoUrl
            }), E = (0, a.useCallback)(() => {
                o && !h && null == p && (null == c || c(o))
            }, [h, o, c, p]), P = (0, a.useCallback)(() => {
                o && f !== nN(o) && (null == m || m(o))
            }, [f, o, m]), A = (0, a.useCallback)(e => {
                o && e.id && e.name && (I(e), null == d || d(o, {
                    experienceId: e.id,
                    rootPlaceId: e.rootPlaceId,
                    experienceName: e.name
                }))
            }, [o, d]), L = (0, a.useCallback)(e => {
                C(e.target.value)
            }, []), N = (0, a.useCallback)(e => {
                j(e), o && e !== o.locale && (null == d || d(o, {
                    locale: e
                }))
            }, [o, d]), R = (0, a.useCallback)(() => {
                o && w !== o.description && (null == d || d(o, {
                    description: w
                }))
            }, [w, o, d]), U = (0, a.useCallback)(() => {
                R()
            }, [R]), _ = (0, a.useCallback)(e => {
                e || R(), s(e)
            }, [R, s]);
            if (!o) return null;
            let O = nN(o),
                D = null != p && p === O,
                q = null != p,
                z = null != f && f === O,
                V = o.status === eg,
                F = o.status === eI,
                G = F && !D,
                B = !V && null != c && (F && M || D),
                K = null != m,
                H = w.length >= 140;
            return (0, i.jsx)(al.q, {
                open: l,
                onOpenChange: _,
                children: (0, i.jsxs)(al.U, {
                    closeLabel: v("Action.Close"),
                    largeScreenVariant: "side",
                    children: [(0, i.jsx)(al.L, {
                        children: v("Heading.EditMoment")
                    }), (0, i.jsxs)(al.O, {
                        className: "flex flex-col gap-y-medium padding-top-small padding-bottom-large",
                        children: [(0, i.jsx)(am, {
                            thumbnailUrl: null != (n = null == k ? void 0 : k.thumbnailUrl) ? n : o.thumbnailUrl,
                            videoUrl: null != (r = null == k ? void 0 : k.videoUrl) ? r : o.videoUrl
                        }), G ? (0, i.jsx)(i.Fragment, {
                            children: b ? (0, i.jsx)(nz, {
                                experience: b,
                                onChangeExperience: () => I(void 0)
                            }) : (0, i.jsx)(nQ, {
                                onExperienceResolved: A
                            })
                        }) : b ? (0, i.jsxs)("div", {
                            className: "flex flex-col gap-y-xsmall width-full margin-top-small",
                            children: [(0, i.jsx)("span", {
                                className: "text-body-small content-muted",
                                children: v("CreateMomentModal.ExperienceInput.Label")
                            }), (0, i.jsx)(nz, {
                                experience: b,
                                hideTitle: !0
                            })]
                        }) : null, y ? (0, i.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: G ? (0, i.jsx)(n1, {
                                value: S,
                                onChange: N,
                                isDisabled: D
                            }) : (0, i.jsxs)(i.Fragment, {
                                children: [(0, i.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: v("CreateMomentModal.LanguageInput.Label")
                                }), (0, i.jsx)("span", {
                                    "data-testid": "edit-moment-content-language-readonly",
                                    children: t5(o.locale)
                                })]
                            })
                        }) : null, (0, i.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: G ? (0, i.jsxs)(i.Fragment, {
                                children: [(0, i.jsx)(as.f, {
                                    id: "edit-moment-description-".concat(O),
                                    label: v("MomentsTable.Header.Description"),
                                    rows: 3,
                                    placeholder: v("MomentsTable.Placeholders.Description"),
                                    size: "Small",
                                    value: w,
                                    maxLength: 140,
                                    onBlur: U,
                                    onChange: L
                                }), (0, i.jsx)("span", {
                                    "aria-live": "polite",
                                    className: H ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                                    "data-testid": "edit-moment-description-char-count",
                                    children: "".concat(w.length, "/").concat(140)
                                })]
                            }) : (0, i.jsxs)(i.Fragment, {
                                children: [(0, i.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: v("MomentsTable.Header.Description")
                                }), (0, i.jsx)("span", {
                                    "data-testid": "edit-moment-description-readonly",
                                    children: w || "-"
                                })]
                            })
                        })]
                    }), (0, i.jsx)(al.$, {
                        className: "width-full",
                        children: (0, i.jsxs)("div", {
                            className: "flex gap-small width-full",
                            children: [B ? (0, i.jsx)(em.f, {
                                variant: "Emphasis",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: h || q,
                                isLoading: D,
                                onClick: E,
                                children: v("Action.Publish")
                            }) : null, K ? (0, i.jsx)(em.f, {
                                variant: "Standard",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: z,
                                isLoading: z,
                                onClick: P,
                                children: (0, i.jsx)("span", {
                                    className: "content-action-alert",
                                    children: v("Action.Delete")
                                })
                            }) : null]
                        })
                    })]
                })
            })
        }, [ee.f.Creations, ee.f.Controls]);
    var af = e.i(798251),
        ah = e.i(493924);
    let av = e => {
        let {
            onCreateClick: t
        } = e, {
            translate: n
        } = (0, u.A)();
        return (0, i.jsx)(ah.U, {
            title: n("Heading.ReachPlayersDirectlyInMoments"),
            size: "large",
            illustration: "videos",
            description: (0, i.jsxs)(i.Fragment, {
                children: [n("Description.UploadExternalVideosToMoments"), " ", (0, i.jsx)(af.f, {
                    "aria-label": n("Label.LearnMore"),
                    href: id.T,
                    target: "_blank",
                    rel: "noopener noreferrer",
                    variant: "Inline",
                    underline: "always",
                    isExternal: !1,
                    children: n("Label.LearnMore")
                })]
            }),
            children: (0, i.jsx)(em.f, {
                variant: "Emphasis",
                size: "Large",
                type: "button",
                onClick: t,
                children: n("Action.CreateMoments")
            })
        })
    };
    var ax = e.i(260022),
        ay = e.i(511021),
        ag = e.i(250669),
        ab = e.i(125677),
        aI = e.i(20227),
        aw = e.i(494601);
    let aC = "text/plain",
        aT = async e => {
            if ("u" < typeof ClipboardItem || "function" != typeof navigator.clipboard.write) return e.then(e => navigator.clipboard.writeText(e));
            let t = e.then(e => new Blob([e], {
                type: aC
            }));
            return t.catch(() => {}), navigator.clipboard.write([new ClipboardItem({
                [aC]: t
            })])
        }, aj = e => {
            let {
                moment: t
            } = e, n = (() => {
                let {
                    ready: e,
                    value: t
                } = (0, s.f)(b.s);
                return e && null != t && t
            })(), {
                translate: r
            } = (0, u.A)(), {
                createMomentShareLink: o,
                isCreatingMomentShareLink: l
            } = function() {
                let {
                    mutateAsync: e,
                    isPending: t
                } = (0, e$.f)({
                    mutationFn: e => nP.createStaticLink(e)
                });
                return {
                    createMomentShareLink: (0, a.useCallback)(t => e(t), [e]),
                    isCreatingMomentShareLink: t
                }
            }(), d = (0, a.useRef)(!1), c = r("Action.CopyMomentLink"), m = r("Message.MomentLinkCopied"), p = r("Message.MomentLinkCopyFailed"), f = (0, a.useCallback)(async () => {
                if (d.current || t.status !== eg || !t.feedItemId) return;
                d.current = !0;
                let e = {
                    momentId: t.momentId,
                    feedItemId: t.feedItemId
                };
                tQ(tB.CopyShareLink, e);
                try {
                    if (!("clipboard" in navigator)) throw Error("Clipboard API is unavailable");
                    let n = o({
                        momentId: t.momentId,
                        feedItemId: t.feedItemId
                    });
                    await Promise.all([n, aT(n)]), t$(tB.CopyShareLink, e), (0, i9.c)({
                        title: m
                    })
                } catch (t) {
                    tY(tB.CopyShareLink, t, e), (0, i9.c)({
                        title: p
                    })
                } finally {
                    d.current = !1
                }
            }, [o, m, p, t]);
            return n && t.status === eg && t.feedItemId ? (0, i.jsx)(ag.W, {
                position: "top-center",
                title: c,
                children: (0, i.jsx)(ag.y, {
                    asChild: !0,
                    children: (0, i.jsx)(k.f, {
                        ariaLabel: c,
                        icon: "icon-regular-chain-link",
                        isDisabled: l,
                        size: "Small",
                        type: "button",
                        variant: "Utility",
                        onClick: f
                    })
                })
            }) : null
        }, aS = {
            [eg]: "bg-system-success",
            [eb]: "bg-system-warning",
            [eI]: "bg-surface-300",
            [ew]: "bg-system-alert"
        }, aM = e => {
            let {
                status: t,
                label: n
            } = e;
            return (0, i.jsxs)("span", {
                className: "inline-flex items-center gap-xsmall",
                children: [(0, i.jsx)("span", {
                    "aria-hidden": !0,
                    className: "size-[8px] radius-circle shrink-0 ".concat(aS[t]),
                    "data-testid": "moment-status-dot-".concat(t)
                }), (0, i.jsx)("span", {
                    children: n
                })]
            })
        };
    var ak = e.i(458451),
        aE = e.i(218701),
        aP = e.i(363717);
    let aA = (0, u.K)(e => {
            let t, {
                    moment: n
                } = e,
                {
                    translate: r
                } = (0, u.A)(),
                {
                    user: o
                } = (0, ak.s)(),
                l = n.status === eI,
                s = l && !0 === n.hasLocalVideo,
                d = au(l ? n.draftId : null, {
                    enabled: s,
                    thumbnailUrl: n.thumbnailUrl,
                    videoUrl: n.videoUrl
                }),
                {
                    assetId: c
                } = n,
                [m, p] = (0, a.useState)(!1),
                f = r("Label.MomentVideoPreview"),
                h = !!(null == d ? void 0 : d.videoUrl) || null != c,
                v = (0, a.useCallback)(() => {
                    h && p(!0)
                }, [h]),
                x = (0, a.useCallback)(() => {
                    p(!1)
                }, []);
            t = (null == d ? void 0 : d.thumbnailUrl) ? (0, i.jsx)("img", {
                alt: "",
                className: "radius-small [object-fit:cover]",
                "data-testid": "moment-video-thumbnail-image",
                height: 48,
                src: d.thumbnailUrl,
                width: 48
            }) : null != c ? (0, i.jsx)("div", {
                className: "radius-small clip size-[48px]",
                "data-testid": "moment-video-thumbnail-image",
                children: (0, i.jsx)(aE.x, {
                    alt: "",
                    containerClass: "block",
                    imgClassName: "[object-fit:cover]",
                    returnPolicy: aE.X.PlaceHolder,
                    targetId: c,
                    type: aE.V.assetThumbnail
                })
            }) : (0, i.jsx)("div", {
                "aria-hidden": !0,
                className: "radius-small bg-surface-200 size-[48px]"
            });
            let y = null;
            return ((null == d ? void 0 : d.videoUrl) ? y = (0, i.jsx)("video", {
                "aria-label": f,
                autoPlay: !0,
                className: "radius-medium block max-width-[500px] max-height-[500px]",
                loop: !0,
                muted: !0,
                playsInline: !0,
                src: d.videoUrl
            }) : null != c && (y = (0, i.jsx)("div", {
                "aria-label": f,
                className: "radius-medium clip max-width-[500px] max-height-[500px] bg-surface-200",
                children: (0, i.jsx)(aP.g, {
                    cmcdInstanceType: aP.Q.CreatorDashboard,
                    cmcdUserId: null == o ? void 0 : o.id,
                    videoAssetId: String(c),
                    environment: "production",
                    src: void 0,
                    autoPlay: !0,
                    disableControls: !0,
                    loop: !0,
                    muted: !0
                })
            })), h) ? (0, i.jsxs)(iC.V, {
                open: m,
                onOpenChange: p,
                children: [(0, i.jsx)(iC.r, {
                    asChild: !0,
                    children: (0, i.jsx)("button", {
                        "aria-label": f,
                        className: "padding-none bg-none stroke-none",
                        type: "button",
                        onPointerEnter: v,
                        onPointerLeave: x,
                        onFocus: v,
                        onBlur: x,
                        children: t
                    })
                }), (0, i.jsx)(iC.T, {
                    align: "start",
                    ariaLabel: f,
                    className: "outline-none",
                    side: "bottom",
                    children: y
                })]
            }) : t
        }, [ee.f.Creations]),
        aL = [10, 25, 50],
        aN = {
            [eg]: "MomentsTable.NoActiveMoments",
            [eI]: "MomentsTable.NoDraftMoments",
            [ew]: "MomentsTable.NoRemovedMoments"
        },
        aR = e => {
            let {
                moment: t,
                disabled: n,
                onBlur: r
            } = e, {
                translate: o
            } = (0, u.A)(), l = nN(t), [s, d] = (0, a.useState)(t.description), c = s.length >= 140, m = (0, a.useCallback)(e => {
                d(e.target.value)
            }, []), p = (0, a.useCallback)(e => {
                r(t, e)
            }, [t, r]);
            return (0, i.jsxs)("div", {
                className: "flex width-full flex-col gap-y-xsmall",
                children: [(0, i.jsx)(nV.f, {
                    id: "moment-description-".concat(l),
                    "aria-label": o("MomentsTable.Header.Description"),
                    value: s,
                    isDisabled: n,
                    maxLength: 140,
                    placeholder: o("MomentsTable.Placeholders.Description"),
                    size: "Small",
                    onBlur: p,
                    onChange: m
                }), (0, i.jsx)("span", {
                    "aria-live": "polite",
                    className: c ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                    "data-testid": "moment-description-char-count-".concat(l),
                    children: "".concat(s.length, "/").concat(140)
                })]
            })
        },
        aU = e => {
            let t, {
                    moment: n,
                    editLabel: r,
                    publishingDraftId: o,
                    isPublishDisabled: l,
                    showMomentDetailColumns: s,
                    showContentLanguageColumn: d,
                    showModerationColumns: c,
                    moreDetailsLabel: m,
                    reportAppealsUrl: p,
                    statusLabel: f,
                    onEditMoment: h,
                    onDescriptionBlur: v,
                    onPublishMoment: x
                } = e,
                {
                    translate: y,
                    translateWithNamespace: g
                } = (0, u.A)(),
                {
                    locale: b
                } = (0, u.z)(),
                I = nN(n),
                w = n.status === eI,
                C = n.status === ew ? n.moderation : void 0,
                T = (0, a.useCallback)(() => {
                    h(n)
                }, [n, h]),
                j = (0, a.useCallback)(() => {
                    n.status === eI && (null == x || x(n.draftId))
                }, [n, x]),
                S = (0, a.useMemo)(() => {
                    var e;
                    if (!c) return null;
                    let t = (null != (e = null == C ? void 0 : C.abuseTypeLabelKeys) ? e : []).filter(aa);
                    return (t.length > 0 ? t : ["Label.AbuseType.Other"]).map(e => g(ee.f.NotApproved, e)).join(", ")
                }, [C, c, g]),
                M = null != C ? (t = C.violationUid, p ? "".concat(p, "#/v/").concat(encodeURIComponent(t)) : null) : null,
                E = (0, i.jsx)(ay.d, {
                    children: (0, i.jsx)(aM, {
                        label: f,
                        status: n.status
                    })
                });
            return (0, i.jsxs)(ay.N, {
                isHoverable: !0,
                "data-testid": "moment-row-".concat(I),
                children: [(0, i.jsx)(ay.d, {
                    children: (0, i.jsx)(aA, {
                        moment: n
                    })
                }), s ? (0, i.jsxs)(i.Fragment, {
                    children: [(0, i.jsx)(ay.d, {
                        children: n.experienceName
                    }), (0, i.jsx)(ay.d, {
                        children: n.status === eg ? (0, i.jsx)("span", {
                            "data-testid": "moment-description-".concat(I),
                            children: n.description || "-"
                        }) : (0, i.jsx)(aR, {
                            moment: n,
                            disabled: null != o && o === I,
                            onBlur: v
                        }, "moment-description-".concat(I, "-").concat(n.modifiedAt))
                    })]
                }) : null, d ? (0, i.jsx)(ay.d, {
                    children: (0, i.jsx)("span", {
                        "data-testid": "moment-content-language-".concat(I),
                        children: t5(n.locale)
                    })
                }) : null, c ? (0, i.jsxs)(i.Fragment, {
                    children: [(0, i.jsx)(ay.d, {
                        children: (0, i.jsx)("span", {
                            "data-testid": "moment-description-".concat(I),
                            children: n.description || "-"
                        })
                    }), (0, i.jsx)(ay.d, {
                        children: (0, i.jsx)("span", {
                            "data-testid": "moment-upload-time-".concat(I),
                            children: (null == C ? void 0 : C.uploadedAt) != null && ((e, t) => {
                                let n = new Date(e),
                                    i = n.getTime();
                                if (Number.isNaN(i) || 0 === i) return "";
                                let a = Intl.DateTimeFormat().resolvedOptions().timeZone,
                                    r = new Intl.DateTimeFormat(t.toString(), {
                                        weekday: "short",
                                        month: "short",
                                        day: "numeric",
                                        hour: "numeric",
                                        minute: "2-digit",
                                        hour12: !0,
                                        timeZone: a
                                    }).formatToParts(n),
                                    o = e => {
                                        var t, n;
                                        return null != (t = null == (n = r.find(t => t.type === e)) ? void 0 : n.value) ? t : ""
                                    },
                                    l = o("dayPeriod").toUpperCase();
                                return "".concat(o("weekday"), ", ").concat(o("month"), " ").concat(o("day"), ", ").concat(o("hour"), ":").concat(o("minute")).concat(l)
                            })(C.uploadedAt, null != b ? b : u.v.English) || "-"
                        })
                    }), (0, i.jsx)(ay.d, {
                        children: (0, i.jsx)("span", {
                            "data-testid": "moment-moderation-reason-".concat(I),
                            children: S
                        })
                    }), E, (0, i.jsx)(ay.d, {
                        align: "end",
                        children: null != M ? (0, i.jsx)(ag.W, {
                            position: "top-center",
                            title: m,
                            children: (0, i.jsx)(ag.y, {
                                asChild: !0,
                                children: (0, i.jsx)(k.f, {
                                    as: "a",
                                    href: M,
                                    target: "_blank",
                                    rel: "noopener noreferrer",
                                    ariaLabel: m,
                                    icon: "icon-regular-arrow-up-right-from-square",
                                    size: "Small",
                                    variant: "Utility",
                                    "data-testid": "moment-violation-details-".concat(I)
                                })
                            })
                        }) : null
                    })]
                }) : (0, i.jsxs)(i.Fragment, {
                    children: [E, (0, i.jsx)(ay.d, {
                        align: "end",
                        children: (0, i.jsxs)("div", {
                            className: "inline-flex items-center gap-xsmall",
                            children: [(0, i.jsx)(aj, {
                                moment: n
                            }), (0, i.jsx)(ag.W, {
                                position: "top-center",
                                title: r,
                                children: (0, i.jsx)(ag.y, {
                                    asChild: !0,
                                    children: (0, i.jsx)(k.f, {
                                        ariaLabel: r,
                                        icon: "icon-regular-pencil",
                                        size: "Small",
                                        type: "button",
                                        variant: "Utility",
                                        onClick: T
                                    })
                                })
                            }), w && !0 === n.hasLocalVideo && x ? (0, i.jsx)(em.f, {
                                size: "Small",
                                type: "button",
                                variant: "Standard",
                                isDisabled: l || null != o,
                                onClick: j,
                                children: y("Action.Publish")
                            }) : null]
                        })
                    })]
                })]
            })
        },
        a_ = (0, u.K)(e => {
            let {
                moments: t,
                onEditMoment: n,
                onMomentMetadataChange: r,
                onPublishMoment: o,
                publishingDraftId: l = null,
                isPublishDisabled: s = !1,
                isLoadingMoreMoments: d = !1,
                hasNextPage: c = !1,
                fetchNextPage: m,
                serverPageSize: p = 25
            } = e, {
                translate: f,
                translateWithNamespace: h
            } = (0, u.A)(), {
                classes: {
                    gridContainer: v,
                    createButtonContainer: x
                }
            } = (0, aw.f)(), {
                statusTab: y
            } = nO(), g = nL(), b = (0, a.useCallback)(e => {
                switch (e) {
                    case eg:
                        return f("MomentsTable.Pills.Active");
                    case eb:
                        return f("MomentsTable.Pills.Pending");
                    case eI:
                        return f("MomentsTable.Pills.Draft");
                    case ew:
                        return f("MomentsTable.Pills.Removed");
                    default:
                        return e
                }
            }, [f]), I = y === eg, w = y === ew, C = !w, T = g && !w, j = (0, a.useMemo)(() => y === eI ? t.filter(e => e.status === eI || e.status === eb) : t.filter(e => e.status === y), [t, y]), {
                page: S,
                rowsPerPage: M,
                onPageChange: k,
                onRowsPerPageChange: E
            } = (0, aI.f)({
                count: j.length,
                initialRowsPerPage: 10,
                resetKey: y
            }), {
                currentPage: A
            } = (0, ab.f)(j, {
                page: S,
                rowsPerPage: M,
                hasNextPage: !!I && c,
                fetchNextPage: I ? m : void 0,
                fetchLimit: p
            }), L = (0, a.useCallback)((e, t) => {
                let n = t.target.value;
                n !== e.description && r(e, {
                    description: n
                })
            }, [r]), N = (0, a.useCallback)(e => {
                k(void 0, e)
            }, [k]), R = f("Action.Edit"), U = h(ee.f.OAuth, "Label.OAuthMoreDetails"), _ = (0, ax.h)("reportAppealsUrl", "production", "global"), O = (0, i.jsx)(ay.U, {
                children: f("MomentsTable.Header.Status")
            }), D = 3 + 2 * !!C + +!!T + 3 * !!w;
            return (0, i.jsx)("div", {
                className: v,
                children: (0, i.jsx)("div", {
                    className: (0, P.q)(x, "flex flex-col gap-xlarge width-full self-stretch"),
                    children: (0, i.jsxs)("div", {
                        className: "flex flex-col gap-y-medium width-full",
                        children: [(0, i.jsxs)(ay.s, {
                            className: "width-full",
                            variant: "Framed",
                            children: [(0, i.jsx)(ay.E, {
                                children: (0, i.jsxs)(ay.N, {
                                    children: [(0, i.jsx)(ay.U, {
                                        children: f("MomentsTable.Header.Moments")
                                    }), C ? (0, i.jsxs)(i.Fragment, {
                                        children: [(0, i.jsx)(ay.U, {
                                            children: f("MomentsTable.Header.ExperienceName")
                                        }), (0, i.jsx)(ay.U, {
                                            children: f("MomentsTable.Header.Description")
                                        })]
                                    }) : null, T ? (0, i.jsx)(ay.U, {
                                        children: f("CreateMomentModal.LanguageInput.Label")
                                    }) : null, w ? (0, i.jsxs)(i.Fragment, {
                                        children: [(0, i.jsx)(ay.U, {
                                            children: f("MomentsTable.Header.Description")
                                        }), (0, i.jsx)(ay.U, {
                                            children: h(ee.f.AppealsPortal, "Label.UploadTime")
                                        }), (0, i.jsx)(ay.U, {
                                            children: f("TableHeader.Reason")
                                        }), O, (0, i.jsx)(ay.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    }) : (0, i.jsxs)(i.Fragment, {
                                        children: [O, (0, i.jsx)(ay.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    })]
                                })
                            }), (0, i.jsx)(ay.z, {
                                children: 0 === j.length ? (0, i.jsx)(ay.N, {
                                    children: (0, i.jsx)(ay.d, {
                                        colSpan: D,
                                        align: "center",
                                        className: "padding-y-xxlarge",
                                        children: d && y !== ew ? (0, i.jsx)(Y.f, {
                                            ariaLabel: f("Label.Loading"),
                                            size: "Medium",
                                            variant: "Indeterminate"
                                        }) : (0, i.jsx)("span", {
                                            className: "text-body-medium content-muted block padding-y-xxlarge",
                                            "data-testid": "moments-table-empty-filter-message",
                                            children: f(aN[y])
                                        })
                                    })
                                }) : A.map(e => (0, i.jsx)(aU, {
                                    moment: e,
                                    editLabel: R,
                                    publishingDraftId: l,
                                    isPublishDisabled: s,
                                    showMomentDetailColumns: C,
                                    showContentLanguageColumn: T,
                                    showModerationColumns: w,
                                    moreDetailsLabel: U,
                                    reportAppealsUrl: _,
                                    statusLabel: b(e.status),
                                    onEditMoment: n,
                                    onDescriptionBlur: L,
                                    onPublishMoment: o
                                }, nN(e)))
                            })]
                        }), j.length > 0 ? (0, i.jsx)(ay.c, {
                            paginationAriaLabel: "Pagination",
                            page: S,
                            rowsPerPage: M,
                            totalRows: j.length,
                            rowsPerPageOptions: aL,
                            onPageChange: N,
                            onRowsPerPageChange: E
                        }) : null]
                    })
                })
            })
        }, [ee.f.Creations, ee.f.Controls, ee.f.NotApproved, ee.f.AppealsPortal, ee.f.OAuth]),
        aO = (0, u.K)(e => {
            let {
                onRetry: t
            } = e, {
                translate: n
            } = (0, u.A)();
            return (0, i.jsx)(ep.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Error",
                hasCloseAffordance: !1,
                primaryActionLabel: n("Action.FailedToLoadPage"),
                onPrimaryAction: t,
                "data-testid": "moments-creator-eligibility-error-banner",
                children: (0, i.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, i.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: n("Heading.GenericError")
                    }), (0, i.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: n("Message.FailedToLoadPage")
                    })]
                })
            })
        }, [ee.f.Error]);
    var aD = e.i(917852);
    let aq = () => {
            window.open(aD.Y, "_blank", "noopener,noreferrer")
        },
        az = (0, u.K)(() => {
            let {
                translate: e
            } = (0, u.A)();
            return (0, i.jsx)(ep.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Warning",
                hasCloseAffordance: !1,
                primaryActionLabel: e("Label.VerifyId"),
                onPrimaryAction: aq,
                "data-testid": "moments-id-verification-banner",
                children: (0, i.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, i.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: e("Heading.MomentsIdVerificationRequired")
                    }), (0, i.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: e("Message.MomentsIdVerificationRequired")
                    })]
                })
            })
        }, [ee.f.Creations]),
        aV = () => {
            var e;
            (() => {
                let {
                    user: e
                } = (0, z.f)(), t = null == e ? void 0 : e.id;
                (0, a.useEffect)(() => () => {
                    void 0 !== t && (() => {
                        for (let e of ek.keys()) {
                            let t = ek.get(e);
                            t && (URL.revokeObjectURL(t.thumbnailUrl), URL.revokeObjectURL(t.videoUrl), ek.delete(e))
                        }
                    })()
                }, [t])
            })();
            let {
                translate: t
            } = (0, u.A)(), {
                user: n
            } = (0, z.f)(), r = null == n ? void 0 : n.id, {
                data: o,
                isLoading: l,
                isError: s,
                refetch: d
            } = (0, ae.C)(), c = null != (e = null == o ? void 0 : o.creatorEligibility.includes(i6._.IdVerified)) && e, m = l || s || !c, p = !l && !s && !c, f = (0, a.useCallback)(() => {
                d()
            }, [d]), [h, v] = (0, a.useState)(!1), [x, y] = (0, a.useState)(null), [g, b] = (0, a.useState)({}), {
                moments: I,
                updateMoment: w,
                removeMoment: C
            } = eY(), {
                publishMoment: T,
                publishingDraftId: j,
                isPublishing: S
            } = function() {
                var e;
                let {
                    translate: t
                } = (0, u.A)(), {
                    locale: n
                } = (0, u.z)(), i = nL(), {
                    user: r
                } = (0, z.f)(), o = null == r ? void 0 : r.id, {
                    mutateAsync: l,
                    isPending: s,
                    variables: d
                } = (0, e$.f)({
                    mutationFn: async e => {
                        let {
                            moment: a
                        } = e;
                        if (null == o) throw Error("Authenticated user is required to publish a moment");
                        let r = await eO(o, a.draftId);
                        if (!r) throw Error("Local moment video is required before publishing");
                        return await nS({
                            moment: a,
                            file: r,
                            userId: o,
                            uiLocale: n,
                            sendVideoContentLanguage: i,
                            displayName: t("Label.PublishMomentDisplayName") || "Creator Hub Moment"
                        }), a
                    }
                });
                return {
                    publishMoment: (0, a.useCallback)(e => l({
                        moment: e
                    }), [l]),
                    publishingDraftId: s && null != (e = null == d ? void 0 : d.moment.draftId) ? e : null,
                    isPublishing: s
                }
            }(), M = (0, a.useRef)(!1), {
                deleteMoment: k,
                deletingMomentKey: E
            } = function() {
                let {
                    user: e
                } = (0, z.f)(), t = (0, eJ.d)(), n = null == e ? void 0 : e.id, i = nA(), {
                    mutateAsync: r,
                    isPending: o,
                    variables: l
                } = (0, e$.f)({
                    mutationFn: e => {
                        let {
                            moment: t
                        } = e;
                        return ni({
                            momentId: t.momentId,
                            feedItemId: t.feedItemId,
                            useFeedItemId: i
                        })
                    },
                    onSuccess: (e, a) => {
                        let {
                            moment: r
                        } = a;
                        null != n && function(e, t, n) {
                            let i = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                            e.setQueryData(nU(t, i), e => (null == e ? void 0 : e.pages.length) ? {
                                ...e,
                                pages: e.pages.map(e => ({
                                    ...e,
                                    moments: e.moments.filter(e => nN(e) !== n)
                                }))
                            } : e)
                        }(t, n, nN(r), i)
                    }
                });
                return {
                    deleteMoment: (0, a.useCallback)(e => r({
                        moment: e
                    }), [r]),
                    deletingMomentKey: o && null != l ? nN(l.moment) : null,
                    isDeleting: o
                }
            }(), {
                statusTab: P
            } = nO(), A = n_(), {
                serverMoments: L,
                isAllServerMomentsLoaded: N,
                hasNextPage: R,
                fetchNextPage: U,
                error: _,
                isPending: O,
                isFetchingNextPage: D,
                isFetchNextPageError: q,
                errorUpdatedAt: V,
                loadedPageCount: F,
                refetch: G,
                serverPageSize: B
            } = function() {
                var e;
                let t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 25,
                    {
                        data: n,
                        error: i,
                        isPending: r,
                        refetch: o,
                        fetchNextPage: l,
                        hasNextPage: s,
                        isFetchingNextPage: u,
                        isFetchNextPageError: d,
                        errorUpdatedAt: c
                    } = function() {
                        let {
                            user: e
                        } = (0, z.f)(), t = null == e ? void 0 : e.id, n = nA();
                        return (0, eQ.f)({
                            queryKey: nU(t, n),
                            queryFn: null != t ? e => {
                                let {
                                    pageParam: i
                                } = e;
                                return nt(t, i, n)
                            } : eZ.V,
                            initialPageParam: {
                                pageNumber: 1
                            },
                            getNextPageParam: (e, t) => e.paginationContext ? {
                                paginationContext: e.paginationContext,
                                pageNumber: t.length + 1
                            } : void 0,
                            enabled: null != t
                        })
                    }(),
                    m = (0, a.useMemo)(() => n ? function(e) {
                        let t = new Map;
                        for (let n of e)
                            for (let e of n.moments) t.set(nN(e), e);
                        return [...t.values()]
                    }(n.pages) : an, [n]),
                    p = null != (e = null == n ? void 0 : n.pages.length) ? e : 0,
                    f = (0, a.useCallback)(() => {
                        l({
                            cancelRefetch: !1,
                            throwOnError: !1
                        })
                    }, [l]),
                    h = s && !d;
                (0, at.f)({
                    hasNextPage: h,
                    fetchNextPage: f,
                    disabled: r
                });
                let v = !h && !r && !u;
                return (0, a.useMemo)(() => ({
                    serverMoments: m,
                    isAllServerMomentsLoaded: v,
                    hasNextPage: h,
                    fetchNextPage: f,
                    error: i,
                    isPending: r,
                    isFetchingNextPage: u,
                    isFetchNextPageError: d,
                    errorUpdatedAt: c,
                    loadedPageCount: p,
                    refetch: o,
                    serverPageSize: t
                }), [h, i, f, v, d, u, r, c, p, o, m, t])
            }(), K = A && P === ew, {
                data: H,
                isPending: W,
                error: X,
                refetch: J
            } = function(e) {
                let {
                    enabled: t
                } = e, {
                    user: n
                } = (0, z.f)(), i = null == n ? void 0 : n.id;
                return (0, e0.f)({
                    queryKey: ["userViolations", i],
                    queryFn: null != i && t ? () => ng(i) : eZ.V,
                    staleTime: 1 / 0,
                    retry: !1
                })
            }({
                enabled: K
            }), Z = (0, a.useMemo)(() => (null != H ? H : []).map(ar), [H]), $ = (0, a.useCallback)(() => {
                J()
            }, [J]);
            (0, a.useEffect)(() => {
                X && tY(tB.ListViolations, X, {
                    userId: r
                })
            }, [r, X]);
            let ee = (0, a.useMemo)(() => [...L, ...I].map(e => {
                    let t = g[nN(e)];
                    return t ? {
                        ...e,
                        ...t
                    } : e
                }), [I, g, L]),
                et = (0, a.useMemo)(() => {
                    let e = ee.filter(e => e.status !== ew);
                    return K ? [...e, ...Z] : e
                }, [K, Z, ee]),
                en = et.length > 0,
                ei = (0, a.useRef)(0);
            (0, a.useEffect)(() => {
                !_ || O || q || V <= ei.current || (ei.current = V, tY(tB.ListMoments, _, {
                    userId: r,
                    pageCount: F
                }))
            }, [_, V, q, O, F, r]);
            let ea = (0, a.useRef)(!1);
            (0, a.useEffect)(() => {
                if (!q || D) {
                    ea.current = !1;
                    return
                }
                _ && !ea.current && (ea.current = !0, tY(tB.FetchNextPage, _, {
                    userId: r,
                    pageCount: F
                }))
            }, [_, q, D, F, r]);
            let er = (0, a.useMemo)(() => {
                    var e;
                    if (!x) return null;
                    let t = nN(x);
                    return null != (e = ee.find(e => nN(e) === t)) ? e : x
                }, [x, ee]),
                eo = (0, a.useCallback)(e => {
                    y(e), v(!0)
                }, []),
                el = (0, a.useCallback)(e => {
                    v(e), e || y(null)
                }, []),
                es = (0, a.useCallback)(() => {
                    G()
                }, [G]),
                eu = (0, a.useCallback)(() => {
                    (0, i9.c)({
                        title: t("Message.MomentPublishedError")
                    })
                }, [t]),
                ed = (0, a.useCallback)(() => {
                    (0, i9.c)({
                        title: t("Message.MomentUploading")
                    })
                }, [t]),
                ec = (0, a.useCallback)(() => {
                    (0, i9.c)({
                        title: t("Message.MomentProcessing")
                    })
                }, [t]),
                em = (0, a.useCallback)(() => {
                    (0, i9.c)({
                        title: t("Message.MomentDeletedError")
                    })
                }, [t]),
                ep = (0, a.useCallback)(async e => {
                    let t = e.status === eI,
                        n = nN(e),
                        i = {
                            ...t ? {
                                draftId: e.draftId
                            } : {
                                momentId: e.momentId,
                                feedItemId: e.feedItemId
                            },
                            experienceId: ao(e),
                            isLocalMoment: t,
                            userId: r
                        };
                    tQ(tB.DeleteMoment, i);
                    try {
                        e.status === eI ? C(e.draftId) : await k(e), b(e => {
                            if (!(n in e)) return e;
                            let {
                                [n]: t, ...i
                            } = e;
                            return i
                        }), v(!1), y(null), t$(tB.DeleteMoment, i)
                    } catch (e) {
                        tY(tB.DeleteMoment, e, i), em()
                    }
                }, [k, C, em, r]),
                ef = (0, a.useCallback)((e, t) => {
                    if (e.status === eI) return void w(e.draftId, t);
                    let n = nN(e),
                        i = new Date().toISOString();
                    b(e => ({
                        ...e,
                        [n]: {
                            ...e[n],
                            ...null != t.description ? {
                                description: t.description
                            } : {},
                            ...null != t.experienceName ? {
                                experienceName: t.experienceName
                            } : {},
                            ...null != t.locale ? {
                                locale: t.locale
                            } : {},
                            modifiedAt: i
                        }
                    }))
                }, [w]),
                eh = (0, a.useCallback)(async e => {
                    if (M.current || S || m) return;
                    let t = I.find(t => t.draftId === e);
                    if (!t) return;
                    M.current = !0;
                    let n = {
                        draftId: e,
                        experienceId: ao(t),
                        isLocalMoment: !0,
                        userId: r
                    };
                    tQ(tB.PublishMoment, n), ed();
                    try {
                        await T(t), C(e), v(!1), y(null), t$(tB.PublishMoment, n), ec()
                    } catch (e) {
                        tY(tB.PublishMoment, e, n), eu()
                    } finally {
                        M.current = !1
                    }
                }, [m, S, I, T, C, eu, ed, ec, r]),
                ev = (0, a.useCallback)(e => {
                    e.status === eI && eh(e.draftId)
                }, [eh]);
            return K && X ? (0, i.jsx)(Q.f, {
                onReload: $
            }) : K && W ? (0, i.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, i.jsx)(Y.f, {
                    ariaLabel: t("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : !_ || P === eI || K || en ? !O || K || en ? (0, i.jsxs)("div", {
                className: "flex grow-1 flex-col gap-medium self-stretch width-full",
                children: [s ? (0, i.jsx)(aO, {
                    onRetry: f
                }) : null, p ? (0, i.jsx)(az, {}) : null, en || K || !N ? (0, i.jsx)(a_, {
                    moments: et,
                    isLoadingMoreMoments: !N,
                    hasNextPage: R,
                    fetchNextPage: U,
                    serverPageSize: B,
                    onEditMoment: eo,
                    onMomentMetadataChange: ef,
                    onPublishMoment: eh,
                    publishingDraftId: j,
                    isPublishDisabled: m
                }) : (0, i.jsx)("div", {
                    className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                    children: (0, i.jsx)(av, {
                        onCreateClick: ii
                    })
                }), (0, i.jsx)(ap, {
                    moment: er,
                    open: h,
                    onOpenChange: el,
                    onMomentMetadataChange: ef,
                    onDelete: er ? ep : void 0,
                    onPublish: (null == er ? void 0 : er.status) === eI ? ev : void 0,
                    publishingDraftId: j,
                    deletingMomentKey: E,
                    isPublishDisabled: m
                }, er ? nN(er) : void 0)]
            }) : (0, i.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, i.jsx)(Y.f, {
                    ariaLabel: t("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : (0, i.jsx)(Q.f, {
                onReload: es
            })
        };
    var aF = e.i(67243);
    let aG = {
            width: "100%",
            height: "100%"
        },
        aB = (0, aF.f)()(e => ({
            section: {
                ...aG
            },
            container: {
                ...aG
            },
            title: {
                marginBottom: e.spacing(1),
                [e.breakpoints.down("Medium")]: {
                    padding: e.spacing(0, 1)
                }
            },
            checkedDeleteIconContainer: {
                marginLeft: e.spacing(.5),
                marginRight: e.spacing(.25),
                padding: 0
            }
        })),
        aK = (0, H.default)(() => e.A(202045), {
            loadableGenerated: {
                modules: [623728]
            },
            ssr: !1
        }),
        aH = (0, H.default)(() => e.A(378869), {
            loadableGenerated: {
                modules: [518808]
            },
            ssr: !1
        }),
        aW = (0, H.default)(() => e.A(580854), {
            loadableGenerated: {
                modules: [427685]
            },
            ssr: !1
        }),
        aX = (0, H.default)(() => e.A(307640), {
            loadableGenerated: {
                modules: [48220]
            },
            ssr: !1
        }),
        aY = (0, H.default)(() => e.A(114198), {
            loadableGenerated: {
                modules: [595604]
            },
            ssr: !1
        }),
        aJ = (0, H.default)(() => e.A(558217), {
            loadableGenerated: {
                modules: [333771]
            },
            ssr: !1
        }),
        aZ = (0, H.default)(() => e.A(546234), {
            loadableGenerated: {
                modules: [82873]
            },
            ssr: !1
        }),
        aQ = (0, H.default)(() => e.A(85397), {
            loadableGenerated: {
                modules: [973472]
            },
            ssr: !1
        }),
        a$ = (0, H.default)(() => e.A(890748), {
            loadableGenerated: {
                modules: [835459]
            },
            ssr: !1
        }),
        a0 = (0, H.default)(() => e.A(68996), {
            loadableGenerated: {
                modules: [565869]
            },
            ssr: !1
        }),
        a1 = (0, H.default)(() => e.A(441969), {
            loadableGenerated: {
                modules: [415945]
            },
            ssr: !1
        }),
        a2 = (0, H.default)(() => e.A(481709), {
            loadableGenerated: {
                modules: [947274]
            },
            ssr: !1
        }),
        a4 = (0, H.default)(() => e.A(272047), {
            loadableGenerated: {
                modules: [616027]
            },
            ssr: !1
        });

    function a5(e) {
        let t = (0, p.d)(e);
        return void 0 === t ? c.f.MyExperiences : (0, m.s)(c.f, t) ? t : c.f.MyExperiences
    }
    let a8 = (0, u.K)(e => {
            let {
                currentGroup: t,
                currentUser: n
            } = e, [r, o] = (0, $.f)(["activeTab", "filterIndex"]), {
                resetAllFilters: l
            } = (0, ec.f)(), {
                isFetched: s
            } = (0, h._)(), {
                isResolving: d
            } = (0, a.useContext)(q), f = I(), b = (0, ix.f)(), w = (0, iy.f)(), {
                translate: C,
                ready: T
            } = (0, u.A)(), j = (0, a.useRef)(void 0), S = (0, a.useMemo)(() => [], []), M = (0, v.z)(r.activeTab), k = function(e) {
                let t = (0, p.d)(e);
                if (void 0 !== t && (0, m.s)(c.f, t)) return t !== c.f.Showcase && (0, v.k)(t) ? t : void 0
            }(r.activeTab), E = M || (0, v.q)(r.activeTab) || void 0 !== k, P = (0, a.useMemo)(() => g.f.getMenuState(E ? (0, v.e)(r.activeTab) : a5(r.activeTab), S), [r.activeTab, S, E]);
            (0, a.useEffect)(() => {
                (0, v.q)(r.activeTab) && o({
                    activeTab: (0, v.c)(v.X),
                    filterIndex: 0
                })
            }, [r.activeTab, o]);
            let {
                categories: A,
                isLoading: L,
                isError: N,
                refetch: R
            } = (0, ei.f)(void 0 !== k);
            (0, a.useEffect)(() => {
                if (void 0 === k || L || N) return;
                let e = (0, p.d)(r.filterIndex);
                o(function(e, t, n) {
                    var i;
                    if (e === c.f.AvatarLooks) return {
                        activeTab: (0, v.c)(v.w),
                        filterIndex: 0
                    };
                    if (e === c.f.AllCatalogAsset) return {
                        activeTab: (0, v.c)(v.X),
                        filterIndex: void 0 !== t && Number.isInteger(t) && t > 0 ? t : 0
                    };
                    let a = null != (i = er.w[e]) ? i : [],
                        r = a[(0, eo.f)(t, a) && null != t ? t : 0],
                        o = r ? void 0 !== r.lookType ? es(r) : void 0 !== r.assetType ? r.assetType : void 0 !== r.bundleType ? (0, ea.L)(r.bundleType) : void 0 : void 0;
                    if (void 0 === o) return ed;
                    for (let e of n) {
                        let t = (0, el.R)(e);
                        if (0 === t.length) {
                            if (eu(e) === o) return {
                                activeTab: (0, v.c)(e.key),
                                filterIndex: 0
                            }
                        } else {
                            let n = t.findIndex(t => (function(e, t) {
                                if (void 0 !== t.lookType) return es(t);
                                let n = e.children.find(e => e.webStableId === t.taxonomy);
                                return n ? (0, ea.T)(n) : void 0
                            })(e, t) === o);
                            if (n >= 0) return {
                                activeTab: (0, v.c)(e.key),
                                filterIndex: n
                            }
                        }
                    }
                    return ed
                }(k, void 0 === e ? void 0 : Number(e), A), {
                    skipHistory: !0
                })
            }, [k, L, N, A, r.filterIndex, o]);
            let U = (0, a.useMemo)(() => y.U.filter(e => !S.includes(e.type)), [S]),
                {
                    classes: {
                        section: _,
                        container: O
                    }
                } = aB(),
                D = (0, a.useCallback)(e => {
                    if (P.menuItem === e.menuItem && P.submenuItem === e.submenuItem) return;
                    let t = g.f.getAssetType(e);
                    P.menuItem !== e.menuItem && (0, v.k)(t) ? o({
                        activeTab: v.a,
                        filterIndex: 0
                    }) : o({
                        activeTab: t,
                        filterIndex: void 0
                    })
                }, [P.menuItem, P.submenuItem, o]),
                z = (0, a.useMemo)(() => {
                    let e = a5(r.activeTab);
                    if (void 0 === f && e === c.f.Moments || void 0 === w && e === c.f.Showcase) return P;
                    let n = a5(r.activeTab) === c.f.TextDocument;
                    if (void 0 === b && n) return P;
                    let i = g.f.getValidMenuState(U, P, t, void 0, void 0, f, w, b);
                    if (i !== P) {
                        if (!M) {
                            let e = g.f.getAssetType(i);
                            o((0, v.k)(e) ? {
                                activeTab: v.a,
                                filterIndex: 0
                            } : {
                                activeTab: e,
                                filterIndex: void 0
                            })
                        }
                        return i
                    }
                    return P
                }, [U, P, M, r.activeTab, t, f, b, w, o]),
                V = (0, a.useMemo)(() => g.f.getAssetType(z), [z]);
            (0, a.useEffect)(() => {
                if (void 0 === j.current) {
                    j.current = V;
                    return
                }
                let e = j.current;
                e !== V && (j.current = V, (0, x.c)(e, b) && (0, x.c)(V, b) || l())
            }, [V, b, l]);
            let F = (0, x.c)(V, b),
                G = (0, a.useMemo)(() => {
                    var e, a;
                    return F ? (0, i.jsx)(a2, {
                        groupId: null == t ? void 0 : t.id,
                        useTabNavigationSpacing: !1,
                        userId: null == n ? void 0 : n.id
                    }) : V === c.f.Decal ? (0, i.jsx)(aW, {
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.Animation ? (0, i.jsx)(aH, {
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.Audio || V === c.f.Video ? (0, i.jsx)(aX, {
                        mediaAssetType: V,
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.Plugin ? (0, i.jsx)(aZ, {
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.Model ? (0, i.jsx)(aJ, {
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.MeshPart ? (0, i.jsx)(aY, {
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.TextDocument ? (0, i.jsx)("div", {
                        className: "flex justify-center items-center padding-y-xxlarge",
                        children: (0, i.jsx)(Y.f, {
                            ariaLabel: C("Label.Loading"),
                            size: "Large",
                            variant: "Indeterminate"
                        })
                    }) : V === c.f.ShareLink ? (0, i.jsx)(a0, {}) : V === c.f.Moments ? (0, i.jsx)(aV, {}) : V === c.f.AssetPermissionRequests ? (0, i.jsx)(a4, {}) : V === c.f.Showcase ? (0, i.jsx)(aQ, {
                        groupId: null == t ? void 0 : t.id
                    }) : (0, v.k)(V) ? (0, i.jsx)(aK, {
                        assetType: V,
                        groupId: null == t ? void 0 : t.id
                    }) : V === c.f.Image || V === c.f.Mesh ? (0, i.jsx)(a$, {
                        primitiveAssetType: V,
                        groupId: null == t ? void 0 : t.id
                    }) : (0, i.jsx)(a1, {
                        assetType: V,
                        creatorType: (null == t ? void 0 : t.id) ? W.W.Group : W.W.User,
                        creatorTargetId: null != (e = null != (a = null == t ? void 0 : t.id) ? a : null == n ? void 0 : n.id) ? e : 0,
                        isTelemetryReady: s && T && !d && (null == n ? void 0 : n.id) !== void 0 && a5(r.activeTab) === V
                    })
                }, [V, null == t ? void 0 : t.id, null == n ? void 0 : n.id, F, C, s, T, d, r.activeTab]);
            return (0, i.jsxs)(en.U, {
                children: [(0, i.jsx)(X.i, {
                    title: (0, X.t)(z.submenuItem ? C(z.submenuItem.nameKey) : C(z.menuItem.nameKey)),
                    breadcrumb: (0, X.A)(C("Heading.Creations"), C(z.menuItem.nameKey), z.submenuItem ? C(z.submenuItem.nameKey) : void 0)
                }), (0, i.jsx)("section", {
                    className: _,
                    children: (0, i.jsxs)(J.f, {
                        container: !0,
                        direction: "column",
                        className: O,
                        children: [(0, i.jsx)(et.f, {}), (0, i.jsx)(Z.J, {
                            trackingPage: Z.e.Creations
                        }), void 0 !== k && N ? (0, i.jsx)(Q.f, {
                            onReload: R
                        }) : void 0 !== k ? (0, i.jsx)("div", {
                            className: "flex justify-center items-center padding-y-xxlarge",
                            children: (0, i.jsx)(Y.f, {
                                ariaLabel: C("Label.Loading"),
                                size: "Large",
                                variant: "Indeterminate"
                            })
                        }) : (0, i.jsxs)(i.Fragment, {
                            children: [!F && (0, i.jsx)(i7, {
                                menuState: z,
                                onMenuStateChange: D,
                                group: t
                            }), G]
                        })]
                    })
                })]
            })
        }, [ee.f.AssetTypes, ee.f.Controls, ee.f.Creations, ee.f.Error, ee.f.Navigation, ee.f.ShareLinksManagement, ee.f.ExperienceReleases, ee.f.Taxonomy]),
        a3 = () => {
            let e = (0, h.W)(),
                {
                    user: t
                } = (0, z.f)();
            return (0, i.jsx)(K, {
                children: (0, i.jsx)(a8, {
                    currentGroup: e,
                    currentUser: t
                })
            })
        };
    var a7 = e.i(177608),
        a6 = e.i(796266);
    let a9 = e => {
            let {
                children: t
            } = e;
            return (0, i.jsx)(a7.f, {
                title: (0, i.jsx)(D, {}),
                secondaryRail: (0, i.jsx)(S, {}),
                secondarySize: "small",
                noBreadCrumbs: !0,
                children: t
            })
        },
        re = () => {
            let {
                isResolving: e
            } = (0, a6.f)(), t = (0, a.useMemo)(() => ({
                isResolving: e
            }), [e]);
            return (0, i.jsx)(o.f, {
                children: (0, i.jsx)(r.U, {
                    children: (0, i.jsx)(q.Provider, {
                        value: t,
                        children: (0, i.jsx)(a3, {})
                    })
                })
            })
        };
    re.getPageLayout = e => (0, i.jsx)(a9, {
        children: e
    }), re.loggerConfig = {
        rosId: "3539",
        priority: "P0"
    }, e.s(["default", 0, re], 962059)
}]);

//# debugId=3aef1ea1-5382-bc92-c557-a2766d2e688d
//# sourceMappingURL=40hod_h6kn0vf.js.map