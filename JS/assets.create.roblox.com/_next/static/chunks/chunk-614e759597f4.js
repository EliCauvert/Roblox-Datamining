;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "af04afdb-9f41-3265-80d1-32d418e5fbbb")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 69181, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(950020),
        a = e.i(120297),
        n = e.i(859726),
        i = e.i(517952),
        l = e.i(179510),
        s = e.i(842769),
        o = e.i(546633),
        u = e.i(785517),
        c = "Switch",
        [d, m] = (0, n.c)(c),
        [p, f] = d(c),
        h = t.forwardRef((e, n) => {
            let {
                __scopeSwitch: l,
                name: s,
                checked: d,
                defaultChecked: m,
                required: f,
                disabled: h,
                value: v = "on",
                onCheckedChange: g,
                form: y,
                ...w
            } = e, [P, S] = t.useState(null), x = (0, a.j)(n, e => S(e)), k = t.useRef(!1), C = !P || y || !!P.closest("form"), [T, A] = (0, i.f)({
                prop: d,
                defaultProp: null != m && m,
                onChange: g,
                caller: c
            });
            return (0, u.jsxs)(p, {
                scope: l,
                checked: T,
                disabled: h,
                children: [(0, u.jsx)(o.f.button, {
                    type: "button",
                    role: "switch",
                    "aria-checked": T,
                    "aria-required": f,
                    "data-state": b(T),
                    "data-disabled": h ? "" : void 0,
                    disabled: h,
                    value: v,
                    ...w,
                    ref: x,
                    onClick: (0, r.f)(e.onClick, e => {
                        A(e => !e), C && (k.current = e.isPropagationStopped(), k.current || e.stopPropagation())
                    })
                }), C && (0, u.jsx)(I, {
                    control: P,
                    bubbles: !k.current,
                    name: s,
                    value: v,
                    checked: T,
                    required: f,
                    disabled: h,
                    form: y,
                    style: {
                        transform: "translateX(-100%)"
                    }
                })]
            })
        });
    h.displayName = c;
    var v = "SwitchThumb",
        g = t.forwardRef((e, t) => {
            let {
                __scopeSwitch: r,
                ...a
            } = e, n = f(v, r);
            return (0, u.jsx)(o.f.span, {
                "data-state": b(n.checked),
                "data-disabled": n.disabled ? "" : void 0,
                ...a,
                ref: t
            })
        });
    g.displayName = v;
    var I = t.forwardRef((e, r) => {
        let {
            __scopeSwitch: n,
            control: i,
            checked: o,
            bubbles: c = !0,
            ...d
        } = e, m = t.useRef(null), p = (0, a.j)(m, r), f = (0, l.f)(o), h = (0, s.f)(i);
        return t.useEffect(() => {
            let e = m.current;
            if (!e) return;
            let t = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set;
            if (f !== o && t) {
                let r = new Event("click", {
                    bubbles: c
                });
                t.call(e, o), e.dispatchEvent(r)
            }
        }, [f, o, c]), (0, u.jsx)("input", {
            type: "checkbox",
            "aria-hidden": !0,
            defaultChecked: o,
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

    function b(e) {
        return e ? "checked" : "unchecked"
    }
    I.displayName = "SwitchBubbleInput", e.s(["F", 0, h, "w", 0, g])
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
    let l = e => {
            let {
                type: t,
                sideSheetSide: r = "right",
                isSideSheetFlush: l = !1,
                centerSheetSize: s = "Medium",
                children: o,
                overlayClassName: u,
                contentClassName: c,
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
                "data-flush": "sideSheet" === t ? l : void 0,
                "data-size": "centerSheet" === t ? s : void 0,
                className: (0, a.U)("fui-base-sheet-overlay", "foundation-web-portal-zindex fixed inset-[0] flex", u)
            }, n.default.createElement(i.c, {
                "data-testid": "fui-base-sheet-content",
                className: (0, a.U)("fui-base-sheet-content relative bg-surface-100 stroke-muted stroke-standard shadow-transient-high", "flex flex-col clip", c),
                onOpenAutoFocus: d,
                onCloseAutoFocus: m,
                onPointerDownOutside: p,
                onEscapeKeyDown: f,
                onInteractOutside: h
            }, o)))
        },
        s = e => {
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
    var o = e.i(29506),
        u = e.i(225419);
    let c = (0, n.createContext)(null),
        d = () => {
            let e = (0, n.useContext)(c);
            if (!e) throw Error("Sheet components must be used within a Sheet");
            return e
        },
        m = "padding-x-xlarge",
        p = (0, n.forwardRef)((e, t) => {
            let {
                children: r,
                className: i,
                hasPaddingX: l = !0,
                ...s
            } = e, {
                type: o
            } = d();
            return n.default.createElement("div", {
                ref: t,
                className: (0, a.U)("scroll-y", l && m, "sideSheet" === o ? "grow-1" : "", i),
                ...s
            }, r)
        });
    p.displayName = "SheetBody", e.s(["$", 0, e => {
        let {
            children: t,
            className: i,
            ...l
        } = e;
        return n.default.createElement(n.default.Fragment, null, n.default.createElement(r.f, null), n.default.createElement("div", {
            className: (0, a.U)(m, "margin-y-small shrink-0", i),
            ...l
        }, t))
    }, "O", 0, p, "U", 0, e => {
        let t, {
                children: r,
                centerSheetSize: i = "Medium",
                largeScreenVariant: u = "center",
                closeLabel: d,
                className: m,
                mobilePortraitClassName: p,
                mobileLandscapeClassName: f,
                largeScreenClassName: h,
                onOpenAutoFocus: v,
                onCloseAutoFocus: g,
                onPointerDownOutside: I,
                onEscapeKeyDown: b,
                onInteractOutside: y
            } = e,
            w = (0, o.f)("(orientation: portrait) and (max-width: 600px)"),
            P = (0, o.f)("(orientation: landscape) and (max-height: 600px)");
        t = w ? "bottomSheet" : P || "side" === u ? "sideSheet" : "centerSheet";
        let S = (0, n.useMemo)(() => ({
                centerSheetSize: i,
                largeScreenVariant: u,
                closeLabel: d,
                isPortraitMobile: w,
                isLandscapeMobile: P,
                type: t
            }), [i, u, d, w, P, t]),
            x = (0, a.U)(m, w && p, P && f, !w && !P && h);
        return n.default.createElement(c.Provider, {
            value: S
        }, n.default.createElement(l, {
            type: t,
            sideSheetSide: "right",
            isSideSheetFlush: P,
            centerSheetSize: i,
            contentClassName: x,
            onOpenAutoFocus: null != v ? v : s,
            onCloseAutoFocus: g,
            onPointerDownOutside: I,
            onEscapeKeyDown: b,
            onInteractOutside: y
        }, r))
    }, "c", 0, e => n.default.createElement(i.u, {
        asChild: !0,
        ...e
    }), "q", 0, e => {
        let {
            open: t,
            onOpenChange: r,
            defaultOpen: a,
            children: l
        } = e;
        return n.default.createElement(i.F, {
            open: t,
            onOpenChange: r,
            defaultOpen: a,
            modal: !0
        }, l)
    }, "L", 0, e => {
        let {
            className: r,
            children: l,
            navigation: s,
            utilities: o,
            visuallyHideTitleText: c
        } = e, {
            closeLabel: m
        } = d(), p = n.default.createElement(i.Z, {
            className: "text-heading-small margin-none"
        }, l);
        return n.default.createElement("div", {
            className: (0, a.U)(r, s ? "padding-left-medium" : "padding-left-xlarge", "padding-right-small padding-y-small", "flex items-center justify-between")
        }, n.default.createElement("div", {
            className: (0, a.U)("flex items-center", s && "gap-xsmall")
        }, s, c ? n.default.createElement(u.f, null, p) : p), n.default.createElement("div", {
            className: (0, a.U)("flex items-center", o && "gap-xxsmall")
        }, o, n.default.createElement("div", {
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
    let l = {
            XSmall: "padding-x-small",
            Small: "padding-x-medium",
            Medium: "padding-x-medium",
            Large: "padding-x-medium"
        },
        s = {
            XSmall: "padding-y-small",
            Small: "padding-y-small",
            Medium: "padding-y-small",
            Large: "padding-y-small"
        },
        o = {
            XSmall: "text-title-small",
            Small: "text-title-small",
            Medium: "text-title-medium",
            Large: "text-title-large"
        },
        u = {
            XSmall: ["text-body-small", "placeholder:text-body-small"],
            Small: ["text-body-small", "placeholder:text-body-small"],
            Medium: ["text-body-medium", "placeholder:text-body-medium"],
            Large: ["text-body-large", "placeholder:text-body-large"]
        },
        c = i.default.forwardRef((e, c) => {
            let {
                size: d,
                variant: m = "Standard",
                label: p,
                value: f,
                defaultValue: h,
                isDisabled: v,
                hasError: g,
                helperText: I,
                className: b,
                style: y,
                textareaClassName: w,
                textareaStyle: P,
                id: S,
                ...x
            } = e, k = (0, r.f)(), C = S || k, T = "".concat(C, "-description"), A = null != d ? d : "Large";
            return i.default.createElement("div", {
                className: (0, n.U)("flex fill flex-col width-full gap-small", {
                    [t.f]: v
                }, b),
                style: y
            }, p && i.default.createElement("label", {
                htmlFor: C,
                className: (0, n.U)(o[A], "content-emphasis")
            }, p), i.default.createElement("textarea", {
                ref: c,
                id: C,
                "data-testid": "text-area-container",
                style: P,
                className: (0, n.U)("foundation-web-text-area foundation-web-input outline-none", "radius-medium content-emphasis placeholder:content-muted", a.L[m], a.U[m], g ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", u[A], l[A], s[A], w),
                value: f,
                defaultValue: null == f ? h : void 0,
                disabled: v,
                "aria-describedby": I ? T : void 0,
                ...x
            }), I && i.default.createElement("span", {
                id: T,
                className: (0, n.U)("text-caption-small", {
                    "content-system-alert": g,
                    "content-default": !g
                })
            }, I))
        });
    c.displayName = "TextArea", e.s(["f", 0, c])
}, 849641, e => {
    "use strict";
    var t = e.i(515961),
        r = e.i(699576),
        a = e.i(600937),
        n = e.i(511532),
        i = e.i(335020),
        l = e.i(643766),
        s = e.i(69181);
    let o = {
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
        u = l.default.forwardRef((e, u) => {
            var c, d, m, p;
            let {
                label: f,
                "aria-label": h,
                "aria-labelledby": v,
                className: g,
                isChecked: I,
                isDisabled: b,
                size: y,
                hint: w,
                placement: P,
                onCheckedChange: S,
                value: x,
                id: k,
                "aria-describedby": C,
                ...T
            } = e, A = (0, l.useContext)(n.U), D = (0, a.f)(), R = "".concat(null != k ? k : D, "Label"), G = A && f && w ? "".concat(R, "Hint") : void 0, U = null != (c = null != (d = null == A ? void 0 : A.size) ? d : y) ? c : "Medium", E = null != (m = null != (p = null == A ? void 0 : A.placement) ? p : P) ? m : "Start", q = b || (null == A ? void 0 : A.isDisabled);
            if (A && "string" != typeof x) throw Error("Each Toggle in a ToggleGroup requires a unique string value.");
            let M = A ? A.value === x : I,
                {
                    toggleWidth: L,
                    toggleHeight: N,
                    thumbSize: F,
                    textSize: j,
                    textPadding: O
                } = o[U];
            return l.default.createElement("label", {
                className: (0, i.U)("foundation-web-toggle flex items-start gap-medium", {
                    [r.f]: q,
                    "cursor-pointer": !q,
                    "flex-row": "Start" === E,
                    "flex-row-reverse": "End" === E
                }, g)
            }, l.default.createElement(s.F, {
                "data-slot": "toggle",
                ...T,
                ref: u,
                id: k,
                value: x,
                className: (0, i.U)(t.Y, !q && "cursor-pointer", "grow-0 shrink-0 basis-auto flex items-center padding-xxsmall stroke-none radius-circle transition-colors", L, N, "group/toggle", "data-[state=unchecked]:bg-action-standard", "data-[state=checked]:bg-system-contrast"),
                disabled: q,
                checked: M,
                onCheckedChange: e => {
                    if (A) {
                        if (!e) return;
                        A.onValueChange(x)
                    }
                    null == S || S(e)
                },
                "aria-label": h,
                "aria-labelledby": null != v ? v : A && f && !h ? R : void 0,
                "aria-describedby": [C, G].filter(Boolean).join(" ") || void 0
            }, l.default.createElement(t.v, null), l.default.createElement("span", {
                className: (0, i.U)("motion-safe:transition-[flex-grow] ease-standard-out duration-300", "group-data-[state=unchecked]/toggle:size-0", "group-data-[state=checked]/toggle:fill")
            }), l.default.createElement(s.w, {
                className: (0, i.U)("transition-colors radius-circle flex justify-center items-center", F, "data-[state=unchecked]:bg-[var(--color-content-emphasis)]", "data-[state=checked]:bg-[var(--inverse-content-emphasis)]")
            }, l.default.createElement("span", {
                className: (0, i.U)("icon icon-filled-check transition-opacity", F, "group-data-[state=unchecked]/toggle:opacity-[0]", "group-data-[state=checked]/toggle:opacity-[1] group-data-[state=checked]/toggle:[transition-delay:50ms]")
            })), l.default.createElement("span", {
                className: (0, i.U)("motion-safe:transition-[flex-grow] ease-standard-out duration-300", "group-data-[state=unchecked]/toggle:fill", "group-data-[state=checked]/toggle:size-0")
            })), f ? l.default.createElement("div", {
                className: (0, i.U)("flex flex-col fill", j)
            }, l.default.createElement("span", {
                id: A ? R : void 0,
                className: (0, i.U)("content-emphasis", O)
            }, f), w && l.default.createElement("span", {
                id: G,
                className: "content-default"
            }, w)) : null)
        });
    u.displayName = "Toggle", e.s(["f", 0, u])
}, 203450, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(441879),
        n = e.i(79187),
        i = e.i(814975),
        l = e.i(156071),
        s = e.i(881670),
        o = e.i(745873),
        u = e.i(338653);
    let c = (0, r.createContext)({
        isAffiliateProgramLoading: !1,
        requiresActionToJoinProgram: void 0,
        compliantWithAllUserRequirements: void 0,
        creatorMetadata: void 0,
        isCurrentUserGroupOwner: void 0,
        isGroupEligible: void 0
    });
    c.displayName = "AffiliateProgram";
    let d = (0, n.K)(e => {
        let {
            children: n
        } = e, {
            user: s
        } = (0, i.f)(), d = (0, o.W)(), [m, p] = (0, r.useState)(void 0), [f, h] = (0, r.useState)(), [v, g] = (0, r.useState)(), [I, b] = (0, r.useState)(), [y, w] = (0, r.useState)(), P = (0, r.useMemo)(() => {
            var e;
            return (null != (e = null == d ? void 0 : d.id) ? e : 0) !== 0
        }, [d]), [S, x] = (0, r.useState)(void 0), k = void 0 === m || void 0 === f || void 0 === v && P, C = (0, r.useCallback)(async () => {
            try {
                if (P && (null == d ? void 0 : d.id)) {
                    let e = await (0, u.R)(d.id);
                    p(e);
                    return
                }
                if (!P && (null == s ? void 0 : s.id)) {
                    let e = await (0, u.e)();
                    p(e);
                    return
                }
            } catch (e) {
                return
            }
            p(null)
        }, [null == d ? void 0 : d.id, P, null == s ? void 0 : s.id]), T = (0, r.useCallback)(async () => {
            if (P && S || !P) try {
                let e = await (0, u.L)();
                h(e.requirements);
                return
            } catch (e) {
                return
            }
            h(null)
        }, [S, P]), A = (0, r.useCallback)(async () => {
            if (P && (null == d ? void 0 : d.id)) try {
                let e = await (0, u.Y)(d.id);
                g(e.isEligible)
            } catch (e) {
                g(!1)
            }
        }, [d, P]);
        (0, r.useEffect)(() => {
            k ? w(void 0) : P && !S ? w(!1) : w(!1 === I)
        }, [P, S, I, k]), (0, r.useEffect)(() => {
            (async () => {
                if (P && (null == d ? void 0 : d.id)) {
                    var e;
                    return null == (e = (await l.U.getGroupInfo(d.id)).owner) ? void 0 : e.userId
                }
            })().then(e => {
                e && s && x(e === s.id)
            })
        }, [null == d ? void 0 : d.id, P, s]), (0, r.useEffect)(() => {
            k || !f || P && !S ? b(void 0) : b((null == f ? void 0 : f.length) === 0 || (null == f ? void 0 : f.length) === 1 && f[0] === a.q.Payable)
        }, [S, P, k, f]), (0, r.useEffect)(() => {
            C()
        }, [C]), (0, r.useEffect)(() => {
            T()
        }, [T]), (0, r.useEffect)(() => {
            A()
        }, [A]);
        let D = (0, r.useMemo)(() => ({
            isAffiliateProgramLoading: k,
            requiresActionToJoinProgram: y,
            compliantWithAllUserRequirements: I,
            creatorMetadata: null != m ? m : void 0,
            requirements: null != f ? f : void 0,
            isCurrentUserGroupOwner: S,
            isGroupEligible: null != v ? v : void 0
        }), [k, y, I, m, f, S, v]);
        return (0, t.jsx)(c.Provider, {
            value: D,
            children: n
        })
    }, [s.f.Organization]);
    e.s(["U", 0, d, "t", 0, function() {
        return (0, r.useContext)(c)
    }])
}, 714039, 550868, e => {
    "use strict";
    var t, r = e.i(785517),
        a = e.i(643766),
        n = e.i(79187),
        i = e.i(563045),
        l = e.i(967677),
        s = e.i(446475),
        o = e.i(47277),
        u = e.i(433285),
        c = e.i(215680),
        d = e.i(828200),
        m = e.i(358763),
        p = e.i(889311),
        f = e.i(823062),
        h = e.i(881670),
        v = e.i(904969),
        g = e.i(906791);
    let I = (0, e.i(67243).f)()(e => ({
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
    e.s(["f", 0, I], 550868);
    var b = ((t = {}).Home = "home", t.Creations = "creations", t);
    let y = (0, n.K)(e => {
        let t, h, b, y, {
                trackingPage: w,
                alertRedesignVariant: P
            } = e,
            {
                isBannerVisible: S,
                isHighPriority: x,
                variant: k,
                dismissBanner: C
            } = (0, g.p)(),
            {
                classes: T
            } = I(),
            A = (0, a.useRef)(null),
            {
                unifiedLogger: D
            } = (0, f.X)(),
            {
                translate: R
            } = (0, n.A)(),
            G = (0, a.useCallback)(() => {
                S && D.logImpressionEvent({
                    eventName: p.f.AgeVerificationUpsellBanner,
                    parameters: {
                        page: w,
                        variant: k,
                        ...P && {
                            alertRedesignVariant: P
                        }
                    }
                })
            }, [D, w, k, P, S]);
        (0, m.f)(A, G);
        let U = (0, a.useCallback)(() => {
                D.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "viewDetails",
                        variant: k,
                        ...P && {
                            alertRedesignVariant: P
                        }
                    }
                })
            }, [D, w, k, P]),
            E = (0, a.useCallback)(() => {
                D.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "callToAction",
                        variant: k,
                        ...P && {
                            alertRedesignVariant: P
                        }
                    }
                })
            }, [D, w, k, P]),
            q = (0, a.useCallback)(() => {
                D.logClickEvent({
                    eventName: p.f.AgeVerificationUpsellBannerClick,
                    parameters: {
                        page: w,
                        action: "dismiss",
                        variant: k,
                        ...P && {
                            alertRedesignVariant: P
                        }
                    }
                }), C()
            }, [D, C, w, k, P]);
        return ("establishTrust" === k ? (t = "Title.EstablishTrustBanner", h = "Label.EstablishTrustBanner2", b = v.v, y = v.M) : (t = "Title.AgeVerificationBanner", h = "Label.AgeVerificationBanner", b = v.i, y = v.$), S) ? (0, r.jsx)("div", {
            ref: A,
            children: (0, r.jsxs)(i.f, {
                className: T.alertContainer,
                severity: "ageVerification" === k && x ? "warning" : "info",
                variant: "filled",
                action: [(0, r.jsx)(u.f, {
                    href: b,
                    onClick: E,
                    className: T.getStarted,
                    color: "inherit",
                    size: "small",
                    children: R("Label.AgeVerificationBannerGetStarted")
                }, "getStarted"), (0, r.jsx)(c.f, {
                    color: "inherit",
                    size: "medium",
                    "aria-label": "dismiss",
                    onClick: q,
                    children: (0, r.jsx)(d.f, {})
                }, "dismiss")],
                children: [(0, r.jsx)(l.f, {
                    children: R(t)
                }), (0, r.jsx)(o.f, {
                    variant: "body2",
                    children: R(h)
                }), " ", (0, r.jsx)(s.f, {
                    className: T.viewDetails,
                    href: y,
                    target: "_blank",
                    color: "inherit",
                    onClick: U,
                    children: R("Label.AgeVerificationBannerViewDetails")
                })]
            })
        }) : null
    }, [h.f.Home]);
    e.s(["J", 0, y, "e", () => b], 714039)
}, 899441, e => {
    "use strict";
    var t, r, a = e.i(792429),
        n = e.i(272593),
        i = ((t = {}).Animation = "Animation", t.Audio = "Audio", t.Decal = "Decal", t.Image = "Image", t.Mesh = "Mesh", t.MeshPart = "MeshPart", t.Model = "Model", t.Plugin = "Plugin", t.TextDocument = "TextDocument", t.Video = "Video", t),
        l = ((r = {}).Group = "groups", r.User = "users", r);
    let s = new a.a((0, n.f)("creator-inventory-api", "bedev2"));
    e.s(["G", () => i, "c", () => l, "Z", 0, (e, t, r) => (null == t.isArchived && null == t.orderBy ? s : s.withPreMiddleware(async e => {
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
                    l = (-1 === n ? [] : e.slice(n + 1).split("&")).map(e => null != r && e.startsWith("filter=") ? "".concat(e).concat(encodeURIComponent(";isArchived=".concat(r))) : e);
                return null != a && l.push("orderBy=".concat(encodeURIComponent(a))), "".concat(i, "?").concat(l.join("&"))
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
            function l(e) {
                try {
                    o(a.next(e))
                } catch (e) {
                    i(e)
                }
            }

            function s(e) {
                try {
                    o(a.throw(e))
                } catch (e) {
                    i(e)
                }
            }

            function o(e) {
                var t;
                e.done ? n(e.value) : ((t = e.value) instanceof r ? t : new r(function(e) {
                    e(t)
                })).then(l, s)
            }
            o((a = a.apply(e, t || [])).next())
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
            l = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
        return l.next = s(0), l.throw = s(1), l.return = s(2), "function" == typeof Symbol && (l[Symbol.iterator] = function() {
            return this
        }), l;

        function s(s) {
            return function(o) {
                var u = [s, o];
                if (r) throw TypeError("Generator is already executing.");
                for (; l && (l = 0, u[0] && (i = 0)), i;) try {
                    if (r = 1, a && (n = 2 & u[0] ? a.return : u[0] ? a.throw || ((n = a.return) && n.call(a), 0) : a.next) && !(n = n.call(a, u[1])).done) return n;
                    switch (a = 0, n && (u = [2 & u[0], n.value]), u[0]) {
                        case 0:
                        case 1:
                            n = u;
                            break;
                        case 4:
                            return i.label++, {
                                value: u[1],
                                done: !1
                            };
                        case 5:
                            i.label++, a = u[1], u = [0];
                            continue;
                        case 7:
                            u = i.ops.pop(), i.trys.pop();
                            continue;
                        default:
                            if (!(n = (n = i.trys).length > 0 && n[n.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                i = 0;
                                continue
                            }
                            if (3 === u[0] && (!n || u[1] > n[0] && u[1] < n[3])) {
                                i.label = u[1];
                                break
                            }
                            if (6 === u[0] && i.label < n[1]) {
                                i.label = n[1], n = u;
                                break
                            }
                            if (n && i.label < n[2]) {
                                i.label = n[2], i.ops.push(u);
                                break
                            }
                            n[2] && i.ops.pop(), i.trys.pop();
                            continue
                    }
                    u = t.call(e, i)
                } catch (e) {
                    u = [6, e], a = 0
                } finally {
                    r = n = 0
                }
                if (5 & u[0]) throw u[1];
                return {
                    value: u[0] ? u[1] : void 0,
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

    function l(e) {
        var r;
        return null == (r = e) ? r : {
            offerId: (0, t.u)(r, "offerId") ? r.offerId : void 0,
            localizedDescription: (0, t.u)(r, "localizedDescription") ? r.localizedDescription : void 0,
            selected: (0, t.u)(r, "selected") ? r.selected : void 0
        }
    }

    function s(e) {
        var r;
        return null == (r = e) ? r : {
            message: (0, t.u)(r, "message") ? r.message : void 0,
            code: (0, t.u)(r, "code") ? r.code : void 0
        }
    }

    function o(e) {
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

    function u(e, r) {
        return null == e ? e : {
            originalPrice: (0, t.u)(e, "originalPrice") ? e.originalPrice : void 0,
            totalDiscountPercentage: (0, t.u)(e, "totalDiscountPercentage") ? e.totalDiscountPercentage : void 0,
            totalDiscountAmount: (0, t.u)(e, "totalDiscountAmount") ? e.totalDiscountAmount : void 0,
            discounts: (0, t.u)(e, "discounts") ? null === e.discounts ? null : e.discounts.map(o) : void 0
        }
    }

    function c(e) {
        var r;
        return null == (r = e) ? r : {
            collectibleItemId: (0, t.u)(r, "collectibleItemId") ? r.collectibleItemId : void 0,
            priceInRobux: (0, t.u)(r, "priceInRobux") ? r.priceInRobux : void 0,
            regularPriceInRobux: (0, t.u)(r, "regularPriceInRobux") ? r.regularPriceInRobux : void 0,
            discountInformation: (0, t.u)(r, "discountInformation") ? u(r.discountInformation) : void 0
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
            discountInformation: (0, t.u)(r, "discountInformation") ? u(r.discountInformation) : void 0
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
            discountInformation: (0, t.u)(r, "discountInformation") ? u(r.discountInformation) : void 0
        }
    }

    function I(e) {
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
            discountInformation: (0, t.u)(r, "discountInformation") ? u(r.discountInformation) : void 0,
            rentalOptions: (0, t.u)(r, "rentalOptions") ? null === r.rentalOptions ? null : r.rentalOptions.map(g) : void 0
        }
    }

    function b(e, r) {
        return null == e ? e : {
            purchaseResult: (0, t.u)(e, "purchaseResult") ? e.purchaseResult : void 0,
            purchased: (0, t.u)(e, "purchased") ? e.purchased : void 0,
            pending: (0, t.u)(e, "pending") ? e.pending : void 0,
            errorMessage: (0, t.u)(e, "errorMessage") ? e.errorMessage : void 0,
            reason: (0, t.u)(e, "reason") ? e.reason : void 0
        }
    }
    let y = new(function(e) {
        function o() {
            return null !== e && e.apply(this, arguments) || this
        }
        return function(e, t) {
            if ("function" != typeof t && null !== t) throw TypeError("Class extends value " + String(t) + " is not a constructor or null");

            function a() {
                this.constructor = e
            }
            r(e, t), e.prototype = null === t ? Object.create(t) : (a.prototype = t.prototype, new a)
        }(o, e), o.prototype.marketplaceSalesCheckCreationAccessRaw = function(e) {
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
        }, o.prototype.marketplaceSalesCheckCreationAccess = function(e) {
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
        }, o.prototype.marketplaceSalesGeneratePurchaseAuthTokenRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    purchaseAuthToken: (0, t.u)(e, "purchaseAuthToken") ? e.purchaseAuthToken : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGeneratePurchaseAuthToken = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetCartPricingRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, o;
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
                            return o = n.sent(), [2, new t.H(o, function(e) {
                                return null == e ? e : {
                                    items: (0, t.u)(e, "items") ? null === e.items ? null : e.items.map(c) : void 0,
                                    savingsSummary: (0, t.u)(e, "savingsSummary") ? e.savingsSummary : void 0,
                                    availableOffers: (0, t.u)(e, "availableOffers") ? null === e.availableOffers ? null : e.availableOffers.map(l) : void 0,
                                    errors: (0, t.u)(e, "errors") ? null === e.errors ? null : e.errors.map(s) : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetCartPricing = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetItemResaleDataRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    priceDataPoints: (0, t.u)(e, "priceDataPoints") ? null === e.priceDataPoints ? null : e.priceDataPoints.map(v) : void 0,
                                    volumeDataPoints: (0, t.u)(e, "volumeDataPoints") ? null === e.volumeDataPoints ? null : e.volumeDataPoints.map(v) : void 0,
                                    recentAveragePrice: (0, t.u)(e, "recentAveragePrice") ? e.recentAveragePrice : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetItemResaleData = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetItemResellableInstancesRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    itemInstances: (0, t.u)(e, "itemInstances") ? null === e.itemInstances ? null : e.itemInstances.map(f) : void 0,
                                    previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                    nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetItemResellableInstances = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetItemResellersRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    data: (0, t.u)(e, "data") ? null === e.data ? null : e.data.map(I) : void 0,
                                    previousPageCursor: (0, t.u)(e, "previousPageCursor") ? e.previousPageCursor : void 0,
                                    nextPageCursor: (0, t.u)(e, "nextPageCursor") ? e.nextPageCursor : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetItemResellers = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetOffersForUserRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    offers: (0, t.u)(e, "offers") ? null === e.offers ? null : e.offers.map(m) : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetOffersForUser = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetResaleParametersRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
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
        }, o.prototype.marketplaceSalesGetResaleParameters = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetResellerRentalStatusRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, l, s;
                return n(this, function(n) {
                    switch (n.label) {
                        case 0:
                            if (null === e.itemId || void 0 === e.itemId) throw new t.w("itemId", "Required parameter requestParameters.itemId was null or undefined when calling marketplaceSalesGetResellerRentalStatus.");
                            return a = {}, l = {}, [4, this.request({
                                path: "/v1/item/{itemId}/reseller-rental-status".replace("{".concat("itemId", "}"), encodeURIComponent(String(e.itemId))),
                                schemaPath: "/v1/item/{itemId}/reseller-rental-status",
                                method: "GET",
                                headers: l,
                                query: a
                            }, r)];
                        case 1:
                            return s = n.sent(), [2, new t.H(s, function(e) {
                                return null == e ? e : {
                                    data: (0, t.u)(e, "data") ? null === e.data ? null : e.data.map(i) : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetResellerRentalStatus = function(e, t) {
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
        }, o.prototype.marketplaceSalesGetUniverseProductConfigurationRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    _configuration: (0, t.u)(e, "configuration") ? p(e.configuration) : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesGetUniverseProductConfiguration = function(e, t) {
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
        }, o.prototype.marketplaceSalesListUniverseProductConfigurationsRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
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
        }, o.prototype.marketplaceSalesListUniverseProductConfigurations = function(e, t) {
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
        }, o.prototype.marketplaceSalesPurchaseItemRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesPurchaseItem = function(e, t) {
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
        }, o.prototype.marketplaceSalesPurchaseResaleRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return b(e)
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesPurchaseResale = function(e, t) {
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
        }, o.prototype.marketplaceSalesUpdateSaleRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l, function(e) {
                                return null == e ? e : {
                                    updateSaleResult: (0, t.u)(e, "updateSaleResult") ? e.updateSaleResult : void 0
                                }
                            })]
                    }
                })
            })
        }, o.prototype.marketplaceSalesUpdateSale = function(e, t) {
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
        }, o.prototype.marketplaceSalesUpdateUniverseProductConfigurationRaw = function(e, r) {
            return a(this, void 0, void 0, function() {
                var a, i, l;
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
                            return l = n.sent(), [2, new t.H(l)]
                    }
                })
            })
        }, o.prototype.marketplaceSalesUpdateUniverseProductConfiguration = function(e, t) {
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
        }, o
    }(t._))((0, e.i(272593).f)("marketplace-sales", "bedev2"));
    e.s(["f", 0, {
        getUniverseProductConfiguration: async function(e, t) {
            let r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "Asset";
            return y.marketplaceSalesGetUniverseProductConfiguration({
                universeId: e,
                targetId: t,
                targetType: r
            })
        },
        listUniverseProductConfigurations: async (e, t, r, a) => y.marketplaceSalesListUniverseProductConfigurations({
            universeId: e,
            status: t,
            limit: null != r ? r : 0,
            cursor: a
        }),
        checkCreationAccess: async () => y.marketplaceSalesCheckCreationAccess(),
        updateUniverseProductConfiguration: async function(e, t, r, a, n) {
            let i = arguments.length > 5 && void 0 !== arguments[5] ? arguments[5] : "Asset";
            await y.marketplaceSalesUpdateUniverseProductConfiguration({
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
        l = {
            3: a.f.Audio,
            10: a.f.Model,
            13: a.f.Decal,
            38: a.f.Plugin,
            40: a.f.MeshPart,
            62: a.f.Video
        },
        s = new class {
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
            async getCreations(e, t, r, a, n, l, s) {
                return r ? this.toolboxApi.toolboxGetCreationAssets({
                    ownerId: r,
                    assetType: i[t],
                    limit: a,
                    cursor: n,
                    separateModelsAndPackages: l,
                    includeSharedAssets: s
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
    e.s(["F", 0, l, "U", 0, s, "a", 0, 30])
}, 75325, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(910272),
        a = e.i(913893),
        n = e.i(570848),
        i = e.i(671376),
        l = e.i(117236),
        s = e.i(643093);
    e.s(["f", 0, function() {
        let e = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0],
            o = (0, r.f)({
                queryKey: ["getTaxonomyCategories", n.f.NUMBER_3],
                queryFn: () => a.f.getItemCategories(n.f.NUMBER_3),
                enabled: e,
                staleTime: 3e5,
                retry: 1
            }),
            u = (0, r.f)({
                queryKey: ["getAvatarItemsEntryPointAssetTypes"],
                queryFn: l.X,
                enabled: e,
                staleTime: 3e5
            }),
            c = u.data,
            d = (0, t.useMemo)(() => {
                var e, t;
                return {
                    enableMakeupAssets: null != (e = null == c ? void 0 : c.has(i.f.EyeMakeup)) && e,
                    enableAvatarBackgrounds: null != (t = null == c ? void 0 : c.has(i.f.AvatarBackground)) && t
                }
            }, [c]),
            m = (0, t.useMemo)(() => (0, s.w)(o.data, d), [o.data, d]),
            p = (0, t.useMemo)(() => (0, s.D)(m), [m]);
        return {
            response: o.data,
            categories: m,
            l1Options: p,
            isLoading: e && (o.isPending || u.isPending),
            isError: o.isLoadingError,
            refetch: o.refetch
        }
    }])
}, 131385, 638016, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(780880),
        a = e.i(339544),
        n = e.i(643093),
        i = e.i(130778),
        l = e.i(75325);
    e.s(["f", 0, e => {
        var s;
        let [{
            activeTab: o,
            filterIndex: u
        }] = (0, r.f)(["activeTab", "filterIndex"]), {
            l1Options: c,
            categories: d,
            isLoading: m,
            isError: p,
            refetch: f
        } = (0, l.f)(e), h = !(0, i.z)(o) || (0, i.Y)(o) || (0, i.q)(o) || (0, i.Z)(o) ? void 0 : (0, i.C)(o), v = (0, t.useMemo)(() => (0, n.a)(d, h), [d, h]), g = (0, t.useMemo)(() => (0, n.R)(v), [v]), I = parseInt(null != (s = null == u ? void 0 : u.toString()) ? s : "", 10), b = (0, a.f)(I, g) ? I : 0, y = (0, t.useMemo)(() => {
            if (v) return g.length > 0 ? g[b] : v.webStableId ? (0, n.W)(v) : void 0
        }, [v, g, b]);
        return {
            l1Options: c,
            activeL1Key: h,
            activeL1Node: v,
            l2Options: g,
            filterIndex: b,
            selection: y,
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
        l = new Set([4]);

    function s(e, t) {
        var r;
        return (null != (r = e.assetTypeIds) ? r : []).some(e => t.has(e))
    }

    function o(e) {
        var t;
        return !0 === e.isPublishable || !!s(e, i) || (null != (t = e.bundleTypeIds) ? t : []).some(e => l.has(e))
    }

    function u(e) {
        var t;
        return {
            nameKey: null != (t = e.name) ? t : "",
            taxonomy: e.webStableId,
            taxonomyAssetTypeIds: e.assetTypeIds,
            skipTranslation: !0
        }
    }

    function c(e) {
        return {
            nameKey: e.name,
            taxonomy: e.webStableId,
            taxonomyKey: e.key,
            taxonomyAssetTypeIds: e.assetTypeIds,
            skipTranslation: !0
        }
    }
    e.s(["D", 0, function(e) {
        return e.map(c)
    }, "R", 0, function(e) {
        var r;
        let a = (null != (r = null == e ? void 0 : e.children) ? r : []).filter(e => e.webStableId).map(u);
        return (null == e ? void 0 : e.isMakeup) && a.push({
            lookType: t.f.Makeup,
            nameKey: "Label.Looks"
        }), a
    }, "W", 0, c, "a", 0, function(e, t) {
        if (t) return e.find(e => e.key === t)
    }, "s", 0, function(e, t) {
        var a;
        return e.skipTranslation ? (0, r.h)(e.nameKey, t) : null != (a = t(e.nameKey)) ? a : e.nameKey
    }, "p", 0, function(e) {
        return void 0 !== e.taxonomy ? e.taxonomy : void 0 !== e.lookType ? "look:".concat(e.lookType) : e.nameKey
    }, "w", 0, function(e, t) {
        var r;
        let l = null != (r = null == e ? void 0 : e.categories) ? r : [],
            u = [],
            c = [];
        return l.forEach(e => {
            var r, l, d;
            let m = null != (r = e.children) ? r : [];
            if (0 === m.length) {
                if (!o(e) || s(e, i) && !t.enableAvatarBackgrounds || !e.webStableId) return;
                c.push({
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
                if (s(e, n)) {
                    t.enableMakeupAssets && (f = !0, p.push(e));
                    return
                }
                if (o(e)) {
                    if (s(e, a)) return void u.push(e);
                    p.push(e)
                }
            }), 0 !== p.length && e.webStableId && c.push({
                key: e.webStableId,
                name: null != (l = e.name) ? l : "",
                webStableId: e.webStableId,
                assetTypeIds: e.assetTypeIds,
                isMakeup: f,
                children: p
            })
        }), u.length > 0 && c.push({
            key: "classics",
            name: "Classics",
            webStableId: void 0,
            children: u
        }), c
    }])
}, 130778, e => {
    "use strict";
    var t, r, a, n = e.i(671376),
        i = e.i(692587),
        l = e.i(117236);
    let s = "AvatarItems",
        o = "".concat(s, "-"),
        u = n.f.HairAccessory;

    function c(e) {
        var t;
        let r = (0, i.d)(e);
        return r === s || null != (t = null == r ? void 0 : r.startsWith(o)) && t
    }

    function d(e) {
        let t = (0, i.d)(e);
        if (void 0 === t || !t.startsWith(o)) return;
        let r = t.slice(o.length);
        return r.length > 0 ? r : void 0
    }

    function m(e) {
        if (!c(e)) return !1;
        let t = d(e);
        return void 0 === t || "all" === t
    }
    let p = "looks",
        f = new Set(null != (t = null == (a = l.U.find(e => "Label.AvatarItems" === e.nameKey)) || null == (r = a.submenuItems) ? void 0 : r.map(e => e.type)) ? t : []);
    e.s(["X", 0, "all", "a", 0, s, "w", 0, p, "K", 0, u, "c", 0, function(e) {
        return e ? "".concat(o).concat(e) : s
    }, "e", 0, function(e) {
        return m(e) ? n.f.AllCatalogAsset : u
    }, "Y", 0, m, "k", 0, function(e) {
        return f.has(e)
    }, "Z", 0, function(e) {
        return d(e) === p
    }, "q", 0, function(e) {
        return "Recents" === (0, i.d)(e) || "recents" === d(e)
    }, "z", 0, c, "C", 0, d])
}, 456810, e => {
    "use strict";
    var t = e.i(643766),
        r = e.i(593430),
        a = e.i(482979),
        n = e.i(252842),
        i = e.i(671376);
    let l = {
            [i.f.Place]: r.V.LastUpdated,
            [i.f.UpcomingEvent]: a.W.StartUtc,
            [i.f.PastEvent]: a.W.StartUtc,
            [i.f.DraftEvent]: a.W.StartUtc
        },
        s = {
            sort: l,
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
        o = (0, t.createContext)(s);
    o.displayName = "Filters", e.s(["U", 0, o, "K", 0, l])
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
        l = e.i(899441),
        s = e.i(524883),
        o = e.i(671376),
        u = ((t = {}).All = "All", t),
        c = ((r = {}).All = "All", r),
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
        v = [l.G.Model, l.G.Plugin, l.G.Audio, l.G.Decal, l.G.Image, l.G.Video, l.G.Mesh, l.G.MeshPart, l.G.Animation],
        g = [...v, l.G.TextDocument],
        I = new Set([l.G.Audio, l.G.Decal, l.G.MeshPart, l.G.TextDocument, l.G.Video]),
        b = new Set([...I, l.G.Image]),
        y = new Set(g),
        w = new Set([l.G.TextDocument]),
        P = new Set(["All", s.f.Created, s.f.Purchased, s.f.Shared]),
        S = new Set([o.f.Animation, o.f.Audio, o.f.Decal, o.f.Image, o.f.Mesh, o.f.MeshPart, o.f.Model, o.f.Plugin, o.f.Video]),
        x = {
            [l.G.Animation]: o.f.Animation,
            [l.G.Audio]: o.f.Audio,
            [l.G.Decal]: o.f.Decal,
            [l.G.Image]: o.f.Image,
            [l.G.Mesh]: o.f.Mesh,
            [l.G.MeshPart]: o.f.MeshPart,
            [l.G.Model]: o.f.Model,
            [l.G.Plugin]: o.f.Plugin,
            [l.G.TextDocument]: o.f.TextDocument,
            [l.G.Video]: o.f.Video
        },
        k = {
            [l.G.Animation]: i.s.Animation,
            [l.G.Audio]: i.s.Audio,
            [l.G.Decal]: i.s.Decal,
            [l.G.Image]: i.s.Image,
            [l.G.Mesh]: i.s.Mesh,
            [l.G.MeshPart]: i.s.MeshPart,
            [l.G.Model]: i.s.Model,
            [l.G.Plugin]: i.s.Plugin,
            [l.G.TextDocument]: i.s.TextDocument,
            [l.G.Video]: i.s.Video
        },
        C = {
            3: l.G.Audio,
            10: l.G.Model,
            13: l.G.Decal,
            24: l.G.Animation,
            38: l.G.Plugin,
            40: l.G.MeshPart,
            62: l.G.Video,
            93: l.G.TextDocument,
            ANIMATION: l.G.Animation,
            AUDIO: l.G.Audio,
            DECAL: l.G.Decal,
            IMAGE: l.G.Image,
            MESH: l.G.Mesh,
            MESHPART: l.G.MeshPart,
            MODEL: l.G.Model,
            PLUGIN: l.G.Plugin,
            TEXTDOCUMENT: l.G.TextDocument,
            VIDEO: l.G.Video
        },
        T = {
            createdDetails: s.f.Created,
            purchasedDetails: s.f.Purchased,
            sharedDetails: s.f.Shared
        },
        A = e => !0 === e ? g : v,
        D = e => null != e && b.has(e),
        R = e => {
            if (null == e) return;
            let t = e instanceof Date ? e : new Date(e);
            return Number.isNaN(t.getTime()) ? void 0 : t
        };
    e.s(["Z", 0, "updated_desc", "G", () => c, "g", () => m, "d", () => u, "p", () => d, "w", 0, (e, t) => null != t ? {
        type: l.c.Group,
        id: t
    } : null != e ? {
        type: l.c.User,
        id: e
    } : void 0, "N", 0, (e, t, r) => ({
        ...0 === t.length ? {} : {
            assetTypes: t.map(e => k[e])
        },
        ...e.type === l.c.Group ? {
            groupIds: [e.id]
        } : {
            userIds: [e.id]
        },
        ..."All" === r ? {} : {
            sources: [r]
        }
    }), "Q", 0, e => e.sources.includes(s.f.Created), "X", 0, (e, t) => e.filter(e => t ? "Archived" === e.state : "Archived" !== e.state), "v", 0, (e, t) => t.trim().length > 0 ? void 0 : f[e], "a", 0, e => e ? "All" : s.f.Created, "O", 0, A, "j", 0, (e, t) => e === h[t].ascending ? "ascending" : e === h[t].descending ? "descending" : "none", "x", 0, (e, t) => [e, ...A(t).filter(t => t !== e)], "y", 0, e => x[e], "z", 0, (e, t) => e === h[t].descending ? h[t].ascending : h[t].descending, "L", 0, e => {
        let {
            defaultSource: t,
            query: r,
            showArchived: a,
            source: n
        } = e;
        return r.trim().length > 0 || a || n !== t
    }, "D", 0, e => e !== l.G.TextDocument, "_", 0, e => e !== l.G.TextDocument, "P", 0, D, "c", 0, (e, t) => e === o.f.TextDocument ? !0 === t : S.has(e), "e", 0, e => null != e && I.has(e), "$", 0, e => "All" === e, "o", 0, (e, t) => t || D(1 === e.length ? e[0] : void 0), "h", 0, (e, t) => null != e && !!y.has(e) && (!w.has(e) || !0 === t), "n", 0, e => p.some(t => t === e), "A", 0, e => null != e && P.has(e), "k", 0, e => "grid" === e || "list" === e, "i", 0, e => {
        var t, r, a, n, l, s, o;
        let u, c = null == (a = e.assetItem) ? void 0 : a.asset;
        if (null == c) return;
        let d = "number" == typeof c.assetId ? c.assetId : Number.parseInt(null != (t = c.assetId) ? t : "", 10);
        if (Number.isNaN(d)) return;
        let m = null == (n = c.displayName) ? void 0 : n.trim();
        return {
            id: null != (r = e.path) ? r : d.toString(),
            assetId: d,
            assetType: (e => {
                if (null != e) return C[e.toString().toUpperCase()]
            })(c.assetType),
            created: R(c.createTime),
            isPackage: (null == (l = e.assetItem) ? void 0 : l.isPackage) === !0,
            name: null == m || 0 === m.length ? d.toString() : m,
            sources: (o = null == (s = e.assetItem) ? void 0 : s.sources, u = new Set, null == o || o.forEach(e => {
                Object.entries(e).forEach(e => {
                    let [t, r] = e;
                    if (null == r) return;
                    let a = T[t];
                    null != a && u.add(a)
                })
            }), [...u]),
            state: c.state === i.A.Active || c.state === i.A.Archived ? c.state : void 0,
            updated: R(c.updateTime)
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
        l = e.i(881670);
    e.s(["f", 0, () => {
        let e = (0, r.A)(),
            {
                translate: s
            } = e,
            {
                tPendingTranslation: o
            } = (0, n.f)(e),
            u = (0, t.useCallback)((e, t, r, n) => {
                let i = o(e, t, r, n);
                return i.length > 0 ? i : (0, a.f)(e, n)
            }, [o]),
            c = (0, t.useCallback)(e => s("Label.AssetIDWithValue", {
                assetId: e.toString()
            }), [s]),
            d = (0, t.useCallback)(e => u("Clear {filterLabel}", "Accessible label for removing an active Development Items filter chip.", (0, i.Q)("Action.DevelopmentItems.ClearFilter", l.f.Creations), {
                filterLabel: e
            }), [u]),
            m = (0, t.useCallback)(e => u("Source: {source}", "Active filter chip describing the selected Development Items source.", (0, i.Q)("Label.DevelopmentItems.InventorySourceFilter", l.f.Creations), {
                source: e
            }), [u]),
            p = (0, t.useCallback)((e, t) => u("{query} in {assetType}", "Scoped-search suggestion that searches for a query within a Development Items asset type.", (0, i.Q)("Label.DevelopmentItems.SearchSuggestion", l.f.Creations), {
                assetType: t,
                query: e
            }), [u]);
        return {
            actions: u("Actions", "Development Items table column and accessible label for item actions.", (0, i.Q)("Label.DevelopmentItems.Actions", l.f.Creations)),
            acquiredFromStore: s("Label.CreatorStore"),
            allAssetTypes: u("All types", "Asset type filter option that includes every Development Items asset type.", (0, i.Q)("Label.DevelopmentItems.AllAssetTypes", l.f.Creations)),
            allSources: u("Any", "Source filter option that includes every Development Items source.", (0, i.Q)("Label.DevelopmentItems.AllSources", l.f.Creations)),
            assetId: s("Label.AssetID"),
            assetIdWithValue: c,
            assetType: u("Asset type", "Accessible label for the Development Items asset type filter.", (0, i.Q)("Label.DevelopmentItems.AssetType", l.f.Creations)),
            breadcrumbs: u("Breadcrumbs", "Accessible label for the page path shown above the Development Items page.", (0, i.Q)("Label.DevelopmentItems.Breadcrumbs", l.f.Creations)),
            dateCreated: u("Date created", "Development Items table column showing when an asset was created.", (0, i.Q)("Label.DevelopmentItems.DateCreated", l.f.Creations)),
            clearFilter: d,
            clearSearch: u("Clear search", "Accessible label and action for clearing the Development Items search query.", (0, i.Q)("Action.DevelopmentItems.ClearSearch", l.f.Creations)),
            filterBy: s("Label.FilterBy"),
            firstPage: u("First page", "Accessible label for the Development Items pagination first-page button.", (0, i.Q)("Action.DevelopmentItems.FirstPage", l.f.Creations)),
            grid: u("Grid", "Accessible label for the Development Items grid view.", (0, i.Q)("Label.DevelopmentItems.GridView", l.f.Creations)),
            inventorySource: u("Source", "Label for the Development Items source filter and table column.", (0, i.Q)("Label.DevelopmentItems.InventorySource", l.f.Creations)),
            inventorySourceFilter: m,
            lastPage: u("Last page", "Accessible label for the Development Items pagination last-page button.", (0, i.Q)("Action.DevelopmentItems.LastPage", l.f.Creations)),
            lastUpdated: s("Label.LastUpdated"),
            list: u("List", "Accessible label for the Development Items list view.", (0, i.Q)("Label.DevelopmentItems.ListView", l.f.Creations)),
            loading: s("Label.Loading"),
            name: s("Label.Name"),
            nextPage: u("Next page", "Accessible label for the Development Items pagination next-page button.", (0, i.Q)("Action.DevelopmentItems.NextPage", l.f.Creations)),
            noArchivedItemsDescription: u("Items you archive will show up here.", "Guidance shown when the Development Items Archived folder is empty.", (0, i.Q)("Description.DevelopmentItems.NoArchivedItems", l.f.Creations)),
            noArchivedItems: u("No archived items", "Heading shown when the Development Items Archived folder is empty.", (0, i.Q)("Heading.DevelopmentItems.NoArchivedItems", l.f.Creations)),
            noDevelopmentItemsDescription: u("Upload assets to see them here.", "Guidance shown when the creator has no Development Items across all asset types.", (0, i.Q)("Description.DevelopmentItems.NoDevelopmentItems", l.f.Creations)),
            noDevelopmentItems: u("No development items yet", "Heading shown when the creator has no Development Items across all asset types.", (0, i.Q)("Heading.DevelopmentItems.NoDevelopmentItems", l.f.Creations)),
            noItemsDescription: u("Try another search or filter.", "Guidance shown when no Development Items match the current query and filters.", (0, i.Q)("Description.DevelopmentItems.NoItemsFound", l.f.Creations)),
            noItems: u("No items found", "Heading shown when no Development Items match the current query and filters.", (0, i.Q)("Heading.DevelopmentItems.NoItemsFound", l.f.Creations)),
            package: u("Package", "Accessible label for the package indicator on a Development Item thumbnail.", (0, i.Q)("Label.DevelopmentItems.Package", l.f.Creations)),
            previousPage: u("Previous page", "Accessible label for the Development Items pagination previous-page button.", (0, i.Q)("Action.DevelopmentItems.PreviousPage", l.f.Creations)),
            retry: s("Action.Retry"),
            rowsPerPage: s("Label.RowsPerPage"),
            search: s("Label.Search"),
            searchSuggestion: p,
            searchWithinAssetType: u("Search within asset type", "Accessible label for Development Items scoped-search suggestions.", (0, i.Q)("Label.DevelopmentItems.SearchWithinAssetType", l.f.Creations)),
            sortBestMatch: u("Sort by: Best match", "Development Items sort shown while a search query ranks results by relevance.", (0, i.Q)("Label.DevelopmentItems.SortByBestMatch", l.f.Creations)),
            sortBy: u("Sort by", "Accessible label for the Development Items sort selector.", (0, i.Q)("Label.DevelopmentItems.SortBy", l.f.Creations)),
            sortCreatedNewest: u("Sort by: Created (newest first)", "Development Items sort option listing the most recently created assets first.", (0, i.Q)("Label.DevelopmentItems.SortByCreatedNewest", l.f.Creations)),
            sortCreatedOldest: u("Sort by: Created (oldest first)", "Development Items sort option listing the earliest created assets first.", (0, i.Q)("Label.DevelopmentItems.SortByCreatedOldest", l.f.Creations)),
            sortUpdatedNewest: u("Sort by: Updated (newest first)", "Development Items sort option listing the most recently updated assets first.", (0, i.Q)("Label.DevelopmentItems.SortByUpdatedNewest", l.f.Creations)),
            sortUpdatedOldest: u("Sort by: Updated (oldest first)", "Development Items sort option listing the least recently updated assets first.", (0, i.Q)("Label.DevelopmentItems.SortByUpdatedOldest", l.f.Creations)),
            sharedWithMe: u("Shared with me", "Source filter option for Development Items shared with the current creator.", (0, i.Q)("Label.DevelopmentItems.SharedWithMe", l.f.Creations)),
            showHiddenBreadcrumbs: u("Show hidden pages", "Accessible label for the button that expands collapsed pages in the Development Items breadcrumbs.", (0, i.Q)("Action.DevelopmentItems.ShowHiddenBreadcrumbs", l.f.Creations)),
            unavailableDescription: u("Try again in a moment.", "Guidance shown when the Development Items inventory cannot be loaded.", (0, i.Q)("Description.DevelopmentItems.InventoryUnavailable", l.f.Creations)),
            unavailable: u("Inventory is unavailable", "Heading shown when the Development Items inventory cannot be loaded.", (0, i.Q)("Heading.DevelopmentItems.InventoryUnavailable", l.f.Creations)),
            viewSelector: u("Choose grid or list view", "Accessible label for the Development Items view selector.", (0, i.Q)("Label.DevelopmentItems.ViewSelector", l.f.Creations)),
            uploadedByMe: u("Uploaded", "Source filter option for Development Items uploaded by the current creator.", (0, i.Q)("Label.DevelopmentItems.UploadedByMe", l.f.Creations))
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

    function l(e) {
        return i[e]
    }

    function s(e) {
        var t, r, n;
        let i = null != (t = e.assetTypeIds) ? t : [],
            s = null != (r = e.bundleTypeIds) ? r : [];
        return 1 === i.length && 0 === s.length ? (n = i[0], (0, a.$)(n)) : 1 === s.length && 0 === i.length ? l(s[0]) : void 0
    }

    function o(e) {
        let t = new Map,
            r = e => {
                e.forEach(e => {
                    var a;
                    if (e.id && !0 === e.isPublishable) {
                        let r = s(e);
                        r && t.set(e.id, r)
                    }(null == (a = e.children) ? void 0 : a.length) && r(e.children)
                })
            };
        return r(e), t
    }

    function u(e) {
        return Object.values(r.f).some(t => t === e)
    }

    function c(e) {
        return Object.values(t.e).some(t => t === e)
    }
    e.s(["u", 0, o, "f", 0, function(e, t) {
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
        let a = o(e);
        return r.filter(e => {
            let r = a.get(e.id);
            return void 0 !== r && t.has(r)
        })
    }, "L", 0, l, "T", 0, s, "p", 0, u, "H", 0, c, "k", 0, function(e, t) {
        let r = [];
        return null == e || e.forEach(e => {
            let t = e;
            "TshirtAccessory" === t && (t = "TShirtAccessory"), u(t) && r.push(t)
        }), null == t || t.forEach(e => {
            c(e) && r.push(e)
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
            alertTitle: l,
            alertDescription: s,
            severity: o,
            externalLink: u,
            linkLabel: c,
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
            severity: i[o],
            variant: "Feedback",
            className: "width-full",
            primaryActionLabel: c,
            primaryActionHref: u,
            ...v,
            children: (0, t.jsxs)("div", {
                className: "flex flex-col gap-xsmall",
                children: [l && (0, t.jsx)("span", {
                    className: "text-label-medium content-emphasis",
                    children: l
                }), (0, t.jsx)("span", {
                    className: "text-body-medium text-truncate-split content-default width-full",
                    children: s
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
            onDragLeaveHandler: l,
            size: s,
            multiple: o,
            children: u,
            accept: c,
            ...d
        } = e, m = (0, r.useRef)(null), p = () => {
            m.current && m.current.click()
        }, f = e => {
            ((e instanceof Event ? e instanceof KeyboardEvent : e.nativeEvent && e.nativeEvent instanceof KeyboardEvent) ? ["Spacebar", " ", "Enter"].includes(e.key) : (console.info("The event passed in is not a keyboard event, are you using the handler in the wrong place?"), !1)) && (e.preventDefault(), p())
        }, h = u ? u(p, f, e => {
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
            e.preventDefault(), l && l()
        }) : null;
        return (0, t.jsxs)("div", {
            className: a,
            children: [h, (0, t.jsx)("input", {
                ...d,
                accept: c,
                multiple: o,
                ref: m,
                type: "file",
                size: s,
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
        l = e.i(870999),
        s = e.i(67243),
        o = e.i(522612),
        u = e.i(446475),
        c = e.i(646555),
        d = e.i(442621),
        m = e.i(779767),
        p = e.i(17829),
        f = e.i(384586),
        h = e.i(562506),
        v = e.i(890246),
        g = e.i(805499);
    let I = {
            compact: 32,
            medium: 48,
            large: 64
        },
        b = {
            compact: 12,
            medium: 16,
            large: 20
        },
        y = {
            compact: 32,
            medium: 48,
            large: 64
        },
        w = {
            compact: 4,
            medium: 6,
            large: 8
        },
        P = (0, s.f)()((e, t) => {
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
                    width: I[r],
                    height: I[r],
                    marginRight: b[r]
                },
                userBorderRadius: {
                    borderRadius: y[r]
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
        let s, {
                target: b,
                targetType: y,
                displayNameOverride: w,
                adornment: S,
                label: x,
                disabled: k,
                variant: C = "medium",
                disableLink: T = !1,
                obfuscate: A = !1,
                hideThumbnail: D = !1,
                hideSecondaryLabel: R = !1,
                textVariant: G = "primary",
                labelTooltip: U,
                secondaryLabelClassName: E
            } = e,
            {
                classes: {
                    container: q,
                    avatarContainer: M,
                    thumbnailItemContainer: L,
                    thumbnailBackground: N,
                    userBorderRadius: F,
                    nonUserBorderRadius: j,
                    itemText: O,
                    mutedText: V,
                    disabledThumbnail: B,
                    textContainer: K
                },
                cx: H
            } = P({
                variant: C
            }),
            {
                translate: z
            } = (0, a.A)(),
            _ = (0, r.useMemo)(() => y === p.f.User ? n.V.avatarHeadshot : y === p.f.Group ? n.V.groupIcon : "Ugc" === y ? n.V.assetThumbnail : n.V.universeThumbnail, [y]),
            Q = (0, r.useMemo)(() => {
                if (!T && b.id && !A) {
                    if (y === p.f.User) return g.f.getUserUrl(b.id);
                    if (y === p.f.Group) return v.f.getGroupUrl(b.id);
                    if ("Experience" === y) {
                        let e = "rootPlaceId" in b ? b.rootPlaceId : void 0;
                        return e ? h.f.getGameDetailsUrl(e) : void 0
                    }
                    if ("Ugc" === y) return f.f.getCatalogUrl(b.id)
                }
            }, [T, b, A, y]);
        w ? s = w : y === p.f.User ? s = "displayName" in b ? b.displayName : void 0 : "Ugc" !== y && (s = "name" in b ? b.name : void 0);
        let W = !w && (y === p.f.User && !("displayName" in b && b.displayName) || "Ugc" === y),
            X = (0, r.useMemo)(() => {
                let e;
                return (0, t.jsxs)(l.f, {
                    container: !0,
                    direction: "row",
                    alignItems: "center",
                    wrap: "wrap",
                    children: [W ? (0, t.jsx)(c.f, {
                        animate: !0,
                        variant: "text",
                        width: 192,
                        height: 22
                    }) : (0, t.jsxs)(l.f, {
                        container: !0,
                        direction: "row",
                        alignItems: "center",
                        wrap: "wrap",
                        columnGap: 1,
                        children: [(0, t.jsx)(i.f, {
                            className: K,
                            variant: "secondary" === G ? "body1" : "compact" === C ? "captionHeader" : "large" === C ? "h2" : "h5",
                            color: k ? "disabled" : "inherit",
                            children: A ? z("Label.Other") : s
                        }), x && x.length > 0 && (0, t.jsx)(m.f, {
                            arrow: !0,
                            title: U,
                            placement: "right",
                            enterTouchDelay: 0,
                            leaveTouchDelay: 3e3,
                            children: (0, t.jsx)(d.f, {
                                color: "secondary",
                                label: x,
                                size: "small",
                                variant: "filled"
                            })
                        })]
                    }), !R && (0, t.jsxs)(t.Fragment, {
                        children: [y === p.f.User && (0, t.jsx)(t.Fragment, {
                            children: "name" in b && !b.name ? (0, t.jsx)(c.f, {
                                animate: !0,
                                variant: "text",
                                width: 192,
                                height: 20
                            }) : (0, t.jsx)(i.f, {
                                variant: "secondary" === G ? "body2" : "captionBody",
                                className: H(K, {
                                    [V]: void 0 === E && ("secondary" === G || "compact" === C)
                                }),
                                color: k ? "disabled" : "inherit",
                                children: (e = A ? z("Label.Other") : "@".concat("name" in b ? b.name : ""), E ? (0, t.jsx)("span", {
                                    className: E,
                                    children: e
                                }) : e)
                            })
                        }), (y === p.f.Group || "Experience" === y) && (0, t.jsx)(i.f, {
                            variant: "captionBody",
                            className: H(K, {
                                [V]: void 0 === E && ("secondary" === G || "compact" === C)
                            }),
                            color: k ? "disabled" : "inherit",
                            children: E ? (0, t.jsx)("span", {
                                className: E,
                                children: A ? z("Label.Other") : b.id
                            }) : A ? z("Label.Other") : b.id
                        })]
                    })]
                })
            }, [W, s, y, b, K, k, A, z, x, R, H, V, G, C, U, E]);
        return (0, t.jsx)(l.f, {
            container: !0,
            direction: "row",
            alignItems: "center",
            wrap: "nowrap",
            justifyContent: "space-between",
            className: q,
            children: (null == b ? void 0 : b.id) === void 0 ? (0, t.jsx)(c.f, {
                animate: !0,
                variant: "rectangular",
                width: "100%",
                height: I[C]
            }) : (0, t.jsxs)(t.Fragment, {
                children: [(0, t.jsxs)(l.f, {
                    container: !0,
                    wrap: "nowrap",
                    children: [!D && (0, t.jsx)(l.f, {
                        item: !0,
                        className: L,
                        children: (0, t.jsx)(o.f, {
                            variant: "rounded",
                            alt: "avatar",
                            className: H(M, {
                                [F]: y === p.f.User,
                                [j]: y !== p.f.User,
                                [B]: k
                            }),
                            children: (0, t.jsx)(n.x, {
                                targetId: b.id,
                                type: _,
                                imgClassName: N,
                                alt: "thumbnail",
                                returnPolicy: n.X.PlaceHolder,
                                includeBackground: !1
                            })
                        })
                    }), (0, t.jsx)(l.f, {
                        container: !0,
                        direction: "column",
                        className: q,
                        children: (0, t.jsx)(l.f, {
                            item: !0,
                            children: T || A ? X : (0, t.jsx)(u.f, {
                                href: Q,
                                className: O,
                                color: "inherit",
                                children: X
                            })
                        })
                    })]
                }), (0, t.jsx)("span", {
                    className: "[display:contents]",
                    children: S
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
            fetchNextPage: l,
            fetchLimit: s = n
        } = r, o = (0, t.useMemo)(() => {
            let t = a * n;
            return e.slice(t, t + n)
        }, [e, a, n]), u = (a + 1) * s >= e.length;
        return (0, t.useEffect)(() => {
            u && i && (null == l || l())
        }, [u, i, l]), {
            currentPage: o
        }
    }], 125677), e.s(["f", 0, function(e) {
        let {
            count: r,
            initialRowsPerPage: a = 50,
            resetKey: n
        } = e, [i, l] = (0, t.useState)(0), [s, o] = (0, t.useState)(a), [u, c] = (0, t.useState)(n);
        n !== u && (c(n), l(0));
        let d = Math.max(0, Math.ceil(r / s) - 1),
            m = Math.min(i, d);
        return {
            page: m,
            rowsPerPage: s,
            onPageChange: (0, t.useCallback)((e, t) => {
                l(Math.max(0, Math.min(t, d)))
            }, [d]),
            onRowsPerPageChange: (0, t.useCallback)(e => {
                o("number" == typeof e ? e : parseInt(e.target.value, 10)), l(0)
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
        } = e, l = (0, t.useRef)(a);
        l.current = a, (0, t.useEffect)(() => {
            if (!r || n) return;
            l.current();
            let e = setInterval(() => {
                l.current()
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
        l = e.i(67243),
        s = e.i(563947);
    let o = (0, l.f)()(e => ({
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
        u = e => {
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
                children: null == (a = n.subItems) ? void 0 : a.map(e => (0, t.jsx)(u, {
                    item: e
                }, e.key))
            })
        };
    e.s(["f", 0, e => {
        let {
            header: l,
            items: c,
            icon: d,
            activeKey: m,
            defaultExpanded: p,
            headerAction: f
        } = e, {
            classes: h
        } = o(), {
            ready: v
        } = (0, a.A)();
        return v ? (0, t.jsxs)(i.f, {
            classes: {
                root: h.container
            },
            children: [l && (0, t.jsxs)(t.Fragment, {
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
                            children: l
                        })
                    }), f && (0, t.jsx)(i.f, {
                        classes: {
                            root: h.headerAction
                        },
                        children: f
                    })]
                }), (0, t.jsx)(s.f, {
                    classes: {
                        root: h.divider
                    }
                })]
            }), c.length > 0 && (0, t.jsx)(r.K, {
                selected: m,
                defaultExpanded: p,
                children: c.map(e => (0, t.jsx)(u, {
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
            refetchInterval: l = !1
        } = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {}, {
            user: s
        } = (0, r.f)(), o = null == s ? void 0 : s.id, u = null != e ? e : o;
        return (0, t.f)({
            queryKey: [...n, null != u ? u : null],
            queryFn: async () => a.f.coreContentGetCreatorEligibility({
                userId: u
            }),
            enabled: i && !!u,
            refetchInterval: l,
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
        } = (0, r.f)(), l = null == i ? void 0 : i.id, s = null != e ? e : l;
        return (0, t.f)({
            queryKey: ["publishPermissions", null != s ? s : null],
            queryFn: async () => a.f.coreContentGetCreatorPublishPermissions({
                userId: s
            }),
            enabled: n && !!s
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
        l = {
            [t.T.Private]: "Description.TierContentMaturity",
            [t.T.Trusted]: "Description.TierContentMaturity",
            [t.T.Everyone]: "Description.TierContentMaturity"
        },
        s = {
            [t.T.Trusted]: "Message.ApprovedForTrustedFriends",
            [t.T.Everyone]: "Message.ApprovedForAllAges"
        },
        o = e => e === t.T.Private || e === t.T.Trusted || e === t.T.Everyone;
    e.s(["l", 0, (e, t) => e.tierRequirements.some(e => e.tier === t && e.isRequired), "D", 0, e => {
        let u = "VN" === e.countryCode,
            c = new Set(e.notices.map(e => e.key)),
            d = c.has(t.V.CurrentTierAllowlisted),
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
            tierOrder: e.tierOrder.filter(o),
            tierLabelKeys: u ? i : a,
            tierDescriptionKeys: u ? l : n,
            requirements: m,
            approvalBannerKey: d ? s[e.currentTier] : void 0,
            showPlusEligibilityBanner: c.has(t.V.PlusEligibility),
            showParentLinkExpirationBanner: c.has(t.V.ParentLinkExpiration),
            noticeKeys: c
        }
    }], 561098)
}, 57798, e => {
    "use strict";
    var t = e.i(785517),
        r = e.i(643766),
        a = e.i(396875),
        n = e.i(629683),
        i = e.i(79187),
        l = e.i(533414),
        s = e.i(814975),
        o = e.i(881670),
        u = e.i(868505),
        c = e.i(561098);
    let d = e => e === a.V.PlusGrantEndingSoon || e === a.V.PlusGrantGracePeriod || e === a.V.PlusGrantExpired,
        m = e => {
            let {
                phase: r,
                onDismiss: l
            } = e, {
                translateWithNamespace: s
            } = (0, i.A)(), u = {
                [a.V.PlusGrantEndingSoon]: s(o.f.Home, "Description.PlusGrantLapseEnds"),
                [a.V.PlusGrantGracePeriod]: s(o.f.Home, "Description.PlusGrantLapseGrace"),
                [a.V.PlusGrantExpired]: s(o.f.Home, "Description.PlusGrantLapseEnded")
            } [r];
            return (0, t.jsx)(n.f, {
                variant: "Feedback",
                severity: r === a.V.PlusGrantExpired ? "Warning" : "Info",
                primaryActionLabel: s(o.f.Home, "Action.GetPlus"),
                primaryActionHref: r === a.V.PlusGrantEndingSoon ? "https://devforum.roblox.com/t/introducing-roblox-plus/4567894" : "https://".concat("roblox.com", "/plus"),
                closeLabel: s(o.f.Creations, "Action.Dismiss"),
                onDismiss: l,
                children: (0, t.jsx)("span", {
                    children: u
                })
            })
        },
        p = e => {
            var a;
            let {
                phase: n
            } = e, {
                user: i
            } = (0, s.f)(), [o, u] = (0, l.j)("plusGrantLapseBanner.".concat(n, ".").concat(null != (a = null == i ? void 0 : i.id) ? a : "anonymous"), !1), c = (0, r.useCallback)(() => u(!0), [u]);
            return o ? null : (0, t.jsx)("div", {
                className: "margin-bottom-[var(--gap-large)]",
                children: (0, t.jsx)(m, {
                    phase: n,
                    onDismiss: c
                })
            })
        },
        f = (0, i.K)(() => {
            let {
                data: e,
                isPending: r,
                isError: a
            } = (0, u.f)();
            if (r || a || !e) return null;
            let {
                noticeKeys: n
            } = (0, c.D)(e), i = [...n].find(d);
            return i ? (0, t.jsx)(p, {
                phase: i
            }, i) : null
        }, [o.f.Home, o.f.Creations]);
    e.s(["f", 0, f])
}, 845592, 448005, e => {
    "use strict";
    var t, r = e.i(785517),
        a = e.i(643766),
        n = e.i(445550),
        i = ((t = {}).FrontendFlagEnableModelPricingTransition = "PublicFrontendEMPT", t.FrontendFlagEnableSocialLinkCustomTitles = "PublicFrontendSLCT", t.FrontendFlagEnableAudioWavUpload = "PublicFrontendAWU", t.FrontendFlagEnableAudioFlacUpload = "PublicFrontendAFU", t.FrontendFlagEnableCreatorInsightsPage = "PublicFrontendCIP", t.FrontendFlagEnableTryAssetSocialLink = "PublicFrontendETIR", t.FrontendFlagEnableTryAssetDefaultExperience = "PublicFrontendETADE", t.FrontendFlagEnablePaidModelDependenciesModal = "PublicFrontendPMDM", t.FrontendFlagTaxonomyExperiment = "PublicFrontendTE", t.FrontendFlagUniverseBansManagerLabelUpdate = "PublicFrontendUBMLU", t.FrontendFlagEnableHiddenFromSearchVisibilityAlert = "PublicFrontendHFS", t);
    let l = Object.values(i),
        s = e => {
            let t = {};
            for (let r of l) t[r] = e(r);
            if (!l.every(e => Object.hasOwn(t, e))) throw Error("Failed to build frontend flags.");
            return t
        },
        o = s(() => !1);
    e.s(["o", 0, o, "m", 0, l, "Q", () => i, "Z", 0, s], 448005);
    let u = (0, a.createContext)(null);
    e.s(["U", 0, e => {
        let {
            children: t
        } = e, [i, c] = (0, a.useState)(o), [d, m] = (0, a.useState)(!1), p = (0, a.useCallback)(async e => {
            try {
                let t = await n.U.getFrontendFlagsValues(e),
                    r = s(e => {
                        var r, a;
                        return null != (r = null == t || null == (a = t.data) ? void 0 : a[e]) && r
                    });
                c(r)
            } catch (e) {}
        }, []);
        (0, a.useEffect)(() => {
            let e = !0,
                t = {
                    flags: [...l]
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
        return (0, r.jsx)(u.Provider, {
            value: f,
            children: t
        })
    }, "L", 0, function() {
        let e = (0, a.useContext)(u);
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
                isFetched: l,
                currentGroup: s,
                setCurrentGroup: o
            } = (0, a._)(),
            u = (0, t.useRef)(!1),
            c = (0, t.useRef)(!1),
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
            !u.current && null !== d && l && (u.current = !0, "user" === d.kind ? o(null) : m && (null == s ? void 0 : s.id) !== d.id && o(d.id))
        }, [d, l, m, s, o]);
        let p = !e.isReady;
        p || null === d || (p = "group" === d.kind ? !l || m && (null == s ? void 0 : s.id) !== d.id : !l || null !== s);
        let [f, h] = (0, t.useState)(!1);
        p || null === d || f || h(!0);
        let v = p && !f;
        return (0, t.useEffect)(() => {
            if (c.current || !e.isReady || v || void 0 === e.query.groupId && void 0 === e.query.userId) return;
            c.current = !0;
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

//# debugId=af04afdb-9f41-3265-80d1-32d418e5fbbb
//# sourceMappingURL=0o_bbk6jhm4_9.js.map