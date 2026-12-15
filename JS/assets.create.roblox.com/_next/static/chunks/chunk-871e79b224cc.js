;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "683abcb7-ca9c-6ae9-5f6d-a804569d804f")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [541366, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            default: function() {
                return l
            },
            noSSR: function() {
                return k
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(659312),
            g = a.r(785517);
        a.r(643766);
        let h = f._(a.r(345668)),
            i = "u" < typeof window;

        function j(a) {
            return {
                default: (null == a ? void 0 : a.default) || a
            }
        }

        function k(a, b) {
            if (delete b.webpack, delete b.modules, !i) return a(b);
            let c = b.loading;
            return () => (0, g.jsx)(c, {
                error: null,
                isLoading: !0,
                pastDelay: !1,
                timedOut: !1
            })
        }

        function l(a, b) {
            let c = h.default,
                d = {
                    loading: a => {
                        let {
                            error: b,
                            isLoading: c,
                            pastDelay: d
                        } = a;
                        return null
                    }
                };
            a instanceof Promise ? d.loader = () => a : "function" == typeof a ? d.loader = a : "object" == typeof a && (d = {
                ...d,
                ...a
            });
            let e = (d = {
                ...d,
                ...b
            }).loader;
            return (d.loadableGenerated && (d = {
                ...d,
                ...d.loadableGenerated
            }, delete d.loadableGenerated), "boolean" != typeof d.ssr || d.ssr) ? c({
                ...d,
                loader: () => null != e ? e().then(j) : Promise.resolve(j(() => null))
            }) : (delete d.webpack, delete d.modules, k(c, d))
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 987162, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "LoadableContext", {
            enumerable: !0,
            get: function() {
                return d
            }
        });
        let d = (a.r(659312)._(a.r(643766))).default.createContext(null)
    }, 345668, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "default", {
            enumerable: !0,
            get: function() {
                return m
            }
        });
        let d = a.r(659312)._(a.r(643766)),
            e = a.r(987162),
            f = [],
            g = [],
            h = !1;

        function i(a) {
            let b = a(),
                c = {
                    loading: !0,
                    loaded: null,
                    error: null
                };
            return c.promise = b.then(a => (c.loading = !1, c.loaded = a, a)).catch(a => {
                throw c.loading = !1, c.error = a, a
            }), c
        }
        class j {
            promise() {
                return this._res.promise
            }
            retry() {
                this._clearTimeouts(), this._res = this._loadFn(this._opts.loader), this._state = {
                    pastDelay: !1,
                    timedOut: !1
                };
                let {
                    _res: a,
                    _opts: b
                } = this;
                a.loading && ("number" == typeof b.delay && (0 === b.delay ? this._state.pastDelay = !0 : this._delay = setTimeout(() => {
                    this._update({
                        pastDelay: !0
                    })
                }, b.delay)), "number" == typeof b.timeout && (this._timeout = setTimeout(() => {
                    this._update({
                        timedOut: !0
                    })
                }, b.timeout))), this._res.promise.then(() => {
                    this._update({}), this._clearTimeouts()
                }).catch(a => {
                    this._update({}), this._clearTimeouts()
                }), this._update({})
            }
            _update(a) {
                this._state = {
                    ...this._state,
                    error: this._res.error,
                    loaded: this._res.loaded,
                    loading: this._res.loading,
                    ...a
                }, this._callbacks.forEach(a => a())
            }
            _clearTimeouts() {
                clearTimeout(this._delay), clearTimeout(this._timeout)
            }
            getCurrentValue() {
                return this._state
            }
            subscribe(a) {
                return this._callbacks.add(a), () => {
                    this._callbacks.delete(a)
                }
            }
            constructor(a, b) {
                this._loadFn = a, this._opts = b, this._callbacks = new Set, this._delay = null, this._timeout = null, this.retry()
            }
        }

        function k(b) {
            return function(b, c) {
                let i = Object.assign({
                        loader: null,
                        loading: null,
                        delay: 200,
                        timeout: null,
                        webpack: null,
                        modules: null
                    }, c),
                    k = null;

                function l() {
                    if (!k) {
                        let a = new j(b, i);
                        k = {
                            getCurrentValue: a.getCurrentValue.bind(a),
                            subscribe: a.subscribe.bind(a),
                            retry: a.retry.bind(a),
                            promise: a.promise.bind(a)
                        }
                    }
                    return k.promise()
                }
                if ("u" < typeof window && f.push(l), !h && "u" > typeof window) {
                    let b = i.webpack && "function" == typeof a.t.resolveWeak ? i.webpack() : i.modules;
                    b && g.push(a => {
                        for (let c of b)
                            if (a.includes(c)) return l()
                    })
                }

                function m(a, b) {
                    let c;
                    l(), (c = d.default.useContext(e.LoadableContext)) && Array.isArray(i.modules) && i.modules.forEach(a => {
                        c(a)
                    });
                    let f = d.default.useSyncExternalStore(k.subscribe, k.getCurrentValue, k.getCurrentValue);
                    return d.default.useImperativeHandle(b, () => ({
                        retry: k.retry
                    }), []), d.default.useMemo(() => {
                        var b;
                        return f.loading || f.error ? d.default.createElement(i.loading, {
                            isLoading: f.loading,
                            pastDelay: f.pastDelay,
                            timedOut: f.timedOut,
                            error: f.error,
                            retry: k.retry
                        }) : f.loaded ? d.default.createElement((b = f.loaded) && b.default ? b.default : b, a) : null
                    }, [a, f])
                }
                return m.preload = () => l(), m.displayName = "LoadableComponent", d.default.forwardRef(m)
            }(i, b)
        }

        function l(a, b) {
            let c = [];
            for (; a.length;) {
                let d = a.pop();
                c.push(d(b))
            }
            return Promise.all(c).then(() => {
                if (a.length) return l(a, b)
            })
        }
        k.preloadAll = () => new Promise((a, b) => {
            l(f).then(a, b)
        }), k.preloadReady = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [];
            return new Promise(b => {
                let c = () => (h = !0, b());
                l(g, a).then(c, c)
            })
        }, "u" > typeof window && (window.__NEXT_PRELOADREADY = k.preloadReady);
        let m = k
    }, 355321, a => {
        var b = a.i(412287);
        a.s(["f", () => b.a])
    }, 4589, a => {
        var b = a.i(580361);
        a.s(["f", () => b.b])
    }, 277199, a => {
        var b = a.i(643766);
        a.i(433659);
        var c = a.i(785517),
            d = a.i(621083);
        a.i(170418), a.s(["N", 0, function(a) {
            let {
                children: e,
                defer: f = !1,
                fallback: g = null
            } = a, [h, i] = b.useState(!1);
            return (0, d.u)(() => {
                f || i(!0)
            }, [f]), b.useEffect(() => {
                f && i(!0)
            }, [f]), (0, c.jsx)(b.Fragment, {
                children: h ? e : g
            })
        }])
    }, 455158, a => {
        var b = a.i(225226),
            c = a.i(643766);

        function d(a) {
            return "small" === a ? 16 : 20
        }

        function e(a) {
            return "small" === a ? 18 : 24
        }
        var f = a.i(231543),
            g = a.i(130933),
            h = a.i(677484),
            i = a.i(433659),
            j = a.i(237994),
            k = a.i(179183),
            l = a.i(365434),
            m = a.i(629156),
            n = a.i(785517),
            o = a.i(268953);

        function p(a) {
            return (0, i.g)("MuiSwitch", a)
        }
        a.i(475252);
        var q = (0, h.g)("MuiSwitch", ["root", "edgeStart", "edgeEnd", "switchBase", "colorPrimary", "colorSecondary", "sizeSmall", "sizeMedium", "checked", "disabled", "input", "thumb", "track"]);
        let r = ["className", "color", "edge", "size", "sx"],
            s = (0, l.s)("span", {
                name: "MuiSwitch",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, c.edge && b["edge".concat((0, i.a)(c.edge))], b["size".concat((0, i.a)(c.size))]]
                }
            })({
                display: "inline-flex",
                width: 58,
                height: 38,
                overflow: "hidden",
                padding: 12,
                boxSizing: "border-box",
                position: "relative",
                flexShrink: 0,
                zIndex: 0,
                verticalAlign: "middle",
                "@media print": {
                    colorAdjust: "exact"
                },
                variants: [{
                    props: {
                        edge: "start"
                    },
                    style: {
                        marginLeft: -8
                    }
                }, {
                    props: {
                        edge: "end"
                    },
                    style: {
                        marginRight: -8
                    }
                }, {
                    props: {
                        size: "small"
                    },
                    style: {
                        width: 40,
                        height: 24,
                        padding: 7,
                        ["& .".concat(q.thumb)]: {
                            width: 16,
                            height: 16
                        },
                        ["& .".concat(q.switchBase)]: {
                            padding: 4,
                            ["&.".concat(q.checked)]: {
                                transform: "translateX(16px)"
                            }
                        }
                    }
                }]
            }),
            t = (0, l.s)(m.S, {
                name: "MuiSwitch",
                slot: "SwitchBase",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.switchBase, {
                        ["& .".concat(q.input)]: b.input
                    }, "default" !== c.color && b["color".concat((0, i.a)(c.color))]]
                }
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    position: "absolute",
                    top: 0,
                    left: 0,
                    zIndex: 1,
                    color: b.vars ? b.vars.palette.Switch.defaultColor : "".concat("light" === b.palette.mode ? b.palette.common.white : b.palette.grey[300]),
                    transition: b.transitions.create(["left", "transform"], {
                        duration: b.transitions.duration.shortest
                    }),
                    ["&.".concat(q.checked)]: {
                        transform: "translateX(20px)"
                    },
                    ["&.".concat(q.disabled)]: {
                        color: b.vars ? b.vars.palette.Switch.defaultDisabledColor : "".concat("light" === b.palette.mode ? b.palette.grey[100] : b.palette.grey[600])
                    },
                    ["&.".concat(q.checked, " + .").concat(q.track)]: {
                        opacity: .5
                    },
                    ["&.".concat(q.disabled, " + .").concat(q.track)]: {
                        opacity: b.vars ? b.vars.opacity.switchTrackDisabled : "" + ("light" === b.palette.mode ? .12 : .2)
                    },
                    ["& .".concat(q.input)]: {
                        left: "-100%",
                        width: "300%"
                    }
                }
            }, a => {
                let {
                    theme: b
                } = a;
                return {
                    "&:hover": {
                        backgroundColor: b.vars ? "rgba(".concat(b.vars.palette.action.activeChannel, " / ").concat(b.vars.palette.action.hoverOpacity, ")") : (0, i.b)(b.palette.action.active, b.palette.action.hoverOpacity),
                        "@media (hover: none)": {
                            backgroundColor: "transparent"
                        }
                    },
                    variants: [...Object.entries(b.palette).filter(a => {
                        let [, b] = a;
                        return b.main && b.light
                    }).map(a => {
                        let [c] = a;
                        return {
                            props: {
                                color: c
                            },
                            style: {
                                ["&.".concat(q.checked)]: {
                                    color: (b.vars || b).palette[c].main,
                                    "&:hover": {
                                        backgroundColor: b.vars ? "rgba(".concat(b.vars.palette[c].mainChannel, " / ").concat(b.vars.palette.action.hoverOpacity, ")") : (0, i.b)(b.palette[c].main, b.palette.action.hoverOpacity),
                                        "@media (hover: none)": {
                                            backgroundColor: "transparent"
                                        }
                                    },
                                    ["&.".concat(q.disabled)]: {
                                        color: b.vars ? b.vars.palette.Switch["".concat(c, "DisabledColor")] : "".concat("light" === b.palette.mode ? (0, i.l)(b.palette[c].main, .62) : (0, i.j)(b.palette[c].main, .55))
                                    }
                                },
                                ["&.".concat(q.checked, " + .").concat(q.track)]: {
                                    backgroundColor: (b.vars || b).palette[c].main
                                }
                            }
                        }
                    })]
                }
            }),
            u = (0, l.s)("span", {
                name: "MuiSwitch",
                slot: "Track",
                overridesResolver: (a, b) => b.track
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    height: "100%",
                    width: "100%",
                    borderRadius: 7,
                    zIndex: -1,
                    transition: b.transitions.create(["opacity", "background-color"], {
                        duration: b.transitions.duration.shortest
                    }),
                    backgroundColor: b.vars ? b.vars.palette.common.onBackground : "".concat("light" === b.palette.mode ? b.palette.common.black : b.palette.common.white),
                    opacity: b.vars ? b.vars.opacity.switchTrack : "" + ("light" === b.palette.mode ? .38 : .3)
                }
            }),
            v = (0, l.s)("span", {
                name: "MuiSwitch",
                slot: "Thumb",
                overridesResolver: (a, b) => b.thumb
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    boxShadow: (b.vars || b).shadows[1],
                    backgroundColor: "currentColor",
                    width: 20,
                    height: 20,
                    borderRadius: "50%"
                }
            }),
            w = c.forwardRef(function(a, b) {
                let c = (0, o.u)({
                        props: a,
                        name: "MuiSwitch"
                    }),
                    {
                        className: d,
                        color: e = "primary",
                        edge: f = !1,
                        size: g = "medium",
                        sx: h
                    } = c,
                    j = (0, i._)(c, r),
                    m = (0, k._)({}, c, {
                        color: e,
                        edge: f,
                        size: g
                    }),
                    q = (a => {
                        let {
                            classes: b,
                            edge: c,
                            size: d,
                            color: e,
                            checked: f,
                            disabled: g
                        } = a, h = {
                            root: ["root", c && "edge".concat((0, i.a)(c)), "size".concat((0, i.a)(d))],
                            switchBase: ["switchBase", "color".concat((0, i.a)(e)), f && "checked", g && "disabled"],
                            thumb: ["thumb"],
                            track: ["track"],
                            input: ["input"]
                        }, j = (0, l.a)(h, p, b);
                        return (0, k._)({}, b, j)
                    })(m),
                    w = (0, n.jsx)(v, {
                        className: q.thumb,
                        ownerState: m
                    });
                return (0, n.jsxs)(s, {
                    className: (0, l.c)(q.root, d),
                    sx: h,
                    ownerState: m,
                    children: [(0, n.jsx)(t, (0, k._)({
                        type: "checkbox",
                        icon: w,
                        checkedIcon: w,
                        ref: b,
                        ownerState: m
                    }, j, {
                        classes: (0, k._)({}, q, {
                            root: q.switchBase
                        })
                    })), (0, n.jsx)(u, {
                        className: q.track,
                        ownerState: m
                    })]
                })
            });
        var x = (0, f.f)({
                name: "Switch"
            })(function(a, b, c) {
                var f, g, h, i, k = b.size;
                return {
                    root: ((f = {})["&:has(> .".concat(q.colorPrimary, ".").concat(q.disabled, ".").concat(q.checked, ")")] = {
                        opacity: .5
                    }, f["&:has(> .".concat(q.colorSecondary, ".").concat(q.disabled, ")")] = {
                        opacity: .5
                    }, f),
                    switchBase: ((g = {
                        color: a.palette.actionV2.primary.fill
                    })["&.".concat(q.checked, " + .").concat(q.track, ".").concat(c.track)] = {
                        opacity: .38
                    }, g["&.".concat(q.disabled, " + .").concat(q.track, ".").concat(c.track)] = {
                        opacity: .38
                    }, g),
                    thumb: {
                        position: "relative",
                        pointerEvents: "none",
                        width: d(k),
                        height: d(k),
                        borderRadius: "50%",
                        boxShadow: a.elevation.subtle
                    },
                    track: {
                        opacity: .38
                    },
                    progress: {
                        color: a.palette.actionV2.primaryBrand.fill,
                        position: "absolute",
                        top: (d(k) - e(k)) / 2,
                        left: (d(k) - e(k)) / 2,
                        zIndex: 1
                    },
                    colorPrimary: ((h = {})["& .".concat(q.thumb)] = {
                        backgroundColor: a.palette.components.switch.knobFill
                    }, h["& .".concat(q.track)] = {
                        backgroundColor: a.palette.components.switch.slideFill
                    }, h["&.".concat(q.checked, " .").concat(q.thumb)] = {
                        background: a.palette.actionV2.primaryBrand.fill
                    }, h["&.".concat(q.checked, " .").concat(q.track)] = {
                        background: a.palette.actionV2.primaryBrand.fill,
                        opacity: .38
                    }, h["&.".concat(q.checked, " .").concat(j.c.root)] = {
                        color: a.palette.actionV2.primary.fill
                    }, h["&.".concat(q.disabled, " .").concat(q.thumb)] = {
                        background: a.palette.components.switch.disabledKnob
                    }, h["&.".concat(q.disabled, " .").concat(q.track)] = {
                        background: a.palette.components.switch.slideFill
                    }, h["&.".concat(q.disabled, ".").concat(q.checked, " .").concat(q.thumb)] = {
                        background: a.palette.actionV2.primaryBrand.fill
                    }, h["&.".concat(q.disabled, ".").concat(q.checked, " .").concat(q.track)] = {
                        background: a.palette.actionV2.primaryBrand.fill
                    }, h["&.".concat(q.disabled, " .").concat(j.c.root)] = {
                        color: a.palette.actionV2.primaryBrand.fill
                    }, h),
                    colorSecondary: ((i = {})["& .".concat(q.thumb)] = {
                        backgroundColor: a.palette.components.switch.knobFill
                    }, i["& .".concat(q.track)] = {
                        backgroundColor: a.palette.components.switch.slideFill
                    }, i)
                }
            }),
            y = (0, c.forwardRef)(function(a, f) {
                var h, i = a.classes,
                    k = a.color,
                    l = a.loading,
                    m = a.size,
                    n = a.checkedIcon,
                    o = a.icon,
                    p = a["aria-label"],
                    r = a.inputProps,
                    s = a.className,
                    t = (0, b.a)(a, ["classes", "color", "loading", "size", "checkedIcon", "icon", "aria-label", "inputProps", "className"]),
                    u = x((0, b._)((0, b._)({}, t), {
                        loading: l,
                        size: m,
                        checkedIcon: n,
                        icon: o,
                        "aria-label": p
                    }), {
                        props: {
                            classes: (0, g.f)(i, s)
                        }
                    }).classes,
                    v = u.thumb,
                    y = u.progress,
                    z = (0, b.a)(u, ["thumb", "progress"]),
                    A = c.default.createElement("div", {
                        className: "".concat(q.thumb, " ").concat(v)
                    }, l && c.default.createElement(j.C, {
                        thickness: ((h = e(m)) - d(m)) * 44 / (2 * h),
                        size: e(m),
                        classes: {
                            root: y
                        }
                    }));
                return c.default.createElement(w, (0, b._)({}, t, {
                    checkedIcon: null != n ? n : A,
                    classes: z,
                    color: void 0 === k ? "primary" : k,
                    icon: null != o ? o : A,
                    ref: f,
                    size: m,
                    inputProps: (0, b._)((0, b._)({}, r), {
                        "aria-label": p
                    })
                }))
            });
        a.s(["f", 0, y], 455158)
    }, 260241, a => {
        var b = a.i(79187),
            c = a.i(643766),
            d = a.i(67243),
            e = a.i(673386),
            f = a.i(350898),
            g = a.i(446475),
            h = a.i(161603),
            i = a.i(870999),
            j = a.i(47277),
            k = a.i(433285),
            l = a.i(355321),
            m = a.i(712920),
            n = a.i(7151),
            o = a.i(46378),
            p = a.i(4589),
            q = a.i(324726),
            r = a.i(455158),
            s = a.i(272164),
            s = s,
            t = a.i(148792),
            u = a.i(402976),
            v = a.i(8994),
            w = a.i(811314),
            x = a.i(252842);
        let y = "https://www.roblox.com/info/privacy",
            z = "{privacyPolicyLink}",
            A = "{googleAnalyticsLink}",
            B = [{
                label: "Label.DataCollected",
                content: "Description.DataCollected"
            }, {
                label: "Label.DataSharing",
                content: "Description.DataSharing"
            }, {
                label: "Label.DataRetention",
                content: "Description.DataRetention"
            }, {
                label: "Label.DataUse",
                content: "Description.DataUse"
            }, {
                label: "Label.DataStorage",
                content: "Description.Undisclosed"
            }];
        var C, D, E = ((C = E || {}).BannerTitle = "Heading.CookieBanner", C.CookieBannerContent = "Description.CookieBannerContent", C.CookieBannerButton = "Action.CookieBanner", C.PrivacyPolicy = "Description.PrivacyPolicy", C.ConsentToolModalTitle = "Heading.CookieSettings", C.SaveBtn = "Action.SavePreferences", C.CancelBtn = "Action.Cancel", C.InfoCollectionHeader = "Heading.InformationCollection", C.InfoCollectionContent = "Description.InformationCollection", C.InfoCollectionHeader2 = "Heading.InformationCollection2", C.InfoCollectionContent2 = "Description.InformationCollection2", C.InfoPartnerCollectionHeader = "Heading.InformationPartnerCollection", C.InfoPartnerCollectionContent = "Description.InformationPartnerCollection", C.RBXViralAcquisition = "RBXViralAcquisition", C.RBXViralAcquisitionDescription = "Description.RBXViralAcquisition", C.RBXSource = "RBXSource", C.RBXSourceDescription = "Description.RBXSource", C.GoogleAnalytics = "Heading.GoogleAnalytics", C.OwnedBy = "Label.OwnedBy", C.GoogleInc = "Google Inc.", C.Website = "Label.Website", C.GoogleAnalyticsPurposeHeader = "Heading.GoogleAnalyticsPurpose", C.GoogleAnalyticsPurposeDescription = "Description.GoogleAnalyticsPurpose", C.CompanyCollectionHeader = "Heading.CompanyCollection", C.DataCollected = "Label.DataCollected", C.DataCollectedContent = "Description.DataCollected", C.DataSharing = "Label.DataSharing", C.DataSharingContent = "Description.DataSharing", C.DataRetention = "Label.DataRetention", C.DataRetentionContent = "Description.DataRetention", C.DataUse = "Label.DataUse", C.DataUseContent = "Description.DataUse", C.DataStorage = "Label.DataStorage", C.DataStorageContent = "Description.Undisclosed", C.RequestData = "Action.RequestData", C.SetCookieOptions = "Action.SetCookieOptions", C.DeclineAll = "Action.DeclineAll", C.AcceptAll = "Action.AcceptAll", C.EssentialCookie = "Heading.EssentialCookies", C.AnalyticsCookie = "Heading.AnalyticsCookies", C.GAReadMore = "Description.GAReadMore", C.GAReadMoreUrl = "{googleAnalyticsLink}", C);
        let F = (0, d.f)()(a => ({
                root: {
                    padding: 24,
                    maxWidth: 1250,
                    margin: "0 auto"
                },
                content: {
                    marginBottom: 16
                },
                actions: {
                    display: "flex",
                    justifyContent: "space-between",
                    alignItems: "center",
                    gap: 12,
                    [a.breakpoints.down("Medium")]: {
                        flexDirection: "column",
                        alignItems: "flex-start"
                    }
                },
                buttons: {
                    display: "flex",
                    gap: 12,
                    [a.breakpoints.down("Medium")]: {
                        flexDirection: "column",
                        width: "100%"
                    }
                },
                backdrop: {
                    backgroundColor: "transparent"
                }
            })),
            G = a => {
                let {
                    onAcceptAll: d,
                    onDeclineAll: l,
                    onLearnMore: m,
                    isOpen: n
                } = a, {
                    translate: o
                } = (0, b.A)(), {
                    classes: p
                } = F(), q = (0, f.f)((0, e.i)().breakpoints.down("Medium")), r = (0, c.useMemo)(() => c.default.createElement(g.f, {
                    href: y,
                    target: "_blank",
                    underline: "hover",
                    color: "inherit"
                }, o(E.PrivacyPolicy)), [o]), s = (0, c.useMemo)(() => {
                    let a = o(E.CookieBannerContent);
                    if (!a.includes(z)) return a;
                    let [b, d] = a.split(z);
                    return c.default.createElement(c.default.Fragment, null, c.default.createElement("span", null, b), r, c.default.createElement("span", null, d))
                }, [o, r]);
                return c.default.createElement(h.f, {
                    open: n,
                    onClose: l,
                    anchor: "bottom",
                    variant: "temporary",
                    ModalProps: {
                        slotProps: {
                            backdrop: {
                                classes: {
                                    root: p.backdrop
                                }
                            }
                        }
                    }
                }, c.default.createElement(i.f, {
                    className: p.root
                }, c.default.createElement(i.f, {
                    className: p.content
                }, c.default.createElement(j.f, {
                    variant: "body2"
                }, s)), c.default.createElement(i.f, {
                    className: p.actions
                }, c.default.createElement(k.f, {
                    variant: "text",
                    onClick: m,
                    color: "secondary"
                }, o(E.SetCookieOptions)), c.default.createElement(i.f, {
                    className: p.buttons
                }, c.default.createElement(k.f, {
                    color: "secondary",
                    variant: "outlined",
                    onClick: l,
                    fullWidth: q
                }, o(E.DeclineAll)), c.default.createElement(k.f, {
                    color: "secondary",
                    variant: "contained",
                    onClick: d,
                    fullWidth: q
                }, o(E.AcceptAll))))))
            };
        var H = ((D = {}).RBXViralAcquisition = "RBXViralAcquisition", D.RBXSource = "RBXSource", D.GoogleAnalytics = "GoogleAnalytics", D);
        let I = "RBXcb",
            J = {
                RBXViralAcquisition: !0,
                RBXSource: !0,
                GoogleAnalytics: !0
            },
            K = (0, c.createContext)(null),
            L = () => {
                let a = (0, c.useContext)(K);
                if (!a) throw Error("useCookieConsentContext must be used within a CookieConsentProvider");
                return a
            },
            M = a => {
                let b, c = Object.entries(a).map(a => {
                    let [b, c] = a;
                    return "".concat(b, "=").concat(c)
                }).join("&");
                Object.entries(a).forEach(a => {
                    let [b, c] = a;
                    c || (0, x.T)(b)
                });
                let d = new Date;
                d.setDate(d.getDate() + 180), document.cookie = "".concat(I, "=").concat(c, "; expires=").concat(d.toUTCString(), "; path=/; domain=").concat((b = window.location.hostname.split(".")).length <= 2 ? window.location.hostname : ".".concat(b.slice(1).join(".")))
            },
            N = a => {
                let {
                    cookieName: b,
                    description: d
                } = a;
                return c.default.createElement("div", null, c.default.createElement(j.f, {
                    variant: "codeDense"
                }, b), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0,
                    color: "secondary"
                }, d))
            },
            O = (0, d.f)()(() => ({
                accordionSummary: {
                    display: "flex",
                    alignItems: "center",
                    gap: "12px",
                    ["& .".concat(l.f.content)]: {
                        margin: 0,
                        "&.Mui-expanded": {
                            margin: 0
                        }
                    },
                    "&.Mui-expanded": {
                        minHeight: "48px"
                    }
                },
                accordion: {
                    "&::before": {
                        height: 0
                    },
                    "&.Mui-expanded": {
                        margin: 0
                    }
                }
            })),
            P = () => {
                var a;
                let {
                    translate: d
                } = (0, b.A)(), {
                    cookiePolicy: e
                } = L(), {
                    classes: f
                } = O();
                return e && (null == (a = e.EssentialCookieList) ? void 0 : a.length) ? c.default.createElement(m.f, {
                    className: f.accordion
                }, c.default.createElement(n.f, {
                    className: f.accordionSummary
                }, c.default.createElement(j.f, {
                    variant: "h6"
                }, d(E.EssentialCookie))), c.default.createElement(o.f, null, e.EssentialCookieList.map(a => c.default.createElement(N, {
                    key: a.cookieName,
                    cookieName: a.cookieName,
                    description: d(a.description)
                })))) : null
            },
            Q = a => {
                let {
                    title: b,
                    content: d,
                    secondary: e = !1
                } = a;
                return c.default.createElement("div", null, c.default.createElement(j.f, {
                    variant: "body2",
                    color: e ? "secondary" : "primary"
                }, b), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0,
                    color: "secondary"
                }, d))
            },
            R = () => {
                let {
                    translate: a
                } = (0, b.A)(), d = a(E.GAReadMore);
                if (!d.includes(A)) return c.default.createElement("span", null, d);
                let [e, f] = d.split(A);
                return c.default.createElement(j.f, {
                    variant: "body2"
                }, e, c.default.createElement(g.f, {
                    href: "https://support.google.com/analytics/answer/11397207",
                    target: "_blank",
                    underline: "hover",
                    color: "inherit"
                }, a(E.GoogleAnalytics)), f)
            },
            S = (0, d.f)()(() => ({
                button: {
                    paddingLeft: 5,
                    ["&.".concat(p.f.root)]: {
                        backgroundColor: "transparent",
                        "&:hover": {
                            backgroundColor: "transparent"
                        },
                        "&:focus": {
                            backgroundColor: "transparent"
                        },
                        "&:active": {
                            backgroundColor: "transparent"
                        }
                    }
                }
            })),
            T = a => {
                let {
                    href: b,
                    text: d
                } = a, {
                    classes: e
                } = S();
                return c.default.createElement("div", null, c.default.createElement(k.f, {
                    className: e.button,
                    variant: "text",
                    component: "a",
                    color: "primary",
                    href: b,
                    rel: "noreferrer",
                    endIcon: c.default.createElement(q.f, null),
                    size: "small",
                    target: "_blank",
                    disableRipple: !0
                }, d))
            },
            U = a => {
                let {
                    isAnalyticsCookieAccepted: d,
                    setIsAnalyticsCookieAccepted: e
                } = a, {
                    classes: f
                } = O(), {
                    translate: g
                } = (0, b.A)();
                return c.default.createElement(m.f, {
                    className: f.accordion
                }, c.default.createElement(n.f, {
                    className: f.accordionSummary
                }, c.default.createElement(j.f, {
                    variant: "h6"
                }, g(E.AnalyticsCookie)), c.default.createElement(r.f, {
                    checked: d,
                    onChange: (a, b) => {
                        e(b)
                    },
                    "aria-label": g(E.AnalyticsCookie),
                    size: "small"
                })), c.default.createElement(o.f, null, c.default.createElement(N, {
                    key: H.RBXViralAcquisition,
                    cookieName: H.RBXViralAcquisition,
                    description: g(E.RBXViralAcquisitionDescription)
                }), c.default.createElement(N, {
                    key: H.RBXSource,
                    cookieName: H.RBXSource,
                    description: g(E.RBXSourceDescription)
                }), c.default.createElement(T, {
                    href: "https://marketingplatform.google.com/about/analytics/",
                    text: g(E.GoogleAnalytics)
                }), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0
                }, g(E.OwnedBy), " ", "Google Inc."), c.default.createElement(Q, {
                    title: g(E.GoogleAnalyticsPurposeHeader),
                    content: g(E.GoogleAnalyticsPurposeDescription)
                }), c.default.createElement(j.f, {
                    variant: "body2"
                }, g(E.CompanyCollectionHeader)), B.map(a => c.default.createElement(Q, {
                    key: a.label,
                    title: g(a.label),
                    content: g(a.content),
                    secondary: !0
                })), c.default.createElement(R, null)))
            },
            V = (0, d.f)()(a => ({
                accordionSummary: {
                    display: "flex",
                    alignItems: "center",
                    gap: "12px",
                    ["& .".concat(l.f.content)]: {
                        margin: 0,
                        "&.Mui-expanded": {
                            margin: 0
                        }
                    },
                    "&.Mui-expanded": {
                        minHeight: "48px"
                    }
                },
                accordion: {
                    "&::before": {
                        height: 0
                    },
                    "&.Mui-expanded": {
                        margin: 0
                    }
                },
                paragraph: {
                    marginBottom: "12px"
                },
                dialogContent: {
                    ["&.".concat(s.d.root)]: {
                        paddingTop: "12px"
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
                accordionSection: {
                    marginTop: "12px"
                },
                accordionContainer: {
                    border: "1px solid ".concat(a.palette.components.divider),
                    "&:first-of-type": {
                        borderTopLeftRadius: "12px",
                        borderTopRightRadius: "12px"
                    },
                    "&:last-of-type": {
                        borderTop: "none",
                        borderBottomLeftRadius: "12px",
                        borderBottomRightRadius: "12px"
                    },
                    "&:first-of-type:last-of-type": {
                        borderTop: "1px solid ".concat(a.palette.components.divider)
                    }
                }
            })),
            W = a => {
                var d;
                let {
                    open: e,
                    onClose: f,
                    onSave: g,
                    isAnalyticsCookieAccepted: h,
                    setIsAnalyticsCookieAccepted: i
                } = a, {
                    translate: l
                } = (0, b.A)(), {
                    classes: m
                } = V(), {
                    cookiePolicy: n
                } = L();
                return n ? c.default.createElement(t.f, {
                    open: e,
                    onClose: f
                }, c.default.createElement(u.f, null, l(E.ConsentToolModalTitle)), c.default.createElement(v.f, {
                    className: m.dialogContent
                }, c.default.createElement(j.f, {
                    variant: "h6"
                }, l(E.InfoCollectionHeader)), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0,
                    className: m.paragraph,
                    color: "secondary"
                }, l(E.InfoCollectionContent)), c.default.createElement(j.f, {
                    variant: "h6"
                }, l(E.InfoCollectionHeader2)), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0,
                    className: m.paragraph,
                    color: "secondary"
                }, l(E.InfoCollectionContent2)), c.default.createElement(j.f, {
                    variant: "h6"
                }, l(E.InfoPartnerCollectionHeader)), c.default.createElement(j.f, {
                    variant: "body2",
                    paragraph: !0,
                    className: m.paragraph,
                    color: "secondary"
                }, l(E.InfoPartnerCollectionContent)), c.default.createElement(T, {
                    href: "https://www.roblox.com/support",
                    text: l(E.RequestData)
                }), c.default.createElement(T, {
                    href: y,
                    text: l(E.PrivacyPolicy)
                }), c.default.createElement("div", {
                    className: m.accordionSection
                }, (null == (d = n.EssentialCookieList) ? void 0 : d.length) > 0 && c.default.createElement("div", {
                    className: m.accordionContainer
                }, c.default.createElement(P, null)), c.default.createElement("div", {
                    className: m.accordionContainer
                }, c.default.createElement(U, {
                    isAnalyticsCookieAccepted: h,
                    setIsAnalyticsCookieAccepted: i
                })))), c.default.createElement(w.f, null, c.default.createElement(k.f, {
                    color: "secondary",
                    variant: "outlined",
                    onClick: f
                }, l(E.CancelBtn)), c.default.createElement(k.f, {
                    color: "primaryBrand",
                    variant: "contained",
                    onClick: g
                }, l(E.SaveBtn)))) : null
            },
            X = a => {
                let {
                    isOpen: b,
                    onClose: d,
                    onSave: e
                } = a, {
                    cookiePolicy: f,
                    acceptAll: g,
                    declineAll: h,
                    hasAcceptedAnalyticsCookie: i
                } = L(), [j, k] = (0, c.useState)(i), l = (0, c.useCallback)(() => {
                    j ? g() : h(), e()
                }, [g, h, j, e]);
                return f ? c.default.createElement(W, {
                    open: b,
                    onClose: d,
                    isAnalyticsCookieAccepted: j,
                    setIsAnalyticsCookieAccepted: k,
                    onSave: l
                }) : null
            },
            Y = (0, b.K)(() => {
                let {
                    acceptAll: a,
                    declineAll: b,
                    shouldShowBanner: d
                } = L(), [e, f] = (0, c.useState)(!1), [g, h] = (0, c.useState)(!1);
                (0, c.useEffect)(() => {
                    d && h(!0)
                }, [d]);
                let i = (0, c.useCallback)(() => {
                        a(), h(!1)
                    }, [a]),
                    j = (0, c.useCallback)(() => {
                        b(), h(!1)
                    }, [b]),
                    k = (0, c.useCallback)(() => {
                        f(!0), h(!1)
                    }, []),
                    l = (0, c.useCallback)(() => {
                        f(!1), h(!0)
                    }, []),
                    m = (0, c.useCallback)(() => {
                        f(!1), h(!1)
                    }, []);
                return c.default.createElement(c.default.Fragment, null, c.default.createElement(G, {
                    isOpen: g,
                    onAcceptAll: i,
                    onDeclineAll: j,
                    onLearnMore: k
                }), c.default.createElement(X, {
                    isOpen: e,
                    onClose: l,
                    onSave: m
                }))
            }, ["Feature.Tracking", "CommonUI.Controls"]);
        a.s(["a", 0, L, "b", 0, a => {
            let {
                children: b,
                robloxSiteDomain: d,
                initialCookiePolicy: e,
                initialPreferences: f,
                forceShowBanner: g = !1
            } = a, [h, i] = (0, c.useState)(null != e ? e : null), [j, k] = (0, c.useState)(null != f ? f : (() => {
                if ("u" < typeof document) return J;
                let a = document.cookie.split("; ").find(a => a.startsWith("".concat(I, "=")));
                if (!a) return J;
                let b = new Map(a.slice(I.length + 1).split("&").map(a => {
                    let [b, c] = a.split("=");
                    return [b, "true" === c]
                }));
                return Object.values(H).reduce((a, c) => {
                    var d;
                    return a[c] = null != (d = b.get(c)) && d, a
                }, {
                    ...J
                })
            })()), [l, m] = (0, c.useState)(!e), [n, o] = (0, c.useState)(null), p = (0, c.useMemo)(() => !!g || !!(null == h ? void 0 : h.ShouldDisplayCookieBannerV3) && !(!("u" < typeof document) && document.cookie.split("; ").some(a => a.startsWith("".concat(I, "=")))), [null == h ? void 0 : h.ShouldDisplayCookieBannerV3, g]);
            (0, c.useEffect)(() => {
                e || (async () => {
                    try {
                        var a, b, c;
                        let e = await fetch("https://apis.".concat(d, "/guac-v2/v1/bundles/cookie-policy"));
                        if (!e.ok) throw Error("Failed to fetch cookie policy");
                        let f = await e.json();
                        i({
                            ShouldDisplayCookieBannerV3: null != (a = f.ShouldDisplayCookieBannerV3) && a,
                            NonEssentialCookieList: null != (b = f.NonEssentialCookieList) ? b : [],
                            EssentialCookieList: null != (c = f.EssentialCookieList) ? c : []
                        }), m(!1)
                    } catch (a) {
                        o(a instanceof Error ? a : Error("Unknown error")), m(!1)
                    }
                })()
            }, [d, e]);
            let q = (0, c.useCallback)((a, b) => {
                    k(c => {
                        let d = {
                            ...c,
                            [a]: b
                        };
                        return M(d), d
                    })
                }, []),
                r = (0, c.useCallback)(() => {
                    if (!h) return;
                    let a = h.NonEssentialCookieList.reduce((a, b) => (a[b] = !0, a), {
                        ...J
                    });
                    M(a), k(a)
                }, [h]),
                s = (0, c.useCallback)(() => {
                    if (!h) return;
                    let a = h.NonEssentialCookieList.reduce((a, b) => (a[b] = !1, a), {
                        ...J
                    });
                    M(a), k(a)
                }, [h]),
                t = (0, c.useMemo)(() => Object.values(j).some(a => a), [j]),
                u = (0, c.useMemo)(() => ({
                    cookiePolicy: h,
                    preferences: j,
                    updatePreference: q,
                    acceptAll: r,
                    declineAll: s,
                    isLoading: l,
                    error: n,
                    hasAcceptedAnalyticsCookie: t,
                    shouldShowBanner: p
                }), [h, j, l, n, r, s, q, t, p]);
            return c.default.createElement(K.Provider, {
                value: u
            }, b)
        }, "n", 0, Y], 260241)
    }]
})(), 637181, (a, b, c) => {
    b.exports = a.r(541366)
}]);

//# debugId=683abcb7-ca9c-6ae9-5f6d-a804569d804f
//# sourceMappingURL=356xqilv9bfc4.js.map