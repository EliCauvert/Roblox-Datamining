;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "19da666e-f99d-170f-78b8-f23a4476e9b9")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 69181, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(950020),
        a = e.i(120297),
        n = e.i(859726),
        i = e.i(517952),
        o = e.i(179510),
        l = e.i(842769),
        s = e.i(546633),
        c = e.i(785517),
        u = "Switch",
        [d, m] = (0, n.c)(u),
        [p, f] = d(u),
        h = t.forwardRef((e, n) => {
            let {
                __scopeSwitch: o,
                name: l,
                checked: d,
                defaultChecked: m,
                required: f,
                disabled: h,
                value: v = "on",
                onCheckedChange: g,
                form: I,
                ...w
            } = e, [S, x] = t.useState(null), P = (0, a.j)(n, e => x(e)), C = t.useRef(!1), k = !S || I || !!S.closest("form"), [T, A] = (0, i.f)({
                prop: d,
                defaultProp: null != m && m,
                onChange: g,
                caller: u
            });
            return (0, c.jsxs)(p, {
                scope: o,
                checked: T,
                disabled: h,
                children: [(0, c.jsx)(s.f.button, {
                    type: "button",
                    role: "switch",
                    "aria-checked": T,
                    "aria-required": f,
                    "data-state": y(T),
                    "data-disabled": h ? "" : void 0,
                    disabled: h,
                    value: v,
                    ...w,
                    ref: P,
                    onClick: (0, r.f)(e.onClick, e => {
                        A(e => !e), k && (C.current = e.isPropagationStopped(), C.current || e.stopPropagation())
                    })
                }), k && (0, c.jsx)(b, {
                    control: S,
                    bubbles: !C.current,
                    name: l,
                    value: v,
                    checked: T,
                    required: f,
                    disabled: h,
                    form: I,
                    style: {
                        transform: "translateX(-100%)"
                    }
                })]
            })
        });
    h.displayName = u;
    var v = "SwitchThumb",
        g = t.forwardRef((e, t) => {
            let {
                __scopeSwitch: r,
                ...a
            } = e, n = f(v, r);
            return (0, c.jsx)(s.f.span, {
                "data-state": y(n.checked),
                "data-disabled": n.disabled ? "" : void 0,
                ...a,
                ref: t
            })
        });
    g.displayName = v;
    var b = t.forwardRef((e, r) => {
        let {
            __scopeSwitch: n,
            control: i,
            checked: s,
            bubbles: u = !0,
            ...d
        } = e, m = t.useRef(null), p = (0, a.j)(m, r), f = (0, o.f)(s), h = (0, l.f)(i);
        return t.useEffect(() => {
            let e = m.current;
            if (!e) return;
            let t = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set;
            if (f !== s && t) {
                let r = new Event("click", {
                    bubbles: u
                });
                t.call(e, s), e.dispatchEvent(r)
            }
        }, [f, s, u]), (0, c.jsx)("input", {
            type: "checkbox",
            "aria-hidden": !0,
            defaultChecked: s,
            ...d,
            tabIndex: -1,
            ref: p,
            style: {
                ...d.style,
                ...h,
                position: "absolute",
                pointerEvents: "none",
                opacity: 0,
                margin: 0
            }
        })
    });

    function y(e) {
        return e ? "checked" : "unchecked"
    }
    b.displayName = "SwitchBubbleInput", e.s(["F", 0, h, "w", 0, g])
}, 570848, e => {
    "use strict";
    var t = e.i(207120);
    e.s(["f", () => t.B])
}, 151249, e => {
    "use strict";
    var t = e.i(290600),
        r = e.i(188906),
        a = e.i(335020),
        n = e.i(643766),
        i = e.i(257872);
    let o = e => {
            let {
                type: t,
                sideSheetSide: r = "right",
                isSideSheetFlush: o = !1,
                centerSheetSize: l = "Medium",
                children: s,
                overlayClassName: c,
                contentClassName: u,
                onOpenAutoFocus: d,
                onCloseAutoFocus: m,
                onPointerDownOutside: p,
                onEscapeKeyDown: f,
                onInteractOutside: h
            } = e;
            return n.default.createElement(i.z, null, n.default.createElement(i.k, {
                "data-testid": "fui-base-sheet-overlay",
                "data-type": t,
                "data-side": "sideSheet" === t ? r : void 0,
                "data-flush": "sideSheet" === t ? o : void 0,
                "data-size": "centerSheet" === t ? l : void 0,
                className: (0, a.U)("fui-base-sheet-overlay", "foundation-web-portal-zindex fixed inset-[0] flex", c)
            }, n.default.createElement(i.c, {
                "data-testid": "fui-base-sheet-content",
                className: (0, a.U)("fui-base-sheet-content relative bg-surface-100 stroke-muted stroke-standard shadow-transient-high", "flex flex-col clip", u),
                onOpenAutoFocus: d,
                onCloseAutoFocus: m,
                onPointerDownOutside: p,
                onEscapeKeyDown: f,
                onInteractOutside: h
            }, s)))
        },
        l = e => {
            let t = e.currentTarget;
            if (!t) return;
            let r = t.querySelectorAll("[data-autofocus-priority]");
            if (0 === r.length) return;
            let a = [];
            r.forEach(e => {
                let t = parseInt(e.getAttribute("data-autofocus-priority") || "", 10);
                !Number.isNaN(t) && e instanceof HTMLElement && a.push({
                    element: e,
                    priority: t
                })
            }), a.sort((e, t) => e.priority - t.priority);
            let n = a.find(e => {
                var t, r;
                return ("function" != typeof(r = t = e.element).checkVisibility || r.checkVisibility()) && !("disabled" in t && t.disabled || "true" === t.getAttribute("aria-disabled"))
            });
            if (n) {
                var i;
                e.preventDefault();
                let t = document.activeElement === n.element;
                n.element.focus(), !t && (i = n.element) instanceof HTMLInputElement && "function" == typeof i.select && i.select()
            }
        };
    var s = e.i(29506),
        c = e.i(225419);
    let u = (0, n.createContext)(null),
        d = () => {
            let e = (0, n.useContext)(u);
            if (!e) throw Error("Sheet components must be used within a Sheet");
            return e
        },
        m = "padding-x-xlarge",
        p = (0, n.forwardRef)((e, t) => {
            let {
                children: r,
                className: i,
                hasPaddingX: o = !0,
                ...l
            } = e, {
                type: s
            } = d();
            return n.default.createElement("div", {
                ref: t,
                className: (0, a.U)("scroll-y", o && m, "sideSheet" === s ? "grow-1" : "", i),
                ...l
            }, r)
        });
    p.displayName = "SheetBody", e.s(["$", 0, e => {
        let {
            children: t,
            className: i,
            ...o
        } = e;
        return n.default.createElement(n.default.Fragment, null, n.default.createElement(r.f, null), n.default.createElement("div", {
            className: (0, a.U)(m, "margin-y-small shrink-0", i),
            ...o
        }, t))
    }, "O", 0, p, "U", 0, e => {
        let t, {
                children: r,
                centerSheetSize: i = "Medium",
                largeScreenVariant: c = "center",
                closeLabel: d,
                className: m,
                mobilePortraitClassName: p,
                mobileLandscapeClassName: f,
                largeScreenClassName: h,
                onOpenAutoFocus: v,
                onCloseAutoFocus: g,
                onPointerDownOutside: b,
                onEscapeKeyDown: y,
                onInteractOutside: I
            } = e,
            w = (0, s.f)("(orientation: portrait) and (max-width: 600px)"),
            S = (0, s.f)("(orientation: landscape) and (max-height: 600px)");
        t = w ? "bottomSheet" : S || "side" === c ? "sideSheet" : "centerSheet";
        let x = (0, n.useMemo)(() => ({
                centerSheetSize: i,
                largeScreenVariant: c,
                closeLabel: d,
                isPortraitMobile: w,
                isLandscapeMobile: S,
                type: t
            }), [i, c, d, w, S, t]),
            P = (0, a.U)(m, w && p, S && f, !w && !S && h);
        return n.default.createElement(u.Provider, {
            value: x
        }, n.default.createElement(o, {
            type: t,
            sideSheetSide: "right",
            isSideSheetFlush: S,
            centerSheetSize: i,
            contentClassName: P,
            onOpenAutoFocus: null != v ? v : l,
            onCloseAutoFocus: g,
            onPointerDownOutside: b,
            onEscapeKeyDown: y,
            onInteractOutside: I
        }, r))
    }, "c", 0, e => n.default.createElement(i.u, {
        asChild: !0,
        ...e
    }), "q", 0, e => {
        let {
            open: t,
            onOpenChange: r,
            defaultOpen: a,
            children: o
        } = e;
        return n.default.createElement(i.F, {
            open: t,
            onOpenChange: r,
            defaultOpen: a,
            modal: !0
        }, o)
    }, "L", 0, e => {
        let {
            className: r,
            children: o,
            navigation: l,
            utilities: s,
            visuallyHideTitleText: u
        } = e, {
            closeLabel: m
        } = d(), p = n.default.createElement(i.Z, {
            className: "text-heading-small margin-none"
        }, o);
        return n.default.createElement("div", {
            className: (0, a.U)(r, l ? "padding-left-medium" : "padding-left-xlarge", "padding-right-small padding-y-small", "flex items-center justify-between")
        }, n.default.createElement("div", {
            className: (0, a.U)("flex items-center", l && "gap-xsmall")
        }, l, u ? n.default.createElement(c.f, null, p) : p), n.default.createElement("div", {
            className: (0, a.U)("flex items-center", s && "gap-xxsmall")
        }, s, n.default.createElement("div", {
            className: "fui-sheet-close-affordance-container"
        }, n.default.createElement(i.K, {
            asChild: !0
        }, n.default.createElement(t.f, {
            variant: "Utility",
            size: "Medium",
            icon: "icon-regular-x",
            ariaLabel: m || "",
            "data-autofocus-priority": "1000"
        })))))
    }, "V", 0, e => n.default.createElement(i.d, {
        asChild: !0,
        ...e
    })], 151249)
}, 490311, e => {
    "use strict";
    var t = e.i(699576),
        r = e.i(600937),
        a = e.i(585266),
        n = e.i(335020),
        i = e.i(643766);
    let o = {
            XSmall: "padding-x-small",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-medium"
        },
        l = {
            XSmall: "padding-y-small",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-small"
        },
        s = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        c = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        u = i.default.forwardRef((e, u) => {
            let {
                size: d,
                variant: m = "Standard",
                label: p,
                value: f,
                defaultValue: h,
                isDisabled: v,
                hasError: g,
                helperText: b,
                className: y,
                style: I,
                textareaClassName: w,
                textareaStyle: S,
                id: x,
                ...P
            } = e, C = (0, r.f)(), k = x || C, T = "".concat(k, "-description"), A = null != d ? d : "Large";
            return i.default.createElement("div", {
                className: (0, n.U)("flex fill flex-col width-full gap-small", {
                    [t.f]: v
                }, y),
                style: I
            }, p && i.default.createElement("label", {
                htmlFor: k,
                className: (0, n.U)(s[A], "content-emphasis")
            }, p), i.default.createElement("textarea", {
                ref: u,
                id: k,
                "data-testid": "text-area-container",
                style: S,
                className: (0, n.U)("foundation-web-text-area foundation-web-input outline-none", "radius-medium content-emphasis placeholder:content-muted", a.L[m], a.U[m], g ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", c[A], o[A], l[A], w),
                value: f,
                defaultValue: null == f ? h : void 0,
                disabled: v,
                "aria-describedby": b ? T : void 0,
                ...P
            }), b && i.default.createElement("span", {
                id: T,
                className: (0, n.U)("text-caption-small", {
                    "content-system-alert": g,
                    "content-default": !g
                })
            }, b))
        });
    u.displayName = "TextArea", e.s(["f", 0, u])
}, 849641, e => {
    "use strict";
    var t = e.i(515961),
        r = e.i(699576),
        a = e.i(600937),
        n = e.i(511532),
        i = e.i(335020),
        o = e.i(643766),
        l = e.i(69181);
    let s = {
            XSmall: {
                toggleWidth: "width-700",
                toggleHeight: "height-400",
                thumbSize: "size-300",
                textSize: "text-body-small",
                textPadding: null
            },
            Small: {
                toggleWidth: "width-800",
                toggleHeight: "height-500",
                thumbSize: "size-400",
                textSize: "text-body-small",
                textPadding: "padding-top-xxsmall"
            },
            Medium: {
                toggleWidth: "width-1000",
                toggleHeight: "height-600",
                thumbSize: "size-500",
                textSize: "text-body-medium",
                textPadding: "padding-top-xxsmall"
            },
            Large: {
                toggleWidth: "width-1100",
                toggleHeight: "height-600",
                thumbSize: "size-500",
                textSize: "text-body-large",
                textPadding: "padding-top-xxsmall"
            }
        },
        c = o.default.forwardRef((e, c) => {
            var u, d, m, p;
            let {
                label: f,
                "aria-label": h,
                "aria-labelledby": v,
                className: g,
                isChecked: b,
                isDisabled: y,
                size: I,
                hint: w,
                placement: S,
                onCheckedChange: x,
                value: P,
                id: C,
                "aria-describedby": k,
                ...T
            } = e, A = (0, o.useContext)(n.U), R = (0, a.f)(), D = "".concat(null != C ? C : R, "Label"), G = A && f && w ? "".concat(D, "Hint") : void 0, E = null != (u = null != (d = null == A ? void 0 : A.size) ? d : I) ? u : "Medium", U = null != (m = null != (p = null == A ? void 0 : A.placement) ? p : S) ? m : "Start", M = y || (null == A ? void 0 : A.isDisabled);
            if (A && "string" != typeof P) throw Error("Each Toggle in a ToggleGroup requires a unique string value.");
            let L = A ? A.value === P : b,
                {
                    toggleWidth: q,
                    toggleHeight: F,
                    thumbSize: N,
                    textSize: j,
                    textPadding: V
                } = s[E];
            return o.default.createElement("label", {
                className: (0, i.U)("foundation-web-toggle flex items-start gap-medium", {
                    [r.f]: M,
                    "cursor-pointer": !M,
                    "flex-row": "Start" === U,
                    "flex-row-reverse": "End" === U
                }, g)
            }, o.default.createElement(l.F, {
                "data-slot": "toggle",
                ...T,
                ref: c,
                id: C,
                value: P,
                className: (0, i.U)(t.Y, !M && "cursor-pointer", "grow-0 shrink-0 basis-auto flex items-center padding-xxsmall stroke-none radius-circle transition-colors", q, F, "group/toggle", "data-[state=unchecked]:bg-action-standard", "data-[state=checked]:bg-system-contrast"),
                disabled: M,
                checked: L,
                onCheckedChange: e => {
                    if (A) {
                        if (!e) return;
                        A.onValueChange(P)
                    }
                    null == x || x(e)
                },
                "aria-label": h,
                "aria-labelledby": null != v ? v : A && f && !h ? D : void 0,
                "aria-describedby": [k, G].filter(Boolean).join(" ") || void 0
            }, o.default.createElement(t.v, null), o.default.createElement("span", {
                className: (0, i.U)("motion-safe:transition-[flex-grow] ease-standard-out duration-300", "group-data-[state=unchecked]/toggle:size-0", "group-data-[state=checked]/toggle:fill")
            }), o.default.createElement(l.w, {
                className: (0, i.U)("transition-colors radius-circle flex justify-center items-center", N, "data-[state=unchecked]:bg-[var(--color-content-emphasis)]", "data-[state=checked]:bg-[var(--inverse-content-emphasis)]")
            }, o.default.createElement("span", {
                className: (0, i.U)("icon icon-filled-check transition-opacity", N, "group-data-[state=unchecked]/toggle:opacity-[0]", "group-data-[state=checked]/toggle:opacity-[1] group-data-[state=checked]/toggle:[transition-delay:50ms]")
            })), o.default.createElement("span", {
                className: (0, i.U)("motion-safe:transition-[flex-grow] ease-standard-out duration-300", "group-data-[state=unchecked]/toggle:fill", "group-data-[state=checked]/toggle:size-0")
            })), f ? o.default.createElement("div", {
                className: (0, i.U)("flex flex-col fill", j)
            }, o.default.createElement("span", {
                id: A ? D : void 0,
                className: (0, i.U)("content-emphasis", V)
            }, f), w && o.default.createElement("span", {
                id: G,
                className: "content-default"
            }, w)) : null)
        });
    c.displayName = "Toggle", e.s(["f", 0, c])
}, 328678, e => {
    "use strict";
    var t = e.i(179183),
        r = e.i(433659),
        a = e.i(643766),
        n = e.i(365434),
        i = e.i(677484),
        o = e.i(350134),
        l = e.i(785517),
        s = e.i(546538),
        c = e.i(611785),
        u = e.i(144796),
        d = e.i(313660),
        m = e.i(294375),
        p = e.i(268953);

    function f(e) {
        return (0, r.g)("MuiFormGroup", e)
    }(0, i.g)("MuiFormGroup", ["root", "row", "error"]);
    let h = ["className", "row"],
        v = (0, n.s)("div", {
            name: "MuiFormGroup",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: r
                } = e;
                return [t.root, r.row && t.row]
            }
        })(e => {
            let {
                ownerState: r
            } = e;
            return (0, t._)({
                display: "flex",
                flexDirection: "column",
                flexWrap: "wrap"
            }, r.row && {
                flexDirection: "row"
            })
        }),
        g = a.forwardRef(function(e, a) {
            let i = (0, p.u)({
                    props: e,
                    name: "MuiFormGroup"
                }),
                {
                    className: o,
                    row: s = !1
                } = i,
                c = (0, r._)(i, h),
                u = (0, d.u)(),
                g = (0, m.f)({
                    props: i,
                    muiFormControl: u,
                    states: ["error"]
                }),
                b = (0, t._)({}, i, {
                    row: s,
                    error: g.error
                }),
                y = (e => {
                    let {
                        classes: t,
                        row: r,
                        error: a
                    } = e;
                    return (0, n.a)({
                        root: ["root", r && "row", a && "error"]
                    }, f, t)
                })(b);
            return (0, l.jsx)(v, (0, t._)({
                className: (0, n.c)(y.root, o),
                ownerState: b,
                ref: a
            }, c))
        });
    var b = e.i(415014),
        y = e.i(266062),
        I = e.i(924147),
        w = e.i(929960);
    e.i(386856);
    var S = e.i(693043);

    function x(e) {
        return (0, r.g)("MuiRadioGroup", e)
    }(0, i.g)("MuiRadioGroup", ["root", "row", "error"]);
    let P = ["actions", "children", "className", "defaultValue", "name", "onChange", "value"],
        C = a.forwardRef(function(e, i) {
            let {
                actions: d,
                children: m,
                className: p,
                defaultValue: f,
                name: h,
                onChange: v,
                value: b
            } = e, y = (0, r._)(e, P), I = a.useRef(null), w = (e => {
                let {
                    classes: t,
                    row: r,
                    error: a
                } = e;
                return (0, n.a)({
                    root: ["root", r && "row", a && "error"]
                }, x, t)
            })(e), [S, C] = (0, s.u)({
                controlled: b,
                default: f,
                name: "RadioGroup"
            });
            a.useImperativeHandle(d, () => ({
                focus: () => {
                    let e = I.current.querySelector("input:not(:disabled):checked");
                    e || (e = I.current.querySelector("input:not(:disabled)")), e && e.focus()
                }
            }), []);
            let k = (0, c.u)(i, I),
                T = (0, u.u)(h),
                A = a.useMemo(() => ({
                    name: T,
                    onChange(e) {
                        C(e.target.value), v && v(e, e.target.value)
                    },
                    value: S
                }), [T, v, C, S]);
            return (0, l.jsx)(o.R.Provider, {
                value: A,
                children: (0, l.jsx)(g, (0, t._)({
                    role: "radiogroup",
                    ref: k,
                    className: (0, n.c)(w.root, p)
                }, y, {
                    children: m
                }))
            })
        });
    var k = (0, y.c)((0, l.jsx)("path", {
            d: "M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z"
        }), "Star"),
        T = (0, y.c)((0, l.jsx)("path", {
            d: "M22 9.24l-7.19-.62L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21 12 17.27 18.18 21l-1.63-7.03L22 9.24zM12 15.4l-3.76 2.27 1-4.28-3.32-2.88 4.38-.38L12 6.1l1.71 4.04 4.38.38-3.32 2.88 1 4.28L12 15.4z"
        }), "StarBorder");

    function A(e) {
        return (0, r.g)("MuiRating", e)
    }
    var R = (0, i.g)("MuiRating", ["root", "sizeSmall", "sizeMedium", "sizeLarge", "readOnly", "disabled", "focusVisible", "visuallyHidden", "pristine", "label", "labelEmptyValueActive", "icon", "iconEmpty", "iconFilled", "iconHover", "iconFocus", "iconActive", "decimal"]);
    let D = ["value"],
        G = ["className", "defaultValue", "disabled", "emptyIcon", "emptyLabelText", "getLabelText", "highlightSelectedOnly", "icon", "IconContainerComponent", "max", "name", "onChange", "onChangeActive", "onMouseLeave", "onMouseMove", "precision", "readOnly", "size", "value"];

    function E(e, t) {
        let r;
        return null == e ? e : Number((Math.round(e / t) * t).toFixed((r = t.toString().split(".")[1]) ? r.length : 0))
    }
    let U = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: a
                } = e;
                return [{
                    ["& .".concat(R.visuallyHidden)]: t.visuallyHidden
                }, t.root, t["size".concat((0, r.a)(a.size))], a.readOnly && t.readOnly]
            }
        })(e => {
            let {
                theme: r,
                ownerState: a
            } = e;
            return (0, t._)({
                display: "inline-flex",
                position: "relative",
                fontSize: r.typography.pxToRem(24),
                color: "#faaf00",
                cursor: "pointer",
                textAlign: "left",
                width: "min-content",
                WebkitTapHighlightColor: "transparent",
                ["&.".concat(R.disabled)]: {
                    opacity: (r.vars || r).palette.action.disabledOpacity,
                    pointerEvents: "none"
                },
                ["&.".concat(R.focusVisible, " .").concat(R.iconActive)]: {
                    outline: "1px solid #999"
                },
                ["& .".concat(R.visuallyHidden)]: I.v
            }, "small" === a.size && {
                fontSize: r.typography.pxToRem(18)
            }, "large" === a.size && {
                fontSize: r.typography.pxToRem(30)
            }, a.readOnly && {
                pointerEvents: "none"
            })
        }),
        M = (0, n.s)("label", {
            name: "MuiRating",
            slot: "Label",
            overridesResolver: (e, t) => {
                let {
                    ownerState: r
                } = e;
                return [t.label, r.emptyValueFocused && t.labelEmptyValueActive]
            }
        })(e => {
            let {
                ownerState: r
            } = e;
            return (0, t._)({
                cursor: "inherit"
            }, r.emptyValueFocused && {
                top: 0,
                bottom: 0,
                position: "absolute",
                outline: "1px solid #999",
                width: "100%"
            })
        }),
        L = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Icon",
            overridesResolver: (e, t) => {
                let {
                    ownerState: r
                } = e;
                return [t.icon, r.iconEmpty && t.iconEmpty, r.iconFilled && t.iconFilled, r.iconHover && t.iconHover, r.iconFocus && t.iconFocus, r.iconActive && t.iconActive]
            }
        })(e => {
            let {
                theme: r,
                ownerState: a
            } = e;
            return (0, t._)({
                display: "flex",
                transition: r.transitions.create("transform", {
                    duration: r.transitions.duration.shortest
                }),
                pointerEvents: "none"
            }, a.iconActive && {
                transform: "scale(1.2)"
            }, a.iconEmpty && {
                color: (r.vars || r).palette.action.disabled
            })
        }),
        q = (0, n.s)("span", {
            name: "MuiRating",
            slot: "Decimal",
            shouldForwardProp: e => (0, n.b)(e) && "iconActive" !== e,
            overridesResolver: (e, t) => {
                let {
                    iconActive: r
                } = e;
                return [t.decimal, r && t.iconActive]
            }
        })(e => {
            let {
                iconActive: r
            } = e;
            return (0, t._)({
                position: "relative"
            }, r && {
                transform: "scale(1.2)"
            })
        });

    function F(e) {
        let a = (0, r._)(e, D);
        return (0, l.jsx)("span", (0, t._)({}, a))
    }

    function N(e) {
        let {
            classes: r,
            disabled: i,
            emptyIcon: o,
            focus: s,
            getLabelText: c,
            highlightSelectedOnly: d,
            hover: m,
            icon: p,
            IconContainerComponent: f,
            isActive: h,
            itemValue: v,
            labelProps: g,
            name: b,
            onBlur: y,
            onChange: I,
            onClick: w,
            onFocus: S,
            readOnly: x,
            ownerState: P,
            ratingValue: C,
            ratingValueRounded: k
        } = e, T = d ? v === C : v <= C, A = v <= m, R = v <= s, D = v === k, G = (0, u.u)(), E = (0, l.jsx)(L, {
            as: f,
            value: v,
            className: (0, n.c)(r.icon, T ? r.iconFilled : r.iconEmpty, A && r.iconHover, R && r.iconFocus, h && r.iconActive),
            ownerState: (0, t._)({}, P, {
                iconEmpty: !T,
                iconFilled: T,
                iconHover: A,
                iconFocus: R,
                iconActive: h
            }),
            children: o && !T ? o : p
        });
        return x ? (0, l.jsx)("span", (0, t._)({}, g, {
            children: E
        })) : (0, l.jsxs)(a.Fragment, {
            children: [(0, l.jsxs)(M, (0, t._)({
                ownerState: (0, t._)({}, P, {
                    emptyValueFocused: void 0
                }),
                htmlFor: G
            }, g, {
                children: [E, (0, l.jsx)("span", {
                    className: r.visuallyHidden,
                    children: c(v)
                })]
            })), (0, l.jsx)("input", {
                className: r.visuallyHidden,
                onFocus: S,
                onBlur: y,
                onChange: I,
                onClick: w,
                disabled: i,
                value: v,
                id: G,
                type: "radio",
                name: b,
                checked: D
            })]
        })
    }
    let j = (0, l.jsx)(k, {
            fontSize: "inherit"
        }),
        V = (0, l.jsx)(T, {
            fontSize: "inherit"
        });

    function O(e) {
        return "".concat(e, " Star").concat(1 !== e ? "s" : "")
    }
    a.forwardRef(function(e, i) {
        let o = (0, p.u)({
                name: "MuiRating",
                props: e
            }),
            {
                className: d,
                defaultValue: m = null,
                disabled: f = !1,
                emptyIcon: h = V,
                emptyLabelText: v = "Empty",
                getLabelText: g = O,
                highlightSelectedOnly: y = !1,
                icon: I = j,
                IconContainerComponent: x = F,
                max: P = 5,
                name: C,
                onChange: k,
                onChangeActive: T,
                onMouseLeave: R,
                onMouseMove: D,
                precision: L = 1,
                readOnly: B = !1,
                size: H = "medium",
                value: z
            } = o,
            _ = (0, r._)(o, G),
            K = (0, u.u)(C),
            [Q, W] = (0, s.u)({
                controlled: z,
                default: m,
                name: "Rating"
            }),
            X = E(Q, L),
            Y = (0, b.u)(),
            [{
                hover: Z,
                focus: $
            }, J] = a.useState({
                hover: -1,
                focus: -1
            }),
            ee = X; - 1 !== Z && (ee = Z), -1 !== $ && (ee = $);
        let {
            isFocusVisibleRef: et,
            onBlur: er,
            onFocus: ea,
            ref: en
        } = (0, w.u)(), [ei, eo] = a.useState(!1), el = a.useRef(), es = (0, c.u)(en, el, i), ec = e => {
            let t = "" === e.target.value ? null : parseFloat(e.target.value); - 1 !== Z && (t = Z), W(t), k && k(e, t)
        }, eu = e => {
            0 === e.clientX && 0 === e.clientY || (J({
                hover: -1,
                focus: -1
            }), W(null), k && parseFloat(e.target.value) === X && k(e, null))
        }, ed = e => {
            ea(e), !0 === et.current && eo(!0);
            let t = parseFloat(e.target.value);
            J(e => ({
                hover: e.hover,
                focus: t
            }))
        }, em = e => {
            -1 === Z && (er(e), !1 === et.current && eo(!1), J(e => ({
                hover: e.hover,
                focus: -1
            })))
        }, [ep, ef] = a.useState(!1), eh = (0, t._)({}, o, {
            defaultValue: m,
            disabled: f,
            emptyIcon: h,
            emptyLabelText: v,
            emptyValueFocused: ep,
            focusVisible: ei,
            getLabelText: g,
            icon: I,
            IconContainerComponent: x,
            max: P,
            precision: L,
            readOnly: B,
            size: H
        }), ev = (e => {
            let {
                classes: t,
                size: a,
                readOnly: i,
                disabled: o,
                emptyValueFocused: l,
                focusVisible: s
            } = e, c = {
                root: ["root", "size".concat((0, r.a)(a)), o && "disabled", s && "focusVisible", i && "readOnly"],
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
            return (0, n.a)(c, A, t)
        })(eh);
        return (0, l.jsxs)(U, (0, t._)({
            ref: es,
            onMouseMove: e => {
                D && D(e);
                let {
                    right: t,
                    left: r,
                    width: a
                } = el.current.getBoundingClientRect(), n = E(P * (Y ? (t - e.clientX) / a : (e.clientX - r) / a) + L / 2, L);
                n = (0, S.c)(n, L, P), J(e => e.hover === n && e.focus === n ? e : {
                    hover: n,
                    focus: n
                }), eo(!1), T && Z !== n && T(e, n)
            },
            onMouseLeave: e => {
                R && R(e), J({
                    hover: -1,
                    focus: -1
                }), T && -1 !== Z && T(e, -1)
            },
            className: (0, n.c)(ev.root, d, B && "MuiRating-readOnly"),
            ownerState: eh,
            role: B ? "img" : null,
            "aria-label": B ? g(ee) : null
        }, _, {
            children: [Array.from(Array(P)).map((e, r) => {
                let a = r + 1,
                    i = {
                        classes: ev,
                        disabled: f,
                        emptyIcon: h,
                        focus: $,
                        getLabelText: g,
                        highlightSelectedOnly: y,
                        hover: Z,
                        icon: I,
                        IconContainerComponent: x,
                        name: K,
                        onBlur: em,
                        onChange: ec,
                        onClick: eu,
                        onFocus: ed,
                        ratingValue: ee,
                        ratingValueRounded: X,
                        readOnly: B,
                        ownerState: eh
                    },
                    o = a === Math.ceil(ee) && (-1 !== Z || -1 !== $);
                if (L < 1) {
                    let e = Array.from(Array(1 / L));
                    return (0, l.jsx)(q, {
                        className: (0, n.c)(ev.decimal, o && ev.iconActive),
                        ownerState: eh,
                        iconActive: o,
                        children: e.map((r, n) => {
                            let o = E(a - 1 + (n + 1) * L, L);
                            return (0, l.jsx)(N, (0, t._)({}, i, {
                                isActive: !1,
                                itemValue: o,
                                labelProps: {
                                    style: e.length - 1 === n ? {} : {
                                        width: o === ee ? (n + 1) * L * 100 + "%" : "0%",
                                        overflow: "hidden",
                                        position: "absolute"
                                    }
                                }
                            }), o)
                        })
                    }, a)
                }
                return (0, l.jsx)(N, (0, t._)({}, i, {
                    isActive: o,
                    itemValue: a
                }), a)
            }), !B && !f && (0, l.jsxs)(M, {
                className: (0, n.c)(ev.label, ev.labelEmptyValue),
                ownerState: eh,
                children: [(0, l.jsx)("input", {
                    className: ev.visuallyHidden,
                    value: "",
                    id: "".concat(K, "-empty"),
                    type: "radio",
                    name: K,
                    checked: null == X,
                    onFocus: () => ef(!0),
                    onBlur: () => ef(!1),
                    onChange: ec
                }), (0, l.jsx)("span", {
                    className: ev.visuallyHidden,
                    children: v
                })]
            })]
        }))
    }), e.s(["f", 0, C], 328678)
}, 391864, e => {
    "use strict";
    var t = e.i(225226),
        r = e.i(643766),
        a = e.i(231543),
        n = e.i(130933),
        i = e.i(677484),
        o = e.i(433659),
        l = e.i(179183),
        s = e.i(365434),
        c = e.i(629156),
        u = e.i(266062),
        d = e.i(785517),
        m = e.i(350134),
        p = e.i(268953),
        f = e.i(171847);
    e.i(475252);
    var h = (0, u.c)((0, d.jsx)("path", {
            d: "M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.42 0-8-3.58-8-8s3.58-8 8-8 8 3.58 8 8-3.58 8-8 8z"
        }), "RadioButtonUnchecked"),
        v = (0, u.c)((0, d.jsx)("path", {
            d: "M8.465 8.465C9.37 7.56 10.62 7 12 7C14.76 7 17 9.24 17 12C17 13.38 16.44 14.63 15.535 15.535C14.63 16.44 13.38 17 12 17C9.24 17 7 14.76 7 12C7 10.62 7.56 9.37 8.465 8.465Z"
        }), "RadioButtonChecked");
    let g = (0, s.s)("span", {
            name: "MuiRadioButtonIcon",
            shouldForwardProp: s.r
        })({
            position: "relative",
            display: "flex"
        }),
        b = (0, s.s)(h, {
            name: "MuiRadioButtonIcon"
        })({
            transform: "scale(1)"
        }),
        y = (0, s.s)(v, {
            name: "MuiRadioButtonIcon"
        })(e => {
            let {
                theme: t,
                ownerState: r
            } = e;
            return (0, l._)({
                left: 0,
                position: "absolute",
                transform: "scale(0)",
                transition: t.transitions.create("transform", {
                    easing: t.transitions.easing.easeIn,
                    duration: t.transitions.duration.shortest
                })
            }, r.checked && {
                transform: "scale(1)",
                transition: t.transitions.create("transform", {
                    easing: t.transitions.easing.easeOut,
                    duration: t.transitions.duration.shortest
                })
            })
        });

    function I(e) {
        let {
            checked: t = !1,
            classes: r = {},
            fontSize: a
        } = e, n = (0, l._)({}, e, {
            checked: t
        });
        return (0, d.jsxs)(g, {
            className: r.root,
            ownerState: n,
            children: [(0, d.jsx)(b, {
                fontSize: a,
                className: r.background,
                ownerState: n
            }), (0, d.jsx)(y, {
                fontSize: a,
                className: r.dot,
                ownerState: n
            })]
        })
    }

    function w(e) {
        return (0, o.g)("MuiRadio", e)
    }
    var S = (0, i.g)("MuiRadio", ["root", "checked", "disabled", "colorPrimary", "colorSecondary", "sizeSmall"]);
    let x = ["checked", "checkedIcon", "color", "icon", "name", "onChange", "size", "className"],
        P = (0, s.s)(c.S, {
            shouldForwardProp: e => (0, s.r)(e) || "classes" === e,
            name: "MuiRadio",
            slot: "Root",
            overridesResolver: (e, t) => {
                let {
                    ownerState: r
                } = e;
                return [t.root, "medium" !== r.size && t["size".concat((0, o.a)(r.size))], t["color".concat((0, o.a)(r.color))]]
            }
        })(e => {
            let {
                theme: t,
                ownerState: r
            } = e;
            return (0, l._)({
                color: (t.vars || t).palette.text.secondary
            }, !r.disableRipple && {
                "&:hover": {
                    backgroundColor: t.vars ? "rgba(".concat("default" === r.color ? t.vars.palette.action.activeChannel : t.vars.palette[r.color].mainChannel, " / ").concat(t.vars.palette.action.hoverOpacity, ")") : (0, o.b)("default" === r.color ? t.palette.action.active : t.palette[r.color].main, t.palette.action.hoverOpacity),
                    "@media (hover: none)": {
                        backgroundColor: "transparent"
                    }
                }
            }, "default" !== r.color && {
                ["&.".concat(S.checked)]: {
                    color: (t.vars || t).palette[r.color].main
                }
            }, {
                ["&.".concat(S.disabled)]: {
                    color: (t.vars || t).palette.action.disabled
                }
            })
        }),
        C = (0, d.jsx)(I, {
            checked: !0
        }),
        k = (0, d.jsx)(I, {}),
        T = r.forwardRef(function(e, t) {
            var a, n, i, c;
            let u = (0, p.u)({
                    props: e,
                    name: "MuiRadio"
                }),
                {
                    checked: h,
                    checkedIcon: v = C,
                    color: g = "primary",
                    icon: b = k,
                    name: y,
                    onChange: I,
                    size: S = "medium",
                    className: T
                } = u,
                A = (0, o._)(u, x),
                R = (0, l._)({}, u, {
                    color: g,
                    size: S
                }),
                D = (e => {
                    let {
                        classes: t,
                        color: r,
                        size: a
                    } = e, n = {
                        root: ["root", "color".concat((0, o.a)(r)), "medium" !== a && "size".concat((0, o.a)(a))]
                    };
                    return (0, l._)({}, t, (0, s.a)(n, w, t))
                })(R),
                G = r.useContext(m.R),
                E = h,
                U = (0, f.c)(I, G && G.onChange),
                M = y;
            return G && (void 0 === E && (i = G.value, E = "object" == typeof(c = u.value) && null !== c ? i === c : String(i) === String(c)), void 0 === M && (M = G.name)), (0, d.jsx)(P, (0, l._)({
                type: "radio",
                icon: r.cloneElement(b, {
                    fontSize: null != (a = k.props.fontSize) ? a : S
                }),
                checkedIcon: r.cloneElement(v, {
                    fontSize: null != (n = C.props.fontSize) ? n : S
                }),
                ownerState: R,
                classes: D,
                name: M,
                checked: E,
                onChange: U,
                ref: t,
                className: (0, s.c)(D.root, T)
            }, A))
        });
    var A = (0, a.f)({
            name: "Radio"
        })(function(e) {
            var t, r;
            return {
                root: {
                    color: e.palette.states.active
                },
                colorPrimary: ((t = {
                    color: e.palette.content.muted
                })["&.".concat(S.checked)] = {
                    color: e.palette.actionV2.primaryBrand.fill
                }, t),
                colorSecondary: {
                    color: e.palette.actionV2.primary.fill
                },
                disabled: ((r = {
                    color: e.palette.states.disabled
                })["&.".concat(S.colorPrimary, ".").concat(S.checked)] = {
                    color: e.palette.states.disabled
                }, r)
            }
        }),
        R = (0, r.forwardRef)(function(e, a) {
            var i = e.classes,
                o = e.color,
                l = e.inputProps,
                s = e["aria-label"],
                c = e.className,
                u = (0, t.a)(e, ["classes", "color", "inputProps", "aria-label", "className"]),
                d = A(void 0, {
                    props: {
                        classes: (0, n.f)(i, c)
                    }
                });
            return r.default.createElement(T, (0, t._)({}, u, {
                classes: d.classes,
                color: void 0 === o ? "primary" : o,
                ref: a,
                inputProps: (0, t._)({
                    "aria-label": s
                }, l)
            }))
        });
    e.s(["f", 0, R], 391864)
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
}, 203450, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(441879),
        n = e.i(79187),
        i = e.i(814975),
        o = e.i(156071),
        l = e.i(881670),
        s = e.i(745873),
        c = e.i(338653);
    let u = (0, r.createContext)({
        isAffiliateProgramLoading: !1,
        requiresActionToJoinProgram: void 0,
        compliantWithAllUserRequirements: void 0,
        creatorMetadata: void 0,
        isCurrentUserGroupOwner: void 0,
        isGroupEligible: void 0
    });
    u.displayName = "AffiliateProgram";
    let d = (0, n.K)(e => {
        let {
            children: n
        } = e, {
            user: l
        } = (0, i.f)(), d = (0, s.W)(), [m, p] = (0, r.useState)(void 0), [f, h] = (0, r.useState)(), [v, g] = (0, r.useState)(), [b, y] = (0, r.useState)(), [I, w] = (0, r.useState)(), S = (0, r.useMemo)(() => {
            var e;
            return (null != (e = null == d ? void 0 : d.id) ? e : 0) !== 0
        }, [d]), [x, P] = (0, r.useState)(void 0), C = void 0 === m || void 0 === f || void 0 === v && S, k = (0, r.useCallback)(async () => {
            try {
                if (S && (null == d ? void 0 : d.id)) {
                    let e = await (0, c.R)(d.id);
                    p(e);
                    return
                }
                if (!S && (null == l ? void 0 : l.id)) {
                    let e = await (0, c.e)();
                    p(e);
                    return
                }
            } catch (e) {
                return
            }
            p(null)
        }, [null == d ? void 0 : d.id, S, null == l ? void 0 : l.id]), T = (0, r.useCallback)(async () => {
            if (S && x || !S) try {
                let e = await (0, c.L)();
                h(e.requirements);
                return
            } catch (e) {
                return
            }
            h(null)
        }, [x, S]), A = (0, r.useCallback)(async () => {
            if (S && (null == d ? void 0 : d.id)) try {
                let e = await (0, c.Y)(d.id);
                g(e.isEligible)
            } catch (e) {
                g(!1)
            }
        }, [d, S]);
        (0, r.useEffect)(() => {
            C ? w(void 0) : S && !x ? w(!1) : w(!1 === b)
        }, [S, x, b, C]), (0, r.useEffect)(() => {
            (async () => {
                if (S && (null == d ? void 0 : d.id)) {
                    var e;
                    return null == (e = (await o.U.getGroupInfo(d.id)).owner) ? void 0 : e.userId
                }
            })().then(e => {
                e && l && P(e === l.id)
            })
        }, [null == d ? void 0 : d.id, S, l]), (0, r.useEffect)(() => {
            C || !f || S && !x ? y(void 0) : y((null == f ? void 0 : f.length) === 0 || (null == f ? void 0 : f.length) === 1 && f[0] === a.q.Payable)
        }, [x, S, C, f]), (0, r.useEffect)(() => {
            k()
        }, [k]), (0, r.useEffect)(() => {
            T()
        }, [T]), (0, r.useEffect)(() => {
            A()
        }, [A]);
        let R = (0, r.useMemo)(() => ({
            isAffiliateProgramLoading: C,
            requiresActionToJoinProgram: I,
            compliantWithAllUserRequirements: b,
            creatorMetadata: null != m ? m : void 0,
            requirements: null != f ? f : void 0,
            isCurrentUserGroupOwner: x,
            isGroupEligible: null != v ? v : void 0
        }), [C, I, b, m, f, x, v]);
        return (0, t.jsx)(u.Provider, {
            value: R,
            children: n
        })
    }, [l.f.Organization]);
    e.s(["U", 0, d, "t", 0, function() {
        return (0, r.useContext)(u)
    }])
}, 714039, 550868, e => {
    "use strict";
    var t, r = e.i(785517),
        a = e.i(643766),
        n = e.i(79187),
        i = e.i(563045),
        o = e.i(967677),
        l = e.i(446475),
        s = e.i(47277),
        c = e.i(433285),
        u = e.i(215680),
        d = e.i(828200),
        m = e.i(358763),
        p = e.i(889311),
        f = e.i(823062),
        h = e.i(881670),
        v = e.i(904969),
        g = e.i(906791);
    let b = (0, e.i(67243).f)()(e => ({
        alertContainer: {
            marginBottom: "16px",
            [e.breakpoints.down("Medium")]: {
                flexWrap: "wrap"
            },
            "& .MuiAlert-icon": {
                [e.breakpoints.down("Medium")]: {
                    flexBasis: "10%",
                    marginRight: 0
                }
            },
            "& .MuiAlert-message": {
                [e.breakpoints.down("Medium")]: {
                    flexBasis: "90%"
                }
            },
            "& .MuiAlert-action": {
                padding: "8px 0",
                columnGap: "0.5rem",
                paddingLeft: "0.5rem",
                flexShrink: 0,
                [e.breakpoints.down("Medium")]: {
                    flexBasis: "100%",
                    justifyContent: "end"
                }
            }
        },
        viewDetails: {
            textDecoration: "underline",
            whiteSpace: "nowrap"
        },
        getStarted: {
            backgroundColor: "rgba(255, 255, 255, 0.1)"
        }
    }));
    e.s(["f", 0, b], 550868);
    var y = ((t = {}).Home = "home", t.Creations = "creations", t);
    let I = (0, n.K)(e => {
        let t, h, y, I, {
                trackingPage: w,
                alertRedesignVariant: S
            } = e,
            {
                isBannerVisible: x,
                isHighPriority: P,
                variant: C,
                dismissBanner: k
            } = (0, g.p)(),
            {
                classes: T
            } = b(),
            A = (0, a.useRef)(null),
            {
                unifiedLogger: R
            } = (0, f.X)(),
            {
                translate: D
            } = (0, n.A)(),
            G = (0, a.useCallback)(() => {
                x && R.logImpressionEvent({
                    eventName: p.f.AgeVerificationUpsellBanner,
                    parameters: {
                        page: w,
                        variant: C,
                        ...S && {
                            alertRedesignVariant: S
                        }
                    }
                })
            }, [R, w, C, S, x]);
        (0, m.f)(A, G);
        let E = (0, a.useCallback)(() => {
                R.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "viewDetails",
                        variant: C,
                        ...S && {
                            alertRedesignVariant: S
                        }
                    }
                })
            }, [R, w, C, S]),
            U = (0, a.useCallback)(() => {
                R.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "callToAction",
                        variant: C,
                        ...S && {
                            alertRedesignVariant: S
                        }
                    }
                })
            }, [R, w, C, S]),
            M = (0, a.useCallback)(() => {
                R.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "dismiss",
                        variant: C,
                        ...S && {
                            alertRedesignVariant: S
                        }
                    }
                }), k()
            }, [R, k, w, C, S]);
        return ("establishTrust" === C ? (t = "Title.EstablishTrustBanner", h = "Label.EstablishTrustBanner2", y = v.v, I = v.M) : (t = "Title.AgeVerificationBanner", h = "Label.AgeVerificationBanner", y = v.i, I = v.$), x) ? (0, r.jsx)("div", {
            ref: A,
            children: (0, r.jsxs)(i.f, {
                className: T.alertContainer,
                severity: "ageVerification" === C && P ? "warning" : "info",
                variant: "filled",
                action: [(0, r.jsx)(c.f, {
                    href: y,
                    onClick: U,
                    className: T.getStarted,
                    color: "inherit",
                    size: "small",
                    children: D("Label.AgeVerificationBannerGetStarted")
                }, "getStarted"), (0, r.jsx)(u.f, {
                    color: "inherit",
                    size: "medium",
                    "aria-label": "dismiss",
                    onClick: M,
                    children: (0, r.jsx)(d.f, {})
                }, "dismiss")],
                children: [(0, r.jsx)(o.f, {
                    children: D(t)
                }), (0, r.jsx)(s.f, {
                    variant: "body2",
                    children: D(h)
                }), " ", (0, r.jsx)(l.f, {
                    className: T.viewDetails,
                    href: I,
                    target: "_blank",
                    color: "inherit",
                    onClick: E,
                    children: D("Label.AgeVerificationBannerViewDetails")
                })]
            })
        }) : null
    }, [h.f.Home]);
    e.s(["J", 0, I, "e", () => y], 714039)
}, 899441, e => {
    "use strict";
    var t, r, a = e.i(792429),
        n = e.i(272593),
        i = ((t = {}).Animation = "Animation", t.Audio = "Audio", t.Decal = "Decal", t.Image = "Image", t.Mesh = "Mesh", t.MeshPart = "MeshPart", t.Model = "Model", t.Plugin = "Plugin", t.TextDocument = "TextDocument", t.Video = "Video", t),
        o = ((r = {}).Group = "groups", r.User = "users", r);
    let l = new a.a((0, n.f)("creator-inventory-api", "bedev2"));
    e.s(["G", () => i, "c", () => o, "Z", 0, (e, t, r) => (null == t.isArchived && null == t.orderBy ? l : l.withPreMiddleware(async e => {
        let {
            url: r,
            init: a
        } = e;
        return {
            url: ((e, t) => {
                let {
                    isArchived: r,
                    orderBy: a
                } = t;
                if (null == r && null == a) return e;
                let n = e.indexOf("?"),
                    i = -1 === n ? e : e.slice(0, n),
                    o = (-1 === n ? [] : e.slice(n + 1).split("&")).map(e => null != r && e.startsWith("filter=") ? "".concat(e).concat(encodeURIComponent(";isArchived=".concat(r))) : e);
                return null != a && o.push("orderBy=".concat(encodeURIComponent(a))), "".concat(i, "?").concat(o.join("&"))
            })(r, t),
            init: a
        }
    })).creatorInventorySearchCreatorInventoryItems(e, r)])
}, 28918, e => {
    "use strict";
    var t = e.i(415858),
        r = function(e, t) {
            return (r = Object.setPrototypeOf || ({
                __proto__: []
            }) instanceof Array && function(e, t) {
                e.__proto__ = t
            } || function(e, t) {
                for (var r in t) Object.prototype.hasOwnProperty.call(t, r) && (e[r] = t[r])
            })(e, t)
        };

    function a(e, t, r, a) {
        return new(r || (r = Promise))(function(n, i) {
            function o(e) {
                try {
                    s(a.next(e))
                } catch (e) {
                    i(e)
                }
            }

            function l(e) {
                try {
                    s(a.throw(e))
                } catch (e) {
                    i(e)
                }
            }

            function s(e) {
                var t;
                e.done ? n(e.value) : ((t = e.value) instanceof r ? t : new r(function(e) {
                    e(t)
                })).then(o, l)
            }
            s((a = a.apply(e, t || [])).next())
        })
    }

    function n(e, t) {
        var r, a, n, i = {
                label: 0,
                sent: function() {
                    if (1 & n[0]) throw n[1];
                    return n[1]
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
                var c = [l, s];
                if (r) throw TypeError("Generator is already executing.");
                for (; o && (o = 0, c[0] && (i = 0)), i;) try {
                    if (r = 1, a && (n = 2 & c[0] ? a.return : c[0] ? a.throw || ((n = a.return) && n.call(a), 0) : a.next) && !(n = n.call(a, c[1])).done) return n;
                    switch (a = 0, n && (c = [2 & c[0], n.value]), c[0]) {
                        case 0:
                        case 1:
                            n = c;
                            break;
                        case 4:
                            return i.label++, {
                                value: c[1],
                                done: !1
                            };
                        case 5:
                            i.label++, a = c[1], c = [0];
                            continue;
                        case 7:
                            c = i.ops.pop(), i.trys.pop();
                            continue;
                        default:
                            if (!(n = (n = i.trys).length > 0 && n[n.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                i = 0;
                                continue
                            }
                            if (3 === c[0] && (!n || c[1] > n[0] && c[1] < n[3])) {
                                i.label = c[1];
                                break
                            }
                            if (6 === c[0] && i.label < n[1]) {
                                i.label = n[1], n = c;
                                break
                            }
                            if (n && i.label < n[2]) {
                                i.label = n[2], i.ops.push(c);
                                break
                            }
                            n[2] && i.ops.pop(), i.trys.pop();
                            continue
                    }
                    c = t.call(e, i)
                } catch (e) {
                    c = [6, e], a = 0
                } finally {
                    r = n = 0
                }
                if (5 & c[0]) throw c[1];
                return {
                    value: c[0] ? c[1] : void 0,
                    done: !0
                }
            }
        }
    }

    function i(e) {
        var r, a;
        return null == (r = e) ? r : {
            collectibleItemInstanceId: (0, t.u)(r, "collectibleItemInstanceId") ? r.collectibleItemInstanceId : void 0,
            renter: (0, t.u)(r, "renter") ? null == (a = r.renter) ? a : {
                id: (0, t.u)(a, "id") ? a.id : void 0,
                name: (0, t.u)(a, "name") ? a.name : void 0
            } : void 0,
            timeRemainingInSeconds: (0, t.u)(r, "timeRemainingInSeconds") ? r.timeRemainingInSeconds : void 0
        }
    }

    function o(e) {
        var r;
        return null == (r = e) ? r : {
            offerId: (0, t.u)(r, "offerId") ? r.offerId : void 0,
            localizedDescription: (0, t.u)(r, "localizedDescription") ? r.localizedDescription : void 0,
            selected: (0, t.u)(r, "selected") ? r.selected : void 0
        }
    }

    function l(e) {
        var r;
        return null == (r = e) ? r : {
            message: (0, t.u)(r, "message") ? r.message : void 0,
            code: (0, t.u)(r, "code") ? r.code : void 0
        }
    }

    function s(e) {
        var r;
        return null == (r = e) ? r : {
            robuxDiscountAmount: (0, t.u)(r, "robuxDiscountAmount") ? r.robuxDiscountAmount : void 0,
            robuxDiscountPercentage: (0, t.u)(r, "robuxDiscountPercentage") ? r.robuxDiscountPercentage : void 0,
            discountCampaign: (0, t.u)(r, "discountCampaign") ? r.discountCampaign : void 0,
            localizedDiscountAttribution: (0, t.u)(r, "localizedDiscountAttribution") ? r.localizedDiscountAttribution : void 0,
            discountType: (0, t.u)(r, "discountType") ? r.discountType : void 0,
            discountId: (0, t.u)(r, "discountId") ? r.discountId : void 0
        }
    }
    "function" == typeof SuppressedError && SuppressedError;

    function c(e, r) {
        return null == e ? e : {
            originalPrice: (0, t.u)(e, "originalPrice") ? e.originalPrice : void 0,
            totalDiscountPercentage: (0, t.u)(e, "totalDiscountPercentage") ? e.totalDiscountPercentage : void 0,
            totalDiscountAmount: (0, t.u)(e, "totalDiscountAmount") ? e.totalDiscountAmount : void 0,
            discounts: (0, t.u)(e, "discounts") ? null === e.discounts ? null : e.discounts.map(s) : void 0
        }
    }

    function u(e) {
        var r;
        return null == (r = e) ? r : {
            collectibleItemId: (0, t.u)(r, "collectibleItemId") ? r.collectibleItemId : void 0,
            priceInRobux: (0, t.u)(r, "priceInRobux") ? r.priceInRobux : void 0,
            regularPriceInRobux: (0, t.u)(r, "regularPriceInRobux") ? r.regularPriceInRobux : void 0,
            discountInformation: (0, t.u)(r, "discountInformation") ? c(r.discountInformation) : void 0
        }
    }

    function d(e) {
        if (void 0 !== e) return null === e ? null : {
            collectibleItemId: e.collectibleItemId,
            isPermanent: e.isPermanent,
            rentalDays: e.rentalDays
        }
    }

    function m(e) {
        var r, a;
        return null == (r = e) ? r : {
            icon: (0, t.u)(r, "icon") ? r.icon : void 0,
            localizedText: (0, t.u)(r, "localizedText") ? r.localizedText : void 0,
            offerId: (0, t.u)(r, "offerId") ? r.offerId : void 0,
            offerStatus: (0, t.u)(r, "offerStatus") ? r.offerStatus : void 0,
            modal: (0, t.u)(r, "modal") ? null == (a = r.modal) ? a : {
                modalHeroIcon: (0, t.u)(a, "modalHeroIcon") ? a.modalHeroIcon : void 0,
                modalTitle: (0, t.u)(a, "modalTitle") ? a.modalTitle : void 0,
                offerBodyLinkText: (0, t.u)(a, "offerBodyLinkText") ? a.offerBodyLinkText : void 0,
                termsModalTitle: (0, t.u)(a, "termsModalTitle") ? a.termsModalTitle : void 0,
                termsBody: (0, t.u)(a, "termsBody") ? a.termsBody : void 0
            } : void 0
        }
    }

    function p(e) {
        var r;
        return null == (r = e) ? r : {
            collectibleItemId: (0, t.u)(r, "collectibleItemId") ? r.collectibleItemId : void 0,
            collectibleProductId: (0, t.u)(r, "collectibleProductId") ? r.collectibleProductId : void 0,
            targetId: (0, t.u)(r, "targetId") ? r.targetId : void 0,
            targetType: (0, t.u)(r, "targetType") ? r.targetType : void 0,
            universeId: (0, t.u)(r, "universeId") ? r.universeId : void 0,
            status: (0, t.u)(r, "status") ? r.status : void 0
        }
    }

    function f(e) {
        var r;
        return null == (r = e) ? r : {
            collectibleInstanceId: (0, t.u)(r, "collectibleInstanceId") ? r.collectibleInstanceId : void 0,
            collectibleItemId: (0, t.u)(r, "collectibleItemId") ? r.collectibleItemId : void 0,
            collectibleProductId: (0, t.u)(r, "collectibleProductId") ? r.collectibleProductId : void 0,
            serialNumber: (0, t.u)(r, "serialNumber") ? r.serialNumber : void 0,
            isHeld: (0, t.u)(r, "isHeld") ? r.isHeld : void 0,
            saleState: (0, t.u)(r, "saleState") ? r.saleState : void 0,
            price: (0, t.u)(r, "price") ? r.price : void 0,
            discountInformation: (0, t.u)(r, "discountInformation") ? c(r.discountInformation) : void 0
        }
    }

    function h(e) {
        var r;
        return null == (r = e) ? r : {
            priceFloor: (0, t.u)(r, "priceFloor") ? r.priceFloor : void 0
        }
    }

    function v(e) {
        var r;
        return null == (r = e) ? r : {
            value: (0, t.u)(r, "value") ? r.value : void 0,
            date: (0, t.u)(r, "date") ? new Date(r.date) : void 0
        }
    }

    function g(e) {
        var r;
        return null == (r = e) ? r : {
            rentalDays: (0, t.u)(r, "rentalDays") ? r.rentalDays : void 0,
            priceInRobux: (0, t.u)(r, "priceInRobux") ? r.priceInRobux : void 0,
            discountInformation: (0, t.u)(r, "discountInformation") ? c(r.discountInformation) : void 0
        }
    }

    function b(e) {
        var r, a;
        return null == (r = e) ? r : {
            collectibleProductId: (0, t.u)(r, "collectibleProductId") ? r.collectibleProductId : void 0,
            collectibleItemInstanceId: (0, t.u)(r, "collectibleItemInstanceId") ? r.collectibleItemInstanceId : void 0,
            seller: (0, t.u)(r, "seller") ? null == (a = r.seller) ? a : {
                hasVerifiedBadge: (0, t.u)(a, "hasVerifiedBadge") ? a.hasVerifiedBadge : void 0,
                sellerId: (0, t.u)(a, "sellerId") ? a.sellerId : void 0,
                sellerType: (0, t.u)(a, "sellerType") ? a.sellerType : void 0,
                name: (0, t.u)(a, "name") ? a.name : void 0
            } : void 0,
            price: (0, t.u)(r, "price") ? r.price : void 0,
            serialNumber: (0, t.u)(r, "serialNumber") ? r.serialNumber : void 0,
            errorMessage: (0, t.u)(r, "errorMessage") ? r.errorMessage : void 0,
            discountInformation: (0, t.u)(r, "discountInformation") ? c(r.discountInformation) : void 0,
            rentalOptions: (0, t.u)(r, "rentalOptions") ? null === r.rentalOptions ? null : r.rentalOptions.map(g) : void 0
        }
    }

    function y(e, r) {
        return null == e ? e : {
            purchaseResult: (0, t.u)(e, "purchaseResult") ? e.purchaseResult : void 0,
            purchased: (0, t.u)(e, "purchased") ? e.purchased : void 0,
            pending: (0, t.u)(e, "pending") ? e.pending : void 0,
            errorMessage: (0, t.u)(e, "errorMessage") ? e.errorMessage : void 0,
            reason: (0, t.u)(e, "reason") ? e.reason : void 0
        }
    }
    let I = new(function(e) {
        function s() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function a() {
                this.constructor = e
            }
            r(e, t), e.prototype = null === t ? Object.create(t) : (a.prototype = t.prototype, new a)
        }(s, e), s.prototype.marketplaceSalesCheckCreationAccessRaw = function(e) {
            return a(this, void 0, void 0, function() {
                var r, a, i;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            return r = {}, a = {}, [4, this.request({
                                path: "/v1/item/check-creation-access",
                                schemaPath: "/v1/item/check-creation-access",
                                method: "GET",
                                headers: a,
                                query: r
                            }, e)];
                        case 1:
                            return i = n.sent(), [2, new t.H(i, function(e) {
                                return null == e ? e : {
                                    accessAllowed: (0, t.u)(e, "accessAllowed") ? e.accessAllowed : void 0,
                                    daysToUnblock: (0, t.u)(e, "daysToUnblock") ? e.daysToUnblock : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesCheckCreationAccess = function(e) {
            return a(this, void 0, void 0, function() {
                return n(this, function(t) {
                    switch (t.label) {
                        case 0:
                            return [4, this.marketplaceSalesCheckCreationAccessRaw(e)];
                        case 1:
                            return [4, t.sent().value()];
                        case 2:
                            return [2, t.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGeneratePurchaseAuthTokenRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGeneratePurchaseAuthToken.");
                            if (null === e.marketplaceSalesGeneratePurchaseAuthTokenRequest || void 0 === e.marketplaceSalesGeneratePurchaseAuthTokenRequest) throw new t.w("marketplaceSalesGeneratePurchaseAuthTokenRequest", "Required parameter requestParameters.marketplaceSalesGeneratePurchaseAuthTokenRequest was null or undefined when calling marketplaceSalesGeneratePurchaseAuthToken.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", void 0 !== e.robloxPlaceId && null !== e.robloxPlaceId && (i["Roblox-Place-Id"] = String(e.robloxPlaceId)), void 0 !== e.robloxGameId && null !== e.robloxGameId && (i["Roblox-Game-Id"] = String(e.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/generate-purchase-auth-token".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/generate-purchase-auth-token",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        purchaserId: e.purchaserId,
                                        purchaserType: e.purchaserType,
                                        idempotencyKey: e.idempotencyKey,
                                        collectibleProductId: e.collectibleProductId
                                    }
                                }(e.marketplaceSalesGeneratePurchaseAuthTokenRequest)
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    purchaseAuthToken: (0, t.u)(e, "purchaseAuthToken") ? e.purchaseAuthToken : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGeneratePurchaseAuthToken = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGeneratePurchaseAuthTokenRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetCartPricingRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, s;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.marketplaceSalesGetCartPricingRequest || void 0 === e.marketplaceSalesGetCartPricingRequest) throw new t.w("marketplaceSalesGetCartPricingRequest", "Required parameter requestParameters.marketplaceSalesGetCartPricingRequest was null or undefined when calling marketplaceSalesGetCartPricing.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/cart-pricing",
                                schemaPath: "/v1/cart-pricing",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        items: e.items.map(d),
                                        featureKey: e.featureKey,
                                        unselectedOffers: e.unselectedOffers
                                    }
                                }(e.marketplaceSalesGetCartPricingRequest)
                            }, r)];
                        case 1:
                            return s = n.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    items: (0, t.u)(e, "items") ? null === e.items ? null : e.items.map(u) : void 0,
                                    savingsSummary: (0, t.u)(e, "savingsSummary") ? e.savingsSummary : void 0,
                                    availableOffers: (0, t.u)(e, "availableOffers") ? null === e.availableOffers ? null : e.availableOffers.map(o) : void 0,
                                    errors: (0, t.u)(e, "errors") ? null === e.errors ? null : e.errors.map(l) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetCartPricing = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetCartPricingRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResaleDataRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResaleData.");
                            return a = {}, i = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resale-data".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/resale-data",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    priceDataPoints: (0, t.u)(e, "priceDataPoints") ? null === e.priceDataPoints ? null : e.priceDataPoints.map(v) : void 0,
                                    volumeDataPoints: (0, t.u)(e, "volumeDataPoints") ? null === e.volumeDataPoints ? null : e.volumeDataPoints.map(v) : void 0,
                                    recentAveragePrice: (0, t.u)(e, "recentAveragePrice") ? e.recentAveragePrice : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResaleData = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResaleDataRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResellableInstancesRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResellableInstances.");
                            return a = {}, void 0 !== e.ownerId && (a.OwnerId = e.ownerId), void 0 !== e.ownerType && (a.OwnerType = e.ownerType), void 0 !== e.cursor && (a.Cursor = e.cursor), void 0 !== e.limit && (a.Limit = e.limit), i = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resellable-instances".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/resellable-instances",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    itemInstances: (0, t.u)(e, "itemInstances") ? null === e.itemInstances ? null : e.itemInstances.map(f) : void 0,
                                    previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                    nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResellableInstances = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResellableInstancesRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResellersRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetItemResellers.");
                            return a = {}, void 0 !== e.cursor && (a.Cursor = e.cursor), void 0 !== e.limit && (a.Limit = e.limit), i = {}, [4, this.request({
                                path: "/v1/item/{itemId}/resellers".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/resellers",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    data: (0, t.u)(e, "data") ? null === e.data ? null : e.data.map(b) : void 0,
                                    previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                    nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetItemResellers = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetItemResellersRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetOffersForUserRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.userId || void 0 === e.userId) throw new t.w("userId", "Required parameter requestParameters.userId was null or undefined when calling marketplaceSalesGetOffersForUser.");
                            if (null === e.featureKey || void 0 === e.featureKey) throw new t.w("featureKey", "Required parameter requestParameters.featureKey was null or undefined when calling marketplaceSalesGetOffersForUser.");
                            return a = {}, void 0 !== e.userId && (a.userId = e.userId), void 0 !== e.featureKey && (a.featureKey = e.featureKey), void 0 !== e.offerId && (a.offerId = e.offerId), i = {}, [4, this.request({
                                path: "/v1/offers",
                                schemaPath: "/v1/offers",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    offers: (0, t.u)(e, "offers") ? null === e.offers ? null : e.offers.map(m) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetOffersForUser = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetOffersForUserRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetResaleParametersRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetResaleParameters.");
                            return a = {}, i = {}, [4, this.request({
                                path: "/v1/item/{itemId}/get-resale-parameters".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/get-resale-parameters",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    resalePercentageFee: (0, t.u)(e, "resalePercentageFee") ? e.resalePercentageFee : void 0,
                                    minimumFee: (0, t.u)(e, "minimumFee") ? e.minimumFee : void 0,
                                    resellableLimitedItemPriceFloors: (0, t.u)(e, "resellableLimitedItemPriceFloors") ? null === e.resellableLimitedItemPriceFloors ? null : (0, t.A)(e.resellableLimitedItemPriceFloors, h) : void 0,
                                    priceFloor: (0, t.u)(e, "priceFloor") ? e.priceFloor : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetResaleParameters = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetResaleParametersRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetResellerRentalStatusRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, o, l;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetResellerRentalStatus.");
                            return a = {}, o = {}, [4, this.request({
                                path: "/v1/item/{itemId}/reseller-rental-status".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/reseller-rental-status",
                                method: "GET",
                                headers: o,
                                query: a
                            }, r)];
                        case 1:
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    data: (0, t.u)(e, "data") ? null === e.data ? null : e.data.map(i) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetResellerRentalStatus = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetResellerRentalStatusRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetUniverseProductConfigurationRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            if (null === e.targetType || void 0 === e.targetType) throw new t.w("targetType", "Required parameter requestParameters.targetType was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            if (null === e.targetId || void 0 === e.targetId) throw new t.w("targetId", "Required parameter requestParameters.targetId was null or undefined when calling marketplaceSalesGetUniverseProductConfiguration.");
                            return a = {}, i = {}, [4, this.request({
                                path: "/v1/universe/{universeId}/targetType/{targetType}/targets/{targetId}/universe-product-configuration".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))).replace("{".concat("targetType", "}"), encodeURIComponent(String(e.targetType))).replace("{".concat("targetId", "}"), encodeURIComponent(String(e.targetId))),
                                schemaPath: "/v1/universe/{universeId}/targetType/{targetType}/targets/{targetId}/universe-product-configuration",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    _configuration: (0, t.u)(e, "configuration") ? p(e.configuration) : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesGetUniverseProductConfiguration = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesGetUniverseProductConfigurationRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesListUniverseProductConfigurationsRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.universeId || void 0 === e.universeId) throw new t.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling marketplaceSalesListUniverseProductConfigurations.");
                            if (null === e.status || void 0 === e.status) throw new t.w("status", "Required parameter requestParameters.status was null or undefined when calling marketplaceSalesListUniverseProductConfigurations.");
                            return a = {}, void 0 !== e.cursor && (a.Cursor = e.cursor), void 0 !== e.limit && (a.Limit = e.limit), i = {}, [4, this.request({
                                path: "/v1/universe/{universeId}/status/{status}/universe-product-configurations".replace("{".concat("universeId", "}"), encodeURIComponent(String(e.universeId))).replace("{".concat("status", "}"), encodeURIComponent(String(e.status))),
                                schemaPath: "/v1/universe/{universeId}/status/{status}/universe-product-configurations",
                                method: "GET",
                                headers: i,
                                query: a
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    data: (0, t.u)(e, "data") ? null === e.data ? null : e.data.map(p) : void 0,
                                    previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                    nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0,
                                    hasMore: (0, t.u)(e, "hasMore") ? e.hasMore : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesListUniverseProductConfigurations = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesListUniverseProductConfigurationsRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesPurchaseItemRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesPurchaseItem.");
                            if (null === e.marketplaceSalesPurchaseItemRequest || void 0 === e.marketplaceSalesPurchaseItemRequest) throw new t.w("marketplaceSalesPurchaseItemRequest", "Required parameter requestParameters.marketplaceSalesPurchaseItemRequest was null or undefined when calling marketplaceSalesPurchaseItem.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", void 0 !== e.robloxPlaceId && null !== e.robloxPlaceId && (i["Roblox-Place-Id"] = String(e.robloxPlaceId)), void 0 !== e.robloxGameId && null !== e.robloxGameId && (i["Roblox-Game-Id"] = String(e.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/purchase-item".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/purchase-item",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        expectedCurrency: e.expectedCurrency,
                                        expectedPrice: e.expectedPrice,
                                        expectedPurchaserId: e.expectedPurchaserId,
                                        expectedPurchaserType: e.expectedPurchaserType,
                                        collectibleProductId: e.collectibleProductId,
                                        placeId: e.placeId,
                                        idempotencyKey: e.idempotencyKey,
                                        purchaseAuthToken: e.purchaseAuthToken,
                                        rentalOptionDays: e.rentalOptionDays,
                                        offerIds: e.offerIds
                                    }
                                }(e.marketplaceSalesPurchaseItemRequest)
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return y(e)
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesPurchaseItem = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesPurchaseItemRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesPurchaseResaleRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesPurchaseResale.");
                            if (null === e.marketplaceSalesPurchaseResaleRequest || void 0 === e.marketplaceSalesPurchaseResaleRequest) throw new t.w("marketplaceSalesPurchaseResaleRequest", "Required parameter requestParameters.marketplaceSalesPurchaseResaleRequest was null or undefined when calling marketplaceSalesPurchaseResale.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", void 0 !== e.robloxPlaceId && null !== e.robloxPlaceId && (i["Roblox-Place-Id"] = String(e.robloxPlaceId)), void 0 !== e.robloxGameId && null !== e.robloxGameId && (i["Roblox-Game-Id"] = String(e.robloxGameId)), [4, this.request({
                                path: "/v1/item/{itemId}/purchase-resale".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/purchase-resale",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        expectedCurrency: e.expectedCurrency,
                                        expectedPrice: e.expectedPrice,
                                        expectedPurchaserId: e.expectedPurchaserId,
                                        expectedPurchaserType: e.expectedPurchaserType,
                                        collectibleProductId: e.collectibleProductId,
                                        collectibleItemInstanceId: e.collectibleItemInstanceId,
                                        idempotencyKey: e.idempotencyKey,
                                        purchaseAuthToken: e.purchaseAuthToken,
                                        rentalDays: e.rentalDays
                                    }
                                }(e.marketplaceSalesPurchaseResaleRequest)
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return y(e)
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesPurchaseResale = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesPurchaseResaleRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesUpdateSaleRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesUpdateSale.");
                            if (null === e.itemInstanceId || void 0 === e.itemInstanceId) throw new t.w("itemInstanceId", "Required parameter requestParameters.itemInstanceId was null or undefined when calling marketplaceSalesUpdateSale.");
                            if (null === e.marketplaceSalesUpdateSaleRequest || void 0 === e.marketplaceSalesUpdateSaleRequest) throw new t.w("marketplaceSalesUpdateSaleRequest", "Required parameter requestParameters.marketplaceSalesUpdateSaleRequest was null or undefined when calling marketplaceSalesUpdateSale.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/item/{itemId}/instance/{itemInstanceId}/resale".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))).replace("{".concat("itemInstanceId", "}"), encodeURIComponent(String(e.itemInstanceId))),
                                schemaPath: "/v1/item/{itemId}/instance/{itemInstanceId}/resale",
                                method: "PATCH",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        price: e.price,
                                        sellerId: e.sellerId,
                                        sellerType: e.sellerType,
                                        isOnSale: e.isOnSale,
                                        collectibleProductId: e.collectibleProductId,
                                        isRentalOptIn: e.isRentalOptIn
                                    }
                                }(e.marketplaceSalesUpdateSaleRequest)
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    updateSaleResult: (0, t.u)(e, "updateSaleResult") ? e.updateSaleResult : void 0
                                }
                            })]
                    }
                })
            })
        }, s.prototype.marketplaceSalesUpdateSale = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesUpdateSaleRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s.prototype.marketplaceSalesUpdateUniverseProductConfigurationRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.marketplaceSalesUpdateUniverseProductConfigurationRequest || void 0 === e.marketplaceSalesUpdateUniverseProductConfigurationRequest) throw new t.w("marketplaceSalesUpdateUniverseProductConfigurationRequest", "Required parameter requestParameters.marketplaceSalesUpdateUniverseProductConfigurationRequest was null or undefined when calling marketplaceSalesUpdateUniverseProductConfiguration.");
                            return a = {}, (i = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                path: "/v1/universe-product-configuration",
                                schemaPath: "/v1/universe-product-configuration",
                                method: "POST",
                                headers: i,
                                query: a,
                                body: function(e) {
                                    if (void 0 !== e) return null === e ? null : {
                                        configuration: function(e) {
                                            if (void 0 !== e) return null === e ? null : {
                                                collectibleItemId: e.collectibleItemId,
                                                collectibleProductId: e.collectibleProductId,
                                                targetId: e.targetId,
                                                targetType: e.targetType,
                                                universeId: e.universeId,
                                                status: e.status
                                            }
                                        }(e._configuration)
                                    }
                                }(e.marketplaceSalesUpdateUniverseProductConfigurationRequest)
                            }, r)];
                        case 1:
                            return o = n.sent(), [2, new t.H(o)]
                    }
                })
            })
        }, s.prototype.marketplaceSalesUpdateUniverseProductConfiguration = function(e, t) {
            return a(this, void 0, void 0, function() {
                return n(this, function(r) {
                    switch (r.label) {
                        case 0:
                            return [4, this.marketplaceSalesUpdateUniverseProductConfigurationRaw(e, t)];
                        case 1:
                            return [4, r.sent().value()];
                        case 2:
                            return [2, r.sent()]
                    }
                })
            })
        }, s
    }(t._))((0, e.i(272593).f)("marketplace-sales", "bedev2"));
    e.s(["f", 0, {
        getUniverseProductConfiguration: async function(e, t) {
            let r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "Asset";
            return I.marketplaceSalesGetUniverseProductConfiguration({
                universeId: e,
                targetId: t,
                targetType: r
            })
        },
        listUniverseProductConfigurations: async (e, t, r, a) => I.marketplaceSalesListUniverseProductConfigurations({
            universeId: e,
            status: t,
            limit: null != r ? r : 0,
            cursor: a
        }),
        checkCreationAccess: async () => I.marketplaceSalesCheckCreationAccess(),
        updateUniverseProductConfiguration: async function(e, t, r, a, n) {
            let i = arguments.length > 5 && void 0 !== arguments[5] ? arguments[5] : "Asset";
            await I.marketplaceSalesUpdateUniverseProductConfiguration({
                marketplaceSalesUpdateUniverseProductConfigurationRequest: {
                    _configuration: {
                        universeId: e,
                        targetType: i,
                        targetId: t,
                        status: r,
                        collectibleItemId: a,
                        collectibleProductId: n
                    }
                }
            })
        }
    }], 28918)
}, 445550, e => {
    "use strict";
    var t = e.i(805290),
        r = e.i(894432),
        a = e.i(307529),
        n = e.i(272593);
    let i = {
            [a.f.Model]: r.C.Model,
            [a.f.Plugin]: r.C.Plugin
        },
        o = {
            3: a.f.Audio,
            10: a.f.Model,
            13: a.f.Decal,
            38: a.f.Plugin,
            40: a.f.MeshPart,
            62: a.f.Video
        },
        l = new class {
            async getUserSettingsFeatureKey(e) {
                let t = await this.frontendFlagsApi.frontendFlagsGetUserSetting({
                    featureKey: e
                });
                return !!(null == t ? void 0 : t.value)
            }
            async setUserSettingsFeatureKey(e, t) {
                await this.frontendFlagsApi.frontendFlagsSetUserSetting({
                    featureKey: e,
                    updateUserSettingRequest: {
                        value: String(t)
                    }
                })
            }
            async getItemDetails(e) {
                var t;
                return {
                    items: null != (t = (await this.toolboxApi.toolboxGetItemsDetails({
                        assetIds: e.join(",")
                    })).data) ? t : []
                }
            }
            async getCreatorInsightTable(e) {
                return this.toolboxApi.toolboxGetCreatorInsights({
                    assetType: e
                })
            }
            async getCreations(e, t, r, a, n, o, l) {
                return r ? this.toolboxApi.toolboxGetCreationAssets({
                    ownerId: r,
                    assetType: i[t],
                    limit: a,
                    cursor: n,
                    separateModelsAndPackages: o,
                    includeSharedAssets: l
                }) : this.toolboxApi.toolboxGetUserCreationAssets({
                    userId: e,
                    assetType: i[t],
                    limit: a,
                    cursor: n
                })
            }
            async getMarketplaceAssets(e) {
                return this.toolboxApi.toolboxGetMarketplaceAssets(e)
            }
            getFrontendFlagsValues(e) {
                return this.frontendFlagsApi.frontendFlagsGetValues(e)
            }
            constructor() {
                (0, t._)(this, "frontendFlagsApi", void 0), (0, t._)(this, "toolboxApi", void 0);
                let e = (0, n.f)("toolbox-service", "bedev2");
                this.frontendFlagsApi = new r.k(e), this.toolboxApi = new r.e(e)
            }
        };
    e.s(["F", 0, o, "U", 0, l, "a", 0, 30])
}, 75325, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(910272),
        a = e.i(913893),
        n = e.i(570848),
        i = e.i(671376),
        o = e.i(117236),
        l = e.i(643093);
    e.s(["f", 0, function() {
        let e = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0],
            s = (0, r.f)({
                queryKey: ["getTaxonomyCategories", n.f.NUMBER_3],
                queryFn: () => a.f.getItemCategories(n.f.NUMBER_3),
                enabled: e,
                staleTime: 3e5,
                retry: 1
            }),
            c = (0, r.f)({
                queryKey: ["getAvatarItemsEntryPointAssetTypes"],
                queryFn: o.X,
                enabled: e,
                staleTime: 3e5
            }),
            u = c.data,
            d = (0, t.useMemo)(() => {
                var e, t;
                return {
                    enableMakeupAssets: null != (e = null == u ? void 0 : u.has(i.f.EyeMakeup)) && e,
                    enableAvatarBackgrounds: null != (t = null == u ? void 0 : u.has(i.f.AvatarBackground)) && t
                }
            }, [u]),
            m = (0, t.useMemo)(() => (0, l.w)(s.data, d), [s.data, d]),
            p = (0, t.useMemo)(() => (0, l.D)(m), [m]);
        return {
            response: s.data,
            categories: m,
            l1Options: p,
            isLoading: e && (s.isPending || c.isPending),
            isError: s.isLoadingError,
            refetch: s.refetch
        }
    }])
}, 131385, 638016, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(780880),
        a = e.i(339544),
        n = e.i(643093),
        i = e.i(130778),
        o = e.i(75325);
    e.s(["f", 0, e => {
        var l;
        let [{
            activeTab: s,
            filterIndex: c
        }] = (0, r.f)(["activeTab", "filterIndex"]), {
            l1Options: u,
            categories: d,
            isLoading: m,
            isError: p,
            refetch: f
        } = (0, o.f)(e), h = !(0, i.z)(s) || (0, i.Y)(s) || (0, i.q)(s) || (0, i.Z)(s) ? void 0 : (0, i.C)(s), v = (0, t.useMemo)(() => (0, n.a)(d, h), [d, h]), g = (0, t.useMemo)(() => (0, n.R)(v), [v]), b = parseInt(null != (l = null == c ? void 0 : c.toString()) ? l : "", 10), y = (0, a.f)(b, g) ? b : 0, I = (0, t.useMemo)(() => {
            if (v) return g.length > 0 ? g[y] : v.webStableId ? (0, n.W)(v) : void 0
        }, [v, g, y]);
        return {
            l1Options: u,
            activeL1Key: h,
            activeL1Node: v,
            l2Options: g,
            filterIndex: y,
            selection: I,
            isLoading: m,
            isError: p,
            refetch: f
        }
    }], 131385), e.s(["f", 0, () => {
        let [{
            activeTab: e
        }] = (0, r.f)(["activeTab"]), t = (0, i.Z)(e);
        return {
            isTaxonomyView: (0, i.z)(e) && !(0, i.Y)(e) && !(0, i.q)(e) && !t,
            isAvatarLooksView: t
        }
    }], 638016)
}, 339544, e => {
    "use strict";
    e.s(["f", 0, (e, t) => void 0 !== t && void 0 !== e && e > 0 && e < t.length])
}, 643093, e => {
    "use strict";
    var t = e.i(266213),
        r = e.i(418162);
    let a = new Set([2, 11, 12]),
        n = new Set([76, 77, 88, 89, 90]),
        i = new Set([92]),
        o = new Set([4]);

    function l(e, t) {
        var r;
        return (null != (r = e.assetTypeIds) ? r : []).some(e => t.has(e))
    }

    function s(e) {
        var t;
        return !0 === e.isPublishable || !!l(e, i) || (null != (t = e.bundleTypeIds) ? t : []).some(e => o.has(e))
    }

    function c(e) {
        var t;
        return {
            nameKey: null != (t = e.name) ? t : "",
            taxonomy: e.webStableId,
            taxonomyAssetTypeIds: e.assetTypeIds,
            skipTranslation: !0
        }
    }

    function u(e) {
        return {
            nameKey: e.name,
            taxonomy: e.webStableId,
            taxonomyKey: e.key,
            taxonomyAssetTypeIds: e.assetTypeIds,
            skipTranslation: !0
        }
    }
    e.s(["D", 0, function(e) {
        return e.map(u)
    }, "R", 0, function(e) {
        var r;
        let a = (null != (r = null == e ? void 0 : e.children) ? r : []).filter(e => e.webStableId).map(c);
        return (null == e ? void 0 : e.isMakeup) && a.push({
            lookType: t.f.Makeup,
            nameKey: "Label.Looks"
        }), a
    }, "W", 0, u, "a", 0, function(e, t) {
        if (t) return e.find(e => e.key === t)
    }, "s", 0, function(e, t) {
        var a;
        return e.skipTranslation ? (0, r.h)(e.nameKey, t) : null != (a = t(e.nameKey)) ? a : e.nameKey
    }, "p", 0, function(e) {
        return void 0 !== e.taxonomy ? e.taxonomy : void 0 !== e.lookType ? "look:".concat(e.lookType) : e.nameKey
    }, "w", 0, function(e, t) {
        var r;
        let o = null != (r = null == e ? void 0 : e.categories) ? r : [],
            c = [],
            u = [];
        return o.forEach(e => {
            var r, o, d;
            let m = null != (r = e.children) ? r : [];
            if (0 === m.length) {
                if (!s(e) || l(e, i) && !t.enableAvatarBackgrounds || !e.webStableId) return;
                u.push({
                    key: e.webStableId,
                    name: null != (d = e.name) ? d : "",
                    webStableId: e.webStableId,
                    assetTypeIds: e.assetTypeIds,
                    bundleTypeIds: e.bundleTypeIds,
                    children: []
                });
                return
            }
            let p = [],
                f = !1;
            m.forEach(e => {
                if (l(e, n)) {
                    t.enableMakeupAssets && (f = !0, p.push(e));
                    return
                }
                if (s(e)) {
                    if (l(e, a)) return void c.push(e);
                    p.push(e)
                }
            }), 0 !== p.length && e.webStableId && u.push({
                key: e.webStableId,
                name: null != (o = e.name) ? o : "",
                webStableId: e.webStableId,
                assetTypeIds: e.assetTypeIds,
                isMakeup: f,
                children: p
            })
        }), c.length > 0 && u.push({
            key: "classics",
            name: "Classics",
            webStableId: void 0,
            children: c
        }), u
    }])
}, 130778, e => {
    "use strict";
    var t, r, a, n = e.i(671376),
        i = e.i(692587),
        o = e.i(117236);
    let l = "AvatarItems",
        s = "".concat(l, "-"),
        c = n.f.HairAccessory;

    function u(e) {
        var t;
        let r = (0, i.d)(e);
        return r === l || null != (t = null == r ? void 0 : r.startsWith(s)) && t
    }

    function d(e) {
        let t = (0, i.d)(e);
        if (void 0 === t || !t.startsWith(s)) return;
        let r = t.slice(s.length);
        return r.length > 0 ? r : void 0
    }

    function m(e) {
        if (!u(e)) return !1;
        let t = d(e);
        return void 0 === t || "all" === t
    }
    let p = "looks",
        f = new Set(null != (t = null == (a = o.U.find(e => "Label.AvatarItems" === e.nameKey)) || null == (r = a.submenuItems) ? void 0 : r.map(e => e.type)) ? t : []);
    e.s(["X", 0, "all", "a", 0, l, "w", 0, p, "K", 0, c, "c", 0, function(e) {
        return e ? "".concat(s).concat(e) : l
    }, "e", 0, function(e) {
        return m(e) ? n.f.AllCatalogAsset : c
    }, "Y", 0, m, "k", 0, function(e) {
        return f.has(e)
    }, "Z", 0, function(e) {
        return d(e) === p
    }, "q", 0, function(e) {
        return "Recents" === (0, i.d)(e) || "recents" === d(e)
    }, "z", 0, u, "C", 0, d])
}, 456810, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(593430),
        a = e.i(482979),
        n = e.i(252842),
        i = e.i(671376);
    let o = {
            [i.f.Place]: r.V.LastUpdated,
            [i.f.UpcomingEvent]: a.W.StartUtc,
            [i.f.PastEvent]: a.W.StartUtc,
            [i.f.DraftEvent]: a.W.StartUtc
        },
        l = {
            sort: o,
            setSort: () => {
                throw Error("NotImplemented")
            },
            sortOrder: n.f.Desc,
            setSortOrder: () => {
                throw Error("NotImplemented")
            },
            isArchived: !1,
            setIsArchived: () => {
                throw Error("NotImplemented")
            },
            isAgeRestrictedCollaboration: !1,
            setIsAgeRestrictedCollaboration: () => {
                throw Error("NotImplemented")
            },
            isPublicOnly: !1,
            setIsPublicOnly: () => {
                throw Error("NotImplemented")
            },
            isOnMarketplace: !1,
            setIsOnMarketplace: () => {
                throw Error("NotImplemented")
            },
            resetAllFilters: () => {
                throw Error("NotImplemented")
            }
        },
        s = (0, t.createContext)(l);
    s.displayName = "Filters", e.s(["U", 0, s, "K", 0, o])
}, 475642, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(456810);
    e.s(["f", 0, () => (0, t.useContext)(r.U)])
}, 376204, e => {
    "use strict";
    var t = e.i(29929),
        r = e.i(227700);
    e.s(["f", 0, () => {
        let {
            isFetched: e,
            params: a
        } = (0, r.f)(t.f.CreatorHubPublishing, {
            restoreInitialValueFromCache: !0
        }), n = a[t.q.EnableMultiAssetSearch];
        return {
            isEnabled: !0 === n,
            isReady: e || void 0 !== n
        }
    }])
}, 704443, e => {
    "use strict";
    var t = e.i(671376);
    e.s(["f", 0, function(e, r) {
        return e === t.f.UpcomingEvent || e === t.f.PastEvent || e === t.f.DraftEvent ? r[e] : r[t.f.Place]
    }])
}, 211461, e => {
    "use strict";
    var t, r, a, n, i = e.i(792429),
        o = e.i(899441),
        l = e.i(524883),
        s = e.i(671376),
        c = ((t = {}).All = "All", t),
        u = ((r = {}).All = "All", r),
        d = ((a = {}).Archived = "archived", a),
        m = ((n = {}).CreatedNewest = "created_desc", n.CreatedOldest = "created_asc", n.UpdatedNewest = "updated_desc", n.UpdatedOldest = "updated_asc", n);
    let p = ["updated_desc", "updated_asc", "created_desc", "created_asc"],
        f = {
            created_desc: "createTime desc",
            created_asc: "createTime",
            updated_desc: "updateTime desc",
            updated_asc: "updateTime"
        },
        h = {
            created: {
                ascending: "created_asc",
                descending: "created_desc"
            },
            updated: {
                ascending: "updated_asc",
                descending: "updated_desc"
            }
        },
        v = [o.G.Model, o.G.Plugin, o.G.Audio, o.G.Decal, o.G.Image, o.G.Video, o.G.Mesh, o.G.MeshPart, o.G.Animation],
        g = [...v, o.G.TextDocument],
        b = new Set([o.G.Audio, o.G.Decal, o.G.MeshPart, o.G.TextDocument, o.G.Video]),
        y = new Set([...b, o.G.Image]),
        I = new Set(g),
        w = new Set([o.G.TextDocument]),
        S = new Set(["All", l.f.Created, l.f.Purchased, l.f.Shared]),
        x = new Set([s.f.Animation, s.f.Audio, s.f.Decal, s.f.Image, s.f.Mesh, s.f.MeshPart, s.f.Model, s.f.Plugin, s.f.Video]),
        P = {
            [o.G.Animation]: s.f.Animation,
            [o.G.Audio]: s.f.Audio,
            [o.G.Decal]: s.f.Decal,
            [o.G.Image]: s.f.Image,
            [o.G.Mesh]: s.f.Mesh,
            [o.G.MeshPart]: s.f.MeshPart,
            [o.G.Model]: s.f.Model,
            [o.G.Plugin]: s.f.Plugin,
            [o.G.TextDocument]: s.f.TextDocument,
            [o.G.Video]: s.f.Video
        },
        C = {
            [o.G.Animation]: i.s.Animation,
            [o.G.Audio]: i.s.Audio,
            [o.G.Decal]: i.s.Decal,
            [o.G.Image]: i.s.Image,
            [o.G.Mesh]: i.s.Mesh,
            [o.G.MeshPart]: i.s.MeshPart,
            [o.G.Model]: i.s.Model,
            [o.G.Plugin]: i.s.Plugin,
            [o.G.TextDocument]: i.s.TextDocument,
            [o.G.Video]: i.s.Video
        },
        k = {
            3: o.G.Audio,
            10: o.G.Model,
            13: o.G.Decal,
            24: o.G.Animation,
            38: o.G.Plugin,
            40: o.G.MeshPart,
            62: o.G.Video,
            93: o.G.TextDocument,
            ANIMATION: o.G.Animation,
            AUDIO: o.G.Audio,
            DECAL: o.G.Decal,
            IMAGE: o.G.Image,
            MESH: o.G.Mesh,
            MESHPART: o.G.MeshPart,
            MODEL: o.G.Model,
            PLUGIN: o.G.Plugin,
            TEXTDOCUMENT: o.G.TextDocument,
            VIDEO: o.G.Video
        },
        T = {
            createdDetails: l.f.Created,
            purchasedDetails: l.f.Purchased,
            sharedDetails: l.f.Shared
        },
        A = e => !0 === e ? g : v,
        R = e => null != e && y.has(e),
        D = e => {
            if (null == e) return;
            let t = e instanceof Date ? e : new Date(e);
            return Number.isNaN(t.getTime()) ? void 0 : t
        };
    e.s(["Z", 0, "created_desc", "G", () => u, "g", () => m, "d", () => c, "p", () => d, "w", 0, (e, t) => null != t ? {
        type: o.c.Group,
        id: t
    } : null != e ? {
        type: o.c.User,
        id: e
    } : void 0, "N", 0, (e, t, r) => ({
        ...0 === t.length ? {} : {
            assetTypes: t.map(e => C[e])
        },
        ...e.type === o.c.Group ? {
            groupIds: [e.id]
        } : {
            userIds: [e.id]
        },
        ..."All" === r ? {} : {
            sources: [r]
        }
    }), "Q", 0, e => e.sources.includes(l.f.Created), "X", 0, (e, t) => e.filter(e => t ? "Archived" === e.state : "Archived" !== e.state), "v", 0, (e, t) => t.trim().length > 0 ? void 0 : f[e], "a", 0, e => e ? "All" : l.f.Created, "O", 0, A, "j", 0, (e, t) => e === h[t].ascending ? "ascending" : e === h[t].descending ? "descending" : "none", "x", 0, (e, t) => [e, ...A(t).filter(t => t !== e)], "y", 0, e => P[e], "z", 0, (e, t) => e === h[t].descending ? h[t].ascending : h[t].descending, "L", 0, e => {
        let {
            defaultSource: t,
            query: r,
            showArchived: a,
            source: n
        } = e;
        return r.trim().length > 0 || a || n !== t
    }, "D", 0, e => e !== o.G.TextDocument, "_", 0, e => e !== o.G.TextDocument, "P", 0, R, "c", 0, (e, t) => e === s.f.TextDocument ? !0 === t : x.has(e), "e", 0, e => null != e && b.has(e), "$", 0, e => "All" === e, "o", 0, (e, t) => t || R(1 === e.length ? e[0] : void 0), "h", 0, (e, t) => null != e && !!I.has(e) && (!w.has(e) || !0 === t), "n", 0, e => p.some(t => t === e), "A", 0, e => null != e && S.has(e), "k", 0, e => "grid" === e || "list" === e, "i", 0, e => {
        var t, r, a, n, o, l, s, c, u, d, m, p;
        let f, h = null == (n = e.assetItem) ? void 0 : n.asset;
        if (null == h) return;
        let v = "number" == typeof h.assetId ? h.assetId : Number.parseInt(null != (t = h.assetId) ? t : "", 10);
        if (Number.isNaN(v)) return;
        let g = null == (o = h.displayName) ? void 0 : o.trim(),
            b = null == (c = h.creationContext) || null == (s = c.creator) || null == (l = s.name) ? void 0 : l.trim(),
            y = Number.parseInt(null != (r = h.revisionId) ? r : "", 10),
            I = null == (u = h.moderationResult) ? void 0 : u.moderationState;
        return {
            id: null != (a = e.path) ? a : v.toString(),
            assetId: v,
            assetType: (e => {
                if (null != e) return k[e.toString().toUpperCase()]
            })(h.assetType),
            created: D(h.createTime),
            creatorName: null == b || 0 === b.length ? void 0 : b,
            isPackage: (null == (d = e.assetItem) ? void 0 : d.isPackage) === !0,
            moderationState: I === i.N.Approved || I === i.N.Rejected || I === i.N.Reviewing ? I : void 0,
            name: null == g || 0 === g.length ? v.toString() : g,
            sources: (p = null == (m = e.assetItem) ? void 0 : m.sources, f = new Set, null == p || p.forEach(e => {
                Object.entries(e).forEach(e => {
                    let [t, r] = e;
                    if (null == r) return;
                    let a = T[t];
                    null != a && f.add(a)
                })
            }), [...f]),
            state: h.state === i.A.Active || h.state === i.A.Archived ? h.state : void 0,
            updated: D(h.updateTime),
            version: Number.isNaN(y) || y <= 0 ? void 0 : y,
            versionStatus: h.versionStatus === i.e.Draft || h.versionStatus === i.e.Published ? h.versionStatus : void 0
        }
    }, "b", 0, (e, t, r) => {
        let a = new Set(e.map(e => e.assetId));
        return [...e, ...[...t.values()].filter(e => null != e.assetType && (0 === r.length || r.includes(e.assetType)) && !a.has(e.assetId))]
    }])
}, 725509, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(79187),
        a = e.i(884213),
        n = e.i(401263),
        i = e.i(730530),
        o = e.i(881670);
    e.s(["f", 0, () => {
        let e = (0, r.A)(),
            {
                translate: l
            } = e,
            {
                tPendingTranslation: s
            } = (0, n.f)(e),
            c = (0, t.useCallback)((e, t, r, n) => {
                let i = s(e, t, r, n);
                return i.length > 0 ? i : (0, a.f)(e, n)
            }, [s]),
            u = (0, t.useCallback)(e => l("Label.AssetIDWithValue", {
                assetId: e.toString()
            }), [l]),
            d = (0, t.useCallback)(e => c("Clear {filterLabel}", "Accessible label for removing an active Development Items filter chip.", (0, i.Q)("Action.DevelopmentItems.ClearFilter", o.f.Creations), {
                filterLabel: e
            }), [c]),
            m = (0, t.useCallback)(e => c("Source: {source}", "Active filter chip describing the selected Development Items source.", (0, i.Q)("Label.DevelopmentItems.InventorySourceFilter", o.f.Creations), {
                source: e
            }), [c]),
            p = (0, t.useCallback)((e, t) => c("{query} in {assetType}", "Scoped-search suggestion that searches for a query within a Development Items asset type.", (0, i.Q)("Label.DevelopmentItems.SearchSuggestion", o.f.Creations), {
                assetType: t,
                query: e
            }), [c]),
            f = (0, t.useCallback)(e => c("v{version}", "Short label for the latest version number of a Development Items asset, such as v2.", (0, i.Q)("Label.DevelopmentItems.VersionNumber", o.f.Creations), {
                version: e.toString()
            }), [c]);
        return {
            actions: c("Actions", "Development Items table column and accessible label for item actions.", (0, i.Q)("Label.DevelopmentItems.Actions", o.f.Creations)),
            acquiredFromStore: l("Label.CreatorStore"),
            allAssetTypes: c("All types", "Asset type filter option that includes every Development Items asset type.", (0, i.Q)("Label.DevelopmentItems.AllAssetTypes", o.f.Creations)),
            allSources: c("Any", "Source filter option that includes every Development Items source.", (0, i.Q)("Label.DevelopmentItems.AllSources", o.f.Creations)),
            assetId: l("Label.AssetID"),
            assetIdWithValue: u,
            assetType: c("Asset type", "Accessible label for the Development Items asset type filter.", (0, i.Q)("Label.DevelopmentItems.AssetType", o.f.Creations)),
            breadcrumbs: c("Breadcrumbs", "Accessible label for the page path shown above the Development Items page.", (0, i.Q)("Label.DevelopmentItems.Breadcrumbs", o.f.Creations)),
            creator: c("Creator", "Development Items table column showing the user or group that created an asset.", (0, i.Q)("Label.DevelopmentItems.Creator", o.f.Creations)),
            dateCreated: c("Date created", "Development Items table column showing when an asset was created.", (0, i.Q)("Label.DevelopmentItems.DateCreated", o.f.Creations)),
            draft: c("Draft", "Muted label after a Development Items version number when that version is not published yet.", (0, i.Q)("Label.DevelopmentItems.Draft", o.f.Creations)),
            clearFilter: d,
            clearSearch: c("Clear search", "Accessible label and action for clearing the Development Items search query.", (0, i.Q)("Action.DevelopmentItems.ClearSearch", o.f.Creations)),
            filterBy: l("Label.FilterBy"),
            firstPage: c("First page", "Accessible label for the Development Items pagination first-page button.", (0, i.Q)("Action.DevelopmentItems.FirstPage", o.f.Creations)),
            grid: c("Grid", "Accessible label for the Development Items grid view.", (0, i.Q)("Label.DevelopmentItems.GridView", o.f.Creations)),
            inventorySource: c("Source", "Label for the Development Items source filter and table column.", (0, i.Q)("Label.DevelopmentItems.InventorySource", o.f.Creations)),
            inventorySourceFilter: m,
            lastPage: c("Last page", "Accessible label for the Development Items pagination last-page button.", (0, i.Q)("Action.DevelopmentItems.LastPage", o.f.Creations)),
            lastUpdated: l("Label.LastUpdated"),
            learnMore: l("Label.LearnMore"),
            list: c("List", "Accessible label for the Development Items list view.", (0, i.Q)("Label.DevelopmentItems.ListView", o.f.Creations)),
            loading: l("Label.Loading"),
            name: l("Label.Name"),
            nextPage: c("Next page", "Accessible label for the Development Items pagination next-page button.", (0, i.Q)("Action.DevelopmentItems.NextPage", o.f.Creations)),
            noArchivedItemsDescription: c("Items you archive will show up here.", "Guidance shown when the Development Items Archived folder is empty.", (0, i.Q)("Description.DevelopmentItems.NoArchivedItems", o.f.Creations)),
            noArchivedItems: c("No archived items", "Heading shown when the Development Items Archived folder is empty.", (0, i.Q)("Heading.DevelopmentItems.NoArchivedItems", o.f.Creations)),
            noDevelopmentItemsDescription: c("Upload assets to see them here.", "Guidance shown when the creator has no Development Items across all asset types.", (0, i.Q)("Description.DevelopmentItems.NoDevelopmentItems", o.f.Creations)),
            noDevelopmentItems: c("No development items yet", "Heading shown when the creator has no Development Items across all asset types.", (0, i.Q)("Heading.DevelopmentItems.NoDevelopmentItems", o.f.Creations)),
            noItemsDescription: c("Try another search or filter.", "Guidance shown when no Development Items match the current query and filters.", (0, i.Q)("Description.DevelopmentItems.NoItemsFound", o.f.Creations)),
            noItems: c("No items found", "Heading shown when no Development Items match the current query and filters.", (0, i.Q)("Heading.DevelopmentItems.NoItemsFound", o.f.Creations)),
            package: c("Package", "Accessible label for the package indicator on a Development Item thumbnail.", (0, i.Q)("Label.DevelopmentItems.Package", o.f.Creations)),
            previousPage: c("Previous page", "Accessible label for the Development Items pagination previous-page button.", (0, i.Q)("Action.DevelopmentItems.PreviousPage", o.f.Creations)),
            restrictedContent: c("Restricted content", "Title of the popover that explains the warning on a Development Items asset rejected by moderation.", (0, i.Q)("Heading.DevelopmentItems.RestrictedContent", o.f.Creations)),
            restrictedContentDescription: c("This asset is against Roblox Community Standards and can't be used. The author can request an appeal.", "Body of the popover that explains the warning on a Development Items asset rejected by moderation.", (0, i.Q)("Description.DevelopmentItems.RestrictedContent", o.f.Creations)),
            retry: l("Action.Retry"),
            rowsPerPage: l("Label.RowsPerPage"),
            search: l("Label.Search"),
            searchSuggestion: p,
            searchWithinAssetType: c("Search within asset type", "Accessible label for Development Items scoped-search suggestions.", (0, i.Q)("Label.DevelopmentItems.SearchWithinAssetType", o.f.Creations)),
            sortBestMatch: c("Sort by: Best match", "Development Items sort shown while a search query ranks results by relevance.", (0, i.Q)("Label.DevelopmentItems.SortByBestMatch", o.f.Creations)),
            sortBy: c("Sort by", "Accessible label for the Development Items sort selector.", (0, i.Q)("Label.DevelopmentItems.SortBy", o.f.Creations)),
            sortCreatedNewest: c("Sort by: Created (newest first)", "Development Items sort option listing the most recently created assets first.", (0, i.Q)("Label.DevelopmentItems.SortByCreatedNewest", o.f.Creations)),
            sortCreatedOldest: c("Sort by: Created (oldest first)", "Development Items sort option listing the earliest created assets first.", (0, i.Q)("Label.DevelopmentItems.SortByCreatedOldest", o.f.Creations)),
            sortUpdatedNewest: c("Sort by: Updated (newest first)", "Development Items sort option listing the most recently updated assets first.", (0, i.Q)("Label.DevelopmentItems.SortByUpdatedNewest", o.f.Creations)),
            sortUpdatedOldest: c("Sort by: Updated (oldest first)", "Development Items sort option listing the least recently updated assets first.", (0, i.Q)("Label.DevelopmentItems.SortByUpdatedOldest", o.f.Creations)),
            sharedWithMe: c("Shared with me", "Source filter option for Development Items shared with the current creator.", (0, i.Q)("Label.DevelopmentItems.SharedWithMe", o.f.Creations)),
            showHiddenBreadcrumbs: c("Show hidden pages", "Accessible label for the button that expands collapsed pages in the Development Items breadcrumbs.", (0, i.Q)("Action.DevelopmentItems.ShowHiddenBreadcrumbs", o.f.Creations)),
            unavailableDescription: c("Try again in a moment.", "Guidance shown when the Development Items inventory cannot be loaded.", (0, i.Q)("Description.DevelopmentItems.InventoryUnavailable", o.f.Creations)),
            unavailable: c("Inventory is unavailable", "Heading shown when the Development Items inventory cannot be loaded.", (0, i.Q)("Heading.DevelopmentItems.InventoryUnavailable", o.f.Creations)),
            viewSelector: c("Choose grid or list view", "Accessible label for the Development Items view selector.", (0, i.Q)("Label.DevelopmentItems.ViewSelector", o.f.Creations)),
            uploadedByMe: c("Uploaded", "Source filter option for Development Items uploaded by the current creator.", (0, i.Q)("Label.DevelopmentItems.UploadedByMe", o.f.Creations)),
            version: c("Version", "Development Items table column showing the latest version of an asset and whether it is a draft.", (0, i.Q)("Label.DevelopmentItems.Version", o.f.Creations)),
            versionNumber: f,
            violation: c("Violation", "Tooltip and accessible label for the warning on a Development Items asset rejected by moderation. Clicking it explains the rejection.", (0, i.Q)("Label.DevelopmentItems.Violation", o.f.Creations))
        }
    }])
}, 494601, e => {
    "use strict";
    let t = (0, e.i(67243).f)()({
        gridContainer: {
            "& > *": {
                marginTop: 24,
                marginBottom: 24
            }
        },
        createButtonContainer: {
            width: "100%",
            marginTop: 0
        },
        folderActionContainer: {
            width: "100%",
            marginTop: 0
        }
    });
    e.s(["f", 0, t])
}, 348558, e => {
    "use strict";
    var t = e.i(500758),
        r = e.i(9436);
    e.s(["f", 0, () => {
        let {
            ready: e,
            value: a
        } = (0, t.f)(r.p);
        if (e) return a
    }])
}, 215742, e => {
    "use strict";
    var t = e.i(207120),
        r = e.i(671376),
        a = e.i(877109),
        n = e.i(418162);
    let i = Object.values(t.e).reduce((e, t) => {
        let r = (0, n.n)(t);
        return void 0 !== r && (e[r] = t), e
    }, {});

    function o(e) {
        return i[e]
    }

    function l(e) {
        var t, r, n;
        let i = null != (t = e.assetTypeIds) ? t : [],
            l = null != (r = e.bundleTypeIds) ? r : [];
        return 1 === i.length && 0 === l.length ? (n = i[0], (0, a.$)(n)) : 1 === l.length && 0 === i.length ? o(l[0]) : void 0
    }

    function s(e) {
        let t = new Map,
            r = e => {
                e.forEach(e => {
                    var a;
                    if (e.id && !0 === e.isPublishable) {
                        let r = l(e);
                        r && t.set(e.id, r)
                    }(null == (a = e.children) ? void 0 : a.length) && r(e.children)
                })
            };
        return r(e), t
    }

    function c(e) {
        return Object.values(r.f).some(t => t === e)
    }

    function u(e) {
        return Object.values(t.e).some(t => t === e)
    }
    e.s(["u", 0, s, "f", 0, function(e, t) {
        let r = function e(t) {
            let r = [];
            return t.forEach(t => {
                var a;
                t.id && t.name && !0 === t.isPublishable && r.push({
                    id: t.id,
                    name: t.name
                }), (null == (a = t.children) ? void 0 : a.length) && r.push(...e(t.children))
            }), r
        }(e);
        if (void 0 === t) return r;
        let a = s(e);
        return r.filter(e => {
            let r = a.get(e.id);
            return void 0 !== r && t.has(r)
        })
    }, "L", 0, o, "T", 0, l, "p", 0, c, "H", 0, u, "k", 0, function(e, t) {
        let r = [];
        return null == e || e.forEach(e => {
            let t = e;
            "TshirtAccessory" === t && (t = "TShirtAccessory"), c(t) && r.push(t)
        }), null == t || t.forEach(e => {
            u(e) && r.push(e)
        }), r
    }])
}, 100226, e => {
    "use strict";
    var t = e.i(500758),
        r = e.i(239328);
    e.s(["f", 0, () => {
        let {
            ready: e,
            value: a
        } = (0, t.f)(r.Z);
        if (e) return a
    }])
}, 418564, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(629683),
        n = e.i(79187);
    let i = {
        info: "Info",
        warning: "Warning",
        error: "Error"
    };
    e.s(["f", 0, e => {
        let {
            alertTitle: o,
            alertDescription: l,
            severity: s,
            externalLink: c,
            linkLabel: u,
            allowCloseDialog: d,
            onDismiss: m
        } = e, {
            translate: p
        } = (0, n.A)(), [f, h] = (0, r.useState)(!0);
        if (!f) return null;
        let v = d ? {
            closeLabel: p("Action.Close"),
            onDismiss: () => {
                null == m || m(), h(!1)
            }
        } : {
            hasCloseAffordance: !1
        };
        return (0, t.jsx)(a.f, {
            severity: i[s],
            variant: "Feedback",
            className: "width-full",
            primaryActionLabel: u,
            primaryActionHref: c,
            ...v,
            children: (0, t.jsxs)("div", {
                className: "flex flex-col gap-xsmall",
                children: [o && (0, t.jsx)("span", {
                    className: "text-label-medium content-emphasis",
                    children: o
                }), (0, t.jsx)("span", {
                    className: "text-body-medium text-truncate-split content-default width-full",
                    children: l
                })]
            })
        })
    }])
}, 773595, e => {
    "use strict";
    var t = e.i(79187);
    let r = new Map([
            ["id-id", t.v.Indonesian],
            ["de-de", t.v.German],
            ["en-us", t.v.English],
            ["es-es", t.v.Spanish],
            ["fr-fr", t.v.French],
            ["it-it", t.v.Italian],
            ["pl-pl", t.v.Polish],
            ["pt-br", t.v.BrazilPortuguese],
            ["vi-vn", t.v.Vietnamese],
            ["tr-tr", t.v.Turkish],
            ["ar-001", t.v.Arabic],
            ["th-th", t.v.Thai],
            ["zh-cn", t.v.SimplifiedChinese],
            ["zh-tw", t.v.TraditionalChinese],
            ["ja-jp", t.v.Japanese],
            ["ko-kr", t.v.Korean]
        ]),
        a = [t.v.Indonesian, t.v.German, t.v.English, t.v.Spanish, t.v.French, t.v.Italian, t.v.Polish, t.v.BrazilPortuguese, t.v.Vietnamese, t.v.Turkish, t.v.Arabic, t.v.Thai, t.v.SimplifiedChinese, t.v.TraditionalChinese, t.v.Japanese, t.v.Korean];
    e.s(["D", 0, r, "W", 0, a])
}, 321211, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766);
    e.s(["f", 0, e => {
        let {
            className: a,
            onChange: n,
            onDragActiveHandler: i,
            onDragLeaveHandler: o,
            size: l,
            multiple: s,
            children: c,
            accept: u,
            ...d
        } = e, m = (0, r.useRef)(null), p = () => {
            m.current && m.current.click()
        }, f = e => {
            ((e instanceof Event ? e instanceof KeyboardEvent : e.nativeEvent && e.nativeEvent instanceof KeyboardEvent) ? ["Spacebar", " ", "Enter"].includes(e.key) : (console.info("The event passed in is not a keyboard event, are you using the handler in the wrong place?"), !1)) && (e.preventDefault(), p())
        }, h = c ? c(p, f, e => {
            e.preventDefault();
            let {
                dataTransfer: {
                    files: t
                }
            } = e;
            n && n(t)
        }, e => {
            e.preventDefault(), i && i()
        }, e => {
            e.preventDefault(), o && o()
        }) : null;
        return (0, t.jsxs)("div", {
            className: a,
            children: [h, (0, t.jsx)("input", {
                ...d,
                accept: u,
                multiple: s,
                ref: m,
                type: "file",
                size: l,
                onChange: e => {
                    let {
                        target: t
                    } = e;
                    n && n(t.files), m.current && (m.current.value = "")
                },
                style: {
                    display: "none"
                }
            })]
        })
    }], 321211)
}, 137785, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(79187),
        n = e.i(218701),
        i = e.i(47277),
        o = e.i(870999),
        l = e.i(67243),
        s = e.i(522612),
        c = e.i(446475),
        u = e.i(646555),
        d = e.i(442621),
        m = e.i(779767),
        p = e.i(17829),
        f = e.i(384586),
        h = e.i(562506),
        v = e.i(890246),
        g = e.i(805499);
    let b = {
            compact: 32,
            medium: 48,
            large: 64
        },
        y = {
            compact: 12,
            medium: 16,
            large: 20
        },
        I = {
            compact: 32,
            medium: 48,
            large: 64
        },
        w = {
            compact: 4,
            medium: 6,
            large: 8
        },
        S = (0, l.f)()((e, t) => {
            let {
                variant: r
            } = t;
            return {
                container: {
                    minWidth: 0,
                    maxWidth: "100%",
                    width: "fit-content"
                },
                avatarContainer: {
                    width: b[r],
                    height: b[r],
                    marginRight: y[r]
                },
                userBorderRadius: {
                    borderRadius: I[r]
                },
                nonUserBorderRadius: {
                    borderRadius: w[r]
                },
                thumbnailItemContainer: {
                    display: "flex",
                    alignItems: "center"
                },
                thumbnailBackground: {
                    background: e.palette.surface[200]
                },
                itemText: {
                    whiteSpace: "nowrap",
                    "& > *:not(:last-child)": {
                        paddingBottom: 4
                    }
                },
                mutedText: {
                    color: e.palette.content.muted
                },
                disabledThumbnail: {
                    filter: "grayscale(100%)"
                },
                textContainer: {
                    display: "block",
                    whiteSpace: "nowrap",
                    overflow: "hidden",
                    textOverflow: "ellipsis",
                    "& > *:not(:first-child)": {
                        display: "block",
                        whiteSpace: "nowrap",
                        overflow: "hidden",
                        textOverflow: "ellipsis"
                    }
                }
            }
        });
    e.s(["f", 0, e => {
        let l, {
                target: y,
                targetType: I,
                displayNameOverride: w,
                adornment: x,
                label: P,
                disabled: C,
                variant: k = "medium",
                disableLink: T = !1,
                obfuscate: A = !1,
                hideThumbnail: R = !1,
                hideSecondaryLabel: D = !1,
                textVariant: G = "primary",
                labelTooltip: E,
                secondaryLabelClassName: U
            } = e,
            {
                classes: {
                    container: M,
                    avatarContainer: L,
                    thumbnailItemContainer: q,
                    thumbnailBackground: F,
                    userBorderRadius: N,
                    nonUserBorderRadius: j,
                    itemText: V,
                    mutedText: O,
                    disabledThumbnail: B,
                    textContainer: H
                },
                cx: z
            } = S({
                variant: k
            }),
            {
                translate: _
            } = (0, a.A)(),
            K = (0, r.useMemo)(() => I === p.f.User ? n.V.avatarHeadshot : I === p.f.Group ? n.V.groupIcon : "Ugc" === I ? n.V.assetThumbnail : n.V.universeThumbnail, [I]),
            Q = (0, r.useMemo)(() => {
                if (!T && y.id && !A) {
                    if (I === p.f.User) return g.f.getUserUrl(y.id);
                    if (I === p.f.Group) return v.f.getGroupUrl(y.id);
                    if ("Experience" === I) {
                        let e = "rootPlaceId" in y ? y.rootPlaceId : void 0;
                        return e ? h.f.getGameDetailsUrl(e) : void 0
                    }
                    if ("Ugc" === I) return f.f.getCatalogUrl(y.id)
                }
            }, [T, y, A, I]);
        w ? l = w : I === p.f.User ? l = "displayName" in y ? y.displayName : void 0 : "Ugc" !== I && (l = "name" in y ? y.name : void 0);
        let W = !w && (I === p.f.User && !("displayName" in y && y.displayName) || "Ugc" === I),
            X = (0, r.useMemo)(() => {
                let e;
                return (0, t.jsxs)(o.f, {
                    container: !0,
                    direction: "row",
                    alignItems: "center",
                    wrap: "wrap",
                    children: [W ? (0, t.jsx)(u.f, {
                        animate: !0,
                        variant: "text",
                        width: 192,
                        height: 22
                    }) : (0, t.jsxs)(o.f, {
                        container: !0,
                        direction: "row",
                        alignItems: "center",
                        wrap: "wrap",
                        columnGap: 1,
                        children: [(0, t.jsx)(i.f, {
                            className: H,
                            variant: "secondary" === G ? "body1" : "compact" === k ? "captionHeader" : "large" === k ? "h2" : "h5",
                            color: C ? "disabled" : "inherit",
                            children: A ? _("Label.Other") : l
                        }), P && P.length > 0 && (0, t.jsx)(m.f, {
                            arrow: !0,
                            title: E,
                            placement: "right",
                            enterTouchDelay: 0,
                            leaveTouchDelay: 3e3,
                            children: (0, t.jsx)(d.f, {
                                color: "secondary",
                                label: P,
                                size: "small",
                                variant: "filled"
                            })
                        })]
                    }), !D && (0, t.jsxs)(t.Fragment, {
                        children: [I === p.f.User && (0, t.jsx)(t.Fragment, {
                            children: "name" in y && !y.name ? (0, t.jsx)(u.f, {
                                animate: !0,
                                variant: "text",
                                width: 192,
                                height: 20
                            }) : (0, t.jsx)(i.f, {
                                variant: "secondary" === G ? "body2" : "captionBody",
                                className: z(H, {
                                    [O]: void 0 === U && ("secondary" === G || "compact" === k)
                                }),
                                color: C ? "disabled" : "inherit",
                                children: (e = A ? _("Label.Other") : "@".concat("name" in y ? y.name : ""), U ? (0, t.jsx)("span", {
                                    className: U,
                                    children: e
                                }) : e)
                            })
                        }), (I === p.f.Group || "Experience" === I) && (0, t.jsx)(i.f, {
                            variant: "captionBody",
                            className: z(H, {
                                [O]: void 0 === U && ("secondary" === G || "compact" === k)
                            }),
                            color: C ? "disabled" : "inherit",
                            children: U ? (0, t.jsx)("span", {
                                className: U,
                                children: A ? _("Label.Other") : y.id
                            }) : A ? _("Label.Other") : y.id
                        })]
                    })]
                })
            }, [W, l, I, y, H, C, A, _, P, D, z, O, G, k, E, U]);
        return (0, t.jsx)(o.f, {
            container: !0,
            direction: "row",
            alignItems: "center",
            wrap: "nowrap",
            justifyContent: "space-between",
            className: M,
            children: (null == y ? void 0 : y.id) === void 0 ? (0, t.jsx)(u.f, {
                animate: !0,
                variant: "rectangular",
                width: "100%",
                height: b[k]
            }) : (0, t.jsxs)(t.Fragment, {
                children: [(0, t.jsxs)(o.f, {
                    container: !0,
                    wrap: "nowrap",
                    children: [!R && (0, t.jsx)(o.f, {
                        item: !0,
                        className: q,
                        children: (0, t.jsx)(s.f, {
                            variant: "rounded",
                            alt: "avatar",
                            className: z(L, {
                                [N]: I === p.f.User,
                                [j]: I !== p.f.User,
                                [B]: C
                            }),
                            children: (0, t.jsx)(n.x, {
                                targetId: y.id,
                                type: K,
                                imgClassName: F,
                                alt: "thumbnail",
                                returnPolicy: n.X.PlaceHolder,
                                includeBackground: !1
                            })
                        })
                    }), (0, t.jsx)(o.f, {
                        container: !0,
                        direction: "column",
                        className: M,
                        children: (0, t.jsx)(o.f, {
                            item: !0,
                            children: T || A ? X : (0, t.jsx)(c.f, {
                                href: Q,
                                className: V,
                                color: "inherit",
                                children: X
                            })
                        })
                    })]
                }), (0, t.jsx)("span", {
                    className: "[display:contents]",
                    children: x
                })]
            })
        })
    }])
}, 227700, e => {
    "use strict";
    var t = e.i(60373);
    e.s(["f", () => t.f])
}, 384586, e => {
    "use strict";
    var t = e.i(191685);
    e.s(["f", 0, t])
}, 562506, e => {
    "use strict";
    var t = e.i(191685);
    e.s(["f", 0, t])
}, 890246, e => {
    "use strict";
    var t = e.i(191685);
    e.s(["f", 0, t])
}, 805499, e => {
    "use strict";
    var t = e.i(191685);
    e.s(["f", 0, t])
}, 211388, e => {
    "use strict";
    var t = e.i(336964);
    let r = t.w.close;
    e.s(["r", 0, r, "G", 0, e => {
        if ("content" in e) t.w.open(e.content, e.options);
        else {
            var r;
            t.w.open({
                Component: e.component,
                props: null != (r = e.props) ? r : {}
            }, e.options)
        }
    }])
}, 83560, e => {
    "use strict";
    var t = e.i(209534);
    let r = t.f.enqueue;
    e.s(["c", 0, r, "J", 0, function() {
        return {
            enqueue: t.f.enqueue
        }
    }])
}, 125677, 20227, e => {
    "use strict";
    var t = e.i(643766);
    e.s(["f", 0, function(e, r) {
        let {
            page: a,
            rowsPerPage: n,
            hasNextPage: i,
            fetchNextPage: o,
            fetchLimit: l = n
        } = r, s = (0, t.useMemo)(() => {
            let t = a * n;
            return e.slice(t, t + n)
        }, [e, a, n]), c = (a + 1) * l >= e.length;
        return (0, t.useEffect)(() => {
            c && i && (null == o || o())
        }, [c, i, o]), {
            currentPage: s
        }
    }], 125677), e.s(["f", 0, function(e) {
        let {
            count: r,
            initialRowsPerPage: a = 50,
            resetKey: n
        } = e, [i, o] = (0, t.useState)(0), [l, s] = (0, t.useState)(a), [c, u] = (0, t.useState)(n);
        n !== c && (u(n), o(0));
        let d = Math.max(0, Math.ceil(r / l) - 1),
            m = Math.min(i, d);
        return {
            page: m,
            rowsPerPage: l,
            onPageChange: (0, t.useCallback)((e, t) => {
                o(Math.max(0, Math.min(t, d)))
            }, [d]),
            onRowsPerPageChange: (0, t.useCallback)(e => {
                s("number" == typeof e ? e : parseInt(e.target.value, 10)), o(0)
            }, [])
        }
    }], 20227)
}, 134817, e => {
    "use strict";
    var t = e.i(643766);
    e.s(["f", 0, function(e) {
        let {
            hasNextPage: r,
            fetchNextPage: a,
            disabled: n,
            intervalMs: i = 1e3
        } = e, o = (0, t.useRef)(a);
        o.current = a, (0, t.useEffect)(() => {
            if (!r || n) return;
            o.current();
            let e = setInterval(() => {
                o.current()
            }, i);
            return () => clearInterval(e)
        }, [r, n, i])
    }])
}, 85057, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(602635),
        a = e.i(79187),
        n = e.i(47277),
        i = e.i(870999),
        o = e.i(67243),
        l = e.i(563947);
    let s = (0, o.f)()(e => ({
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
                borderColor: e.palette.components.divider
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
        c = e => {
            var a;
            let {
                item: n,
                isTopLevel: i = !1
            } = e;
            return (0, t.jsx)(r.q, {
                label: n.label,
                nodeId: n.key,
                href: n.href,
                adornment: n.adornment,
                variant: i ? "smallLabel2" : "smallLabel1",
                onClick: n.onClick,
                children: null == (a = n.subItems) ? void 0 : a.map(e => (0, t.jsx)(c, {
                    item: e
                }, e.key))
            })
        };
    e.s(["f", 0, e => {
        let {
            header: o,
            items: u,
            icon: d,
            activeKey: m,
            defaultExpanded: p,
            headerAction: f
        } = e, {
            classes: h
        } = s(), {
            ready: v
        } = (0, a.A)();
        return v ? (0, t.jsxs)(i.f, {
            classes: {
                root: h.container
            },
            children: [o && (0, t.jsxs)(t.Fragment, {
                children: [(0, t.jsxs)(i.f, {
                    classes: {
                        root: h.headerContainer
                    },
                    children: [d && (0, t.jsx)(i.f, {
                        classes: {
                            root: h.icon
                        },
                        children: d
                    }), (0, t.jsx)(n.f, {
                        variant: "largeLabel2",
                        classes: {
                            root: h.header
                        },
                        children: (0, t.jsx)("span", {
                            className: h.headerText,
                            children: o
                        })
                    }), f && (0, t.jsx)(i.f, {
                        classes: {
                            root: h.headerAction
                        },
                        children: f
                    })]
                }), (0, t.jsx)(l.f, {
                    classes: {
                        root: h.divider
                    }
                })]
            }), u.length > 0 && (0, t.jsx)(r.K, {
                selected: m,
                defaultExpanded: p,
                children: u.map(e => (0, t.jsx)(c, {
                    item: e,
                    isTopLevel: !0
                }, e.key))
            })]
        }) : null
    }])
}, 917852, e => {
    "use strict";
    e.s(["W", 0, "https://".concat("roblox.com", "/my/account?ageVerification#!/info"), "Y", 0, "https://".concat("roblox.com", "/my/account?idVerification#!/info"), "$", 0, "https://".concat("roblox.com", "/my/account?addParent#!/parental-controls"), "l", 0, "https://".concat("roblox.com", "/my/account#!/info"), "j", 0, "https://".concat("roblox.com", "/my/account#!/security")])
}, 576069, e => {
    "use strict";
    var t = e.i(910272),
        r = e.i(814975),
        a = e.i(605050);
    let n = ["creatorEligibility"];
    e.s(["r", 0, n, "C", 0, function() {
        let {
            overrideUserId: e,
            isReady: i = !0,
            refetchInterval: o = !1
        } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, {
            user: l
        } = (0, r.f)(), s = null == l ? void 0 : l.id, c = null != e ? e : s;
        return (0, t.f)({
            queryKey: [...n, null != c ? c : null],
            queryFn: async () => a.f.coreContentGetCreatorEligibility({
                userId: c
            }),
            enabled: i && !!c,
            refetchInterval: o,
            refetchIntervalInBackground: !0
        })
    }])
}, 868505, e => {
    "use strict";
    var t = e.i(910272),
        r = e.i(814975),
        a = e.i(605050);
    e.s(["f", 0, function() {
        let {
            overrideUserId: e,
            isReady: n = !0
        } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, {
            user: i
        } = (0, r.f)(), o = null == i ? void 0 : i.id, l = null != e ? e : o;
        return (0, t.f)({
            queryKey: ["publishPermissions", null != l ? l : null],
            queryFn: async () => a.f.coreContentGetCreatorPublishPermissions({
                userId: l
            }),
            enabled: n && !!l
        })
    }])
}, 561098, e => {
    "use strict";
    var t = e.i(396875),
        r = e.i(917852);
    let a = {
            [t.T.Private]: "Label.TierStarter",
            [t.T.Trusted]: "Label.TierCommunity",
            [t.T.Everyone]: "Label.TierProfessional"
        },
        n = {
            [t.T.Private]: "Description.TierStarter",
            [t.T.Trusted]: "Description.TierCommunity",
            [t.T.Everyone]: "Description.TierProfessional"
        },
        i = {
            [t.T.Private]: "Label.TierVietnamLocal",
            [t.T.Trusted]: "Label.TierWorldwideTrusted",
            [t.T.Everyone]: "Label.TierWorldwideAllAges"
        },
        o = {
            [t.T.Private]: "Description.TierContentMaturity",
            [t.T.Trusted]: "Description.TierContentMaturity",
            [t.T.Everyone]: "Description.TierContentMaturity"
        },
        l = {
            [t.T.Trusted]: "Message.ApprovedForTrustedFriends",
            [t.T.Everyone]: "Message.ApprovedForAllAges"
        },
        s = e => e === t.T.Private || e === t.T.Trusted || e === t.T.Everyone;
    e.s(["l", 0, (e, t) => e.tierRequirements.some(e => e.tier === t && e.isRequired), "D", 0, e => {
        let c = "VN" === e.countryCode,
            u = new Set(e.notices.map(e => e.key)),
            d = u.has(t.V.CurrentTierAllowlisted),
            m = e.requirements.flatMap(a => {
                let n = ((e, a, n) => {
                    if ("VN" === n) {
                        if (e === t._.PhoneVerified) return {
                            labelKey: "Label.PhoneVerification",
                            descriptionKey: "Description.PhoneVerification",
                            actionUrl: r.l
                        };
                        if (e === t._.IdVerified) return {
                            labelKey: "Label.IdVerification",
                            descriptionKey: "Description.IdVerificationGovtIdOrParental",
                            actionUrl: r.Y
                        }
                    }
                    return e === t._.ModerationStatusOk ? {
                        labelKey: "Label.AccountInGoodStanding",
                        descriptionKey: "Description.AccountInGoodStanding"
                    } : e === t._.IdVerified ? a === t.D.Under13 ? {
                        labelKey: "Label.U13IdVerification",
                        descriptionKey: "Description.U13IdVerification",
                        actionUrl: r.$
                    } : a === t.D.Between13And18 ? {
                        labelKey: "Label.IdVerification",
                        descriptionKey: "Description.B13To18IdVerification"
                    } : {
                        labelKey: "Label.IdVerification",
                        descriptionKey: "Description.IdVerification",
                        actionUrl: r.Y
                    } : e === t._.AgeEstimationVerified ? {
                        labelKey: "Label.AgeCheck",
                        descriptionKey: "Description.AgeCheck",
                        actionUrl: r.W
                    } : e === t._.Has2SvEnabled ? {
                        labelKey: "Label.TwoStepVerification",
                        descriptionKey: "Description.TwoStepVerification",
                        actionUrl: r.j
                    } : void 0
                })(a.id, e.ageBracket, e.countryCode);
                return n ? [{
                    ...a,
                    labelKey: n.labelKey,
                    descriptionKey: n.descriptionKey,
                    actionUrl: n.actionUrl
                }] : []
            });
        return {
            currentTier: e.currentTier,
            ageBracket: e.ageBracket,
            tierOrder: e.tierOrder.filter(s),
            tierLabelKeys: c ? i : a,
            tierDescriptionKeys: c ? o : n,
            requirements: m,
            approvalBannerKey: d ? l[e.currentTier] : void 0,
            showPlusEligibilityBanner: u.has(t.V.PlusEligibility),
            showParentLinkExpirationBanner: u.has(t.V.ParentLinkExpiration),
            noticeKeys: u
        }
    }], 561098)
}, 57798, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(396875),
        n = e.i(629683),
        i = e.i(79187),
        o = e.i(533414),
        l = e.i(814975),
        s = e.i(881670),
        c = e.i(868505),
        u = e.i(561098);
    let d = e => e === a.V.PlusGrantEndingSoon || e === a.V.PlusGrantGracePeriod || e === a.V.PlusGrantExpired,
        m = e => {
            let {
                phase: r,
                onDismiss: o
            } = e, {
                translateWithNamespace: l
            } = (0, i.A)(), c = {
                [a.V.PlusGrantEndingSoon]: l(s.f.Home, "Description.PlusGrantLapseEnds"),
                [a.V.PlusGrantGracePeriod]: l(s.f.Home, "Description.PlusGrantLapseGrace"),
                [a.V.PlusGrantExpired]: l(s.f.Home, "Description.PlusGrantLapseEnded")
            } [r];
            return (0, t.jsx)(n.f, {
                variant: "Feedback",
                severity: r === a.V.PlusGrantExpired ? "Warning" : "Info",
                primaryActionLabel: l(s.f.Home, "Action.GetPlus"),
                primaryActionHref: r === a.V.PlusGrantEndingSoon ? "https://devforum.roblox.com/t/introducing-roblox-plus/4567894" : "https://".concat("roblox.com", "/plus"),
                closeLabel: l(s.f.Creations, "Action.Dismiss"),
                onDismiss: o,
                children: (0, t.jsx)("span", {
                    children: c
                })
            })
        },
        p = e => {
            var a;
            let {
                phase: n
            } = e, {
                user: i
            } = (0, l.f)(), [s, c] = (0, o.j)("plusGrantLapseBanner.".concat(n, ".").concat(null != (a = null == i ? void 0 : i.id) ? a : "anonymous"), !1), u = (0, r.useCallback)(() => c(!0), [c]);
            return s ? null : (0, t.jsx)("div", {
                className: "margin-bottom-[var(--gap-large)]",
                children: (0, t.jsx)(m, {
                    phase: n,
                    onDismiss: u
                })
            })
        },
        f = (0, i.K)(() => {
            let {
                data: e,
                isPending: r,
                isError: a
            } = (0, c.f)();
            if (r || a || !e) return null;
            let {
                noticeKeys: n
            } = (0, u.D)(e), i = [...n].find(d);
            return i ? (0, t.jsx)(p, {
                phase: i
            }, i) : null
        }, [s.f.Home, s.f.Creations]);
    e.s(["f", 0, f])
}, 845592, 448005, e => {
    "use strict";
    var t, r = e.i(785517),
        a = e.i(643766),
        n = e.i(445550),
        i = ((t = {}).FrontendFlagEnableModelPricingTransition = "PublicFrontendEMPT", t.FrontendFlagEnableSocialLinkCustomTitles = "PublicFrontendSLCT", t.FrontendFlagEnableAudioWavUpload = "PublicFrontendAWU", t.FrontendFlagEnableAudioFlacUpload = "PublicFrontendAFU", t.FrontendFlagEnableCreatorInsightsPage = "PublicFrontendCIP", t.FrontendFlagEnableTryAssetSocialLink = "PublicFrontendETIR", t.FrontendFlagEnableTryAssetDefaultExperience = "PublicFrontendETADE", t.FrontendFlagEnablePaidModelDependenciesModal = "PublicFrontendPMDM", t.FrontendFlagTaxonomyExperiment = "PublicFrontendTE", t.FrontendFlagUniverseBansManagerLabelUpdate = "PublicFrontendUBMLU", t.FrontendFlagEnableHiddenFromSearchVisibilityAlert = "PublicFrontendHFS", t);
    let o = Object.values(i),
        l = e => {
            let t = {};
            for (let r of o) t[r] = e(r);
            if (!o.every(e => Object.hasOwn(t, e))) throw Error("Failed to build frontend flags.");
            return t
        },
        s = l(() => !1);
    e.s(["o", 0, s, "m", 0, o, "Q", () => i, "Z", 0, l], 448005);
    let c = (0, a.createContext)(null);
    e.s(["U", 0, e => {
        let {
            children: t
        } = e, [i, u] = (0, a.useState)(s), [d, m] = (0, a.useState)(!1), p = (0, a.useCallback)(async e => {
            try {
                let t = await n.U.getFrontendFlagsValues(e),
                    r = l(e => {
                        var r, a;
                        return null != (r = null == t || null == (a = t.data) ? void 0 : a[e]) && r
                    });
                u(r)
            } catch (e) {}
        }, []);
        (0, a.useEffect)(() => {
            let e = !0,
                t = {
                    flags: [...o]
                };
            return m(!0), (async () => {
                await p(t), e && m(!1)
            })(), () => {
                e = !1
            }
        }, [p]);
        let f = (0, a.useMemo)(() => ({
            frontendFlags: i,
            getFrontendFlags: p,
            loadingFrontendFlags: d
        }), [i, p, d]);
        return (0, r.jsx)(c.Provider, {
            value: f,
            children: t
        })
    }, "L", 0, function() {
        let e = (0, a.useContext)(c);
        if (null === e) throw Error("useToolboxServiceApiProvider must be used within a ToolboxServiceApiProvider");
        return e
    }], 845592)
}, 796266, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(341260),
        a = e.i(745873);
    let n = e => {
        let t = Array.isArray(e) ? e[0] : e;
        if (!t) return null;
        let r = Number(t);
        return Number.isInteger(r) && r > 0 ? r : null
    };
    e.s(["f", 0, function() {
        let e = (0, r.useRouter)(),
            {
                groups: i,
                isFetched: o,
                currentGroup: l,
                setCurrentGroup: s
            } = (0, a._)(),
            c = (0, t.useRef)(!1),
            u = (0, t.useRef)(!1),
            d = (0, t.useMemo)(() => {
                let t;
                if (!e.isReady) return null;
                let r = n(e.query.groupId),
                    a = (Array.isArray(t = e.query.context) ? t[0] : t) === "personal" || null !== n(e.query.userId);
                return null !== r && a ? null : a ? {
                    kind: "user"
                } : null !== r ? {
                    kind: "group",
                    id: r
                } : null
            }, [e.isReady, e.query.groupId, e.query.userId, e.query.context]),
            m = (null == d ? void 0 : d.kind) === "group" && (null != i ? i : []).some(e => {
                let {
                    id: t
                } = e;
                return t === d.id
            });
        (0, t.useEffect)(() => {
            !c.current && null !== d && o && (c.current = !0, "user" === d.kind ? s(null) : m && (null == l ? void 0 : l.id) !== d.id && s(d.id))
        }, [d, o, m, l, s]);
        let p = !e.isReady;
        p || null === d || (p = "group" === d.kind ? !o || m && (null == l ? void 0 : l.id) !== d.id : !o || null !== l);
        let [f, h] = (0, t.useState)(!1);
        p || null === d || f || h(!0);
        let v = p && !f;
        return (0, t.useEffect)(() => {
            if (u.current || !e.isReady || v || void 0 === e.query.groupId && void 0 === e.query.userId) return;
            u.current = !0;
            let t = {
                ...e.query
            };
            delete t.groupId, delete t.userId, e.replace({
                query: t
            }, void 0, {
                shallow: !0
            })
        }, [e, v]), {
            isResolving: v
        }
    }])
}]);

//# debugId=19da666e-f99d-170f-78b8-f23a4476e9b9
//# sourceMappingURL=2l9hznmxx5tfc.js.map