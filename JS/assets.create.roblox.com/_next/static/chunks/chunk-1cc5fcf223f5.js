;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "a3b32f3a-4c4b-211a-1816-f101ac194c90")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 463693, e => {
    "use strict";
    var t = e.i(699576),
        a = e.i(732241),
        r = e.i(600937),
        n = e.i(989037),
        o = e.i(585266),
        i = e.i(335020),
        l = e.i(643766);
    let s = {
            XSmall: "padding-x-small",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-medium"
        },
        c = {
            XSmall: "gap-x-xsmall",
            Small: "gap-x-small",
            Medium: "gap-x-small",
            Large: "gap-x-small"
        },
        u = {
            XSmall: "height-600",
            Small: "height-800",
            Medium: "height-1000",
            Large: "height-1200"
        },
        d = {
            XSmall: "radius-small",
            Small: "radius-medium",
            Medium: "radius-medium",
            Large: "radius-medium"
        },
        m = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        p = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        b = (0, l.forwardRef)((e, b) => {
            let {
                label: h,
                labelTooltip: g,
                leadingIconName: v,
                trailingIconName: f,
                leadingIconNode: y,
                trailingIconNode: S,
                hasError: x,
                error: C,
                helperText: w,
                size: E,
                variant: R = "Standard",
                isRequired: H,
                isDisabled: A,
                className: M,
                style: I,
                inputContainerClassName: k,
                inputContainerClassStyle: F,
                id: O,
                ...N
            } = e, P = (0, r.f)(), T = O || P, j = "".concat(T, "-description"), V = null != E ? E : "Large", L = x || !!C, z = C || w, U = (0, l.useMemo)(() => v ? l.default.createElement(a.f, {
                name: v,
                size: V,
                className: "content-emphasis",
                "data-testid": "text-input-leading-icon"
            }) : y, [v, y, V]), _ = (0, l.useMemo)(() => f ? l.default.createElement(a.f, {
                name: f,
                size: V,
                className: "content-emphasis",
                "data-testid": "text-input-trailing-icon"
            }) : S, [V, f, S]), D = h ? l.default.createElement("label", {
                htmlFor: T,
                className: (0, i.U)(m[V], "content-emphasis")
            }, h, H && l.default.createElement(l.default.Fragment, null, " ", l.default.createElement("span", {
                className: "content-default"
            }, "*"))) : null;
            return l.default.createElement("div", {
                "data-testid": "text-input-wrapper",
                className: (0, i.U)("flex width-full flex-col gap-small ".concat(M), {
                    [t.f]: A
                }),
                style: I
            }, D && (g ? l.default.createElement("div", {
                className: "flex items-center gap-xsmall"
            }, D, l.default.createElement(n.f, g)) : D), l.default.createElement("div", {
                "data-testid": "text-input-container",
                className: (0, i.U)("foundation-web-input flex items-center width-full", o.U[R], o.L[R], k, u[V], d[V], s[V], c[V], L ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis"),
                style: F
            }, U, l.default.createElement("input", {
                type: "text",
                id: T,
                ref: b,
                className: (0, i.U)("width-full padding-none bg-none stroke-none outline-none content-emphasis placeholder:content-muted", p[V]),
                style: {
                    appearance: "none"
                },
                "aria-invalid": L,
                "aria-describedby": z ? j : void 0,
                required: H,
                ...N,
                disabled: A
            }), _), z && l.default.createElement("span", {
                id: j,
                className: (0, i.U)("text-caption-small", {
                    "content-system-alert": L,
                    "content-default": !L
                })
            }, z))
        });
    b.displayName = "TextInput", e.s(["f", 0, b])
}, 967677, e => {
    "use strict";
    var t = e.i(225226),
        a = e.i(643766),
        r = e.i(231543),
        n = e.i(130933),
        o = e.i(179183),
        i = e.i(433659),
        l = e.i(365434),
        s = e.i(677484),
        c = e.i(785517),
        u = e.i(422166),
        d = e.i(268953);

    function m(e) {
        return (0, i.g)("MuiAlertTitle", e)
    }(0, s.g)("MuiAlertTitle", ["root"]);
    let p = ["className"],
        b = (0, l.s)(u.T, {
            name: "MuiAlertTitle",
            slot: "Root",
            overridesResolver: (e, t) => t.root
        })(e => {
            let {
                theme: t
            } = e;
            return {
                fontWeight: t.typography.fontWeightMedium,
                marginTop: -2
            }
        }),
        h = a.forwardRef(function(e, t) {
            let a = (0, d.u)({
                    props: e,
                    name: "MuiAlertTitle"
                }),
                {
                    className: r
                } = a,
                n = (0, i._)(a, p),
                s = (e => {
                    let {
                        classes: t
                    } = e;
                    return (0, l.a)({
                        root: ["root"]
                    }, m, t)
                })(a);
            return (0, c.jsx)(b, (0, o._)({
                gutterBottom: !0,
                component: "div",
                ownerState: a,
                ref: t,
                className: (0, l.c)(s.root, r)
            }, n))
        });
    var g = (0, r.f)({
            name: "AlertTitle"
        })(function(e) {
            return {
                root: (0, t._)((0, t._)({}, e.typography.alertTitle), {
                    margin: "-1px 0"
                })
            }
        }),
        v = (0, a.forwardRef)(function(e, r) {
            var o = e.classes,
                i = e.className,
                l = (0, t.a)(e, ["classes", "className"]),
                s = g(void 0, {
                    props: {
                        classes: (0, n.f)(o, i)
                    }
                });
            return a.default.createElement(h, (0, t._)({}, l, {
                classes: s.classes,
                ref: r
            }))
        });
    e.s(["f", 0, v], 967677)
}, 328678, e => {
    "use strict";
    var t = e.i(179183),
        a = e.i(433659),
        r = e.i(643766),
        n = e.i(365434),
        o = e.i(677484),
        i = e.i(350134),
        l = e.i(785517),
        s = e.i(546538),
        c = e.i(611785),
        u = e.i(144796),
        d = e.i(313660),
        m = e.i(294375),
        p = e.i(268953);

    function b(e) {
        return (0, a.g)("MuiFormGroup", e)
    }(0, o.g)("MuiFormGroup", ["root", "row", "error"]);
    let h = ["className", "row"],
        g = (0, n.s)("div", {
            name: "MuiFormGroup",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e;
                return [t.root, a.row && t.row]
            }
        })(e => {
            let {
                ownerState: a
            } = e;
            return (0, t._)({
                display: "flex",
                flexDirection: "column",
                flexWrap: "wrap"
            }, a.row && {
                flexDirection: "row"
            })
        }),
        v = r.forwardRef(function(e, r) {
            let o = (0, p.u)({
                    props: e,
                    name: "MuiFormGroup"
                }),
                {
                    className: i,
                    row: s = !1
                } = o,
                c = (0, a._)(o, h),
                u = (0, d.u)(),
                v = (0, m.f)({
                    props: o,
                    muiFormControl: u,
                    states: ["error"]
                }),
                f = (0, t._)({}, o, {
                    row: s,
                    error: v.error
                }),
                y = (e => {
                    let {
                        classes: t,
                        row: a,
                        error: r
                    } = e;
                    return (0, n.a)({
                        root: ["root", a && "row", r && "error"]
                    }, b, t)
                })(f);
            return (0, l.jsx)(g, (0, t._)({
                className: (0, n.c)(y.root, i),
                ownerState: f,
                ref: r
            }, c))
        });
    var f = e.i(415014),
        y = e.i(266062),
        S = e.i(924147),
        x = e.i(929960);
    e.i(386856);
    var C = e.i(693043);

    function w(e) {
        return (0, a.g)("MuiRadioGroup", e)
    }(0, o.g)("MuiRadioGroup", ["root", "row", "error"]);
    let E = ["actions", "children", "className", "defaultValue", "name", "onChange", "value"],
        R = r.forwardRef(function(e, o) {
            let {
                actions: d,
                children: m,
                className: p,
                defaultValue: b,
                name: h,
                onChange: g,
                value: f
            } = e, y = (0, a._)(e, E), S = r.useRef(null), x = (e => {
                let {
                    classes: t,
                    row: a,
                    error: r
                } = e;
                return (0, n.a)({
                    root: ["root", a && "row", r && "error"]
                }, w, t)
            })(e), [C, R] = (0, s.u)({
                controlled: f,
                default: b,
                name: "RadioGroup"
            });
            r.useImperativeHandle(d, () => ({
                focus: () => {
                    let e = S.current.querySelector("input:not(:disabled):checked");
                    e || (e = S.current.querySelector("input:not(:disabled)")), e && e.focus()
                }
            }), []);
            let H = (0, c.u)(o, S),
                A = (0, u.u)(h),
                M = r.useMemo(() => ({
                    name: A,
                    onChange(e) {
                        R(e.target.value), g && g(e, e.target.value)
                    },
                    value: C
                }), [A, g, R, C]);
            return (0, l.jsx)(i.R.Provider, {
                value: M,
                children: (0, l.jsx)(v, (0, t._)({
                    role: "radiogroup",
                    ref: H,
                    className: (0, n.c)(x.root, p)
                }, y, {
                    children: m
                }))
            })
        });
    var H = (0, y.c)((0, l.jsx)("path", {
            d: "M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z"
        }), "Star"),
        A = (0, y.c)((0, l.jsx)("path", {
            d: "M22 9.24l-7.19-.62L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21 12 17.27 18.18 21l-1.63-7.03L22 9.24zM12 15.4l-3.76 2.27 1-4.28-3.32-2.88 4.38-.38L12 6.1l1.71 4.04 4.38.38-3.32 2.88 1 4.28L12 15.4z"
        }), "StarBorder");

    function M(e) {
        return (0, a.g)("MuiRating", e)
    }
    var I = (0, o.g)("MuiRating", ["root", "sizeSmall", "sizeMedium", "sizeLarge", "readOnly", "disabled", "focusVisible", "visuallyHidden", "pristine", "label", "labelEmptyValueActive", "icon", "iconEmpty", "iconFilled", "iconHover", "iconFocus", "iconActive", "decimal"]);
    let k = ["value"],
        F = ["className", "defaultValue", "disabled", "emptyIcon", "emptyLabelText", "getLabelText", "highlightSelectedOnly", "icon", "IconContainerComponent", "max", "name", "onChange", "onChangeActive", "onMouseLeave", "onMouseMove", "precision", "readOnly", "size", "value"];

    function O(e, t) {
        let a;
        return null == e ? e : Number((Math.round(e / t) * t).toFixed((a = t.toString().split(".")[1]) ? a.length : 0))
    }
    let N = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: r
                } = e;
                return [{
                    ["& .".concat(I.visuallyHidden)]: t.visuallyHidden
                }, t.root, t["size".concat((0, a.a)(r.size))], r.readOnly && t.readOnly]
            }
        })(e => {
            let {
                theme: a,
                ownerState: r
            } = e;
            return (0, t._)({
                display: "inline-flex",
                position: "relative",
                fontSize: a.typography.pxToRem(24),
                color: "#faaf00",
                cursor: "pointer",
                textAlign: "left",
                width: "min-content",
                WebkitTapHighlightColor: "transparent",
                ["&.".concat(I.disabled)]: {
                    opacity: (a.vars || a).palette.action.disabledOpacity,
                    pointerEvents: "none"
                },
                ["&.".concat(I.focusVisible, " .").concat(I.iconActive)]: {
                    outline: "1px solid #999"
                },
                ["& .".concat(I.visuallyHidden)]: S.v
            }, "small" === r.size && {
                fontSize: a.typography.pxToRem(18)
            }, "large" === r.size && {
                fontSize: a.typography.pxToRem(30)
            }, r.readOnly && {
                pointerEvents: "none"
            })
        }),
        P = (0, n.s)("label", {
            name: "MuiRating",
            slot: "Label",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e;
                return [t.label, a.emptyValueFocused && t.labelEmptyValueActive]
            }
        })(e => {
            let {
                ownerState: a
            } = e;
            return (0, t._)({
                cursor: "inherit"
            }, a.emptyValueFocused && {
                top: 0,
                bottom: 0,
                position: "absolute",
                outline: "1px solid #999",
                width: "100%"
            })
        }),
        T = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Icon",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e;
                return [t.icon, a.iconEmpty && t.iconEmpty, a.iconFilled && t.iconFilled, a.iconHover && t.iconHover, a.iconFocus && t.iconFocus, a.iconActive && t.iconActive]
            }
        })(e => {
            let {
                theme: a,
                ownerState: r
            } = e;
            return (0, t._)({
                display: "flex",
                transition: a.transitions.create("transform", {
                    duration: a.transitions.duration.shortest
                }),
                pointerEvents: "none"
            }, r.iconActive && {
                transform: "scale(1.2)"
            }, r.iconEmpty && {
                color: (a.vars || a).palette.action.disabled
            })
        }),
        j = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Decimal",
            shouldForwardProp: e => (0, n.b)(e) && "iconActive" !== e,
            overridesResolver: (e, t) => {
                let {
                    iconActive: a
                } = e;
                return [t.decimal, a && t.iconActive]
            }
        })(e => {
            let {
                iconActive: a
            } = e;
            return (0, t._)({
                position: "relative"
            }, a && {
                transform: "scale(1.2)"
            })
        });

    function V(e) {
        let r = (0, a._)(e, k);
        return (0, l.jsx)("span", (0, t._)({}, r))
    }

    function L(e) {
        let {
            classes: a,
            disabled: o,
            emptyIcon: i,
            focus: s,
            getLabelText: c,
            highlightSelectedOnly: d,
            hover: m,
            icon: p,
            IconContainerComponent: b,
            isActive: h,
            itemValue: g,
            labelProps: v,
            name: f,
            onBlur: y,
            onChange: S,
            onClick: x,
            onFocus: C,
            readOnly: w,
            ownerState: E,
            ratingValue: R,
            ratingValueRounded: H
        } = e, A = d ? g === R : g <= R, M = g <= m, I = g <= s, k = g === H, F = (0, u.u)(), O = (0, l.jsx)(T, {
            as: b,
            value: g,
            className: (0, n.c)(a.icon, A ? a.iconFilled : a.iconEmpty, M && a.iconHover, I && a.iconFocus, h && a.iconActive),
            ownerState: (0, t._)({}, E, {
                iconEmpty: !A,
                iconFilled: A,
                iconHover: M,
                iconFocus: I,
                iconActive: h
            }),
            children: i && !A ? i : p
        });
        return w ? (0, l.jsx)("span", (0, t._)({}, v, {
            children: O
        })) : (0, l.jsxs)(r.Fragment, {
            children: [(0, l.jsxs)(P, (0, t._)({
                ownerState: (0, t._)({}, E, {
                    emptyValueFocused: void 0
                }),
                htmlFor: F
            }, v, {
                children: [O, (0, l.jsx)("span", {
                    className: a.visuallyHidden,
                    children: c(g)
                })]
            })), (0, l.jsx)("input", {
                className: a.visuallyHidden,
                onFocus: C,
                onBlur: y,
                onChange: S,
                onClick: x,
                disabled: o,
                value: g,
                id: F,
                type: "radio",
                name: f,
                checked: k
            })]
        })
    }
    let z = (0, l.jsx)(H, {
            fontSize: "inherit"
        }),
        U = (0, l.jsx)(A, {
            fontSize: "inherit"
        });

    function _(e) {
        return "".concat(e, " Star").concat(1 !== e ? "s" : "")
    }
    r.forwardRef(function(e, o) {
        let i = (0, p.u)({
                name: "MuiRating",
                props: e
            }),
            {
                className: d,
                defaultValue: m = null,
                disabled: b = !1,
                emptyIcon: h = U,
                emptyLabelText: g = "Empty",
                getLabelText: v = _,
                highlightSelectedOnly: y = !1,
                icon: S = z,
                IconContainerComponent: w = V,
                max: E = 5,
                name: R,
                onChange: H,
                onChangeActive: A,
                onMouseLeave: I,
                onMouseMove: k,
                precision: T = 1,
                readOnly: D = !1,
                size: B = "medium",
                value: G
            } = i,
            W = (0, a._)(i, F),
            X = (0, u.u)(R),
            [q, J] = (0, s.u)({
                controlled: G,
                default: m,
                name: "Rating"
            }),
            K = O(q, T),
            Q = (0, f.u)(),
            [{
                hover: Y,
                focus: Z
            }, $] = r.useState({
                hover: -1,
                focus: -1
            }),
            ee = K; - 1 !== Y && (ee = Y), -1 !== Z && (ee = Z);
        let {
            isFocusVisibleRef: et,
            onBlur: ea,
            onFocus: er,
            ref: en
        } = (0, x.u)(), [eo, ei] = r.useState(!1), el = r.useRef(), es = (0, c.u)(en, el, o), ec = e => {
            let t = "" === e.target.value ? null : parseFloat(e.target.value); - 1 !== Y && (t = Y), J(t), H && H(e, t)
        }, eu = e => {
            0 === e.clientX && 0 === e.clientY || ($({
                hover: -1,
                focus: -1
            }), J(null), H && parseFloat(e.target.value) === K && H(e, null))
        }, ed = e => {
            er(e), !0 === et.current && ei(!0);
            let t = parseFloat(e.target.value);
            $(e => ({
                hover: e.hover,
                focus: t
            }))
        }, em = e => {
            -1 === Y && (ea(e), !1 === et.current && ei(!1), $(e => ({
                hover: e.hover,
                focus: -1
            })))
        }, [ep, eb] = r.useState(!1), eh = (0, t._)({}, i, {
            defaultValue: m,
            disabled: b,
            emptyIcon: h,
            emptyLabelText: g,
            emptyValueFocused: ep,
            focusVisible: eo,
            getLabelText: v,
            icon: S,
            IconContainerComponent: w,
            max: E,
            precision: T,
            readOnly: D,
            size: B
        }), eg = (e => {
            let {
                classes: t,
                size: r,
                readOnly: o,
                disabled: i,
                emptyValueFocused: l,
                focusVisible: s
            } = e, c = {
                root: ["root", "size".concat((0, a.a)(r)), i && "disabled", s && "focusVisible", o && "readOnly"],
                label: ["label", "pristine"],
                labelEmptyValue: [l && "labelEmptyValueActive"],
                icon: ["icon"],
                iconEmpty: ["iconEmpty"],
                iconFilled: ["iconFilled"],
                iconHover: ["iconHover"],
                iconFocus: ["iconFocus"],
                iconActive: ["iconActive"],
                decimal: ["decimal"],
                visuallyHidden: ["visuallyHidden"]
            };
            return (0, n.a)(c, M, t)
        })(eh);
        return (0, l.jsxs)(N, (0, t._)({
            ref: es,
            onMouseMove: e => {
                k && k(e);
                let {
                    right: t,
                    left: a,
                    width: r
                } = el.current.getBoundingClientRect(), n = O(E * (Q ? (t - e.clientX) / r : (e.clientX - a) / r) + T / 2, T);
                n = (0, C.c)(n, T, E), $(e => e.hover === n && e.focus === n ? e : {
                    hover: n,
                    focus: n
                }), ei(!1), A && Y !== n && A(e, n)
            },
            onMouseLeave: e => {
                I && I(e), $({
                    hover: -1,
                    focus: -1
                }), A && -1 !== Y && A(e, -1)
            },
            className: (0, n.c)(eg.root, d, D && "MuiRating-readOnly"),
            ownerState: eh,
            role: D ? "img" : null,
            "aria-label": D ? v(ee) : null
        }, W, {
            children: [Array.from(Array(E)).map((e, a) => {
                let r = a + 1,
                    o = {
                        classes: eg,
                        disabled: b,
                        emptyIcon: h,
                        focus: Z,
                        getLabelText: v,
                        highlightSelectedOnly: y,
                        hover: Y,
                        icon: S,
                        IconContainerComponent: w,
                        name: X,
                        onBlur: em,
                        onChange: ec,
                        onClick: eu,
                        onFocus: ed,
                        ratingValue: ee,
                        ratingValueRounded: K,
                        readOnly: D,
                        ownerState: eh
                    },
                    i = r === Math.ceil(ee) && (-1 !== Y || -1 !== Z);
                if (T < 1) {
                    let e = Array.from(Array(1 / T));
                    return (0, l.jsx)(j, {
                        className: (0, n.c)(eg.decimal, i && eg.iconActive),
                        ownerState: eh,
                        iconActive: i,
                        children: e.map((a, n) => {
                            let i = O(r - 1 + (n + 1) * T, T);
                            return (0, l.jsx)(L, (0, t._)({}, o, {
                                isActive: !1,
                                itemValue: i,
                                labelProps: {
                                    style: e.length - 1 === n ? {} : {
                                        width: i === ee ? (n + 1) * T * 100 + "%" : "0%",
                                        overflow: "hidden",
                                        position: "absolute"
                                    }
                                }
                            }), i)
                        })
                    }, r)
                }
                return (0, l.jsx)(L, (0, t._)({}, o, {
                    isActive: i,
                    itemValue: r
                }), r)
            }), !D && !b && (0, l.jsxs)(P, {
                className: (0, n.c)(eg.label, eg.labelEmptyValue),
                ownerState: eh,
                children: [(0, l.jsx)("input", {
                    className: eg.visuallyHidden,
                    value: "",
                    id: "".concat(X, "-empty"),
                    type: "radio",
                    name: X,
                    checked: null == K,
                    onFocus: () => eb(!0),
                    onBlur: () => eb(!1),
                    onChange: ec
                }), (0, l.jsx)("span", {
                    className: eg.visuallyHidden,
                    children: g
                })]
            })]
        }))
    }), e.s(["f", 0, R], 328678)
}, 391864, e => {
    "use strict";
    var t = e.i(225226),
        a = e.i(643766),
        r = e.i(231543),
        n = e.i(130933),
        o = e.i(677484),
        i = e.i(433659),
        l = e.i(179183),
        s = e.i(365434),
        c = e.i(629156),
        u = e.i(266062),
        d = e.i(785517),
        m = e.i(350134),
        p = e.i(268953),
        b = e.i(171847);
    e.i(475252);
    var h = (0, u.c)((0, d.jsx)("path", {
            d: "M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.42 0-8-3.58-8-8s3.58-8 8-8 8 3.58 8 8-3.58 8-8 8z"
        }), "RadioButtonUnchecked"),
        g = (0, u.c)((0, d.jsx)("path", {
            d: "M8.465 8.465C9.37 7.56 10.62 7 12 7C14.76 7 17 9.24 17 12C17 13.38 16.44 14.63 15.535 15.535C14.63 16.44 13.38 17 12 17C9.24 17 7 14.76 7 12C7 10.62 7.56 9.37 8.465 8.465Z"
        }), "RadioButtonChecked");
    let v = (0, s.s)("span", {
            name: "MuiRadioButtonIcon",
            shouldForwardProp: s.r
        })({
            position: "relative",
            display: "flex"
        }),
        f = (0, s.s)(h, {
            name: "MuiRadioButtonIcon"
        })({
            transform: "scale(1)"
        }),
        y = (0, s.s)(g, {
            name: "MuiRadioButtonIcon"
        })(e => {
            let {
                theme: t,
                ownerState: a
            } = e;
            return (0, l._)({
                left: 0,
                position: "absolute",
                transform: "scale(0)",
                transition: t.transitions.create("transform", {
                    easing: t.transitions.easing.easeIn,
                    duration: t.transitions.duration.shortest
                })
            }, a.checked && {
                transform: "scale(1)",
                transition: t.transitions.create("transform", {
                    easing: t.transitions.easing.easeOut,
                    duration: t.transitions.duration.shortest
                })
            })
        });

    function S(e) {
        let {
            checked: t = !1,
            classes: a = {},
            fontSize: r
        } = e, n = (0, l._)({}, e, {
            checked: t
        });
        return (0, d.jsxs)(v, {
            className: a.root,
            ownerState: n,
            children: [(0, d.jsx)(f, {
                fontSize: r,
                className: a.background,
                ownerState: n
            }), (0, d.jsx)(y, {
                fontSize: r,
                className: a.dot,
                ownerState: n
            })]
        })
    }

    function x(e) {
        return (0, i.g)("MuiRadio", e)
    }
    var C = (0, o.g)("MuiRadio", ["root", "checked", "disabled", "colorPrimary", "colorSecondary", "sizeSmall"]);
    let w = ["checked", "checkedIcon", "color", "icon", "name", "onChange", "size", "className"],
        E = (0, s.s)(c.S, {
            shouldForwardProp: e => (0, s.r)(e) || "classes" === e,
            name: "MuiRadio",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e;
                return [t.root, "medium" !== a.size && t["size".concat((0, i.a)(a.size))], t["color".concat((0, i.a)(a.color))]]
            }
        })(e => {
            let {
                theme: t,
                ownerState: a
            } = e;
            return (0, l._)({
                color: (t.vars || t).palette.text.secondary
            }, !a.disableRipple && {
                "&:hover": {
                    backgroundColor: t.vars ? "rgba(".concat("default" === a.color ? t.vars.palette.action.activeChannel : t.vars.palette[a.color].mainChannel, " / ").concat(t.vars.palette.action.hoverOpacity, ")") : (0, i.b)("default" === a.color ? t.palette.action.active : t.palette[a.color].main, t.palette.action.hoverOpacity),
                    "@media (hover: none)": {
                        backgroundColor: "transparent"
                    }
                }
            }, "default" !== a.color && {
                ["&.".concat(C.checked)]: {
                    color: (t.vars || t).palette[a.color].main
                }
            }, {
                ["&.".concat(C.disabled)]: {
                    color: (t.vars || t).palette.action.disabled
                }
            })
        }),
        R = (0, d.jsx)(S, {
            checked: !0
        }),
        H = (0, d.jsx)(S, {}),
        A = a.forwardRef(function(e, t) {
            var r, n, o, c;
            let u = (0, p.u)({
                    props: e,
                    name: "MuiRadio"
                }),
                {
                    checked: h,
                    checkedIcon: g = R,
                    color: v = "primary",
                    icon: f = H,
                    name: y,
                    onChange: S,
                    size: C = "medium",
                    className: A
                } = u,
                M = (0, i._)(u, w),
                I = (0, l._)({}, u, {
                    color: v,
                    size: C
                }),
                k = (e => {
                    let {
                        classes: t,
                        color: a,
                        size: r
                    } = e, n = {
                        root: ["root", "color".concat((0, i.a)(a)), "medium" !== r && "size".concat((0, i.a)(r))]
                    };
                    return (0, l._)({}, t, (0, s.a)(n, x, t))
                })(I),
                F = a.useContext(m.R),
                O = h,
                N = (0, b.c)(S, F && F.onChange),
                P = y;
            return F && (void 0 === O && (o = F.value, O = "object" == typeof(c = u.value) && null !== c ? o === c : String(o) === String(c)), void 0 === P && (P = F.name)), (0, d.jsx)(E, (0, l._)({
                type: "radio",
                icon: a.cloneElement(f, {
                    fontSize: null != (r = H.props.fontSize) ? r : C
                }),
                checkedIcon: a.cloneElement(g, {
                    fontSize: null != (n = R.props.fontSize) ? n : C
                }),
                ownerState: I,
                classes: k,
                name: P,
                checked: O,
                onChange: N,
                ref: t,
                className: (0, s.c)(k.root, A)
            }, M))
        });
    var M = (0, r.f)({
            name: "Radio"
        })(function(e) {
            var t, a;
            return {
                root: {
                    color: e.palette.states.active
                },
                colorPrimary: ((t = {
                    color: e.palette.content.muted
                })["&.".concat(C.checked)] = {
                    color: e.palette.actionV2.primaryBrand.fill
                }, t),
                colorSecondary: {
                    color: e.palette.actionV2.primary.fill
                },
                disabled: ((a = {
                    color: e.palette.states.disabled
                })["&.".concat(C.colorPrimary, ".").concat(C.checked)] = {
                    color: e.palette.states.disabled
                }, a)
            }
        }),
        I = (0, a.forwardRef)(function(e, r) {
            var o = e.classes,
                i = e.color,
                l = e.inputProps,
                s = e["aria-label"],
                c = e.className,
                u = (0, t.a)(e, ["classes", "color", "inputProps", "aria-label", "className"]),
                d = M(void 0, {
                    props: {
                        classes: (0, n.f)(o, c)
                    }
                });
            return a.default.createElement(A, (0, t._)({}, u, {
                classes: d.classes,
                color: void 0 === i ? "primary" : i,
                ref: r,
                inputProps: (0, t._)({
                    "aria-label": s
                }, l)
            }))
        });
    e.s(["f", 0, I], 391864)
}, 350134, e => {
    "use strict";
    let t = e.i(643766).createContext(void 0);
    e.s(["R", 0, t])
}, 924147, e => {
    "use strict";
    e.s(["v", 0, {
        border: 0,
        clip: "rect(0 0 0 0)",
        height: "1px",
        margin: "-1px",
        overflow: "hidden",
        padding: 0,
        position: "absolute",
        whiteSpace: "nowrap",
        width: "1px"
    }])
}, 138726, e => {
    "use strict";
    var t = e.i(785517),
        a = e.i(643766),
        r = e.i(341260),
        n = e.i(209754),
        o = e.i(458451),
        i = e.i(725924),
        l = e.i(969687),
        s = e.i(676061),
        c = e.i(67243),
        u = e.i(71375),
        d = e.i(806001);
    let m = (0, c.f)()(e => ({
        loading: {
            width: "50%",
            maxWidth: 250,
            margin: "250px auto"
        },
        background: {
            ...(0, l.S)(),
            height: "100%",
            width: "100%",
            margin: "0"
        },
        content: {
            ".studio-webview &": {
                alignItems: "center",
                display: "flex",
                height: "100%"
            },
            maxWidth: 1500,
            width: "100%",
            margin: "auto",
            padding: 32,
            [e.breakpoints.down("XLarge")]: {
                padding: 24
            }
        }
    }));
    e.s(["f", 0, e => {
        let {
            children: l
        } = e, {
            classes: {
                loading: c,
                content: p,
                background: b
            }
        } = m(), {
            status: h,
            user: g,
            login: v
        } = (0, o.s)(), f = (0, i.f)(), [y, S] = (0, a.useState)(!1);
        (0, a.useEffect)(() => {
            "unauthenticated" === h && v().catch(e => {
                (0, n.y)(e), S(!0)
            }), "logged-out" === h && r.default.push(d.f.getUrl())
        }, [v, h]);
        let x = (0, t.jsx)("div", {
            className: b,
            children: (0, t.jsx)("div", {
                className: p,
                children: (0, t.jsx)(s.f, {
                    classes: {
                        root: c
                    },
                    title: "loading"
                })
            })
        });
        return "initial" !== h && "loading" !== h && f ? "error" === h || y ? (0, t.jsx)("div", {
            className: b,
            children: (0, t.jsx)("div", {
                className: p,
                children: (0, t.jsx)(u.f, {
                    onReload: () => {
                        r.default.reload()
                    }
                })
            })
        }) : "moderated" === h ? (0, t.jsx)(t.Fragment, {
            children: l
        }) : "success" !== h || null === g ? x : (0, t.jsx)(t.Fragment, {
            children: l
        }) : x
    }])
}, 358763, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(296380);
    let r = () => {};
    e.s(["f", 0, function(e, n) {
        let {
            debounceDelay: o,
            intersectionObserverThreshold: i,
            resetOncePer: l
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {}, s = (0, t.useRef)(!1), c = (0, t.useCallback)(e => {
            !e || s.current || (s.current = !0, n())
        }, [n]), [u, d] = (0, a.D)(c, null != o ? o : 250), m = (0, t.useCallback)(e => {
            let [t] = e;
            u(t.isIntersecting)
        }, [u]), p = null != l ? l : "instance";
        (0, t.useMemo)(() => {
            "callback" === p && (s.current = !1)
        }, [n]), (0, t.useEffect)(() => {
            if (!e.current) return r;
            let t = new IntersectionObserver(m, {
                threshold: null != i ? i : .5
            });
            return t.observe(e.current), () => {
                t.disconnect(), d()
            }
        }, [d, e, i, m])
    }])
}, 29929, e => {
    "use strict";
    var t, a, r, n, o, i, l, s, c, u, d, m, p, b, h, g, v, f = e.i(650502),
        y = e.i(864392),
        S = ((t = {}).ShowVrDeviceOption = "showVrDeviceOption", t.ShowIXPClientTest = "showIXPClientTest", t.ShowMemoryStoresDashboard = "showMemoryStoresDashboard", t.ShowAdvancedSettingsPage = "showAdvancedSettingsPage", t.EnableIA = "enableIA", t.EnableSubscriptionActivationTest = "enableSubscriptionActivationTest", t.EnableDevexEarnedRobux = "enableDevexEarnedRobux", t.EnableExperienceGenre = "enableExperienceGenre", t.EnablePlayerFeedbackTranslationsWeb = "EnablePlayerFeedbackTranslationsWeb", t.EnablePlayerFeedbackTranslationRetries = "EnablePlayerFeedbackTranslationRetries", t.EnablePlayerFeedbackDetailedFilter = "enablePlayerFeedbackDetailedFilter", t.EnableEventRequestFeaturing = "enableEventRequestFeaturing", t.EnableCollaboratorsPageV2 = "enableCollaboratorsPageV2", t),
        x = ((a = {}).EnableRightsManager = "enableRightsManager", a.EnableBulkFiling = "enableBulkFiling", a.EnableOnDemandSearch = "enableOnDemandSearch", a.EnableEditRegistration = "enableEditRegistration", a.EnableImageSearch = "enableImageSearch", a.EnableClaimsAgainstMe = "enableClaimsAgainstMe", a.EnableGenAiOptOut = "enableGenAiOptOut", a.EnableInExperienceIpReporting = "enableInExperienceIpReporting", a.EnableIpContentSearch = "enableIpContentSearch", a.EnableTrademark = "enableTrademark", a),
        C = ((r = {}).EnableIPRecommender = "enableIPRecommender", r.EnableContentBadges = "enableContentBadges", r),
        w = ((n = w || {}).EnableVideoOnboarding = "enableVideoOnboarding", n),
        E = ((o = E || {}).LicenseSwimlanePlacement = "licenseSwimlanePlacement", o),
        R = ((i = R || {}).EnableSignalLookup = "enableSignalLookup", i.AlwaysShow = "alwaysShow", i),
        H = H || {},
        A = ((l = A || {}).mobileVariant = "mobileVariant", l),
        M = M || {},
        I = ((s = {}).ShowEditInStudioButton = "showEditInStudioButton", s.EnableCreationsNavLayout = "enableCreationsIPNavLayout", s),
        k = ((c = {}).EnableMultiAssetSearch = "enableMultiAssetSearch", c),
        F = ((u = {}).EnableAudienceReachOnOverview = "enableAudienceReachOnOverviewPage", u.EnableAudienceControls = "enableAudienceControls", u.EnableAtRiskAnnotationOnExperiences = "enableAtRiskAnnotationOnExperiences", u.EnableAudiencesReplacement = "enableAudiencesReplacement", u),
        O = ((d = {}).EnableTalentHubV2 = "enableTalentHubV2", d.EnableTalentHubV2M2 = "enableTalentHubV2M2", d),
        N = ((m = N || {}).EnableExperienceWebhooks = "enableExperienceWebhooks", m),
        P = ((p = P || {}).GameAppealsEnabled = "gameAppealsEnabled", p),
        T = ((b = T || {}).EnableExperienceDataTileV2 = "enableExperienceDataTileV2", b),
        j = ((h = {}).CreatorDashboard = "CreatorDashboard", h.CreatorHubHomePage = "CreatorHub.HomePage.UserId", h.CreatorHomeDiscovery = "CreatorHomeDiscovery", h.CreatorHubHomePageExperienceTile = "CreatorHub.HomePage.ExperienceTile.UserId", h.CreatorHubHomePageOpportunitiesSection = "CreatorHub.HomePage.OpportunitiesSection.UserId", h.CreatorHubLandingPage = "CreatorHub.LandingPage", h.CreatorHubLandingPageUserId = "CreatorHub.LandingPage.UserId", h.CreatorHubNavigation = "CreatorHub.Navigation", h.CreatorHubNavigationUser = "CreatorHub.Navigation.User", h.CreatorHubPublishing = "CreatorHub.Publishing.UserId", h.LicenseManager = "CreatorDashboard.LicenseManager", h.RightsManager = "CreatorDashboard.RightsManager", h.CreatorSuccessOrganizations = "CreatorSuccess.OrganizationsV2", h.CreatorHubDocumentationSearch = "CreatorHub.CreatorDocumentation.Search.UserId", h.CreatorHubCreationsPermission = "CreatorHub.Creations.Permission", h.CreatorHubExperienceWebhooks = "CreatorHub.ExperienceWebhooks.UserId", h.CreatorHubGameAppeals = "CreatorHub.GameAppeals.UserId", h.TalentHub = "CreatorHub.TalentHub.UserId", h),
        V = ((g = V || {}).ShowMemoryStoresDashboard = "showMemoryStoresDashboard", g.EnableSubscriptionActivationTest = "enableSubscriptionActivationTest", g.ShowSecrets = "showSecrets", g.ShowQualitySignalCards = "showQualitySignalCards", g);
    let L = {
        CreatorDashboard: S,
        "CreatorHub.HomePage.UserId": w,
        CreatorHomeDiscovery: E,
        "CreatorHub.HomePage.OpportunitiesSection.UserId": R,
        "CreatorHub.LandingPage": H,
        "CreatorHub.LandingPage.UserId": A,
        "CreatorHub.Navigation": M,
        "CreatorHub.Navigation.User": I,
        "CreatorHub.Publishing.UserId": k,
        "CreatorDashboard.LicenseManager": C,
        "CreatorDashboard.RightsManager": x,
        "CreatorSuccess.OrganizationsV2": {},
        "CreatorHub.CreatorDocumentation.Search.UserId": ((v = {}).SearchVersion = "searchVersion", v),
        "CreatorHub.Creations.Permission": F,
        "CreatorHub.ExperienceWebhooks.UserId": N,
        "CreatorHub.GameAppeals.UserId": P,
        "CreatorHub.HomePage.ExperienceTile.UserId": T,
        "CreatorHub.TalentHub.UserId": O
    };
    async function z(e) {
        let t = (0, f.l)("product-experimentation-platform"),
            a = Object.values(L[e]).join(","),
            r = "".concat(t, "/v1/projects/1/layers/").concat(e, "/values?parameters=").concat(a);
        return (await fetch(r, {
            credentials: "include"
        })).json()
    }
    let U = (0, y.f)(z);
    e.s(["G", () => F, "q", () => k, "f", () => j, "H", () => C, "R", () => O, "B", 0, U])
}, 864392, e => {
    "use strict";
    e.s(["f", 0, function(e) {
        let t = new Map;
        return a => {
            if (t.has(a)) return t.get(a);
            let r = e(a);
            return t.set(a, r), r
        }
    }])
}, 296380, e => {
    "use strict";
    var t = e.i(643766);
    let a = (e, a) => {
        let r = (0, t.useRef)(null),
            n = (0, t.useCallback)(() => {
                null !== r.current && (clearTimeout(r.current), r.current = null)
            }, [r]);
        return [(0, t.useCallback)(function() {
            for (var t = arguments.length, o = Array(t), i = 0; i < t; i++) o[i] = arguments[i];
            n(), r.current = window.setTimeout(() => {
                e(...o), r.current = null
            }, a)
        }, [e, a, n]), n, r]
    };
    e.s(["U", 0, a, "D", 0, a])
}, 60373, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(29929);
    let r = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            try {
                let a = window.localStorage.getItem(e);
                return a ? JSON.parse(a) : t
            } catch (e) {
                return t
            }
        },
        n = function(e) {
            let t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            try {
                window.localStorage.setItem(e, JSON.stringify(t))
            } catch (e) {
                console.warn("Unable to write to local storage", e)
            }
        };
    e.s(["f", 0, function(e, o) {
        var i;
        let l = null != (i = null == o ? void 0 : o.cacheOnly) && i,
            [s, c] = (0, t.useState)(() => l ? {
                params: r(e),
                status: "success",
                isFetched: !0
            } : {
                params: (null == o ? void 0 : o.restoreInitialValueFromCache) ? r(e) : {},
                status: "initial",
                isFetched: !1
            });
        return (0, t.useEffect)(() => {
            l || (async () => {
                let t = {};
                try {
                    c(e => ({
                        ...e,
                        status: "loading"
                    })), t = await (0, a.B)(e), c({
                        params: t,
                        isFetched: !0,
                        status: "success"
                    }), n(e, t)
                } catch (e) {
                    c(e => ({
                        ...e,
                        isFetched: !0,
                        status: "error"
                    }))
                }
            })()
        }, []), s
    }])
}, 198528, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(341260);
    e.s(["U", 0, (e, r) => {
        let n = (0, a.useRouter)(),
            o = n.query;
        return [(0, t.useMemo)(() => {
            let t = null != o ? o : {},
                a = {};
            for (let r of e) a[r] = t[r];
            return a
        }, [e, o]), (0, t.useCallback)(function(t) {
            var a;
            let o = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {
                    skipHistory: !1
                },
                i = null != (a = n.query) ? a : {},
                l = {
                    ...i
                };
            e.forEach(e => {
                if (!Object.hasOwn(t, e)) return;
                let a = t[e];
                null == a ? delete l[e] : Array.isArray(a) ? l[e] = a.map(e => e.toString()) : l[e] = a.toString()
            }), Array.from(new Set([...Object.keys(i), ...Object.keys(l)])).every(e => ((e, t) => {
                if (null == e && null == t) return !0;
                if (null == e || null == t) return !1;
                let a = Array.isArray(e) ? e : [e],
                    r = Array.isArray(t) ? t : [t];
                return a.length === r.length && a.every((e, t) => e === r[t])
            })(i[e], l[e])) || (o.skipHistory ? n.replace({
                pathname: n.pathname,
                query: l
            }) : n.push({
                pathname: n.pathname,
                query: l
            }, void 0, r))
        }, [n, e, r])]
    }, "j", 0, e => {
        let t = Array.isArray(e) ? e[0] : e;
        return "" === t || null == t ? void 0 : t
    }])
}, 780880, e => {
    "use strict";
    var t = e.i(198528);
    e.s(["f", () => t.U])
}, 806001, e => {
    "use strict";
    var t = e.i(726474);
    e.s(["f", 0, t])
}, 829425, e => {
    "use strict";
    var t = e.i(726474);
    e.s(["f", 0, t])
}, 927868, e => {
    "use strict";
    e.s(["h", 0, (e, t) => {
        let a = Object.entries(e).find(e => {
            let [, a] = e;
            return a === t
        });
        return a ? a[0] : null
    }, "I", 0, (e, t) => e.includes(t), "s", 0, (e, t) => Object.values(e).includes(t)])
}]);

//# debugId=a3b32f3a-4c4b-211a-1816-f101ac194c90
//# sourceMappingURL=1kp8d98a5yvjj.js.map