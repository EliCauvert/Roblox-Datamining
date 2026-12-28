;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "50b10e61-c13a-90e0-87b1-5d2251ebf04d")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 634130, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(120297),
        s = e.i(859726),
        i = e.i(950020),
        r = e.i(517952),
        l = e.i(179510),
        o = e.i(842769),
        c = e.i(989308),
        n = e.i(546633),
        d = e.i(785517),
        b = "Checkbox",
        [u, m] = (0, s.c)(b),
        [g, f] = u(b);

    function h(e) {
        let {
            __scopeCheckbox: a,
            checked: s,
            children: i,
            defaultChecked: l,
            disabled: o,
            form: c,
            name: n,
            onCheckedChange: u,
            required: m,
            value: f = "on",
            internal_do_not_use_render: h
        } = e, [p, x] = (0, r.f)({
            prop: s,
            defaultProp: null != l && l,
            onChange: u,
            caller: b
        }), [v, _] = t.useState(null), [k, y] = t.useState(null), q = t.useRef(!1), U = !v || !!c || !!v.closest("form"), j = {
            checked: p,
            disabled: o,
            setChecked: x,
            control: v,
            setControl: _,
            name: n,
            form: c,
            value: f,
            hasConsumerStoppedPropagationRef: q,
            required: m,
            defaultChecked: !w(l) && l,
            isFormControl: U,
            bubbleInput: k,
            setBubbleInput: y
        };
        return (0, d.jsx)(g, {
            scope: a,
            ...j,
            children: "function" == typeof h ? h(j) : i
        })
    }
    var p = "CheckboxTrigger",
        x = t.forwardRef((e, s) => {
            let {
                __scopeCheckbox: r,
                onKeyDown: l,
                onClick: o,
                ...c
            } = e, {
                control: b,
                value: u,
                disabled: m,
                checked: g,
                required: h,
                setControl: x,
                setChecked: v,
                hasConsumerStoppedPropagationRef: _,
                isFormControl: k,
                bubbleInput: y
            } = f(p, r), q = (0, a.j)(s, x), j = t.useRef(g);
            return t.useEffect(() => {
                let e = null == b ? void 0 : b.form;
                if (e) {
                    let t = () => v(j.current);
                    return e.addEventListener("reset", t), () => e.removeEventListener("reset", t)
                }
            }, [b, v]), (0, d.jsx)(n.f.button, {
                type: "button",
                role: "checkbox",
                "aria-checked": w(g) ? "mixed" : g,
                "aria-required": h,
                "data-state": U(g),
                "data-disabled": m ? "" : void 0,
                disabled: m,
                value: u,
                ...c,
                ref: q,
                onKeyDown: (0, i.f)(l, e => {
                    "Enter" === e.key && e.preventDefault()
                }),
                onClick: (0, i.f)(o, e => {
                    v(e => !!w(e) || !e), y && k && (_.current = e.isPropagationStopped(), _.current || e.stopPropagation())
                })
            })
        });
    x.displayName = p;
    var v = t.forwardRef((e, t) => {
        let {
            __scopeCheckbox: a,
            name: s,
            checked: i,
            defaultChecked: r,
            required: l,
            disabled: o,
            value: c,
            onCheckedChange: n,
            form: b,
            ...u
        } = e;
        return (0, d.jsx)(h, {
            __scopeCheckbox: a,
            checked: i,
            defaultChecked: r,
            disabled: o,
            required: l,
            onCheckedChange: n,
            name: s,
            form: b,
            value: c,
            internal_do_not_use_render: e => {
                let {
                    isFormControl: s
                } = e;
                return (0, d.jsxs)(d.Fragment, {
                    children: [(0, d.jsx)(x, {
                        ...u,
                        ref: t,
                        __scopeCheckbox: a
                    }), s && (0, d.jsx)(q, {
                        __scopeCheckbox: a
                    })]
                })
            }
        })
    });
    v.displayName = b;
    var _ = "CheckboxIndicator",
        k = t.forwardRef((e, t) => {
            let {
                __scopeCheckbox: a,
                forceMount: s,
                ...i
            } = e, r = f(_, a);
            return (0, d.jsx)(c.f, {
                present: s || w(r.checked) || !0 === r.checked,
                children: (0, d.jsx)(n.f.span, {
                    "data-state": U(r.checked),
                    "data-disabled": r.disabled ? "" : void 0,
                    ...i,
                    ref: t,
                    style: {
                        pointerEvents: "none",
                        ...e.style
                    }
                })
            })
        });
    k.displayName = _;
    var y = "CheckboxBubbleInput",
        q = t.forwardRef((e, s) => {
            let {
                __scopeCheckbox: i,
                ...r
            } = e, {
                control: c,
                hasConsumerStoppedPropagationRef: b,
                checked: u,
                defaultChecked: m,
                required: g,
                disabled: h,
                name: p,
                value: x,
                form: v,
                bubbleInput: _,
                setBubbleInput: k
            } = f(y, i), q = (0, a.j)(s, k), U = (0, l.f)(u), j = (0, o.f)(c);
            t.useEffect(() => {
                if (!_) return;
                let e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                    t = !b.current;
                if (U !== u && e) {
                    let a = new Event("click", {
                        bubbles: t
                    });
                    _.indeterminate = w(u), e.call(_, !w(u) && u), _.dispatchEvent(a)
                }
            }, [_, U, u, b]);
            let P = t.useRef(!w(u) && u);
            return (0, d.jsx)(n.f.input, {
                type: "checkbox",
                "aria-hidden": !0,
                defaultChecked: null != m ? m : P.current,
                required: g,
                disabled: h,
                name: p,
                value: x,
                form: v,
                ...r,
                tabIndex: -1,
                ref: q,
                style: {
                    ...r.style,
                    ...j,
                    position: "absolute",
                    pointerEvents: "none",
                    opacity: 0,
                    margin: 0,
                    transform: "translateX(-100%)"
                }
            })
        });

    function w(e) {
        return "indeterminate" === e
    }

    function U(e) {
        return w(e) ? "indeterminate" : e ? "checked" : "unchecked"
    }
    q.displayName = y, e.s(["S", 0, k, "F", 0, v])
}, 989308, e => {
    "use strict";
    var t = e.i(643766),
        a = e.i(120297),
        s = e.i(206350),
        i = e => {
            var i, l, o;
            let c, n, {
                    present: d,
                    children: b
                } = e,
                u = function(e) {
                    var a, i;
                    let [l, o] = t.useState(), c = t.useRef(null), n = t.useRef(e), d = t.useRef("none"), [b, u] = (a = e ? "mounted" : "unmounted", i = {
                        mounted: {
                            UNMOUNT: "unmounted",
                            ANIMATION_OUT: "unmountSuspended"
                        },
                        unmountSuspended: {
                            MOUNT: "mounted",
                            ANIMATION_END: "unmounted"
                        },
                        unmounted: {
                            MOUNT: "mounted"
                        }
                    }, t.useReducer((e, t) => {
                        let a = i[e][t];
                        return null != a ? a : e
                    }, a));
                    return t.useEffect(() => {
                        let e = r(c.current);
                        d.current = "mounted" === b ? e : "none"
                    }, [b]), (0, s.f)(() => {
                        let t = c.current,
                            a = n.current;
                        if (a !== e) {
                            let s = d.current,
                                i = r(t);
                            e ? u("MOUNT") : "none" === i || (null == t ? void 0 : t.display) === "none" ? u("UNMOUNT") : a && s !== i ? u("ANIMATION_OUT") : u("UNMOUNT"), n.current = e
                        }
                    }, [e, u]), (0, s.f)(() => {
                        if (l) {
                            var e;
                            let t, a = null != (e = l.ownerDocument.defaultView) ? e : window,
                                s = e => {
                                    let s = r(c.current).includes(CSS.escape(e.animationName));
                                    if (e.target === l && s && (u("ANIMATION_END"), !n.current)) {
                                        let e = l.style.animationFillMode;
                                        l.style.animationFillMode = "forwards", t = a.setTimeout(() => {
                                            "forwards" === l.style.animationFillMode && (l.style.animationFillMode = e)
                                        })
                                    }
                                },
                                i = e => {
                                    e.target === l && (d.current = r(c.current))
                                };
                            return l.addEventListener("animationstart", i), l.addEventListener("animationcancel", s), l.addEventListener("animationend", s), () => {
                                a.clearTimeout(t), l.removeEventListener("animationstart", i), l.removeEventListener("animationcancel", s), l.removeEventListener("animationend", s)
                            }
                        }
                        u("ANIMATION_END")
                    }, [l, u]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(b),
                        ref: t.useCallback(e => {
                            c.current = e ? getComputedStyle(e) : null, o(e)
                        }, [])
                    }
                }(d),
                m = "function" == typeof b ? b({
                    present: u.isPresent
                }) : t.Children.only(b),
                g = (0, a.j)(u.ref, (n = (c = null == (l = Object.getOwnPropertyDescriptor((i = m).props, "ref")) ? void 0 : l.get) && "isReactWarning" in c && c.isReactWarning) ? i.ref : (n = (c = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in c && c.isReactWarning) ? i.props.ref : i.props.ref || i.ref);
            return "function" == typeof b || u.isPresent ? t.cloneElement(m, {
                ref: g
            }) : null
        };

    function r(e) {
        return (null == e ? void 0 : e.animationName) || "none"
    }
    i.displayName = "Presence", e.s(["f", 0, i])
}, 687459, e => {
    "use strict";
    var t = e.i(311857);
    e.s(["f", () => t.f])
}, 695841, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/alert_dark.1spa8ixzmujxs.svg")
}, 659509, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/alert_light.3o6_fob3g_8zu.svg")
}, 124703, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/api_key_dark.1k1v6y4zm3j28.svg")
}, 932203, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/api_key_light.06t4q4202-77s.svg")
}, 759655, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/audio_dark.16razgllw2ska.svg")
}, 375920, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/audio_light.3ra073_18pbj-.svg")
}, 440714, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/avatar_setup_dark.0orjsl7i089hc.svg")
}, 174503, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/avatar_setup_light.32r86q54d7kuh.svg")
}, 968539, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/badge_dark.3m45r-3favo3f.svg")
}, 310022, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/badge_light.3fxfvj8ub7utb.svg")
}, 764454, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/bar_graph_dark.01vf9sty52re2.svg")
}, 137932, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/bar_graph_light.1iiixo_d8ur81.svg")
}, 529281, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/collaborators_dark.30gxkwssilacj.svg")
}, 483202, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/collaborators_light.3x7fovqhay1x5.svg")
}, 537904, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/decals_dark.2jpntsljojhzc.svg")
}, 247792, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/decals_light.16_gp3tnuc5p_.svg")
}, 791162, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/envelope_dark.2-ouf9shuihi4.svg")
}, 452524, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/envelope_light.1me9hqye66z7w.svg")
}, 724929, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/event_calendar_dark.3lx4_kse68by8.svg")
}, 214077, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/event_calendar_light.1pq-t84d90ty1.svg")
}, 695620, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/find_people_dark.220q6_cs04hcq.svg")
}, 89188, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/find_people_light.1gkb3pmwc8s2n.svg")
}, 56026, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/image_dark.2giew28wx4z86.svg")
}, 110349, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/image_light.0ouq8tcgpznz7.svg")
}, 521248, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/leaderboard_dark.301ypg94lbxpv.svg")
}, 617940, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/leaderboard_light.43sjz_ibwkiq_.svg")
}, 667467, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/line_chart_dark.0k7qf3mhepo6s.svg")
}, 39121, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/line_chart_light.049gcvvmai0ax.svg")
}, 72248, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/localization_dark.1ia7wat2mwyfi.svg")
}, 75514, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/localization_light.2jss_xvx2fuq0.svg")
}, 999561, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/lockSecrets_dark.0na6naigcbnkj.svg")
}, 960945, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/lockSecrets_light.0rzix2i1i13lt.svg")
}, 604913, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/makeup_look_dark.26-5-yn8598c9.svg")
}, 300847, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/makeup_look_light.0rc05t5n5al4m.svg")
}, 10871, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/managed_pricing_dark.2zdkf2-ctboa2.svg")
}, 739058, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/managed_pricing_light.0sioq_hruq1qp.svg")
}, 383875, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/meshes_dark.2tlm50ns1pq5o.svg")
}, 581511, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/meshes_light.36wh96flp2o3r.svg")
}, 340541, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/models_dark.30suu5lj5-ua5.svg")
}, 5471, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/models_light.0kiw6k3ejw-rn.svg")
}, 747665, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/models_plugins_parts_dark.3jp6jislnsqf8.svg")
}, 561654, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/models_plugins_parts_light.2nj1xhv0bfg_u.svg")
}, 87087, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/notifications_dark.2l_rf34_xo6o8.svg")
}, 250923, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/notifications_light.3p-b4rzvwwfmj.svg")
}, 887525, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/oauth_dark.42jv8--11_1i0.svg")
}, 938203, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/oauth_light.17vwiebwrn8ox.svg")
}, 619309, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/rights_manager_dark.0m7ca17sdbgim.svg")
}, 86276, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/rights_manager_light.1moaenz1cbft0.svg")
}, 245129, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/robux_dark.0adh_znay53ig.svg")
}, 852371, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/robux_light.0r27xddcy2n6m.svg")
}, 908291, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/run_dark.1sun4tvxh_arh.svg")
}, 416054, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/run_light.29f-3jyw910_v.svg")
}, 570305, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/shareLinks_dark.1l5fwuv6cgzmy.svg")
}, 147426, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/shareLinks_light.116igf-ldibmu.svg")
}, 8071, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/signin_dark.1k_gzn1-5q0ca.svg")
}, 633185, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/signin_light.1o1-jng_ct0y2.svg")
}, 45635, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/token_dark.2qy4jy9ffjhax.svg")
}, 936037, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/token_light.2xc00j5zp1q8_.svg")
}, 810710, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/trial_dark.2llr5mlhjq5fa.svg")
}, 960838, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/trial_gamepass_dark.35rtv5i112_gt.svg")
}, 963448, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/trial_gamepass_light.2wpn1oa2gkp7h.svg")
}, 46580, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/trial_light.13hip-hiizhla.svg")
}, 167478, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/video_dark.2-gdpodjtsjj3.svg")
}, 403990, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/video_game_dark.0tuxtkttj8gcu.svg")
}, 45779, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/video_game_light.3l155817mjupj.svg")
}, 795445, e => {
    e.q("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/_next/static/media/video_light.1fum3vlxctp7w.svg")
}, 128834, e => {
    "use strict";
    var t = e.i(515961),
        a = e.i(600937),
        s = e.i(511532),
        i = e.i(335020),
        r = e.i(643766),
        l = e.i(634130);
    let o = {
            XSmall: "size-400",
            Small: "size-500",
            Medium: "size-600",
            Large: "size-600"
        },
        c = {
            XSmall: "",
            Small: "",
            Medium: "",
            Large: "padding-y-xxsmall"
        },
        n = {
            XSmall: "text-body-small",
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        d = {
            XSmall: "",
            Small: "padding-top-xxsmall",
            Medium: "padding-top-xxsmall",
            Large: "padding-top-xxsmall"
        };
    e.s(["f", 0, e => {
        var b, u, m, g;
        let {
            label: f,
            className: h,
            isChecked: p,
            isDisabled: x,
            size: v,
            hint: _,
            placement: k,
            onCheckedChange: y,
            id: q,
            "aria-describedby": w,
            ...U
        } = e, j = (0, r.useContext)(s.i), P = null != (b = null != (u = null == j ? void 0 : j.size) ? u : v) ? b : "Medium", E = null != (m = null != (g = null == j ? void 0 : j.placement) ? g : k) ? m : "Start", N = x || (null == j ? void 0 : j.isDisabled), S = (0, a.f)(), L = q || S, A = j && f && _ ? "".concat(L, "Hint") : void 0, C = f && r.default.createElement("label", {
            htmlFor: L,
            className: (0, i.U)("flex flex-col grow-1 gap-xsmall", !N && "cursor-pointer")
        }, r.default.createElement("span", {
            className: (0, i.U)(n[P], d[P], "content-emphasis")
        }, f), _ && r.default.createElement("span", {
            id: A,
            className: (0, i.U)(j ? n[P] : "text-body-medium", "content-default")
        }, _));
        return r.default.createElement("div", {
            className: (0, i.U)("foundation-web-checkbox flex gap-medium", N && "opacity-[0.5]", !N && "cursor-pointer", h)
        }, "End" === E && C, r.default.createElement("div", {
            className: (0, i.U)(c[P])
        }, r.default.createElement(l.F, {
            "data-slot": "checkbox",
            className: (0, i.U)(o[P], t.Y, !N && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
            id: L,
            checked: p,
            disabled: N,
            onCheckedChange: y,
            "aria-label": f,
            "aria-describedby": [w, A].filter(Boolean).join(" ") || void 0,
            ...U
        }, r.default.createElement(t.v, null), r.default.createElement(l.S, {
            "data-slot": "checkbox-indicator",
            className: (0, i.U)(o[P], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
        }))), "Start" === E && C)
    }])
}, 798251, e => {
    "use strict";
    var t = e.i(335020),
        a = e.i(643766),
        s = e.i(637068);
    let i = new Set(["_self", "_parent", "_top"]),
        r = {
            Small: "text-body-small",
            Medium: "text-body-medium",
            Large: "text-body-large"
        },
        l = {
            Standard: "content-emphasis",
            Emphasis: "content-emphasis",
            Inverse: "content-inverse-default"
        },
        o = (0, a.forwardRef)((e, o) => {
            var c, n, d;
            let {
                children: b,
                className: u,
                size: m,
                color: g = "Emphasis",
                variant: f = "Standalone",
                underline: h = "hover",
                isExternal: p,
                asChild: x,
                ...v
            } = e, _ = (n = null != (c = v.as) ? c : "a", d = "button" === v.as ? void 0 : v.target, void 0 !== p ? p : "button" !== n && void 0 !== d && !i.has(d)), k = (0, t.U)("foundation-web-link", "button" === v.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === f || _) && "inline-flex items-center gap-xsmall", void 0 !== m && r[m], l[g], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", u), y = _ ? a.default.createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: (0, t.U)("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
            }) : null;
            if (x) {
                let {
                    as: e,
                    ...t
                } = v, i = a.default.Children.only(b);
                return a.default.isValidElement(i) ? a.default.createElement(s.M, {
                    ref: o,
                    ...t,
                    className: k
                }, a.default.cloneElement(i, {}, a.default.createElement(a.default.Fragment, null, i.props.children, y))) : null
            }
            if ("button" === v.as) {
                let {
                    as: e,
                    type: t,
                    ...s
                } = v;
                return a.default.createElement("button", {
                    ref: o,
                    type: null != t ? t : "button",
                    ...s,
                    className: k
                }, b, y)
            }
            let {
                as: q,
                ...w
            } = v;
            return a.default.createElement("a", {
                ref: o,
                ...w,
                className: k
            }, b, y)
        });
    o.displayName = "Link", e.s(["f", 0, o])
}, 511532, e => {
    "use strict";
    var t = e.i(643766);
    let a = (0, t.createContext)(null),
        s = (0, t.createContext)(null),
        i = (0, t.createContext)(null);
    e.s(["i", 0, a, "f", 0, i, "U", 0, s])
}, 719392, e => {
    "use strict";
    var t = e.i(463146);

    function a(e, t) {
        let {
            pages: a,
            pageParams: s
        } = t, i = a.length - 1;
        return a.length > 0 ? e.getNextPageParam(a[i], a, s[i], s) : void 0
    }

    function s(e, t) {
        var a;
        let {
            pages: s,
            pageParams: i
        } = t;
        return s.length > 0 ? null == (a = e.getPreviousPageParam) ? void 0 : a.call(e, s[0], s, i[0], i) : void 0
    }
    e.s(["B", 0, function(e, t) {
        return !!t && null != a(e, t)
    }, "u", 0, function(e, t) {
        return !!t && !!e.getPreviousPageParam && null != s(e, t)
    }, "T", 0, function(e) {
        return {
            onFetch: (i, r) => {
                var l, o, c, n, d;
                let b = i.options,
                    u = null == (c = i.fetchOptions) || null == (o = c.meta) || null == (l = o.fetchMore) ? void 0 : l.direction,
                    m = (null == (n = i.state.data) ? void 0 : n.pages) || [],
                    g = (null == (d = i.state.data) ? void 0 : d.pageParams) || [],
                    f = {
                        pages: [],
                        pageParams: []
                    },
                    h = 0,
                    p = async () => {
                        let r = !1,
                            l = (0, t.W)(i.options, i.fetchOptions),
                            o = async (e, a, s) => {
                                let o;
                                if (r) return Promise.reject();
                                if (null == a && e.pages.length) return Promise.resolve(e);
                                let c = (Object.defineProperty(o = {
                                        client: i.client,
                                        queryKey: i.queryKey,
                                        pageParam: a,
                                        direction: s ? "backward" : "forward",
                                        meta: i.options.meta
                                    }, "signal", {
                                        enumerable: !0,
                                        get: () => (i.signal.aborted ? r = !0 : i.signal.addEventListener("abort", () => {
                                            r = !0
                                        }), i.signal)
                                    }), o),
                                    n = await l(c),
                                    {
                                        maxPages: d
                                    } = i.options,
                                    b = s ? t.R : t.E;
                                return {
                                    pages: b(e.pages, n, d),
                                    pageParams: b(e.pageParams, a, d)
                                }
                            };
                        if (u && m.length) {
                            let e = "backward" === u,
                                t = {
                                    pages: m,
                                    pageParams: g
                                },
                                i = (e ? s : a)(b, t);
                            f = await o(t, i, e)
                        } else {
                            let t = null != e ? e : m.length;
                            do {
                                var c;
                                let e = 0 === h ? null != (c = g[0]) ? c : b.initialPageParam : a(b, f);
                                if (h > 0 && null == e) break;
                                f = await o(f, e), h++
                            } while (h < t)
                        }
                        return f
                    };
                i.options.persister ? i.fetchFn = () => {
                    var e, t;
                    return null == (e = (t = i.options).persister) ? void 0 : e.call(t, p, {
                        client: i.client,
                        queryKey: i.queryKey,
                        meta: i.options.meta,
                        signal: i.signal
                    }, r)
                } : i.fetchFn = p
            }
        }
    }])
}, 900496, e => {
    "use strict";
    var t = e.i(230699),
        a = e.i(719392),
        s = class extends t.f {
            bindMethods() {
                super.bindMethods(), this.fetchNextPage = this.fetchNextPage.bind(this), this.fetchPreviousPage = this.fetchPreviousPage.bind(this)
            }
            setOptions(e) {
                super.setOptions({
                    ...e,
                    behavior: (0, a.T)()
                })
            }
            getOptimisticResult(e) {
                return e.behavior = (0, a.T)(), super.getOptimisticResult(e)
            }
            fetchNextPage(e) {
                return this.fetch({
                    ...e,
                    meta: {
                        fetchMore: {
                            direction: "forward"
                        }
                    }
                })
            }
            fetchPreviousPage(e) {
                return this.fetch({
                    ...e,
                    meta: {
                        fetchMore: {
                            direction: "backward"
                        }
                    }
                })
            }
            createResult(e, t) {
                var s, i;
                let {
                    state: r
                } = e, l = super.createResult(e, t), {
                    isFetching: o,
                    isRefetching: c,
                    isError: n,
                    isRefetchError: d
                } = l, b = null == (i = r.fetchMeta) || null == (s = i.fetchMore) ? void 0 : s.direction, u = n && "forward" === b, m = o && "forward" === b, g = n && "backward" === b, f = o && "backward" === b;
                return {
                    ...l,
                    fetchNextPage: this.fetchNextPage,
                    fetchPreviousPage: this.fetchPreviousPage,
                    hasNextPage: (0, a.B)(t, r.data),
                    hasPreviousPage: (0, a.u)(t, r.data),
                    isFetchNextPageError: u,
                    isFetchingNextPage: m,
                    isFetchPreviousPageError: g,
                    isFetchingPreviousPage: f,
                    isRefetchError: d && !u && !g,
                    isRefetching: c && !m && !f
                }
            }
            constructor(e, t) {
                super(e, t)
            }
        },
        i = e.i(154152);
    e.s(["f", 0, function(e, t) {
        return (0, i.f)(e, s, t)
    }], 900496)
}, 406407, e => {
    "use strict";
    let t = (0, e.i(366157).f)({
        namespace: "advertiser-publisher-experience",
        name: "adsActivityAnnotationsEnabled",
        defaultValue: !1
    });
    e.s(["f", 0, t])
}, 886525, e => {
    "use strict";
    let t = (0, e.i(366157).f)({
        namespace: "game-engine-streaming",
        name: "enableExperienceLaunchTimeChart",
        defaultValue: !1
    });
    e.s(["f", 0, t])
}, 998683, e => {
    "use strict";
    var t = e.i(805290),
        a = e.i(658867),
        s = e.i(272593);
    let i = new class {
        async getLocale(e) {
            return this.localeApi.v1LocalesGet(e)
        }
        async getUserLocalizationLocusSupportedLocales() {
            return this.localeApi.v1LocalesUserLocalizationLocusSupportedLocalesGet()
        }
        async getSupportedLocalesForCreators(e) {
            return this.localeApi.v1LocalesSupportedLocalesForCreatorsGet(e)
        }
        async getSupportedLocalesForFeature(e) {
            return this.localeApi.v1LocalesSupportedLocalesForFeatureGet(e)
        }
        constructor() {
            (0, t._)(this, "localeApi", void 0), this.localeApi = new a.J((0, s.f)("locale", "bedev1"))
        }
    };
    e.s(["f", 0, i])
}, 493924, 938429, 321623, e => {
    "use strict";
    var t = e.i(785517),
        a = e.i(47277),
        s = e.i(67243),
        i = e.i(776344),
        r = e.i(462863),
        l = e.i(124703),
        o = e.i(932203),
        c = e.i(759655),
        n = e.i(375920),
        d = e.i(440714),
        b = e.i(174503),
        u = e.i(968539),
        m = e.i(310022),
        g = e.i(764454),
        f = e.i(137932),
        h = e.i(529281),
        p = e.i(483202),
        x = e.i(537904),
        v = e.i(247792),
        _ = e.i(791162),
        k = e.i(452524),
        y = e.i(724929),
        q = e.i(214077),
        w = e.i(695620),
        U = e.i(89188),
        j = e.i(56026),
        P = e.i(110349),
        E = e.i(521248),
        N = e.i(617940),
        S = e.i(667467),
        L = e.i(39121),
        A = e.i(72248),
        C = e.i(75514),
        D = e.i(999561),
        O = e.i(960945),
        T = e.i(604913),
        R = e.i(300847),
        z = e.i(10871),
        M = e.i(739058),
        F = e.i(383875),
        I = e.i(581511),
        B = e.i(340541),
        K = e.i(5471),
        G = e.i(747665),
        W = e.i(561654),
        H = e.i(87087),
        V = e.i(250923),
        X = e.i(887525),
        J = e.i(938203),
        Y = e.i(619309),
        Q = e.i(86276),
        Z = e.i(245129),
        $ = e.i(852371),
        ee = e.i(908291),
        et = e.i(416054),
        ea = e.i(570305),
        es = e.i(147426),
        ei = e.i(8071),
        er = e.i(633185),
        el = e.i(45635),
        eo = e.i(936037),
        ec = e.i(810710),
        en = e.i(960838),
        ed = e.i(963448),
        eb = e.i(46580),
        eu = e.i(167478),
        em = e.i(403990),
        eg = e.i(45779),
        ef = e.i(795445);
    let eh = {
        secrets: {
            light: O.default,
            dark: D.default
        },
        noPermissions: {
            light: O.default,
            dark: D.default
        },
        notifications: {
            light: V.default,
            dark: H.default
        },
        experiences: {
            light: eg.default,
            dark: em.default
        },
        shareLinks: {
            light: es.default,
            dark: ea.default
        },
        eventsAndUpdates: {
            light: q.default,
            dark: y.default
        },
        avatarItem: {
            light: b.default,
            dark: d.default
        },
        models: {
            light: K.default,
            dark: B.default
        },
        plugins: {
            light: W.default,
            dark: G.default
        },
        audio: {
            light: n.default,
            dark: c.default
        },
        decals: {
            light: v.default,
            dark: x.default
        },
        images: {
            light: P.default,
            dark: j.default
        },
        videos: {
            light: ef.default,
            dark: eu.default
        },
        meshes: {
            light: I.default,
            dark: F.default
        },
        animations: {
            light: et.default,
            dark: ee.default
        },
        textDocuments: {
            light: k.default,
            dark: _.default
        },
        noUsers: {
            light: p.default,
            dark: h.default
        },
        localization: {
            light: C.default,
            dark: A.default
        },
        rightsManager: {
            light: Q.default,
            dark: Y.default
        },
        tokens: {
            light: eo.default,
            dark: el.default
        },
        chart: {
            light: L.default,
            dark: S.default
        },
        badge: {
            light: m.default,
            dark: u.default
        },
        apiKeys: {
            light: o.default,
            dark: l.default
        },
        signin: {
            light: er.default,
            dark: ei.default
        },
        oAuthApps: {
            light: J.default,
            dark: X.default
        },
        makeupLooks: {
            light: R.default,
            dark: T.default
        },
        barGraph: {
            light: f.default,
            dark: g.default
        },
        leaderboard: {
            light: N.default,
            dark: E.default
        },
        findPeople: {
            light: U.default,
            dark: w.default
        },
        managedPricing: {
            light: M.default,
            dark: z.default
        },
        robux: {
            light: $.default,
            dark: Z.default
        },
        trial: {
            light: eb.default,
            dark: ec.default
        },
        trialGamepass: {
            light: ed.default,
            dark: en.default
        }
    };
    e.s(["f", 0, eh], 938429);
    let ep = "".concat("https://assets.create.roblox.com/7e7c15cb49553a0fd421914055dd1b5b0f3b0b44/assets", "/spot_illustrations"),
        ex = {
            small: {
                analytics: "".concat(ep, "/small/analytics.svg"),
                animations: "".concat(ep, "/small/animations.svg"),
                audio: "".concat(ep, "/small/audio.svg"),
                audioLight: "".concat(ep, "/small/audio_light.svg"),
                audioDark: "".concat(ep, "/small/audio_dark.svg"),
                avatarItem: "".concat(ep, "/small/avatar_item.svg"),
                beginSearch: "".concat(ep, "/small/beginSearch.svg"),
                creatorStore: "".concat(ep, "/small/creator_store.svg"),
                decals: "".concat(ep, "/small/decals.svg"),
                events: "".concat(ep, "/small/events.svg"),
                experiences: "".concat(ep, "/small/experiences.svg"),
                images: "".concat(ep, "/small/images.svg"),
                meshes: "".concat(ep, "/small/meshes.svg"),
                models: "".concat(ep, "/small/models.svg"),
                plugins: "".concat(ep, "/small/plugins.svg"),
                script: "".concat(ep, "/small/script.svg"),
                song: "".concat(ep, "/small/song.svg"),
                musicNote: "".concat(ep, "/small/audio_music_note.svg"),
                noUsers: "".concat(ep, "/small/no_users.svg"),
                user: "".concat(ep, "/small/user.svg"),
                users: "".concat(ep, "/small/users.svg"),
                videos: "".concat(ep, "/small/videos.svg"),
                search: "".concat(ep, "/small/search.svg"),
                oof: "".concat(ep, "/small/oof.svg"),
                download: "".concat(ep, "/small/download.svg"),
                attributes: "".concat(ep, "/small/attributes.svg"),
                matchmakingSimulation: "".concat(ep, "/small/matchmaking_simulation.svg")
            },
            large: {
                apiKeys: "".concat(ep, "/large/api_keys.svg"),
                localization: "".concat(ep, "/large/localization.svg"),
                noPermissions: "".concat(ep, "/large/no_permissions.svg"),
                oAuthApps: "".concat(ep, "/large/oauth_apps.svg"),
                rights: "".concat(ep, "/large/rights.svg"),
                secrets: "".concat(ep, "/large/secrets.svg"),
                shareLinks: "".concat(ep, "/large/share_links.svg"),
                configurations: "".concat(ep, "/large/configurations.svg"),
                experienceConfigs: "".concat(ep, "/large/experience_configs.svg"),
                emptyExperiments: "".concat(ep, "/large/empty_experiments.svg")
            }
        };
    e.s(["f", 0, ex], 321623);
    let ev = (0, s.f)()(() => ({
            smallContainer: {
                margin: "48px 0",
                padding: "0 24px",
                width: "100%"
            },
            largeContainer: {
                margin: "100px 0",
                width: "100%"
            },
            smallText: {
                gap: 6,
                maxWidth: 510,
                marginBottom: 16
            },
            largeText: {
                gap: 6,
                maxWidth: 480,
                marginBottom: 24
            }
        })),
        e_ = e => {
            let {
                illustration: a,
                size: s = "large"
            } = e, i = a && eh[a];
            if (i) return (0, t.jsx)(r.f, {
                lightSrc: i.light,
                darkSrc: i.dark,
                alt: a
            });
            let l = a ? ex[s][a] : null;
            return l && (0, t.jsx)("img", {
                height: "large" === s ? 240 : 96,
                width: "large" === s ? 320 : 96,
                src: l,
                alt: a
            })
        },
        ek = e => {
            let {
                children: s,
                title: r,
                description: l,
                size: o = "large",
                illustration: c
            } = e, {
                classes: {
                    smallContainer: n,
                    largeContainer: d,
                    smallText: b,
                    largeText: u
                },
                cx: m
            } = ev();
            return (0, t.jsxs)(i.U, {
                classes: {
                    root: m({
                        [n]: "small" === o,
                        [d]: "large" === o
                    })
                },
                flexDirection: "column",
                alignItems: "center",
                children: [(0, t.jsx)(e_, {
                    illustration: c,
                    size: o
                }), (0, t.jsxs)(i.U, {
                    classes: {
                        root: m({
                            [b]: "small" === o,
                            [u]: "large" === o
                        })
                    },
                    flexDirection: "column",
                    alignItems: "center",
                    children: [(0, t.jsx)(a.f, {
                        textAlign: "center",
                        variant: "h4",
                        color: "primary",
                        children: r
                    }), l && (0, t.jsx)(a.f, {
                        textAlign: "center",
                        color: "secondary",
                        children: l
                    })]
                }), s]
            })
        };
    ek.displayName = "EmptyState", e.s(["C", 0, e_, "U", 0, ek], 493924)
}, 599306, e => {
    "use strict";
    var t = e.i(785517),
        a = e.i(870999),
        s = e.i(534516);
    let i = (0, e.i(67243).f)()({
        root: {
            flexGrow: 1,
            width: "100%",
            height: "100%",
            minHeight: 200
        }
    });
    e.s(["f", 0, () => {
        let {
            classes: {
                root: e
            }
        } = i();
        return (0, t.jsx)(a.f, {
            classes: {
                root: e
            },
            container: !0,
            justifyContent: "center",
            alignItems: "center",
            children: (0, t.jsx)(s.f, {})
        })
    }], 599306)
}, 733801, e => {
    "use strict";
    var t = e.i(785517),
        a = e.i(643766),
        s = e.i(341260),
        i = e.i(252842),
        r = e.i(695841),
        l = e.i(659509),
        o = e.i(79187),
        c = e.i(870999),
        n = e.i(47277),
        d = e.i(433285),
        b = e.i(889311),
        u = e.i(776344),
        m = e.i(462863),
        g = e.i(823062),
        f = e.i(881670),
        h = e.i(729055),
        p = e.i(812073),
        x = e.i(732084),
        v = e.i(191685),
        _ = e.i(726474),
        k = e.i(478137),
        y = e.i(514626),
        q = e.i(221773);
    e.s(["app", 0, y, "blog", 0, p, "creatorHub", 0, _, "events", 0, x, "getUrlForItemType", () => h.f, "studio", 0, k, "terms", 0, q, "www", 0, v], 32384);
    var w = e.i(32384),
        U = e.i(584147);
    let j = (0, e.i(67243).f)()(() => ({
            background: {
                marginTop: 68,
                marginBottom: 68
            },
            description: {
                marginTop: 6
            },
            button: {
                marginTop: 24
            }
        })),
        {
            creatorHub: {
                creatorStore: P
            }
        } = w,
        E = (0, o.K)(() => {
            let {
                translate: e,
                translateHTML: f
            } = (0, o.A)(), {
                unifiedLogger: h
            } = (0, g.X)(), {
                classes: {
                    description: p,
                    background: x,
                    button: v
                }
            } = j(), {
                asPath: _
            } = (0, s.useRouter)(), {
                headingKey: k,
                descriptionKey: y
            } = U.f[i.R.NOT_FOUND], [q, w] = (0, a.useMemo)(() => _.startsWith("/store") ? ["Label.CreatorStore", P.getUrl()] : _.startsWith("/talent") ? ["Label.TalentHub", "".concat("https://create.roblox.com", "/talent")] : _.startsWith("/docs") ? ["Label.Documentation", "".concat("https://create.roblox.com", "/docs")] : ["Label.CreatorHub", "/"], [_]);
            (0, a.useEffect)(() => {
                h.logImpressionEvent({
                    eventName: b.f.PageNotFound,
                    parameters: {
                        pathname: _,
                        productName: q,
                        productLink: w
                    }
                })
            }, [h, _, q, w]);
            let E = (0, a.useCallback)(() => {
                h.logClickEvent({
                    eventName: b.f.PageNotFoundReturnButtonClick,
                    parameters: {
                        pathname: _,
                        productName: q,
                        productLink: w
                    }
                })
            }, [h, _, q, w]);
            return (0, t.jsxs)(c.f, {
                container: !0,
                classes: {
                    root: x
                },
                direction: "column",
                alignItems: "center",
                children: [(0, t.jsx)(c.f, {
                    container: !0,
                    item: !0,
                    justifyContent: "center",
                    children: (0, t.jsx)(m.f, {
                        lightSrc: l.default,
                        darkSrc: r.default,
                        alt: "Error Illustration"
                    })
                }), (0, t.jsxs)(u.f, {
                    flexDirection: "column",
                    alignItems: "center",
                    children: [(0, t.jsx)(n.f, {
                        variant: "h4",
                        align: "center",
                        children: f(y)
                    }), (0, t.jsx)(n.f, {
                        classes: {
                            root: p
                        },
                        color: "secondary",
                        align: "center",
                        children: f(k)
                    }), (0, t.jsx)(d.f, {
                        classes: {
                            root: v
                        },
                        color: "primary",
                        href: w,
                        variant: "contained",
                        onClick: E,
                        children: e("Action.ReturnToProduct1", {
                            productLink: e(q)
                        })
                    })]
                })]
            })
        }, [f.f.Error]);
    e.s(["f", 0, E], 733801)
}, 584147, e => {
    "use strict";
    e.s(["f", 0, {
        400: {
            headingKey: "Heading.BadRequest",
            descriptionKey: "Description.BadRequest"
        },
        404: {
            headingKey: "Heading.PageNotFound",
            descriptionKey: "Description.PageNotFound"
        },
        403: {
            headingKey: "Heading.AccessDenied",
            descriptionKey: "Description.AccessDenied"
        }
    }])
}, 514626, e => {
    "use strict";
    var t = e.i(191685);
    e.s(["getEventUrl", 0, e => "https://ro.blox.com/Ebh5?pid=share&is_retargeting=true&af_dp=roblox%3A%2F%2Fnavigation%2Fevent_details%3Feventid%3D".concat(e, "&&af_web_dp=https%3A%2F%2Fwww.roblox.com%2Fevents%2F").concat(e), "getGameDetailsUrl", 0, (e, a) => {
        let s = new URLSearchParams({
            af_dp: "roblox://navigation/game_details?gameId=".concat(e),
            af_web_dp: t.getGameDetailsUrl(a)
        });
        return "".concat("https://ro.blox.com/Ebh5", "?").concat(s)
    }])
}, 812073, e => {
    "use strict";
    let t = "https://blog.".concat("roblox.com");
    e.s(["getUrl", 0, () => t])
}, 732084, e => {
    "use strict";
    let t = "https://events.".concat("roblox.com");
    e.s(["getUrl", 0, () => t])
}, 729055, e => {
    "use strict";
    var t = e.i(251622),
        a = e.i(514626),
        s = e.i(726474),
        i = e.i(191685);
    e.i(812073), e.i(732084), e.i(478137), e.i(221773), e.s(["f", 0, (e, r) => {
        switch (e) {
            case t.U.Game:
                return i.getGameDetailsUrl(r);
            case t.U.LibraryAsset:
                return s.creatorStore.getAssetUrl(r);
            case t.U.CatalogAsset:
                return i.getCatalogUrl(r);
            case t.U.Badge:
                return i.getBadgeUrl(r);
            case t.U.GamePass:
                return i.getGamePassUrl(r);
            case t.U.Event:
                return a.getEventUrl(r);
            case t.U.Bundle:
                return i.getBundleUrl(r);
            case t.U.Look:
                return i.getLookUrl(r);
            default:
                return null
        }
    }])
}, 478137, e => {
    "use strict";
    var t = e.i(252842);
    let a = "https://setup.rbxcdn.com",
        {
            windowsDownloadURL: s,
            macOSDownloadURL: i
        } = {
            windowsDownloadURL: "".concat(a, "/RobloxStudioInstaller.exe"),
            macOSDownloadURL: "".concat(a, "/mac/RobloxStudio.dmg")
        };
    e.s(["getDownloadUrl", 0, () => {
        let e = (0, t.W)();
        if (null === e) return null;
        switch (e) {
            case t.o.Windows:
                return s;
            case t.o.macOS:
                return i;
            case t.o.Linux:
            case t.o.Unix:
            case t.o.iOS:
            case t.o.Android:
            case t.o.Unknown:
            default:
                return null
        }
    }], 478137)
}, 221773, e => {
    "use strict";
    var t = e.i(260022);
    e.s(["getAccountVerificationUrl", 0, () => (0, t.h)("accountVerificationUrl", "production", "global"), "getAssetDistributionUrl", 0, () => (0, t.h)("robloxCommunityStandardsUrl", "production", "global"), "getAudioDistributionOnboardingLegalAgreementUrl", 0, () => (0, t.h)("audioUploadLicenseAgreementUrl", "production", "global"), "getAudioThumbnailModerationUrl", 0, () => (0, t.h)("audioThumbnailModerationUrl", "production", "global"), "getDataCollectionUrl", 0, () => (0, t.h)("dataCollectionOptInUrl", "production", "global"), "getGameDetailsPageDocsUrl", 0, () => (0, t.h)("gameDetailsPageDocsUrl", "production", "global"), "getSellerOnboardingLegalAgreementUrl", 0, () => (0, t.h)("creatorStoreTermsOfUseUrl", "production", "global"), "getSongEligibilityDocsUrl", 0, () => (0, t.h)("songEligibilityDocsUrl", "production", "global")])
}]);

//# debugId=50b10e61-c13a-90e0-87b1-5d2251ebf04d
//# sourceMappingURL=0aae-wjrh2u0w.js.map