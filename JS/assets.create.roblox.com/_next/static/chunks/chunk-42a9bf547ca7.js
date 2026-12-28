;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "dac660b8-5280-16b0-8f53-df0dbe306c64")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 764665, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 899196, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 315353, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 57504, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 26734, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(433659),
            f = a.i(179183),
            g = a.i(535545),
            h = a.i(370961),
            i = a.i(219155),
            j = a.i(677484),
            k = a.i(785517),
            l = a.i(365434),
            m = a.i(268953),
            n = a.i(657698),
            o = a.i(908257),
            p = a.i(611785),
            q = a.i(839592),
            r = a.i(49167);
        a.i(648335), a.i(170418);
        var s = a.i(274438),
            t = a.i(550934);

        function u(a) {
            return a.substring(2).toLowerCase()
        }

        function v(a) {
            let {
                children: b,
                disableReactTree: d = !1,
                mouseEvent: e = "onClick",
                onClickAway: f,
                touchEvent: g = "onTouchEnd"
            } = a, i = c.useRef(!1), j = c.useRef(null), l = c.useRef(!1), m = c.useRef(!1);
            c.useEffect(() => (setTimeout(() => {
                l.current = !0
            }, 0), () => {
                l.current = !1
            }), []);
            let n = (0, p.u)((0, q.g)(b), j),
                o = (0, h.u)(a => {
                    let b = m.current;
                    m.current = !1;
                    let c = (0, r.o)(j.current);
                    if (!(!l.current || !j.current || "clientX" in a && (c.documentElement.clientWidth < a.clientX || c.documentElement.clientHeight < a.clientY))) {
                        if (i.current) return void(i.current = !1);
                        (a.composedPath ? a.composedPath().indexOf(j.current) > -1 : !c.documentElement.contains(a.target) || j.current.contains(a.target)) || !d && b || f(a)
                    }
                }),
                s = a => c => {
                    m.current = !0;
                    let d = b.props[a];
                    d && d(c)
                },
                t = {
                    ref: n
                };
            return !1 !== g && (t[g] = s(g)), c.useEffect(() => {
                if (!1 !== g) {
                    let a = u(g),
                        b = (0, r.o)(j.current),
                        c = () => {
                            i.current = !0
                        };
                    return b.addEventListener(a, o), b.addEventListener("touchmove", c), () => {
                        b.removeEventListener(a, o), b.removeEventListener("touchmove", c)
                    }
                }
            }, [o, g]), !1 !== e && (t[e] = s(e)), c.useEffect(() => {
                if (!1 !== e) {
                    let a = u(e),
                        b = (0, r.o)(j.current);
                    return b.addEventListener(a, o), () => {
                        b.removeEventListener(a, o)
                    }
                }
            }, [o, e]), (0, k.jsx)(c.Fragment, {
                children: c.cloneElement(b, t)
            })
        }

        function w(a) {
            return (0, e.g)("MuiSnackbarContent", a)
        }(0, j.g)("MuiSnackbarContent", ["root", "message", "action"]);
        let x = ["action", "className", "message", "role"],
            y = (0, l.s)(s.M, {
                name: "MuiSnackbarContent",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })(a => {
                let {
                    theme: b
                } = a, c = "light" === b.palette.mode ? .8 : .98, d = (0, e.n)(b.palette.background.default, c);
                return (0, f._)({}, b.typography.body2, {
                    color: b.vars ? b.vars.palette.SnackbarContent.color : b.palette.getContrastText(d),
                    backgroundColor: b.vars ? b.vars.palette.SnackbarContent.bg : d,
                    display: "flex",
                    alignItems: "center",
                    flexWrap: "wrap",
                    padding: "6px 16px",
                    borderRadius: (b.vars || b).shape.borderRadius,
                    flexGrow: 1,
                    [b.breakpoints.up("sm")]: {
                        flexGrow: "initial",
                        minWidth: 288
                    }
                })
            }),
            z = (0, l.s)("div", {
                name: "MuiSnackbarContent",
                slot: "Message",
                overridesResolver: (a, b) => b.message
            })({
                padding: "8px 0"
            }),
            A = (0, l.s)("div", {
                name: "MuiSnackbarContent",
                slot: "Action",
                overridesResolver: (a, b) => b.action
            })({
                display: "flex",
                alignItems: "center",
                marginLeft: "auto",
                paddingLeft: 16,
                marginRight: -8
            }),
            B = c.forwardRef(function(a, b) {
                let c = (0, m.u)({
                        props: a,
                        name: "MuiSnackbarContent"
                    }),
                    {
                        action: d,
                        className: g,
                        message: h,
                        role: i = "alert"
                    } = c,
                    j = (0, e._)(c, x),
                    n = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, l.a)({
                            root: ["root"],
                            action: ["action"],
                            message: ["message"]
                        }, w, b)
                    })(c);
                return (0, k.jsxs)(y, (0, f._)({
                    role: i,
                    square: !0,
                    elevation: 6,
                    className: (0, l.c)(n.root, g),
                    ownerState: c,
                    ref: b
                }, j, {
                    children: [(0, k.jsx)(z, {
                        className: n.message,
                        ownerState: c,
                        children: h
                    }), d ? (0, k.jsx)(A, {
                        className: n.action,
                        ownerState: c,
                        children: d
                    }) : null]
                }))
            });

        function C(a) {
            return (0, e.g)("MuiSnackbar", a)
        }(0, j.g)("MuiSnackbar", ["root", "anchorOriginTopCenter", "anchorOriginBottomCenter", "anchorOriginTopRight", "anchorOriginBottomRight", "anchorOriginTopLeft", "anchorOriginBottomLeft"]);
        let D = ["onEnter", "onExited"],
            E = ["action", "anchorOrigin", "autoHideDuration", "children", "className", "ClickAwayListenerProps", "ContentProps", "disableWindowBlurListener", "message", "onBlur", "onClose", "onFocus", "onMouseEnter", "onMouseLeave", "open", "resumeHideDuration", "TransitionComponent", "transitionDuration", "TransitionProps"],
            F = (0, l.s)("div", {
                name: "MuiSnackbar",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, b["anchorOrigin".concat((0, e.a)(c.anchorOrigin.vertical)).concat((0, e.a)(c.anchorOrigin.horizontal))]]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, f._)({
                    zIndex: (b.vars || b).zIndex.snackbar,
                    position: "fixed",
                    display: "flex",
                    left: 8,
                    right: 8,
                    justifyContent: "center",
                    alignItems: "center"
                }, "top" === c.anchorOrigin.vertical ? {
                    top: 8
                } : {
                    bottom: 8
                }, "left" === c.anchorOrigin.horizontal && {
                    justifyContent: "flex-start"
                }, "right" === c.anchorOrigin.horizontal && {
                    justifyContent: "flex-end"
                }, {
                    [b.breakpoints.up("sm")]: (0, f._)({}, "top" === c.anchorOrigin.vertical ? {
                        top: 24
                    } : {
                        bottom: 24
                    }, "center" === c.anchorOrigin.horizontal && {
                        left: "50%",
                        right: "auto",
                        transform: "translateX(-50%)"
                    }, "left" === c.anchorOrigin.horizontal && {
                        left: 24,
                        right: "auto"
                    }, "right" === c.anchorOrigin.horizontal && {
                        right: 24,
                        left: "auto"
                    })
                })
            }),
            G = c.forwardRef(function(a, b) {
                let d = (0, m.u)({
                        props: a,
                        name: "MuiSnackbar"
                    }),
                    j = (0, n.u)(),
                    p = {
                        enter: j.transitions.duration.enteringScreen,
                        exit: j.transitions.duration.leavingScreen
                    },
                    {
                        action: q,
                        anchorOrigin: {
                            vertical: r,
                            horizontal: s
                        } = {
                            vertical: "bottom",
                            horizontal: "left"
                        },
                        autoHideDuration: u = null,
                        children: w,
                        className: x,
                        ClickAwayListenerProps: y,
                        ContentProps: z,
                        disableWindowBlurListener: A = !1,
                        message: G,
                        open: H,
                        TransitionComponent: I = t.G,
                        transitionDuration: J = p,
                        TransitionProps: {
                            onEnter: K,
                            onExited: L
                        } = {}
                    } = d,
                    M = (0, e._)(d.TransitionProps, D),
                    N = (0, e._)(d, E),
                    O = (0, f._)({}, d, {
                        anchorOrigin: {
                            vertical: r,
                            horizontal: s
                        },
                        autoHideDuration: u,
                        disableWindowBlurListener: A,
                        TransitionComponent: I,
                        transitionDuration: J
                    }),
                    P = (a => {
                        let {
                            classes: b,
                            anchorOrigin: c
                        } = a, d = {
                            root: ["root", "anchorOrigin".concat((0, e.a)(c.vertical)).concat((0, e.a)(c.horizontal))]
                        };
                        return (0, l.a)(d, C, b)
                    })(O),
                    {
                        getRootProps: Q,
                        onClickAway: R
                    } = function() {
                        let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                            {
                                autoHideDuration: b = null,
                                disableWindowBlurListener: d = !1,
                                onClose: e,
                                open: j,
                                resumeHideDuration: k
                            } = a,
                            l = (0, g.u)();
                        c.useEffect(() => {
                            if (j) return document.addEventListener("keydown", a), () => {
                                document.removeEventListener("keydown", a)
                            };

                            function a(a) {
                                a.defaultPrevented || "Escape" !== a.key && "Esc" !== a.key || null == e || e(a, "escapeKeyDown")
                            }
                        }, [j, e]);
                        let m = (0, h.u)((a, b) => {
                                null == e || e(a, b)
                            }),
                            n = (0, h.u)(a => {
                                e && null != a && l.start(a, () => {
                                    m(null, "timeout")
                                })
                            });
                        c.useEffect(() => (j && n(b), l.clear), [j, b, n, l]);
                        let o = l.clear,
                            p = c.useCallback(() => {
                                null != b && n(null != k ? k : .5 * b)
                            }, [b, k, n]);
                        return c.useEffect(() => {
                            if (!d && j) return window.addEventListener("focus", p), window.addEventListener("blur", o), () => {
                                window.removeEventListener("focus", p), window.removeEventListener("blur", o)
                            }
                        }, [d, j, p, o]), {
                            getRootProps: function() {
                                let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                    c = (0, f._)({}, (0, i.e)(a), (0, i.e)(b));
                                return (0, f._)({
                                    role: "presentation"
                                }, b, c, {
                                    onBlur: a => {
                                        let b = c.onBlur;
                                        null == b || b(a), p()
                                    },
                                    onFocus: a => {
                                        let b = c.onFocus;
                                        null == b || b(a), o()
                                    },
                                    onMouseEnter: a => {
                                        let b = c.onMouseEnter;
                                        null == b || b(a), o()
                                    },
                                    onMouseLeave: a => {
                                        let b = c.onMouseLeave;
                                        null == b || b(a), p()
                                    }
                                })
                            },
                            onClickAway: a => {
                                null == e || e(a, "clickaway")
                            }
                        }
                    }((0, f._)({}, O)),
                    [S, T] = c.useState(!0),
                    U = (0, o.u)({
                        elementType: F,
                        getSlotProps: Q,
                        externalForwardedProps: N,
                        ownerState: O,
                        additionalProps: {
                            ref: b
                        },
                        className: [P.root, x]
                    });
                return !H && S ? null : (0, k.jsx)(v, (0, f._)({
                    onClickAway: R
                }, y, {
                    children: (0, k.jsx)(F, (0, f._)({}, U, {
                        children: (0, k.jsx)(I, (0, f._)({
                            appear: !0,
                            in: H,
                            timeout: J,
                            direction: "top" === r ? "down" : "up",
                            onEnter: (a, b) => {
                                T(!1), K && K(a, b)
                            },
                            onExited: a => {
                                T(!0), L && L(a)
                            }
                        }, M, {
                            children: w || (0, k.jsx)(B, (0, f._)({
                                message: G,
                                action: q
                            }, z))
                        }))
                    }))
                }))
            });
        var H = (0, d.f)({
                name: "Snackbar"
            })(function(a) {
                return {
                    root: (0, b._)((0, b._)({
                        boxShadow: a.elevation.overlay
                    }, a.border.radius.medium), {
                        backgroundColor: a.palette.background.snackbar,
                        color: a.palette.content.standard
                    })
                }
            }),
            I = (0, c.forwardRef)(function(a, d) {
                var e = a.ContentProps,
                    f = a.autoHide,
                    g = a.anchorOrigin,
                    h = a.className,
                    i = a.classes,
                    j = (0, b.a)(a, ["ContentProps", "autoHide", "anchorOrigin", "className", "classes"]),
                    k = H(void 0, {
                        props: {
                            classes: null == e ? void 0 : e.classes
                        }
                    });
                return c.default.createElement(G, (0, b._)({}, j, {
                    classes: (0, b._)((0, b._)({}, i), {
                        root: k.cx(null == i ? void 0 : i.root, h)
                    }),
                    ref: d,
                    anchorOrigin: (0, b._)({
                        vertical: "bottom",
                        horizontal: "left"
                    }, g),
                    autoHideDuration: void 0 !== f && f ? 4e3 : null,
                    ContentProps: {
                        classes: k.classes
                    }
                }))
            });
        a.s(["S", 0, I])
    }, 260022, a => {
        let b = {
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
        a.s(["H", 0, a => "luobu" === a ? "https://create.roblox.cn" : "https://create.roblox.com", "h", 0, (a, c, d) => {
            var e, f;
            return (null == (f = b[a]) || null == (e = f[d]) ? void 0 : e[c]) || (console.warn("No URL found for ".concat(a, " in environment ").concat(c, " and target ").concat(d)), "")
        }])
    }]);
})()

//# debugId=dac660b8-5280-16b0-8f53-df0dbe306c64
//# sourceMappingURL=3xmplw1p5fx9o.js.map