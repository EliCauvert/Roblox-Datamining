;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "8ed2083f-5a47-cac1-0abb-f187cac8eaa4")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 869551, e => {
    "use strict";
    var t, n, i, a, r, o = e.i(785517),
        l = e.i(643766),
        s = e.i(203450),
        u = e.i(138726),
        d = e.i(177608),
        c = e.i(796266),
        m = e.i(341260),
        p = e.i(500758),
        f = e.i(79187),
        h = e.i(134731),
        v = e.i(671376),
        x = e.i(692587),
        y = e.i(85057),
        g = e.i(745873),
        b = e.i(117236),
        I = e.i(427149),
        w = e.i(9436);
    let C = () => {
        let {
            ready: e,
            value: t
        } = (0, p.f)(w.t);
        if (e) return t
    };
    var T = e.i(119172);
    let j = "creation-",
        S = {
            [v.f.Place]: "Label.Experiences",
            [v.f.ShareLink]: "Heading.ShareLinks",
            [v.f.TShirt]: "Label.AvatarItems",
            [v.f.Decal]: "Label.DevelopmentItems",
            [v.f.Moments]: "Label.Moments"
        },
        M = "".concat(j).concat(v.f.Decal);

    function E() {
        let e = (0, m.useRouter)(),
            {
                translate: t
            } = (0, f.A)(),
            n = (0, g.W)(),
            i = C(),
            {
                value: a
            } = (0, p.f)(h.E),
            r = (0, x.d)(e.query.groupId),
            o = (0, l.useMemo)(() => b.U.filter(e => e.type !== v.f.AssetPermissionRequests || a).filter(e => I.f.isMenuItemEnabled(e, n, void 0, void 0, i)).map(e => {
                let n = S[e.type];
                return {
                    key: "".concat(j).concat(e.type),
                    label: n ? t(n) : t(e.nameKey),
                    href: (0, T.C)((0, T._)(e.type), r)
                }
            }), [n, r, a, i, t]),
            s = (0, l.useMemo)(() => {
                var t;
                let n = null != (t = (0, T.h)(e.pathname)) ? t : T.R.Experiences;
                return "".concat(j).concat(T.i[n])
            }, [e.pathname]);
        return {
            activeItem: (0, l.useMemo)(() => o.find(e => e.key === s), [s, o]),
            activeKey: s,
            homeHref: (0, T.C)(T.R.Experiences, r),
            isDevelopmentItemsActive: s === M,
            items: o
        }
    }
    let k = () => {
        let {
            translate: e
        } = (0, f.A)(), {
            activeKey: t,
            items: n
        } = E();
        return (0, o.jsx)(y.f, {
            header: e("Heading.Creations"),
            activeKey: t,
            items: n
        })
    };
    var P = e.i(249024),
        A = e.i(307640),
        L = e.i(781510),
        N = e.i(335020);
    let R = () => l.default.createElement("div", {
            className: "flex items-center justify-center shrink-0 width-600"
        }, l.default.createElement("span", {
            className: "text-body-medium content-default"
        }, "/")),
        U = e => {
            let {
                item: t,
                isActive: n
            } = e, {
                label: i,
                href: a,
                leadingIcon: r,
                mediaSrc: o,
                onClick: s
            } = t, u = l.default.createElement("div", {
                className: (0, N.U)("flex items-center gap-small shrink-0 height-600")
            }, r && l.default.createElement(P.f, {
                name: r,
                size: "XSmall",
                className: "content-emphasis"
            }), o && l.default.createElement("div", {
                className: "shrink-0 size-500"
            }, l.default.createElement(L.f, {
                src: o,
                alt: i,
                aspectRatio: "1:1",
                containerClassName: "radius-small clip"
            })), l.default.createElement("span", {
                className: (0, N.U)("text-no-wrap", {
                    "content-emphasis text-title-medium": n,
                    "content-default text-body-medium": !n
                })
            }, i));
            return a && !n ? l.default.createElement("a", {
                href: a,
                onClick: s,
                className: (0, N.U)("flex items-center shrink-0 focus-visible:outline-focus radius-small"),
                style: {
                    textDecoration: "none"
                }
            }, u) : s && !n ? l.default.createElement("button", {
                type: "button",
                onClick: s,
                className: (0, N.U)("flex items-center shrink-0 cursor-pointer padding-none bg-none focus-visible:outline-focus radius-small"),
                style: {
                    border: "none"
                }
            }, u) : l.default.createElement("div", {
                className: "flex items-center shrink-0",
                "aria-current": n ? "page" : void 0
            }, u)
        },
        O = e => {
            let {
                items: t,
                maxItems: n,
                ariaLabel: i,
                expansionAriaLabel: a,
                className: r,
                ...o
            } = e, [s, u] = (0, l.useState)(!1), d = null != n && t.length > n && !s, c = t, m = !1;
            d && (c = [t[0], t[t.length - 1]], m = !0);
            let p = () => {
                u(!0)
            };
            return l.default.createElement("nav", {
                "aria-label": i,
                className: (0, N.U)("flex items-center height-1000", r),
                ...o
            }, l.default.createElement("ol", {
                className: "flex items-center padding-none margin-none gap-none",
                style: {
                    listStyle: "none"
                }
            }, c.map((e, t) => {
                let n = t === c.length - 1;
                return l.default.createElement(l.default.Fragment, {
                    key: e.href || "".concat(e.label, "-").concat(t)
                }, m && 1 === t && l.default.createElement(l.default.Fragment, null, l.default.createElement("li", null, l.default.createElement(A.f, {
                    icon: "icon-filled-three-dots-horizontal",
                    ariaLabel: a,
                    size: "XSmall",
                    variant: "Standard",
                    onClick: p,
                    className: "size-600 min-height-600 max-height-600"
                })), l.default.createElement("li", null, l.default.createElement(R, null))), l.default.createElement("li", null, l.default.createElement(U, {
                    item: e,
                    isActive: n
                })), t < c.length - 1 && l.default.createElement("li", null, l.default.createElement(R, null)))
            })))
        };
    O.displayName = "Breadcrumbs";
    var _ = e.i(725509);
    let D = e => {
        let {
            creationsHref: t,
            creationsLabel: n,
            currentLabel: i
        } = e, a = (0, m.useRouter)(), r = (0, _.f)(), s = (0, l.useMemo)(() => [{
            href: t,
            label: n,
            onClick: e => {
                e.altKey || e.ctrlKey || e.metaKey || e.shiftKey || (e.preventDefault(), a.push(t))
            }
        }, {
            label: i
        }], [t, n, i, a]);
        return (0, o.jsx)(O, {
            ariaLabel: r.breadcrumbs,
            className: "max-[600px]:[&_li:not(:first-child)]:[display:none]",
            expansionAriaLabel: r.showHiddenBreadcrumbs,
            items: s
        })
    };
    var q = e.i(376204);
    let z = e => {
            let {
                fallback: t,
                ...n
            } = e, {
                isEnabled: i
            } = (0, q.f)();
            return i ? (0, o.jsx)(D, {
                ...n
            }) : t
        },
        V = () => {
            var e;
            let {
                translate: t
            } = (0, f.A)(), {
                activeItem: n,
                homeHref: i,
                isDevelopmentItemsActive: a
            } = E(), r = t("Heading.Creations"), l = (0, o.jsx)("h1", {
                className: "text-heading-large margin-none",
                children: null != (e = null == n ? void 0 : n.label) ? e : r
            });
            return a && null != n ? (0, o.jsx)(z, {
                creationsHref: i,
                creationsLabel: r,
                currentLabel: n.label,
                fallback: l
            }) : l
        },
        F = (0, l.createContext)({
            isResolving: !1
        });
    var G = e.i(814975),
        B = e.i(252842),
        K = e.i(533414),
        H = e.i(456810);
    let W = {
            sort: H.K,
            sortOrder: B.f.Desc,
            isArchived: !1,
            isPublishOnly: !1,
            isOnMarketplace: !1
        },
        X = e => {
            let {
                children: t
            } = e, {
                user: n
            } = (0, G.f)(), [i, a] = (0, K.j)("creationSort.".concat(null == n ? void 0 : n.id), W.sort), r = (0, l.useRef)(i), s = (0, l.useMemo)(() => {
                let e = r.current;
                return Object.keys(i).some(t => i[t] !== e[t]) && (r.current = i), r.current
            }, [i]), [u, d] = (0, K.j)("creationSortOrder.".concat(null == n ? void 0 : n.id), W.sortOrder), [c, m] = (0, l.useState)(W.isArchived), [p, f] = (0, l.useState)(!1), [h, v] = (0, l.useState)(W.isPublishOnly), [x, y] = (0, l.useState)(W.isOnMarketplace), g = (0, l.useCallback)(() => {
                a(W.sort), d(W.sortOrder), m(W.isArchived), f(!1), v(W.isPublishOnly), y(W.isOnMarketplace)
            }, [a, d]), b = (0, l.useMemo)(() => ({
                isArchived: c,
                isAgeRestrictedCollaboration: p,
                isOnMarketplace: x,
                isPublicOnly: h,
                resetAllFilters: g,
                setIsArchived: m,
                setIsAgeRestrictedCollaboration: f,
                setIsOnMarketplace: y,
                setIsPublicOnly: v,
                setSort: a,
                setSortOrder: d,
                sort: s,
                sortOrder: u
            }), [c, p, x, h, g, m, f, y, v, a, d, s, u]);
            return (0, o.jsx)(H.U.Provider, {
                value: b,
                children: t
            })
        };
    var Y = e.i(458263),
        J = e.i(593430),
        Z = e.i(37819),
        Q = e.i(865811),
        $ = e.i(870999),
        ee = e.i(714039),
        et = e.i(71375),
        en = e.i(780880),
        ei = e.i(881670),
        ea = e.i(927868),
        er = e.i(57798),
        eo = e.i(845592),
        el = e.i(75325);
    let es = new Set(null != (i = null == (r = b.U.find(e => "Label.AvatarItems" === e.nameKey)) || null == (a = r.submenuItems) ? void 0 : a.map(e => e.type)) ? i : []);

    function eu(e) {
        return es.has(e)
    }
    var ed = e.i(215742),
        ec = e.i(949599),
        em = e.i(339544),
        ep = e.i(643093),
        ef = e.i(130778);
    let eh = e => void 0 === e.lookType ? void 0 : "look:".concat(e.lookType),
        ev = e => (0, ed.T)({
            assetTypeIds: e.assetTypeIds,
            bundleTypeIds: e.bundleTypeIds
        }),
        ex = {
            activeTab: ef.a,
            filterIndex: 0
        };
    var ey = e.i(475642),
        eg = e.i(211461),
        eb = e.i(903351),
        eI = e.i(536382),
        ew = e.i(813428),
        eC = e.i(211388);
    let eT = "CreatorHub.MomentsCreations.local",
        ej = e => "".concat(eT, ".").concat(e),
        eS = "".concat(eT, ".__inactive__"),
        eM = "active",
        eE = "pending",
        ek = "draft",
        eP = "removed",
        eA = [eM, ek],
        eL = [eM, eP, ek],
        eN = e => new Date(e.modifiedAt).getTime(),
        eR = "momentMedia",
        eU = async e => {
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
        }, eO = new Map, e_ = (e, t) => "".concat(e, ":").concat(t), eD = (e, t, n) => new Promise((t, n) => {
            if ("u" < typeof indexedDB) return void n(Error("IndexedDB is unavailable"));
            let i = indexedDB.open("".concat("CreatorHub.MomentsVideoMedia", ".").concat(e), 1);
            i.addEventListener("upgradeneeded", () => {
                let e = i.result;
                e.objectStoreNames.contains(eR) || e.createObjectStore(eR, {
                    keyPath: "momentId"
                })
            }), i.addEventListener("success", () => t(i.result)), i.addEventListener("error", () => {
                var e;
                return n(null != (e = i.error) ? e : Error("Failed to open IndexedDB"))
            })
        }).then(e => new Promise((i, a) => {
            let r = n(e.transaction(eR, t).objectStore(eR));
            r.addEventListener("success", () => i(r.result)), r.addEventListener("error", () => {
                var e;
                return a(null != (e = r.error) ? e : Error("IndexedDB request failed"))
            })
        })), eq = e => "object" == typeof e && null !== e && "momentId" in e && "string" == typeof e.momentId && "videoBlob" in e && e.videoBlob instanceof Blob && "thumbnailBlob" in e && e.thumbnailBlob instanceof Blob && "updatedAt" in e && "string" == typeof e.updatedAt, ez = (e, t) => {
            let n = e_(e, t),
                i = eO.get(n);
            i && (URL.revokeObjectURL(i.thumbnailUrl), URL.revokeObjectURL(i.videoUrl), eO.delete(n))
        }, eV = async (e, t, n) => {
            let i = await eU(n),
                a = {
                    momentId: t,
                    videoBlob: n,
                    thumbnailBlob: i,
                    fileName: n.name,
                    updatedAt: new Date().toISOString()
                };
            ez(e, t), await eD(e, "readwrite", e => e.put(a))
        }, eF = new Set(["QuotaExceededError", "NS_ERROR_DOM_QUOTA_REACHED"]), eG = e => !!(e instanceof DOMException && eF.has(e.name)) || e instanceof Error && e.message.toLowerCase().includes("quota"), eB = async (e, t, n, i) => {
            let a = [],
                r = async () => {
                    await eV(e, t, n)
                };
            try {
                return await r(), {
                    evictedMediaDraftIds: a
                }
            } catch (e) {
                if (!eG(e)) throw e
            }
            for (let n of [...i.filter(e => e.draftId !== t && !1 !== e.hasLocalVideo)].sort((e, t) => eN(e) - eN(t))) {
                await eW(e, [n.draftId]), a.includes(n.draftId) || a.push(n.draftId);
                try {
                    return await r(), {
                        evictedMediaDraftIds: a
                    }
                } catch (e) {
                    if (!eG(e)) throw e
                }
            }
            throw Error("Failed to store moment video locally")
        };
    async function eK(e, t) {
        var n, i;
        let a, r = await eD(e, "readonly", e => e.get(t));
        if (!eq(r)) return null;
        let {
            videoBlob: o
        } = r;
        return new File([o], (a = null == (i = (n = r).fileName) ? void 0 : i.trim()) ? a : n.videoBlob.type.includes("quicktime") ? "moment.mov" : "moment.mp4", {
            type: o.type || "video/mp4"
        })
    }
    let eH = async (e, t) => {
        let n = e_(e, t),
            i = eO.get(n);
        if (i) return i;
        let a = await eD(e, "readonly", e => e.get(t));
        if (!eq(a)) return null;
        let r = {
            thumbnailUrl: URL.createObjectURL(a.thumbnailBlob),
            videoUrl: URL.createObjectURL(a.videoBlob)
        };
        return eO.set(n, r), r
    }, eW = async (e, t) => {
        0 !== t.length && await Promise.all(t.map(async t => {
            ez(e, t), await eD(e, "readwrite", e => e.delete(t))
        }))
    }, eX = {
        version: "1",
        moments: []
    }, eY = e => "object" == typeof e && null !== e && !Array.isArray(e), eJ = e => eY(e) && "1" === e.version && Array.isArray(e.moments) ? e.moments : [], eZ = e => "string" == typeof e ? e : void 0, eQ = e => "number" == typeof e && Number.isFinite(e) ? e : void 0, e$ = new Set(Object.values(f.v)), e0 = e => eJ(e).map(e => (e => {
        var t, n, i, a, r, o;
        let l;
        if (!eY(e)) return null;
        let s = null != (t = eZ(e.draftId)) ? t : eZ(e.id);
        return null == s || "" === s || e.status !== ek ? null : {
            draftId: s,
            status: ek,
            experienceId: null != (n = eQ(e.experienceId)) ? n : 0,
            rootPlaceId: eQ(e.rootPlaceId),
            experienceName: null != (i = eZ(e.experienceName)) ? i : "",
            description: null != (a = eZ(e.description)) ? a : "",
            modifiedAt: null != (r = eZ(e.modifiedAt)) ? r : new Date(0).toISOString(),
            assetId: eQ(e.assetId),
            thumbnailUrl: eZ(e.thumbnailUrl),
            videoUrl: eZ(e.videoUrl),
            universeId: eQ(e.universeId),
            locale: "string" == typeof(l = o = e.locale) && e$.has(l) ? o : void 0,
            ..."boolean" == typeof e.hasLocalVideo ? {
                hasLocalVideo: e.hasLocalVideo
            } : {}
        }
    })(e)).filter(e => null != e), e1 = e => {
        if (!e) return [];
        try {
            let t = JSON.parse(e);
            return e0(t)
        } catch (e) {
            return []
        }
    }, e2 = e => ({
        version: "1",
        moments: e
    }), e4 = () => {
        let {
            user: e
        } = (0, G.f)(), t = null == e ? void 0 : e.id, n = null != t, i = n ? ej(t) : eS, [a, r] = (0, K.j)(i, eX), o = (0, l.useMemo)(() => n ? e0(a) : [], [n, a]);
        (0, l.useEffect)(() => {
            if (!n || null == t) return;
            let e = eJ(a).filter(e => eY(e) && e.status !== ek).map(e => {
                var t, n;
                return eY(e) && null != (t = null != (n = eZ(e.draftId)) ? n : eZ(e.id)) ? t : ""
            }).filter(e => "" !== e);
            0 !== e.length && (r(e2(o)), eW(t, e))
        }, [n, o, a, r, t]);
        let s = (0, l.useCallback)((e, a) => {
                var o, l, s;
                if (!n || null == t || 0 === e.length) return {
                    moments: [],
                    evictedMediaDraftIds: []
                };
                let {
                    moments: u,
                    evictedMediaDraftIds: d
                } = (s = e1(window.localStorage.getItem(i)), {
                    moments: [...e.map(e => {
                        var t;
                        return {
                            ...e,
                            status: ek,
                            hasLocalVideo: null == (t = e.hasLocalVideo) || t
                        }
                    }), ...s].sort((e, t) => eN(t) - eN(e)),
                    evictedMediaDraftIds: []
                }), c = ((e, t) => {
                    if (0 === t.length) return [...e];
                    let n = new Set(t);
                    return e.map(e => n.has(e.draftId) ? {
                        ...e,
                        hasLocalVideo: !1
                    } : e)
                })(u, null != (o = null == a ? void 0 : a.storageEvictedMediaDraftIds) ? o : []), m = [...new Set([...null != (l = null == a ? void 0 : a.storageEvictedMediaDraftIds) ? l : [], ...d])];
                return r(e2(c)), m.length > 0 && eW(t, m), {
                    moments: c,
                    evictedMediaDraftIds: m
                }
            }, [n, r, i, t]),
            u = (0, l.useCallback)((e, t) => s([e], t), [s]),
            d = (0, l.useCallback)((e, i) => {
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
                })(o, e, i);
                return a ? (r(e2(a)), a) : null
            }, [n, o, r, t]),
            c = (0, l.useCallback)(e => {
                if (!n || null == t) return null;
                let i = -1 === o.findIndex(t => t.draftId === e) ? null : o.filter(t => t.draftId !== e);
                return i ? (r(e2(i)), eW(t, [e]), i) : null
            }, [n, o, r, t]),
            m = (0, l.useCallback)(e => {
                if (!n || null == t) return null;
                let i = ((e, t) => {
                    let n = new Set(t);
                    if (0 === n.size) return null;
                    let i = e.filter(e => !n.has(e.draftId));
                    return i.length === e.length ? null : i
                })(o, e);
                if (!i) return null;
                let a = new Set(e),
                    l = o.filter(e => a.has(e.draftId)).map(e => e.draftId);
                return r(e2(i)), eW(t, l), i
            }, [n, o, r, t]);
        return {
            moments: o,
            addMoment: u,
            addMoments: s,
            updateMoment: d,
            removeMoment: c,
            removeMoments: m
        }
    };
    var e5 = e.i(228096),
        e8 = e.i(463146),
        e3 = e.i(900496),
        e7 = e.i(60584),
        e6 = e.i(910272),
        e9 = e.i(415858),
        te = function(e, t) {
            return (te = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        };

    function tt(e, t) {
        if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

        function n() {
            this.constructor = e
        }
        te(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
    }

    function tn(e, t, n, i) {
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

    function ti(e, t) {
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

    function ta(e) {
        if (void 0 !== e) return null === e ? null : {
            chunkNum: e.chunkNum,
            eTag: e.eTag
        }
    }

    function tr(e) {
        if (void 0 !== e) return null === e ? null : {
            role: e.role,
            operationId: e.operationId,
            parts: void 0 === e.parts ? void 0 : null === e.parts ? null : e.parts.map(ta)
        }
    }

    function to(e) {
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

    function tl(e) {
        if (void 0 !== e) return null === e ? null : {
            startTime: e.startTime,
            endTime: e.endTime
        }
    }

    function ts(e) {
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

    function tu(e) {
        if (void 0 !== e) return null === e ? null : {
            text: e.text,
            voiceId: e.voiceId,
            pitch: e.pitch,
            speed: e.speed,
            startTime: e.startTime
        }
    }

    function td(e) {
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

    function tc(e, t) {
        return null == e ? e : {
            assetId: (0, e9.u)(e, "assetId") ? e.assetId : void 0,
            startTime: (0, e9.u)(e, "startTime") ? e.startTime : void 0
        }
    }

    function tm(e) {
        var t;
        return null == (t = e) ? t : {
            position: (0, e9.u)(t, "position") ? t.position : void 0,
            rotation: (0, e9.u)(t, "rotation") ? t.rotation : void 0,
            stickerSize: (0, e9.u)(t, "stickerSize") ? t.stickerSize : void 0,
            scale: (0, e9.u)(t, "scale") ? t.scale : void 0,
            stickerURI: (0, e9.u)(t, "stickerURI") ? t.stickerURI : void 0,
            zIndex: (0, e9.u)(t, "zIndex") ? t.zIndex : void 0
        }
    }

    function tp(e) {
        if (void 0 !== e) return null === e ? null : {
            position: e.position,
            rotation: e.rotation,
            stickerSize: e.stickerSize,
            scale: e.scale,
            stickerURI: e.stickerURI,
            zIndex: e.zIndex
        }
    }

    function tf(e) {
        var t, n;
        return null == (t = e) ? t : {
            position: (0, e9.u)(t, "position") ? t.position : void 0,
            rotation: (0, e9.u)(t, "rotation") ? t.rotation : void 0,
            scale: (0, e9.u)(t, "scale") ? t.scale : void 0,
            text: (0, e9.u)(t, "text") ? t.text : void 0,
            textOverlayStyle: (0, e9.u)(t, "textOverlayStyle") ? null == (n = t.textOverlayStyle) ? n : {
                font: (0, e9.u)(n, "font") ? n.font : void 0,
                fontColor: (0, e9.u)(n, "fontColor") ? n.fontColor : void 0,
                fontSize: (0, e9.u)(n, "fontSize") ? n.fontSize : void 0,
                textXAlignment: (0, e9.u)(n, "textXAlignment") ? n.textXAlignment : void 0
            } : void 0,
            zIndex: (0, e9.u)(t, "zIndex") ? t.zIndex : void 0
        }
    }

    function th(e) {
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

    function tv(e) {
        var t;
        return null == (t = e) ? t : {
            assetId: (0, e9.u)(t, "assetId") ? t.assetId : void 0,
            startTime: (0, e9.u)(t, "startTime") ? t.startTime : void 0,
            assetAccessContext: (0, e9.u)(t, "assetAccessContext") ? t.assetAccessContext : void 0
        }
    }

    function tx(e) {
        if (void 0 !== e) return null === e ? null : {
            assetId: e.assetId,
            startTime: e.startTime,
            assetAccessContext: e.assetAccessContext
        }
    }

    function ty(e) {
        var t;
        return null == (t = e) ? t : {
            httpVerb: (0, e9.u)(t, "httpVerb") ? t.httpVerb : void 0,
            url: (0, e9.u)(t, "url") ? t.url : void 0,
            chunkNum: (0, e9.u)(t, "chunkNum") ? t.chunkNum : void 0,
            contentStart: (0, e9.u)(t, "contentStart") ? t.contentStart : void 0,
            contentLength: (0, e9.u)(t, "contentLength") ? t.contentLength : void 0,
            expirationTimeMs: (0, e9.u)(t, "expirationTimeMs") ? t.expirationTimeMs : void 0
        }
    }

    function tg(e) {
        var t;
        return null == (t = e) ? t : {
            role: (0, e9.u)(t, "role") ? t.role : void 0,
            operationId: (0, e9.u)(t, "operationId") ? t.operationId : void 0,
            operationPath: (0, e9.u)(t, "operationPath") ? t.operationPath : void 0,
            uploadUrls: (0, e9.u)(t, "uploadUrls") ? null === t.uploadUrls ? null : t.uploadUrls.map(ty) : void 0
        }
    }

    function tb(e, t) {
        var n, i, a;
        return null == e ? e : {
            assetId: (0, e9.u)(e, "assetId") ? e.assetId : void 0,
            assetAccessContext: (0, e9.u)(e, "assetAccessContext") ? e.assetAccessContext : void 0,
            assetTotalDuration: (0, e9.u)(e, "assetTotalDuration") ? e.assetTotalDuration : void 0,
            caption: (0, e9.u)(e, "caption") ? e.caption : void 0,
            videoContentLanguage: (0, e9.u)(e, "videoContentLanguage") ? e.videoContentLanguage : void 0,
            partnerUploadType: (0, e9.u)(e, "partnerUploadType") ? e.partnerUploadType : void 0,
            captureType: (0, e9.u)(e, "captureType") ? e.captureType : void 0,
            editsType: (0, e9.u)(e, "editsType") ? e.editsType : void 0,
            videoCaptureEdits: (0, e9.u)(e, "videoCaptureEdits") ? null == (n = e.videoCaptureEdits) ? n : {
                trim: (0, e9.u)(n, "trim") ? null == (i = n.trim) ? i : {
                    startTime: (0, e9.u)(i, "startTime") ? i.startTime : void 0,
                    endTime: (0, e9.u)(i, "endTime") ? i.endTime : void 0
                } : void 0,
                music: (0, e9.u)(n, "music") ? tc(n.music) : void 0,
                textOverlays: (0, e9.u)(n, "textOverlays") ? null === n.textOverlays ? null : n.textOverlays.map(tf) : void 0,
                stickerOverlays: (0, e9.u)(n, "stickerOverlays") ? null === n.stickerOverlays ? null : n.stickerOverlays.map(tm) : void 0,
                ttsAudios: (0, e9.u)(n, "ttsAudios") ? null === n.ttsAudios ? null : n.ttsAudios.map(tv) : void 0
            } : void 0,
            screenshotCaptureEdits: (0, e9.u)(e, "screenshotCaptureEdits") ? null == (a = e.screenshotCaptureEdits) ? a : {
                music: (0, e9.u)(a, "music") ? tc(a.music) : void 0,
                textOverlays: (0, e9.u)(a, "textOverlays") ? null === a.textOverlays ? null : a.textOverlays.map(tf) : void 0,
                ttsAudios: (0, e9.u)(a, "ttsAudios") ? null === a.ttsAudios ? null : a.ttsAudios.map(tv) : void 0
            } : void 0
        }
    }

    function tI(e, t) {
        var n;
        return null == e ? e : {
            status: (0, e9.u)(e, "status") ? e.status : void 0,
            result: (0, e9.u)(e, "result") ? null == (n = e.result) ? n : {
                assetId: (0, e9.u)(n, "assetId") ? n.assetId : void 0,
                isApproved: (0, e9.u)(n, "isApproved") ? n.isApproved : void 0,
                operationError: (0, e9.u)(n, "operationError") ? n.operationError : void 0
            } : void 0
        }
    }

    function tw(e) {
        var t;
        return null == (t = e) ? t : {
            role: (0, e9.u)(t, "role") ? t.role : void 0,
            operationId: (0, e9.u)(t, "operationId") ? t.operationId : void 0,
            operationPath: (0, e9.u)(t, "operationPath") ? t.operationPath : void 0,
            done: (0, e9.u)(t, "done") ? t.done : void 0
        }
    }

    function tC(e, t) {
        return null == e ? e : {
            generationToken: (0, e9.u)(e, "generationToken") ? e.generationToken : void 0
        }
    }

    function tT(e, t) {
        return null == e ? e : {
            count: (0, e9.u)(e, "count") ? e.count : void 0,
            countIsCapped: (0, e9.u)(e, "countIsCapped") ? e.countIsCapped : void 0,
            creatorEnabled: (0, e9.u)(e, "creatorEnabled") ? e.creatorEnabled : void 0,
            viewerCanRead: (0, e9.u)(e, "viewerCanRead") ? e.viewerCanRead : void 0,
            viewerCanWrite: (0, e9.u)(e, "viewerCanWrite") ? e.viewerCanWrite : void 0
        }
    }

    function tj(e, t) {
        return null == e ? e : {
            type: (0, e9.u)(e, "type") ? e.type : void 0,
            id: (0, e9.u)(e, "id") ? e.id : void 0
        }
    }

    function tS(e, t) {
        return null == e ? e : {
            counts: (0, e9.u)(e, "counts") ? e.counts : void 0,
            userReaction: (0, e9.u)(e, "userReaction") ? e.userReaction : void 0
        }
    }

    function tM(e, t) {
        return null == e ? e : {
            shareCount: (0, e9.u)(e, "shareCount") ? e.shareCount : void 0
        }
    }

    function tE(e, t) {
        var n;
        return null == e ? e : {
            type: (0, e9.u)(e, "type") ? e.type : void 0,
            experienceCta: (0, e9.u)(e, "experienceCta") ? null == (n = e.experienceCta) ? n : {
                experienceId: (0, e9.u)(n, "experienceId") ? n.experienceId : void 0,
                placeId: (0, e9.u)(n, "placeId") ? n.placeId : void 0
            } : void 0
        }
    }

    function tk(e) {
        var t;
        return null == (t = e) ? t : {
            feedSessionId: (0, e9.u)(t, "feedSessionId") ? t.feedSessionId : void 0,
            entityId: (0, e9.u)(t, "entityId") ? t.entityId : void 0,
            entityType: (0, e9.u)(t, "entityType") ? t.entityType : void 0,
            id: (0, e9.u)(t, "id") ? t.id : void 0,
            feedItemId: (0, e9.u)(t, "feedItemId") ? t.feedItemId : void 0,
            channelId: (0, e9.u)(t, "channelId") ? t.channelId : void 0,
            type: (0, e9.u)(t, "type") ? t.type : void 0,
            captionedAssetMoment: (0, e9.u)(t, "captionedAssetMoment") ? tb(t.captionedAssetMoment) : void 0,
            primaryCta: (0, e9.u)(t, "primaryCta") ? tE(t.primaryCta) : void 0,
            owner: (0, e9.u)(t, "owner") ? tj(t.owner) : void 0,
            visibilityStatus: (0, e9.u)(t, "visibilityStatus") ? t.visibilityStatus : void 0,
            reactions: (0, e9.u)(t, "reactions") ? tS(t.reactions) : void 0,
            comments: (0, e9.u)(t, "comments") ? tT(t.comments) : void 0,
            stats: (0, e9.u)(t, "stats") ? tM(t.stats) : void 0
        }
    }

    function tP(e, t) {
        return null == e ? e : {
            feedItems: (0, e9.u)(e, "feedItems") ? e.feedItems : void 0,
            loaded: (0, e9.u)(e, "loaded") ? e.loaded : void 0,
            failed: (0, e9.u)(e, "failed") ? e.failed : void 0,
            moderated: (0, e9.u)(e, "moderated") ? e.moderated : void 0
        }
    }

    function tA(e, t) {
        return null == e ? e : {
            items: (0, e9.u)(e, "items") ? null === e.items ? null : e.items.map(tk) : void 0,
            paginationContext: (0, e9.u)(e, "paginationContext") ? e.paginationContext : void 0,
            metadata: (0, e9.u)(e, "metadata") ? tP(e.metadata) : void 0
        }
    }

    function tL(e) {
        var t;
        return null == (t = e) ? t : {
            id: (0, e9.u)(t, "id") ? t.id : void 0,
            feedItemId: (0, e9.u)(t, "feedItemId") ? t.feedItemId : void 0,
            channelId: (0, e9.u)(t, "channelId") ? t.channelId : void 0,
            type: (0, e9.u)(t, "type") ? t.type : void 0,
            captionedAssetMoment: (0, e9.u)(t, "captionedAssetMoment") ? tb(t.captionedAssetMoment) : void 0,
            primaryCta: (0, e9.u)(t, "primaryCta") ? tE(t.primaryCta) : void 0,
            owner: (0, e9.u)(t, "owner") ? tj(t.owner) : void 0,
            visibilityStatus: (0, e9.u)(t, "visibilityStatus") ? t.visibilityStatus : void 0,
            reactions: (0, e9.u)(t, "reactions") ? tS(t.reactions) : void 0,
            comments: (0, e9.u)(t, "comments") ? tT(t.comments) : void 0,
            stats: (0, e9.u)(t, "stats") ? tM(t.stats) : void 0
        }
    }

    function tN(e) {
        var t;
        return null == (t = e) ? t : {
            startSeconds: (0, e9.u)(t, "startSeconds") ? t.startSeconds : void 0,
            endSeconds: (0, e9.u)(t, "endSeconds") ? t.endSeconds : void 0,
            text: (0, e9.u)(t, "text") ? t.text : void 0
        }
    }

    function tR(e, t) {
        return null == e ? e : {
            signingAlgorithmVersion: (0, e9.u)(e, "signingAlgorithmVersion") ? e.signingAlgorithmVersion : void 0,
            signature: (0, e9.u)(e, "signature") ? e.signature : void 0
        }
    }
    var tU = e9._;

    function tO() {
        return null !== tU && tU.apply(this, arguments) || this
    }
    tt(tO, tU), tO.prototype.backfillTriggerB1Raw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tO.prototype.backfillTriggerB1 = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.backfillTriggerB1Raw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    };
    var t_ = function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return tt(t, e), t.prototype.contentCapturesBatchCheckExperienceUploadabilityRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesBatchCheckExperienceUploadability = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesBatchCheckExperienceUploadabilityRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckMomentsEligibilityRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return null == e ? e : {
                                        isEligible: (0, e9.u)(e, "isEligible") ? e.isEligible : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckMomentsEligibility = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tI(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatus = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tI(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCheckUploadStatusRcc = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a, r;
                    return ti(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return n = {}, i = {}, a = (0, e9.I)([{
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
                                return r = o.sent(), [2, new e9.H(r, function(e) {
                                    return null == e ? e : {
                                        operationId: (0, e9.u)(e, "operationId") ? e.operationId : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesCreateInfluencerMomentFromVideo = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesGrantExperiencePermissions = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesGrantExperiencePermissionsRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignContentAndMetadataRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tR(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignContentAndMetadata = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a, r;
                    return ti(this, function(o) {
                        switch (o.label) {
                            case 0:
                                return n = {}, i = {}, a = (0, e9.I)([{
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
                                return r = o.sent(), [2, new e9.H(r, function(e) {
                                    return tR(e)
                                })]
                        }
                    })
                })
            }, t.prototype.contentCapturesSignFileAndMetadataInternal = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                                                    textOverlays: void 0 === e.textOverlays ? void 0 : null === e.textOverlays ? null : e.textOverlays.map(th),
                                                                    stickerOverlays: void 0 === e.stickerOverlays ? void 0 : null === e.stickerOverlays ? null : e.stickerOverlays.map(tp),
                                                                    ttsAudios: void 0 === e.ttsAudios ? void 0 : null === e.ttsAudios ? null : e.ttsAudios.map(tx)
                                                                }
                                                            }(e.edits)
                                                        }
                                                    }(e.metadata),
                                                    feedRegistrationInfo: function(e) {
                                                        if (void 0 !== e) return null === e ? null : {
                                                            attributes: void 0 === e.attributes ? void 0 : null === e.attributes ? null : e.attributes.map(td),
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.contentCapturesUploadCaptureWithAsset = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.contentCapturesUploadCaptureWithAssetRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t
        }(e9._),
        tD = (function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            tt(t, e), t.prototype.moderationApplyModerationDecisionRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.moderationApplyModerationDecision = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.moderationApplyModerationDecisionRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.moderationReportMomentRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.momentId || void 0 === e.momentId) throw new e9.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling moderationReportMoment.");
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.moderationReportMoment = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.moderationReportMomentRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }
        }(e9._), function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            tt(t, e), t.prototype.momentTextGenerationCreateMomentVideoUploadUrlRaw = function(e) {
                return tn(this, void 0, void 0, function() {
                    var t, n, i;
                    return ti(this, function(a) {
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
                                return i = a.sent(), [2, new e9.H(i, function(e) {
                                    return null == e ? e : {
                                        uploadUrl: (0, e9.u)(e, "uploadUrl") ? e.uploadUrl : void 0,
                                        videoObjectKey: (0, e9.u)(e, "videoObjectKey") ? e.videoObjectKey : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationCreateMomentVideoUploadUrl = function(e) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(t) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tC(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentText = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tC(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGenerateMomentTextWithVideo = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        status: (0, e9.u)(e, "status") ? e.status : void 0,
                                        result: (0, e9.u)(e, "result") ? null == (t = e.result) ? t : {
                                            summary: (0, e9.u)(t, "summary") ? t.summary : void 0,
                                            description: (0, e9.u)(t, "description") ? t.description : void 0,
                                            error: (0, e9.u)(t, "error") ? t.error : void 0,
                                            segments: (0, e9.u)(t, "segments") ? null === t.segments ? null : t.segments.map(tN) : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationGetMomentTextGenerationStatus = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.momentTextGenerationSubmitMomentGeneratedTextFeedback = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentTextGenerationSubmitMomentGeneratedTextFeedbackRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }
        }(e9._), function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return tt(t, e), t.prototype.momentsCleanUserDataRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        notificationId: (0, e9.u)(e, "NotificationId") ? e.NotificationId : void 0,
                                        eventType: (0, e9.u)(e, "EventType") ? e.EventType : void 0,
                                        eventTime: (0, e9.u)(e, "EventTime") ? new Date(e.EventTime) : void 0,
                                        eventPayload: (0, e9.u)(e, "EventPayload") ? null == (t = e.EventPayload) ? t : {
                                            userId: (0, e9.u)(t, "UserId") ? t.UserId : void 0,
                                            gameIds: (0, e9.u)(t, "GameIds") ? t.GameIds : void 0
                                        } : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsCleanUserData = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.momentId || void 0 === e.momentId) throw new e9.w("momentId", "Required parameter requestParameters.momentId was null or undefined when calling momentsDeleteMoment.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v2/moments/{momentId}".replace("{".concat("momentId", "}"), encodeURIComponent(String(e.momentId))),
                                    schemaPath: "/v2/moments/{momentId}",
                                    method: "DELETE",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMoment = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMomentByFeedItemRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.feedItemId || void 0 === e.feedItemId) throw new e9.w("feedItemId", "Required parameter requestParameters.feedItemId was null or undefined when calling momentsDeleteMomentByFeedItem.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v2/moments/by-feed-item/{feedItemId}".replace("{".concat("feedItemId", "}"), encodeURIComponent(String(e.feedItemId))),
                                    schemaPath: "/v2/moments/by-feed-item/{feedItemId}",
                                    method: "DELETE",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsDeleteMomentByFeedItem = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsDeleteMomentByFeedItemRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsGetMomentRecommendationsRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tA(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetMomentRecommendations = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return null == e ? e : {
                                        items: (0, e9.u)(e, "items") ? null === e.items ? null : e.items.map(tL) : void 0,
                                        failedMomentIds: (0, e9.u)(e, "failedMomentIds") ? e.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, e9.u)(e, "moderatedMomentIds") ? e.moderatedMomentIds : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetMoments = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return null == e ? e : {
                                        items: (0, e9.u)(e, "items") ? null === e.items ? null : e.items.map(tL) : void 0,
                                        failedMomentIds: (0, e9.u)(e, "failedMomentIds") ? e.failedMomentIds : void 0,
                                        moderatedMomentIds: (0, e9.u)(e, "moderatedMomentIds") ? e.moderatedMomentIds : void 0,
                                        paginationContext: (0, e9.u)(e, "paginationContext") ? e.paginationContext : void 0,
                                        metadata: (0, e9.u)(e, "metadata") ? tP(e.metadata) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.momentsGetUsersMoments = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItem = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemRaw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItemV2Raw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.V(a)]
                        }
                    })
                })
            }, t.prototype.momentsReactToFeedItemV2 = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
                        switch (n.label) {
                            case 0:
                                return [4, this.momentsReactToFeedItemV2Raw(e, t)];
                            case 1:
                                return n.sent(), [2]
                        }
                    })
                })
            }, t.prototype.momentsSearchMomentsRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return tA(e)
                                })]
                        }
                    })
                })
            }, t.prototype.momentsSearchMoments = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var t, n, i;
                    return ti(this, function(a) {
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
                                return i = a.sent(), [2, new e9.V(i)]
                        }
                    })
                })
            }, t.prototype.momentsTestSuppressOwnedFeedItems = function(e) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(t) {
                        switch (t.label) {
                            case 0:
                                return [4, this.momentsTestSuppressOwnedFeedItemsRaw(e)];
                            case 1:
                                return t.sent(), [2]
                        }
                    })
                })
            }, t
        }(e9._)),
        tq = function(e) {
            function t() {
                return null !== e && e.apply(this, arguments) || this
            }
            return tt(t, e), t.prototype.postsCompletePostRaw = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                            uploads: void 0 === e.uploads ? void 0 : null === e.uploads ? null : e.uploads.map(tr)
                                        }
                                    }(e.postsCompletePostRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return null == e ? e : {
                                        uploads: (0, e9.u)(e, "uploads") ? null === e.uploads ? null : e.uploads.map(tw) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsCompletePost = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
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
                                                    textOverlays: void 0 === e.textOverlays ? void 0 : null === e.textOverlays ? null : e.textOverlays.map(ts),
                                                    textToSpeech: void 0 === e.textToSpeech ? void 0 : null === e.textToSpeech ? null : e.textToSpeech.map(tu),
                                                    contentLanguage: e.contentLanguage
                                                }
                                            }(e.common),
                                            videoPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    video: to(e.video),
                                                    durationSeconds: e.durationSeconds,
                                                    trim: tl(e.trim)
                                                }
                                            }(e.videoPost),
                                            screenshotPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    screenshot: to(e.screenshot),
                                                    widthPixels: e.widthPixels,
                                                    heightPixels: e.heightPixels
                                                }
                                            }(e.screenshotPost),
                                            influencerVideoPost: function(e) {
                                                if (void 0 !== e) return null === e ? null : {
                                                    video: to(e.video),
                                                    durationSeconds: e.durationSeconds,
                                                    trim: tl(e.trim)
                                                }
                                            }(e.influencerVideoPost)
                                        }
                                    }(e.postsCreatePostRequest)
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    var t;
                                    return null == e ? e : {
                                        post: (0, e9.u)(e, "post") ? null == (t = e.post) ? t : {
                                            operationId: (0, e9.u)(t, "operationId") ? t.operationId : void 0
                                        } : void 0,
                                        uploads: (0, e9.u)(e, "uploads") ? null === e.uploads ? null : e.uploads.map(tg) : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsCreatePost = function() {
                return tn(this, arguments, void 0, function(e, t) {
                    return void 0 === e && (e = {}), ti(this, function(n) {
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
                return tn(this, void 0, void 0, function() {
                    var n, i, a;
                    return ti(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if (null === e.operationId || void 0 === e.operationId) throw new e9.w("operationId", "Required parameter requestParameters.operationId was null or undefined when calling postsGetPostOperationStatus.");
                                return n = {}, i = {}, [4, this.request({
                                    path: "/v1/operations/{operationId}".replace("{".concat("operationId", "}"), encodeURIComponent(String(e.operationId))),
                                    schemaPath: "/v1/operations/{operationId}",
                                    method: "GET",
                                    headers: i,
                                    query: n
                                }, t)];
                            case 1:
                                return a = r.sent(), [2, new e9.H(a, function(e) {
                                    return null == e ? e : {
                                        path: (0, e9.u)(e, "path") ? e.path : void 0,
                                        done: (0, e9.u)(e, "done") ? e.done : void 0
                                    }
                                })]
                        }
                    })
                })
            }, t.prototype.postsGetPostOperationStatus = function(e, t) {
                return tn(this, void 0, void 0, function() {
                    return ti(this, function(n) {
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
        }(e9._),
        tz = e9._;

    function tV() {
        return null !== tz && tz.apply(this, arguments) || this
    }
    tt(tV, tz), tV.prototype.testSeedCreatePostAssetRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedCreatePostAsset = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedCreatePostAssetRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedInspectPostRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedInspectPost = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedInspectPostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedListUserMomentsRaw = function(e) {
        return tn(this, void 0, void 0, function() {
            var t, n, i;
            return ti(this, function(a) {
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
                        return i = a.sent(), [2, new e9.V(i)]
                }
            })
        })
    }, tV.prototype.testSeedListUserMoments = function(e) {
        return tn(this, void 0, void 0, function() {
            return ti(this, function(t) {
                switch (t.label) {
                    case 0:
                        return [4, this.testSeedListUserMomentsRaw(e)];
                    case 1:
                        return t.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedMomentToPostRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedMomentToPost = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedMomentToPostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedSeedBatchRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedSeedBatch = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedSeedBatchRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedSeedMomentRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedSeedMoment = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedSeedMomentRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    }, tV.prototype.testSeedWirePostRaw = function(e, t) {
        return tn(this, void 0, void 0, function() {
            var n, i, a;
            return ti(this, function(r) {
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
                        return a = r.sent(), [2, new e9.V(a)]
                }
            })
        })
    }, tV.prototype.testSeedWirePost = function() {
        return tn(this, arguments, void 0, function(e, t) {
            return void 0 === e && (e = {}), ti(this, function(n) {
                switch (n.label) {
                    case 0:
                        return [4, this.testSeedWirePostRaw(e, t)];
                    case 1:
                        return n.sent(), [2]
                }
            })
        })
    };
    var tF = e.i(272593);
    let tG = (0, tF.f)("content-captures-api", "bedev2"),
        tB = new t_(tG),
        tK = new tD(tG),
        tH = new tq(tG),
        tW = Object.assign(tB, {
            momentsGetUsersMoments: e => tK.momentsGetUsersMoments(e),
            momentsDeleteMoment: e => tK.momentsDeleteMoment(e),
            momentsDeleteMomentByFeedItem: e => tK.momentsDeleteMomentByFeedItem(e),
            postsCreatePost: e => tH.postsCreatePost(e),
            postsCompletePost: e => tH.postsCompletePost(e)
        });
    var tX = e.i(773057),
        tY = e.i(227987),
        tJ = e.i(889311),
        tZ = e.i(215955),
        tQ = ((t = {}).ListMoments = "listMoments", t.FetchNextPage = "fetchNextPage", t.UploadVideo = "uploadVideo", t.ValidateVideo = "validateVideo", t.PersistLocalVideo = "persistLocalVideo", t.PublishMoment = "publishMoment", t.DeleteMoment = "deleteMoment", t.ResolveExperience = "resolveExperience", t.LoadLocalVideoMedia = "loadLocalVideoMedia", t.EnrichExperienceNames = "enrichExperienceNames", t.CopyShareLink = "copyShareLink", t.ListViolations = "listViolations", t);
    let t$ = (e, t) => {
            let n;
            return null != t.momentId && (e.momentId = t.momentId), null != t.feedItemId && (e.feedItemId = t.feedItemId), null != t.draftId && (e.draftId = t.draftId), null != t.experienceId && (e.experienceId = String(t.experienceId)), null != t.placeId && (e.placeId = String(t.placeId)), null != t.fileCount && (e.fileCount = String(t.fileCount)), null != t.fileSize && (e.fileSize = String(t.fileSize)), null != t.fileType && t.fileType.length > 0 && (e.fileType = t.fileType), null != t.locale && t.locale.length > 0 && (e.locale = t.locale), null != t.inputValue && t.inputValue.length > 0 && (e.inputValue = (n = t.inputValue).length <= 200 ? n : n.slice(0, 200)), null != t.idType && (e.idType = t.idType), null != t.matchedId && (e.matchedId = String(t.matchedId)), null != t.isAmbiguousId && (e.isAmbiguousId = String(t.isAmbiguousId)), null != t.userId && (e.userId = String(t.userId)), null != t.pageCount && (e.pageCount = String(t.pageCount)), null != t.momentCount && (e.momentCount = String(t.momentCount)), null != t.persistedVideoCount && (e.persistedVideoCount = String(t.persistedVideoCount)), null != t.isLocalMoment && (e.isLocalMoment = String(t.isLocalMoment)), null != t.universeIdCount && (e.universeIdCount = String(t.universeIdCount)), e
        },
        t0 = async (e, t) => {
            var n;
            let i = await (0, tY.f)(e),
                a = e instanceof Error ? e.message : "string" == typeof e ? e : "Unknown error";
            return i ? {
                reason: null != (n = null != t ? t : i.message) ? n : a,
                httpStatus: i.status,
                errorCode: i.code
            } : {
                reason: null != t ? t : a
            }
        }, t1 = function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return {
                eventName: tJ.f.MomentsCreationsError,
                parameters: t$({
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
        }, t2 = async function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                i = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : tZ.f,
                a = await t0(t, n.reason);
            i.logErrorEvent(t1(e, a, n))
        }, t4 = function(e, t) {
            let n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                i = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : tZ.f;
            t2(e, t, n, i)
        }, t5 = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: tJ.f.MomentsCreationsAttempt,
                parameters: t$({
                    operation: e
                }, t)
            }
        }, t8 = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            return {
                eventName: tJ.f.MomentsCreationsSuccess,
                parameters: t$({
                    operation: e
                }, t)
            }
        }, t3 = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : tZ.f;
            n.logClickEvent(t5(e, t))
        }, t7 = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : tZ.f;
            n.logImpressionEvent(t8(e, t))
        };
    var t6 = e.i(773595);
    let t9 = t6.W,
        ne = new Set(t9),
        nt = e => {
            let t = e === f.v.SimplifiedChineseJV ? f.v.SimplifiedChinese : e;
            return null != t && ne.has(t) ? t : f.v.English
        },
        nn = e => null != e ? (0, f.t)(e) : "-",
        ni = {
            active: eM,
            captionedassetmoment: eM,
            live: eM,
            moderated: eP,
            pending: eE,
            published: eM
        },
        na = new Date(0).toISOString(),
        nr = function(e) {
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
                    if (!e) return eM;
                    let t = ni[e.toLowerCase()];
                    if (t) return t;
                    let n = e.toLowerCase();
                    return n.includes("pending") ? eE : (n.includes("active") || n.includes("publish") || n.includes("live"), eM)
                })(e.type);
            if (h === eM && (null == f || null == (o = f.partnerUploadType) ? void 0 : o.toLowerCase()) !== "influencer") return null;
            let v = null == (s = e.primaryCta) || null == (l = s.experienceCta) ? void 0 : l.experienceId,
                x = (e => {
                    if (null != e && "" !== e) return t6.D.get(e.toLowerCase())
                })(null == f ? void 0 : f.videoContentLanguage);
            return {
                momentId: d,
                feedItemId: c,
                assetId: null == f ? void 0 : f.assetId,
                description: null != (a = null == f ? void 0 : f.caption) ? a : "",
                experienceName: "",
                modifiedAt: na,
                status: h,
                universeId: v,
                ...null != x ? {
                    locale: x
                } : {}
            }
        },
        no = function(e) {
            var t;
            let n = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return (null != (t = e.items) ? t : []).map(e => nr(e, n)).filter(e => null != e)
        },
        nl = async (e, t) => tW.momentsGetUsersMoments({
            targetUserId: e,
            paginationContext: null == t ? void 0 : t.paginationContext,
            count: 25
        }), ns = async e => {
            let t = [...new Set(e.map(e => e.universeId).filter(e => null != e && e > 0))];
            if (0 === t.length) return e;
            try {
                t3(tQ.EnrichExperienceNames, {
                    universeIdCount: t.length
                });
                let {
                    data: n = []
                } = await tX.f.getUniversesDetails(t), i = new Map(n.filter(e => null != e.id && "string" == typeof e.name && e.name.length > 0).map(e => [e.id, e.name])), a = e.map(e => {
                    var t;
                    let n = null != e.universeId && null != (t = i.get(e.universeId)) ? t : "";
                    return n === e.experienceName ? e : {
                        ...e,
                        experienceName: n
                    }
                });
                return t7(tQ.EnrichExperienceNames, {
                    universeIdCount: t.length
                }), a
            } catch (n) {
                return t4(tQ.EnrichExperienceNames, n, {
                    universeIdCount: t.length
                }), e
            }
        }, nu = async function(e, t) {
            var n, i;
            let a = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                r = (null == t ? void 0 : t.paginationContext) != null ? tQ.FetchNextPage : tQ.ListMoments;
            t3(r, {
                userId: e
            });
            let o = await nl(e, t),
                l = no(o, a),
                s = await ns(l);
            return t7(r, {
                userId: e,
                pageCount: null != (n = null == t ? void 0 : t.pageNumber) ? n : 1,
                momentCount: s.length
            }), {
                moments: s,
                paginationContext: null != (i = o.paginationContext) ? i : void 0
            }
        }, nd = async e => {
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
                status: ek,
                ...null != a ? {
                    locale: a
                } : {}
            }
        };
    async function nc(e) {
        let {
            feedItemId: t,
            momentId: n,
            useFeedItemId: i = !1
        } = e;
        if (i) {
            if (null == t || "" === t) throw Error("Moment feed item id is required before deleting");
            await tW.momentsDeleteMomentByFeedItem({
                feedItemId: t
            });
            return
        }
        if (null == n || "" === n) throw Error("Moment id is required before deleting");
        await tW.momentsDeleteMoment({
            momentId: n
        })
    }
    var nm = e.i(805290),
        np = function(e, t) {
            return (np = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var n in t) Object.prototype.hasOwnProperty.call(t, n) && (e[n] = t[n])
            })(e, t)
        },
        nf = function() {
            return (nf = Object.assign || function(e) {
                for (var t, n = 1, i = arguments.length; n < i; n++)
                    for (var a in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, a) && (e[a] = t[a]);
                return e
            }).apply(this, arguments)
        };

    function nh(e, t, n, i) {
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

    function nv(e, t) {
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

    function nx(e) {
        return e
    }
    "function" == typeof SuppressedError && SuppressedError;

    function ny(e) {
        var t;
        return null == (t = e) ? t : {
            uid: t.uid,
            create_time: new Date(t.create_time),
            update_time: new Date(t.update_time),
            name: t.name,
            state: t.state,
            abuse_type_keys: t.abuse_type_keys,
            decision_time: (0, e9.u)(t, "decision_time") ? new Date(t.decision_time) : void 0,
            message: t.message
        }
    }

    function ng(e) {
        var t, n, i;
        return null == (t = e) ? t : {
            uid: t.uid,
            create_time: new Date(t.create_time),
            update_time: new Date(t.update_time),
            name: t.name,
            user: t.user,
            content: (0, e9.u)(t, "content") ? function(e) {
                var t, n, i, a, r, o;
                if (null == e) return e;
                switch (e.content_type) {
                    case "CONTENT_TYPE_ASSET":
                        return nf(nf({}, null == (t = e) ? t : {
                            content_type: t.content_type,
                            asset_id: t.asset_id,
                            name: t.name,
                            display_name: (0, e9.u)(t, "display_name") ? t.display_name : void 0,
                            description: (0, e9.u)(t, "description") ? t.description : void 0,
                            asset_type: t.asset_type
                        }), {
                            content_type: "CONTENT_TYPE_ASSET"
                        });
                    case "CONTENT_TYPE_AVATAR":
                        return nf(nf({}, null == (n = e) ? n : {
                            content_type: n.content_type
                        }), {
                            content_type: "CONTENT_TYPE_AVATAR"
                        });
                    case "CONTENT_TYPE_BUNDLE":
                        return nf(nf({}, null == (i = e) ? i : {
                            content_type: i.content_type,
                            bundle_id: i.bundle_id,
                            name: i.name,
                            display_name: (0, e9.u)(i, "display_name") ? i.display_name : void 0,
                            description: (0, e9.u)(i, "description") ? i.description : void 0,
                            bundle_type: i.bundle_type
                        }), {
                            content_type: "CONTENT_TYPE_BUNDLE"
                        });
                    case "CONTENT_TYPE_CHAT":
                        return nf(nf({}, null == (a = e) ? a : {
                            content_type: a.content_type,
                            chatlines: a.chatlines,
                            review_time: a.review_time,
                            is_in_app_chat: a.is_in_app_chat,
                            experience_name: (0, e9.u)(a, "experience_name") ? a.experience_name : void 0,
                            username: a.username
                        }), {
                            content_type: "CONTENT_TYPE_CHAT"
                        });
                    case "CONTENT_TYPE_LOOK":
                        return nf(nf({}, null == (r = e) ? r : {
                            content_type: r.content_type,
                            id: r.id,
                            name: (0, e9.u)(r, "name") ? r.name : void 0,
                            description: (0, e9.u)(r, "description") ? r.description : void 0
                        }), {
                            content_type: "CONTENT_TYPE_LOOK"
                        });
                    case "CONTENT_TYPE_USER_PROFILE":
                        return nf(nf({}, null == (o = e) ? o : {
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
            appeals: t.appeals.map(ny),
            allowed_appeal_types: t.allowed_appeal_types.map(nx),
            evidence: (0, e9.u)(t, "evidence") ? null == (n = t.evidence) ? n : {
                type: n.type,
                elements: (0, e9.u)(n, "elements") ? n.elements : void 0,
                elementsObj: (0, e9.u)(n, "elementsObj") ? n.elementsObj : void 0,
                display_meta: null == (i = n.display_meta) ? i : {
                    lowercase_key: (0, e9.u)(i, "lowercase_key") ? i.lowercase_key : void 0,
                    capitalized_key: (0, e9.u)(i, "capitalized_key") ? i.capitalized_key : void 0,
                    icon: (0, e9.u)(i, "icon") ? i.icon : void 0
                }
            } : void 0,
            user_note: (0, e9.u)(t, "user_note") ? t.user_note : void 0
        }
    }
    var nb = function(e) {
        function t() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function n() {
                this.constructor = e
            }
            np(e, t), e.prototype = null === t ? Object.create(t) : (n.prototype = t.prototype, new n)
        }(t, e), t.prototype.listViolationsRaw = function(e, t) {
            return nh(this, void 0, void 0, function() {
                var n, i, a;
                return nv(this, function(r) {
                    switch (r.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new e9.w("userId", "Required parameter requestParameters.userId was null or undefined when calling listViolations.");
                            return n = {}, void 0 !== e.pageSize && (n.page_size = e.pageSize), void 0 !== e.pageToken && (n.page_token = e.pageToken), i = {}, [4, this.request({
                                path: "/v1/users/{user_id}/violations".replace("{".concat("user_id", "}"), encodeURIComponent(String(e.userId))),
                                schemaPath: "/v1/users/{user_id}/violations",
                                method: "GET",
                                headers: i,
                                query: n
                            }, t)];
                        case 1:
                            return a = r.sent(), [2, new e9.H(a, function(e) {
                                return null == e ? e : {
                                    violations: e.violations.map(ng),
                                    next_page_token: (0, e9.u)(e, "next_page_token") ? e.next_page_token : void 0
                                }
                            })]
                    }
                })
            })
        }, t.prototype.listViolations = function(e, t) {
            return nh(this, void 0, void 0, function() {
                return nv(this, function(n) {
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
    }(e9._);
    let nI = new class {
            listViolationsRaw(e) {
                return this.violationsApi.listViolationsRaw(e)
            }
            constructor() {
                (0, nm._)(this, "violationsApi", void 0), this.violationsApi = new nb((0, tF.f)("moderation-appeal-service", "bedev2"))
            }
        },
        nw = e => "object" == typeof e && null !== e && !Array.isArray(e),
        nC = function(e) {
            for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), i = 1; i < t; i++) n[i - 1] = arguments[i];
            for (let t of n) {
                let n = e[t];
                if ("string" == typeof n && "" !== n) return n
            }
        },
        nT = function(e) {
            for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), i = 1; i < t; i++) n[i - 1] = arguments[i];
            for (let t of n) {
                let n = e[t];
                if (nw(n)) return n
            }
        },
        nj = e => {
            var t;
            if (!nw(e)) return !1;
            let n = null != (t = nT(e, "evidence")) ? t : {},
                i = nT(n, "display_meta", "displayMeta");
            return null != i && ("Label.Type.Post" === nC(i, "capitalized_key", "capitalizedKey") || "Label.TypeLower.Post" === nC(i, "lowercase_key", "lowercaseKey"))
        },
        nS = e => {
            var t, n;
            if (!nw(e)) return null;
            let i = nC(e, "uid");
            if (null == i) return null;
            let a = null != (t = (e => {
                    let t = nC(e, "create_time", "createTime");
                    if (null == t) return;
                    let n = new Date(t).getTime();
                    return Number.isNaN(n) ? void 0 : new Date(n).toISOString()
                })(e)) ? t : (e => {
                    var t;
                    let n = null == (t = nT(e, "evidence")) ? void 0 : t.elements;
                    if (Array.isArray(n)) {
                        for (let e of n)
                            if (nw(e) && "Label.UploadTime" === e.labelKey && "number" == typeof e.unix && Number.isFinite(e.unix) && e.unix > 0) return new Date(1e3 * e.unix).toISOString()
                    }
                })(e),
                r = (e => {
                    var t, n, i;
                    let a = null == (t = nT(e, "evidence")) ? void 0 : t.elements;
                    if (Array.isArray(a)) {
                        for (let e of a)
                            if (nw(e) && "Label.MomentDescription" === e.labelKey) {
                                let t = null != (n = null == (i = nC(e, "text")) ? void 0 : i.trim()) ? n : "";
                                return t.length > 0 ? t : void 0
                            }
                    }
                })(e);
            return {
                uid: i,
                abuseTypeLabelKeys: Object.values(null != (n = nT(e, "abuse_type_keys", "abuseTypeKeys")) ? n : {}).filter(e => "string" == typeof e && "" !== e),
                ...null != a ? {
                    uploadedAt: a
                } : {},
                ...null != r ? {
                    description: r
                } : {}
            }
        },
        nM = async e => {
            let t, n = [];
            for (let i = 0; i < 20; i += 1) {
                let i = await nI.listViolationsRaw({
                        userId: String(e),
                        pageSize: 10,
                        pageToken: t
                    }),
                    a = await i.raw.json();
                if (!nw(a)) break;
                for (let e of Array.isArray(a.violations) ? a.violations : []) {
                    if (!nj(e)) continue;
                    let t = nS(e);
                    null != t && n.push(t)
                }
                if (null == (t = nC(a, "next_page_token", "nextPageToken"))) break
            }
            return n
        };
    var nE = e.i(11682);
    async function nk(e) {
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
    let nP = "influencerVideo";
    async function nA(e) {
        let t = nE.md5.create();
        for (let n = 0; n < e.size; n += 5242880) {
            let i = Math.min(n + 5242880, e.size);
            t.update(await e.slice(n, i).arrayBuffer())
        }
        return t.hex()
    }
    async function nL(e, t) {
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
    async function nN(e) {
        var t, n, i, a, r, o;
        let {
            moment: l,
            file: s,
            displayName: u,
            uiLocale: d,
            sendVideoContentLanguage: c = !0
        } = e, m = await nk(s), p = await nA(s), f = {
            caption: l.description,
            ...c ? {
                contentLanguage: (null != (o = l.locale) ? o : nt(d)).toLowerCase()
            } : {},
            primaryCta: {
                experience: {
                    universeId: l.experienceId,
                    placeId: l.rootPlaceId
                }
            }
        }, h = await tW.postsCreatePost({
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
        let x = null != (t = null == (a = h.uploads) ? void 0 : a.find(e => e.role === nP)) ? t : null == (r = h.uploads) ? void 0 : r[0];
        if (!(null == x ? void 0 : x.operationId)) throw Error("Create post response is missing the video upload target");
        let y = null != (n = x.uploadUrls) ? n : [];
        if (0 === y.length) throw Error("Create post response did not return any upload URLs");
        let g = await nL(y, s);
        return await tW.postsCompletePost({
            postsCompletePostRequest: {
                uploads: [{
                    role: nP,
                    operationId: x.operationId,
                    parts: g
                }]
            }
        }), {
            operationId: v
        }
    }
    async function nR(e) {
        if (!e.moment.experienceId) throw Error("Moment experience is required before publishing");
        if (0 === e.file.size) throw Error("Moment video file must not be empty");
        return nN(e)
    }
    var nU = e9;
    let nO = "/v2/get-or-create-static";
    class n_ extends nU._ {
        async createStaticLink(e) {
            let t;
            if ("" === e.feedItemId) throw Error("Moment feed item id is required before creating a share link");
            let n = await this.request({
                    method: "POST",
                    path: nO,
                    schemaPath: nO,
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
                i = await new nU.H(n).value();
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
    let nD = new n_((0, tF.f)("deeplinks", "bedev2")),
        nq = () => {
            let {
                ready: e,
                value: t
            } = (0, p.f)(w.h);
            return e && null != t && t
        },
        nz = () => {
            let {
                ready: e,
                value: t
            } = (0, p.f)(w.M);
            return e && null != t && t
        },
        nV = e => {
            var t, n;
            return e.status === ek ? e.draftId : null != (t = null != (n = e.feedItemId) ? n : e.momentId) ? t : ""
        },
        nF = e => ["momentsCreations", e],
        nG = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
            return [...nF(e), t]
        },
        nB = () => {
            let {
                ready: e,
                value: t
            } = (0, p.f)(w.q);
            return e && null != t && t
        },
        nK = () => {
            let e, t, n, [{
                    momentStatus: i
                }, a] = (0, en.f)(["momentStatus"]),
                r = (0, e5.d)(),
                {
                    user: o
                } = (0, G.f)(),
                s = nB() ? eL : eA;
            return {
                statusTab: (t = "moderated" === (e = null == i ? void 0 : Array.isArray(i) ? i[0] : i) ? eP : e, (n = s.find(e => e === t)) || ek),
                statusTabs: s,
                setStatusTab: (0, l.useCallback)(e => {
                    a({
                        momentStatus: e
                    }), e === eM && r.invalidateQueries({
                        queryKey: nF(null == o ? void 0 : o.id)
                    })
                }, [r, a, null == o ? void 0 : o.id])
            }
        },
        nH = async (e, t, n, i) => {
            let a = {
                draftId: t,
                fileSize: n.size,
                fileType: n.type
            };
            t3(tQ.PersistLocalVideo, a);
            try {
                let r, o, {
                    evictedMediaDraftIds: l
                } = await eB(e, t, n, (r = e1(window.localStorage.getItem(ej(e))), o = new Set(i.map(e => e.draftId)), [...i, ...r.filter(e => !o.has(e.draftId))]));
                return t7(tQ.PersistLocalVideo, a), {
                    hasLocalVideo: !0,
                    storageEvictedMediaDraftIds: l
                }
            } catch (e) {
                return t4(tQ.PersistLocalVideo, e, {
                    draftId: t,
                    fileSize: n.size,
                    fileType: n.type
                }), {
                    hasLocalVideo: !1,
                    storageEvictedMediaDraftIds: []
                }
            }
        };
    var nW = e.i(137785);
    let nX = (0, f.K)(e => {
        let {
            experience: t,
            hideTitle: n = !1,
            onChangeExperience: i
        } = e, {
            translate: a
        } = (0, f.A)();
        return (0, o.jsxs)("div", {
            className: "flex flex-col gap-y-xsmall width-full",
            children: [n ? null : (0, o.jsxs)("div", {
                className: "flex flex-row items-center justify-between",
                children: [(0, o.jsx)("span", {
                    className: "text-body-small content-muted",
                    children: a("CreateMomentModal.Preview.Title")
                }), i && (0, o.jsx)(eb.f, {
                    variant: "Link",
                    size: "Small",
                    onClick: i,
                    children: a("Action.EEChange")
                })]
            }), (0, o.jsx)("div", {
                className: "padding-medium radius-medium bg-surface-200 width-full",
                children: (0, o.jsx)(nW.f, {
                    disableLink: !0,
                    target: t,
                    targetType: "Experience",
                    variant: "medium"
                })
            })]
        })
    }, [ei.f.Creations]);
    var nY = e.i(151841),
        nJ = e.i(392782);
    let nZ = "UniverseId",
        nQ = "PlaceId",
        n$ = "UniverseOrPlaceId",
        n0 = /(?:https?:\/\/)?create\.roblox\.com\/dashboard\/creations\/experiences\/(\d+)/,
        n1 = /(?:https?:\/\/)?(?:www\.)?roblox\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
        n2 = /^(\d+)$/,
        n4 = [{
            regex: /(?:https?:\/\/)?create\.sitetest\d\.robloxlabs\.com\/dashboard\/creations\/experiences\/(\d+)/,
            idType: nZ
        }, {
            regex: /(?:https?:\/\/)?(?:www\.)?sitetest\d\.robloxlabs\.com(?:\/[A-Za-z]{2}(?:-[A-Za-z0-9]{2,3})?)?\/games\/(\d+)/,
            idType: nQ
        }],
        n5 = async e => {
            var t;
            return null == (t = (await nJ.f.multigetPlaceDetails([e]))[0]) ? void 0 : t.universeId
        }, n8 = async e => {
            var t;
            return null == (t = (await nJ.f.getDetails([e])).data) ? void 0 : t.find(t => t.id === e)
        }, n3 = (0, f.K)(e => {
            let {
                onExperienceResolved: t,
                isDisabled: n = !1
            } = e, {
                translate: i
            } = (0, f.A)(), {
                ready: a,
                value: r
            } = (0, p.f)(w.G), [s, u] = (0, l.useState)(""), [d, c] = (0, l.useState)(!1), [m, h] = (0, l.useState)(), v = (0, l.useMemo)(() => [{
                regex: n0,
                idType: nZ
            }, {
                regex: n1,
                idType: nQ
            }, ...a && null != r && r ? n4 : [], {
                regex: n2,
                idType: n$
            }], [r, a]), x = (0, l.useMemo)(() => s.trim().length > 0 && v.some(e => {
                let {
                    regex: t
                } = e;
                return t.test(s.trim())
            }), [v, s]), y = (0, l.useCallback)(async () => {
                var e, n, a, r;
                let o, l = s.trim(),
                    d = v.find(e => {
                        let {
                            regex: t
                        } = e;
                        return t.test(l)
                    });
                if (!d) return;
                let m = Number(null == (e = d.regex.exec(l)) ? void 0 : e[1]);
                if (!Number.isSafeInteger(m) || m <= 0) return void h(i("Error.ExperienceNotFound"));
                let p = {
                    inputValue: l,
                    idType: d.idType,
                    matchedId: m
                };
                c(!0), h(void 0), t3(tQ.ResolveExperience, p);
                try {
                    let e, l;
                    if (d.idType === nQ) {
                        if (!(o = await n5(m))) {
                            t4(tQ.ResolveExperience, "Experience not found", {
                                ...p,
                                placeId: m,
                                reason: "ExperienceNotFound"
                            }), h(i("Error.ExperienceNotFound")), c(!1);
                            return
                        }
                        e = await n8(o)
                    } else if (d.idType === n$) {
                        let [t, n] = await Promise.allSettled([n8(m), n5(m)]);
                        if ("rejected" === t.status) throw t.reason;
                        if (t.value) e = t.value, "fulfilled" === n.status && (l = null != n.value && n.value !== m);
                        else {
                            if ("rejected" === n.status) throw n.reason;
                            (o = n.value) && o !== m && (e = await n8(o))
                        }
                    } else e = await n8(m);
                    if (!(null == e ? void 0 : e.id)) {
                        t4(tQ.ResolveExperience, "Experience not found", {
                            ...p,
                            experienceId: null != o ? o : m,
                            placeId: null != o ? m : void 0,
                            reason: "ExperienceNotFound"
                        }), h(i("Error.ExperienceNotFound")), c(!1);
                        return
                    }
                    t({
                        id: e.id,
                        name: null != (n = e.name) ? n : void 0,
                        description: null != (a = e.description) ? a : void 0,
                        rootPlaceId: null != (r = e.rootPlaceId) ? r : void 0
                    }), t7(tQ.ResolveExperience, {
                        ...p,
                        experienceId: e.id,
                        placeId: e.id === o ? m : void 0,
                        isAmbiguousId: l
                    }), u("")
                } catch (e) {
                    t4(tQ.ResolveExperience, e, {
                        ...p,
                        experienceId: null != o ? o : d.idType !== nQ ? m : void 0,
                        placeId: null != o || d.idType === nQ ? m : void 0
                    }), h(i("Error.ExperienceNotFound"))
                } finally {
                    c(!1)
                }
            }, [t, v, i, s]), g = (0, l.useCallback)(e => {
                "Enter" === e.key && x && (y(), e.preventDefault())
            }, [x, y]);
            return (0, o.jsxs)("div", {
                className: "flex flex-row gap-x-medium items-end width-full",
                children: [(0, o.jsx)("div", {
                    className: "grow-1 min-width-0",
                    children: (0, o.jsx)(nY.f, {
                        label: i("CreateMomentModal.ExperienceInput.Label"),
                        placeholder: i("CreateMomentModal.ExperienceInput.Placeholder"),
                        value: s,
                        onChange: e => {
                            u(e.target.value), h(void 0)
                        },
                        onKeyDown: g,
                        hasError: null != m,
                        error: m,
                        isDisabled: n || d,
                        size: "Medium"
                    })
                }), (0, o.jsx)(eb.f, {
                    variant: "Emphasis",
                    size: "Medium",
                    className: m ? "margin-bottom-[22px]" : void 0,
                    isDisabled: !x || d,
                    isLoading: d,
                    onClick: () => {
                        y()
                    },
                    children: i("Action.Add")
                })]
            })
        }, [ei.f.Creations, ei.f.Controls]);
    var n7 = e.i(92578),
        n6 = e.i(296699);
    let n9 = (0, f.K)(e => {
        let {
            value: t,
            onChange: n,
            isDisabled: i = !1
        } = e, {
            translate: a
        } = (0, f.A)(), r = a("CreateMomentModal.LanguageInput.Label"), s = a("CreateMomentModal.LanguageInput.Placeholder"), u = (0, l.useCallback)(e => {
            ne.has(e) && n(e)
        }, [n]);
        return (0, o.jsx)("div", {
            className: "width-full",
            "data-testid": "moments-language-select",
            children: (0, o.jsx)(n7.x, {
                className: "width-full [&_.content-system-alert]:text-caption-medium",
                size: "Medium",
                label: r,
                ariaLabel: r,
                placeholder: s,
                value: t,
                isDisabled: i,
                onValueChange: u,
                children: (0, o.jsx)(n6.k, {
                    children: (0, o.jsx)(n6.T, {
                        children: t9.map(e => (0, o.jsx)(n6.d, {
                            value: e,
                            title: (0, f.t)(e)
                        }, e))
                    })
                })
            })
        })
    }, [ei.f.Creations]);
    var ie = e.i(321211);
    let it = ["mp4", "mov"],
        ii = ["video/mp4", "video/quicktime"];
    var ia = ((n = {}).FileTooBig = "FileTooBig", n.FileWrongType = "FileWrongType", n.DurationExceeded = "DurationExceeded", n.ResolutionExceeded = "ResolutionExceeded", n.MetadataUnavailable = "MetadataUnavailable", n);
    let ir = e => {
            var t, n;
            let i;
            return e.size > 0xc800000 ? "FileTooBig" : null != (i = null == (n = (t = e).name.split(".").pop()) ? void 0 : n.toLowerCase()) && it.some(e => e === i) && ("" === t.type || ii.includes(t.type)) ? null : "FileWrongType"
        },
        io = async e => {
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
        }, il = async e => {
            let t = [],
                n = [];
            for (let i of e) {
                let e = ir(i);
                if (null != e) {
                    n.push({
                        file: i,
                        reason: e
                    });
                    continue
                }
                let a = await io(i);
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
        }, is = it.map(e => e.toUpperCase()).join("/"), iu = (0, f.K)(e => {
            let {
                hasSelectedExperience: t,
                hasSelectedLanguage: n,
                selectedFiles: i,
                isUploading: a = !1,
                onFilesChange: r,
                onValidationErrorsChange: s
            } = e, {
                translate: u
            } = (0, f.A)(), [d, c] = (0, l.useState)(!1), m = u("CreateMomentModal.DropTarget.UploadButton"), p = u("CreateMomentModal.DropTarget.NoExperienceAddedText"), h = u("CreateMomentModal.DropTarget.ExperienceAddedText"), [v, x] = (0, l.useState)(!1), y = t && n, g = t ? h : p, b = (0, l.useRef)(r), I = (0, l.useRef)(s), w = (0, l.useRef)(u);
            b.current = r, I.current = s, w.current = u;
            let C = (0, l.useCallback)(async e => {
                    var t, n, i, r;
                    if (x(!1), !y || a || d) return;
                    let o = Array.from(null != e ? e : []);
                    if (0 !== o.length) {
                        null == (t = I.current) || t.call(I, []), c(!0);
                        try {
                            let {
                                validFiles: e,
                                errors: t
                            } = await il(o);
                            if (t.length > 0) {
                                for (let {
                                        file: e,
                                        reason: n
                                    }
                                    of t) t4(tQ.ValidateVideo, n, {
                                    fileSize: e.size,
                                    fileType: e.type,
                                    reason: n
                                });
                                null == (n = I.current) || n.call(I, (i = w.current, r = t.map(e => {
                                    let {
                                        reason: t
                                    } = e;
                                    return t
                                }), [...new Set(r)].map(e => ((e, t) => {
                                    switch (t) {
                                        case ia.FileTooBig:
                                            return e("CreateMomentModal.Error.FileTooBigMegabytes", {
                                                maxFileSizeMB: new Intl.NumberFormat().format(200)
                                            });
                                        case ia.FileWrongType:
                                            return e("CreateMomentModal.Error.FileWrongType", {
                                                formats: is
                                            });
                                        case ia.DurationExceeded:
                                            return e("CreateMomentModal.Error.DurationExceeded", {
                                                maxDurationMinutes: String(3)
                                            });
                                        case ia.ResolutionExceeded:
                                            return e("CreateMomentModal.Error.ResolutionExceeded", {
                                                maxWidth: String(4096),
                                                maxHeight: String(2160)
                                            });
                                        case ia.MetadataUnavailable:
                                            return e("CreateMomentModal.Error.MetadataUnavailable");
                                        default:
                                            throw Error("Unhandled Moments video reject reason: ".concat(String(t)))
                                    }
                                })(i, e))))
                            }
                            e.length > 0 && b.current(e)
                        } finally {
                            c(!1)
                        }
                    }
                }, [y, a, d]),
                T = (0, l.useCallback)(() => {
                    !y || a || d || x(!0)
                }, [y, a, d]),
                j = (0, l.useCallback)(() => {
                    x(!1)
                }, []),
                S = !y || a || d;
            return (0, o.jsx)("div", {
                className: "flex flex-col gap-y-small width-full",
                children: (0, o.jsx)(ie.f, {
                    accept: "video/mp4,video/quicktime,.mp4,.mov",
                    multiple: !0,
                    size: 0xc800000,
                    onChange: C,
                    onDragActiveHandler: T,
                    onDragLeaveHandler: j,
                    className: "width-full",
                    children: (e, t, n, r, l) => (0, o.jsxs)("div", {
                        role: "presentation",
                        onKeyDown: t,
                        onDrop: n,
                        onDragOver: r,
                        onDragLeave: l,
                        className: "flex flex-col items-center justify-center gap-y-small padding-xlarge radius-medium stroke-standard width-full min-height-250 ".concat(v ? "bg-shift-200" : "bg-surface-100"),
                        children: [(0, o.jsx)(eb.f, {
                            variant: "Standard",
                            size: "Medium",
                            type: "button",
                            icon: a || d ? void 0 : "icon-regular-arrow-up-from-line",
                            isDisabled: S,
                            onClick: e,
                            children: a || d ? (0, o.jsxs)("span", {
                                className: "inline-flex items-center gap-xsmall",
                                children: [(0, o.jsx)(Q.f, {
                                    ariaLabel: m,
                                    size: "Small",
                                    variant: "Indeterminate"
                                }), m]
                            }) : m
                        }), (0, o.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: g
                        }), i.map(e => (0, o.jsx)("span", {
                            className: "text-body-small content-muted text-align-x-center",
                            children: e.name
                        }, "".concat(e.name, "-").concat(e.lastModified)))]
                    })
                })
            })
        }, [ei.f.Creations]), id = (0, f.K)(e => {
            let {
                open: t,
                onOpenChange: n,
                onMomentUploaded: i
            } = e, {
                addMoments: a
            } = e4(), {
                setStatusTab: r
            } = nK(), s = nz(), {
                translate: u
            } = (0, f.A)(), {
                locale: d
            } = (0, f.z)(), c = nt(d), [m, p] = (0, l.useState)(), [h, v] = (0, l.useState)(), x = null != h ? h : c, [y, g] = (0, l.useState)([]), [b, I] = (0, l.useState)([]), w = (0, l.useRef)(0), {
                uploadVideos: C,
                isUploading: T
            } = (() => {
                let {
                    user: e
                } = (0, G.f)(), [t, n] = (0, l.useState)(!1), [i, a] = (0, l.useState)(0);
                return {
                    uploadVideo: (0, l.useCallback)(async t => {
                        let {
                            experience: i,
                            locale: r,
                            file: o
                        } = t, l = null == e ? void 0 : e.id;
                        if (null == l) throw Error("Cannot upload Moments video without a signed-in user");
                        n(!0), a(0);
                        try {
                            var s;
                            let e = await nd({
                                    experienceId: i.id,
                                    experienceName: null != (s = i.name) ? s : "",
                                    rootPlaceId: i.rootPlaceId,
                                    ...null != r ? {
                                        locale: r
                                    } : {},
                                    file: o,
                                    onProgress: a
                                }),
                                {
                                    hasLocalVideo: t
                                } = await nH(l, e.draftId, o, []);
                            return {
                                ...e,
                                hasLocalVideo: t
                            }
                        } finally {
                            n(!1), a(0)
                        }
                    }, [null == e ? void 0 : e.id]),
                    uploadVideos: (0, l.useCallback)(async t => {
                        let {
                            experience: i,
                            locale: r,
                            files: o
                        } = t, l = null == e ? void 0 : e.id;
                        if (null == l) throw Error("Cannot upload Moments video without a signed-in user");
                        if (0 === o.length) return {
                            moments: [],
                            storageEvictedMediaDraftIds: []
                        };
                        n(!0), a(0);
                        try {
                            let e = [],
                                t = [];
                            for (let n of o) {
                                var s;
                                let o = await nd({
                                        experienceId: i.id,
                                        experienceName: null != (s = i.name) ? s : "",
                                        rootPlaceId: i.rootPlaceId,
                                        ...null != r ? {
                                            locale: r
                                        } : {},
                                        file: n,
                                        onProgress: a
                                    }),
                                    {
                                        hasLocalVideo: u,
                                        storageEvictedMediaDraftIds: d
                                    } = await nH(l, o.draftId, n, e);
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
                            n(!1), a(0)
                        }
                    }, [null == e ? void 0 : e.id]),
                    isUploading: t,
                    uploadProgress: i
                }
            })(), j = (0, l.useCallback)(() => {
                p(void 0), v(void 0), g([]), I([])
            }, []), S = (0, l.useCallback)(() => {
                n(!1), j()
            }, [n, j]), M = (0, l.useCallback)(e => {
                p(e)
            }, []), E = (0, l.useCallback)(e => {
                v(e)
            }, []), k = (0, l.useCallback)(() => {
                w.current += 1, g([]), I([]), p(void 0)
            }, []), P = (0, l.useCallback)(e => {
                !T && (n(e), e || j())
            }, [T, n, j]), A = (0, l.useCallback)(e => {
                I(e)
            }, []), L = (0, l.useCallback)(() => {
                I([])
            }, []), N = (0, l.useCallback)(async e => {
                var t, n, o;
                if (0 === e.length || (null == m ? void 0 : m.id) == null || s && null == x || T) return void g(e);
                let l = w.current + 1;
                w.current = l, g(e), t3(tQ.UploadVideo, {
                    experienceId: m.id,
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
                        storageEvictedMediaDraftIds: o
                    } = await C({
                        experience: m,
                        files: e,
                        ...s ? {
                            locale: x
                        } : {}
                    });
                    if (w.current !== l) return;
                    i ? t.forEach(e => {
                        i(e)
                    }) : a(t, {
                        storageEvictedMediaDraftIds: o
                    }), t7(tQ.UploadVideo, {
                        experienceId: m.id,
                        fileCount: t.length,
                        persistedVideoCount: t.filter(e => e.hasLocalVideo).length,
                        fileSize: e.reduce((e, t) => e + t.size, 0),
                        fileType: null == (n = e[0]) ? void 0 : n.type,
                        ...s ? {
                            locale: x
                        } : {}
                    }), r(ek), S()
                } catch (t) {
                    if (w.current !== l) return;
                    t4(tQ.UploadVideo, t, {
                        experienceId: m.id,
                        fileCount: e.length,
                        fileSize: e.reduce((e, t) => e + t.size, 0),
                        fileType: null == (o = e[0]) ? void 0 : o.type,
                        ...s ? {
                            locale: x
                        } : {}
                    }), g([])
                }
            }, [a, S, s, T, i, m, x, r, C]), R = u("CreateMomentModal.Title"), U = b[0], O = b.length > 1 ? b.slice(1).join(" ") : void 0;
            return (0, o.jsx)(ew.N, {
                open: t,
                onOpenChange: P,
                size: "Large",
                isModal: !0,
                hasCloseAffordance: !0,
                closeLabel: u("Action.Close"),
                children: (0, o.jsx)(ew.d, {
                    className: "flex flex-col min-width-0 width-[min(720px,95vw)] !max-width-[min(720px,95vw)]",
                    children: (0, o.jsxs)(ew.K, {
                        className: "flex flex-col gap-y-medium",
                        children: [(0, o.jsx)(ew.F, {
                            className: "text-heading-small content-emphasis margin-none",
                            children: R
                        }), null != U ? (0, o.jsx)("div", {
                            className: "width-full margin-top-small padding-bottom-small",
                            children: (0, o.jsx)(eI.f, {
                                className: "width-full",
                                variant: "Feedback",
                                severity: "Error",
                                hasCloseAffordance: !0,
                                onDismiss: L,
                                closeLabel: u("Action.Close"),
                                "data-testid": "moments-video-validation-error-banner",
                                children: (0, o.jsxs)("div", {
                                    className: "flex flex-col gap-xsmall",
                                    children: [(0, o.jsx)("span", {
                                        className: "text-label-medium content-emphasis",
                                        children: U
                                    }), null != O ? (0, o.jsx)("span", {
                                        className: "text-body-medium content-default",
                                        children: O
                                    }) : null]
                                })
                            })
                        }) : null, m ? (0, o.jsx)(nX, {
                            experience: m,
                            onChangeExperience: k
                        }) : (0, o.jsx)(n3, {
                            onExperienceResolved: M,
                            isDisabled: T
                        }), s ? (0, o.jsx)(n9, {
                            value: x,
                            onChange: E,
                            isDisabled: T
                        }) : null, (0, o.jsx)(iu, {
                            hasSelectedExperience: (null == m ? void 0 : m.id) != null,
                            hasSelectedLanguage: !s || null != x,
                            selectedFiles: y,
                            isUploading: T,
                            onFilesChange: N,
                            onValidationErrorsChange: A
                        })]
                    })
                })
            })
        }, [ei.f.Creations, ei.f.Controls]);

    function ic() {
        let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
        (0, eC.G)({
            component: id,
            props: e,
            options: {
                mode: "standalone"
            }
        })
    }
    let im = () => ic(),
        ip = () => {
            let {
                translate: e
            } = (0, f.A)();
            return (0, o.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, o.jsx)(eb.f, {
                    variant: "Emphasis",
                    size: "Large",
                    type: "button",
                    onClick: im,
                    children: e("Action.CreateMoments")
                })
            })
        };
    var ih = e.i(345187);
    let iv = e => {
            let {
                tabs: t = eA,
                selected: n,
                onChange: i,
                labels: a,
                groupLabel: r
            } = e;
            return (0, o.jsx)("div", {
                className: "inline-flex wrap items-center gap-small",
                "data-testid": "moments-status-filter-pills",
                role: "radiogroup",
                "aria-label": r,
                children: t.map(e => (0, o.jsx)(ih.f, {
                    "data-testid": "moments-status-pill-".concat(e),
                    isChecked: n === e,
                    size: "Medium",
                    text: a[e],
                    onCheckedChange: t => {
                        t && i(e)
                    }
                }, e))
            })
        },
        ix = () => {
            let {
                translate: e
            } = (0, f.A)(), {
                statusTab: t,
                statusTabs: n,
                setStatusTab: i
            } = nK(), a = (0, l.useMemo)(() => ({
                [eM]: e("MomentsTable.Pills.Active"),
                [ek]: e("MomentsTable.Pills.Draft"),
                [eP]: e("MomentsTable.Pills.Removed")
            }), [e]);
            return (0, o.jsx)("div", {
                className: "flex max-width-full relative max-large:padding-top-[24px]",
                children: (0, o.jsx)(iv, {
                    groupLabel: e("MomentsTable.Header.Status"),
                    tabs: n,
                    labels: a,
                    selected: t,
                    onChange: i
                })
            })
        };
    var iy = e.i(28918),
        ig = e.i(253536),
        ib = e.i(418564);
    let iI = e => {
            var t;
            let {
                data: n
            } = e, {
                translate: i
            } = (0, f.A)(), a = (null == n ? void 0 : n.accessAllowed) === !1;
            if (!a) return null;
            let r = null != (t = null == n ? void 0 : n.daysToUnblock) ? t : 0,
                l = a && -1 === r;
            return (0, o.jsx)(ib.f, {
                alertTitle: l ? i("Heading.PermanentlyCreationBanned") : i("Heading.TemporaryCreationBanned", {
                    days: r.toString()
                }),
                alertDescription: i(l ? "Description.PermanentlyCreationBanned" : "Description.TemporaryCreationBanned"),
                severity: "warning",
                externalLink: ig.P,
                linkLabel: i("Label.MarketplacePolicy"),
                allowCloseDialog: !1
            })
        },
        iw = () => {
            let {
                data: e,
                isPending: t,
                isError: n
            } = (() => {
                let {
                    status: e,
                    user: t
                } = (0, G.f)(), n = "success" === e ? null == t ? void 0 : t.id : void 0;
                return (0, e6.f)({
                    queryKey: ["creations", "creationAccess", n],
                    queryFn: () => iy.f.checkCreationAccess(),
                    enabled: null != n,
                    staleTime: 3e5
                })
            })();
            return t || n && void 0 === e ? null : (0, o.jsx)(iI, {
                data: e
            })
        };
    var iC = e.i(131385);
    let iT = e => {
        var t;
        let {
            showcases: n
        } = e, {
            translate: i
        } = (0, f.A)(), [{
            activeTab: a
        }, r] = (0, en.f)(["activeTab", "filterIndex"]), {
            l1Options: s,
            activeL1Key: u,
            isLoading: d
        } = (0, iC.f)(!0), c = (0, ef.Y)(a), m = (0, ef.Z)(a), p = (0, l.useCallback)(e => {
            e && r({
                activeTab: (0, ef.c)(e),
                filterIndex: 0
            })
        }, [r]), h = (0, l.useCallback)(() => {
            r({
                activeTab: (0, ef.c)(ef.X),
                filterIndex: 0
            })
        }, [r]), v = (0, l.useCallback)(() => {
            r({
                activeTab: (0, ef.c)(ef.w),
                filterIndex: 0
            })
        }, [r]), x = null != (t = null == n ? void 0 : n.isSelected) && t, y = null == n ? void 0 : n.onSelect, g = (0, l.useCallback)(() => {
            x || null == y || y()
        }, [x, y]), b = i("Label.Categories");
        return !d || c || x ? (0, o.jsxs)("fieldset", {
            className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
            "aria-label": b,
            children: [(0, o.jsx)(ih.f, {
                text: i("Label.AllAssetTypes"),
                size: "Medium",
                variant: "Standard",
                isChecked: c,
                onCheckedChange: h
            }), (0, o.jsx)(ih.f, {
                text: i("Label.Avatars"),
                size: "Medium",
                variant: "Standard",
                isChecked: m,
                onCheckedChange: v
            }), s.map(e => {
                var t;
                return (0, o.jsx)(ih.f, {
                    text: (0, ep.s)(e, i),
                    size: "Medium",
                    variant: "Standard",
                    isChecked: e.taxonomyKey === u,
                    onCheckedChange: () => p(e.taxonomyKey)
                }, null != (t = e.taxonomyKey) ? t : e.nameKey)
            }), n && (0, o.jsx)(ih.f, {
                text: n.text,
                size: "Medium",
                variant: "Standard",
                isChecked: x,
                onCheckedChange: g
            })]
        }) : null
    };
    var ij = e.i(348558),
        iS = e.i(100226);
    let iM = e => {
            let {
                submenuItem: t,
                isSelected: n,
                onSelect: i
            } = e, {
                translate: a
            } = (0, f.A)(), r = (0, l.useCallback)(() => {
                n || i(t)
            }, [n, i, t]);
            return (0, o.jsx)(ih.f, {
                text: a(t.nameKey),
                size: "Medium",
                variant: "Standard",
                isChecked: n,
                onCheckedChange: r
            })
        },
        iE = e => {
            let {
                menuState: t,
                onMenuStateChange: n,
                group: i
            } = e, {
                translate: a
            } = (0, f.A)(), {
                menuItem: r,
                submenuItem: s
            } = t, u = (0, l.useCallback)(e => {
                n({
                    menuItem: r,
                    submenuItem: e
                })
            }, [r, n]), d = ((e, t) => {
                let n = C(),
                    i = (0, iS.f)(),
                    a = (0, ij.f)(),
                    {
                        data: r
                    } = (0, e6.f)({
                        queryKey: ["avatar-items-entry-point-asset-types"],
                        queryFn: b.X,
                        staleTime: 3e5
                    });
                return (0, l.useMemo)(() => {
                    var o, l;
                    return null != (o = null == (l = e.menuItem.submenuItems) ? void 0 : l.filter(o => I.f.isMenuItemEnabled(o, t, "Label.AvatarItems" === e.menuItem.nameKey ? null == r ? void 0 : r.has(o.type) : void 0, r, n, i, a))) ? o : []
                }, [e.menuItem.submenuItems, e.menuItem.nameKey, t, r, n, i, a])
            })(t, i), c = eu(I.f.getAssetType(t)), m = d.find(e => e.type === v.f.Showcase), p = (0, l.useMemo)(() => m && {
                text: a(m.nameKey),
                isSelected: s === m,
                onSelect: () => u(m)
            }, [m, s, u, a]);
            return (0, o.jsx)("div", {
                className: "max-width-full max-large:padding-top-[24px]",
                children: c ? (0, o.jsx)(iT, {
                    showcases: p
                }) : (0, o.jsx)("fieldset", {
                    className: "flex wrap items-center gap-small stroke-none margin-none padding-none [min-inline-size:auto]",
                    "aria-label": a(r.nameKey),
                    children: d.map(e => (0, o.jsx)(iM, {
                        submenuItem: e,
                        isSelected: s === e,
                        onSelect: u
                    }, e.type))
                })
            })
        };
    var ik = e.i(482979),
        iP = e.i(437987),
        iA = e.i(962310),
        iL = e.i(943222),
        iN = e.i(239328),
        iR = e.i(823062),
        iU = e.i(198528),
        iO = e.i(638016),
        i_ = e.i(704443),
        iD = e.i(433285),
        iq = e.i(148792),
        iz = e.i(8994),
        iV = e.i(402976),
        iF = e.i(563947),
        iG = e.i(397407),
        iB = e.i(215680),
        iK = e.i(828200),
        iH = e.i(144512),
        iW = e.i(391864),
        iX = e.i(328678),
        iY = e.i(455158),
        iJ = e.i(626890),
        iZ = e.i(779767),
        iQ = e.i(47277),
        i$ = e.i(12246),
        i0 = e.i(913893),
        i1 = e.i(185915);

    function i2(e) {
        if (void 0 === e.id || void 0 === e.autoPublishEnabled) throw Error("Publishing preferences response was malformed");
        return e
    }
    async function i4(e) {
        return i2(await i0.f.getPublishingPreferences(e))
    }
    async function i5(e) {
        return i2(await i0.f.createPublishingPreferences(e))
    }
    var i8 = e.i(812141),
        i3 = e.i(696564);
    let i7 = e => {
        let {
            label: t,
            children: n,
            className: i,
            labelClassName: a
        } = e;
        return (0, o.jsxs)(o.Fragment, {
            children: [(0, o.jsxs)("div", {
                className: null != i ? i : "grid [grid-template-columns:175px_1fr] items-center padding-y-large",
                children: [(0, o.jsx)("span", {
                    className: "text-label-large ".concat(null != a ? a : ""),
                    children: t
                }), (0, o.jsx)("span", {
                    className: "[display:contents]",
                    children: n
                })]
            }), (0, o.jsx)(iF.f, {})]
        })
    };

    function i6(e) {
        return 4 === e || 2 === e
    }

    function i9(e, t, n) {
        return e && t && "all" === n ? 1 : e && t && "specific" === n ? 4 : e && !t ? 3 : !e && t ? 2 : 0
    }
    let ae = e => {
            var t;
            let {
                open: n,
                onClose: i
            } = e, {
                translate: a
            } = (0, f.A)(), {
                enqueue: r
            } = (0, i$.J)(), {
                user: s
            } = (0, G.f)(), u = (0, g.W)(), d = null == u ? void 0 : u.id, {
                data: c
            } = (0, i8.U)(i0.f), m = null != (t = null == c ? void 0 : c.maxCollectiblePrice) ? t : i3.N, [p, h] = (0, l.useState)(!0), [v, x] = (0, l.useState)(!1), [y, b] = (0, l.useState)(""), [I, w] = (0, l.useState)(""), [C, T] = (0, l.useState)(!0), [j, S] = (0, l.useState)(!0), [M, E] = (0, l.useState)(!0), [k, P] = (0, l.useState)("all"), [A, L] = (0, l.useState)(""), [N, R] = (0, l.useState)(!1);
            (0, l.useEffect)(() => {
                n && i4(d).then(e => {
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
                    S(t.sellInMarketplace), E(t.sellInExperiences), P(t.experienceLocationMode), e.places.length > 0 && L(e.places.join(","))
                }).catch(e => {
                    var t;
                    (null == (t = (0, i1.f)(e)) ? void 0 : t.status) !== 404 && (R(!0), r({
                        message: a("Message.ErrorProcessingRequest"),
                        autoHide: !0,
                        autoHideDuration: 3e3,
                        anchorOrigin: {
                            vertical: "bottom",
                            horizontal: "left"
                        }
                    }))
                }).finally(() => h(!1))
            }, [n, d, r, a]);
            let U = (0, l.useCallback)(async () => {
                    if (null == s ? void 0 : s.id) {
                        x(!0);
                        try {
                            let e = i9(j, M, k),
                                t = i6(e) ? A.split(",").filter(Boolean).map(e => Number(e)) : [];
                            await i5({
                                creatorUserId: s.id,
                                creatorGroupId: d,
                                publishingType: 2,
                                saleLocationType: e,
                                places: t,
                                priceInRobux: Number(I) || 0,
                                priceOffset: Number(y),
                                isFree: !1,
                                enableRegionalPricing: C,
                                isRentalOptIn: !1,
                                autoPublishEnabled: !0
                            }), r({
                                message: a("Message.PublishingDefaultsSaved"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            }), i()
                        } catch (t) {
                            let e = await (0, tY.f)(t);
                            r({
                                message: a((null == e ? void 0 : e.code) === 9 ? "Message.UserMissingGroupPermissions" : "Message.PublishingUnsuccessful"),
                                autoHide: !0,
                                autoHideDuration: 3e3,
                                anchorOrigin: {
                                    vertical: "bottom",
                                    horizontal: "left"
                                }
                            })
                        } finally {
                            x(!1)
                        }
                    }
                }, [s, d, j, M, k, A, I, y, C, r, i, a]),
                O = (0, l.useCallback)(() => {
                    U()
                }, [U]),
                _ = (0, l.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === t || +t <= m) && b(t)
                }, [m]),
                D = (0, l.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9]/g, "").replace(/^0+(\d)/, "$1");
                    ("" === t || +t <= m) && w(t)
                }, [m]),
                q = (0, l.useCallback)(e => {
                    let t = e.target.value.replaceAll(/[^0-9,]/g, "").replaceAll(/,{2,}/g, ",").replace(/^,/, "").split(",").map(e => e.replace(/^0+(\d)/, "$1")).filter(e => "0" !== e).join(","),
                        n = t.split(",").filter(Boolean);
                    if (!(n.length > 5)) {
                        if (5 === n.length && t.endsWith(",")) return void L(t.slice(0, -1));
                        L(t)
                    }
                }, []),
                z = p || v || N || !j && !M || "" === y || "" === I || 0 >= Number(I) || i6(i9(j, M, k)) && 0 === A.split(",").filter(Boolean).length;
            return (0, o.jsxs)(iq.f, {
                open: n,
                onClose: i,
                maxWidth: "Medium",
                color: "primaryBrand",
                PaperProps: {
                    className: "[width:580px]"
                },
                children: [(0, o.jsx)(iV.f, {
                    className: "padding-bottom-none",
                    children: (0, o.jsxs)("div", {
                        className: "flex justify-between items-start",
                        children: [(0, o.jsx)("span", {
                            className: "text-heading-small",
                            children: a("Heading.StudioPublishSettings")
                        }), (0, o.jsx)(iB.f, {
                            "aria-label": "Close",
                            onClick: i,
                            size: "small",
                            color: "inherit",
                            children: (0, o.jsx)(iK.f, {})
                        })]
                    })
                }), (0, o.jsxs)(iz.f, {
                    className: "padding-top-small",
                    children: [(0, o.jsx)(iQ.f, {
                        variant: "body2",
                        className: "[opacity:0.7] padding-bottom-medium",
                        children: a("Description.StudioPublishSettingsSubtitle")
                    }), (0, o.jsx)(i7, {
                        label: a("Label.Availability"),
                        children: (0, o.jsx)("span", {
                            className: "text-label-large [margin-left:12px]",
                            children: a("Label.NonLimited")
                        })
                    }), (0, o.jsx)(i7, {
                        label: a("Label.PriceConfigurations"),
                        className: "grid [grid-template-columns:175px_1fr] padding-y-large gap-xsmall",
                        labelClassName: "padding-top-small",
                        children: (0, o.jsxs)("div", {
                            className: "flex flex-col [flex:1] gap-xsmall",
                            children: [(0, o.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, o.jsx)(iJ.f, {
                                    id: "price-offset",
                                    label: "",
                                    placeholder: a("Placeholder.AmountAbovePriceFloor"),
                                    variant: "outlined",
                                    size: "small",
                                    value: y,
                                    onChange: _,
                                    fullWidth: !0
                                }), (0, o.jsx)(iZ.f, {
                                    title: a("Tooltip.AmountAbovePriceFloor"),
                                    children: (0, o.jsx)(iB.f, {
                                        "aria-label": "price offset info",
                                        size: "small",
                                        children: (0, o.jsx)(iH.f, {})
                                    })
                                })]
                            }), (0, o.jsxs)("div", {
                                className: "flex items-center gap-xsmall",
                                children: [(0, o.jsx)(iJ.f, {
                                    id: "price-floor-minimum",
                                    label: "",
                                    placeholder: a("Placeholder.DoNotPriceBelow"),
                                    variant: "outlined",
                                    size: "small",
                                    value: I,
                                    onChange: D,
                                    fullWidth: !0
                                }), (0, o.jsx)(iZ.f, {
                                    title: a("Tooltip.MinimumPriceFloor"),
                                    children: (0, o.jsx)(iB.f, {
                                        "aria-label": "minimum price info",
                                        size: "small",
                                        children: (0, o.jsx)(iH.f, {})
                                    })
                                })]
                            })]
                        })
                    }), (0, o.jsx)(i7, {
                        label: a("Label.RegionalPricing"),
                        children: (0, o.jsx)(iY.f, {
                            checked: C,
                            onChange: () => T(e => !e),
                            "aria-label": "Regional Pricing"
                        })
                    }), (0, o.jsx)(i7, {
                        label: a("Label.SellInMarketplace"),
                        children: (0, o.jsx)(iY.f, {
                            checked: j,
                            onChange: () => {
                                let e = !j;
                                e || P("specific"), S(e)
                            },
                            "aria-label": "Sell in Marketplace"
                        })
                    }), (0, o.jsx)(i7, {
                        label: a("Label.SellInExperiences"),
                        children: (0, o.jsx)(iY.f, {
                            checked: M,
                            onChange: () => E(e => !e),
                            "aria-label": "Sell in experiences"
                        })
                    }), M && (0, o.jsxs)(o.Fragment, {
                        children: [(0, o.jsx)(iF.f, {}), (0, o.jsxs)("div", {
                            className: "padding-y-large",
                            children: [(0, o.jsxs)("div", {
                                className: "grid [grid-template-columns:175px_1fr] items-center",
                                children: [(0, o.jsx)("span", {
                                    className: "text-label-large",
                                    children: a("Label.ExperienceLocations")
                                }), (0, o.jsxs)(iX.f, {
                                    row: !0,
                                    value: k,
                                    onChange: e => {
                                        let t = e.target.value;
                                        ("all" === t || "specific" === t) && P(t)
                                    },
                                    className: "flex flex-row no-wrap gap-xsmall [margin-left:12px]",
                                    children: [(0, o.jsx)(iG.f, {
                                        value: "all",
                                        disabled: !j,
                                        control: (0, o.jsx)(iW.f, {
                                            "aria-label": a("Label.AllGames"),
                                            size: "small"
                                        }),
                                        label: a("Label.AllGames"),
                                        className: "margin-right-medium"
                                    }), (0, o.jsx)(iG.f, {
                                        value: "specific",
                                        control: (0, o.jsx)(iW.f, {
                                            "aria-label": a("Label.SpecificExperiences"),
                                            size: "small"
                                        }),
                                        label: a("Label.SpecificExperiences")
                                    })]
                                })]
                            }), "specific" === k && (0, o.jsxs)("div", {
                                className: "[margin-left:187px] [margin-top:10px]",
                                children: [(0, o.jsx)(iJ.f, {
                                    id: "place-ids",
                                    label: "",
                                    placeholder: a("Placeholder.EnterExperienceIDs"),
                                    variant: "outlined",
                                    size: "small",
                                    value: A,
                                    onChange: q,
                                    fullWidth: !0
                                }), (0, o.jsx)(iQ.f, {
                                    variant: "caption",
                                    className: "[opacity:0.6] block [margin-top:4px]",
                                    children: (0, o.jsx)("span", {
                                        children: "".concat(A ? A.split(",").filter(Boolean).length : 0, "/").concat(5, " ").concat(a("Label.ExperiencesCount"))
                                    })
                                })]
                            })]
                        })]
                    })]
                }), (0, o.jsxs)("div", {
                    className: "flex padding-x-large padding-y-medium gap-small",
                    children: [(0, o.jsx)(iD.f, {
                        variant: "contained",
                        color: "primaryBrand",
                        onClick: O,
                        disabled: z,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: a("Action.Save")
                    }), (0, o.jsx)(iD.f, {
                        variant: "contained",
                        color: "secondary",
                        onClick: i,
                        size: "large",
                        className: "[flex:1] radius-medium",
                        children: a("Action.Cancel")
                    })]
                })]
            })
        },
        at = Object.values(J.V),
        an = Object.values(ik.W),
        ai = ["publishSettings"],
        aa = e => {
            let {
                menuState: t
            } = e, {
                translate: n
            } = (0, f.A)(), {
                unifiedLogger: i
            } = (0, iR.X)(), {
                ready: a,
                value: r
            } = (0, p.f)(iN.D), {
                isFetched: s
            } = (0, g._)(), [u, d] = (0, l.useState)(!1), [c, m] = (0, l.useState)(0), [h, x] = (0, l.useState)(!1), [y, w] = (0, l.useState)(!1), {
                sort: C,
                setSort: T,
                sortOrder: j,
                setSortOrder: S,
                isArchived: M,
                setIsArchived: E,
                isAgeRestrictedCollaboration: k,
                setIsAgeRestrictedCollaboration: P,
                isPublicOnly: L,
                setIsPublicOnly: N,
                isOnMarketplace: R,
                setIsOnMarketplace: U
            } = (0, ey.f)(), [{
                filterIndex: O,
                publishSettings: _
            }] = (0, en.f)(["filterIndex", "publishSettings"]), D = (0, l.useContext)(F).isResolving, [, q] = (0, en.f)(ai), z = (0, l.useMemo)(() => {
                let e = I.f.getAssetType(t);
                return e !== v.f.AllCatalogAsset || Number(O) > 0 ? e : ef.K
            }, [t, O]), V = eu(I.f.getAssetType(t)), G = V && r, K = (0, iU.j)(_), H = !!G && s && !D && !h && ("true" === K || "1" === K);
            (0, l.useEffect)(() => {
                a && s && !D && void 0 !== K && (H || q({
                    publishSettings: null
                }, {
                    skipHistory: !0
                }))
            }, [a, D, s, H, K, q]);
            let W = (0, l.useCallback)(() => {
                    d(!1), H && (x(!0), q({
                        publishSettings: null
                    }, {
                        skipHistory: !0
                    }))
                }, [H, q]),
                {
                    isTaxonomyView: X,
                    isAvatarLooksView: Y
                } = (0, iO.f)(),
                {
                    selection: Z
                } = (0, iC.f)(X),
                Q = Y || (null == Z ? void 0 : Z.lookType) !== void 0,
                {
                    isSortable: $,
                    isArchivable: ee
                } = (0, l.useMemo)(() => ({
                    isSortable: I.f.isAssetTypeSortable(z),
                    isArchivable: !Q && (I.f.isAssetTypeArchivable(z) || I.f.isAssetTypeDirectlyArchivable(z))
                }), [z, Q]),
                et = ee || V;
            (0, l.useEffect)(() => {
                V && !ee && M && E(!1)
            }, [V, ee, M, E]);
            let ei = !$ && !et && z !== v.f.MyExperiences && z !== v.f.SharedExperiences,
                ea = (0, l.useCallback)(e => {
                    if (z === v.f.MyExperiences || z === v.f.SharedExperiences) at.includes(e) && T(t => ({
                        ...t,
                        [v.f.Place]: e
                    }));
                    else an.includes(e) && T(t => ({
                        ...t,
                        [z]: e
                    }))
                }, [T, z]),
                er = (0, l.useCallback)(() => {
                    S(e => e === B.f.Asc ? B.f.Desc : B.f.Asc)
                }, [S]),
                eo = (0, l.useCallback)(() => {
                    let e = !k;
                    i.logClickEvent({
                        eventName: tJ.f.ImpactedExperiencesFilterClick,
                        parameters: {
                            page: "creations",
                            action: e ? "enable" : "disable",
                            assetType: z.toString()
                        }
                    }), P(e => !e)
                }, [i, k, z, P]),
                el = z === v.f.MyExperiences || z === v.f.SharedExperiences,
                es = (0, l.useMemo)(() => el ? Object.values(J.V).map(e => ({
                    value: e,
                    labelKey: b.s[e]
                })) : Object.values(ik.W).map(e => ({
                    value: e,
                    labelKey: b.R[e]
                })), [el]),
                ed = (0, l.useMemo)(() => el ? C[v.f.Place] : (0, i_.f)(z, C), [el, C, z]);
            if (ei) return null;
            let ec = z === v.f.MyExperiences || z === v.f.SharedExperiences || et || z === v.f.MeshPart,
                em = z === v.f.MyExperiences || z === v.f.SharedExperiences,
                ep = z === v.f.Decal || z === v.f.MeshPart,
                eh = !!G,
                ev = !eh && !!(z === v.f.MyExperiences || em || et && z);
            return (0, o.jsxs)("div", {
                className: "flex flex-row justify-start items-center gap-large [flex-wrap:wrap] padding-left-medium max-large:[flex-grow:1] max-large:justify-between",
                children: [ec && (0, o.jsxs)("div", {
                    className: "flex flex-row items-center gap-medium",
                    children: [ev && (0, o.jsx)("span", {
                        className: "text-body-large margin-right-[16px]",
                        children: n("Label.ShowPrefix")
                    }), z === v.f.MyExperiences && (0, o.jsx)(iL.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.Public"),
                        isChecked: L,
                        onCheckedChange: () => N(e => !e)
                    }), em && (0, o.jsx)(iL.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.Impacted"),
                        isChecked: k,
                        onCheckedChange: eo
                    }), et && z && (0, o.jsx)(iL.f, {
                        size: "Large",
                        placement: "Start",
                        label: G ? n("Action.ShowArchived") : n("Label.Archived"),
                        isChecked: ee && M,
                        isDisabled: !ee,
                        onCheckedChange: () => E(e => !e)
                    }), eh && (0, o.jsxs)(o.Fragment, {
                        children: [(0, o.jsx)("span", {
                            className: "flex [height:20px] margin-x-[12px]",
                            children: (0, o.jsx)(iP.f, {
                                orientation: "vertical"
                            })
                        }), (0, o.jsxs)(iA.V, {
                            open: y,
                            onOpenChange: w,
                            children: [(0, o.jsx)(iA.J, {
                                asChild: !0,
                                children: (0, o.jsx)(A.f, {
                                    as: "button",
                                    icon: "icon-filled-gear",
                                    size: "Medium",
                                    variant: "Utility",
                                    isCircular: !0,
                                    ariaLabel: n("Label.Settings")
                                })
                            }), (0, o.jsx)(iA.T, {
                                side: "bottom",
                                align: "end",
                                ariaLabel: n("Label.Settings"),
                                children: (0, o.jsx)(n6.k, {
                                    size: "Medium",
                                    children: (0, o.jsx)(n6.T, {
                                        children: G && (0, o.jsx)(n6.d, {
                                            value: "publish-settings",
                                            title: n("Action.StudioPublishSettings"),
                                            onSelect: () => {
                                                w(!1), m(e => e + 1), d(!0)
                                            }
                                        })
                                    })
                                })
                            })]
                        })]
                    }), ep && (0, o.jsx)(iL.f, {
                        size: "Large",
                        placement: "Start",
                        label: n("Label.OnCreatorStore"),
                        isChecked: R,
                        onCheckedChange: () => U(e => !e)
                    })]
                }), $ && (0, o.jsxs)("div", {
                    className: "flex flex-row items-center gap-xsmall [flex-wrap:nowrap]",
                    children: [(0, o.jsx)(n7.x, {
                        size: "Medium",
                        ariaLabel: n("Label.SortBy"),
                        placeholder: n("Label.SortBy"),
                        value: ed,
                        onValueChange: ea,
                        children: (0, o.jsx)(n6.k, {
                            children: es.map(e => (0, o.jsx)(n6.d, {
                                value: e.value,
                                title: n("Label.SortByOption", {
                                    sortOption: n(e.labelKey)
                                })
                            }, e.value))
                        })
                    }), (0, o.jsx)(A.f, {
                        as: "button",
                        size: "Medium",
                        variant: "Utility",
                        icon: j === B.f.Asc ? "icon-regular-arrow-wide-up" : "icon-regular-arrow-wide-down",
                        ariaLabel: n("Heading.SortOrder"),
                        onClick: er
                    })]
                }), (0, o.jsx)(ae, {
                    open: u || H,
                    onClose: W
                }, c)]
            })
        },
        ar = e => {
            let {
                menuState: t,
                onMenuStateChange: n,
                group: i
            } = e, a = [v.f.UpcomingEvent, v.f.PastEvent, v.f.DraftEvent], r = !!t.submenuItem && a.includes(t.submenuItem.type);
            return (0, o.jsxs)("div", {
                className: "flex justify-between padding-top-small",
                children: [t.menuItem.type === v.f.TShirt && (0, o.jsx)(iw, {}), !r && (0, o.jsx)("div", {
                    className: "flex width-full padding-bottom-large [align-content:flex-start] [row-gap:12px] justify-between flex-row items-center wrap",
                    children: t.menuItem.type === v.f.Moments ? (0, o.jsxs)(o.Fragment, {
                        children: [(0, o.jsx)(ix, {}), (0, o.jsx)(ip, {})]
                    }) : (0, o.jsxs)(o.Fragment, {
                        children: [t.submenuItem && (0, o.jsx)(iE, {
                            menuState: t,
                            onMenuStateChange: n,
                            group: i
                        }), (0, o.jsx)(aa, {
                            menuState: t
                        })]
                    })
                })]
            })
        };
    var ao = e.i(396875),
        al = e.i(83560),
        as = e.i(576069),
        au = e.i(134817);
    let ad = [],
        ac = new Date(0).toISOString(),
        am = e => e.startsWith("Label.AbuseType."),
        ap = e => {
            var t, n;
            return {
                momentId: e.uid,
                description: null != (t = e.description) ? t : "",
                experienceName: "",
                modifiedAt: null != (n = e.uploadedAt) ? n : ac,
                status: eP,
                moderation: {
                    violationUid: e.uid,
                    abuseTypeLabelKeys: e.abuseTypeLabelKeys,
                    ...null != e.uploadedAt ? {
                        uploadedAt: e.uploadedAt
                    } : {}
                }
            }
        };

    function af(e) {
        return null != e.universeId ? e.universeId : "experienceId" in e && "number" == typeof e.experienceId ? e.experienceId : void 0
    }
    var ah = e.i(423357),
        av = e.i(613632);
    let ax = (e, t) => {
            let {
                user: n
            } = (0, G.f)(), {
                enabled: i,
                thumbnailUrl: a,
                videoUrl: r
            } = t, o = null == n ? void 0 : n.id, s = (0, l.useMemo)(() => a || r ? {
                thumbnailUrl: null != a ? a : "",
                videoUrl: null != r ? r : ""
            } : null, [a, r]), [u, d] = (0, l.useState)(null);
            return ((0, l.useEffect)(() => {
                if (s || null == o || !i || null == e || "" === e) return;
                let t = !1;
                return (async () => {
                    let n = {
                        draftId: e,
                        userId: o
                    };
                    t3(tQ.LoadLocalVideoMedia, n);
                    try {
                        let i = await eH(o, e);
                        t || (d(i), null != i && t7(tQ.LoadLocalVideoMedia, n))
                    } catch (n) {
                        t4(tQ.LoadLocalVideoMedia, n, {
                            draftId: e
                        }), t || d(null)
                    }
                })(), () => {
                    t = !0
                }
            }, [e, i, s, o]), s) ? s : i ? u : null
        },
        ay = "block width-full height-full max-w-full max-h-full object-contain",
        ag = e => {
            let {
                children: t
            } = e;
            return (0, o.jsx)("div", {
                className: "flex items-center justify-center radius-medium bg-surface-200 width-full shrink-0 overflow-hidden h-[240px]",
                "data-testid": "moments-video-preview-container",
                children: t
            })
        },
        ab = e => {
            let {
                thumbnailUrl: t,
                videoUrl: n
            } = e;
            return n ? (0, o.jsx)(ag, {
                children: (0, o.jsx)("video", {
                    "aria-label": "Moment video preview",
                    className: "radius-medium ".concat(ay),
                    controls: !0,
                    playsInline: !0,
                    poster: t,
                    src: n,
                    children: (0, o.jsx)("track", {
                        kind: "captions"
                    })
                })
            }) : t ? (0, o.jsx)(ag, {
                children: (0, o.jsx)("img", {
                    alt: "Moment thumbnail preview",
                    className: "radius-medium ".concat(ay),
                    src: t
                })
            }) : (0, o.jsx)(ag, {})
        },
        aI = (0, f.K)(e => {
            var t, n, i;
            let {
                moment: a,
                open: r,
                onOpenChange: s,
                onMomentMetadataChange: u,
                onPublish: d,
                onDelete: c,
                publishingDraftId: m = null,
                deletingMomentKey: p = null,
                isPublishDisabled: h = !1
            } = e, {
                translate: v
            } = (0, f.A)(), {
                locale: x
            } = (0, f.z)(), y = nz(), g = nt(x), [b, I] = (0, l.useState)(() => {
                var e, t, n, i;
                let r;
                return a && ((r = {
                    id: null != (i = af(n = a)) ? i : 0,
                    name: n.experienceName
                }).id > 0 || (null != (e = null == (t = r.name) ? void 0 : t.length) ? e : 0) > 0) ? r : void 0
            }), [w, C] = (0, l.useState)(() => {
                var e;
                return null != (e = null == a ? void 0 : a.description) ? e : ""
            }), [T, j] = (0, l.useState)(), S = null != (t = null != T ? T : null == a ? void 0 : a.locale) ? t : g, M = (null == a ? void 0 : a.status) === ek && !0 === a.hasLocalVideo, E = ax((null == a ? void 0 : a.status) === ek ? a.draftId : null, {
                enabled: r && M,
                thumbnailUrl: null == a ? void 0 : a.thumbnailUrl,
                videoUrl: null == a ? void 0 : a.videoUrl
            }), k = (0, l.useCallback)(() => {
                a && !h && null == m && (null == d || d(a))
            }, [h, a, d, m]), P = (0, l.useCallback)(() => {
                a && p !== nV(a) && (null == c || c(a))
            }, [p, a, c]), A = (0, l.useCallback)(e => {
                a && e.id && e.name && (I(e), null == u || u(a, {
                    experienceId: e.id,
                    rootPlaceId: e.rootPlaceId,
                    experienceName: e.name
                }))
            }, [a, u]), L = (0, l.useCallback)(e => {
                C(e.target.value)
            }, []), N = (0, l.useCallback)(e => {
                j(e), a && e !== a.locale && (null == u || u(a, {
                    locale: e
                }))
            }, [a, u]), R = (0, l.useCallback)(() => {
                a && w !== a.description && (null == u || u(a, {
                    description: w
                }))
            }, [w, a, u]), U = (0, l.useCallback)(() => {
                R()
            }, [R]), O = (0, l.useCallback)(e => {
                e || R(), s(e)
            }, [R, s]);
            if (!a) return null;
            let _ = nV(a),
                D = null != m && m === _,
                q = null != m,
                z = null != p && p === _,
                V = a.status === eM,
                F = a.status === ek,
                G = F && !D,
                B = !V && null != d && (F && M || D),
                K = null != c,
                H = w.length >= 140;
            return (0, o.jsx)(ah.q, {
                open: r,
                onOpenChange: O,
                children: (0, o.jsxs)(ah.U, {
                    closeLabel: v("Action.Close"),
                    largeScreenVariant: "side",
                    children: [(0, o.jsx)(ah.L, {
                        children: v("Heading.EditMoment")
                    }), (0, o.jsxs)(ah.O, {
                        className: "flex flex-col gap-y-medium padding-top-small padding-bottom-large",
                        children: [(0, o.jsx)(ab, {
                            thumbnailUrl: null != (n = null == E ? void 0 : E.thumbnailUrl) ? n : a.thumbnailUrl,
                            videoUrl: null != (i = null == E ? void 0 : E.videoUrl) ? i : a.videoUrl
                        }), G ? (0, o.jsx)(o.Fragment, {
                            children: b ? (0, o.jsx)(nX, {
                                experience: b,
                                onChangeExperience: () => I(void 0)
                            }) : (0, o.jsx)(n3, {
                                onExperienceResolved: A
                            })
                        }) : b ? (0, o.jsxs)("div", {
                            className: "flex flex-col gap-y-xsmall width-full margin-top-small",
                            children: [(0, o.jsx)("span", {
                                className: "text-body-small content-muted",
                                children: v("CreateMomentModal.ExperienceInput.Label")
                            }), (0, o.jsx)(nX, {
                                experience: b,
                                hideTitle: !0
                            })]
                        }) : null, y ? (0, o.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: G ? (0, o.jsx)(n9, {
                                value: S,
                                onChange: N,
                                isDisabled: D
                            }) : (0, o.jsxs)(o.Fragment, {
                                children: [(0, o.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: v("CreateMomentModal.LanguageInput.Label")
                                }), (0, o.jsx)("span", {
                                    "data-testid": "edit-moment-content-language-readonly",
                                    children: nn(a.locale)
                                })]
                            })
                        }) : null, (0, o.jsx)("div", {
                            className: "flex flex-col gap-y-xsmall width-full padding-top-small",
                            children: G ? (0, o.jsxs)(o.Fragment, {
                                children: [(0, o.jsx)(av.f, {
                                    id: "edit-moment-description-".concat(_),
                                    label: v("MomentsTable.Header.Description"),
                                    rows: 3,
                                    placeholder: v("MomentsTable.Placeholders.Description"),
                                    size: "Small",
                                    value: w,
                                    maxLength: 140,
                                    onBlur: U,
                                    onChange: L
                                }), (0, o.jsx)("span", {
                                    "aria-live": "polite",
                                    className: H ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                                    "data-testid": "edit-moment-description-char-count",
                                    children: "".concat(w.length, "/").concat(140)
                                })]
                            }) : (0, o.jsxs)(o.Fragment, {
                                children: [(0, o.jsx)("span", {
                                    className: "text-body-small content-muted",
                                    children: v("MomentsTable.Header.Description")
                                }), (0, o.jsx)("span", {
                                    "data-testid": "edit-moment-description-readonly",
                                    children: w || "-"
                                })]
                            })
                        })]
                    }), (0, o.jsx)(ah.$, {
                        className: "width-full",
                        children: (0, o.jsxs)("div", {
                            className: "flex gap-small width-full",
                            children: [B ? (0, o.jsx)(eb.f, {
                                variant: "Emphasis",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: h || q,
                                isLoading: D,
                                onClick: k,
                                children: v("Action.Publish")
                            }) : null, K ? (0, o.jsx)(eb.f, {
                                variant: "Standard",
                                size: "Medium",
                                type: "button",
                                className: "grow-1 basis-0 min-width-0",
                                isDisabled: z,
                                isLoading: z,
                                onClick: P,
                                children: (0, o.jsx)("span", {
                                    className: "content-action-alert",
                                    children: v("Action.Delete")
                                })
                            }) : null]
                        })
                    })]
                })
            })
        }, [ei.f.Creations, ei.f.Controls]);
    var aw = e.i(953271),
        aC = e.i(493924);
    let aT = e => {
        let {
            onCreateClick: t
        } = e, {
            translate: n
        } = (0, f.A)();
        return (0, o.jsx)(aC.U, {
            title: n("Heading.ReachPlayersDirectlyInMoments"),
            size: "large",
            illustration: "videos",
            description: (0, o.jsxs)(o.Fragment, {
                children: [n("Description.UploadExternalVideosToMoments"), " ", (0, o.jsx)(aw.f, {
                    "aria-label": n("Label.LearnMore"),
                    href: ig.T,
                    target: "_blank",
                    rel: "noopener noreferrer",
                    variant: "Inline",
                    underline: "always",
                    isExternal: !1,
                    children: n("Label.LearnMore")
                })]
            }),
            children: (0, o.jsx)(eb.f, {
                variant: "Emphasis",
                size: "Large",
                type: "button",
                onClick: t,
                children: n("Action.CreateMoments")
            })
        })
    };
    var aj = e.i(260022),
        aS = e.i(829238),
        aM = e.i(590404),
        aE = e.i(125677),
        ak = e.i(20227),
        aP = e.i(494601);
    let aA = "text/plain",
        aL = async e => {
            if ("u" < typeof ClipboardItem || "function" != typeof navigator.clipboard.write) return e.then(e => navigator.clipboard.writeText(e));
            let t = e.then(e => new Blob([e], {
                type: aA
            }));
            return t.catch(() => {}), navigator.clipboard.write([new ClipboardItem({
                [aA]: t
            })])
        }, aN = e => {
            let {
                moment: t
            } = e, n = (() => {
                let {
                    ready: e,
                    value: t
                } = (0, p.f)(w.s);
                return e && null != t && t
            })(), {
                translate: i
            } = (0, f.A)(), {
                createMomentShareLink: a,
                isCreatingMomentShareLink: r
            } = function() {
                let {
                    mutateAsync: e,
                    isPending: t
                } = (0, e7.f)({
                    mutationFn: e => nD.createStaticLink(e)
                });
                return {
                    createMomentShareLink: (0, l.useCallback)(t => e(t), [e]),
                    isCreatingMomentShareLink: t
                }
            }(), s = (0, l.useRef)(!1), u = i("Action.CopyMomentLink"), d = i("Message.MomentLinkCopied"), c = i("Message.MomentLinkCopyFailed"), m = (0, l.useCallback)(async () => {
                if (s.current || t.status !== eM || !t.feedItemId) return;
                s.current = !0;
                let e = {
                    momentId: t.momentId,
                    feedItemId: t.feedItemId
                };
                t3(tQ.CopyShareLink, e);
                try {
                    if (!("clipboard" in navigator)) throw Error("Clipboard API is unavailable");
                    let n = a({
                        momentId: t.momentId,
                        feedItemId: t.feedItemId
                    });
                    await Promise.all([n, aL(n)]), t7(tQ.CopyShareLink, e), (0, al.c)({
                        title: d
                    })
                } catch (t) {
                    t4(tQ.CopyShareLink, t, e), (0, al.c)({
                        title: c
                    })
                } finally {
                    s.current = !1
                }
            }, [a, d, c, t]);
            return n && t.status === eM && t.feedItemId ? (0, o.jsx)(aM.W, {
                position: "top-center",
                title: u,
                children: (0, o.jsx)(aM.y, {
                    asChild: !0,
                    children: (0, o.jsx)(A.f, {
                        ariaLabel: u,
                        icon: "icon-regular-chain-link",
                        isDisabled: r,
                        size: "Small",
                        type: "button",
                        variant: "Utility",
                        onClick: m
                    })
                })
            }) : null
        }, aR = {
            [eM]: "bg-system-success",
            [eE]: "bg-system-warning",
            [ek]: "bg-surface-300",
            [eP]: "bg-system-alert"
        }, aU = e => {
            let {
                status: t,
                label: n
            } = e;
            return (0, o.jsxs)("span", {
                className: "inline-flex items-center gap-xsmall",
                children: [(0, o.jsx)("span", {
                    "aria-hidden": !0,
                    className: "size-[8px] radius-circle shrink-0 ".concat(aR[t]),
                    "data-testid": "moment-status-dot-".concat(t)
                }), (0, o.jsx)("span", {
                    children: n
                })]
            })
        };
    var aO = e.i(458451),
        a_ = e.i(218701),
        aD = e.i(363717);
    let aq = (0, f.K)(e => {
            let t, {
                    moment: n
                } = e,
                {
                    translate: i
                } = (0, f.A)(),
                {
                    user: a
                } = (0, aO.s)(),
                r = n.status === ek,
                s = r && !0 === n.hasLocalVideo,
                u = ax(r ? n.draftId : null, {
                    enabled: s,
                    thumbnailUrl: n.thumbnailUrl,
                    videoUrl: n.videoUrl
                }),
                {
                    assetId: d
                } = n,
                [c, m] = (0, l.useState)(!1),
                p = i("Label.MomentVideoPreview"),
                h = !!(null == u ? void 0 : u.videoUrl) || null != d,
                v = (0, l.useCallback)(() => {
                    h && m(!0)
                }, [h]),
                x = (0, l.useCallback)(() => {
                    m(!1)
                }, []);
            t = (null == u ? void 0 : u.thumbnailUrl) ? (0, o.jsx)("img", {
                alt: "",
                className: "radius-small [object-fit:cover]",
                "data-testid": "moment-video-thumbnail-image",
                height: 48,
                src: u.thumbnailUrl,
                width: 48
            }) : null != d ? (0, o.jsx)("div", {
                className: "radius-small clip size-[48px]",
                "data-testid": "moment-video-thumbnail-image",
                children: (0, o.jsx)(a_.x, {
                    alt: "",
                    containerClass: "block",
                    imgClassName: "[object-fit:cover]",
                    returnPolicy: a_.X.PlaceHolder,
                    targetId: d,
                    type: a_.V.assetThumbnail
                })
            }) : (0, o.jsx)("div", {
                "aria-hidden": !0,
                className: "radius-small bg-surface-200 size-[48px]"
            });
            let y = null;
            return ((null == u ? void 0 : u.videoUrl) ? y = (0, o.jsx)("video", {
                "aria-label": p,
                autoPlay: !0,
                className: "radius-medium block max-width-[500px] max-height-[500px]",
                loop: !0,
                muted: !0,
                playsInline: !0,
                src: u.videoUrl
            }) : null != d && (y = (0, o.jsx)("div", {
                "aria-label": p,
                className: "radius-medium clip max-width-[500px] max-height-[500px] bg-surface-200",
                children: (0, o.jsx)(aD.g, {
                    cmcdInstanceType: aD.Q.CreatorDashboard,
                    cmcdUserId: null == a ? void 0 : a.id,
                    videoAssetId: String(d),
                    environment: "production",
                    src: void 0,
                    autoPlay: !0,
                    disableControls: !0,
                    loop: !0,
                    muted: !0
                })
            })), h) ? (0, o.jsxs)(iA.V, {
                open: c,
                onOpenChange: m,
                children: [(0, o.jsx)(iA.r, {
                    asChild: !0,
                    children: (0, o.jsx)("button", {
                        "aria-label": p,
                        className: "padding-none bg-none stroke-none",
                        type: "button",
                        onPointerEnter: v,
                        onPointerLeave: x,
                        onFocus: v,
                        onBlur: x,
                        children: t
                    })
                }), (0, o.jsx)(iA.T, {
                    align: "start",
                    ariaLabel: p,
                    className: "outline-none",
                    side: "bottom",
                    children: y
                })]
            }) : t
        }, [ei.f.Creations]),
        az = [10, 25, 50],
        aV = {
            [eM]: "MomentsTable.NoActiveMoments",
            [ek]: "MomentsTable.NoDraftMoments",
            [eP]: "MomentsTable.NoRemovedMoments"
        },
        aF = e => {
            let {
                moment: t,
                disabled: n,
                onBlur: i
            } = e, {
                translate: a
            } = (0, f.A)(), r = nV(t), [s, u] = (0, l.useState)(t.description), d = s.length >= 140, c = (0, l.useCallback)(e => {
                u(e.target.value)
            }, []), m = (0, l.useCallback)(e => {
                i(t, e)
            }, [t, i]);
            return (0, o.jsxs)("div", {
                className: "flex width-full flex-col gap-y-xsmall",
                children: [(0, o.jsx)(nY.f, {
                    id: "moment-description-".concat(r),
                    "aria-label": a("MomentsTable.Header.Description"),
                    value: s,
                    isDisabled: n,
                    maxLength: 140,
                    placeholder: a("MomentsTable.Placeholders.Description"),
                    size: "Small",
                    onBlur: m,
                    onChange: c
                }), (0, o.jsx)("span", {
                    "aria-live": "polite",
                    className: d ? "text-body-small content-system-alert text-align-x-right" : "text-body-small content-muted text-align-x-right",
                    "data-testid": "moment-description-char-count-".concat(r),
                    children: "".concat(s.length, "/").concat(140)
                })]
            })
        },
        aG = e => {
            let t, {
                    moment: n,
                    editLabel: i,
                    publishingDraftId: a,
                    isPublishDisabled: r,
                    showMomentDetailColumns: s,
                    showContentLanguageColumn: u,
                    showModerationColumns: d,
                    moreDetailsLabel: c,
                    reportAppealsUrl: m,
                    statusLabel: p,
                    onEditMoment: h,
                    onDescriptionBlur: v,
                    onPublishMoment: x
                } = e,
                {
                    translate: y,
                    translateWithNamespace: g
                } = (0, f.A)(),
                {
                    locale: b
                } = (0, f.z)(),
                I = nV(n),
                w = n.status === ek,
                C = n.status === eP ? n.moderation : void 0,
                T = (0, l.useCallback)(() => {
                    h(n)
                }, [n, h]),
                j = (0, l.useCallback)(() => {
                    n.status === ek && (null == x || x(n.draftId))
                }, [n, x]),
                S = (0, l.useMemo)(() => {
                    var e;
                    if (!d) return null;
                    let t = (null != (e = null == C ? void 0 : C.abuseTypeLabelKeys) ? e : []).filter(am);
                    return (t.length > 0 ? t : ["Label.AbuseType.Other"]).map(e => g(ei.f.NotApproved, e)).join(", ")
                }, [C, d, g]),
                M = null != C ? (t = C.violationUid, m ? "".concat(m, "#/v/").concat(encodeURIComponent(t)) : null) : null,
                E = (0, o.jsx)(aS.d, {
                    children: (0, o.jsx)(aU, {
                        label: p,
                        status: n.status
                    })
                });
            return (0, o.jsxs)(aS.N, {
                isHoverable: !0,
                "data-testid": "moment-row-".concat(I),
                children: [(0, o.jsx)(aS.d, {
                    children: (0, o.jsx)(aq, {
                        moment: n
                    })
                }), s ? (0, o.jsxs)(o.Fragment, {
                    children: [(0, o.jsx)(aS.d, {
                        children: n.experienceName
                    }), (0, o.jsx)(aS.d, {
                        children: n.status === eM ? (0, o.jsx)("span", {
                            "data-testid": "moment-description-".concat(I),
                            children: n.description || "-"
                        }) : (0, o.jsx)(aF, {
                            moment: n,
                            disabled: null != a && a === I,
                            onBlur: v
                        }, "moment-description-".concat(I, "-").concat(n.modifiedAt))
                    })]
                }) : null, u ? (0, o.jsx)(aS.d, {
                    children: (0, o.jsx)("span", {
                        "data-testid": "moment-content-language-".concat(I),
                        children: nn(n.locale)
                    })
                }) : null, d ? (0, o.jsxs)(o.Fragment, {
                    children: [(0, o.jsx)(aS.d, {
                        children: (0, o.jsx)("span", {
                            "data-testid": "moment-description-".concat(I),
                            children: n.description || "-"
                        })
                    }), (0, o.jsx)(aS.d, {
                        children: (0, o.jsx)("span", {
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
                            })(C.uploadedAt, null != b ? b : f.v.English) || "-"
                        })
                    }), (0, o.jsx)(aS.d, {
                        children: (0, o.jsx)("span", {
                            "data-testid": "moment-moderation-reason-".concat(I),
                            children: S
                        })
                    }), E, (0, o.jsx)(aS.d, {
                        align: "end",
                        children: null != M ? (0, o.jsx)(aM.W, {
                            position: "top-center",
                            title: c,
                            children: (0, o.jsx)(aM.y, {
                                asChild: !0,
                                children: (0, o.jsx)(A.f, {
                                    as: "a",
                                    href: M,
                                    target: "_blank",
                                    rel: "noopener noreferrer",
                                    ariaLabel: c,
                                    icon: "icon-regular-arrow-up-right-from-square",
                                    size: "Small",
                                    variant: "Utility",
                                    "data-testid": "moment-violation-details-".concat(I)
                                })
                            })
                        }) : null
                    })]
                }) : (0, o.jsxs)(o.Fragment, {
                    children: [E, (0, o.jsx)(aS.d, {
                        align: "end",
                        children: (0, o.jsxs)("div", {
                            className: "inline-flex items-center gap-xsmall",
                            children: [(0, o.jsx)(aN, {
                                moment: n
                            }), (0, o.jsx)(aM.W, {
                                position: "top-center",
                                title: i,
                                children: (0, o.jsx)(aM.y, {
                                    asChild: !0,
                                    children: (0, o.jsx)(A.f, {
                                        ariaLabel: i,
                                        icon: "icon-regular-pencil",
                                        size: "Small",
                                        type: "button",
                                        variant: "Utility",
                                        onClick: T
                                    })
                                })
                            }), w && !0 === n.hasLocalVideo && x ? (0, o.jsx)(eb.f, {
                                size: "Small",
                                type: "button",
                                variant: "Standard",
                                isDisabled: r || null != a,
                                onClick: j,
                                children: y("Action.Publish")
                            }) : null]
                        })
                    })]
                })]
            })
        },
        aB = (0, f.K)(e => {
            let {
                moments: t,
                onEditMoment: n,
                onMomentMetadataChange: i,
                onPublishMoment: a,
                publishingDraftId: r = null,
                isPublishDisabled: s = !1,
                isLoadingMoreMoments: u = !1,
                hasNextPage: d = !1,
                fetchNextPage: c,
                serverPageSize: m = 25
            } = e, {
                translate: p,
                translateWithNamespace: h
            } = (0, f.A)(), {
                classes: {
                    gridContainer: v,
                    createButtonContainer: x
                }
            } = (0, aP.f)(), {
                statusTab: y
            } = nK(), g = nz(), b = (0, l.useCallback)(e => {
                switch (e) {
                    case eM:
                        return p("MomentsTable.Pills.Active");
                    case eE:
                        return p("MomentsTable.Pills.Pending");
                    case ek:
                        return p("MomentsTable.Pills.Draft");
                    case eP:
                        return p("MomentsTable.Pills.Removed");
                    default:
                        return e
                }
            }, [p]), I = y === eM, w = y === eP, C = !w, T = g && !w, j = (0, l.useMemo)(() => y === ek ? t.filter(e => e.status === ek || e.status === eE) : t.filter(e => e.status === y), [t, y]), {
                page: S,
                rowsPerPage: M,
                onPageChange: E,
                onRowsPerPageChange: k
            } = (0, ak.f)({
                count: j.length,
                initialRowsPerPage: 10,
                resetKey: y
            }), {
                currentPage: P
            } = (0, aE.f)(j, {
                page: S,
                rowsPerPage: M,
                hasNextPage: !!I && d,
                fetchNextPage: I ? c : void 0,
                fetchLimit: m
            }), A = (0, l.useCallback)((e, t) => {
                let n = t.target.value;
                n !== e.description && i(e, {
                    description: n
                })
            }, [i]), L = (0, l.useCallback)(e => {
                E(void 0, e)
            }, [E]), R = p("Action.Edit"), U = h(ei.f.OAuth, "Label.OAuthMoreDetails"), O = (0, aj.h)("reportAppealsUrl", "production", "global"), _ = (0, o.jsx)(aS.U, {
                children: p("MomentsTable.Header.Status")
            }), D = 3 + 2 * !!C + +!!T + 3 * !!w;
            return (0, o.jsx)("div", {
                className: v,
                children: (0, o.jsx)("div", {
                    className: (0, N.q)(x, "flex flex-col gap-xlarge width-full self-stretch"),
                    children: (0, o.jsxs)("div", {
                        className: "flex flex-col gap-y-medium width-full",
                        children: [(0, o.jsxs)(aS.s, {
                            className: "width-full",
                            variant: "Framed",
                            children: [(0, o.jsx)(aS.E, {
                                children: (0, o.jsxs)(aS.N, {
                                    children: [(0, o.jsx)(aS.U, {
                                        children: p("MomentsTable.Header.Moments")
                                    }), C ? (0, o.jsxs)(o.Fragment, {
                                        children: [(0, o.jsx)(aS.U, {
                                            children: p("MomentsTable.Header.ExperienceName")
                                        }), (0, o.jsx)(aS.U, {
                                            children: p("MomentsTable.Header.Description")
                                        })]
                                    }) : null, T ? (0, o.jsx)(aS.U, {
                                        children: p("CreateMomentModal.LanguageInput.Label")
                                    }) : null, w ? (0, o.jsxs)(o.Fragment, {
                                        children: [(0, o.jsx)(aS.U, {
                                            children: p("MomentsTable.Header.Description")
                                        }), (0, o.jsx)(aS.U, {
                                            children: h(ei.f.AppealsPortal, "Label.UploadTime")
                                        }), (0, o.jsx)(aS.U, {
                                            children: p("TableHeader.Reason")
                                        }), _, (0, o.jsx)(aS.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    }) : (0, o.jsxs)(o.Fragment, {
                                        children: [_, (0, o.jsx)(aS.U, {
                                            align: "end",
                                            children: " "
                                        })]
                                    })]
                                })
                            }), (0, o.jsx)(aS.z, {
                                children: 0 === j.length ? (0, o.jsx)(aS.N, {
                                    children: (0, o.jsx)(aS.d, {
                                        colSpan: D,
                                        align: "center",
                                        className: "padding-y-xxlarge",
                                        children: u && y !== eP ? (0, o.jsx)(Q.f, {
                                            ariaLabel: p("Label.Loading"),
                                            size: "Medium",
                                            variant: "Indeterminate"
                                        }) : (0, o.jsx)("span", {
                                            className: "text-body-medium content-muted block padding-y-xxlarge",
                                            "data-testid": "moments-table-empty-filter-message",
                                            children: p(aV[y])
                                        })
                                    })
                                }) : P.map(e => (0, o.jsx)(aG, {
                                    moment: e,
                                    editLabel: R,
                                    publishingDraftId: r,
                                    isPublishDisabled: s,
                                    showMomentDetailColumns: C,
                                    showContentLanguageColumn: T,
                                    showModerationColumns: w,
                                    moreDetailsLabel: U,
                                    reportAppealsUrl: O,
                                    statusLabel: b(e.status),
                                    onEditMoment: n,
                                    onDescriptionBlur: A,
                                    onPublishMoment: a
                                }, nV(e)))
                            })]
                        }), j.length > 0 ? (0, o.jsx)(aS.c, {
                            paginationAriaLabel: "Pagination",
                            page: S,
                            rowsPerPage: M,
                            totalRows: j.length,
                            rowsPerPageOptions: az,
                            onPageChange: L,
                            onRowsPerPageChange: k
                        }) : null]
                    })
                })
            })
        }, [ei.f.Creations, ei.f.Controls, ei.f.NotApproved, ei.f.AppealsPortal, ei.f.OAuth]),
        aK = (0, f.K)(e => {
            let {
                onRetry: t
            } = e, {
                translate: n
            } = (0, f.A)();
            return (0, o.jsx)(eI.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Error",
                hasCloseAffordance: !1,
                primaryActionLabel: n("Action.FailedToLoadPage"),
                onPrimaryAction: t,
                "data-testid": "moments-creator-eligibility-error-banner",
                children: (0, o.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, o.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: n("Heading.GenericError")
                    }), (0, o.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: n("Message.FailedToLoadPage")
                    })]
                })
            })
        }, [ei.f.Error]);
    var aH = e.i(917852);
    let aW = () => {
            window.open(aH.Y, "_blank", "noopener,noreferrer")
        },
        aX = (0, f.K)(() => {
            let {
                translate: e
            } = (0, f.A)();
            return (0, o.jsx)(eI.f, {
                className: "width-full",
                variant: "Feedback",
                severity: "Warning",
                hasCloseAffordance: !1,
                primaryActionLabel: e("Label.VerifyId"),
                onPrimaryAction: aW,
                "data-testid": "moments-id-verification-banner",
                children: (0, o.jsxs)("div", {
                    className: "flex flex-col gap-xsmall",
                    children: [(0, o.jsx)("span", {
                        className: "text-label-medium content-emphasis",
                        children: e("Heading.MomentsIdVerificationRequired")
                    }), (0, o.jsx)("span", {
                        className: "text-body-medium content-default",
                        children: e("Message.MomentsIdVerificationRequired")
                    })]
                })
            })
        }, [ei.f.Creations]),
        aY = () => {
            var e;
            (() => {
                let {
                    user: e
                } = (0, G.f)(), t = null == e ? void 0 : e.id;
                (0, l.useEffect)(() => () => {
                    void 0 !== t && (() => {
                        for (let e of eO.keys()) {
                            let t = eO.get(e);
                            t && (URL.revokeObjectURL(t.thumbnailUrl), URL.revokeObjectURL(t.videoUrl), eO.delete(e))
                        }
                    })()
                }, [t])
            })();
            let {
                translate: t
            } = (0, f.A)(), {
                user: n
            } = (0, G.f)(), i = null == n ? void 0 : n.id, {
                data: a,
                isLoading: r,
                isError: s,
                refetch: u
            } = (0, as.C)(), d = null != (e = null == a ? void 0 : a.creatorEligibility.includes(ao._.IdVerified)) && e, c = r || s || !d, m = !r && !s && !d, p = (0, l.useCallback)(() => {
                u()
            }, [u]), [h, v] = (0, l.useState)(!1), [x, y] = (0, l.useState)(null), [g, b] = (0, l.useState)({}), {
                moments: I,
                updateMoment: w,
                removeMoment: C
            } = e4(), {
                publishMoment: T,
                publishingDraftId: j,
                isPublishing: S
            } = function() {
                var e;
                let {
                    translate: t
                } = (0, f.A)(), {
                    locale: n
                } = (0, f.z)(), i = nz(), {
                    user: a
                } = (0, G.f)(), r = null == a ? void 0 : a.id, {
                    mutateAsync: o,
                    isPending: s,
                    variables: u
                } = (0, e7.f)({
                    mutationFn: async e => {
                        let {
                            moment: a
                        } = e;
                        if (null == r) throw Error("Authenticated user is required to publish a moment");
                        let o = await eK(r, a.draftId);
                        if (!o) throw Error("Local moment video is required before publishing");
                        return await nR({
                            moment: a,
                            file: o,
                            userId: r,
                            uiLocale: n,
                            sendVideoContentLanguage: i,
                            displayName: t("Label.PublishMomentDisplayName") || "Creator Hub Moment"
                        }), a
                    }
                });
                return {
                    publishMoment: (0, l.useCallback)(e => o({
                        moment: e
                    }), [o]),
                    publishingDraftId: s && null != (e = null == u ? void 0 : u.moment.draftId) ? e : null,
                    isPublishing: s
                }
            }(), M = (0, l.useRef)(!1), {
                deleteMoment: E,
                deletingMomentKey: k
            } = function() {
                let {
                    user: e
                } = (0, G.f)(), t = (0, e5.d)(), n = null == e ? void 0 : e.id, i = nq(), {
                    mutateAsync: a,
                    isPending: r,
                    variables: o
                } = (0, e7.f)({
                    mutationFn: e => {
                        let {
                            moment: t
                        } = e;
                        return nc({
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
                            e.setQueryData(nG(t, i), e => (null == e ? void 0 : e.pages.length) ? {
                                ...e,
                                pages: e.pages.map(e => ({
                                    ...e,
                                    moments: e.moments.filter(e => nV(e) !== n)
                                }))
                            } : e)
                        }(t, n, nV(r), i)
                    }
                });
                return {
                    deleteMoment: (0, l.useCallback)(e => a({
                        moment: e
                    }), [a]),
                    deletingMomentKey: r && null != o ? nV(o.moment) : null,
                    isDeleting: r
                }
            }(), {
                statusTab: P
            } = nK(), A = nB(), {
                serverMoments: L,
                isAllServerMomentsLoaded: N,
                hasNextPage: R,
                fetchNextPage: U,
                error: O,
                isPending: _,
                isFetchingNextPage: D,
                isFetchNextPageError: q,
                errorUpdatedAt: z,
                loadedPageCount: V,
                refetch: F,
                serverPageSize: B
            } = function() {
                var e;
                let t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 25,
                    {
                        data: n,
                        error: i,
                        isPending: a,
                        refetch: r,
                        fetchNextPage: o,
                        hasNextPage: s,
                        isFetchingNextPage: u,
                        isFetchNextPageError: d,
                        errorUpdatedAt: c
                    } = function() {
                        let {
                            user: e
                        } = (0, G.f)(), t = null == e ? void 0 : e.id, n = nq();
                        return (0, e3.f)({
                            queryKey: nG(t, n),
                            queryFn: null != t ? e => {
                                let {
                                    pageParam: i
                                } = e;
                                return nu(t, i, n)
                            } : e8.V,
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
                    m = (0, l.useMemo)(() => n ? function(e) {
                        let t = new Map;
                        for (let n of e)
                            for (let e of n.moments) t.set(nV(e), e);
                        return [...t.values()]
                    }(n.pages) : ad, [n]),
                    p = null != (e = null == n ? void 0 : n.pages.length) ? e : 0,
                    f = (0, l.useCallback)(() => {
                        o({
                            cancelRefetch: !1,
                            throwOnError: !1
                        })
                    }, [o]),
                    h = s && !d;
                (0, au.f)({
                    hasNextPage: h,
                    fetchNextPage: f,
                    disabled: a
                });
                let v = !h && !a && !u;
                return (0, l.useMemo)(() => ({
                    serverMoments: m,
                    isAllServerMomentsLoaded: v,
                    hasNextPage: h,
                    fetchNextPage: f,
                    error: i,
                    isPending: a,
                    isFetchingNextPage: u,
                    isFetchNextPageError: d,
                    errorUpdatedAt: c,
                    loadedPageCount: p,
                    refetch: r,
                    serverPageSize: t
                }), [h, i, f, v, d, u, a, c, p, r, m, t])
            }(), K = A && P === eP, {
                data: H,
                isPending: W,
                error: X,
                refetch: Y
            } = function(e) {
                let {
                    enabled: t
                } = e, {
                    user: n
                } = (0, G.f)(), i = null == n ? void 0 : n.id;
                return (0, e6.f)({
                    queryKey: ["userViolations", i],
                    queryFn: null != i && t ? () => nM(i) : e8.V,
                    staleTime: 1 / 0,
                    retry: !1
                })
            }({
                enabled: K
            }), J = (0, l.useMemo)(() => (null != H ? H : []).map(ap), [H]), Z = (0, l.useCallback)(() => {
                Y()
            }, [Y]);
            (0, l.useEffect)(() => {
                X && t4(tQ.ListViolations, X, {
                    userId: i
                })
            }, [i, X]);
            let $ = (0, l.useMemo)(() => [...L, ...I].map(e => {
                    let t = g[nV(e)];
                    return t ? {
                        ...e,
                        ...t
                    } : e
                }), [I, g, L]),
                ee = (0, l.useMemo)(() => {
                    let e = $.filter(e => e.status !== eP);
                    return K ? [...e, ...J] : e
                }, [K, J, $]),
                en = ee.length > 0,
                ei = (0, l.useRef)(0);
            (0, l.useEffect)(() => {
                !O || _ || q || z <= ei.current || (ei.current = z, t4(tQ.ListMoments, O, {
                    userId: i,
                    pageCount: V
                }))
            }, [O, z, q, _, V, i]);
            let ea = (0, l.useRef)(!1);
            (0, l.useEffect)(() => {
                if (!q || D) {
                    ea.current = !1;
                    return
                }
                O && !ea.current && (ea.current = !0, t4(tQ.FetchNextPage, O, {
                    userId: i,
                    pageCount: V
                }))
            }, [O, q, D, V, i]);
            let er = (0, l.useMemo)(() => {
                    var e;
                    if (!x) return null;
                    let t = nV(x);
                    return null != (e = $.find(e => nV(e) === t)) ? e : x
                }, [x, $]),
                eo = (0, l.useCallback)(e => {
                    y(e), v(!0)
                }, []),
                el = (0, l.useCallback)(e => {
                    v(e), e || y(null)
                }, []),
                es = (0, l.useCallback)(() => {
                    F()
                }, [F]),
                eu = (0, l.useCallback)(() => {
                    (0, al.c)({
                        title: t("Message.MomentPublishedError")
                    })
                }, [t]),
                ed = (0, l.useCallback)(() => {
                    (0, al.c)({
                        title: t("Message.MomentUploading")
                    })
                }, [t]),
                ec = (0, l.useCallback)(() => {
                    (0, al.c)({
                        title: t("Message.MomentProcessing")
                    })
                }, [t]),
                em = (0, l.useCallback)(() => {
                    (0, al.c)({
                        title: t("Message.MomentDeletedError")
                    })
                }, [t]),
                ep = (0, l.useCallback)(async e => {
                    let t = e.status === ek,
                        n = nV(e),
                        a = {
                            ...t ? {
                                draftId: e.draftId
                            } : {
                                momentId: e.momentId,
                                feedItemId: e.feedItemId
                            },
                            experienceId: af(e),
                            isLocalMoment: t,
                            userId: i
                        };
                    t3(tQ.DeleteMoment, a);
                    try {
                        e.status === ek ? C(e.draftId) : await E(e), b(e => {
                            if (!(n in e)) return e;
                            let {
                                [n]: t, ...i
                            } = e;
                            return i
                        }), v(!1), y(null), t7(tQ.DeleteMoment, a)
                    } catch (e) {
                        t4(tQ.DeleteMoment, e, a), em()
                    }
                }, [E, C, em, i]),
                ef = (0, l.useCallback)((e, t) => {
                    if (e.status === ek) return void w(e.draftId, t);
                    let n = nV(e),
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
                eh = (0, l.useCallback)(async e => {
                    if (M.current || S || c) return;
                    let t = I.find(t => t.draftId === e);
                    if (!t) return;
                    M.current = !0;
                    let n = {
                        draftId: e,
                        experienceId: af(t),
                        isLocalMoment: !0,
                        userId: i
                    };
                    t3(tQ.PublishMoment, n), ed();
                    try {
                        await T(t), C(e), v(!1), y(null), t7(tQ.PublishMoment, n), ec()
                    } catch (e) {
                        t4(tQ.PublishMoment, e, n), eu()
                    } finally {
                        M.current = !1
                    }
                }, [c, S, I, T, C, eu, ed, ec, i]),
                ev = (0, l.useCallback)(e => {
                    e.status === ek && eh(e.draftId)
                }, [eh]);
            return K && X ? (0, o.jsx)(et.f, {
                onReload: Z
            }) : K && W ? (0, o.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, o.jsx)(Q.f, {
                    ariaLabel: t("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : !O || P === ek || K || en ? !_ || K || en ? (0, o.jsxs)("div", {
                className: "flex grow-1 flex-col gap-medium self-stretch width-full",
                children: [s ? (0, o.jsx)(aK, {
                    onRetry: p
                }) : null, m ? (0, o.jsx)(aX, {}) : null, en || K || !N ? (0, o.jsx)(aB, {
                    moments: ee,
                    isLoadingMoreMoments: !N,
                    hasNextPage: R,
                    fetchNextPage: U,
                    serverPageSize: B,
                    onEditMoment: eo,
                    onMomentMetadataChange: ef,
                    onPublishMoment: eh,
                    publishingDraftId: j,
                    isPublishDisabled: c
                }) : (0, o.jsx)("div", {
                    className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                    children: (0, o.jsx)(aT, {
                        onCreateClick: ic
                    })
                }), (0, o.jsx)(aI, {
                    moment: er,
                    open: h,
                    onOpenChange: el,
                    onMomentMetadataChange: ef,
                    onDelete: er ? ep : void 0,
                    onPublish: (null == er ? void 0 : er.status) === ek ? ev : void 0,
                    publishingDraftId: j,
                    deletingMomentKey: k,
                    isPublishDisabled: c
                }, er ? nV(er) : void 0)]
            }) : (0, o.jsx)("div", {
                className: "flex grow-1 flex-col items-center justify-center self-stretch width-full",
                children: (0, o.jsx)(Q.f, {
                    ariaLabel: t("Label.Loading"),
                    size: "Large",
                    variant: "Indeterminate"
                })
            }) : (0, o.jsx)(et.f, {
                onReload: es
            })
        };
    var aJ = e.i(67243);
    let aZ = {
            width: "100%",
            height: "100%"
        },
        aQ = (0, aJ.f)()(e => ({
            section: {
                ...aZ
            },
            container: {
                ...aZ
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
        a$ = (0, Y.default)(() => e.A(202045), {
            loadableGenerated: {
                modules: [623728]
            },
            ssr: !1
        }),
        a0 = (0, Y.default)(() => e.A(378869), {
            loadableGenerated: {
                modules: [518808]
            },
            ssr: !1
        }),
        a1 = (0, Y.default)(() => e.A(580854), {
            loadableGenerated: {
                modules: [427685]
            },
            ssr: !1
        }),
        a2 = (0, Y.default)(() => e.A(378864), {
            loadableGenerated: {
                modules: [48220]
            },
            ssr: !1
        }),
        a4 = (0, Y.default)(() => e.A(114198), {
            loadableGenerated: {
                modules: [595604]
            },
            ssr: !1
        }),
        a5 = (0, Y.default)(() => e.A(558217), {
            loadableGenerated: {
                modules: [333771]
            },
            ssr: !1
        }),
        a8 = (0, Y.default)(() => e.A(546234), {
            loadableGenerated: {
                modules: [82873]
            },
            ssr: !1
        }),
        a3 = (0, Y.default)(() => e.A(85397), {
            loadableGenerated: {
                modules: [973472]
            },
            ssr: !1
        }),
        a7 = (0, Y.default)(() => e.A(890748), {
            loadableGenerated: {
                modules: [835459]
            },
            ssr: !1
        }),
        a6 = (0, Y.default)(() => e.A(68996), {
            loadableGenerated: {
                modules: [565869]
            },
            ssr: !1
        }),
        a9 = (0, Y.default)(() => e.A(441969), {
            loadableGenerated: {
                modules: [415945]
            },
            ssr: !1
        }),
        re = (0, Y.default)(() => e.A(481709), {
            loadableGenerated: {
                modules: [947274]
            },
            ssr: !1
        }),
        rt = (0, Y.default)(() => e.A(272047), {
            loadableGenerated: {
                modules: [616027]
            },
            ssr: !1
        });

    function rn(e) {
        let t = (0, x.d)(e);
        return void 0 === t ? v.f.MyExperiences : (0, ea.s)(v.f, t) ? t : v.f.MyExperiences
    }
    let ri = (0, f.K)(e => {
            let {
                creationsSection: t = T.R.Experiences,
                currentGroup: n,
                currentUser: i
            } = e, a = (0, m.useRouter)(), [r, s] = (0, en.f)(["activeTab", "filterIndex"]), u = (0, l.useMemo)(() => {
                var e;
                return {
                    ...r,
                    activeTab: null != (e = r.activeTab) ? e : (0, T.O)(t)
                }
            }, [r, t]), d = (0, T.n)(r.activeTab), c = (0, l.useMemo)(() => {
                if (void 0 !== d && d !== t) return {
                    pathname: T.b[d],
                    query: a.query
                };
                let e = (0, T.f)(t);
                if (null == r.activeTab && void 0 !== e.activeTab) return {
                    pathname: T.b[t],
                    query: {
                        ...e,
                        ...a.query
                    }
                }
            }, [d, r.activeTab, a.query, t]), p = void 0 !== c;
            (0, l.useEffect)(() => {
                c && a.replace(c)
            }, [c, a]);
            let h = (0, l.useCallback)(e => {
                    var n;
                    if ((null != (n = (0, T.n)(e.activeTab)) ? n : t) === t) return void s(e);
                    let i = (0, x.d)(a.query.groupId);
                    a.push((0, T.p)({
                        ...e,
                        groupId: i
                    }))
                }, [a, t, s]),
                {
                    resetAllFilters: y
                } = (0, ey.f)(),
                {
                    isFetched: w
                } = (0, g._)(),
                {
                    isResolving: j
                } = (0, l.useContext)(F),
                S = C(),
                M = (0, ij.f)(),
                E = (0, iS.f)(),
                {
                    translate: k,
                    ready: P
                } = (0, f.A)(),
                A = (0, l.useRef)(void 0),
                L = (0, l.useMemo)(() => [], []),
                N = (0, ef.z)(u.activeTab),
                R = function(e) {
                    let t = (0, x.d)(e);
                    if (void 0 !== t && (0, ea.s)(v.f, t)) return t !== v.f.Showcase && eu(t) ? t : void 0
                }(u.activeTab),
                U = N || (0, ef.q)(u.activeTab) || void 0 !== R,
                O = (0, l.useMemo)(() => I.f.getMenuState(U ? (0, ef.e)(u.activeTab) : rn(u.activeTab), L), [u.activeTab, L, U]);
            (0, l.useEffect)(() => {
                !p && (0, ef.q)(u.activeTab) && s({
                    activeTab: (0, ef.c)(ef.X),
                    filterIndex: 0
                })
            }, [p, u.activeTab, s]);
            let {
                categories: _,
                isLoading: D,
                isError: q,
                refetch: z
            } = (0, el.U)(void 0 !== R);
            (0, l.useEffect)(() => {
                if (p || void 0 === R || D || q) return;
                let e = (0, x.d)(u.filterIndex);
                s(function(e, t, n) {
                    var i;
                    if (e === v.f.AvatarLooks) return {
                        activeTab: (0, ef.c)(ef.w),
                        filterIndex: 0
                    };
                    if (e === v.f.AllCatalogAsset) return {
                        activeTab: (0, ef.c)(ef.X),
                        filterIndex: void 0 !== t && Number.isInteger(t) && t > 0 ? t : 0
                    };
                    let a = null != (i = ec.w[e]) ? i : [],
                        r = a[(0, em.f)(t, a) && null != t ? t : 0],
                        o = r ? void 0 !== r.lookType ? eh(r) : void 0 !== r.assetType ? r.assetType : void 0 !== r.bundleType ? (0, ed.L)(r.bundleType) : void 0 : void 0;
                    if (void 0 === o) return ex;
                    for (let e of n) {
                        let t = (0, ep.R)(e);
                        if (0 === t.length) {
                            if (ev(e) === o) return {
                                activeTab: (0, ef.c)(e.key),
                                filterIndex: 0
                            }
                        } else {
                            let n = t.findIndex(t => (function(e, t) {
                                if (void 0 !== t.lookType) return eh(t);
                                let n = e.children.find(e => e.webStableId === t.taxonomy);
                                return n ? (0, ed.T)(n) : void 0
                            })(e, t) === o);
                            if (n >= 0) return {
                                activeTab: (0, ef.c)(e.key),
                                filterIndex: n
                            }
                        }
                    }
                    return ex
                }(R, void 0 === e ? void 0 : Number(e), _), {
                    skipHistory: !0
                })
            }, [R, D, q, _, u.filterIndex, p, s]);
            let V = (0, l.useMemo)(() => b.U.filter(e => !L.includes(e.type)), [L]),
                {
                    classes: {
                        section: G,
                        container: B
                    }
                } = aQ(),
                K = (0, l.useCallback)(e => {
                    if (O.menuItem === e.menuItem && O.submenuItem === e.submenuItem) return;
                    let t = I.f.getAssetType(e);
                    O.menuItem !== e.menuItem && eu(t) ? h({
                        activeTab: ef.a,
                        filterIndex: 0
                    }) : h({
                        activeTab: t,
                        filterIndex: void 0
                    })
                }, [O.menuItem, O.submenuItem, h]),
                H = (0, l.useMemo)(() => {
                    let e = rn(u.activeTab);
                    if (void 0 === S && e === v.f.Moments || void 0 === E && e === v.f.Showcase || p) return O;
                    let t = rn(u.activeTab) === v.f.TextDocument;
                    if (void 0 === M && t) return O;
                    let i = I.f.getValidMenuState(V, O, n, void 0, void 0, S, E, M);
                    if (i !== O) {
                        if (!N) {
                            let e = I.f.getAssetType(i);
                            h(eu(e) ? {
                                activeTab: ef.a,
                                filterIndex: 0
                            } : {
                                activeTab: e,
                                filterIndex: void 0
                            })
                        }
                        return i
                    }
                    return O
                }, [V, O, N, u.activeTab, n, S, M, E, p, h]),
                W = (0, l.useMemo)(() => I.f.getAssetType(H), [H]);
            (0, l.useEffect)(() => {
                if (void 0 === A.current) {
                    A.current = W;
                    return
                }
                let e = A.current;
                e !== W && (A.current = W, (0, eg.c)(e, M) && (0, eg.c)(W, M) || y())
            }, [W, M, y]);
            let X = (0, eg.c)(W, M),
                Y = (0, l.useMemo)(() => {
                    var e, t;
                    return X ? (0, o.jsx)(re, {
                        groupId: null == n ? void 0 : n.id,
                        useTabNavigationSpacing: !1,
                        userId: null == i ? void 0 : i.id
                    }) : W === v.f.Decal ? (0, o.jsx)(a1, {
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.Animation ? (0, o.jsx)(a0, {
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.Audio || W === v.f.Video ? (0, o.jsx)(a2, {
                        mediaAssetType: W,
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.Plugin ? (0, o.jsx)(a8, {
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.Model ? (0, o.jsx)(a5, {
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.MeshPart ? (0, o.jsx)(a4, {
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.TextDocument ? (0, o.jsx)("div", {
                        className: "flex justify-center items-center padding-y-xxlarge",
                        children: (0, o.jsx)(Q.f, {
                            ariaLabel: k("Label.Loading"),
                            size: "Large",
                            variant: "Indeterminate"
                        })
                    }) : W === v.f.ShareLink ? (0, o.jsx)(a6, {}) : W === v.f.Moments ? (0, o.jsx)(aY, {}) : W === v.f.AssetPermissionRequests ? (0, o.jsx)(rt, {}) : W === v.f.Showcase ? (0, o.jsx)(a3, {
                        groupId: null == n ? void 0 : n.id
                    }) : eu(W) ? (0, o.jsx)(a$, {
                        assetType: W,
                        groupId: null == n ? void 0 : n.id
                    }) : W === v.f.Image || W === v.f.Mesh ? (0, o.jsx)(a7, {
                        primitiveAssetType: W,
                        groupId: null == n ? void 0 : n.id
                    }) : (0, o.jsx)(a9, {
                        assetType: W,
                        creatorType: (null == n ? void 0 : n.id) ? J.W.Group : J.W.User,
                        creatorTargetId: null != (e = null != (t = null == n ? void 0 : n.id) ? t : null == i ? void 0 : i.id) ? e : 0,
                        isTelemetryReady: w && P && !j && (null == i ? void 0 : i.id) !== void 0 && rn(u.activeTab) === W
                    })
                }, [W, null == n ? void 0 : n.id, null == i ? void 0 : i.id, X, k, w, P, j, u.activeTab]);
            return (0, o.jsxs)(eo.U, {
                children: [(0, o.jsx)(Z.i, {
                    title: (0, Z.t)(H.submenuItem ? k(H.submenuItem.nameKey) : k(H.menuItem.nameKey)),
                    breadcrumb: (0, Z.A)(k("Heading.Creations"), k(H.menuItem.nameKey), H.submenuItem ? k(H.submenuItem.nameKey) : void 0)
                }), (0, o.jsx)("section", {
                    className: G,
                    children: (0, o.jsxs)($.f, {
                        container: !0,
                        direction: "column",
                        className: B,
                        children: [(0, o.jsx)(er.f, {}), (0, o.jsx)(ee.J, {
                            trackingPage: ee.e.Creations
                        }), void 0 !== R && q && !p ? (0, o.jsx)(et.f, {
                            onReload: z
                        }) : void 0 !== R || p ? (0, o.jsx)("div", {
                            className: "flex justify-center items-center padding-y-xxlarge",
                            children: (0, o.jsx)(Q.f, {
                                ariaLabel: k("Label.Loading"),
                                size: "Large",
                                variant: "Indeterminate"
                            })
                        }) : (0, o.jsxs)(o.Fragment, {
                            children: [!X && (0, o.jsx)(ar, {
                                menuState: H,
                                onMenuStateChange: K,
                                group: n
                            }), Y]
                        })]
                    })
                })]
            })
        }, [ei.f.AssetTypes, ei.f.Controls, ei.f.Creations, ei.f.Error, ei.f.Navigation, ei.f.ShareLinksManagement, ei.f.ExperienceReleases, ei.f.Taxonomy]),
        ra = e => {
            let {
                creationsSection: t
            } = e, n = (0, g.W)(), {
                user: i
            } = (0, G.f)();
            return (0, o.jsx)(X, {
                children: (0, o.jsx)(ri, {
                    creationsSection: t,
                    currentGroup: n,
                    currentUser: i
                })
            })
        },
        rr = e => {
            let {
                children: t
            } = e;
            return (0, o.jsx)(d.f, {
                title: (0, o.jsx)(V, {}),
                secondaryRail: (0, o.jsx)(k, {}),
                secondarySize: "small",
                noBreadCrumbs: !0,
                children: t
            })
        };
    e.s(["U", 0, e => {
        let {
            creationsSection: t
        } = e, {
            isResolving: n
        } = (0, c.f)(), i = (0, l.useMemo)(() => ({
            isResolving: n
        }), [n]);
        return (0, o.jsx)(u.f, {
            children: (0, o.jsx)(s.U, {
                children: (0, o.jsx)(F.Provider, {
                    value: i,
                    children: (0, o.jsx)(ra, {
                        creationsSection: t
                    })
                })
            })
        })
    }, "g", 0, e => (0, o.jsx)(rr, {
        children: e
    })], 869551)
}]);

//# debugId=8ed2083f-5a47-cac1-0abb-f187cac8eaa4
//# sourceMappingURL=0rf9ru6r2ezax.js.map