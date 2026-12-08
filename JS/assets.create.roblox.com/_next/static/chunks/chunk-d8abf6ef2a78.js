;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "03bc6d57-9c77-466d-5f6c-d0ec538d2748")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 348134, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484),
            g = a.i(785517),
            h = a.i(268953);

        function i(a) {
            return (0, b.g)("MuiCardMedia", a)
        }
        a.i(386856), (0, f.g)("MuiCardMedia", ["root", "media", "img"]);
        let j = ["children", "className", "component", "image", "src", "style"],
            k = (0, e.s)("div", {
                name: "MuiCardMedia",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a, {
                        isMediaComponent: d,
                        isImageComponent: e
                    } = c;
                    return [b.root, d && b.media, e && b.img]
                }
            })(a => {
                let {
                    ownerState: b
                } = a;
                return (0, c._)({
                    display: "block",
                    backgroundSize: "cover",
                    backgroundRepeat: "no-repeat",
                    backgroundPosition: "center"
                }, b.isMediaComponent && {
                    width: "100%"
                }, b.isImageComponent && {
                    objectFit: "cover"
                })
            }),
            l = ["video", "audio", "picture", "iframe", "img"],
            m = ["picture", "img"],
            n = d.forwardRef(function(a, d) {
                let f = (0, h.u)({
                        props: a,
                        name: "MuiCardMedia"
                    }),
                    {
                        children: n,
                        className: o,
                        component: p = "div",
                        image: q,
                        src: r,
                        style: s
                    } = f,
                    t = (0, b._)(f, j),
                    u = -1 !== l.indexOf(p),
                    v = !u && q ? (0, c._)({
                        backgroundImage: 'url("'.concat(q, '")')
                    }, s) : s,
                    w = (0, c._)({}, f, {
                        component: p,
                        isMediaComponent: u,
                        isImageComponent: -1 !== m.indexOf(p)
                    }),
                    x = (a => {
                        let {
                            classes: b,
                            isMediaComponent: c,
                            isImageComponent: d
                        } = a;
                        return (0, e.a)({
                            root: ["root", c && "media", d && "img"]
                        }, i, b)
                    })(w);
                return (0, g.jsx)(k, (0, c._)({
                    className: (0, e.c)(x.root, o),
                    as: p,
                    role: !u && q ? "img" : void 0,
                    ref: d,
                    style: v,
                    ownerState: w,
                    src: u ? q || r : void 0
                }, t, {
                    children: n
                }))
            });
        a.s(["M", 0, n])
    }, 59203, 598317, a => {
        let b;
        var c = a.i(225226),
            d = a.i(643766),
            e = a.i(231543),
            f = a.i(130933),
            g = a.i(677484),
            h = a.i(433659),
            i = a.i(179183),
            j = a.i(365434),
            k = a.i(415014),
            l = a.i(546538),
            m = a.i(693043),
            n = a.i(929960),
            o = a.i(611785),
            p = a.i(621083),
            q = a.i(370961),
            r = a.i(49167),
            s = a.i(219155),
            t = a.i(924147),
            u = a.i(251024),
            v = a.i(785517),
            w = a.i(268953),
            x = a.i(908257);

        function y(a, b) {
            return a - b
        }

        function z(a, b) {
            var c;
            let {
                index: d
            } = null != (c = a.reduce((a, c, d) => {
                let e = Math.abs(b - c);
                return null === a || e < a.distance || e === a.distance ? {
                    distance: e,
                    index: d
                } : a
            }, null)) ? c : {};
            return d
        }

        function A(a, b) {
            if (void 0 !== b.current && a.changedTouches) {
                for (let c = 0; c < a.changedTouches.length; c += 1) {
                    let d = a.changedTouches[c];
                    if (d.identifier === b.current) return {
                        x: d.clientX,
                        y: d.clientY
                    }
                }
                return !1
            }
            return {
                x: a.clientX,
                y: a.clientY
            }
        }
        a.i(386856);

        function B(a) {
            let {
                values: b,
                newValue: c,
                index: d
            } = a, e = b.slice();
            return e[d] = c, e.sort(y)
        }

        function C(a) {
            var b, c, d;
            let {
                sliderRef: e,
                activeIndex: f,
                setActive: g
            } = a, h = (0, r.o)(e.current);
            null != (b = e.current) && b.contains(h.activeElement) && Number(null == h || null == (c = h.activeElement) ? void 0 : c.getAttribute("data-index")) === f || null == (d = e.current) || d.querySelector('[type="range"][data-index="'.concat(f, '"]')).focus(), g && g(f)
        }

        function D(a, b) {
            return "number" == typeof a && "number" == typeof b ? a === b : "object" == typeof a && "object" == typeof b && function(a, b) {
                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : (a, b) => a === b;
                return a.length === b.length && a.every((a, d) => c(a, b[d]))
            }(a, b)
        }
        let E = {
                horizontal: {
                    offset: a => ({
                        left: "".concat(a, "%")
                    }),
                    leap: a => ({
                        width: "".concat(a, "%")
                    })
                },
                "horizontal-reverse": {
                    offset: a => ({
                        right: "".concat(a, "%")
                    }),
                    leap: a => ({
                        width: "".concat(a, "%")
                    })
                },
                vertical: {
                    offset: a => ({
                        bottom: "".concat(a, "%")
                    }),
                    leap: a => ({
                        height: "".concat(a, "%")
                    })
                }
            },
            F = a => a;

        function G() {
            return void 0 === b && (b = "u" < typeof CSS || "function" != typeof CSS.supports || CSS.supports("touch-action", "none")), b
        }

        function H(a) {
            return (0, h.g)("MuiSlider", a)
        }
        var I = (0, g.g)("MuiSlider", ["root", "active", "colorPrimary", "colorSecondary", "colorError", "colorInfo", "colorSuccess", "colorWarning", "disabled", "dragging", "focusVisible", "mark", "markActive", "marked", "markLabel", "markLabelActive", "rail", "sizeSmall", "thumb", "thumbColorPrimary", "thumbColorSecondary", "thumbColorError", "thumbColorSuccess", "thumbColorInfo", "thumbColorWarning", "track", "trackInverted", "trackFalse", "thumbSizeSmall", "valueLabel", "valueLabelOpen", "valueLabelCircle", "valueLabelLabel", "vertical"]);
        let J = ["aria-label", "aria-valuetext", "aria-labelledby", "component", "components", "componentsProps", "color", "classes", "className", "disableSwap", "disabled", "getAriaLabel", "getAriaValueText", "marks", "max", "min", "name", "onChange", "onChangeCommitted", "orientation", "shiftStep", "size", "step", "scale", "slotProps", "slots", "tabIndex", "track", "value", "valueLabelDisplay", "valueLabelFormat"];

        function K(a) {
            return a
        }
        let L = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, b["color".concat((0, h.a)(c.color))], "medium" !== c.size && b["size".concat((0, h.a)(c.size))], c.marked && b.marked, "vertical" === c.orientation && b.vertical, "inverted" === c.track && b.trackInverted, !1 === c.track && b.trackFalse]
                }
            })(a => {
                var b;
                let {
                    theme: c
                } = a;
                return {
                    borderRadius: 12,
                    boxSizing: "content-box",
                    display: "inline-block",
                    position: "relative",
                    cursor: "pointer",
                    touchAction: "none",
                    WebkitTapHighlightColor: "transparent",
                    "@media print": {
                        colorAdjust: "exact"
                    },
                    ["&.".concat(I.disabled)]: {
                        pointerEvents: "none",
                        cursor: "default",
                        color: (c.vars || c).palette.grey[400]
                    },
                    ["&.".concat(I.dragging)]: {
                        ["& .".concat(I.thumb, ", & .").concat(I.track)]: {
                            transition: "none"
                        }
                    },
                    variants: [...Object.keys((null != (b = c.vars) ? b : c).palette).filter(a => {
                        var b;
                        return (null != (b = c.vars) ? b : c).palette[a].main
                    }).map(a => ({
                        props: {
                            color: a
                        },
                        style: {
                            color: (c.vars || c).palette[a].main
                        }
                    })), {
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            height: 4,
                            width: "100%",
                            padding: "13px 0",
                            "@media (pointer: coarse)": {
                                padding: "20px 0"
                            }
                        }
                    }, {
                        props: {
                            orientation: "horizontal",
                            size: "small"
                        },
                        style: {
                            height: 2
                        }
                    }, {
                        props: {
                            orientation: "horizontal",
                            marked: !0
                        },
                        style: {
                            marginBottom: 20
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            height: "100%",
                            width: 4,
                            padding: "0 13px",
                            "@media (pointer: coarse)": {
                                padding: "0 20px"
                            }
                        }
                    }, {
                        props: {
                            orientation: "vertical",
                            size: "small"
                        },
                        style: {
                            width: 2
                        }
                    }, {
                        props: {
                            orientation: "vertical",
                            marked: !0
                        },
                        style: {
                            marginRight: 44
                        }
                    }]
                }
            }),
            M = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "Rail",
                overridesResolver: (a, b) => b.rail
            })({
                display: "block",
                position: "absolute",
                borderRadius: "inherit",
                backgroundColor: "currentColor",
                opacity: .38,
                variants: [{
                    props: {
                        orientation: "horizontal"
                    },
                    style: {
                        width: "100%",
                        height: "inherit",
                        top: "50%",
                        transform: "translateY(-50%)"
                    }
                }, {
                    props: {
                        orientation: "vertical"
                    },
                    style: {
                        height: "100%",
                        width: "inherit",
                        left: "50%",
                        transform: "translateX(-50%)"
                    }
                }, {
                    props: {
                        track: "inverted"
                    },
                    style: {
                        opacity: 1
                    }
                }]
            }),
            N = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "Track",
                overridesResolver: (a, b) => b.track
            })(a => {
                var b;
                let {
                    theme: c
                } = a;
                return {
                    display: "block",
                    position: "absolute",
                    borderRadius: "inherit",
                    border: "1px solid currentColor",
                    backgroundColor: "currentColor",
                    transition: c.transitions.create(["left", "width", "bottom", "height"], {
                        duration: c.transitions.duration.shortest
                    }),
                    variants: [{
                        props: {
                            size: "small"
                        },
                        style: {
                            border: "none"
                        }
                    }, {
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            height: "inherit",
                            top: "50%",
                            transform: "translateY(-50%)"
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            width: "inherit",
                            left: "50%",
                            transform: "translateX(-50%)"
                        }
                    }, {
                        props: {
                            track: !1
                        },
                        style: {
                            display: "none"
                        }
                    }, ...Object.keys((null != (b = c.vars) ? b : c).palette).filter(a => {
                        var b;
                        return (null != (b = c.vars) ? b : c).palette[a].main
                    }).map(a => ({
                        props: {
                            color: a,
                            track: "inverted"
                        },
                        style: (0, i._)({}, c.vars ? {
                            backgroundColor: c.vars.palette.Slider["".concat(a, "Track")],
                            borderColor: c.vars.palette.Slider["".concat(a, "Track")]
                        } : (0, i._)({
                            backgroundColor: (0, h.l)(c.palette[a].main, .62),
                            borderColor: (0, h.l)(c.palette[a].main, .62)
                        }, c.applyStyles("dark", {
                            backgroundColor: (0, h.j)(c.palette[a].main, .5)
                        }), c.applyStyles("dark", {
                            borderColor: (0, h.j)(c.palette[a].main, .5)
                        })))
                    }))]
                }
            }),
            O = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "Thumb",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.thumb, b["thumbColor".concat((0, h.a)(c.color))], "medium" !== c.size && b["thumbSize".concat((0, h.a)(c.size))]]
                }
            })(a => {
                var b;
                let {
                    theme: c
                } = a;
                return {
                    position: "absolute",
                    width: 20,
                    height: 20,
                    boxSizing: "border-box",
                    borderRadius: "50%",
                    outline: 0,
                    backgroundColor: "currentColor",
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    transition: c.transitions.create(["box-shadow", "left", "bottom"], {
                        duration: c.transitions.duration.shortest
                    }),
                    "&::before": {
                        position: "absolute",
                        content: '""',
                        borderRadius: "inherit",
                        width: "100%",
                        height: "100%",
                        boxShadow: (c.vars || c).shadows[2]
                    },
                    "&::after": {
                        position: "absolute",
                        content: '""',
                        borderRadius: "50%",
                        width: 42,
                        height: 42,
                        top: "50%",
                        left: "50%",
                        transform: "translate(-50%, -50%)"
                    },
                    ["&.".concat(I.disabled)]: {
                        "&:hover": {
                            boxShadow: "none"
                        }
                    },
                    variants: [{
                        props: {
                            size: "small"
                        },
                        style: {
                            width: 12,
                            height: 12,
                            "&::before": {
                                boxShadow: "none"
                            }
                        }
                    }, {
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            top: "50%",
                            transform: "translate(-50%, -50%)"
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            left: "50%",
                            transform: "translate(-50%, 50%)"
                        }
                    }, ...Object.keys((null != (b = c.vars) ? b : c).palette).filter(a => {
                        var b;
                        return (null != (b = c.vars) ? b : c).palette[a].main
                    }).map(a => ({
                        props: {
                            color: a
                        },
                        style: {
                            ["&:hover, &.".concat(I.focusVisible)]: (0, i._)({}, c.vars ? {
                                boxShadow: "0px 0px 0px 8px rgba(".concat(c.vars.palette[a].mainChannel, " / 0.16)")
                            } : {
                                boxShadow: "0px 0px 0px 8px ".concat((0, h.b)(c.palette[a].main, .16))
                            }, {
                                "@media (hover: none)": {
                                    boxShadow: "none"
                                }
                            }),
                            ["&.".concat(I.active)]: (0, i._)({}, c.vars ? {
                                boxShadow: "0px 0px 0px 14px rgba(".concat(c.vars.palette[a].mainChannel, " / 0.16)")
                            } : {
                                boxShadow: "0px 0px 0px 14px ".concat((0, h.b)(c.palette[a].main, .16))
                            })
                        }
                    }))]
                }
            }),
            P = (0, j.s)(function(a) {
                let {
                    children: b,
                    className: c,
                    value: e
                } = a, f = (a => {
                    let {
                        open: b
                    } = a;
                    return {
                        offset: (0, j.c)(b && I.valueLabelOpen),
                        circle: I.valueLabelCircle,
                        label: I.valueLabelLabel
                    }
                })(a);
                return b ? d.cloneElement(b, {
                    className: (0, j.c)(b.props.className)
                }, (0, v.jsxs)(d.Fragment, {
                    children: [b.props.children, (0, v.jsx)("span", {
                        className: (0, j.c)(f.offset, c),
                        "aria-hidden": !0,
                        children: (0, v.jsx)("span", {
                            className: f.circle,
                            children: (0, v.jsx)("span", {
                                className: f.label,
                                children: e
                            })
                        })
                    })]
                })) : null
            }, {
                name: "MuiSlider",
                slot: "ValueLabel",
                overridesResolver: (a, b) => b.valueLabel
            })(a => {
                let {
                    theme: b
                } = a;
                return (0, i._)({
                    zIndex: 1,
                    whiteSpace: "nowrap"
                }, b.typography.body2, {
                    fontWeight: 500,
                    transition: b.transitions.create(["transform"], {
                        duration: b.transitions.duration.shortest
                    }),
                    position: "absolute",
                    backgroundColor: (b.vars || b).palette.grey[600],
                    borderRadius: 2,
                    color: (b.vars || b).palette.common.white,
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "center",
                    padding: "0.25rem 0.75rem",
                    variants: [{
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            transform: "translateY(-100%) scale(0)",
                            top: "-10px",
                            transformOrigin: "bottom center",
                            "&::before": {
                                position: "absolute",
                                content: '""',
                                width: 8,
                                height: 8,
                                transform: "translate(-50%, 50%) rotate(45deg)",
                                backgroundColor: "inherit",
                                bottom: 0,
                                left: "50%"
                            },
                            ["&.".concat(I.valueLabelOpen)]: {
                                transform: "translateY(-100%) scale(1)"
                            }
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            transform: "translateY(-50%) scale(0)",
                            right: "30px",
                            top: "50%",
                            transformOrigin: "right center",
                            "&::before": {
                                position: "absolute",
                                content: '""',
                                width: 8,
                                height: 8,
                                transform: "translate(-50%, -50%) rotate(45deg)",
                                backgroundColor: "inherit",
                                right: -8,
                                top: "50%"
                            },
                            ["&.".concat(I.valueLabelOpen)]: {
                                transform: "translateY(-50%) scale(1)"
                            }
                        }
                    }, {
                        props: {
                            size: "small"
                        },
                        style: {
                            fontSize: b.typography.pxToRem(12),
                            padding: "0.25rem 0.5rem"
                        }
                    }, {
                        props: {
                            orientation: "vertical",
                            size: "small"
                        },
                        style: {
                            right: "20px"
                        }
                    }]
                })
            }),
            Q = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "Mark",
                shouldForwardProp: a => (0, j.b)(a) && "markActive" !== a,
                overridesResolver: (a, b) => {
                    let {
                        markActive: c
                    } = a;
                    return [b.mark, c && b.markActive]
                }
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    position: "absolute",
                    width: 2,
                    height: 2,
                    borderRadius: 1,
                    backgroundColor: "currentColor",
                    variants: [{
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            top: "50%",
                            transform: "translate(-1px, -50%)"
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            left: "50%",
                            transform: "translate(-50%, 1px)"
                        }
                    }, {
                        props: {
                            markActive: !0
                        },
                        style: {
                            backgroundColor: (b.vars || b).palette.background.paper,
                            opacity: .8
                        }
                    }]
                }
            }),
            R = (0, j.s)("span", {
                name: "MuiSlider",
                slot: "MarkLabel",
                shouldForwardProp: a => (0, j.b)(a) && "markLabelActive" !== a,
                overridesResolver: (a, b) => b.markLabel
            })(a => {
                let {
                    theme: b
                } = a;
                return (0, i._)({}, b.typography.body2, {
                    color: (b.vars || b).palette.text.secondary,
                    position: "absolute",
                    whiteSpace: "nowrap",
                    variants: [{
                        props: {
                            orientation: "horizontal"
                        },
                        style: {
                            top: 30,
                            transform: "translateX(-50%)",
                            "@media (pointer: coarse)": {
                                top: 40
                            }
                        }
                    }, {
                        props: {
                            orientation: "vertical"
                        },
                        style: {
                            left: 36,
                            transform: "translateY(50%)",
                            "@media (pointer: coarse)": {
                                left: 44
                            }
                        }
                    }, {
                        props: {
                            markLabelActive: !0
                        },
                        style: {
                            color: (b.vars || b).palette.text.primary
                        }
                    }]
                })
            }),
            S = a => {
                let {
                    children: b
                } = a;
                return b
            },
            T = d.forwardRef(function(a, b) {
                var c, e, f, g, I, T, U, V, W, X, Y, Z, $, _, aa, ab, ac, ad, ae, af, ag, ah, ai, aj;
                let ak = (0, w.u)({
                        props: a,
                        name: "MuiSlider"
                    }),
                    al = (0, k.u)(),
                    {
                        "aria-label": am,
                        "aria-valuetext": an,
                        "aria-labelledby": ao,
                        component: ap = "span",
                        components: aq = {},
                        componentsProps: ar = {},
                        color: as = "primary",
                        classes: at,
                        className: au,
                        disableSwap: av = !1,
                        disabled: aw = !1,
                        getAriaLabel: ax,
                        getAriaValueText: ay,
                        marks: az = !1,
                        max: aA = 100,
                        min: aB = 0,
                        orientation: aC = "horizontal",
                        shiftStep: aD = 10,
                        size: aE = "medium",
                        step: aF = 1,
                        scale: aG = K,
                        slotProps: aH,
                        slots: aI,
                        track: aJ = "normal",
                        valueLabelDisplay: aK = "off",
                        valueLabelFormat: aL = K
                    } = ak,
                    aM = (0, h._)(ak, J),
                    aN = (0, i._)({}, ak, {
                        isRtl: al,
                        max: aA,
                        min: aB,
                        classes: at,
                        disabled: aw,
                        disableSwap: av,
                        orientation: aC,
                        marks: az,
                        color: as,
                        size: aE,
                        step: aF,
                        shiftStep: aD,
                        scale: aG,
                        track: aJ,
                        valueLabelDisplay: aK,
                        valueLabelFormat: aL
                    }),
                    {
                        axisProps: aO,
                        getRootProps: aP,
                        getHiddenInputProps: aQ,
                        getThumbProps: aR,
                        open: aS,
                        active: aT,
                        axis: aU,
                        focusedThumbIndex: aV,
                        range: aW,
                        dragging: aX,
                        marks: aY,
                        values: aZ,
                        trackOffset: a$,
                        trackLeap: a_,
                        getThumbStyle: a0
                    } = function(a) {
                        let {
                            "aria-labelledby": b,
                            defaultValue: c,
                            disabled: e = !1,
                            disableSwap: f = !1,
                            isRtl: g = !1,
                            marks: h = !1,
                            max: j = 100,
                            min: k = 0,
                            name: u,
                            onChange: v,
                            onChangeCommitted: w,
                            orientation: x = "horizontal",
                            rootRef: H,
                            scale: I = F,
                            step: J = 1,
                            shiftStep: K = 10,
                            tabIndex: L,
                            value: M
                        } = a, N = d.useRef(void 0), [O, P] = d.useState(-1), [Q, R] = d.useState(-1), [S, T] = d.useState(!1), U = d.useRef(0), [V, W] = (0, l.u)({
                            controlled: M,
                            default: null != c ? c : k,
                            name: "Slider"
                        }), X = v && ((a, b, c) => {
                            let d = a.nativeEvent || a,
                                e = new d.constructor(d.type, d);
                            Object.defineProperty(e, "target", {
                                writable: !0,
                                value: {
                                    value: b,
                                    name: u
                                }
                            }), v(e, b, c)
                        }), Y = Array.isArray(V), Z = Y ? V.slice().sort(y) : [V];
                        Z = Z.map(a => null == a ? k : (0, m.c)(a, k, j));
                        let $ = !0 === h && null !== J ? [...Array(Math.floor((j - k) / J) + 1)].map((a, b) => ({
                                value: k + J * b
                            })) : h || [],
                            _ = $.map(a => a.value),
                            {
                                isFocusVisibleRef: aa,
                                onBlur: ab,
                                onFocus: ac,
                                ref: ad
                            } = (0, n.u)(),
                            [ae, af] = d.useState(-1),
                            ag = d.useRef(null),
                            ah = (0, o.u)(ad, ag),
                            ai = (0, o.u)(H, ah),
                            aj = (a, b) => {
                                let c = Number(a.currentTarget.getAttribute("data-index")),
                                    d = Z[c],
                                    e = _.indexOf(d),
                                    g = b;
                                if ($ && null == J) {
                                    let a = _[_.length - 1];
                                    g = g > a ? a : g < _[0] ? _[0] : g < d ? _[e - 1] : _[e + 1]
                                }
                                if (g = (0, m.c)(g, k, j), Y) {
                                    f && (g = (0, m.c)(g, Z[c - 1] || -1 / 0, Z[c + 1] || 1 / 0));
                                    let a = g;
                                    g = B({
                                        values: Z,
                                        newValue: g,
                                        index: c
                                    });
                                    let b = c;
                                    f || (b = g.indexOf(a)), C({
                                        sliderRef: ag,
                                        activeIndex: b
                                    })
                                }
                                W(g), af(c), X && !D(g, V) && X(a, g, c), w && w(a, g)
                            };
                        (0, p.u)(() => {
                            var a;
                            e && ag.current.contains(document.activeElement) && (null == (a = document.activeElement) || a.blur())
                        }, [e]), e && -1 !== O && P(-1), e && -1 !== ae && af(-1);
                        let ak = d.useRef(void 0),
                            al = x;
                        g && "horizontal" === x && (al += "-reverse");
                        let am = a => {
                                let b, c, {
                                        finger: d,
                                        move: e = !1
                                    } = a,
                                    {
                                        current: g
                                    } = ag,
                                    {
                                        width: h,
                                        height: i,
                                        bottom: l,
                                        left: n
                                    } = g.getBoundingClientRect();
                                if (b = 0 === al.indexOf("vertical") ? (l - d.y) / i : (d.x - n) / h, -1 !== al.indexOf("-reverse") && (b = 1 - b), c = (j - k) * b + k, J) c = Number((Math.round((c - k) / J) * J + k).toFixed(function(a) {
                                    if (1 > Math.abs(a)) {
                                        let b = a.toExponential().split("e-"),
                                            c = b[0].split(".")[1];
                                        return (c ? c.length : 0) + parseInt(b[1], 10)
                                    }
                                    let b = a.toString().split(".")[1];
                                    return b ? b.length : 0
                                }(J)));
                                else {
                                    let a = z(_, c);
                                    c = _[a]
                                }
                                c = (0, m.c)(c, k, j);
                                let o = 0;
                                if (Y) {
                                    o = e ? ak.current : z(Z, c), f && (c = (0, m.c)(c, Z[o - 1] || -1 / 0, Z[o + 1] || 1 / 0));
                                    let a = c;
                                    c = B({
                                        values: Z,
                                        newValue: c,
                                        index: o
                                    }), f && e || (ak.current = o = c.indexOf(a))
                                }
                                return {
                                    newValue: c,
                                    activeIndex: o
                                }
                            },
                            an = (0, q.u)(a => {
                                let b = A(a, N);
                                if (!b) return;
                                if (U.current += 1, "mousemove" === a.type && 0 === a.buttons) return void ao(a);
                                let {
                                    newValue: c,
                                    activeIndex: d
                                } = am({
                                    finger: b,
                                    move: !0
                                });
                                C({
                                    sliderRef: ag,
                                    activeIndex: d,
                                    setActive: P
                                }), W(c), !S && U.current > 2 && T(!0), X && !D(c, V) && X(a, c, d)
                            }),
                            ao = (0, q.u)(a => {
                                let b = A(a, N);
                                if (T(!1), !b) return;
                                let {
                                    newValue: c
                                } = am({
                                    finger: b,
                                    move: !0
                                });
                                P(-1), "touchend" === a.type && R(-1), w && w(a, c), N.current = void 0, aq()
                            }),
                            ap = (0, q.u)(a => {
                                if (e) return;
                                G() || a.preventDefault();
                                let b = a.changedTouches[0];
                                null != b && (N.current = b.identifier);
                                let c = A(a, N);
                                if (!1 !== c) {
                                    let {
                                        newValue: b,
                                        activeIndex: d
                                    } = am({
                                        finger: c
                                    });
                                    C({
                                        sliderRef: ag,
                                        activeIndex: d,
                                        setActive: P
                                    }), W(b), X && !D(b, V) && X(a, b, d)
                                }
                                U.current = 0;
                                let d = (0, r.o)(ag.current);
                                d.addEventListener("touchmove", an, {
                                    passive: !0
                                }), d.addEventListener("touchend", ao, {
                                    passive: !0
                                })
                            }),
                            aq = d.useCallback(() => {
                                let a = (0, r.o)(ag.current);
                                a.removeEventListener("mousemove", an), a.removeEventListener("mouseup", ao), a.removeEventListener("touchmove", an), a.removeEventListener("touchend", ao)
                            }, [ao, an]);
                        d.useEffect(() => {
                            let {
                                current: a
                            } = ag;
                            return a.addEventListener("touchstart", ap, {
                                passive: G()
                            }), () => {
                                a.removeEventListener("touchstart", ap), aq()
                            }
                        }, [aq, ap]), d.useEffect(() => {
                            e && aq()
                        }, [e, aq]);
                        let ar = 100 * ((Y ? Z[0] : k) - k) / (j - k),
                            as = 100 * (Z[Z.length - 1] - k) / (j - k) - ar;
                        return {
                            active: O,
                            axis: al,
                            axisProps: E,
                            dragging: S,
                            focusedThumbIndex: ae,
                            getHiddenInputProps: function() {
                                var c, d;
                                let f, h, l, m = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                    n = (0, s.e)(m),
                                    o = {
                                        onChange: (d = n || {}, a => {
                                            var b;
                                            null == (b = d.onChange) || b.call(d, a), aj(a, a.target.valueAsNumber)
                                        }),
                                        onFocus: (f = n || {}, a => {
                                            var b;
                                            let c = Number(a.currentTarget.getAttribute("data-index"));
                                            ac(a), !0 === aa.current && af(c), R(c), null == f || null == (b = f.onFocus) || b.call(f, a)
                                        }),
                                        onBlur: (h = n || {}, a => {
                                            var b;
                                            ab(a), !1 === aa.current && af(-1), R(-1), null == h || null == (b = h.onBlur) || b.call(h, a)
                                        }),
                                        onKeyDown: (l = n || {}, a => {
                                            var b;
                                            if (null !== J) {
                                                let b = Z[Number(a.currentTarget.getAttribute("data-index"))],
                                                    c = null;
                                                ("ArrowLeft" === a.key || "ArrowDown" === a.key) && a.shiftKey || "PageDown" === a.key ? c = Math.max(b - K, k) : (("ArrowRight" === a.key || "ArrowUp" === a.key) && a.shiftKey || "PageUp" === a.key) && (c = Math.min(b + K, j)), null !== c && (aj(a, c), a.preventDefault())
                                            }
                                            null == l || null == (b = l.onKeyDown) || b.call(l, a)
                                        })
                                    },
                                    p = (0, i._)({}, n, o);
                                return (0, i._)({
                                    tabIndex: L,
                                    "aria-labelledby": b,
                                    "aria-orientation": x,
                                    "aria-valuemax": I(j),
                                    "aria-valuemin": I(k),
                                    name: u,
                                    type: "range",
                                    min: a.min,
                                    max: a.max,
                                    step: null === a.step && a.marks ? "any" : null != (c = a.step) ? c : void 0,
                                    disabled: e
                                }, m, p, {
                                    style: (0, i._)({}, t.v, {
                                        direction: g ? "rtl" : "ltr",
                                        width: "100%",
                                        height: "100%"
                                    })
                                })
                            },
                            getRootProps: function() {
                                var a;
                                let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                    c = (0, s.e)(b),
                                    d = {
                                        onMouseDown: (a = c || {}, b => {
                                            var c;
                                            if (null == (c = a.onMouseDown) || c.call(a, b), e || b.defaultPrevented || 0 !== b.button) return;
                                            b.preventDefault();
                                            let d = A(b, N);
                                            if (!1 !== d) {
                                                let {
                                                    newValue: a,
                                                    activeIndex: c
                                                } = am({
                                                    finger: d
                                                });
                                                C({
                                                    sliderRef: ag,
                                                    activeIndex: c,
                                                    setActive: P
                                                }), W(a), X && !D(a, V) && X(b, a, c)
                                            }
                                            U.current = 0;
                                            let f = (0, r.o)(ag.current);
                                            f.addEventListener("mousemove", an, {
                                                passive: !0
                                            }), f.addEventListener("mouseup", ao)
                                        })
                                    },
                                    f = (0, i._)({}, c, d);
                                return (0, i._)({}, b, {
                                    ref: ai
                                }, f)
                            },
                            getThumbProps: function() {
                                var a;
                                let b, c = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                                    d = (0, s.e)(c),
                                    e = {
                                        onMouseOver: (a = d || {}, b => {
                                            var c;
                                            null == (c = a.onMouseOver) || c.call(a, b), R(Number(b.currentTarget.getAttribute("data-index")))
                                        }),
                                        onMouseLeave: (b = d || {}, a => {
                                            var c;
                                            null == (c = b.onMouseLeave) || c.call(b, a), R(-1)
                                        })
                                    };
                                return (0, i._)({}, c, d, e)
                            },
                            marks: $,
                            open: Q,
                            range: Y,
                            rootRef: ai,
                            trackLeap: as,
                            trackOffset: ar,
                            values: Z,
                            getThumbStyle: a => ({
                                pointerEvents: -1 !== O && O !== a ? "none" : void 0
                            })
                        }
                    }((0, i._)({}, aN, {
                        rootRef: b
                    }));
                aN.marked = aY.length > 0 && aY.some(a => a.label), aN.dragging = aX, aN.focusedThumbIndex = aV;
                let a1 = (a => {
                        let {
                            disabled: b,
                            dragging: c,
                            marked: d,
                            orientation: e,
                            track: f,
                            classes: g,
                            color: i,
                            size: k
                        } = a, l = {
                            root: ["root", b && "disabled", c && "dragging", d && "marked", "vertical" === e && "vertical", "inverted" === f && "trackInverted", !1 === f && "trackFalse", i && "color".concat((0, h.a)(i)), k && "size".concat((0, h.a)(k))],
                            rail: ["rail"],
                            track: ["track"],
                            mark: ["mark"],
                            markActive: ["markActive"],
                            markLabel: ["markLabel"],
                            markLabelActive: ["markLabelActive"],
                            valueLabel: ["valueLabel"],
                            thumb: ["thumb", b && "disabled", k && "thumbSize".concat((0, h.a)(k)), i && "thumbColor".concat((0, h.a)(i))],
                            active: ["active"],
                            disabled: ["disabled"],
                            focusVisible: ["focusVisible"]
                        };
                        return (0, j.a)(l, H, g)
                    })(aN),
                    a2 = null != (c = null != (e = null == aI ? void 0 : aI.root) ? e : aq.Root) ? c : L,
                    a3 = null != (f = null != (g = null == aI ? void 0 : aI.rail) ? g : aq.Rail) ? f : M,
                    a4 = null != (I = null != (T = null == aI ? void 0 : aI.track) ? T : aq.Track) ? I : N,
                    a5 = null != (U = null != (V = null == aI ? void 0 : aI.thumb) ? V : aq.Thumb) ? U : O,
                    a6 = null != (W = null != (X = null == aI ? void 0 : aI.valueLabel) ? X : aq.ValueLabel) ? W : P,
                    a7 = null != (Y = null != (Z = null == aI ? void 0 : aI.mark) ? Z : aq.Mark) ? Y : Q,
                    a8 = null != ($ = null != (_ = null == aI ? void 0 : aI.markLabel) ? _ : aq.MarkLabel) ? $ : R,
                    a9 = null != (aa = null != (ab = null == aI ? void 0 : aI.input) ? ab : aq.Input) ? aa : "input",
                    ba = null != (ac = null == aH ? void 0 : aH.root) ? ac : ar.root,
                    bb = null != (ad = null == aH ? void 0 : aH.rail) ? ad : ar.rail,
                    bc = null != (ae = null == aH ? void 0 : aH.track) ? ae : ar.track,
                    bd = null != (af = null == aH ? void 0 : aH.thumb) ? af : ar.thumb,
                    be = null != (ag = null == aH ? void 0 : aH.valueLabel) ? ag : ar.valueLabel,
                    bf = null != (ah = null == aH ? void 0 : aH.mark) ? ah : ar.mark,
                    bg = null != (ai = null == aH ? void 0 : aH.markLabel) ? ai : ar.markLabel,
                    bh = null != (aj = null == aH ? void 0 : aH.input) ? aj : ar.input,
                    bi = (0, x.u)({
                        elementType: a2,
                        getSlotProps: aP,
                        externalSlotProps: ba,
                        externalForwardedProps: aM,
                        additionalProps: (0, i._)({}, (!a2 || !(0, u.i)(a2)) && {
                            as: ap
                        }),
                        ownerState: (0, i._)({}, aN, null == ba ? void 0 : ba.ownerState),
                        className: [a1.root, au]
                    }),
                    bj = (0, x.u)({
                        elementType: a3,
                        externalSlotProps: bb,
                        ownerState: aN,
                        className: a1.rail
                    }),
                    bk = (0, x.u)({
                        elementType: a4,
                        externalSlotProps: bc,
                        additionalProps: {
                            style: (0, i._)({}, aO[aU].offset(a$), aO[aU].leap(a_))
                        },
                        ownerState: (0, i._)({}, aN, null == bc ? void 0 : bc.ownerState),
                        className: a1.track
                    }),
                    bl = (0, x.u)({
                        elementType: a5,
                        getSlotProps: aR,
                        externalSlotProps: bd,
                        ownerState: (0, i._)({}, aN, null == bd ? void 0 : bd.ownerState),
                        className: a1.thumb
                    }),
                    bm = (0, x.u)({
                        elementType: a6,
                        externalSlotProps: be,
                        ownerState: (0, i._)({}, aN, null == be ? void 0 : be.ownerState),
                        className: a1.valueLabel
                    }),
                    bn = (0, x.u)({
                        elementType: a7,
                        externalSlotProps: bf,
                        ownerState: aN,
                        className: a1.mark
                    }),
                    bo = (0, x.u)({
                        elementType: a8,
                        externalSlotProps: bg,
                        ownerState: aN,
                        className: a1.markLabel
                    }),
                    bp = (0, x.u)({
                        elementType: a9,
                        getSlotProps: aQ,
                        externalSlotProps: bh,
                        ownerState: aN
                    });
                return (0, v.jsxs)(a2, (0, i._)({}, bi, {
                    children: [(0, v.jsx)(a3, (0, i._)({}, bj)), (0, v.jsx)(a4, (0, i._)({}, bk)), aY.filter(a => a.value >= aB && a.value <= aA).map((a, b) => {
                        let c, e = 100 * (a.value - aB) / (aA - aB),
                            f = aO[aU].offset(e);
                        return c = !1 === aJ ? -1 !== aZ.indexOf(a.value) : "normal" === aJ && (aW ? a.value >= aZ[0] && a.value <= aZ[aZ.length - 1] : a.value <= aZ[0]) || "inverted" === aJ && (aW ? a.value <= aZ[0] || a.value >= aZ[aZ.length - 1] : a.value >= aZ[0]), (0, v.jsxs)(d.Fragment, {
                            children: [(0, v.jsx)(a7, (0, i._)({
                                "data-index": b
                            }, bn, !(0, u.i)(a7) && {
                                markActive: c
                            }, {
                                style: (0, i._)({}, f, bn.style),
                                className: (0, j.c)(bn.className, c && a1.markActive)
                            })), null != a.label ? (0, v.jsx)(a8, (0, i._)({
                                "aria-hidden": !0,
                                "data-index": b
                            }, bo, !(0, u.i)(a8) && {
                                markLabelActive: c
                            }, {
                                style: (0, i._)({}, f, bo.style),
                                className: (0, j.c)(a1.markLabel, bo.className, c && a1.markLabelActive),
                                children: a.label
                            })) : null]
                        }, b)
                    }), aZ.map((a, b) => {
                        let c = 100 * (a - aB) / (aA - aB),
                            d = aO[aU].offset(c),
                            e = "off" === aK ? S : a6;
                        return (0, v.jsx)(e, (0, i._)({}, !(0, u.i)(e) && {
                            valueLabelFormat: aL,
                            valueLabelDisplay: aK,
                            value: "function" == typeof aL ? aL(aG(a), b) : aL,
                            index: b,
                            open: aS === b || aT === b || "on" === aK,
                            disabled: aw
                        }, bm, {
                            children: (0, v.jsx)(a5, (0, i._)({
                                "data-index": b
                            }, bl, {
                                className: (0, j.c)(a1.thumb, bl.className, aT === b && a1.active, aV === b && a1.focusVisible),
                                style: (0, i._)({}, d, a0(b), bl.style),
                                children: (0, v.jsx)(a9, (0, i._)({
                                    "data-index": b,
                                    "aria-label": ax ? ax(b) : am,
                                    "aria-valuenow": aG(a),
                                    "aria-labelledby": ao,
                                    "aria-valuetext": ay ? ay(aG(a), b) : an,
                                    value: aZ[b]
                                }, bp))
                            }))
                        }), b)
                    })]
                }))
            });
        var U = (0, e.f)({
                name: "Slider"
            })(function(a) {
                var b, d;
                return {
                    thumb: {
                        boxShadow: a.elevation.subtle
                    },
                    valueLabel: (0, c._)((0, c._)({}, a.typography.smallLabel1), {
                        color: a.palette.content.inverse,
                        backgroundColor: a.palette.actionV2.primary.fill
                    }),
                    colorPrimary: ((b = {})["& .".concat(I.rail)] = {
                        color: a.palette.content.disabled
                    }, b["&.".concat(I.trackInverted)] = ((d = {})["& .".concat(I.track)] = {
                        backgroundColor: a.palette.components.slider.trackInvertedBackground,
                        borderColor: a.palette.components.slider.trackInvertedBorder
                    }, d["& .".concat(I.rail)] = {
                        color: a.palette.actionV2.primaryBrand.fill
                    }, d), b)
                }
            }),
            V = (0, d.forwardRef)(function(a, b) {
                var e = a.classes,
                    g = a.className,
                    h = (0, c.a)(a, ["classes", "className"]),
                    i = U(void 0, {
                        props: {
                            classes: (0, f.f)(e, g)
                        }
                    });
                return d.default.createElement(T, (0, c._)({}, h, {
                    classes: i.classes,
                    ref: b
                }))
            });
        a.s(["S", 0, V, "s", 0, I], 598317), a.s(["f", 0, V], 59203)
    }, 445550, a => {
        var b = a.i(776203),
            c = a.i(894432),
            d = a.i(307529),
            e = a.i(272593);
        let f = {
                [d.f.Model]: c.C.Model,
                [d.f.Plugin]: c.C.Plugin
            },
            g = {
                3: d.f.Audio,
                10: d.f.Model,
                13: d.f.Decal,
                38: d.f.Plugin,
                40: d.f.MeshPart,
                62: d.f.Video
            },
            h = new class {
                async getUserSettingsFeatureKey(a) {
                    let b = await this.frontendFlagsApi.frontendFlagsGetUserSetting({
                        featureKey: a
                    });
                    return !!(null == b ? void 0 : b.value)
                }
                async setUserSettingsFeatureKey(a, b) {
                    await this.frontendFlagsApi.frontendFlagsSetUserSetting({
                        featureKey: a,
                        updateUserSettingRequest: {
                            value: String(b)
                        }
                    })
                }
                async getItemDetails(a) {
                    var b;
                    return {
                        items: null != (b = (await this.toolboxApi.toolboxGetItemsDetails({
                            assetIds: a.join(",")
                        })).data) ? b : []
                    }
                }
                async getCreatorInsightTable(a) {
                    return this.toolboxApi.toolboxGetCreatorInsights({
                        assetType: a
                    })
                }
                async getCreations(a, b, c, d, e, g, h) {
                    return c ? this.toolboxApi.toolboxGetCreationAssets({
                        ownerId: c,
                        assetType: f[b],
                        limit: d,
                        cursor: e,
                        separateModelsAndPackages: g,
                        includeSharedAssets: h
                    }) : this.toolboxApi.toolboxGetUserCreationAssets({
                        userId: a,
                        assetType: f[b],
                        limit: d,
                        cursor: e
                    })
                }
                async getMarketplaceAssets(a) {
                    return this.toolboxApi.toolboxGetMarketplaceAssets(a)
                }
                getFrontendFlagsValues(a) {
                    return this.frontendFlagsApi.frontendFlagsGetValues(a)
                }
                constructor() {
                    (0, b._)(this, "frontendFlagsApi", void 0), (0, b._)(this, "toolboxApi", void 0);
                    let a = (0, e.f)("toolbox-service", "bedev2");
                    this.frontendFlagsApi = new c.k(a), this.toolboxApi = new c.e(a)
                }
            };
        a.s(["F", 0, g, "U", 0, h, "a", 0, 30])
    }, 321211, a => {
        var b = a.i(785517),
            c = a.i(643766);
        a.s(["f", 0, a => {
            let {
                className: d,
                onChange: e,
                onDragActiveHandler: f,
                onDragLeaveHandler: g,
                size: h,
                multiple: i,
                children: j,
                accept: k,
                ...l
            } = a, m = (0, c.useRef)(null), n = () => {
                m.current && m.current.click()
            }, o = a => {
                ((a instanceof Event ? a instanceof KeyboardEvent : a.nativeEvent && a.nativeEvent instanceof KeyboardEvent) ? ["Spacebar", " ", "Enter"].includes(a.key) : (console.info("The event passed in is not a keyboard event, are you using the handler in the wrong place?"), !1)) && (a.preventDefault(), n())
            }, p = j ? j(n, o, a => {
                a.preventDefault();
                let {
                    dataTransfer: {
                        files: b
                    }
                } = a;
                e && e(b)
            }, a => {
                a.preventDefault(), f && f()
            }, a => {
                a.preventDefault(), g && g()
            }) : null;
            return (0, b.jsxs)("div", {
                className: d,
                children: [p, (0, b.jsx)("input", {
                    ...l,
                    accept: k,
                    multiple: i,
                    ref: m,
                    type: "file",
                    size: h,
                    onChange: a => {
                        let {
                            target: b
                        } = a;
                        e && e(b.files), m.current && (m.current.value = "")
                    },
                    style: {
                        display: "none"
                    }
                })]
            })
        }], 321211)
    }, 227700, a => {
        var b = a.i(60373);
        a.s(["f", () => b.f])
    }, 85057, a => {
        var b = a.i(785517),
            c = a.i(602635),
            d = a.i(79187),
            e = a.i(47277),
            f = a.i(870999),
            g = a.i(67243),
            h = a.i(563947);
        let i = (0, g.f)()(a => ({
                container: {
                    display: "flex",
                    flexDirection: "column",
                    gap: 8
                },
                headerContainer: {
                    display: "flex",
                    flexDirection: "row",
                    alignItems: "center",
                    minWidth: 0
                },
                header: {
                    display: "flex",
                    alignItems: "center",
                    flex: "1 1 auto",
                    height: 40,
                    minHeight: 40,
                    paddingLeft: 12,
                    minWidth: 0,
                    overflow: "hidden",
                    color: "var(--color-content-emphasis)",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap",
                    fontFamily: 'var(--Config-Text-Font, "Builder Sans")',
                    fontSize: 16,
                    fontStyle: "normal",
                    fontWeight: 700,
                    lineHeight: "140%"
                },
                headerText: {
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    whiteSpace: "nowrap"
                },
                headerAction: {
                    display: "flex",
                    flexShrink: 0,
                    alignItems: "center",
                    marginLeft: "auto"
                },
                divider: {
                    borderColor: a.palette.components.divider
                },
                icon: {
                    height: 32,
                    width: 32,
                    minWidth: 32,
                    minHeight: 32,
                    flexShrink: 0,
                    overflow: "hidden",
                    borderRadius: 8,
                    color: "var(--color-content-emphasis)",
                    "& img, & canvas, & > *": {
                        width: "100%",
                        height: "100%",
                        maxWidth: "100%",
                        maxHeight: "100%",
                        objectFit: "cover",
                        display: "block"
                    }
                }
            })),
            j = a => {
                var d;
                let {
                    item: e,
                    isTopLevel: f = !1
                } = a;
                return (0, b.jsx)(c.q, {
                    label: e.label,
                    nodeId: e.key,
                    href: e.href,
                    adornment: e.adornment,
                    variant: f ? "smallLabel2" : "smallLabel1",
                    onClick: e.onClick,
                    children: null == (d = e.subItems) ? void 0 : d.map(a => (0, b.jsx)(j, {
                        item: a
                    }, a.key))
                })
            };
        a.s(["f", 0, a => {
            let {
                header: g,
                items: k,
                icon: l,
                activeKey: m,
                defaultExpanded: n,
                headerAction: o
            } = a, {
                classes: p
            } = i(), {
                ready: q
            } = (0, d.A)();
            return q ? (0, b.jsxs)(f.f, {
                classes: {
                    root: p.container
                },
                children: [g && (0, b.jsxs)(b.Fragment, {
                    children: [(0, b.jsxs)(f.f, {
                        classes: {
                            root: p.headerContainer
                        },
                        children: [l && (0, b.jsx)(f.f, {
                            classes: {
                                root: p.icon
                            },
                            children: l
                        }), (0, b.jsx)(e.f, {
                            variant: "largeLabel2",
                            classes: {
                                root: p.header
                            },
                            children: (0, b.jsx)("span", {
                                className: p.headerText,
                                children: g
                            })
                        }), o && (0, b.jsx)(f.f, {
                            classes: {
                                root: p.headerAction
                            },
                            children: o
                        })]
                    }), (0, b.jsx)(h.f, {
                        classes: {
                            root: p.divider
                        }
                    })]
                }), k.length > 0 && (0, b.jsx)(c.K, {
                    selected: m,
                    defaultExpanded: n,
                    children: k.map(a => (0, b.jsx)(j, {
                        item: a,
                        isTopLevel: !0
                    }, a.key))
                })]
            }) : null
        }])
    }, 845592, 448005, a => {
        var b, c = a.i(785517),
            d = a.i(643766),
            e = a.i(445550),
            f = ((b = {}).FrontendFlagEnableModelPricingTransition = "PublicFrontendEMPT", b.FrontendFlagEnableSocialLinkCustomTitles = "PublicFrontendSLCT", b.FrontendFlagEnableAudioWavUpload = "PublicFrontendAWU", b.FrontendFlagEnableAudioFlacUpload = "PublicFrontendAFU", b.FrontendFlagEnableCreatorInsightsPage = "PublicFrontendCIP", b.FrontendFlagEnableTryAssetSocialLink = "PublicFrontendETIR", b.FrontendFlagEnableTryAssetDefaultExperience = "PublicFrontendETADE", b.FrontendFlagEnablePaidModelDependenciesModal = "PublicFrontendPMDM", b.FrontendFlagTaxonomyExperiment = "PublicFrontendTE", b.FrontendFlagUniverseBansManagerLabelUpdate = "PublicFrontendUBMLU", b.FrontendFlagEnableHiddenFromSearchVisibilityAlert = "PublicFrontendHFS", b);
        let g = Object.values(f),
            h = a => {
                let b = {};
                for (let c of g) b[c] = a(c);
                if (!g.every(a => Object.hasOwn(b, a))) throw Error("Failed to build frontend flags.");
                return b
            },
            i = h(() => !1);
        a.s(["Q", 0, f, "Z", 0, h, "m", 0, g, "o", 0, i], 448005);
        let j = (0, d.createContext)(null);
        a.s(["L", 0, function() {
            let a = (0, d.useContext)(j);
            if (null === a) throw Error("useToolboxServiceApiProvider must be used within a ToolboxServiceApiProvider");
            return a
        }, "U", 0, a => {
            let {
                children: b
            } = a, [f, k] = (0, d.useState)(i), [l, m] = (0, d.useState)(!1), n = (0, d.useCallback)(async a => {
                try {
                    let b = await e.U.getFrontendFlagsValues(a),
                        c = h(a => {
                            var c, d;
                            return null != (c = null == b || null == (d = b.data) ? void 0 : d[a]) && c
                        });
                    k(c)
                } catch (a) {}
            }, []);
            (0, d.useEffect)(() => {
                let a = !0,
                    b = {
                        flags: [...g]
                    };
                return m(!0), (async () => {
                    await n(b), a && m(!1)
                })(), () => {
                    a = !1
                }
            }, [n]);
            let o = (0, d.useMemo)(() => ({
                frontendFlags: f,
                getFrontendFlags: n,
                loadingFrontendFlags: l
            }), [f, n, l]);
            return (0, c.jsx)(j.Provider, {
                value: o,
                children: b
            })
        }], 845592)
    }]);
})()

//# debugId=03bc6d57-9c77-466d-5f6c-d0ec538d2748
//# sourceMappingURL=1bcctp4yc6z7_.js.map