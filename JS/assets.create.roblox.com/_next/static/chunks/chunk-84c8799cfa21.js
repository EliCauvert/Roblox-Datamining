;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "9600f195-36a7-040b-6dc4-2479714966e9")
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
        u = "Checkbox",
        [m, g] = (0, s.c)(u),
        [f, b] = m(u);

    function h(e) {
        let {
            __scopeCheckbox: a,
            checked: s,
            children: i,
            defaultChecked: l,
            disabled: o,
            form: c,
            name: n,
            onCheckedChange: m,
            required: g,
            value: b = "on",
            internal_do_not_use_render: h
        } = e, [p, x] = (0, r.f)({
            prop: s,
            defaultProp: null != l && l,
            onChange: m,
            caller: u
        }), [v, _] = t.useState(null), [k, y] = t.useState(null), q = t.useRef(!1), U = !v || !!c || !!v.closest("form"), j = {
            checked: p,
            disabled: o,
            setChecked: x,
            control: v,
            setControl: _,
            name: n,
            form: c,
            value: b,
            hasConsumerStoppedPropagationRef: q,
            required: g,
            defaultChecked: !w(l) && l,
            isFormControl: U,
            bubbleInput: k,
            setBubbleInput: y
        };
        return (0, d.jsx)(f, {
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
                control: u,
                value: m,
                disabled: g,
                checked: f,
                required: h,
                setControl: x,
                setChecked: v,
                hasConsumerStoppedPropagationRef: _,
                isFormControl: k,
                bubbleInput: y
            } = b(p, r), q = (0, a.j)(s, x), j = t.useRef(f);
            return t.useEffect(() => {
                let e = null == u ? void 0 : u.form;
                if (e) {
                    let t = () => v(j.current);
                    return e.addEventListener("reset", t), () => e.removeEventListener("reset", t)
                }
            }, [u, v]), (0, d.jsx)(n.f.button, {
                type: "button",
                role: "checkbox",
                "aria-checked": w(f) ? "mixed" : f,
                "aria-required": h,
                "data-state": U(f),
                "data-disabled": g ? "" : void 0,
                disabled: g,
                value: m,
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
            form: u,
            ...m
        } = e;
        return (0, d.jsx)(h, {
            __scopeCheckbox: a,
            checked: i,
            defaultChecked: r,
            disabled: o,
            required: l,
            onCheckedChange: n,
            name: s,
            form: u,
            value: c,
            internal_do_not_use_render: e => {
                let {
                    isFormControl: s
                } = e;
                return (0, d.jsxs)(d.Fragment, {
                    children: [(0, d.jsx)(x, {
                        ...m,
                        ref: t,
                        __scopeCheckbox: a
                    }), s && (0, d.jsx)(q, {
                        __scopeCheckbox: a
                    })]
                })
            }
        })
    });
    v.displayName = u;
    var _ = "CheckboxIndicator",
        k = t.forwardRef((e, t) => {
            let {
                __scopeCheckbox: a,
                forceMount: s,
                ...i
            } = e, r = b(_, a);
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
                hasConsumerStoppedPropagationRef: u,
                checked: m,
                defaultChecked: g,
                required: f,
                disabled: h,
                name: p,
                value: x,
                form: v,
                bubbleInput: _,
                setBubbleInput: k
            } = b(y, i), q = (0, a.j)(s, k), U = (0, l.f)(m), j = (0, o.f)(c);
            t.useEffect(() => {
                if (!_) return;
                let e = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                    t = !u.current;
                if (U !== m && e) {
                    let a = new Event("click", {
                        bubbles: t
                    });
                    _.indeterminate = w(m), e.call(_, !w(m) && m), _.dispatchEvent(a)
                }
            }, [_, U, m, u]);
            let P = t.useRef(!w(m) && m);
            return (0, d.jsx)(n.f.input, {
                type: "checkbox",
                "aria-hidden": !0,
                defaultChecked: null != g ? g : P.current,
                required: f,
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
                    children: u
                } = e,
                m = function(e) {
                    var a, i;
                    let [l, o] = t.useState(), c = t.useRef(null), n = t.useRef(e), d = t.useRef("none"), [u, m] = (a = e ? "mounted" : "unmounted", i = {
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
                        d.current = "mounted" === u ? e : "none"
                    }, [u]), (0, s.f)(() => {
                        let t = c.current,
                            a = n.current;
                        if (a !== e) {
                            let s = d.current,
                                i = r(t);
                            e ? m("MOUNT") : "none" === i || (null == t ? void 0 : t.display) === "none" ? m("UNMOUNT") : a && s !== i ? m("ANIMATION_OUT") : m("UNMOUNT"), n.current = e
                        }
                    }, [e, m]), (0, s.f)(() => {
                        if (l) {
                            var e;
                            let t, a = null != (e = l.ownerDocument.defaultView) ? e : window,
                                s = e => {
                                    let s = r(c.current).includes(CSS.escape(e.animationName));
                                    if (e.target === l && s && (m("ANIMATION_END"), !n.current)) {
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
                        m("ANIMATION_END")
                    }, [l, m]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(u),
                        ref: t.useCallback(e => {
                            c.current = e ? getComputedStyle(e) : null, o(e)
                        }, [])
                    }
                }(d),
                g = "function" == typeof u ? u({
                    present: m.isPresent
                }) : t.Children.only(u),
                f = (0, a.j)(m.ref, (n = (c = null == (l = Object.getOwnPropertyDescriptor((i = g).props, "ref")) ? void 0 : l.get) && "isReactWarning" in c && c.isReactWarning) ? i.ref : (n = (c = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in c && c.isReactWarning) ? i.props.ref : i.props.ref || i.ref);
            return "function" == typeof u || m.isPresent ? t.cloneElement(g, {
                ref: f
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
}, 593913, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/alert_dark.1spa8ixzmujxs.svg")
}, 343352, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/alert_light.3o6_fob3g_8zu.svg")
}, 727577, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/api_key_dark.1k1v6y4zm3j28.svg")
}, 156713, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/api_key_light.06t4q4202-77s.svg")
}, 926125, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/audio_dark.16razgllw2ska.svg")
}, 632586, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/audio_light.3ra073_18pbj-.svg")
}, 313456, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/avatar_setup_dark.0orjsl7i089hc.svg")
}, 897219, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/avatar_setup_light.32r86q54d7kuh.svg")
}, 440957, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/badge_dark.3m45r-3favo3f.svg")
}, 229254, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/badge_light.3fxfvj8ub7utb.svg")
}, 816684, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/bar_graph_dark.01vf9sty52re2.svg")
}, 602680, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/bar_graph_light.1iiixo_d8ur81.svg")
}, 412194, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/collaborators_dark.30gxkwssilacj.svg")
}, 920555, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/collaborators_light.3x7fovqhay1x5.svg")
}, 260216, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/cube_dark.3n42l4nmf1m_1.svg")
}, 873948, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/cube_light.1z7euijbyybxn.svg")
}, 723362, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/decals_dark.2jpntsljojhzc.svg")
}, 178127, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/decals_light.16_gp3tnuc5p_.svg")
}, 993088, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/envelope_dark.2-ouf9shuihi4.svg")
}, 539127, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/envelope_light.1me9hqye66z7w.svg")
}, 506964, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/event_calendar_dark.3lx4_kse68by8.svg")
}, 539709, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/event_calendar_light.1pq-t84d90ty1.svg")
}, 964315, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/find_people_dark.220q6_cs04hcq.svg")
}, 768182, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/find_people_light.1gkb3pmwc8s2n.svg")
}, 410931, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/gamepass_dark.3wz9ipnv-0qoh.svg")
}, 619092, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/gamepass_light.12qrgbr8_o5ol.svg")
}, 663715, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/image_dark.2giew28wx4z86.svg")
}, 707376, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/image_light.0ouq8tcgpznz7.svg")
}, 50970, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/leaderboard_dark.301ypg94lbxpv.svg")
}, 197157, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/leaderboard_light.43sjz_ibwkiq_.svg")
}, 72687, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/line_chart_dark.0k7qf3mhepo6s.svg")
}, 20533, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/line_chart_light.049gcvvmai0ax.svg")
}, 544707, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/localization_dark.1ia7wat2mwyfi.svg")
}, 481911, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/localization_light.2jss_xvx2fuq0.svg")
}, 841518, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/lockSecrets_dark.0na6naigcbnkj.svg")
}, 12132, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/lockSecrets_light.0rzix2i1i13lt.svg")
}, 376330, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/makeup_look_dark.26-5-yn8598c9.svg")
}, 984501, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/makeup_look_light.0rc05t5n5al4m.svg")
}, 981945, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/managed_pricing_dark.2zdkf2-ctboa2.svg")
}, 932755, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/managed_pricing_light.0sioq_hruq1qp.svg")
}, 406337, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/meshes_dark.2tlm50ns1pq5o.svg")
}, 947501, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/meshes_light.36wh96flp2o3r.svg")
}, 362161, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/models_dark.30suu5lj5-ua5.svg")
}, 859276, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/models_light.0kiw6k3ejw-rn.svg")
}, 918901, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/models_plugins_parts_dark.3jp6jislnsqf8.svg")
}, 118481, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/models_plugins_parts_light.2nj1xhv0bfg_u.svg")
}, 965676, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/notifications_dark.2l_rf34_xo6o8.svg")
}, 638232, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/notifications_light.3p-b4rzvwwfmj.svg")
}, 93967, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/oauth_dark.42jv8--11_1i0.svg")
}, 648675, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/oauth_light.17vwiebwrn8ox.svg")
}, 49295, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/rights_manager_dark.0m7ca17sdbgim.svg")
}, 101616, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/rights_manager_light.1moaenz1cbft0.svg")
}, 215286, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/robux_dark.0adh_znay53ig.svg")
}, 247261, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/robux_light.0r27xddcy2n6m.svg")
}, 542199, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/run_dark.1sun4tvxh_arh.svg")
}, 252344, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/run_light.29f-3jyw910_v.svg")
}, 35670, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/shareLinks_dark.1l5fwuv6cgzmy.svg")
}, 431655, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/shareLinks_light.116igf-ldibmu.svg")
}, 803224, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/signin_dark.1k_gzn1-5q0ca.svg")
}, 526574, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/signin_light.1o1-jng_ct0y2.svg")
}, 624755, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/token_dark.2qy4jy9ffjhax.svg")
}, 513933, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/token_light.2xc00j5zp1q8_.svg")
}, 910494, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/trial_dark.2llr5mlhjq5fa.svg")
}, 890303, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/trial_gamepass_dark.35rtv5i112_gt.svg")
}, 112927, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/trial_gamepass_light.2wpn1oa2gkp7h.svg")
}, 519524, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/trial_light.13hip-hiizhla.svg")
}, 723680, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/video_dark.2-gdpodjtsjj3.svg")
}, 722283, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/video_game_dark.0tuxtkttj8gcu.svg")
}, 519938, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/video_game_light.3l155817mjupj.svg")
}, 526174, e => {
    e.q("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/_next/static/media/video_light.1fum3vlxctp7w.svg")
}, 894645, e => {
    "use strict";
    var t = e.i(368999),
        a = e.i(975421),
        s = e.i(885404),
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
        var u, m, g, f;
        let {
            label: b,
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
        } = e, j = (0, r.useContext)(s.i), P = null != (u = null != (m = null == j ? void 0 : j.size) ? m : v) ? u : "Medium", E = null != (g = null != (f = null == j ? void 0 : j.placement) ? f : k) ? g : "Start", N = x || (null == j ? void 0 : j.isDisabled), S = (0, a.f)(), L = q || S, A = j && b && _ ? "".concat(L, "Hint") : void 0, C = b && r.default.createElement("label", {
            htmlFor: L,
            className: (0, i.U)("flex flex-col grow-1 gap-xsmall", !N && "cursor-pointer")
        }, r.default.createElement("span", {
            className: (0, i.U)(n[P], d[P], "content-emphasis")
        }, b), _ && r.default.createElement("span", {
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
            "aria-label": b,
            "aria-describedby": [w, A].filter(Boolean).join(" ") || void 0,
            ...U
        }, r.default.createElement(t.v, null), r.default.createElement(l.S, {
            "data-slot": "checkbox-indicator",
            className: (0, i.U)(o[P], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
        }))), "Start" === E && C)
    }])
}, 953271, e => {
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
                children: u,
                className: m,
                size: g,
                color: f = "Emphasis",
                variant: b = "Standalone",
                underline: h = "hover",
                isExternal: p,
                asChild: x,
                ...v
            } = e, _ = (n = null != (c = v.as) ? c : "a", d = "button" === v.as ? void 0 : v.target, void 0 !== p ? p : "button" !== n && void 0 !== d && !i.has(d)), k = (0, t.U)("foundation-web-link", "button" === v.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === b || _) && "inline-flex items-center gap-xsmall", void 0 !== g && r[g], l[f], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", m), y = _ ? a.default.createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-icon",
                className: (0, t.U)("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
            }) : null;
            if (x) {
                let {
                    as: e,
                    ...t
                } = v, i = a.default.Children.only(u);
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
                }, u, y)
            }
            let {
                as: q,
                ...w
            } = v;
            return a.default.createElement("a", {
                ref: o,
                ...w,
                className: k
            }, u, y)
        });
    o.displayName = "Link", e.s(["f", 0, o])
}, 885404, e => {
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
                let u = i.options,
                    m = null == (c = i.fetchOptions) || null == (o = c.meta) || null == (l = o.fetchMore) ? void 0 : l.direction,
                    g = (null == (n = i.state.data) ? void 0 : n.pages) || [],
                    f = (null == (d = i.state.data) ? void 0 : d.pageParams) || [],
                    b = {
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
                                    u = s ? t.R : t.E;
                                return {
                                    pages: u(e.pages, n, d),
                                    pageParams: u(e.pageParams, a, d)
                                }
                            };
                        if (m && g.length) {
                            let e = "backward" === m,
                                t = {
                                    pages: g,
                                    pageParams: f
                                },
                                i = (e ? s : a)(u, t);
                            b = await o(t, i, e)
                        } else {
                            let t = null != e ? e : g.length;
                            do {
                                var c;
                                let e = 0 === h ? null != (c = f[0]) ? c : u.initialPageParam : a(u, b);
                                if (h > 0 && null == e) break;
                                b = await o(b, e), h++
                            } while (h < t)
                        }
                        return b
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
                } = l, u = null == (i = r.fetchMeta) || null == (s = i.fetchMore) ? void 0 : s.direction, m = n && "forward" === u, g = o && "forward" === u, f = n && "backward" === u, b = o && "backward" === u;
                return {
                    ...l,
                    fetchNextPage: this.fetchNextPage,
                    fetchPreviousPage: this.fetchPreviousPage,
                    hasNextPage: (0, a.B)(t, r.data),
                    hasPreviousPage: (0, a.u)(t, r.data),
                    isFetchNextPageError: m,
                    isFetchingNextPage: g,
                    isFetchPreviousPageError: f,
                    isFetchingPreviousPage: b,
                    isRefetchError: d && !m && !f,
                    isRefetching: c && !g && !b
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
        l = e.i(727577),
        o = e.i(156713),
        c = e.i(926125),
        n = e.i(632586),
        d = e.i(313456),
        u = e.i(897219),
        m = e.i(440957),
        g = e.i(229254),
        f = e.i(816684),
        b = e.i(602680),
        h = e.i(412194),
        p = e.i(920555),
        x = e.i(260216),
        v = e.i(873948),
        _ = e.i(723362),
        k = e.i(178127),
        y = e.i(993088),
        q = e.i(539127),
        w = e.i(506964),
        U = e.i(539709),
        j = e.i(964315),
        P = e.i(768182),
        E = e.i(410931),
        N = e.i(619092),
        S = e.i(663715),
        L = e.i(707376),
        A = e.i(50970),
        C = e.i(197157),
        D = e.i(72687),
        O = e.i(20533),
        T = e.i(544707),
        z = e.i(481911),
        R = e.i(841518),
        M = e.i(12132),
        F = e.i(376330),
        I = e.i(984501),
        B = e.i(981945),
        K = e.i(932755),
        G = e.i(406337),
        W = e.i(947501),
        H = e.i(362161),
        V = e.i(859276),
        X = e.i(918901),
        J = e.i(118481),
        Y = e.i(965676),
        Q = e.i(638232),
        Z = e.i(93967),
        $ = e.i(648675),
        ee = e.i(49295),
        et = e.i(101616),
        ea = e.i(215286),
        es = e.i(247261),
        ei = e.i(542199),
        er = e.i(252344),
        el = e.i(35670),
        eo = e.i(431655),
        ec = e.i(803224),
        en = e.i(526574),
        ed = e.i(624755),
        eu = e.i(513933),
        em = e.i(910494),
        eg = e.i(890303),
        ef = e.i(112927),
        eb = e.i(519524),
        eh = e.i(723680),
        ep = e.i(722283),
        ex = e.i(519938),
        ev = e.i(526174);
    let e_ = {
        secrets: {
            light: M.default,
            dark: R.default
        },
        noPermissions: {
            light: M.default,
            dark: R.default
        },
        notifications: {
            light: Q.default,
            dark: Y.default
        },
        experiences: {
            light: ex.default,
            dark: ep.default
        },
        shareLinks: {
            light: eo.default,
            dark: el.default
        },
        eventsAndUpdates: {
            light: U.default,
            dark: w.default
        },
        avatarItem: {
            light: u.default,
            dark: d.default
        },
        models: {
            light: V.default,
            dark: H.default
        },
        plugins: {
            light: J.default,
            dark: X.default
        },
        audio: {
            light: n.default,
            dark: c.default
        },
        decals: {
            light: k.default,
            dark: _.default
        },
        images: {
            light: L.default,
            dark: S.default
        },
        videos: {
            light: ev.default,
            dark: eh.default
        },
        meshes: {
            light: W.default,
            dark: G.default
        },
        animations: {
            light: er.default,
            dark: ei.default
        },
        textDocuments: {
            light: q.default,
            dark: y.default
        },
        noUsers: {
            light: p.default,
            dark: h.default
        },
        localization: {
            light: z.default,
            dark: T.default
        },
        rightsManager: {
            light: et.default,
            dark: ee.default
        },
        tokens: {
            light: eu.default,
            dark: ed.default
        },
        chart: {
            light: O.default,
            dark: D.default
        },
        badge: {
            light: g.default,
            dark: m.default
        },
        apiKeys: {
            light: o.default,
            dark: l.default
        },
        signin: {
            light: en.default,
            dark: ec.default
        },
        oAuthApps: {
            light: $.default,
            dark: Z.default
        },
        makeupLooks: {
            light: I.default,
            dark: F.default
        },
        barGraph: {
            light: b.default,
            dark: f.default
        },
        leaderboard: {
            light: C.default,
            dark: A.default
        },
        findPeople: {
            light: P.default,
            dark: j.default
        },
        managedPricing: {
            light: K.default,
            dark: B.default
        },
        robux: {
            light: es.default,
            dark: ea.default
        },
        trial: {
            light: eb.default,
            dark: em.default
        },
        trialGamepass: {
            light: ef.default,
            dark: eg.default
        },
        cube: {
            light: v.default,
            dark: x.default
        },
        gamepass: {
            light: N.default,
            dark: E.default
        }
    };
    e.s(["f", 0, e_], 938429);
    let ek = "".concat("https://assets.create.roblox.com/29730d3c25e03b8167e735c1928bd6f41fad29b9/assets", "/spot_illustrations"),
        ey = {
            small: {
                analytics: "".concat(ek, "/small/analytics.svg"),
                animations: "".concat(ek, "/small/animations.svg"),
                audio: "".concat(ek, "/small/audio.svg"),
                audioLight: "".concat(ek, "/small/audio_light.svg"),
                audioDark: "".concat(ek, "/small/audio_dark.svg"),
                avatarItem: "".concat(ek, "/small/avatar_item.svg"),
                beginSearch: "".concat(ek, "/small/beginSearch.svg"),
                creatorStore: "".concat(ek, "/small/creator_store.svg"),
                decals: "".concat(ek, "/small/decals.svg"),
                events: "".concat(ek, "/small/events.svg"),
                experiences: "".concat(ek, "/small/experiences.svg"),
                images: "".concat(ek, "/small/images.svg"),
                meshes: "".concat(ek, "/small/meshes.svg"),
                models: "".concat(ek, "/small/models.svg"),
                plugins: "".concat(ek, "/small/plugins.svg"),
                script: "".concat(ek, "/small/script.svg"),
                song: "".concat(ek, "/small/song.svg"),
                musicNote: "".concat(ek, "/small/audio_music_note.svg"),
                noUsers: "".concat(ek, "/small/no_users.svg"),
                user: "".concat(ek, "/small/user.svg"),
                users: "".concat(ek, "/small/users.svg"),
                videos: "".concat(ek, "/small/videos.svg"),
                search: "".concat(ek, "/small/search.svg"),
                oof: "".concat(ek, "/small/oof.svg"),
                download: "".concat(ek, "/small/download.svg"),
                attributes: "".concat(ek, "/small/attributes.svg"),
                matchmakingSimulation: "".concat(ek, "/small/matchmaking_simulation.svg")
            },
            large: {
                apiKeys: "".concat(ek, "/large/api_keys.svg"),
                localization: "".concat(ek, "/large/localization.svg"),
                noPermissions: "".concat(ek, "/large/no_permissions.svg"),
                oAuthApps: "".concat(ek, "/large/oauth_apps.svg"),
                rights: "".concat(ek, "/large/rights.svg"),
                secrets: "".concat(ek, "/large/secrets.svg"),
                shareLinks: "".concat(ek, "/large/share_links.svg"),
                configurations: "".concat(ek, "/large/configurations.svg"),
                experienceConfigs: "".concat(ek, "/large/experience_configs.svg"),
                emptyExperiments: "".concat(ek, "/large/empty_experiments.svg")
            }
        };
    e.s(["f", 0, ey], 321623);
    let eq = (0, s.f)()(() => ({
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
        ew = e => {
            let {
                illustration: a,
                size: s = "large"
            } = e, i = a && e_[a];
            if (i) return (0, t.jsx)(r.f, {
                lightSrc: i.light,
                darkSrc: i.dark,
                alt: a
            });
            let l = a ? ey[s][a] : null;
            return l && (0, t.jsx)("img", {
                height: "large" === s ? 240 : 96,
                width: "large" === s ? 320 : 96,
                src: l,
                alt: a
            })
        },
        eU = e => {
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
                    smallText: u,
                    largeText: m
                },
                cx: g
            } = eq();
            return (0, t.jsxs)(i.U, {
                classes: {
                    root: g({
                        [n]: "small" === o,
                        [d]: "large" === o
                    })
                },
                flexDirection: "column",
                alignItems: "center",
                children: [(0, t.jsx)(ew, {
                    illustration: c,
                    size: o
                }), (0, t.jsxs)(i.U, {
                    classes: {
                        root: g({
                            [u]: "small" === o,
                            [m]: "large" === o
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
    eU.displayName = "EmptyState", e.s(["C", 0, ew, "U", 0, eU], 493924)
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
        r = e.i(593913),
        l = e.i(343352),
        o = e.i(79187),
        c = e.i(870999),
        n = e.i(47277),
        d = e.i(433285),
        u = e.i(889311),
        m = e.i(776344),
        g = e.i(462863),
        f = e.i(823062),
        b = e.i(881670),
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
                translateHTML: b
            } = (0, o.A)(), {
                unifiedLogger: h
            } = (0, f.X)(), {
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
                    eventName: u.f.PageNotFound,
                    parameters: {
                        pathname: _,
                        productName: q,
                        productLink: w
                    }
                })
            }, [h, _, q, w]);
            let E = (0, a.useCallback)(() => {
                h.logClickEvent({
                    eventName: u.f.PageNotFoundReturnButtonClick,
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
                    children: (0, t.jsx)(g.f, {
                        lightSrc: l.default,
                        darkSrc: r.default,
                        alt: "Error Illustration"
                    })
                }), (0, t.jsxs)(m.f, {
                    flexDirection: "column",
                    alignItems: "center",
                    children: [(0, t.jsx)(n.f, {
                        variant: "h4",
                        align: "center",
                        children: b(y)
                    }), (0, t.jsx)(n.f, {
                        classes: {
                            root: p
                        },
                        color: "secondary",
                        align: "center",
                        children: b(k)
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
        }, [b.f.Error]);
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

//# debugId=9600f195-36a7-040b-6dc4-2479714966e9
//# sourceMappingURL=0x86l8-x2-w-k.js.map