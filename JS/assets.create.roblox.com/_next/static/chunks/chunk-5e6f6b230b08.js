;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "a482a69c-8776-0bf5-b38c-8376495e588a")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 210984, (e, t, o) => {
    "use strict";
    Object.defineProperty(o, "__esModule", {
        value: !0
    });
    var s = {
        default: function() {
            return b
        },
        defaultHead: function() {
            return u
        }
    };
    for (var r in s) Object.defineProperty(o, r, {
        enumerable: !0,
        get: s[r]
    });
    let n = e.r(85038),
        i = e.r(374156),
        l = e.r(785517),
        a = i._(e.r(643766)),
        c = n._(e.r(79417)),
        p = e.r(521418);

    function u() {
        return [(0, l.jsx)("meta", {
            charSet: "utf-8"
        }, "charset"), (0, l.jsx)("meta", {
            name: "viewport",
            content: "width=device-width"
        }, "viewport")]
    }

    function d(e, t) {
        return "string" == typeof t || "number" == typeof t ? e : t.type === a.default.Fragment ? e.concat(a.default.Children.toArray(t.props.children).reduce((e, t) => "string" == typeof t || "number" == typeof t ? e : e.concat(t), [])) : e.concat(t)
    }
    let m = ["name", "httpEquiv", "charSet", "itemProp"];

    function h(e) {
        let t, o, s, r;
        return e.reduce(d, []).reverse().concat(u().reverse()).filter((t = new Set, o = new Set, s = new Set, r = {}, e => {
            let n = !0,
                i = !1;
            if (e.key && "number" != typeof e.key && e.key.indexOf("$") > 0) {
                i = !0;
                let o = e.key.slice(e.key.indexOf("$") + 1);
                t.has(o) ? n = !1 : t.add(o)
            }
            switch (e.type) {
                case "title":
                case "base":
                    o.has(e.type) ? n = !1 : o.add(e.type);
                    break;
                case "meta":
                    for (let t = 0, o = m.length; t < o; t++) {
                        let o = m[t];
                        if (e.props.hasOwnProperty(o))
                            if ("charSet" === o) s.has(o) ? n = !1 : s.add(o);
                            else {
                                let t = e.props[o],
                                    s = r[o] || new Set;
                                ("name" !== o || !i) && s.has(t) ? n = !1 : (s.add(t), r[o] = s)
                            }
                    }
            }
            return n
        })).reverse().map((e, t) => {
            let o = e.key || t;
            return a.default.cloneElement(e, {
                key: o
            })
        })
    }
    let b = function(e) {
        let {
            children: t
        } = e, o = (0, a.useContext)(p.HeadManagerContext);
        return (0, l.jsx)(c.default, {
            reduceComponentsToState: h,
            headManager: o,
            children: t
        })
    };
    ("function" == typeof o.default || "object" == typeof o.default && null !== o.default) && void 0 === o.default.__esModule && (Object.defineProperty(o.default, "__esModule", {
        value: !0
    }), Object.assign(o.default, o), t.exports = o.default)
}, 79417, (e, t, o) => {
    "use strict";
    Object.defineProperty(o, "__esModule", {
        value: !0
    }), Object.defineProperty(o, "default", {
        enumerable: !0,
        get: function() {
            return l
        }
    });
    let s = e.r(643766),
        r = "u" < typeof window,
        n = r ? () => {} : s.useLayoutEffect,
        i = r ? () => {} : s.useEffect;

    function l(e) {
        let {
            headManager: t,
            reduceComponentsToState: o
        } = e;

        function l() {
            if (t && t.mountedInstances) {
                let e = s.Children.toArray(Array.from(t.mountedInstances).filter(Boolean));
                t.updateHead(o(e))
            }
        }
        if (r) {
            var a;
            null == t || null == (a = t.mountedInstances) || a.add(e.children), l()
        }
        return n(() => {
            var o;
            return null == t || null == (o = t.mountedInstances) || o.add(e.children), () => {
                var o;
                null == t || null == (o = t.mountedInstances) || o.delete(e.children)
            }
        }), n(() => (t && (t._pendingUpdate = l), () => {
            t && (t._pendingUpdate = l)
        })), i(() => (t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null), () => {
            t && t._pendingUpdate && (t._pendingUpdate(), t._pendingUpdate = null)
        })), null
    }
}, 761243, (e, t, o) => {
    t.exports = e.r(210984)
}, 764665, e => {
    "use strict";
    var t = e.i(913826);
    e.s(["z", 0, t])
}, 899196, e => {
    "use strict";
    var t = e.i(913826);
    e.s(["z", 0, t])
}, 315353, e => {
    "use strict";
    var t = e.i(913826);
    e.s(["z", 0, t])
}, 57504, e => {
    "use strict";
    var t = e.i(913826);
    e.s(["z", 0, t])
}, 26734, e => {
    "use strict";
    var t = e.i(225226),
        o = e.i(643766),
        s = e.i(231543),
        r = e.i(433659),
        n = e.i(179183),
        i = e.i(535545),
        l = e.i(370961),
        a = e.i(219155),
        c = e.i(677484),
        p = e.i(785517),
        u = e.i(365434),
        d = e.i(268953),
        m = e.i(657698),
        h = e.i(908257),
        b = e.i(611785),
        v = e.i(839592),
        g = e.i(49167);
    e.i(648335), e.i(170418);
    var f = e.i(274438),
        x = e.i(550934);

    function y(e) {
        return e.substring(2).toLowerCase()
    }

    function w(e) {
        let {
            children: t,
            disableReactTree: s = !1,
            mouseEvent: r = "onClick",
            onClickAway: n,
            touchEvent: i = "onTouchEnd"
        } = e, a = o.useRef(!1), c = o.useRef(null), u = o.useRef(!1), d = o.useRef(!1);
        o.useEffect(() => (setTimeout(() => {
            u.current = !0
        }, 0), () => {
            u.current = !1
        }), []);
        let m = (0, b.u)((0, v.g)(t), c),
            h = (0, l.u)(e => {
                let t = d.current;
                d.current = !1;
                let o = (0, g.o)(c.current);
                if (!(!u.current || !c.current || "clientX" in e && (o.documentElement.clientWidth < e.clientX || o.documentElement.clientHeight < e.clientY))) {
                    if (a.current) return void(a.current = !1);
                    (e.composedPath ? e.composedPath().indexOf(c.current) > -1 : !o.documentElement.contains(e.target) || c.current.contains(e.target)) || !s && t || n(e)
                }
            }),
            f = e => o => {
                d.current = !0;
                let s = t.props[e];
                s && s(o)
            },
            x = {
                ref: m
            };
        return !1 !== i && (x[i] = f(i)), o.useEffect(() => {
            if (!1 !== i) {
                let e = y(i),
                    t = (0, g.o)(c.current),
                    o = () => {
                        a.current = !0
                    };
                return t.addEventListener(e, h), t.addEventListener("touchmove", o), () => {
                    t.removeEventListener(e, h), t.removeEventListener("touchmove", o)
                }
            }
        }, [h, i]), !1 !== r && (x[r] = f(r)), o.useEffect(() => {
            if (!1 !== r) {
                let e = y(r),
                    t = (0, g.o)(c.current);
                return t.addEventListener(e, h), () => {
                    t.removeEventListener(e, h)
                }
            }
        }, [h, r]), (0, p.jsx)(o.Fragment, {
            children: o.cloneElement(t, x)
        })
    }

    function S(e) {
        return (0, r.g)("MuiSnackbarContent", e)
    }(0, c.g)("MuiSnackbarContent", ["root", "message", "action"]);
    let T = ["action", "className", "message", "role"],
        A = (0, u.s)(f.M, {
            name: "MuiSnackbarContent",
            slot: "Root",
            overridesResolver: (e, t) => t.root
        })(e => {
            let {
                theme: t
            } = e, o = "light" === t.palette.mode ? .8 : .98, s = (0, r.n)(t.palette.background.default, o);
            return (0, n._)({}, t.typography.body2, {
                color: t.vars ? t.vars.palette.SnackbarContent.color : t.palette.getContrastText(s),
                backgroundColor: t.vars ? t.vars.palette.SnackbarContent.bg : s,
                display: "flex",
                alignItems: "center",
                flexWrap: "wrap",
                padding: "6px 16px",
                borderRadius: (t.vars || t).shape.borderRadius,
                flexGrow: 1,
                [t.breakpoints.up("sm")]: {
                    flexGrow: "initial",
                    minWidth: 288
                }
            })
        }),
        P = (0, u.s)("div", {
            name: "MuiSnackbarContent",
            slot: "Message",
            overridesResolver: (e, t) => t.message
        })({
            padding: "8px 0"
        }),
        E = (0, u.s)("div", {
            name: "MuiSnackbarContent",
            slot: "Action",
            overridesResolver: (e, t) => t.action
        })({
            display: "flex",
            alignItems: "center",
            marginLeft: "auto",
            paddingLeft: 16,
            marginRight: -8
        }),
        C = o.forwardRef(function(e, t) {
            let o = (0, d.u)({
                    props: e,
                    name: "MuiSnackbarContent"
                }),
                {
                    action: s,
                    className: i,
                    message: l,
                    role: a = "alert"
                } = o,
                c = (0, r._)(o, T),
                m = (e => {
                    let {
                        classes: t
                    } = e;
                    return (0, u.a)({
                        root: ["root"],
                        action: ["action"],
                        message: ["message"]
                    }, S, t)
                })(o);
            return (0, p.jsxs)(A, (0, n._)({
                role: a,
                square: !0,
                elevation: 6,
                className: (0, u.c)(m.root, i),
                ownerState: o,
                ref: t
            }, c, {
                children: [(0, p.jsx)(P, {
                    className: m.message,
                    ownerState: o,
                    children: l
                }), s ? (0, p.jsx)(E, {
                    className: m.action,
                    ownerState: o,
                    children: s
                }) : null]
            }))
        });

    function U(e) {
        return (0, r.g)("MuiSnackbar", e)
    }(0, c.g)("MuiSnackbar", ["root", "anchorOriginTopCenter", "anchorOriginBottomCenter", "anchorOriginTopRight", "anchorOriginBottomRight", "anchorOriginTopLeft", "anchorOriginBottomLeft"]);
    let I = ["onEnter", "onExited"],
        k = ["action", "anchorOrigin", "autoHideDuration", "children", "className", "ClickAwayListenerProps", "ContentProps", "disableWindowBlurListener", "message", "onBlur", "onClose", "onFocus", "onMouseEnter", "onMouseLeave", "open", "resumeHideDuration", "TransitionComponent", "transitionDuration", "TransitionProps"],
        O = (0, u.s)("div", {
            name: "MuiSnackbar",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: o
                } = e;
                return [t.root, t["anchorOrigin".concat((0, r.a)(o.anchorOrigin.vertical)).concat((0, r.a)(o.anchorOrigin.horizontal))]]
            }
        })(e => {
            let {
                theme: t,
                ownerState: o
            } = e;
            return (0, n._)({
                zIndex: (t.vars || t).zIndex.snackbar,
                position: "fixed",
                display: "flex",
                left: 8,
                right: 8,
                justifyContent: "center",
                alignItems: "center"
            }, "top" === o.anchorOrigin.vertical ? {
                top: 8
            } : {
                bottom: 8
            }, "left" === o.anchorOrigin.horizontal && {
                justifyContent: "flex-start"
            }, "right" === o.anchorOrigin.horizontal && {
                justifyContent: "flex-end"
            }, {
                [t.breakpoints.up("sm")]: (0, n._)({}, "top" === o.anchorOrigin.vertical ? {
                    top: 24
                } : {
                    bottom: 24
                }, "center" === o.anchorOrigin.horizontal && {
                    left: "50%",
                    right: "auto",
                    transform: "translateX(-50%)"
                }, "left" === o.anchorOrigin.horizontal && {
                    left: 24,
                    right: "auto"
                }, "right" === o.anchorOrigin.horizontal && {
                    right: 24,
                    left: "auto"
                })
            })
        }),
        z = o.forwardRef(function(e, t) {
            let s = (0, d.u)({
                    props: e,
                    name: "MuiSnackbar"
                }),
                c = (0, m.u)(),
                b = {
                    enter: c.transitions.duration.enteringScreen,
                    exit: c.transitions.duration.leavingScreen
                },
                {
                    action: v,
                    anchorOrigin: {
                        vertical: g,
                        horizontal: f
                    } = {
                        vertical: "bottom",
                        horizontal: "left"
                    },
                    autoHideDuration: y = null,
                    children: S,
                    className: T,
                    ClickAwayListenerProps: A,
                    ContentProps: P,
                    disableWindowBlurListener: E = !1,
                    message: z,
                    open: R,
                    TransitionComponent: _ = x.G,
                    transitionDuration: j = b,
                    TransitionProps: {
                        onEnter: M,
                        onExited: D
                    } = {}
                } = s,
                L = (0, r._)(s.TransitionProps, I),
                V = (0, r._)(s, k),
                H = (0, n._)({}, s, {
                    anchorOrigin: {
                        vertical: g,
                        horizontal: f
                    },
                    autoHideDuration: y,
                    disableWindowBlurListener: E,
                    TransitionComponent: _,
                    transitionDuration: j
                }),
                F = (e => {
                    let {
                        classes: t,
                        anchorOrigin: o
                    } = e, s = {
                        root: ["root", "anchorOrigin".concat((0, r.a)(o.vertical)).concat((0, r.a)(o.horizontal))]
                    };
                    return (0, u.a)(s, U, t)
                })(H),
                {
                    getRootProps: N,
                    onClickAway: B
                } = function() {
                    let e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        {
                            autoHideDuration: t = null,
                            disableWindowBlurListener: s = !1,
                            onClose: r,
                            open: c,
                            resumeHideDuration: p
                        } = e,
                        u = (0, i.u)();
                    o.useEffect(() => {
                        if (c) return document.addEventListener("keydown", e), () => {
                            document.removeEventListener("keydown", e)
                        };

                        function e(e) {
                            e.defaultPrevented || "Escape" !== e.key && "Esc" !== e.key || null == r || r(e, "escapeKeyDown")
                        }
                    }, [c, r]);
                    let d = (0, l.u)((e, t) => {
                            null == r || r(e, t)
                        }),
                        m = (0, l.u)(e => {
                            r && null != e && u.start(e, () => {
                                d(null, "timeout")
                            })
                        });
                    o.useEffect(() => (c && m(t), u.clear), [c, t, m, u]);
                    let h = u.clear,
                        b = o.useCallback(() => {
                            null != t && m(null != p ? p : .5 * t)
                        }, [t, p, m]);
                    return o.useEffect(() => {
                        if (!s && c) return window.addEventListener("focus", b), window.addEventListener("blur", h), () => {
                            window.removeEventListener("focus", b), window.removeEventListener("blur", h)
                        }
                    }, [s, c, b, h]), {
                        getRootProps: function() {
                            let t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                o = (0, n._)({}, (0, a.e)(e), (0, a.e)(t));
                            return (0, n._)({
                                role: "presentation"
                            }, t, o, {
                                onBlur: e => {
                                    let t = o.onBlur;
                                    null == t || t(e), b()
                                },
                                onFocus: e => {
                                    let t = o.onFocus;
                                    null == t || t(e), h()
                                },
                                onMouseEnter: e => {
                                    let t = o.onMouseEnter;
                                    null == t || t(e), h()
                                },
                                onMouseLeave: e => {
                                    let t = o.onMouseLeave;
                                    null == t || t(e), b()
                                }
                            })
                        },
                        onClickAway: e => {
                            null == r || r(e, "clickaway")
                        }
                    }
                }((0, n._)({}, H)),
                [K, J] = o.useState(!0),
                G = (0, h.u)({
                    elementType: O,
                    getSlotProps: N,
                    externalForwardedProps: V,
                    ownerState: H,
                    additionalProps: {
                        ref: t
                    },
                    className: [F.root, T]
                });
            return !R && K ? null : (0, p.jsx)(w, (0, n._)({
                onClickAway: B
            }, A, {
                children: (0, p.jsx)(O, (0, n._)({}, G, {
                    children: (0, p.jsx)(_, (0, n._)({
                        appear: !0,
                        in: R,
                        timeout: j,
                        direction: "top" === g ? "down" : "up",
                        onEnter: (e, t) => {
                            J(!1), M && M(e, t)
                        },
                        onExited: e => {
                            J(!0), D && D(e)
                        }
                    }, L, {
                        children: S || (0, p.jsx)(C, (0, n._)({
                            message: z,
                            action: v
                        }, P))
                    }))
                }))
            }))
        });
    var R = (0, s.f)({
            name: "Snackbar"
        })(function(e) {
            return {
                root: (0, t._)((0, t._)({
                    boxShadow: e.elevation.overlay
                }, e.border.radius.medium), {
                    backgroundColor: e.palette.background.snackbar,
                    color: e.palette.content.standard
                })
            }
        }),
        _ = (0, o.forwardRef)(function(e, s) {
            var r = e.ContentProps,
                n = e.autoHide,
                i = e.anchorOrigin,
                l = e.className,
                a = e.classes,
                c = (0, t.a)(e, ["ContentProps", "autoHide", "anchorOrigin", "className", "classes"]),
                p = R(void 0, {
                    props: {
                        classes: null == r ? void 0 : r.classes
                    }
                });
            return o.default.createElement(z, (0, t._)({}, c, {
                classes: (0, t._)((0, t._)({}, a), {
                    root: p.cx(null == a ? void 0 : a.root, l)
                }),
                ref: s,
                anchorOrigin: (0, t._)({
                    vertical: "bottom",
                    horizontal: "left"
                }, i),
                autoHideDuration: void 0 !== n && n ? 4e3 : null,
                ContentProps: {
                    classes: p.classes
                }
            }))
        });
    e.s(["S", 0, _])
}, 37819, e => {
    "use strict";
    var t = e.i(805290),
        o = e.i(57504),
        s = e.i(132437),
        r = e.i(623054),
        n = e.i(315353),
        i = e.i(899196),
        l = e.i(764665),
        a = e.i(576205),
        c = e.i(643766),
        p = e.i(341260),
        u = e.i(761243);
    let d = {
            maxItems: 10,
            maxStoredItems: 100,
            maxDaysAgo: 140,
            queryParamsToKeep: ["activeTab", "tab"],
            pathsToSkip: [/^\/api(\/.*)?\/?$/, /^\/_next(\/.*)?\/?$/, /^\/404$/, /^\/500$/]
        },
        m = "Creator.RecentlyVisited";

    function h(e) {
        return e ? "".concat(m, ".").concat(e) : m
    }
    let b = ["CreatorDocumentation.RecentlyVisited"],
        v = "hub:";
    var g, f = ((g = {}).CreatorHub = "Creator Hub", g.Store = "Store", g.TalentHub = "Talent Hub", g.Learn = "Learn", g);
    let x = o.z.union([s.z.string(), r.z.object({
            translationKey: s.z.string(),
            translationKeyParams: n.z.record(s.z.string(), s.z.string()).optional(),
            defaultLabel: s.z.string().optional()
        })]),
        y = r.z.object({
            id: o.z.union([s.z.string(), i.z.number()]).optional(),
            name: s.z.string().optional(),
            displayName: s.z.string().optional(),
            hasVerifiedBadge: l.z.boolean().optional()
        }).passthrough(),
        w = r.z.object({
            title: s.z.string(),
            path: s.z.string(),
            description: s.z.string().optional(),
            siteName: s.z.string().optional(),
            contentType: s.z.string().optional(),
            authorName: s.z.string().optional(),
            entityName: s.z.string().optional(),
            breadcrumb: s.z.string().optional(),
            entityId: s.z.string().optional(),
            userId: s.z.string().optional(),
            keywords: s.z.string().optional(),
            className: s.z.string().optional(),
            ariaLabel: s.z.string().optional(),
            translatedCategoryDisplayText: s.z.string().optional(),
            documentationContentType: s.z.string().nullable().optional(),
            documentationSubType: s.z.string().nullable().optional(),
            documentationThirdType: s.z.string().nullable().optional(),
            createdAtUtc: s.z.string().optional(),
            updatedAtUtc: s.z.string().optional(),
            author: y.optional(),
            type: s.z.string().optional(),
            isTitleCode: l.z.boolean().optional(),
            label: x.optional(),
            ignoreHash: l.z.boolean().optional()
        }).passthrough(),
        S = r.z.object({
            id: s.z.string(),
            accessedAt: i.z.number(),
            metadata: w
        });
    a.z.array(S);
    let T = {
        getItem(e) {
            try {
                return window.localStorage.getItem(e)
            } catch (e) {
                return null
            }
        },
        setItem(e, t) {
            try {
                window.localStorage.setItem(e, t)
            } catch (e) {}
        },
        removeItem(e) {
            try {
                window.localStorage.removeItem(e)
            } catch (e) {}
        }
    };

    function A(e) {
        try {
            let t = T.getItem(e);
            if (!t) return [];
            let o = JSON.parse(t);
            if (!Array.isArray(o)) return [];
            return o.reduce((e, t) => {
                let o = S.safeParse(t);
                if (o.success) return e.push(o.data), e;
                let s = function(e) {
                    var t;
                    if (!e || "object" != typeof e) return null;
                    let o = {
                        ...e
                    };
                    if (o.metadata) return null;
                    let {
                        title: s
                    } = o, r = null != (t = o.path) ? t : o.id;
                    if ("string" != typeof s || !s || "string" != typeof r || !r) return null;
                    let n = "string" == typeof o.id && o.id ? o.id : r,
                        i = Date.now();
                    "number" == typeof o.accessedAt ? i = o.accessedAt : "string" == typeof o.accessedAt && (i = new Date(o.accessedAt).getTime() || Date.now());
                    let {
                        id: l,
                        accessedAt: a,
                        ...c
                    } = o;
                    return {
                        id: n,
                        accessedAt: i,
                        metadata: {
                            title: s,
                            path: r,
                            ...c
                        }
                    }
                }(t);
                if (s) {
                    let t = S.safeParse(s);
                    t.success && e.push(t.data)
                }
                return e
            }, [])
        } catch (e) {
            return []
        }
    }
    let P = new class {
        setActiveUser(e) {
            let t = h(e);
            if (t === this.storageKey) return;
            let o = !this.currentUserId;
            this.currentUserId = e, this.storageKey = t, this.hasMigrated = !1, o && e && this.migrateAnonymousToUser()
        }
        migrateAnonymousToUser() {
            let e = h(),
                t = A(e);
            if (0 === t.length) return;
            let o = A(this.storageKey),
                s = new Map;
            t.forEach(e => s.set(e.id, e)), o.forEach(e => {
                let t = s.get(e.id);
                (!t || e.accessedAt > t.accessedAt) && s.set(e.id, e)
            });
            let r = Array.from(s.values()).sort((e, t) => t.accessedAt - e.accessedAt).slice(0, this.config.maxStoredItems);
            T.setItem(this.storageKey, JSON.stringify(r)), T.removeItem(e)
        }
        migrateIfNeeded() {
            if (this.hasMigrated || (this.hasMigrated = !0, A(this.storageKey).length > 0)) return;
            let e = [];
            if (b.forEach(t => {
                    e.push(...A(t))
                }), 0 === e.length) return;
            let t = new Map;
            e.forEach(e => {
                let o = t.get(e.id);
                (!o || e.accessedAt > o.accessedAt) && t.set(e.id, e)
            });
            let o = Array.from(t.values()).sort((e, t) => t.accessedAt - e.accessedAt).slice(0, this.config.maxStoredItems);
            T.setItem(this.storageKey, JSON.stringify(o)), b.forEach(e => {
                T.removeItem(e)
            })
        }
        getAllFilteredItems() {
            return this.migrateIfNeeded(), A(this.storageKey).filter(e => e.accessedAt && e.accessedAt >= this.maxDaysAgoTimestamp)
        }
        async getRecentlyVisited(e) {
            try {
                return this.getAllFilteredItems().slice(0, null != e ? e : this.config.maxItems)
            } catch (e) {
                return []
            }
        }
        async addToRecentlyVisited(e) {
            var t, o;
            if ((null == (t = e.metadata) ? void 0 : t.path) && (null == (o = e.metadata) ? void 0 : o.title)) try {
                let t = this.getAllFilteredItems(),
                    o = e.id.split("?")[0],
                    s = e.id.includes("?"),
                    r = t.filter(t => t.id !== e.id && (t.id.split("?")[0] !== o || t.metadata.title !== e.metadata.title || !!t.id.includes("?") && !!s)),
                    n = [e, ...r].slice(0, this.config.maxStoredItems);
                T.setItem(this.storageKey, JSON.stringify(n))
            } catch (e) {}
        }
        async removeFromRecentlyVisited(e) {
            try {
                let t = this.getAllFilteredItems().filter(t => t.id !== e);
                return T.setItem(this.storageKey, JSON.stringify(t)), t.slice(0, this.config.maxItems)
            } catch (e) {
                return []
            }
        }
        async clearHistory() {
            try {
                T.removeItem(this.storageKey)
            } catch (e) {}
        }
        constructor(e = {}) {
            (0, t._)(this, "config", void 0), (0, t._)(this, "storageKey", m), (0, t._)(this, "currentUserId", void 0), (0, t._)(this, "maxDaysAgoTimestamp", void 0), (0, t._)(this, "hasMigrated", !1), this.config = {
                ...d,
                ...e
            }, this.maxDaysAgoTimestamp = Date.now() - 24 * this.config.maxDaysAgo * 36e5
        }
    };

    function E() {
        for (var e = arguments.length, t = Array(e), o = 0; o < e; o++) t[o] = arguments[o];
        let s = t.flatMap(e => e ? [e] : []);
        return s.length > 0 ? s.join(" / ") : void 0
    }

    function C(e) {
        let {
            origin: t,
            pathname: o,
            search: s
        } = e, r = "".concat(t).concat(o).concat(s), n = new URLSearchParams(s);
        Array.from(n.keys()).filter(e => !d.queryParamsToKeep.includes(e)).forEach(e => n.delete(e)), n.sort();
        let i = n.toString(),
            l = "".concat(o).concat(i ? "?".concat(i) : ""),
            a = "".concat(t).concat(l);
        return {
            id: l,
            cleanedUrl: a,
            originalUrl: r
        }
    }

    function U(e) {
        var t;
        let o = null != (t = document.querySelector('meta[property="'.concat(e, '"]'))) ? t : document.querySelector('meta[name="'.concat(e, '"]'));
        return (null == o ? void 0 : o.content) || void 0
    }

    function I(e) {
        return U("".concat(v).concat(e))
    }

    function k(e, t) {
        return I(e) || U(t) || void 0
    }

    function O() {
        let e = {
                title: I("title") || document.title || U("og:title") || ""
            },
            t = k("description", "og:description") || U("description");
        t && (e.description = t);
        let o = k("site_name", "og:site_name");
        o && (e.siteName = o);
        let s = k("type", "og:type");
        s && (e.contentType = s);
        let r = k("author", "article:author");
        r && (e.authorName = r);
        let n = I("entity-name");
        n && (e.entityName = n);
        let i = I("entity-id");
        i && (e.entityId = i);
        let l = I("user-id");
        l && (e.userId = l);
        let a = U("keywords");
        a && (e.keywords = a);
        let c = I("breadcrumb");
        c && (e.breadcrumb = c);
        let p = I("label");
        if (p) try {
            e.label = JSON.parse(p)
        } catch (t) {
            e.label = p
        }
        return "true" === I("is-title-code") && (e.isTitleCode = !0), e
    }
    class z {
        collect() {
            return this.collectFn()
        }
        constructor() {
            (0, t._)(this, "collectFn", O)
        }
    }
    class R {
        detect(e, t) {
            var o;
            this.cleanup();
            let s = () => {
                this.cleanupPrimary();
                let o = e.collect();
                t(o), this.watchForLateUpdates(e, o.title, t)
            };
            this.maxTimer = setTimeout(s, 3e3);
            let r = () => {
                this.debounceTimer && clearTimeout(this.debounceTimer), this.debounceTimer = setTimeout(s, 300)
            };
            this.observer = new MutationObserver(() => {
                r()
            });
            let n = null != (o = document.head) ? o : document.querySelector("head");
            n && this.observer.observe(n, {
                childList: !0,
                subtree: !0,
                characterData: !0,
                attributes: !0
            }), r()
        }
        watchForLateUpdates(e, t, o) {
            var s;
            let r = null != (s = document.head) ? s : document.querySelector("head");
            if (!r) return;
            this.postSettleTimer = setTimeout(() => {
                this.cleanupPostSettle()
            }, 5e3);
            let n = 'meta[name="'.concat(v, 'title"]');
            this.postSettleObserver = new MutationObserver(() => {
                let s = document.querySelector(n),
                    r = null == s ? void 0 : s.content;
                r && r !== t && (this.cleanupPostSettle(), o(e.collect()))
            }), this.postSettleObserver.observe(r, {
                childList: !0,
                subtree: !0,
                attributes: !0
            })
        }
        cleanupPrimary() {
            this.observer && (this.observer.disconnect(), this.observer = null), this.debounceTimer && (clearTimeout(this.debounceTimer), this.debounceTimer = null), this.maxTimer && (clearTimeout(this.maxTimer), this.maxTimer = null)
        }
        cleanupPostSettle() {
            this.postSettleObserver && (this.postSettleObserver.disconnect(), this.postSettleObserver = null), this.postSettleTimer && (clearTimeout(this.postSettleTimer), this.postSettleTimer = null)
        }
        cleanup() {
            this.cleanupPrimary(), this.cleanupPostSettle()
        }
        constructor() {
            (0, t._)(this, "observer", null), (0, t._)(this, "debounceTimer", null), (0, t._)(this, "maxTimer", null), (0, t._)(this, "postSettleObserver", null), (0, t._)(this, "postSettleTimer", null)
        }
    }
    let _ = (0, c.createContext)({
        trackPageVisit: async () => {
            throw Error("trackPageVisit is not implemented")
        },
        getRecentlyVisited: async () => {
            throw Error("getRecentlyVisited is not implemented")
        },
        removeFromHistory: async () => {
            throw Error("removeFromHistory is not implemented")
        },
        clearHistory: async () => {
            throw Error("clearHistory is not implemented")
        },
        eventLogger: void 0
    });

    function j() {
        return C(window.location)
    }
    let M = c.default.memo(e => {
        var t, o;
        let {
            hubOnly: s = !1,
            title: r,
            seoTitle: n,
            ogTitle: i,
            description: l,
            seoDescription: a,
            ogDescription: p,
            author: d,
            seoAuthor: m,
            siteName: h = f.CreatorHub,
            keywords: b,
            robots: g,
            ogImage: x,
            ogUrl: y,
            ogType: w,
            canonical: S,
            type: T,
            entityName: A,
            entityId: P,
            userId: C,
            label: U,
            breadcrumb: I,
            breadcrumbItems: k,
            isTitleCode: O,
            children: z
        } = e, R = e => s ? void 0 : e, _ = R(null != n ? n : r), j = R(null != (t = null != i ? i : n) ? t : r), M = R(null != a ? a : l), D = R(null != (o = null != p ? p : a) ? o : l), L = R(null != m ? m : d), V = null != I ? I : k && k.length > 0 ? E(...k.map(e => e.name)) : void 0;
        return c.default.createElement(u.default, null, _ && c.default.createElement("title", null, _), j && c.default.createElement("meta", {
            property: "og:title",
            content: j,
            key: "og:title"
        }), r && c.default.createElement("meta", {
            name: "".concat(v, "title"),
            content: r,
            key: "".concat(v, "title")
        }), D && c.default.createElement("meta", {
            property: "og:description",
            content: D,
            key: "og:description"
        }), M && c.default.createElement("meta", {
            name: "description",
            content: M,
            key: "description"
        }), l && c.default.createElement("meta", {
            name: "".concat(v, "description"),
            content: l,
            key: "".concat(v, "description")
        }), L && c.default.createElement("meta", {
            property: "article:author",
            content: L,
            key: "article:author"
        }), d && c.default.createElement("meta", {
            name: "".concat(v, "author"),
            content: d,
            key: "".concat(v, "author")
        }), !s && c.default.createElement("meta", {
            property: "og:site_name",
            content: h,
            key: "og:site_name"
        }), c.default.createElement("meta", {
            name: "".concat(v, "site_name"),
            content: h,
            key: "".concat(v, "site_name")
        }), !s && b && c.default.createElement("meta", {
            name: "keywords",
            content: b,
            key: "keywords"
        }), !s && g && c.default.createElement("meta", {
            name: "robots",
            content: g,
            key: "robots"
        }), !s && x && c.default.createElement("meta", {
            property: "og:image",
            content: x,
            key: "og:image"
        }), !s && y && c.default.createElement("meta", {
            property: "og:url",
            content: y,
            key: "og:url"
        }), !s && w && c.default.createElement("meta", {
            property: "og:type",
            content: w,
            key: "og:type"
        }), !s && S && c.default.createElement("link", {
            rel: "canonical",
            href: S
        }), T && c.default.createElement("meta", {
            name: "".concat(v, "type"),
            content: T,
            key: "".concat(v, "type")
        }), A && c.default.createElement("meta", {
            name: "".concat(v, "entity-name"),
            content: A,
            key: "".concat(v, "entity-name")
        }), P && c.default.createElement("meta", {
            name: "".concat(v, "entity-id"),
            content: P,
            key: "".concat(v, "entity-id")
        }), C && c.default.createElement("meta", {
            name: "".concat(v, "user-id"),
            content: C,
            key: "".concat(v, "user-id")
        }), U && c.default.createElement("meta", {
            name: "".concat(v, "label"),
            content: U,
            key: "".concat(v, "label")
        }), V && c.default.createElement("meta", {
            name: "".concat(v, "breadcrumb"),
            content: V,
            key: "".concat(v, "breadcrumb")
        }), O && c.default.createElement("meta", {
            name: "".concat(v, "is-title-code"),
            content: "true",
            key: "".concat(v, "is-title-code")
        }), !s && k && k.length > 0 && c.default.createElement("script", {
            type: "application/ld+json",
            key: "breadcrumb-jsonld",
            dangerouslySetInnerHTML: {
                __html: JSON.stringify({
                    "@context": "https://schema.org",
                    "@type": "BreadcrumbList",
                    itemListElement: k.map((e, t) => ({
                        "@type": "ListItem",
                        position: t + 1,
                        name: e.name,
                        item: e.url
                    }))
                })
            }
        }), z)
    });
    M.displayName = "HubMeta", e.s(["w", 0, e => {
        let {
            children: t,
            userId: o,
            getMetadataForPath: s,
            eventLogger: r
        } = e, n = (0, p.useRouter)(), i = (0, c.useRef)(new z), l = (0, c.useRef)(new R);
        (0, c.useEffect)(() => {
            P.setActiveUser(o)
        }, [o]);
        let a = (0, c.useCallback)(e => {
                let {
                    id: t,
                    originalUrl: o
                } = j();
                if (d.pathsToSkip.some(e => e.test(t)) || !e.title) return;
                let {
                    title: s,
                    ...r
                } = e, n = {
                    title: s,
                    path: o,
                    ...r
                };
                P.addToRecentlyVisited({
                    id: t,
                    metadata: n,
                    accessedAt: Date.now()
                })
            }, []),
            u = (0, c.useCallback)(async (e, t) => {
                let {
                    id: o,
                    originalUrl: r
                } = j();
                if (!d.pathsToSkip.some(e => e.test(o))) try {
                    var n;
                    let e = {
                        title: t || (null == (n = document) ? void 0 : n.title) || o,
                        path: r
                    };
                    if (s) {
                        let t = s(o);
                        t && (e = {
                            ...e,
                            ...t
                        })
                    }
                    if (!e.title) return;
                    await P.addToRecentlyVisited({
                        id: o,
                        metadata: e,
                        accessedAt: Date.now()
                    })
                } catch (e) {}
            }, [s]),
            m = (0, c.useCallback)(async e => P.getRecentlyVisited(e), []),
            h = (0, c.useCallback)(async e => P.removeFromRecentlyVisited(e), []),
            b = (0, c.useCallback)(async () => P.clearHistory(), []);
        (0, c.useEffect)(() => {
            let e = l.current,
                t = i.current,
                o = () => {
                    e.detect(t, e => {
                        a(e)
                    })
                };
            o();
            let s = () => {
                o()
            };
            return n.events.on("routeChangeComplete", s), () => {
                n.events.off("routeChangeComplete", s), e.cleanup()
            }
        }, [n.events, a]);
        let v = (0, c.useMemo)(() => ({
            trackPageVisit: u,
            getRecentlyVisited: m,
            removeFromHistory: h,
            clearHistory: b,
            eventLogger: r
        }), [u, m, h, b, r]);
        return c.default.createElement(_.Provider, {
            value: v
        }, t)
    }, "i", 0, M, "X", 0, f, "$", 0, " / ", "A", 0, E, "t", 0, function() {
        for (var e = arguments.length, t = Array(e), o = 0; o < e; o++) t[o] = arguments[o];
        return t.filter(Boolean).join(" / ")
    }, "B", 0, C, "C", 0, P])
}, 260022, e => {
    "use strict";
    let t = {
        incubatorApplication: {
            global: {
                development: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest3: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest2: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest1: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                production: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia"
            },
            luobu: {
                development: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest3: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest2: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                sitetest1: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia",
                production: "https://survey.roblox.com/jfe/form/SV_3OvJ7vzM5evj7Ia"
            }
        },
        usVisaInformation: {
            global: {
                development: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest3: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest2: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest1: "https://travel.state.gov/content/travel/en/us-visas.html",
                production: "https://travel.state.gov/content/travel/en/us-visas.html"
            },
            luobu: {
                development: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest3: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest2: "https://travel.state.gov/content/travel/en/us-visas.html",
                sitetest1: "https://travel.state.gov/content/travel/en/us-visas.html",
                production: "https://travel.state.gov/content/travel/en/us-visas.html"
            }
        },
        reportAppealsUrl: {
            global: {
                development: "https://www.sitetest3.robloxlabs.com/report-appeals",
                sitetest3: "https://www.sitetest3.robloxlabs.com/report-appeals",
                sitetest2: "https://www.sitetest2.robloxlabs.com/report-appeals",
                sitetest1: "https://www.sitetest1.robloxlabs.com/report-appeals",
                production: "https://www.roblox.com/report-appeals"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        playRobloxUrl: {
            global: {
                development: "https://play.sitetest3.robloxlabs.com",
                sitetest3: "https://play.sitetest3.robloxlabs.com",
                sitetest2: "https://play.sitetest2.robloxlabs.com",
                sitetest1: "https://play.sitetest1.robloxlabs.com",
                production: "https://play.roblox.com"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        accountSessionProtectionHelpArticle: {
            global: {
                development: "https://help.roblox.com/hc/articles/18765146769812-Account-Session-Protection",
                sitetest3: "https://help.roblox.com/hc/articles/18765146769812-Account-Session-Protection",
                sitetest2: "https://help.roblox.com/hc/articles/18765146769812-Account-Session-Protection",
                sitetest1: "https://help.roblox.com/hc/articles/18765146769812-Account-Session-Protection",
                production: "https://help.roblox.com/hc/articles/18765146769812-Account-Session-Protection"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        aiBasedToolsSupplementalTermsAndDisclaimer: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/20121392440212-AI-Based-Tools-Supplemental-Terms-and-Disclaimer",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/20121392440212-AI-Based-Tools-Supplemental-Terms-and-Disclaimer",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/20121392440212-AI-Based-Tools-Supplemental-Terms-and-Disclaimer",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/20121392440212-AI-Based-Tools-Supplemental-Terms-and-Disclaimer",
                production: "https://en.help.roblox.com/hc/en-us/articles/20121392440212-AI-Based-Tools-Supplemental-Terms-and-Disclaimer"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        creatorsRestrictionsOnUse: {
            global: {
                development: "https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use#creators-restrictions-on-use",
                sitetest3: "https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use#creators-restrictions-on-use",
                sitetest2: "https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use#creators-restrictions-on-use",
                sitetest1: "https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use#creators-restrictions-on-use",
                production: "https://help.roblox.com/hc/articles/115004647846-Roblox-Terms-of-Use#creators-restrictions-on-use"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        agreementsManagerUrl: {
            global: {
                development: "https://content-licensing-public-test.simulpong.com",
                sitetest3: "https://content-licensing-public-test.simulpong.com",
                sitetest2: "https://content-licensing-public-test.simulpong.com",
                sitetest1: "https://content-licensing-public-test.simulpong.com",
                production: "https://agreements-manageraws.rbxcdn.com"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        devForumWAYWOCInspirationUrl: {
            global: {
                development: "http://devforum.roblox.com/waywoc",
                sitetest3: "http://devforum.roblox.com/waywoc",
                sitetest2: "http://devforum.roblox.com/waywoc",
                sitetest1: "http://devforum.roblox.com/waywoc",
                production: "http://devforum.roblox.com/waywoc"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        shopifyMerchantUrl: {
            global: {
                development: "https://apps.shopify.com/roblox",
                sitetest3: "https://apps.shopify.com/roblox",
                sitetest2: "https://apps.shopify.com/roblox",
                sitetest1: "https://apps.shopify.com/roblox",
                production: "https://apps.shopify.com/roblox"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        copyrightFairUseUrl: {
            global: {
                development: "https://copyright.gov/fair-use/",
                sitetest3: "https://copyright.gov/fair-use/",
                sitetest2: "https://copyright.gov/fair-use/",
                sitetest1: "https://copyright.gov/fair-use/",
                production: "https://copyright.gov/fair-use/"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        aboutUsUrl: {
            global: {
                development: "https://www.roblox.com/info/about-us",
                sitetest3: "https://www.roblox.com/info/about-us",
                sitetest2: "https://www.roblox.com/info/about-us",
                sitetest1: "https://www.roblox.com/info/about-us",
                production: "https://www.roblox.com/info/about-us"
            },
            luobu: {
                development: "https://corp.roblox.cn/",
                sitetest3: "https://corp.roblox.cn/",
                sitetest2: "https://corp.roblox.cn/",
                sitetest1: "https://corp.roblox.cn/",
                production: "https://corp.roblox.cn/"
            }
        },
        joinUsUrl: {
            global: {
                development: "https://www.roblox.com/info/jobs",
                sitetest3: "https://www.roblox.com/info/jobs",
                sitetest2: "https://www.roblox.com/info/jobs",
                sitetest1: "https://www.roblox.com/info/jobs",
                production: "https://www.roblox.com/info/jobs"
            },
            luobu: {
                development: "https://corp.roblox.cn/career/",
                sitetest3: "https://corp.roblox.cn/career/",
                sitetest2: "https://corp.roblox.cn/career/",
                sitetest1: "https://corp.roblox.cn/career/",
                production: "https://corp.roblox.cn/career/"
            }
        },
        termsOfServiceUrl: {
            global: {
                development: "https://www.roblox.com/info/terms",
                sitetest3: "https://www.roblox.com/info/terms",
                sitetest2: "https://www.roblox.com/info/terms",
                sitetest1: "https://www.roblox.com/info/terms",
                production: "https://www.roblox.com/info/terms"
            },
            luobu: {
                development: "https://robloxdev.cn/dev-terms.html",
                sitetest3: "https://robloxdev.cn/dev-terms.html",
                sitetest2: "https://robloxdev.cn/dev-terms.html",
                sitetest1: "https://robloxdev.cn/dev-terms.html",
                production: "https://robloxdev.cn/dev-terms.html"
            }
        },
        privacyPolicyUrl: {
            global: {
                development: "https://www.roblox.com/info/privacy",
                sitetest3: "https://www.roblox.com/info/privacy",
                sitetest2: "https://www.roblox.com/info/privacy",
                sitetest1: "https://www.roblox.com/info/privacy",
                production: "https://www.roblox.com/info/privacy"
            },
            luobu: {
                development: "https://robloxdev.cn/dev-privacy-policy.html",
                sitetest3: "https://robloxdev.cn/dev-privacy-policy.html",
                sitetest2: "https://robloxdev.cn/dev-privacy-policy.html",
                sitetest1: "https://robloxdev.cn/dev-privacy-policy.html",
                production: "https://robloxdev.cn/dev-privacy-policy.html"
            }
        },
        accessibilityPolicyUrl: {
            global: {
                development: "https://www.roblox.com/info/accessibility",
                sitetest3: "https://www.roblox.com/info/accessibility",
                sitetest2: "https://www.roblox.com/info/accessibility",
                sitetest1: "https://www.roblox.com/info/accessibility",
                production: "https://www.roblox.com/info/accessibility"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        devexPolicyUrl: {
            global: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            },
            luobu: {
                development: "https://robloxdev.cn/dev-ex-policy.html",
                sitetest3: "https://robloxdev.cn/dev-ex-policy.html",
                sitetest2: "https://robloxdev.cn/dev-ex-policy.html",
                sitetest1: "https://robloxdev.cn/dev-ex-policy.html",
                production: "https://robloxdev.cn/dev-ex-policy.html"
            }
        },
        robloxCubeAnnouncementUrl: {
            global: {
                development: "https://corp.roblox.com/newsroom/2025/03/introducing-roblox-cube",
                sitetest3: "https://corp.roblox.com/newsroom/2025/03/introducing-roblox-cube",
                sitetest2: "https://corp.roblox.com/newsroom/2025/03/introducing-roblox-cube",
                sitetest1: "https://corp.roblox.com/newsroom/2025/03/introducing-roblox-cube",
                production: "https://corp.roblox.com/newsroom/2025/03/introducing-roblox-cube"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerArticleBadgesSpecialGameAwardsUrl: {
            global: {
                development: "https://developer.roblox.com/articles/Badges-Special-Game-Awards",
                sitetest3: "https://developer.roblox.com/articles/Badges-Special-Game-Awards",
                sitetest2: "https://developer.roblox.com/articles/Badges-Special-Game-Awards",
                sitetest1: "https://developer.roblox.com/articles/Badges-Special-Game-Awards",
                production: "https://developer.roblox.com/articles/Badges-Special-Game-Awards"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerArticleProductsInGamePurchasesUrl: {
            global: {
                development: "https://developer.roblox.com/articles/Developer-Products-In-Game-Purchases",
                sitetest3: "https://developer.roblox.com/articles/Developer-Products-In-Game-Purchases",
                sitetest2: "https://developer.roblox.com/articles/Developer-Products-In-Game-Purchases",
                sitetest1: "https://developer.roblox.com/articles/Developer-Products-In-Game-Purchases",
                production: "https://developer.roblox.com/articles/Developer-Products-In-Game-Purchases"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerArticleRedirectCreatePlaceAsyncUrl: {
            global: {
                development: "https://developer.roblox.com/en-us/api-reference/function/AssetService/CreatePlaceAsync",
                sitetest3: "https://developer.roblox.com/en-us/api-reference/function/AssetService/CreatePlaceAsync",
                sitetest2: "https://developer.roblox.com/en-us/api-reference/function/AssetService/CreatePlaceAsync",
                sitetest1: "https://developer.roblox.com/en-us/api-reference/function/AssetService/CreatePlaceAsync",
                production: "https://developer.roblox.com/en-us/api-reference/function/AssetService/CreatePlaceAsync"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerArticleCreateVipServerUrl: {
            global: {
                development: "https://developer.roblox.com/en-us/articles/Creating-a-VIP-Server-on-Roblox",
                sitetest3: "https://developer.roblox.com/en-us/articles/Creating-a-VIP-Server-on-Roblox",
                sitetest2: "https://developer.roblox.com/en-us/articles/Creating-a-VIP-Server-on-Roblox",
                sitetest1: "https://developer.roblox.com/en-us/articles/Creating-a-VIP-Server-on-Roblox",
                production: "https://developer.roblox.com/en-us/articles/Creating-a-VIP-Server-on-Roblox"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerArticleGamesAndPlacesUrl: {
            global: {
                development: "https://developer.roblox.com/en-us/articles/games-and-places",
                sitetest3: "https://developer.roblox.com/en-us/articles/games-and-places",
                sitetest2: "https://developer.roblox.com/en-us/articles/games-and-places",
                sitetest1: "https://developer.roblox.com/en-us/articles/games-and-places",
                production: "https://developer.roblox.com/en-us/articles/games-and-places"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        ugcSubscriptionTermsOfUseUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/articles/19694609252884/",
                sitetest3: "https://en.help.roblox.com/hc/articles/19694609252884/",
                sitetest2: "https://en.help.roblox.com/hc/articles/19694609252884/",
                sitetest1: "https://en.help.roblox.com/hc/articles/19694609252884/",
                production: "https://en.help.roblox.com/hc/articles/19694609252884/"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        creatorStoreTermsOfUseUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/articles/21308223046932",
                sitetest3: "https://en.help.roblox.com/hc/articles/21308223046932",
                sitetest2: "https://en.help.roblox.com/hc/articles/21308223046932",
                sitetest1: "https://en.help.roblox.com/hc/articles/21308223046932",
                production: "https://en.help.roblox.com/hc/articles/21308223046932"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        accountVerificationUrl: {
            global: {
                development: "https://create.sitetest3.robloxlabs.com/docs/en-us/production/publishing/account-verification#verify-through-government-id",
                sitetest3: "https://create.sitetest3.robloxlabs.com/docs/en-us/production/publishing/account-verification#verify-through-government-id",
                sitetest2: "https://create.sitetest3.robloxlabs.com/docs/en-us/production/publishing/account-verification#verify-through-government-id",
                sitetest1: "https://create.sitetest1.robloxlabs.com/docs/en-us/production/publishing/account-verification#verify-through-government-id",
                production: "https://create.roblox.com/docs/en-us/production/publishing/account-verification#verify-through-government-id"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        audioUploadLicenseAgreementUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/articles/23359485439124",
                sitetest3: "https://en.help.roblox.com/hc/articles/23359485439124",
                sitetest2: "https://en.help.roblox.com/hc/articles/23359485439124",
                sitetest1: "https://en.help.roblox.com/hc/articles/23359485439124",
                production: "https://en.help.roblox.com/hc/articles/23359485439124"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        audioThumbnailModerationUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/21416271342868-Content-Moderation-on-Roblox",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/21416271342868-Content-Moderation-on-Roblox",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/21416271342868-Content-Moderation-on-Roblox",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/21416271342868-Content-Moderation-on-Roblox",
                production: "https://en.help.roblox.com/hc/en-us/articles/21416271342868-Content-Moderation-on-Roblox"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        extendedServicesTermsOfUseUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/articles/37967848292500",
                sitetest3: "https://en.help.roblox.com/hc/articles/37967848292500",
                sitetest2: "https://en.help.roblox.com/hc/articles/37967848292500",
                sitetest1: "https://en.help.roblox.com/hc/articles/37967848292500",
                production: "https://en.help.roblox.com/hc/articles/37967848292500"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        robloxTermsOfUseUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use",
                production: "https://en.help.roblox.com/hc/en-us/articles/115004647846-Roblox-Terms-of-Use"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        advertisingStandardsUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/13722260778260-Advertising-Standards",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/13722260778260-Advertising-Standards",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/13722260778260-Advertising-Standards",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/13722260778260-Advertising-Standards",
                production: "https://en.help.roblox.com/hc/en-us/articles/13722260778260-Advertising-Standards"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        creatorThirdPartyTermsOfUseUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/15887203369620",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/15887203369620",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/15887203369620",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/15887203369620",
                production: "https://en.help.roblox.com/hc/en-us/articles/15887203369620"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        dataCollectionOptInUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/18922542221076",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/18922542221076",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/18922542221076",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/18922542221076",
                production: "https://en.help.roblox.com/hc/en-us/articles/18922542221076"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        robloxCommunityStandardsUrl: {
            global: {
                development: "https://about.roblox.com/community-standards",
                sitetest3: "https://about.roblox.com/community-standards",
                sitetest2: "https://about.roblox.com/community-standards",
                sitetest1: "https://about.roblox.com/community-standards",
                production: "https://about.roblox.com/community-standards"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        creatorThirdPartyPolicyUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/37924211313044",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/37924211313044",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/37924211313044",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/37924211313044",
                production: "https://en.help.roblox.com/hc/en-us/articles/37924211313044"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        creatorAnalyticsTermsOfUseUrl: {
            global: {
                development: "https://help.roblox.com/hc/articles/10949046065044",
                sitetest3: "https://help.roblox.com/hc/articles/10949046065044",
                sitetest2: "https://help.roblox.com/hc/articles/10949046065044",
                sitetest1: "https://help.roblox.com/hc/articles/10949046065044",
                production: "https://help.roblox.com/hc/articles/10949046065044"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        friendRewardsTermsOfUseUrl: {
            global: {
                development: "'https://help.roblox.com/hc/articles/35146071523604-In-Experience-Friend-Rewards-Program-Terms'",
                sitetest3: "'https://help.roblox.com/hc/articles/35146071523604-In-Experience-Friend-Rewards-Program-Terms'",
                sitetest2: "'https://help.roblox.com/hc/articles/35146071523604-In-Experience-Friend-Rewards-Program-Terms'",
                sitetest1: "'https://help.roblox.com/hc/articles/35146071523604-In-Experience-Friend-Rewards-Program-Terms'",
                production: "'https://help.roblox.com/hc/articles/35146071523604-In-Experience-Friend-Rewards-Program-Terms'"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        developerExchangeHelpAndInformationPageUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/13061189551124-Developer-Exchange-Help-and-Information-Page",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/13061189551124-Developer-Exchange-Help-and-Information-Page",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/13061189551124-Developer-Exchange-Help-and-Information-Page",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/13061189551124-Developer-Exchange-Help-and-Information-Page",
                production: "https://en.help.roblox.com/hc/en-us/articles/13061189551124-Developer-Exchange-Help-and-Information-Page"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        trustedConnectionsLearnMoreUrl: {
            global: {
                development: "https://en.help.roblox.com/hc/en-us/articles/37725513985812-Unlocking-Trusted-Connections-Expressive-Chat-Features-Party-Voice-chat-without-filters",
                sitetest3: "https://en.help.roblox.com/hc/en-us/articles/37725513985812-Unlocking-Trusted-Connections-Expressive-Chat-Features-Party-Voice-chat-without-filters",
                sitetest2: "https://en.help.roblox.com/hc/en-us/articles/37725513985812-Unlocking-Trusted-Connections-Expressive-Chat-Features-Party-Voice-chat-without-filters",
                sitetest1: "https://en.help.roblox.com/hc/en-us/articles/37725513985812-Unlocking-Trusted-Connections-Expressive-Chat-Features-Party-Voice-chat-without-filters",
                production: "https://en.help.roblox.com/hc/en-us/articles/37725513985812-Unlocking-Trusted-Connections-Expressive-Chat-Features-Party-Voice-chat-without-filters"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        templateUrl: {
            global: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        gameDetailsPageDocsUrl: {
            global: {
                development: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest3: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest2: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest1: "https://create.sitetest1.robloxlabs.com/docs/en-us/audio/assets#visibility",
                production: "https://create.roblox.com/docs/audio/assets#visibility"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        },
        songEligibilityDocsUrl: {
            global: {
                development: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest3: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest2: "https://create.sitetest3.robloxlabs.com/docs/en-us/audio/assets#visibility",
                sitetest1: "https://create.sitetest1.robloxlabs.com/docs/en-us/audio/assets#visibility",
                production: "https://create.roblox.com/docs/audio/assets#visibility"
            },
            luobu: {
                development: "",
                sitetest3: "",
                sitetest2: "",
                sitetest1: "",
                production: ""
            }
        }
    };
    e.s(["H", 0, e => "luobu" === e ? "https://create.roblox.cn" : "https://create.roblox.com", "h", 0, (e, o, s) => {
        var r, n;
        return (null == (n = t[e]) || null == (r = n[s]) ? void 0 : r[o]) || (console.warn("No URL found for ".concat(e, " in environment ").concat(o, " and target ").concat(s)), "")
    }])
}]);

//# debugId=a482a69c-8776-0bf5-b38c-8376495e588a
//# sourceMappingURL=44cywrj810hm4.js.map