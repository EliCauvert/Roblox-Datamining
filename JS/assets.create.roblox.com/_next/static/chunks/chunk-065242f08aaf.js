;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "153c1399-b223-88b0-f2cc-2f17d20f46fa")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [634130, a => {
        var b = a.i(643766),
            c = a.i(120297),
            d = a.i(859726),
            e = a.i(950020),
            f = a.i(517952),
            g = a.i(179510),
            h = a.i(842769),
            i = a.i(989308),
            j = a.i(546633),
            k = a.i(785517),
            l = "Checkbox",
            [m, n] = (0, d.c)(l),
            [o, p] = m(l);

        function q(a) {
            let {
                __scopeCheckbox: c,
                checked: d,
                children: e,
                defaultChecked: g,
                disabled: h,
                form: i,
                name: j,
                onCheckedChange: m,
                required: n,
                value: p = "on",
                internal_do_not_use_render: q
            } = a, [r, s] = (0, f.f)({
                prop: d,
                defaultProp: null != g && g,
                onChange: m,
                caller: l
            }), [t, u] = b.useState(null), [v, w] = b.useState(null), x = b.useRef(!1), z = !t || !!i || !!t.closest("form"), A = {
                checked: r,
                disabled: h,
                setChecked: s,
                control: t,
                setControl: u,
                name: j,
                form: i,
                value: p,
                hasConsumerStoppedPropagationRef: x,
                required: n,
                defaultChecked: !y(g) && g,
                isFormControl: z,
                bubbleInput: v,
                setBubbleInput: w
            };
            return (0, k.jsx)(o, {
                scope: c,
                ...A,
                children: "function" == typeof q ? q(A) : e
            })
        }
        var r = "CheckboxTrigger",
            s = b.forwardRef((a, d) => {
                let {
                    __scopeCheckbox: f,
                    onKeyDown: g,
                    onClick: h,
                    ...i
                } = a, {
                    control: l,
                    value: m,
                    disabled: n,
                    checked: o,
                    required: q,
                    setControl: s,
                    setChecked: t,
                    hasConsumerStoppedPropagationRef: u,
                    isFormControl: v,
                    bubbleInput: w
                } = p(r, f), x = (0, c.j)(d, s), A = b.useRef(o);
                return b.useEffect(() => {
                    let a = null == l ? void 0 : l.form;
                    if (a) {
                        let b = () => t(A.current);
                        return a.addEventListener("reset", b), () => a.removeEventListener("reset", b)
                    }
                }, [l, t]), (0, k.jsx)(j.f.button, {
                    type: "button",
                    role: "checkbox",
                    "aria-checked": y(o) ? "mixed" : o,
                    "aria-required": q,
                    "data-state": z(o),
                    "data-disabled": n ? "" : void 0,
                    disabled: n,
                    value: m,
                    ...i,
                    ref: x,
                    onKeyDown: (0, e.f)(g, a => {
                        "Enter" === a.key && a.preventDefault()
                    }),
                    onClick: (0, e.f)(h, a => {
                        t(a => !!y(a) || !a), w && v && (u.current = a.isPropagationStopped(), u.current || a.stopPropagation())
                    })
                })
            });
        s.displayName = r;
        var t = b.forwardRef((a, b) => {
            let {
                __scopeCheckbox: c,
                name: d,
                checked: e,
                defaultChecked: f,
                required: g,
                disabled: h,
                value: i,
                onCheckedChange: j,
                form: l,
                ...m
            } = a;
            return (0, k.jsx)(q, {
                __scopeCheckbox: c,
                checked: e,
                defaultChecked: f,
                disabled: h,
                required: g,
                onCheckedChange: j,
                name: d,
                form: l,
                value: i,
                internal_do_not_use_render: a => {
                    let {
                        isFormControl: d
                    } = a;
                    return (0, k.jsxs)(k.Fragment, {
                        children: [(0, k.jsx)(s, {
                            ...m,
                            ref: b,
                            __scopeCheckbox: c
                        }), d && (0, k.jsx)(x, {
                            __scopeCheckbox: c
                        })]
                    })
                }
            })
        });
        t.displayName = l;
        var u = "CheckboxIndicator",
            v = b.forwardRef((a, b) => {
                let {
                    __scopeCheckbox: c,
                    forceMount: d,
                    ...e
                } = a, f = p(u, c);
                return (0, k.jsx)(i.f, {
                    present: d || y(f.checked) || !0 === f.checked,
                    children: (0, k.jsx)(j.f.span, {
                        "data-state": z(f.checked),
                        "data-disabled": f.disabled ? "" : void 0,
                        ...e,
                        ref: b,
                        style: {
                            pointerEvents: "none",
                            ...a.style
                        }
                    })
                })
            });
        v.displayName = u;
        var w = "CheckboxBubbleInput",
            x = b.forwardRef((a, d) => {
                let {
                    __scopeCheckbox: e,
                    ...f
                } = a, {
                    control: i,
                    hasConsumerStoppedPropagationRef: l,
                    checked: m,
                    defaultChecked: n,
                    required: o,
                    disabled: q,
                    name: r,
                    value: s,
                    form: t,
                    bubbleInput: u,
                    setBubbleInput: v
                } = p(w, e), x = (0, c.j)(d, v), z = (0, g.f)(m), A = (0, h.f)(i);
                b.useEffect(() => {
                    if (!u) return;
                    let a = Object.getOwnPropertyDescriptor(window.HTMLInputElement.prototype, "checked").set,
                        b = !l.current;
                    if (z !== m && a) {
                        let c = new Event("click", {
                            bubbles: b
                        });
                        u.indeterminate = y(m), a.call(u, !y(m) && m), u.dispatchEvent(c)
                    }
                }, [u, z, m, l]);
                let B = b.useRef(!y(m) && m);
                return (0, k.jsx)(j.f.input, {
                    type: "checkbox",
                    "aria-hidden": !0,
                    defaultChecked: null != n ? n : B.current,
                    required: o,
                    disabled: q,
                    name: r,
                    value: s,
                    form: t,
                    ...f,
                    tabIndex: -1,
                    ref: x,
                    style: {
                        ...f.style,
                        ...A,
                        position: "absolute",
                        pointerEvents: "none",
                        opacity: 0,
                        margin: 0,
                        transform: "translateX(-100%)"
                    }
                })
            });

        function y(a) {
            return "indeterminate" === a
        }

        function z(a) {
            return y(a) ? "indeterminate" : a ? "checked" : "unchecked"
        }
        x.displayName = w, a.s(["F", 0, t, "S", 0, v])
    }, 989308, a => {
        var b = a.i(643766),
            c = a.i(120297),
            d = a.i(206350),
            e = a => {
                var e, g, h;
                let i, j, {
                        present: k,
                        children: l
                    } = a,
                    m = function(a) {
                        var c, e;
                        let [g, h] = b.useState(), i = b.useRef(null), j = b.useRef(a), k = b.useRef("none"), [l, m] = (c = a ? "mounted" : "unmounted", e = {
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
                        }, b.useReducer((a, b) => {
                            let c = e[a][b];
                            return null != c ? c : a
                        }, c));
                        return b.useEffect(() => {
                            let a = f(i.current);
                            k.current = "mounted" === l ? a : "none"
                        }, [l]), (0, d.f)(() => {
                            let b = i.current,
                                c = j.current;
                            if (c !== a) {
                                let d = k.current,
                                    e = f(b);
                                a ? m("MOUNT") : "none" === e || (null == b ? void 0 : b.display) === "none" ? m("UNMOUNT") : c && d !== e ? m("ANIMATION_OUT") : m("UNMOUNT"), j.current = a
                            }
                        }, [a, m]), (0, d.f)(() => {
                            if (g) {
                                var a;
                                let b, c = null != (a = g.ownerDocument.defaultView) ? a : window,
                                    d = a => {
                                        let d = f(i.current).includes(CSS.escape(a.animationName));
                                        if (a.target === g && d && (m("ANIMATION_END"), !j.current)) {
                                            let a = g.style.animationFillMode;
                                            g.style.animationFillMode = "forwards", b = c.setTimeout(() => {
                                                "forwards" === g.style.animationFillMode && (g.style.animationFillMode = a)
                                            })
                                        }
                                    },
                                    e = a => {
                                        a.target === g && (k.current = f(i.current))
                                    };
                                return g.addEventListener("animationstart", e), g.addEventListener("animationcancel", d), g.addEventListener("animationend", d), () => {
                                    c.clearTimeout(b), g.removeEventListener("animationstart", e), g.removeEventListener("animationcancel", d), g.removeEventListener("animationend", d)
                                }
                            }
                            m("ANIMATION_END")
                        }, [g, m]), {
                            isPresent: ["mounted", "unmountSuspended"].includes(l),
                            ref: b.useCallback(a => {
                                i.current = a ? getComputedStyle(a) : null, h(a)
                            }, [])
                        }
                    }(k),
                    n = "function" == typeof l ? l({
                        present: m.isPresent
                    }) : b.Children.only(l),
                    o = (0, c.j)(m.ref, (j = (i = null == (g = Object.getOwnPropertyDescriptor((e = n).props, "ref")) ? void 0 : g.get) && "isReactWarning" in i && i.isReactWarning) ? e.ref : (j = (i = null == (h = Object.getOwnPropertyDescriptor(e, "ref")) ? void 0 : h.get) && "isReactWarning" in i && i.isReactWarning) ? e.props.ref : e.props.ref || e.ref);
                return "function" == typeof l || m.isPresent ? b.cloneElement(n, {
                    ref: o
                }) : null
            };

        function f(a) {
            return (null == a ? void 0 : a.animationName) || "none"
        }
        e.displayName = "Presence", a.s(["f", 0, e])
    }, 623127, a => {
        var b = a.i(415858),
            c = function(a, b) {
                return (c = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function d(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function d() {
                this.constructor = a
            }
            c(a, b), a.prototype = null === b ? Object.create(b) : (d.prototype = b.prototype, new d)
        }

        function e(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function f(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function g(a) {
            var b, c;
            return null == (b = a) ? b : {
                agreement: null == (c = b.agreement) ? c : {
                    id: c.id,
                    version: c.version,
                    agreementType: c.agreementType,
                    clientType: c.clientType,
                    regulationType: c.regulationType,
                    displayUrl: c.displayUrl,
                    archiveUrl: c.archiveUrl,
                    createdDateTime: new Date(c.createdDateTime)
                },
                acceptedDatetime: new Date(b.acceptedDatetime)
            }
        }

        function h(a) {
            var c;
            return null == (c = a) ? c : {
                id: c.id,
                agreementType: c.agreementType,
                clientType: c.clientType,
                regulationType: c.regulationType,
                displayUrl: c.displayUrl,
                agreementBodyText: (0, b.u)(c, "agreementBodyText") ? c.agreementBodyText : void 0
            }
        }

        function i(a) {
            if (void 0 !== a) return null === a ? null : {
                agreementId: a.agreementId
            }
        }

        function j(a) {
            if (void 0 !== a) return null === a ? null : {
                acceptances: a.acceptances.map(i)
            }
        }

        function k(a) {
            var c;
            return null == (c = a) ? c : {
                errorCode: (0, b.u)(c, "errorCode") ? c.errorCode : void 0,
                message: (0, b.u)(c, "message") ? c.message : void 0,
                agreementId: c.agreementId
            }
        }

        function l(a, c) {
            return null == a ? a : {
                results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(k) : void 0
            }
        }
        var m = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.acceptanceDeleteRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/acceptances",
                                        schemaPath: "/v1/acceptances",
                                        method: "DELETE",
                                        headers: e,
                                        query: d,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                userId: a.userId,
                                                agreementId: a.agreementId
                                            }
                                        }(a.acceptanceRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return null == a ? a : {
                                            errorCode: (0, b.u)(a, "errorCode") ? a.errorCode : void 0,
                                            message: (0, b.u)(a, "message") ? a.message : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.acceptanceDelete = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.acceptanceDeleteRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.acceptanceGetByUserIdRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, h;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling acceptanceGetByUserId.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/acceptances/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/acceptances/{userId}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return h = f.sent(), [2, new b.H(h, function(a) {
                                        return null == a ? a : {
                                            results: (0, b.u)(a, "results") ? null === a.results ? null : a.results.map(g) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, c.prototype.acceptanceGetByUserId = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.acceptanceGetByUserIdRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.acceptanceInsertRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/acceptances",
                                        schemaPath: "/v1/acceptances",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: j(a.insertAcceptancesRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return l(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.acceptanceInsert = function() {
                    return e(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.acceptanceInsertRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c.prototype.acceptanceInsertByUserIdRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new b.w("userId", "Required parameter requestParameters.userId was null or undefined when calling acceptanceInsertByUserId.");
                                    return d = {}, (e = {})["Content-Type"] = "application/json-patch+json", [4, this.request({
                                        path: "/v1/acceptances/{userId}".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/acceptances/{userId}",
                                        method: "POST",
                                        headers: e,
                                        query: d,
                                        body: j(a.insertAcceptancesRequest)
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return l(a)
                                    })]
                            }
                        })
                    })
                }, c.prototype.acceptanceInsertByUserId = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.acceptanceInsertByUserIdRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._),
            n = function(a) {
                function c() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return d(c, a), c.prototype.agreementResolutionGetByContextRaw = function(a, c) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.clientType || void 0 === a.clientType) throw new b.w("clientType", "Required parameter requestParameters.clientType was null or undefined when calling agreementResolutionGetByContext.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/agreements-resolution/{clientType}".replace("{".concat("clientType", "}"), encodeURIComponent(String(a.clientType))),
                                        schemaPath: "/v1/agreements-resolution/{clientType}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, c)];
                                case 1:
                                    return g = f.sent(), [2, new b.H(g, function(a) {
                                        return a.map(h)
                                    })]
                            }
                        })
                    })
                }, c.prototype.agreementResolutionGetByContext = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.agreementResolutionGetByContextRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, c
            }(b._);
        a.s(["Q", 0, {
            TermsOfService: "TermsOfService",
            PrivacyPolicy: "PrivacyPolicy",
            RiderTerms: "RiderTerms",
            ChildrenPrivacyPolicy: "ChildrenPrivacyPolicy",
            ConsentFlow: "ConsentFlow",
            RefundTerms: "RefundTerms",
            LuobuThirdPartyDataUse: "LuobuThirdPartyDataUse",
            PersonalInformationPolicy: "PersonalInformationPolicy"
        }, "b", 0, m, "g", 0, n, "m", 0, {
            Web: "Web",
            App: "App",
            Studio: "Studio",
            TalentHub: "TalentHub",
            None: "None",
            CreatorDashboardAnalytics: "CreatorDashboardAnalytics",
            ImmersiveAds: "ImmersiveAds",
            CreatorAiAssistant: "CreatorAIAssistant",
            CreatorStore: "CreatorStore",
            AudioDistribution: "AudioDistribution",
            AffiliateProgram: "AffiliateProgram",
            Commerce: "Commerce",
            ExtendedServices: "ExtendedServices"
        }, "z", 0, {
            Global: "Global",
            Luobu: "Luobu",
            Europe: "Europe",
            SouthKorea: "SouthKorea"
        }])
    }, 687459, a => {
        var b = a.i(311857);
        a.s(["f", () => b.f])
    }, 536382, a => {
        var b = a.i(249024),
            c = a.i(903351),
            d = a.i(975421),
            e = a.i(953271),
            f = a.i(89536),
            g = a.i(335020),
            h = a.i(643766);
        let i = {
                Info: "icon-filled-circle-i",
                Warning: "icon-filled-triangle-exclamation",
                Success: "icon-filled-circle-check",
                Error: "icon-filled-circle-x"
            },
            j = {
                Info: "var(--color-system-emphasis)",
                Warning: "var(--color-system-warning)",
                Success: "var(--color-extended-green-700, var(--color-system-success))",
                Error: "var(--color-action-alert-foreground)"
            },
            k = {
                Info: "stroke-emphasis",
                Warning: "stroke-system-warning",
                Success: "stroke-emphasis",
                Error: "stroke-system-alert"
            },
            l = {
                Info: "rgb(from var(--color-system-neutral) r g b / 0.1)",
                Warning: "rgb(from var(--color-system-warning) r g b / 0.16)",
                Success: "rgb(from var(--color-system-success) r g b / 0.1)",
                Error: "rgb(from var(--color-system-alert) r g b / 0.16)"
            },
            m = a => {
                let {
                    label: b,
                    href: d,
                    linkTarget: e,
                    onAction: f,
                    variant: g
                } = a;
                return e ? h.default.createElement(c.f, {
                    asChild: !0,
                    size: "Small",
                    variant: g,
                    onClick: f
                }, h.default.cloneElement(e, {}, b)) : d ? h.default.createElement(c.f, {
                    as: "a",
                    href: d,
                    size: "Small",
                    variant: g,
                    onClick: f
                }, b) : h.default.createElement(c.f, {
                    size: "Small",
                    variant: g,
                    onClick: f
                }, b)
            },
            n = a => {
                let {
                    label: b,
                    href: c,
                    linkTarget: d,
                    onAction: f
                } = a;
                return d ? h.default.createElement(e.f, {
                    asChild: !0,
                    onClick: f,
                    size: "Medium",
                    variant: "Standalone",
                    underline: "always"
                }, h.default.cloneElement(d, {}, b)) : c ? h.default.createElement(e.f, {
                    href: c,
                    onClick: f,
                    size: "Medium",
                    variant: "Standalone",
                    underline: "always"
                }, b) : h.default.createElement(e.f, {
                    as: "button",
                    onClick: f,
                    size: "Medium",
                    variant: "Standalone",
                    underline: "always"
                }, b)
            },
            o = (0, h.forwardRef)((a, c) => {
                let {
                    children: e,
                    variant: o = "System",
                    severity: p = "Info",
                    primaryActionLabel: q,
                    primaryActionHref: r,
                    primaryActionLinkTarget: s,
                    onPrimaryAction: t,
                    secondaryActionLabel: u,
                    secondaryActionHref: v,
                    secondaryActionLinkTarget: w,
                    onSecondaryAction: x,
                    hasCloseAffordance: y = !0,
                    closeLabel: z = "Dismiss alert",
                    onDismiss: A,
                    className: B,
                    style: C,
                    ...D
                } = a, E = (0, d.f)("foundation-web-alert-message-"), F = !!q, G = !!u, H = !!(y && A), I = "Feedback" === o && (F || G || H), J = "Warning" === p || "Error" === p ? "alert" : "status", K = null;
                F && (K = G ? h.default.createElement(m, {
                    label: q || "",
                    href: r,
                    linkTarget: s,
                    onAction: t,
                    variant: "Standard"
                }) : h.default.createElement(n, {
                    label: q || "",
                    href: r,
                    linkTarget: s,
                    onAction: t
                }));
                let L = G ? h.default.createElement(m, {
                    label: u || "",
                    href: v,
                    linkTarget: w,
                    onAction: x,
                    variant: "Utility"
                }) : null;
                return h.default.createElement("div", {
                    ref: c,
                    role: I ? "region" : J,
                    "aria-labelledby": I ? E : void 0,
                    className: (0, g.U)("foundation-web-alert relative width-full stroke-standard", "System" === o ? "[border-left-width:0] [border-right-width:0]" : "radius-medium", k[p], B),
                    ...D
                }, h.default.createElement("div", {
                    "aria-hidden": "true",
                    className: (0, g.U)("absolute inset-[0] pointer-events-none", "Feedback" === o && "radius-medium"),
                    style: {
                        backgroundColor: l[p]
                    }
                }), h.default.createElement("div", {
                    className: "relative flex items-start gap-x-medium padding-x-large padding-y-small min-width-0"
                }, h.default.createElement("div", {
                    className: "flex items-start padding-y-xsmall self-stretch shrink-0"
                }, h.default.createElement("div", {
                    className: "relative flex items-start padding-y-xxsmall"
                }, "Warning" !== p && h.default.createElement("span", {
                    "aria-hidden": "true",
                    className: "absolute width-[10px] height-[14px] top-[5px]",
                    style: {
                        left: "50%",
                        transform: "translateX(-50%)",
                        backgroundColor: "var(--dark-mode-content-emphasis)"
                    }
                }), h.default.createElement(b.f, {
                    "aria-hidden": "true",
                    name: i[p],
                    size: "Medium",
                    className: "relative",
                    style: {
                        color: j[p]
                    }
                }))), h.default.createElement("div", {
                    className: (0, g.U)("flex grow-1 basis-0 min-width-0 items-start gap-x-medium gap-y-small", G ? "flex-col" : "wrap")
                }, h.default.createElement("div", {
                    id: I ? E : void 0,
                    role: I ? J : void 0,
                    className: (0, g.U)("flex items-center padding-top-[var(--size-150)] text-body-medium text-wrap content-emphasis [overflow-wrap:anywhere]", G ? "width-full min-width-0" : "grow-1 basis-0 min-width-[min(200px,100%)]")
                }, e), (K || L) && h.default.createElement("div", {
                    className: (0, g.U)("flex items-center gap-small wrap shrink-0", !G && "padding-y-[var(--size-150)]")
                }, K, L)), H && h.default.createElement(f.f, {
                    variant: "Utility",
                    size: "Medium",
                    isCircular: !0,
                    className: "content-emphasis shrink-0 padding-[var(--size-150)]",
                    "aria-label": z,
                    onClick: A
                })))
            });
        a.s(["f", 0, o])
    }, 894645, a => {
        var b = a.i(368999),
            c = a.i(975421),
            d = a.i(885404),
            e = a.i(335020),
            f = a.i(643766),
            g = a.i(634130);
        let h = {
                XSmall: "size-400",
                Small: "size-500",
                Medium: "size-600",
                Large: "size-600"
            },
            i = {
                XSmall: "",
                Small: "",
                Medium: "",
                Large: "padding-y-xxsmall"
            },
            j = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-medium",
                Large: "text-body-large"
            },
            k = {
                XSmall: "",
                Small: "padding-top-xxsmall",
                Medium: "padding-top-xxsmall",
                Large: "padding-top-xxsmall"
            };
        a.s(["f", 0, a => {
            var l, m, n, o;
            let {
                label: p,
                className: q,
                isChecked: r,
                isDisabled: s,
                size: t,
                hint: u,
                placement: v,
                onCheckedChange: w,
                id: x,
                "aria-describedby": y,
                ...z
            } = a, A = (0, f.useContext)(d.i), B = null != (l = null != (m = null == A ? void 0 : A.size) ? m : t) ? l : "Medium", C = null != (n = null != (o = null == A ? void 0 : A.placement) ? o : v) ? n : "Start", D = s || (null == A ? void 0 : A.isDisabled), E = (0, c.f)(), F = x || E, G = A && p && u ? "".concat(F, "Hint") : void 0, H = p && f.default.createElement("label", {
                htmlFor: F,
                className: (0, e.U)("flex flex-col grow-1 gap-xsmall", !D && "cursor-pointer")
            }, f.default.createElement("span", {
                className: (0, e.U)(j[B], k[B], "content-emphasis")
            }, p), u && f.default.createElement("span", {
                id: G,
                className: (0, e.U)(A ? j[B] : "text-body-medium", "content-default")
            }, u));
            return f.default.createElement("div", {
                className: (0, e.U)("foundation-web-checkbox flex gap-medium", D && "opacity-[0.5]", !D && "cursor-pointer", q)
            }, "End" === C && H, f.default.createElement("div", {
                className: (0, e.U)(i[B])
            }, f.default.createElement(g.F, {
                "data-slot": "checkbox",
                className: (0, e.U)(h[B], b.Y, !D && "cursor-pointer", "flex items-center justify-center radius-small padding-none content-default", "data-[state=unchecked]:bg-none data-[state=unchecked]:stroke-standard data-[state=unchecked]:stroke-contrast-alpha", "data-[state=indeterminate]:bg-system-contrast data-[state=indeterminate]:stroke-none", "data-[state=checked]:bg-system-contrast data-[state=checked]:stroke-none"),
                id: F,
                checked: r,
                disabled: D,
                onCheckedChange: w,
                "aria-label": p,
                "aria-describedby": [y, G].filter(Boolean).join(" ") || void 0,
                ...z
            }, f.default.createElement(b.v, null), f.default.createElement(g.S, {
                "data-slot": "checkbox-indicator",
                className: (0, e.U)(h[B], "content-[var(--inverse-content-emphasis)] icon", "data-[state=indeterminate]:icon-filled-minus", "data-[state=checked]:icon-filled-check")
            }))), "Start" === C && H)
        }])
    }, 248659, a => {
        var b = a.i(335020),
            c = a.i(643766);
        let d = "text-label-medium",
            e = c.default.forwardRef((a, e) => {
                let {
                    className: f,
                    variant: g = "Determinate",
                    value: h = 0,
                    minValue: i,
                    maxValue: j,
                    valuesLocation: k = "None",
                    ariaLabel: l,
                    ...m
                } = a, n = "Determinate" === g, o = Math.min(100, Math.max(0, h)), p = n && void 0 !== i && "None" !== k, q = n && void 0 !== j && "None" !== k, r = "Sides" === k, s = c.default.createElement("div", {
                    className: (0, b.U)("relative height-100 radius-circle bg-shift-200", r ? "grow-1 shrink-1 min-width-0" : "block width-full"),
                    style: r ? {
                        flexBasis: 0
                    } : void 0
                }, n ? c.default.createElement("div", {
                    className: "absolute top-0 left-0 height-100 radius-circle transition-all duration-300 ease-out",
                    style: {
                        width: "".concat(o, "%"),
                        backgroundColor: "var(--fui-future-alpha-color-system-progress)"
                    }
                }) : c.default.createElement("div", {
                    className: "foundation-web-progress-bar-indeterminate absolute top-0 height-100 radius-circle"
                })), t = p && c.default.createElement("span", {
                    className: (0, b.U)("content-emphasis flex-shrink-0", d),
                    "aria-hidden": "true"
                }, i), u = q && c.default.createElement("span", {
                    className: (0, b.U)("content-emphasis flex-shrink-0", d),
                    "aria-hidden": "true"
                }, j), v = (p || q) && c.default.createElement("div", {
                    className: "flex justify-between width-full gap-xsmall"
                }, p ? t : c.default.createElement("span", null), q ? u : c.default.createElement("span", null));
                return c.default.createElement("div", {
                    ref: e,
                    className: (0, b.U)("block width-full", f),
                    role: "progressbar",
                    "aria-label": l,
                    "aria-valuemin": n ? 0 : void 0,
                    "aria-valuemax": n ? 100 : void 0,
                    "aria-valuenow": n ? o : void 0,
                    ...m
                }, r ? c.default.createElement("div", {
                    className: "flex items-center gap-small width-full"
                }, t, s, u) : c.default.createElement("div", {
                    className: "flex flex-col gap-small width-full"
                }, "Top" === k && v, s, "Bottom" === k && v))
            });
        e.displayName = "ProgressBar", a.s(["f", 0, e])
    }, 885404, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)(null),
            d = (0, b.createContext)(null),
            e = (0, b.createContext)(null);
        a.s(["U", 0, d, "f", 0, e, "i", 0, c])
    }, 735807, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484),
            g = a.i(785517),
            h = a.i(422166),
            i = a.i(268953);

        function j(a) {
            return (0, b.g)("MuiDialogContentText", a)
        }(0, f.g)("MuiDialogContentText", ["root"]);
        let k = ["children", "className"],
            l = (0, e.s)(h.T, {
                shouldForwardProp: a => (0, e.r)(a) || "classes" === a,
                name: "MuiDialogContentText",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({}),
            m = d.forwardRef(function(a, d) {
                let f = (0, i.u)({
                        props: a,
                        name: "MuiDialogContentText"
                    }),
                    {
                        className: h
                    } = f,
                    m = (0, b._)(f, k),
                    n = (a => {
                        let {
                            classes: b
                        } = a, d = (0, e.a)({
                            root: ["root"]
                        }, j, b);
                        return (0, c._)({}, b, d)
                    })(m);
                return (0, g.jsx)(l, (0, c._)({
                    component: "p",
                    variant: "body1",
                    color: "text.secondary",
                    ref: d,
                    ownerState: m,
                    className: (0, e.c)(n.root, h)
                }, f, {
                    classes: n
                }))
            });
        a.s(["D", 0, m])
    }, 407031, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(246481);
        a.i(785517), a.i(860663);
        var e = (0, c.createContext)({
            ref: {
                current: null
            },
            configure: function() {
                throw Error("useDialog was invoked without DialogProvider")
            },
            open: function() {
                throw Error("useDialog was invoked without DialogProvider")
            },
            close: function() {
                throw Error("useDialog was invoked without DialogProvider")
            }
        });
        a.s(["C", 0, function() {
            var a = (0, c.useContext)(e);
            return {
                ref: a.ref,
                open: a.open,
                close: a.close,
                configure: a.configure
            }
        }, "U", 0, function(a) {
            var f = a.children,
                g = (0, b.a)(a, ["children"]),
                h = (0, c.useRef)(null),
                i = (0, c.useState)({
                    props: {},
                    children: void 0
                }),
                j = i[0],
                k = i[1],
                l = (0, c.useState)(!1),
                m = l[0],
                n = l[1],
                o = (0, c.useCallback)(function() {
                    n(!0)
                }, [n]),
                p = (0, c.useCallback)(function() {
                    n(!1)
                }, [n]),
                q = (0, c.useCallback)(function(a, b) {
                    void 0 === b && (b = {}), k({
                        props: b,
                        children: a
                    })
                }, [k]),
                r = (0, c.useMemo)(function() {
                    return {
                        ref: h,
                        open: o,
                        close: p,
                        configure: q
                    }
                }, [p, q, o]);
            return c.default.createElement(c.default.Fragment, null, c.default.createElement(e.Provider, {
                value: r
            }, f), c.default.createElement(d.f, (0, b._)({}, j.props, g, {
                "aria-labelledby": j.props.id,
                "aria-describedby": "dialog-content-text-describe-id",
                open: m,
                onClose: p,
                ref: h
            }), j.children))
        }])
    }, 491278, a => {
        var b = a.i(407031);
        a.s(["f", () => b.U])
    }, 373488, a => {
        var b = a.i(643766),
            c = a.i(796866),
            d = a.i(973649),
            e = a.i(922471),
            f = a.i(681812),
            g = a.i(735807);
        a.i(785517), a.s(["f", 0, function(a) {
            var h = a.id;
            a.variant;
            var i = a.title,
                j = a.color,
                k = a.loading,
                l = void 0 !== k && k,
                m = a.content,
                n = a.confirmText,
                o = a.cancelText,
                p = a.onCancel,
                q = a.onConfirm;
            return b.default.createElement("div", null, b.default.createElement(c.f, {
                id: h
            }, i), b.default.createElement(d.f, null, b.default.createElement(g.D, {
                id: "dialog-content-text-describe-id"
            }, m)), b.default.createElement(e.f, null, b.default.createElement(f.f, {
                size: "large",
                variant: "outlined",
                "aria-label": o,
                color: "secondary",
                onClick: p,
                disabled: l
            }, o), b.default.createElement(f.f, {
                size: "large",
                variant: "contained",
                loading: l,
                "aria-label": n,
                color: void 0 === j ? "primaryBrand" : j,
                onClick: q
            }, n)))
        }], 373488)
    }, 146931, a => {
        var b = a.i(12246);
        a.s(["f", () => b.U])
    }, 326792, 451730, a => {
        var b = {
                experience_chat: {
                    bodyKeys: {
                        Nudge: "AbuseVector.TextChat.DialogBody.Nudge",
                        Suspended: "AbuseVector.TextChat.DialogBody.Suspended",
                        Banned: "AbuseVector.TextChat.DialogBody.Banned"
                    },
                    titleKeys: {
                        Nudge: "AbuseVector.TextChat.DialogTitle.Nudge"
                    },
                    labelKey: "AbuseVector.TextChat"
                },
                party_chat: {
                    labelKey: "AbuseVector.PartyChat"
                },
                age_verification: {
                    labelKey: "AbuseVector.AgeVerification"
                },
                rights_management: {
                    labelKey: "AbuseVector.RightsManagement"
                }
            },
            c = new Set(["voice"]),
            d = (a, b) => "".concat(a).concat("/v1/not-approved", "?abuseVector=").concat(encodeURIComponent(b)),
            e = a => "".concat(a).concat("/v1/dismiss-intervention");
        a.s(["F", 0, a => new URL("/safety-dashboard", a).toString(), "b", 0, d, "e", 0, a => new URL("/report-appeals", a).toString(), "h", 0, function(a) {
            return c.has(a)
        }, "k", 0, function(a) {
            if (Object.hasOwn(b, a)) return b[a]
        }, "m", 0, e], 451730);
        var f = a.i(643766),
            g = a.i(785517),
            h = (0, f.createContext)(void 0);
        a.s(["G", 0, ["Feature.NotApproved", "Feature.AppealsPortal", "Feature.InExperienceIntervention", "Feature.UniversalFeatureRestrictions"], "N", 0, a => {
            let {
                Surface: b,
                children: c
            } = a, [{
                request: d,
                open: e
            }, i] = (0, f.useState)({
                open: !1
            }), j = (0, f.useCallback)(a => {
                i({
                    request: a,
                    open: !0
                })
            }, []), k = (0, f.useCallback)(() => {
                i(a => ({
                    ...a,
                    open: !1
                }))
            }, []), l = (0, f.useMemo)(() => ({
                showFeatureRestriction: j,
                closeFeatureRestriction: k
            }), [j, k]);
            return (0, g.jsxs)(h.Provider, {
                value: l,
                children: [c, d && (0, g.jsx)(b, {
                    request: d,
                    open: e,
                    onDismiss: k
                })]
            })
        }, "v", 0, function(a) {
            let {
                httpGet: b,
                httpPost: c,
                userModerationApiUrl: f
            } = a;
            return {
                fetchModerationDetail: a => b(d(f, a)),
                dismissIntervention: a => c(e(f), {
                    intervention_id: a
                })
            }
        }], 326792)
    }, 436089, a => {
        var b, c, d, e, f, g, h, i, j, k, l, m, n = a.i(402793),
            o = a.i(854530),
            p = a.i(422176),
            q = a.i(757400);

        function r(a, b) {
            var c = (0, q._)(a, b, "update");
            if (c.set) {
                if (!c.get) throw TypeError("attempted to read set only private field");
                return "__destrWrapper" in c || (c.__destrWrapper = {
                    set value(b) {
                        c.set.call(a, b)
                    },
                    get value() {
                        return c.get.call(a)
                    }
                }), c.__destrWrapper
            }
            if (!c.writable) throw TypeError("attempted to set read only private field");
            return c
        }
        var s = a.i(463146),
            t = a.i(605),
            u = a.i(176522),
            v = a.i(455596),
            w = (b = new WeakMap, class extends v.f {
                build(a, b, c) {
                    var d;
                    let e = b.queryKey,
                        f = null != (d = b.queryHash) ? d : (0, s.J)(e, b),
                        g = this.get(f);
                    return g || (g = new t.X({
                        client: a,
                        queryKey: e,
                        queryHash: f,
                        options: a.defaultQueryOptions(b),
                        state: c,
                        defaultOptions: a.getQueryDefaults(e)
                    }), this.add(g)), g
                }
                add(a) {
                    (0, n._)(this, b).has(a.queryHash) || ((0, n._)(this, b).set(a.queryHash, a), this.notify({
                        type: "added",
                        query: a
                    }))
                }
                remove(a) {
                    let c = (0, n._)(this, b).get(a.queryHash);
                    c && (a.destroy(), c === a && (0, n._)(this, b).delete(a.queryHash), this.notify({
                        type: "removed",
                        query: a
                    }))
                }
                clear() {
                    u.f.batch(() => {
                        this.getAll().forEach(a => {
                            this.remove(a)
                        })
                    })
                }
                get(a) {
                    return (0, n._)(this, b).get(a)
                }
                getAll() {
                    return [...(0, n._)(this, b).values()]
                }
                find(a) {
                    let b = {
                        exact: !0,
                        ...a
                    };
                    return this.getAll().find(a => (0, s.N)(b, a))
                }
                findAll() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        b = this.getAll();
                    return Object.keys(a).length > 0 ? b.filter(b => (0, s.N)(a, b)) : b
                }
                notify(a) {
                    u.f.batch(() => {
                        this.listeners.forEach(b => {
                            b(a)
                        })
                    })
                }
                onFocus() {
                    u.f.batch(() => {
                        this.getAll().forEach(a => {
                            a.onFocus()
                        })
                    })
                }
                onOnline() {
                    u.f.batch(() => {
                        this.getAll().forEach(a => {
                            a.onOnline()
                        })
                    })
                }
                constructor(a = {}) {
                    super(), (0, o._)(this, b, {
                        writable: !0,
                        value: void 0
                    }), this.config = a, (0, p._)(this, b, new Map)
                }
            }),
            x = a.i(769747),
            y = v,
            z = (c = new WeakMap, d = new WeakMap, e = new WeakMap, class extends y.f {
                build(a, b, c) {
                    let d = new x.I({
                        client: a,
                        mutationCache: this,
                        mutationId: ++r(this, e).value,
                        options: a.defaultMutationOptions(b),
                        state: c
                    });
                    return this.add(d), d
                }
                add(a) {
                    (0, n._)(this, c).add(a);
                    let b = A(a);
                    if ("string" == typeof b) {
                        let c = (0, n._)(this, d).get(b);
                        c ? c.push(a) : (0, n._)(this, d).set(b, [a])
                    }
                    this.notify({
                        type: "added",
                        mutation: a
                    })
                }
                remove(a) {
                    if ((0, n._)(this, c).delete(a)) {
                        let b = A(a);
                        if ("string" == typeof b) {
                            let c = (0, n._)(this, d).get(b);
                            if (c)
                                if (c.length > 1) {
                                    let b = c.indexOf(a); - 1 !== b && c.splice(b, 1)
                                } else c[0] === a && (0, n._)(this, d).delete(b)
                        }
                    }
                    this.notify({
                        type: "removed",
                        mutation: a
                    })
                }
                canRun(a) {
                    let b = A(a);
                    if ("string" != typeof b) return !0;
                    {
                        let c = (0, n._)(this, d).get(b),
                            e = null == c ? void 0 : c.find(a => "pending" === a.state.status);
                        return !e || e === a
                    }
                }
                runNext(a) {
                    let b = A(a);
                    if ("string" != typeof b) return Promise.resolve();
                    {
                        var c, e;
                        let f = null == (e = (0, n._)(this, d).get(b)) ? void 0 : e.find(b => b !== a && b.state.isPaused);
                        return null != (c = null == f ? void 0 : f.continue()) ? c : Promise.resolve()
                    }
                }
                clear() {
                    u.f.batch(() => {
                        (0, n._)(this, c).forEach(a => {
                            this.notify({
                                type: "removed",
                                mutation: a
                            })
                        }), (0, n._)(this, c).clear(), (0, n._)(this, d).clear()
                    })
                }
                getAll() {
                    return Array.from((0, n._)(this, c))
                }
                find(a) {
                    let b = {
                        exact: !0,
                        ...a
                    };
                    return this.getAll().find(a => (0, s.L)(b, a))
                }
                findAll() {
                    let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return this.getAll().filter(b => (0, s.L)(a, b))
                }
                notify(a) {
                    u.f.batch(() => {
                        this.listeners.forEach(b => {
                            b(a)
                        })
                    })
                }
                resumePausedMutations() {
                    let a = this.getAll().filter(a => a.state.isPaused);
                    return u.f.batch(() => Promise.all(a.map(a => a.continue().catch(s.z))))
                }
                constructor(a = {}) {
                    super(), (0, o._)(this, c, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, d, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, e, {
                        writable: !0,
                        value: void 0
                    }), this.config = a, (0, p._)(this, c, new Set), (0, p._)(this, d, new Map), (0, p._)(this, e, 0)
                }
            });

        function A(a) {
            var b;
            return null == (b = a.options.scope) ? void 0 : b.id
        }
        var B = a.i(461736),
            C = a.i(458330),
            D = a.i(719392),
            E = (f = new WeakMap, g = new WeakMap, h = new WeakMap, i = new WeakMap, j = new WeakMap, k = new WeakMap, l = new WeakMap, m = new WeakMap, class {
                mount() {
                    r(this, k).value++, 1 === (0, n._)(this, k) && ((0, p._)(this, l, B.f.subscribe(async a => {
                        a && (await this.resumePausedMutations(), (0, n._)(this, f).onFocus())
                    })), (0, p._)(this, m, C.f.subscribe(async a => {
                        a && (await this.resumePausedMutations(), (0, n._)(this, f).onOnline())
                    })))
                }
                unmount() {
                    var a, b;
                    r(this, k).value--, 0 === (0, n._)(this, k) && (null == (a = (0, n._)(this, l)) || a.call(this), (0, p._)(this, l, void 0), null == (b = (0, n._)(this, m)) || b.call(this), (0, p._)(this, m, void 0))
                }
                isFetching(a) {
                    return (0, n._)(this, f).findAll({
                        ...a,
                        fetchStatus: "fetching"
                    }).length
                }
                isMutating(a) {
                    return (0, n._)(this, g).findAll({
                        ...a,
                        status: "pending"
                    }).length
                }
                getQueryData(a) {
                    var b;
                    let c = this.defaultQueryOptions({
                        queryKey: a
                    });
                    return null == (b = (0, n._)(this, f).get(c.queryHash)) ? void 0 : b.state.data
                }
                ensureQueryData(a) {
                    let b = this.defaultQueryOptions(a),
                        c = (0, n._)(this, f).build(this, b),
                        d = c.state.data;
                    return void 0 === d ? this.fetchQuery(a) : (a.revalidateIfStale && c.isStaleByTime((0, s.H)(b.staleTime, c)) && this.prefetchQuery(b), Promise.resolve(d))
                }
                getQueriesData(a) {
                    return (0, n._)(this, f).findAll(a).map(a => {
                        let {
                            queryKey: b,
                            state: c
                        } = a;
                        return [b, c.data]
                    })
                }
                setQueryData(a, b, c) {
                    let d = this.defaultQueryOptions({
                            queryKey: a
                        }),
                        e = (0, n._)(this, f).get(d.queryHash),
                        g = null == e ? void 0 : e.state.data,
                        h = (0, s.b)(b, g);
                    if (void 0 !== h) return (0, n._)(this, f).build(this, d).setData(h, {
                        ...c,
                        manual: !0
                    })
                }
                setQueriesData(a, b, c) {
                    return u.f.batch(() => (0, n._)(this, f).findAll(a).map(a => {
                        let {
                            queryKey: d
                        } = a;
                        return [d, this.setQueryData(d, b, c)]
                    }))
                }
                getQueryState(a) {
                    var b;
                    let c = this.defaultQueryOptions({
                        queryKey: a
                    });
                    return null == (b = (0, n._)(this, f).get(c.queryHash)) ? void 0 : b.state
                }
                removeQueries(a) {
                    let b = (0, n._)(this, f);
                    u.f.batch(() => {
                        b.findAll(a).forEach(a => {
                            b.remove(a)
                        })
                    })
                }
                resetQueries(a, b) {
                    let c = (0, n._)(this, f);
                    return u.f.batch(() => (c.findAll(a).forEach(a => {
                        a.reset()
                    }), this.refetchQueries({
                        type: "active",
                        ...a
                    }, b)))
                }
                cancelQueries(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        c = {
                            revert: !0,
                            ...b
                        };
                    return Promise.all(u.f.batch(() => (0, n._)(this, f).findAll(a).map(a => a.cancel(c)))).then(s.z).catch(s.z)
                }
                invalidateQueries(a) {
                    let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return u.f.batch(() => {
                        var c, d;
                        return ((0, n._)(this, f).findAll(a).forEach(a => {
                            a.invalidate()
                        }), (null == a ? void 0 : a.refetchType) === "none") ? Promise.resolve() : this.refetchQueries({
                            ...a,
                            type: null != (c = null != (d = null == a ? void 0 : a.refetchType) ? d : null == a ? void 0 : a.type) ? c : "active"
                        }, b)
                    })
                }
                refetchQueries(a) {
                    var b;
                    let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        d = {
                            ...c,
                            cancelRefetch: null == (b = c.cancelRefetch) || b
                        };
                    return Promise.all(u.f.batch(() => (0, n._)(this, f).findAll(a).filter(a => !a.isDisabled() && !a.isStatic()).map(a => {
                        let b = a.fetch(void 0, d);
                        return d.throwOnError || (b = b.catch(s.z)), "paused" === a.state.fetchStatus ? Promise.resolve() : b
                    }))).then(s.z)
                }
                fetchQuery(a) {
                    let b = this.defaultQueryOptions(a);
                    void 0 === b.retry && (b.retry = !1);
                    let c = (0, n._)(this, f).build(this, b);
                    return c.isStaleByTime((0, s.H)(b.staleTime, c)) ? c.fetch(b) : Promise.resolve(c.state.data)
                }
                prefetchQuery(a) {
                    return this.fetchQuery(a).then(s.z).catch(s.z)
                }
                fetchInfiniteQuery(a) {
                    return a.behavior = (0, D.T)(a.pages), this.fetchQuery(a)
                }
                prefetchInfiniteQuery(a) {
                    return this.fetchInfiniteQuery(a).then(s.z).catch(s.z)
                }
                ensureInfiniteQueryData(a) {
                    return a.behavior = (0, D.T)(a.pages), this.ensureQueryData(a)
                }
                resumePausedMutations() {
                    return C.f.isOnline() ? (0, n._)(this, g).resumePausedMutations() : Promise.resolve()
                }
                getQueryCache() {
                    return (0, n._)(this, f)
                }
                getMutationCache() {
                    return (0, n._)(this, g)
                }
                getDefaultOptions() {
                    return (0, n._)(this, h)
                }
                setDefaultOptions(a) {
                    (0, p._)(this, h, a)
                }
                setQueryDefaults(a, b) {
                    (0, n._)(this, i).set((0, s.q)(a), {
                        queryKey: a,
                        defaultOptions: b
                    })
                }
                getQueryDefaults(a) {
                    let b = [...(0, n._)(this, i).values()],
                        c = {};
                    return b.forEach(b => {
                        (0, s.P)(a, b.queryKey) && Object.assign(c, b.defaultOptions)
                    }), c
                }
                setMutationDefaults(a, b) {
                    (0, n._)(this, j).set((0, s.q)(a), {
                        mutationKey: a,
                        defaultOptions: b
                    })
                }
                getMutationDefaults(a) {
                    let b = [...(0, n._)(this, j).values()],
                        c = {};
                    return b.forEach(b => {
                        (0, s.P)(a, b.mutationKey) && Object.assign(c, b.defaultOptions)
                    }), c
                }
                defaultQueryOptions(a) {
                    if (a._defaulted) return a;
                    let b = {
                        ...(0, n._)(this, h).queries,
                        ...this.getQueryDefaults(a.queryKey),
                        ...a,
                        _defaulted: !0
                    };
                    return b.queryHash || (b.queryHash = (0, s.J)(b.queryKey, b)), void 0 === b.refetchOnReconnect && (b.refetchOnReconnect = "always" !== b.networkMode), void 0 === b.throwOnError && (b.throwOnError = !!b.suspense), !b.networkMode && b.persister && (b.networkMode = "offlineFirst"), b.queryFn === s.V && (b.enabled = !1), b
                }
                defaultMutationOptions(a) {
                    return (null == a ? void 0 : a._defaulted) ? a : {
                        ...(0, n._)(this, h).mutations,
                        ...(null == a ? void 0 : a.mutationKey) && this.getMutationDefaults(a.mutationKey),
                        ...a,
                        _defaulted: !0
                    }
                }
                clear() {
                    (0, n._)(this, f).clear(), (0, n._)(this, g).clear()
                }
                constructor(a = {}) {
                    (0, o._)(this, f, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, g, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, h, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, i, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, j, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, k, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, l, {
                        writable: !0,
                        value: void 0
                    }), (0, o._)(this, m, {
                        writable: !0,
                        value: void 0
                    }), (0, p._)(this, f, a.queryCache || new w), (0, p._)(this, g, a.mutationCache || new z), (0, p._)(this, h, a.defaultOptions || {}), (0, p._)(this, i, new Map), (0, p._)(this, j, new Map), (0, p._)(this, k, 0)
                }
            });
        a.s(["f", 0, E], 436089)
    }, 428993, a => {
        var b = a.i(366157);
        let c = (0, b.f)({
                namespace: "creator-business",
                name: "isRevenueShareAgreementsEnabled",
                defaultValue: !1
            }),
            d = (0, b.f)({
                namespace: "creator-business",
                name: "enableVirtualTransactionsTab",
                defaultValue: !0
            }),
            e = (0, b.f)({
                namespace: "creator-business",
                name: "newCreatorWallets",
                defaultValue: !1
            }),
            f = (0, b.f)({
                namespace: "creator-business",
                name: "newTransactionsFlag",
                defaultValue: !1
            });
        a.s(["E", 0, e, "K", 0, f, "O", 0, d, "p", 0, c])
    }, 665869, a => {
        var b = a.i(366157);
        let c = (0, b.f)({
                namespace: "groups",
                name: "enableGroupGameEarlyTesters",
                defaultValue: !1
            }),
            d = (0, b.f)({
                namespace: "groups",
                name: "enableGroupModerationPage",
                defaultValue: !1
            }),
            e = (0, b.f)({
                namespace: "groups",
                name: "enableGroupDeactivation",
                defaultValue: !1
            });
        a.s(["K", 0, c, "Y", 0, d, "d", 0, e])
    }, 814984, a => {
        let b = (0, a.i(650502).l)("access-management"),
            c = encodeURIComponent("studio/CollaborationSettings"),
            d = async function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0,
                    c = await fetch(a, {
                        credentials: "include"
                    }),
                    e = c.status % 100 * 100;
                if (!c.ok && 500 === e && b < 2) return await new Promise(a => {
                    setTimeout(a, 2 ** (b + 1) * 500)
                }), d(a, b + 1);
                if (500 === e && 2 === b) throw Error("Failed to get feature access after 3 attempts");
                let f = await c.json();
                if ("object" != typeof f || null === f || !("access" in f)) throw Error('"access" not found in response');
                return f.access
            };
        a.s(["f", 0, async () => await d("".concat(b, "/v1/upsell-feature-access?nameSpace=").concat(c, "&featureName=").concat("ShouldShowCreatorHubBanner")) === "Granted"])
    }, 904969, a => {
        a.s(["$", 0, "https://devforum.roblox.com/t/age-check-notifications-in-studio-and-creator-hub/4117693", "A", 0, "2030-01-01T00:00:00.000Z", "M", 0, "https://devforum.roblox.com/t/age-check-notifications-in-studio-and-creator-hub/4117693", "X", 0, "2025-12-03T00:00:00.000Z", "c", 0, "2026-01-21T00:00:00.000Z", "i", 0, "https://www.roblox.com/my/account?creatorCollaboration", "v", 0, "https://www.roblox.com/my/account?creatorCollaboration"])
    }, 906791, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(458451),
            e = a.i(889311),
            f = a.i(823062),
            g = a.i(814984),
            h = a.i(904969);
        let i = "CreatorHub.AgeVerificationBannerSettings",
            j = (0, c.createContext)({
                isBannerVisible: !1,
                isBannerEligible: !1,
                isHighPriority: !1,
                dismissBanner: () => Promise.reject(Error("dismissBanner not implemented")),
                variant: "ageVerification"
            }),
            k = a => {
                let b = new Date(a);
                return new Date(b.getUTCFullYear(), b.getUTCMonth(), b.getUTCDate())
            };
        a.s(["G", 0, a => {
            let {
                children: l
            } = a, [m, n] = (0, c.useState)(!0), [o, p] = (0, c.useState)("doNotShow"), {
                isFetched: q,
                user: r
            } = (0, d.s)(), {
                unifiedLogger: s
            } = (0, f.X)(), [t] = (0, c.useState)(() => {
                let a = k(h.X),
                    b = k(h.A),
                    c = k(h.c),
                    d = new Date;
                return {
                    isHighPriority: c <= d,
                    isEnabled: a <= d && d < b
                }
            }), {
                isHighPriority: u,
                isEnabled: v
            } = t, w = (0, c.useCallback)(async () => {
                await (async () => {
                    localStorage.setItem(i, JSON.stringify({
                        dismissedAt: new Date().toISOString()
                    }))
                })(), n(!0)
            }, [n]);
            (0, c.useEffect)(() => {
                v && q && (null == r ? void 0 : r.id) && (async () => {
                    let a = !1;
                    try {
                        a = await (async () => {
                            let a, b = localStorage.getItem(i);
                            if (!b) return !1;
                            try {
                                let {
                                    dismissedAt: c
                                } = (a => {
                                    let b = JSON.parse(a);
                                    if (!(null == b ? void 0 : b.dismissedAt)) throw Error("Dismissed date must be set");
                                    let c = new Date(b.dismissedAt);
                                    if (Number.isNaN(c.getTime())) throw TypeError("Dismissed date string is not a valid date string");
                                    if (c.getTime() > Date.now()) throw Error("Dismissed date cannot be in the future");
                                    return {
                                        dismissedAt: c
                                    }
                                })(b);
                                a = c
                            } catch (a) {
                                return (async () => {
                                    localStorage.removeItem(i)
                                })(), !1
                            }
                            let c = new Date;
                            return a.getFullYear() === c.getFullYear() && a.getMonth() === c.getMonth() && a.getDate() === c.getDate()
                        })()
                    } catch (a) {
                        s.logErrorEvent({
                            eventName: e.f.AgeVerificationUpsellBannerError,
                            parameters: {
                                branch: "isDismissedToday",
                                error: a instanceof Error ? a.message : String(a)
                            }
                        })
                    }
                    n(a);
                    let b = "doNotShow";
                    try {
                        b = await (async () => await (0, g.f)() ? "ageVerification" : "doNotShow")()
                    } catch (a) {
                        s.logErrorEvent({
                            eventName: e.f.AgeVerificationUpsellBannerError,
                            parameters: {
                                branch: "getEligibility",
                                error: a instanceof Error ? a.message : String(a)
                            }
                        })
                    }
                    p(b)
                })().catch(a => {
                    s.logErrorEvent({
                        eventName: e.f.AgeVerificationUpsellBannerError,
                        parameters: {
                            branch: "runAsync",
                            error: a instanceof Error ? a.message : String(a)
                        }
                    })
                })
            }, [v, q, r, s]);
            let x = (0, c.useMemo)(() => {
                let a = v && "doNotShow" !== o;
                return {
                    isBannerVisible: a && !m,
                    isBannerEligible: a,
                    isHighPriority: u,
                    variant: "doNotShow" !== o ? o : "ageVerification",
                    dismissBanner: w
                }
            }, [v, o, m, u, w]);
            return (0, b.jsx)(j.Provider, {
                value: x,
                children: l
            })
        }, "p", 0, () => (0, c.useContext)(j)], 906791)
    }, 419652, a => {
        let b = (0, a.i(643766).createContext)({
            droppedFile: void 0,
            updateDroppedFile: () => {}
        });
        b.displayName = "CreateAssetForm", a.s(["f", 0, b])
    }, 968439, a => {
        var b, c = a.i(776203),
            d = a.i(532308),
            e = a.i(272593),
            f = ((b = {}).PrivacyPolicyUri = "privacyPolicyUri", b.TermsOfServiceUri = "termsOfServiceUri", b.Summary = "summary", b.Name = "name", b.CategoryJustification = "categoryJustification", b.VideoUri = "videoUri", b.RequestedCategory = "requestedCategory", b);
        let g = new class {
                createApplicationForUser(a) {
                    return this.applicationApi.applicationCreateApplicationForUser(a)
                }
                createApplicationForGroup(a) {
                    return this.applicationApi.applicationCreateApplicationForGroup(a)
                }
                getApplication(a) {
                    return this.applicationApi.applicationGetApplication(a)
                }
                updateApplication(a) {
                    return this.applicationApi.applicationUpdateApplication(a)
                }
                uploadApplicationImage(a) {
                    return this.applicationApi.applicationUploadApplicationImage(a)
                }
                deleteApplication(a) {
                    return this.applicationApi.applicationDeleteApplication(a)
                }
                listApplicationsForUser(a) {
                    return this.applicationApi.applicationListApplicationsForUser(a)
                }
                listApplicationsForGroup(a) {
                    return this.applicationApi.applicationListApplicationsForGroup(a)
                }
                getScopesConfiguration() {
                    return this.scopeApi.scopeGetScopes()
                }
                regenerateApplicationSecret(a) {
                    return this.applicationApi.applicationRegenerateApplicationSecret(a)
                }
                getMetadataInformation() {
                    return this.applicationApi.applicationGetApplicationManagementMetadata()
                }
                publishApplication(a) {
                    return this.applicationApi.applicationPublishApplication(a)
                }
                constructor() {
                    (0, c._)(this, "applicationApi", void 0), (0, c._)(this, "scopeApi", void 0);
                    let a = (0, e.f)("oauth", "bedev2");
                    this.applicationApi = new d.E(a), this.scopeApi = new d.l(a)
                }
            },
            h = (0, e.f)("oauth", "bedev2"),
            i = new d.d(h),
            j = new d.I(h);
        a.s(["U", 0, g, "Z", 0, {
            authorizationApi: i,
            discoveryApi: j
        }, "o", 0, f])
    }, 28850, a => {
        var b = a.i(776203),
            c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            },
            e = function() {
                return (e = Object.assign || function(a) {
                    for (var b, c = 1, d = arguments.length; c < d; c++)
                        for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                    return a
                }).apply(this, arguments)
            };

        function f(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function g(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }

        function h(a) {
            var b;
            return null == (b = a) ? b : {
                createdAt: (0, c.u)(b, "created_at") ? new Date(b.created_at) : void 0,
                expiresAt: (0, c.u)(b, "expires_at") ? new Date(b.expires_at) : void 0,
                id: (0, c.u)(b, "id") ? b.id : void 0,
                universeId: (0, c.u)(b, "universe_id") ? b.universe_id : void 0,
                values: (0, c.u)(b, "values") ? function(a) {
                    if (null == a) return a;
                    if ("SelectGracePeriod" === a.type) return e(e({}, null == a ? a : {
                        decisionEventId: a.decision_event_id,
                        type: a.type,
                        version: a.version
                    }), {
                        type: "SelectGracePeriod"
                    });
                    throw Error("No variant of CreatorAcknowledgmentValues exists with 'type=".concat(a.type, "'"))
                }(b.values) : void 0,
                visible: (0, c.u)(b, "visible") ? b.visible : void 0
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function i(a, b) {
            return null == a ? a : {
                items: (0, c.u)(a, "items") ? a.items.map(h) : void 0,
                nextCursor: (0, c.u)(a, "next_cursor") ? a.next_cursor : void 0
            }
        }

        function j(a) {
            var b;
            return null == (b = a) ? b : {
                createdAt: (0, c.u)(b, "created_at") ? new Date(b.created_at) : void 0,
                id: (0, c.u)(b, "id") ? b.id : void 0,
                policy: (0, c.u)(b, "policy") ? b.policy : void 0,
                policyLabelKey: (0, c.u)(b, "policy_label_key") ? b.policy_label_key : void 0
            }
        }
        var k = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return function(a, b) {
                    if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                    function c() {
                        this.constructor = a
                    }
                    d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
                }(b, a), b.prototype.creatorTransparencyServiceGetCreatorAcknowledgmentRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.id || void 0 === a.id) throw new c.w("id", "Required parameter requestParameters.id was null or undefined when calling creatorTransparencyServiceGetCreatorAcknowledgment.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/creator-acknowledgments/{id}".replace("{".concat("id", "}"), encodeURIComponent(String(a.id))),
                                        schemaPath: "/v1/creator-acknowledgments/{id}",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return h(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceGetCreatorAcknowledgment = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.creatorTransparencyServiceGetCreatorAcknowledgmentRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceGetRestrictionRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.contentId || void 0 === a.contentId) throw new c.w("contentId", "Required parameter requestParameters.contentId was null or undefined when calling creatorTransparencyServiceGetRestriction.");
                                    if (null === a.contentType || void 0 === a.contentType) throw new c.w("contentType", "Required parameter requestParameters.contentType was null or undefined when calling creatorTransparencyServiceGetRestriction.");
                                    return d = {}, void 0 !== a.contentId && (d.content_id = a.contentId), void 0 !== a.contentType && (d.content_type = a.contentType), e = {}, [4, this.request({
                                        path: "/v1/restriction",
                                        schemaPath: "/v1/restriction",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return null == a ? a : {
                                            isRestricted: (0, c.u)(a, "is_restricted") ? a.is_restricted : void 0,
                                            restrictionMessage: (0, c.u)(a, "restriction_message") ? a.restriction_message : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceGetRestriction = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.creatorTransparencyServiceGetRestrictionRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListCreatorAcknowledgmentsRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    return d = {}, void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/creator-acknowledgments",
                                        schemaPath: "/v1/creator-acknowledgments",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListCreatorAcknowledgments = function() {
                    return f(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.creatorTransparencyServiceListCreatorAcknowledgmentsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListUniverseCreatorAcknowledgmentsRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new c.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling creatorTransparencyServiceListUniverseCreatorAcknowledgments.");
                                    return d = {}, void 0 !== a.cursor && (d.cursor = a.cursor), void 0 !== a.limit && (d.limit = a.limit), e = {}, [4, this.request({
                                        path: "/v1/universes/{universe_id}/creator-acknowledgments".replace("{".concat("universe_id", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/universes/{universe_id}/creator-acknowledgments",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return i(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListUniverseCreatorAcknowledgments = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.creatorTransparencyServiceListUniverseCreatorAcknowledgmentsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListUniverseViolationsRaw = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        var d, e, f;
                        return g(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.universeId || void 0 === a.universeId) throw new c.w("universeId", "Required parameter requestParameters.universeId was null or undefined when calling creatorTransparencyServiceListUniverseViolations.");
                                    return d = {}, e = {}, [4, this.request({
                                        path: "/v1/universes/{universe_id}/violations".replace("{".concat("universe_id", "}"), encodeURIComponent(String(a.universeId))),
                                        schemaPath: "/v1/universes/{universe_id}/violations",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new c.H(f, function(a) {
                                        return null == a ? a : {
                                            items: (0, c.u)(a, "items") ? a.items.map(j) : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.creatorTransparencyServiceListUniverseViolations = function(a, b) {
                    return f(this, void 0, void 0, function() {
                        return g(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.creatorTransparencyServiceListUniverseViolationsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            l = c,
            m = a.i(272593);
        class n extends l._ {
            async getRestriction(a, b, c) {
                return this.api.creatorTransparencyServiceGetRestriction({
                    contentId: a,
                    contentType: b
                }, c)
            }
            async listCreatorAcknowledgments(a, b, c) {
                return this.api.creatorTransparencyServiceListCreatorAcknowledgments({
                    cursor: a,
                    limit: b
                }, c)
            }
            async listUniverseCreatorAcknowledgments(a, b, c, d) {
                return this.api.creatorTransparencyServiceListUniverseCreatorAcknowledgments({
                    universeId: a,
                    cursor: b,
                    limit: c
                }, d)
            }
            async listUniverseViolations(a, b) {
                return this.api.creatorTransparencyServiceListUniverseViolations({
                    universeId: a
                }, b)
            }
            async getUniverseViolation(a, b) {
                let c = await this.request({
                    path: "/v1/universes/".concat(a, "/violations/").concat(encodeURIComponent(b)),
                    schemaPath: "/v1/universes/{universe_id}/violations/{violation_id}",
                    method: "GET",
                    headers: {}
                });
                return new l.H(c, a => ({
                    ...j(a),
                    appealBy: void 0 === a.appeal_by ? void 0 : new Date(a.appeal_by),
                    canAppeal: a.can_appeal,
                    appeals: a.appeals.map(a => ({
                        state: a.state,
                        createdAt: new Date(a.created_at),
                        decidedAt: void 0 === a.decided_at ? void 0 : new Date(a.decided_at),
                        submitterUserId: a.submitter_user_id,
                        message: a.message
                    })),
                    moderatorNote: a.moderator_note
                })).value()
            }
            async createUniverseViolationAppeal(a, b, c) {
                let d = await this.request({
                    path: "/v1/universes/".concat(a, "/violations/").concat(encodeURIComponent(b), "/appeals"),
                    schemaPath: "/v1/universes/{universe_id}/violations/{violation_id}/appeals",
                    method: "POST",
                    headers: {
                        "Content-Type": "application/json"
                    },
                    body: {
                        message: c
                    }
                });
                return new l.H(d, a => ({
                    state: a.state,
                    createdAt: new Date(a.created_at),
                    message: a.message
                })).value()
            }
            constructor() {
                let a = (0, m.f)("creator-transparency-service", "bedev2");
                super(a), (0, b._)(this, "api", void 0), this.api = new k(a)
            }
        }
        let o = new n;
        a.s(["f", 0, o], 28850)
    }, 66424, a => {
        var b = a.i(197881),
            c = a.i(428256),
            c = c,
            d = c,
            e = a.i(272593);
        let f = new b.N((0, e.f)("creator-wallets", "bedev2"));

        function g(a) {
            if (void 0 === a) return;
            if (!/^[1-9]\d*$/.test(a)) throw TypeError("Creator Wallet group id must be a positive integer");
            let b = Number(a);
            if (!Number.isSafeInteger(b)) throw TypeError("Creator Wallet group id must be a safe integer");
            return b
        }
        a.s(["f", 0, {
            getOnboardingState(a, b) {
                let d = g(a);
                return (0, c.w)(void 0 === d ? f.v1SelfOnboardingStateGet({}, b) : f.v1GroupCreatorWalletIdGroupIdOnboardingStateGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            getOnboardingRequirements: a => (0, c.w)(f.v1SelfOnboardingRequirementsGet({}, a)),
            selectOnboardingAccountType: a => (0, c.w)(f.v1SelfOnboardingAccountTypeselectPost({
                selectOnboardingAccountTypeRequest: a
            })),
            acceptOnboardingTerms: a => (0, c.w)(f.v1SelfOnboardingTermsacceptPost({
                acceptOnboardingTermsRequest: a
            })),
            deleteOnboardingDraft: () => (0, c.w)(f.v1SelfOnboardingDraftDelete({})),
            acknowledgeOnboardingStatus(a, b) {
                let d = g(b);
                return (0, c.w)(void 0 === d ? f.v1SelfOnboardingStatusacknowledgePost({
                    acknowledgeOnboardingStatusRequest: a
                }) : f.v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePost({
                    creatorWalletIdGroupId: d,
                    acknowledgeOnboardingStatusRequest: a
                }))
            },
            getSanctionsScreening: a => (0, c.w)(f.v1SelfOnboardingSanctionsScreeningGet({}, a)),
            startSanctionsScreening: () => (0, c.w)(f.v1SelfOnboardingSanctionsScreeningstartPost({
                startSanctionsScreeningRequest: {}
            })),
            async initializeSanctionsScreeningEmbedding() {
                let a = await (0, c.w)(f.v1SelfOnboardingSanctionsScreeningEmbeddinginitializePost({
                    initializeSanctionsScreeningEmbeddingRequest: {}
                }));
                return (0, d.n)(a)
            },
            getTaxRestrictionState: a => (0, c.w)(f.v1SelfTaxRestrictionGet(a)),
            optOutTaxRestrictionCase: a => (0, c.w)(f.v1SelfTaxRestrictionCaseoptOutPost({
                optOutTaxRestrictionCaseRequest: a
            })),
            getWalletBalance(a, b) {
                let d = g(a);
                return (0, c.w)(void 0 === d ? f.v1SelfWalletBalanceGet({}, b) : f.v1GroupCreatorWalletIdGroupIdWalletBalanceGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            getWalletEarningsEstimate(a, b) {
                let d = g(a);
                return (0, c.w)(void 0 === d ? f.v1SelfWalletEarningsEstimateGet({}, b) : f.v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            listBeneficiaries(a, b, d) {
                let e = g(a),
                    h = (null == d ? void 0 : d.includeArchived) ? {
                        includeArchived: !0
                    } : {};
                return (0, c.w)(void 0 === e ? f.v1SelfWalletBeneficiariesGet(h, b) : f.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGet({
                    creatorWalletIdGroupId: e,
                    ...h
                }, b))
            },
            initializeKycEmbedding(a, b) {
                let d = g(b);
                return (0, c.w)(void 0 === d ? f.v1SelfOnboardingKycEmbeddinginitializePost({
                    initializeKycEmbeddingRequest: a
                }) : f.v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeKycEmbeddingRequest: a
                }))
            },
            initializeKycRfiEmbedding(a, b) {
                let d = g(b);
                return (0, c.w)(void 0 === d ? f.v1SelfOnboardingKycRfiEmbeddinginitializePost({
                    initializeKycRfiEmbeddingRequest: a
                }) : f.v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeKycRfiEmbeddingRequest: a
                }))
            },
            async initializeBeneficiaryEmbedding(a, b) {
                let d = g(b);
                return function(a) {
                    let {
                        clientId: b,
                        authCode: c,
                        loginAs: d
                    } = a;
                    if ("string" != typeof b || "string" != typeof c) throw TypeError("InitializeBeneficiaryEmbedding returned an unexpected payload");
                    return {
                        clientId: b,
                        authCode: c,
                        loginAs: d
                    }
                }(await (0, c.w)(void 0 === d ? f.v1SelfWalletBeneficiaryEmbeddinginitializePost({
                    initializeBeneficiaryEmbeddingRequest: a
                }) : f.v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeBeneficiaryEmbeddingRequest: a
                })))
            },
            async saveBeneficiary(a, b) {
                let d = g(b);
                return function(a) {
                    let {
                        beneficiary: b
                    } = a;
                    if (!b || "string" != typeof b.beneficiaryId) throw TypeError("SaveBeneficiary returned an unexpected payload");
                    return b
                }(await (0, c.w)(void 0 === d ? f.v1SelfWalletBeneficiariesPost({
                    saveBeneficiaryRequest: a
                }) : f.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPost({
                    creatorWalletIdGroupId: d,
                    saveBeneficiaryRequest: a
                })))
            },
            archiveBeneficiary(a, b) {
                let d = g(b);
                return (0, c.w)(void 0 === d ? f.v1SelfWalletBeneficiariesBeneficiaryIdDelete({
                    beneficiaryId: a
                }) : f.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDelete({
                    creatorWalletIdGroupId: d,
                    beneficiaryId: a
                }))
            },
            initiateWithdrawal(a, b) {
                let d = g(b);
                return (0, c.w)(f.v1WalletWithdrawalsPost({
                    initiateWithdrawalRequest: {
                        ...a,
                        creatorWalletId: void 0 === d ? a.creatorWalletId : {
                            ...a.creatorWalletId,
                            groupId: d
                        }
                    }
                }))
            }
        }], 66424)
    }, 998683, a => {
        var b = a.i(776203),
            c = a.i(658867),
            d = a.i(272593);
        let e = new class {
            async getLocale(a) {
                return this.localeApi.v1LocalesGet(a)
            }
            async getUserLocalizationLocusSupportedLocales() {
                return this.localeApi.v1LocalesUserLocalizationLocusSupportedLocalesGet()
            }
            async getSupportedLocalesForCreators(a) {
                return this.localeApi.v1LocalesSupportedLocalesForCreatorsGet(a)
            }
            async getSupportedLocalesForFeature(a) {
                return this.localeApi.v1LocalesSupportedLocalesForFeatureGet(a)
            }
            constructor() {
                (0, b._)(this, "localeApi", void 0), this.localeApi = new c.J((0, d.f)("locale", "bedev1"))
            }
        };
        a.s(["f", 0, e])
    }, 607204, a => {
        var b = a.i(581395),
            c = a.i(272593),
            d = a.i(127403);
        let e = (0, c.f)("orgs", "bedev2", {
                middleware: [new d.f]
            }),
            f = new b.f(e),
            g = new b.R(e),
            h = new b.U(e),
            i = new b.V(e),
            j = new b.B(e);
        a.s(["f", 0, {
            organizationClient: {
                getOrganization: async a => f.v1OrganizationsGet({
                    groupId: a
                })
            },
            invitationClient: {
                createInvitation: async (a, b) => g.v1OrganizationsOrganizationIdInvitationsPost({
                    organizationId: a,
                    createInvitationRequestModel: b
                }),
                getInvitationsByOrganizationId: async (a, b, c) => g.v1OrganizationsOrganizationIdInvitationsGet({
                    organizationId: a,
                    pageToken: b,
                    maxPageSize: c
                }),
                getInvitation: async (a, b) => g.v1OrganizationsOrganizationIdInvitationsInvitationIdGet({
                    organizationId: a,
                    invitationId: b
                }),
                acceptOrDeclineInvitation: async (a, b, c) => g.v1OrganizationsOrganizationIdInvitationsInvitationIdPatch({
                    organizationId: a,
                    invitationId: b,
                    updateInvitationRequestModel: c
                }),
                deleteInvitationById: async (a, b) => g.v1OrganizationsOrganizationIdInvitationsInvitationIdDelete({
                    organizationId: a,
                    invitationId: b
                }),
                getRoleIdsByInvitationId: async (a, b) => g.v1OrganizationsOrganizationIdInvitationsInvitationIdRoleIdsGet({
                    organizationId: a,
                    invitationId: b
                })
            },
            roleClient: {
                createRole: async (a, b) => h.v1OrganizationsOrganizationIdRolesPost({
                    organizationId: a,
                    createOrUpdateRoleRequestModel: b
                }),
                getRoleMetadata: async (a, b, c) => h.v1OrganizationsOrganizationIdRolesRoleIdMetadataGet({
                    organizationId: a,
                    roleId: b,
                    isDefault: c
                }),
                updateRoleMetadata: async (a, b, c) => h.v1OrganizationsOrganizationIdRolesRoleIdMetadataPatch({
                    organizationId: a,
                    roleId: b,
                    createOrUpdateRoleRequestModel: c
                }),
                updateRolePosition: async (a, b, c) => h.v1OrganizationsOrganizationIdRolesRoleIdPositionPatch({
                    organizationId: a,
                    roleId: b,
                    updateRolePositionRequestModel: c
                }),
                getRolesByOrganization: async (a, b, c) => h.v1OrganizationsOrganizationIdRolesGet({
                    organizationId: a,
                    pageToken: b,
                    maxPageSize: c
                }),
                deleteRole: async (a, b) => h.v1OrganizationsOrganizationIdRolesRoleIdDelete({
                    organizationId: a,
                    roleId: b
                }),
                getInvitationsWithRole: async (a, b, c, d) => h.v1OrganizationsOrganizationIdRolesRoleIdInvitationsGet({
                    organizationId: a,
                    roleId: b,
                    pageToken: c,
                    maxPageSize: d
                })
            },
            userClient: {
                getUserInvitationByOrganization: async (a, b) => i.v1OrganizationsOrganizationIdUsersUserIdInvitationsGet({
                    organizationId: a,
                    userId: b
                }),
                addUserToOrganization: async (a, b) => i.v1OrganizationsOrganizationIdUsersUserIdPost({
                    organizationId: a,
                    userId: b
                })
            },
            groupUniversePayoutClient: {
                getUniversePayouts: async a => j.v1OrganizationsOrganizationIdPayoutsUniverseIdGet(a),
                updateUniversePayouts: async a => j.v1OrganizationsOrganizationIdPayoutsUniverseIdPatch(a),
                findUniversePayouts: async a => j.v1OrganizationsOrganizationIdPayoutsUniversesGet(a),
                getLatestOneTimePayoutForUsers: async (a, b) => {
                    let c = {
                        organizationId: a,
                        userIds: b.map(String)
                    };
                    return j.v1OrganizationsOrganizationIdPayoutsLatestGet(c)
                },
                getSuggestedPayouts: async a => j.v1OrganizationsOrganizationIdPayoutsSuggestedGet({
                    organizationId: a
                })
            }
        }])
    }, 196990, a => {
        var b = a.i(776203),
            c = a.i(623127),
            d = a.i(272593);
        let e = new class {
            async acceptUserAgreements(a) {
                let b = {
                    insertAcceptancesRequest: {
                        acceptances: a.map(a => ({
                            agreementId: a
                        }))
                    }
                };
                return this.acceptanceApi.acceptanceInsert(b)
            }
            async getLuobuUserAgreement(a) {
                return (await this.agreementResolutionApi.agreementResolutionGetByContext({
                    clientType: a.clientType
                })).filter(a => a.regulationType !== c.z.Luobu)
            }
            getUserAgreements(a) {
                return this.agreementResolutionApi.agreementResolutionGetByContext(a)
            }
            constructor() {
                (0, b._)(this, "agreementResolutionApi", void 0), (0, b._)(this, "acceptanceApi", void 0);
                let a = (0, d.f)("user-agreements", "bedev2");
                this.agreementResolutionApi = new c.g(a), this.acceptanceApi = new c.b(a)
            }
        };
        a.s(["f", 0, e])
    }, 790806, a => {
        var b = a.i(776203),
            c = a.i(110592),
            d = a.i(272593);
        let e = new class {
                getAgeBracket() {
                    return this.usersApi.v1UsersAuthenticatedAgeBracketGet()
                }
                getAuthenticatedUser() {
                    return this.usersApi.v1UsersAuthenticatedGet()
                }
                async validateDisplayName(a) {
                    await this.displayNameApi.v1DisplayNamesValidateGet(a)
                }
                searchUsers(a, b, c) {
                    return this.userSearchApi.v1UsersSearchGet({
                        keyword: a,
                        limit: b,
                        cursor: c
                    })
                }
                getUserById(a) {
                    return this.usersApi.v1UsersUserIdGet({
                        userId: a
                    })
                }
                getUsersByIds(a) {
                    return this.usersApi.v1UsersPost({
                        request: {
                            userIds: a
                        }
                    })
                }
                constructor() {
                    (0, b._)(this, "displayNameApi", void 0), (0, b._)(this, "usersApi", void 0), (0, b._)(this, "userSearchApi", void 0);
                    let a = (0, d.f)("users", "bedev1");
                    this.displayNameApi = new c.p(a), this.usersApi = new c.h(a), this.userSearchApi = new c.y(a)
                }
            },
            f = new c.h((0, d.f)("users", "bedev1"));
        a.s(["U", 0, e, "V", 0, {
            usersApi: f
        }])
    }, 127403, a => {
        a.s(["f", 0, class {
            post(a) {
                let {
                    fetch: b,
                    url: c,
                    init: d,
                    response: e
                } = a, f = new URL(c);
                return "POST" !== d.method && "PATCH" !== d.method || "true" === f.searchParams.get("isSecure") || 403 !== e.status ? Promise.resolve(e) : (f.searchParams.set("isSecure", "true"), b(f.toString(), d))
            }
        }])
    }, 950492, a => {
        a.s(["f", 0, async a => {
            let b, {
                    api: c,
                    getItems: d,
                    getPageToken: e
                } = a,
                f = [];
            do {
                let a = await c(b);
                f = f.concat(d(a)), b = e(a)
            } while (b) return f
        }])
    }, 945451, 330159, 641831, a => {
        var b = a.i(643766),
            c = a.i(533414),
            d = a.i(814975);
        let e = a => () => {
                var e;
                let {
                    user: f
                } = (0, d.f)(), g = "".concat(a, ".").concat(null != (e = null == f ? void 0 : f.id) ? e : "anonymous"), [h, i] = (0, c.j)(g, []);
                return {
                    dismissAcks: (0, b.useCallback)(a => {
                        i(b => [...new Set([...b, ...a.map(a => {
                            var b;
                            return null != (b = a.id) ? b : ""
                        })])])
                    }, [i]),
                    filterAcks: (0, b.useMemo)(() => {
                        let a = new Set(h);
                        return b => b.filter(b => {
                            var c;
                            return !a.has(null != (c = b.id) ? c : "")
                        })
                    }, [h])
                }
            },
            f = e("creatorTransparencyAcknowledgments.dismissed.overlay"),
            g = e("creatorTransparencyAcknowledgments.dismissed.banner");
        a.s(["D", 0, g, "l", 0, f], 945451);
        let h = a => {
            if (!(!(a instanceof Date) || Number.isNaN(a.getTime()))) return a.toISOString()
        };
        a.s(["f", 0, (a, b) => {
            let c = h(a.createdAt),
                d = h(a.expiresAt),
                e = {};
            return a.id && (e.acknowledgmentId = a.id), c && (e.createdAt = c), d && (e.expiresAt = d), b.decisionEventId && (e.decisionEventId = b.decisionEventId), a.universeId && (e.universeId = a.universeId.toString()), e
        }], 330159), a.s(["f", 0, a => "https://".concat("roblox.com", "/safety-dashboard#/violations/").concat(encodeURIComponent(a))], 641831)
    }, 719338, 672401, a => {
        var b = a.i(643766);
        let c = (0, b.createContext)({
            isOrganizationRefreshRequired: !1,
            organization: void 0,
            refreshOrganization: () => ({}),
            isOrganizationLoading: !1
        });
        c.displayName = "Organization", a.s(["f", 0, c], 672401), a.s(["f", 0, function() {
            return (0, b.useContext)(c)
        }], 719338)
    }, 911502, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(128252),
            e = a.i(79187),
            f = a.i(814975),
            g = a.i(607204),
            h = a.i(581395),
            i = a.i(881670),
            j = a.i(509049),
            k = a.i(745873),
            l = a.i(433285),
            m = a.i(148792),
            n = a.i(811314),
            o = a.i(8994),
            p = a.i(870999),
            q = a.i(47277),
            r = a.i(67243),
            s = a.i(12246),
            t = a.i(156071),
            u = a.i(790806),
            v = a.i(759283),
            w = a.i(719338);
        let x = (0, r.f)()(() => ({
                dialogTitle: {
                    marginBottom: 12
                },
                dialogContent: {
                    paddingBottom: 0
                },
                dialogSubActions: {
                    "& > button:not(:last-child)": {
                        marginRight: 8
                    }
                }
            })),
            y = (0, e.K)(a => {
                let {
                    open: d,
                    onClose: f,
                    invitation: i
                } = a, {
                    translate: j
                } = (0, e.A)(), {
                    organization: k
                } = (0, w.f)(), {
                    classes: {
                        dialogTitle: r,
                        dialogContent: y,
                        dialogSubActions: z
                    }
                } = x(), {
                    enqueue: A,
                    close: B
                } = (0, s.J)(), C = (0, c.useCallback)(a => {
                    A({
                        message: a,
                        anchorOrigin: {
                            vertical: "bottom",
                            horizontal: "center"
                        },
                        autoHideDuration: v.A,
                        autoHide: !0,
                        onClose: B
                    })
                }, [A, B]), [D, E] = (0, c.useState)(), [F, G] = (0, c.useState)(), [H, I] = (0, c.useState)(), [J, K] = (0, c.useState)(), L = (0, c.useCallback)(async () => {
                    if (null == i ? void 0 : i.senderUserId) try {
                        let a = await u.U.getUserById(Number.parseInt(i.senderUserId, 10));
                        I(a.name), K(!1)
                    } catch (a) {
                        K(!0)
                    }
                }, [i]), M = (0, c.useCallback)(async () => {
                    if ((null == k ? void 0 : k.id) && (null == k ? void 0 : k.groupId)) try {
                        let a = await t.U.getGroupInfo(Number.parseInt(k.groupId, 10));
                        E(null == a ? void 0 : a.name)
                    } catch (a) {
                        C(j("Error.GroupInformation"))
                    }
                }, [null == k ? void 0 : k.groupId, null == k ? void 0 : k.id, C, j]);
                (0, c.useEffect)(() => {
                    L(), M()
                }, [M, L]);
                let N = (0, c.useCallback)(() => {
                        f(void 0)
                    }, [f]),
                    O = (0, c.useCallback)(async () => {
                        if ((null == i ? void 0 : i.organizationId) && (null == i ? void 0 : i.id)) {
                            G(!0);
                            try {
                                await g.f.invitationClient.acceptOrDeclineInvitation(i.organizationId, i.id, {
                                    status: h.P.Declined
                                }), f(!1)
                            } catch (a) {
                                C(j("Error.DecliningInvitation")), G(!1)
                            }
                        }
                    }, [i.id, i.organizationId, f, C, j]),
                    P = (0, c.useCallback)(async () => {
                        if ((null == i ? void 0 : i.organizationId) && (null == i ? void 0 : i.id)) {
                            G(!0);
                            try {
                                await g.f.invitationClient.acceptOrDeclineInvitation(i.organizationId, i.id, {
                                    status: h.P.Accepted
                                }), f(!0)
                            } catch (a) {
                                C(j("Error.AcceptingInvitation")), G(!1)
                            }
                        }
                    }, [i.id, i.organizationId, f, C, j]);
                return (0, b.jsxs)(m.f, {
                    maxWidth: "Medium",
                    open: d,
                    children: [(0, b.jsx)(o.f, {
                        className: y,
                        children: (0, b.jsxs)(p.f, {
                            container: !0,
                            wrap: "wrap",
                            alignItems: "flex-start",
                            children: [(0, b.jsx)(p.f, {
                                container: !0,
                                children: (0, b.jsx)(q.f, {
                                    variant: "h4",
                                    className: r,
                                    children: j("Label.JoinOrganization", {
                                        organizationName: null != D ? D : j("Label.Group")
                                    })
                                })
                            }), (0, b.jsx)(p.f, {
                                container: !0,
                                children: (0, b.jsx)(q.f, {
                                    variant: "body1",
                                    children: J ? j("Message.JoinOrganizationWithoutUsername") : j("Message.JoinOrganization", {
                                        username: null != H ? H : ""
                                    })
                                })
                            })]
                        })
                    }), (0, b.jsx)(n.f, {
                        children: (0, b.jsxs)(p.f, {
                            container: !0,
                            justifyContent: "space-between",
                            children: [(0, b.jsx)(l.f, {
                                variant: "outlined",
                                color: "primary",
                                size: "small",
                                onClick: N,
                                disabled: F,
                                children: j("Action.NotNow")
                            }), (0, b.jsxs)(p.f, {
                                className: z,
                                children: [(0, b.jsx)(l.f, {
                                    variant: "outlined",
                                    color: "primary",
                                    size: "small",
                                    onClick: O,
                                    disabled: F,
                                    children: j("Action.Decline")
                                }), (0, b.jsx)(l.f, {
                                    variant: "contained",
                                    color: "primaryBrand",
                                    size: "small",
                                    onClick: P,
                                    loading: F,
                                    children: j("Action.Accept")
                                })]
                            })]
                        })
                    })]
                })
            }, [i.f.Organization]),
            z = (0, r.f)()(() => ({
                dialogTitle: {
                    marginBottom: 12
                },
                dialogContent: {
                    paddingBottom: 0
                },
                dialogActions: {
                    margin: "0px 16px 0px 16px"
                }
            })),
            A = (0, e.K)(a => {
                let {
                    open: d,
                    onClose: f,
                    invitation: g,
                    accepted: h
                } = a, {
                    translate: i
                } = (0, e.A)(), {
                    classes: {
                        dialogTitle: j,
                        dialogContent: k,
                        dialogActions: r
                    }
                } = z(), [s, t] = (0, c.useState)(), [v, w] = (0, c.useState)(), x = (0, c.useCallback)(async () => {
                    if (null == g ? void 0 : g.senderUserId) try {
                        let a = await u.U.getUserById(Number.parseInt(g.senderUserId, 10));
                        t(a.name), w(!1)
                    } catch (a) {
                        w(!0)
                    }
                }, [g]);
                (0, c.useEffect)(() => {
                    x()
                }, [x]);
                let y = (0, c.useCallback)(() => {
                    f()
                }, [f]);
                return (0, b.jsxs)(m.f, {
                    maxWidth: "Medium",
                    open: d,
                    onClose: f,
                    children: [(0, b.jsx)(o.f, {
                        className: k,
                        children: (0, b.jsxs)(p.f, {
                            container: !0,
                            wrap: "wrap",
                            alignItems: "flex-start",
                            children: [(0, b.jsx)(q.f, {
                                variant: "h4",
                                className: j,
                                children: i(h ? "Label.InvitationAccepted" : "Label.InvitationDeclined")
                            }), (0, b.jsx)(q.f, {
                                variant: "body1",
                                children: h ? (0, b.jsx)(b.Fragment, {
                                    children: v ? i("Message.InvitationAcceptedWithoutUsername") : i("Message.InvitationAccepted", {
                                        username: null != s ? s : ""
                                    })
                                }) : (0, b.jsx)(b.Fragment, {
                                    children: v ? i("Message.InvitationDeclinedWithoutUsername") : i("Message.InvitationDeclined", {
                                        username: null != s ? s : ""
                                    })
                                })
                            })]
                        })
                    }), (0, b.jsx)(n.f, {
                        className: r,
                        children: (0, b.jsx)(p.f, {
                            container: !0,
                            justifyContent: "flex-end",
                            children: (0, b.jsx)(l.f, {
                                variant: "contained",
                                color: "primaryBrand",
                                size: "small",
                                onClick: y,
                                children: i("Action.Close")
                            })
                        })
                    })]
                })
            }, [i.f.Organization]);
        var B = a.i(582977),
            C = a.i(672401);
        let D = (0, e.K)(a => {
            let {
                children: e
            } = a, i = (0, d.useRouter)(), {
                user: l
            } = (0, f.f)(), m = (0, k.W)(), {
                currentItemGroupId: n
            } = (0, j.f)(), [o, p] = (0, c.useState)(), [q, r] = (0, c.useState)(), [s, t] = (0, c.useState)(!1), [u, v] = (0, c.useState)(!1), [w, x] = (0, c.useState)(), [z, D] = (0, c.useState)(!1), E = null == l ? void 0 : l.id, F = (0, c.useMemo)(() => {
                var a;
                return null != (a = null == m ? void 0 : m.id) ? a : n
            }, [m, n]), G = i.query[B.L], H = i.isReady, I = (0, c.useCallback)(() => {
                d.default.push("https://create.".concat("roblox.com", "/dashboard/creations"))
            }, []), J = (0, c.useCallback)(async a => {
                if (!E) return void r(null);
                try {
                    let b = await g.f.userClient.getUserInvitationByOrganization(a, E.toString());
                    r(b)
                } catch (a) {
                    r(null), I()
                }
            }, [E, I]), K = (0, c.useCallback)(async () => {
                if (H) {
                    v(!0);
                    try {
                        if ("string" == typeof G) return void await J(G);
                        if (!F) return void p(null);
                        if (r(null), F) {
                            let a = await g.f.organizationClient.getOrganization(F.toString());
                            p(a)
                        } else p(void 0);
                        t(!1)
                    } catch (a) {
                        p(null), r(null)
                    } finally {
                        v(!1)
                    }
                }
            }, [F, J, G, H]), L = (0, c.useCallback)(() => {
                t(!0), K()
            }, [K]), M = (0, c.useMemo)(() => ({
                organization: o,
                refreshOrganization: L,
                isOrganizationRefreshRequired: s,
                isOrganizationLoading: u
            }), [o, L, s, u]);
            return (0, c.useEffect)(() => {
                K()
            }, [K]), (0, b.jsx)(C.f.Provider, {
                value: M,
                children: (0, b.jsxs)(b.Fragment, {
                    children: [e, q && (0, b.jsxs)(b.Fragment, {
                        children: [(0, b.jsx)(y, {
                            open: q.invitationStatusType === h.P.Open && void 0 === w,
                            onClose: a => {
                                !0 === a ? (x(!0), D(!0)) : !1 === a ? (x(!1), D(!0)) : (I(), r(null))
                            },
                            invitation: q
                        }), (0, b.jsx)(A, {
                            open: z,
                            onClose: () => {
                                D(!1), !0 === w && L(), I()
                            },
                            invitation: q,
                            accepted: !0 === w
                        })]
                    })]
                })
            })
        }, [i.f.Organization]);
        a.s(["f", 0, D], 911502)
    }, 748411, a => {
        var b = a.i(910272),
            c = a.i(773057);
        a.s(["f", 0, a => (0, b.f)({
            queryKey: ["universeDetails", a],
            queryFn: () => {
                if (void 0 === a || !Number.isFinite(a)) throw Error("universeId is required");
                return c.f.getUniverseDetails(a)
            },
            enabled: void 0 !== a && Number.isFinite(a),
            staleTime: 3e5,
            refetchOnMount: !1
        })])
    }, 892963, a => {
        var b = a.i(785517),
            c = a.i(79187),
            d = a.i(493924);
        a.s(["f", 0, () => {
            let {
                translate: a
            } = (0, c.A)();
            return (0, b.jsx)(d.U, {
                size: "large",
                illustration: "noPermissions",
                title: a("Description.AccessDenied"),
                description: a("Label.AccessDenied")
            })
        }])
    }, 269966, a => {
        var b = a.i(785517),
            c = a.i(79187),
            d = a.i(350898),
            e = a.i(870999),
            f = a.i(47277),
            g = a.i(814975),
            h = a.i(881670),
            i = a.i(761084),
            j = a.i(584147),
            k = a.i(892963),
            l = a.i(493924);

        function m() {
            let {
                translate: a
            } = (0, c.A)();
            return (0, b.jsx)(l.U, {
                size: "large",
                illustration: "noPermissions",
                title: a("Description.AccessDeniedAgeOrRegion"),
                description: a("Label.AccessDeniedAgeOrRegion")
            })
        }
        var n = a.i(42361);
        let o = (0, c.K)(a => {
            let {
                errorCode: h,
                isAgeOrRegionRestricted: l = !1
            } = a, {
                user: o
            } = (0, g.f)(), {
                translate: p
            } = (0, c.A)(), q = (0, d.f)(a => a.breakpoints.down("Medium")), {
                classes: {
                    root: r,
                    background: s,
                    loggedinErrorArea: t,
                    guestErrorArea: u,
                    errorImage: v,
                    textHeader: w,
                    loggedinImageArea: x,
                    guestImageArea: y
                }
            } = (0, n.f)(), {
                headingKey: z,
                descriptionKey: A
            } = j.f[h], B = null !== o;
            return 403 === h ? l ? (0, b.jsx)(m, {}) : (0, b.jsx)(k.f, {}) : (0, b.jsx)(e.f, {
                className: r,
                alignItems: "center",
                justifyContent: "center",
                container: !0,
                children: (0, b.jsxs)(e.f, {
                    container: !0,
                    item: !0,
                    className: s,
                    justifyContent: "center",
                    alignItems: "flex-start",
                    children: [(0, b.jsxs)(e.f, {
                        item: !0,
                        className: B ? t : u,
                        Medium: 6,
                        children: [(0, b.jsx)(f.f, {
                            color: "primary",
                            variant: "h1",
                            className: w,
                            align: q ? "center" : "left",
                            children: p(z)
                        }), (0, b.jsx)("br", {}), (0, b.jsx)(f.f, {
                            color: "secondary",
                            align: q ? "center" : "left",
                            children: p(A)
                        })]
                    }), (0, b.jsx)(e.f, {
                        item: !0,
                        className: B ? x : y,
                        Medium: 6,
                        children: (0, b.jsx)("img", {
                            className: v,
                            src: i.o,
                            alt: "error",
                            width: i.z,
                            height: i.z
                        })
                    })]
                })
            })
        }, [h.f.Error]);
        a.s(["f", 0, o], 269966)
    }, 758835, a => {
        var b = a.i(643766),
            c = a.i(128252);
        let d = () => {
            let a = Error("Blocking route change for unsaved changes");
            throw Object.assign(a, {
                cancelled: !0
            }), a
        };
        a.s(["f", 0, (a, e) => {
            (0, b.useEffect)(() => {
                let b = void 0 !== a ? a(d) : void 0;
                return b && c.default.events.on("routeChangeStart", b), () => {
                    b && c.default.events.off("routeChangeStart", b)
                }
            }, [a]), (0, b.useEffect)(() => (e && c.default.events.on("routeChangeComplete", e), () => {
                e && c.default.events.off("routeChangeComplete", e)
            }), [e])
        }])
    }, 681559, 272749, a => {
        var b = a.i(79187),
            c = a.i(998683);
        let d = {
            en_us: b.v.English,
            es_es: b.v.Spanish,
            fr_fr: b.v.French,
            de_de: b.v.German,
            it_it: b.v.Italian,
            pt_br: b.v.BrazilPortuguese,
            ko_kr: b.v.Korean,
            zh_cn: b.v.SimplifiedChinese,
            zh_tw: b.v.TraditionalChinese,
            ja_jp: b.v.Japanese,
            ru_ru: b.v.Russian,
            id_id: b.v.Indonesian,
            pl_pl: b.v.Polish,
            vi_vn: b.v.Vietnamese,
            th_th: b.v.Thai,
            hi_in: b.v.Hindi,
            nl_nl: b.v.Dutch
        };
        class e extends b.d {
            async loadRuntimeLocaleInfo() {
                let {
                    generalExperience: a
                } = await c.f.getUserLocalizationLocusSupportedLocales(), e = null == a ? void 0 : a.locale;
                if (void 0 === e) return this.defaultLocaleInfo;
                if (e in d) {
                    let a = d[e];
                    return {
                        locale: a,
                        nativeName: (0, b.t)(a)
                    }
                }
                return console.warn("Unexpected locale ".concat(e, " received, fallback to default locale")), this.defaultLocaleInfo
            }
            constructor(a, b) {
                super(a, {
                    cdnDomain: "roblox.com",
                    fallbackLocale: b,
                    useLocalOverrides: !1
                })
            }
        }
        a.s(["f", 0, e], 681559);
        var f = a.i(670777),
            g = a.i(811683);
        let h = b.v.English,
            i = b.O.English,
            j = h === b.v.SimplifiedChinese ? g.default : f.default;
        a.s(["E", 0, void 0, "J", 0, h, "n", 0, i, "y", 0, j], 272749)
    }, 210205, 120654, a => {
        var b = a.i(643766);
        let c = {
                info: console.info,
                error: console.error,
                captureError: console.error,
                reportEvent: console.log
            },
            d = (0, b.createContext)(c);
        d.displayName = "TencentPerformanceMonitor", a.s(["f", 0, d], 120654), a.s(["f", 0, function() {
            return (0, b.useContext)(d)
        }], 210205)
    }, 839165, a => {
        var b = a.i(415858);
        class c extends b._ {
            get(a) {
                return this.request({
                    headers: {},
                    method: "GET",
                    path: a,
                    schemaPath: a
                }).then(a => new b.H(a).value())
            }
            post(a, c) {
                return this.request({
                    body: c,
                    headers: c ? {
                        "Content-Type": "application/json"
                    } : {},
                    method: "POST",
                    path: a,
                    schemaPath: a
                }).then(a => new b.H(a).value())
            }
            postWithoutResponse(a, c) {
                return this.request({
                    body: c,
                    headers: c ? {
                        "Content-Type": "application/json"
                    } : {},
                    method: "POST",
                    path: a,
                    schemaPath: a
                }).then(a => new b.V(a).value())
            }
        }
        let d = new c(new b.x({
            basePath: "",
            credentials: "include",
            robloxSiteDomain: "roblox.com"
        }));
        a.s(["J", 0, a => d.get(a), "d", 0, (a, b) => d.post(a, b), "h", 0, (a, b) => d.postWithoutResponse(a, b)])
    }, 336964, a => {
        let b;
        var c = a.i(798280);

        function d(a) {
            var b, c, d, e;
            if ((null == a ? void 0 : a.mode) === "standalone") return {
                mode: "standalone",
                shouldUnmountOnClose: null == (e = a.shouldUnmountOnClose) || e
            };
            let f = null != a ? a : {};
            return {
                mode: "content",
                size: null != (b = f.size) ? b : "Medium",
                isModal: null == (c = f.isModal) || c,
                hasCloseAffordance: void 0 !== f.closeLabel,
                closeLabel: f.closeLabel,
                hasMarginTop: f.hasMarginTop,
                hasMarginBottom: f.hasMarginBottom,
                hasDescription: f.hasDescription,
                shouldUnmountOnClose: null == (d = f.shouldUnmountOnClose) || d
            }
        }
        let e = d(),
            f = {
                ...b = (0, c.f)({
                    render: null,
                    options: null,
                    isOpen: !1
                }),
                open: (a, c) => {
                    b.setState({
                        render: a,
                        options: d(c),
                        isOpen: !0
                    })
                },
                close: () => {
                    b.getSnapshot().isOpen && b.setState({
                        isOpen: !1
                    })
                },
                clearContent: () => {
                    b.getSnapshot().isOpen || b.setState({
                        render: null,
                        options: null
                    })
                }
            };
        a.s(["u", 0, e, "w", 0, f])
    }, 798280, a => {
        a.s(["f", 0, a => {
            let b = new Set,
                c = a;
            return {
                getSnapshot: function() {
                    return c
                },
                setState: function(a) {
                    let d = c;
                    c = {
                        ...c,
                        ...a
                    }, b.forEach(a => a(c, d))
                },
                subscribe: function(a) {
                    return b.add(a), () => {
                        b.delete(a)
                    }
                }
            }
        }])
    }, 209534, a => {
        var b = a.i(798280);
        let c = 0,
            d = (0, b.f)({
                current: null
            }),
            e = {
                ...d,
                enqueue: function(a) {
                    var b, e;
                    let f = d.getSnapshot().current;
                    null == f || null == (b = (e = f.props).onClose) || b.call(e), c += 1, d.setState({
                        current: {
                            id: "snackbar-".concat(c),
                            props: a
                        }
                    })
                },
                dismiss: function() {
                    var a, b;
                    let {
                        current: c
                    } = d.getSnapshot();
                    c && (null == (a = (b = c.props).onClose) || a.call(b), d.setState({
                        current: null
                    }))
                }
            };
        a.s(["f", 0, e])
    }, 894244, a => {
        a.s(["f", 0, async function() {
            var a;
            let b = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                c = null != (a = b.redirectUri) ? a : window.location.href,
                d = new URL("/oauth/v1/authorize", "https://apis.roblox.com"),
                e = {
                    client_id: "4273917941353191905",
                    response_type: "none",
                    redirect_uri: c,
                    scope: "openid",
                    prompt: "none"
                };
            return void 0 !== b.state && (e.state = b.state), d.search = new URLSearchParams(e).toString(), d.href
        }])
    }, 407881, 616931, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(128252),
            e = a.i(623127);
        let f = {
                [e.Q.ChildrenPrivacyPolicy]: "Label.ChildrenPrivacyPolicy",
                [e.Q.ConsentFlow]: "Label.ConsentFlow",
                [e.Q.LuobuThirdPartyDataUse]: "Label.LuobuThirdPartyDataUse",
                [e.Q.PersonalInformationPolicy]: "Label.PersonalInformationPolicy",
                [e.Q.PrivacyPolicy]: "Label.PrivacyPolicy",
                [e.Q.RefundTerms]: "Label.RefundTerms",
                [e.Q.RiderTerms]: "Label.RiderTerms",
                [e.Q.TermsOfService]: "Label.TermsOfService"
            },
            g = ["/v1-studio-login"];
        a.s(["M", 0, f, "N", 0, 3, "y", 0, g], 616931);
        let h = (0, c.createContext)({
            isPending: !1,
            completeCheck: () => {}
        });
        a.s(["U", 0, a => {
            let {
                children: e
            } = a, {
                pathname: f
            } = (0, d.useRouter)(), [i, j] = (0, c.useState)(!0), k = (0, c.useCallback)(() => j(!1), []), l = g.some(a => f.startsWith(a)), m = (0, c.useMemo)(() => ({
                isPending: i && !l,
                completeCheck: k
            }), [i, l, k]);
            return (0, b.jsx)(h.Provider, {
                value: m,
                children: e
            })
        }, "c", 0, () => (0, c.useContext)(h)], 407881)
    }, 918408, a => {
        var b = a.i(776203),
            c = a.i(785517),
            d = a.i(643766),
            e = a.i(823062),
            f = a.i(458330),
            g = a.i(228096),
            h = a.i(910272),
            i = a.i(463146);
        a.i(900496);
        let j = (0, d.createContext)(void 0),
            k = ["loading", "paused", "accessError", "requiredError", "forbidden", "notFound"];

        function l(a) {
            let {
                fallback: b,
                pageId: d,
                readiness: e,
                stage: f
            } = a;
            switch (e.kind) {
                case "ready":
                    return null;
                case "waiting":
                    if ("offline" === e.reason || "paused" === e.reason) return (0, c.jsx)(b.paused, {
                        pageId: d,
                        stage: f,
                        pendingIds: e.pendingIds,
                        reason: e.reason
                    });
                    return (0, c.jsx)(b.loading, {
                        pageId: d,
                        stage: f,
                        pendingIds: e.pendingIds
                    });
                case "error": {
                    let a = "access" === f ? b.accessError : b.requiredError,
                        g = e.failures[0];
                    if (!g) throw Error("An error requires a failing root");
                    return (0, c.jsx)(a, {
                        pageId: d,
                        primaryFailure: g,
                        failures: e.failures,
                        recovery: e.recovery
                    })
                }
                case "unavailable":
                    return (0, c.jsx)("forbidden" === e.presentation ? b.forbidden : b.notFound, {
                        pageId: d,
                        requestId: e.requestId
                    });
                default:
                    return e
            }
        }
        let m = {
                canRetry: !1
            },
            n = new WeakMap;

        function o(a) {
            return [...new Map(a.map(a => [a.requestId, {
                requestId: a.requestId,
                classification: s(a.classification)
            }])).values()]
        }

        function p(a) {
            return a.includes("offline") ? "offline" : a.includes("paused") ? "paused" : a.includes("prerequisite") ? "prerequisite" : "request"
        }

        function q(a) {
            if (!/^[a-z][a-z0-9_.-]{0,79}$/i.test(a)) throw Error("Barista page/request IDs must be static diagnostic names")
        }
        let r = ["network", "service", "invalid-data", "contract", "unknown"];

        function s(a) {
            return r.includes(a) ? a : "unknown"
        }
        class t {
            setLogger(a) {
                this.logger = a
            }
            activateReporter(a) {
                this.reporter = a
            }
            retireReporter(a) {
                this.reporter === a && (this.reporter = void 0)
            }
            retain() {
                this.cleanupGeneration++
            }
            send(a) {
                if (!this.active) return;
                let b = Object.freeze({
                        ...a,
                        durationMs: Math.max(0, performance.now() - this.startedAt)
                    }),
                    c = this.logger;
                queueMicrotask(() => {
                    try {
                        let a;
                        c && Promise.resolve((a = {
                            schemaVersion: "1",
                            durationMs: String(Math.round(b.durationMs)),
                            kind: b.kind
                        }, ("state-change" === b.kind || "ended" === b.kind) && (a.stage = b.stage, a.outcome = b.outcome), "state-change" === b.kind && "ready" === b.outcome && (a.initial = String(b.initial), a.degraded = String(b.degraded)), "optional-settled" === b.kind && (a.degraded = String(b.degraded)), "ended" === b.kind && (a.reason = b.reason, a.reachedReady = String(b.reachedReady)), c.logWebVitalsEvent.bind(c)({
                            eventName: "baristaPageLifecycle",
                            parameters: a
                        }))).catch(() => void 0)
                    } catch (a) {}
                })
            }
            start() {
                this.retain(), this.started || (this.started = !0, this.active = !0, this.startedAt = performance.now())
            }
            finish(a) {
                this.active && (this.send({
                    kind: "ended",
                    stage: this.stage,
                    outcome: this.outcome,
                    reason: a,
                    reachedReady: this.reachedReady
                }), this.active = !1)
            }
            abandon() {
                let a = ++this.cleanupGeneration;
                queueMicrotask(() => {
                    a === this.cleanupGeneration && this.finish("unmounted")
                })
            }
            commit(a, b) {
                b === this.reporter && (this.started && void 0 !== this.scopeKey && a.scopeKey !== this.scopeKey && (this.finish(void 0 === a.scopeKey ? "scope-retired" : "scope-changed"), this.started = !1, this.reachedReady = !1, this.optionalSettled = !1, this.signature = ""), this.scopeKey = a.scopeKey, this.start(), this.report(a.stage, a.readiness, a.requests))
            }
            reportState(a) {
                let b = "".concat(a.stage, ":").concat(a.outcome);
                this.stage = a.stage, this.outcome = a.outcome, b !== this.signature && (this.signature = b, this.send({
                    kind: "state-change",
                    ...a
                }))
            }
            report(a, b, c) {
                if (this.started || this.start(), "waiting" === b.kind) {
                    this.stage = a, this.outcome = "waiting", this.signature = "".concat(a, ":waiting");
                    return
                }
                if ("scope" !== a) {
                    if ("error" === b.kind) {
                        let c = Object.freeze(o(b.failures).map(a => Object.freeze(a)));
                        this.reportState({
                            stage: a,
                            outcome: "error",
                            failures: c
                        })
                    } else if ("unavailable" === b.kind) this.reportState("access" === a && "not-found" !== b.cause ? {
                        stage: a,
                        outcome: "disabled" === b.cause ? "disabled" : "denied",
                        requestId: b.requestId
                    } : {
                        stage: a,
                        outcome: "not-found",
                        requestId: b.requestId
                    });
                    else if ("content" === a) {
                        let b = Object.values(null != c ? c : {}).filter(a => "optional" === a.requirement),
                            d = b.some(a => "waiting" === a.outcome.kind),
                            e = b.some(a => "error" === a.outcome.kind || "blocked" === a.outcome.kind),
                            f = !this.reachedReady;
                        this.reachedReady = !0, this.reportState({
                            stage: a,
                            outcome: "ready",
                            initial: f,
                            degraded: e
                        }), this.optionalSettled || !(b.length > 0) || d || (this.optionalSettled = !0, this.send({
                            kind: "optional-settled",
                            degraded: e
                        }))
                    }
                }
            }
            constructor(a) {
                (0, b._)(this, "logger", void 0), (0, b._)(this, "startedAt", 0), (0, b._)(this, "started", !1), (0, b._)(this, "active", !1), (0, b._)(this, "reachedReady", !1), (0, b._)(this, "optionalSettled", !1), (0, b._)(this, "cleanupGeneration", 0), (0, b._)(this, "reporter", void 0), (0, b._)(this, "stage", "scope"), (0, b._)(this, "outcome", "waiting"), (0, b._)(this, "scopeKey", void 0), (0, b._)(this, "signature", ""), this.logger = a
            }
        }

        function u(a) {
            let {
                visit: b,
                ...c
            } = a, [e] = (0, d.useState)(() => ({}));
            return (0, d.useLayoutEffect)(() => (b.activateReporter(e), () => {
                b.retireReporter(e)
            }), [b, e]), (0, d.useEffect)(() => {
                b.commit(c, e)
            }), null
        }

        function v(a, b) {
            var c;
            let d, e, f, g, h = o(b);
            return c = Object.values(a), e = new Set(h.map(a => a.requestId)), f = new Set, g = new Map, c.forEach(function a(b) {
                var c;
                if (f.has(b)) return;
                f.add(b);
                let {
                    outcome: d
                } = b;
                "error" === d.kind && e.has(d.failure.requestId) ? g.set(d.failure.requestId, d.recovery) : "blocked" === d.kind && (null == (c = b.parents) || c.forEach(a))
            }), 0 === (d = [...new Set([...g.values()])].filter(a => a.canRetry)).length ? m : {
                canRetry: !0,
                isRetrying: d.some(a => a.isRetrying),
                async retry() {
                    await Promise.allSettled(d.map(a => a.retry()))
                }
            }
        }

        function w(a) {
            let b = [...a],
                c = new Set;
            for (let a of b) {
                var d;
                if (c.has(a)) continue;
                c.add(a);
                let {
                    outcome: e
                } = a;
                if (("skipped" === e.kind || "error" === e.kind) && "not-found" === e.presentation) return a;
                "blocked" === e.kind && b.push(...null != (d = a.parents) ? d : [])
            }
        }

        function x(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                c = Object.entries(a).map(a => {
                    let [c, d] = a;
                    if (c !== d.id) throw Error("Request record keys must match declaration IDs");
                    if (q(c), b.includes(c)) throw Error("Request IDs must be unique across access and content");
                    return "".concat(c, ":").concat(d.kind, ":").concat(d.purpose, ":").concat(d.requirement)
                }).join("|"),
                [e] = (0, d.useState)(c);
            if (e !== c) throw Error("Request declarations must retain their IDs, order, roles, and requirements")
        }
        let y = Object.freeze({}),
            z = [],
            A = () => () => void 0,
            B = () => !0,
            C = () => !1,
            D = "barista-pages/inert";

        function E(a) {
            return "paused" !== a ? "request" : f.f.isOnline() ? "paused" : "offline"
        }

        function F(a, b, c) {
            let d = "access-prerequisite" === a.purpose && void 0 === a.onError ? {
                kind: "not-found"
            } : {
                kind: "error",
                classification: "unknown"
            };
            try {
                var e, f, g, h, i;
                d = null != (e = null != (f = null == (h = a.onError) || null == (g = h.classify) ? void 0 : g.call(h, b)) ? f : null == (i = a.classifyError) ? void 0 : i.call(a, b)) ? e : d
            } catch (a) {
                d = {
                    kind: "error",
                    classification: "contract"
                }
            }
            return {
                kind: "error",
                failure: {
                    requestId: a.id,
                    classification: "not-found" === d.kind ? "unknown" : s(d.classification)
                },
                presentation: "not-found" === d.kind ? "not-found" : "error",
                recovery: c
            }
        }
        let G = Symbol("missing-layout-context"),
            H = (0, d.createContext)(G);
        a.s(["L", 0, function(a) {
            return function(b) {
                return function(a) {
                    var b, c, d, e, f, j, k;
                    q(a.id);
                    let l = (0, g.d)(),
                        o = "ready" === a.input.kind,
                        p = "ready" === a.input.kind ? a.queryOptions(a.input.value) : void 0,
                        r = (0, h.f)({
                            ...p,
                            queryKey: null != (b = null == p ? void 0 : p.queryKey) ? b : [D, a.id],
                            queryFn: o && null != (c = null == p ? void 0 : p.queryFn) ? c : i.V,
                            enabled: o,
                            subscribed: o,
                            throwOnError: !1,
                            notifyOnChangeProps: "all",
                            queryHash: void 0
                        }),
                        s = l.getQueryCache().find({
                            queryKey: null != (d = null == p ? void 0 : p.queryKey) ? d : [D, a.id]
                        });
                    if (!s) throw Error("Missing query observer");
                    let t = r.isError && r.error !== s.state.error,
                        u = (f = o && r.isError && !t, j = r.isFetching, k = () => r.refetch({
                            cancelRefetch: !1
                        }), f && k ? {
                            canRetry: !0,
                            isRetrying: j,
                            async retry() {
                                try {
                                    await k()
                                } catch (a) {}
                            }
                        } : m),
                        v = function(a, b, c) {
                            var d;
                            let e = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {
                                    selectionFailed: !1,
                                    hasUsableSelection: !1
                                },
                                {
                                    input: f,
                                    id: g
                                } = a;
                            if ("blocked" === f.kind) return {
                                kind: "blocked",
                                failures: f.failures
                            };
                            if ("waiting" === f.kind) return {
                                kind: "waiting",
                                reason: f.reason,
                                waitingFor: f.waitingFor
                            };
                            if ("skipped" === f.kind) return "optional" === a.requirement ? {
                                kind: "skipped",
                                reason: f.reason
                            } : "data" !== a.purpose ? {
                                kind: "error",
                                failure: {
                                    requestId: g,
                                    classification: "contract"
                                },
                                presentation: "error",
                                recovery: m
                            } : "not-found" === a.onSkipped ? {
                                kind: "skipped",
                                reason: f.reason,
                                presentation: "not-found"
                            } : (null == (d = a.onSkipped) ? void 0 : d.kind) === "fallback" ? {
                                kind: "success",
                                data: a.onSkipped.value,
                                refresh: {
                                    kind: "idle"
                                }
                            } : {
                                kind: "error",
                                failure: {
                                    requestId: g,
                                    classification: "contract"
                                },
                                presentation: "error",
                                recovery: m
                            };
                            if ("data" !== a.purpose && "error" === b.status) return F(a, b.error, c);
                            if (b.isPlaceholderData) return {
                                kind: "waiting",
                                reason: E(b.fetchStatus),
                                waitingFor: [g]
                            };
                            if (e.selectionFailed && "error" === b.status) return F(a, b.error, m);
                            if ("success" === b.status || e.hasUsableSelection || void 0 !== b.data) {
                                let d, e = "error" === b.status ? {
                                    kind: "error",
                                    failure: {
                                        requestId: a.id,
                                        classification: "error" === (d = F(a, b.error, m)).kind ? d.failure.classification : "unknown"
                                    },
                                    recovery: c
                                } : "paused" === b.fetchStatus ? {
                                    kind: "paused"
                                } : "fetching" === b.fetchStatus ? {
                                    kind: "refreshing"
                                } : {
                                    kind: "idle"
                                };
                                return {
                                    kind: "success",
                                    data: b.data,
                                    refresh: e
                                }
                            }
                            return "error" === b.status ? F(a, b.error, c) : {
                                kind: "waiting",
                                reason: E(b.fetchStatus),
                                waitingFor: [g]
                            }
                        }(a, r, u, {
                            selectionFailed: t,
                            hasUsableSelection: s.state.dataUpdateCount > 0
                        }),
                        w = {
                            id: a.id,
                            kind: "query",
                            purpose: a.purpose,
                            requirement: a.requirement,
                            outcome: v,
                            parents: a.input.parents
                        };
                    return "permission" === a.purpose && (e = function(a, b) {
                        var c, d;
                        if ("error" === b.kind) return "not-found" === b.presentation ? {
                            kind: "denied",
                            presentation: "not-found"
                        } : void 0 === a.onError && "skipped" !== a.input.kind ? {
                            kind: "denied",
                            presentation: null != (c = a.onDenied) ? c : "forbidden"
                        } : {
                            kind: "error",
                            failure: b.failure,
                            recovery: b.recovery
                        };
                        if ("success" !== b.kind) return {
                            kind: "waiting",
                            reason: "waiting" === b.kind ? b.reason : "prerequisite"
                        };
                        try {
                            return a.decide(b.data) ? {
                                kind: "allowed"
                            } : {
                                kind: "denied",
                                presentation: null != (d = a.onDenied) ? d : "forbidden"
                            }
                        } catch (b) {
                            return {
                                kind: "error",
                                failure: {
                                    requestId: a.id,
                                    classification: "contract"
                                },
                                recovery: m
                            }
                        }
                    }(a, v), n.set(w, e)), w
                }({
                    ...b,
                    queryOptions: a.queryOptions
                })
            }
        }, "Z", 0, function(a) {
            return {
                kind: "ready",
                dependency: "required",
                value: a
            }
        }, "u", 0, function(a) {
            let {
                fallback: b,
                children: d
            } = a;
            return (0, c.jsx)(j.Provider, {
                value: b,
                children: d
            })
        }, "w", 0, function(a) {
            return {
                kind: "skipped",
                dependency: "required",
                reason: a
            }
        }, "z", 0, function(a) {
            let b = Object.freeze({
                ...a,
                fallback: Object.freeze({
                    ...a.fallback
                }),
                pageConfig: a.pageConfig ? Object.freeze({
                    ...a.pageConfig
                }) : void 0
            });
            q(b.id);
            let f = function(a) {
                var b;
                let f = a.usePageScope,
                    g = a.usePageState,
                    h = a.useAccess,
                    i = null != (b = a.useRequests) ? b : () => y,
                    j = {
                        scope: void 0
                    },
                    k = {
                        kind: "waiting",
                        reason: "prerequisite",
                        pendingIds: z
                    };

                function q(b) {
                    let {
                        context: d,
                        scopeKey: e,
                        visit: f,
                        pageState: g,
                        fallback: h,
                        access: j,
                        accessIds: k = z
                    } = b, n = i({
                        ...d,
                        access: j,
                        pageState: g
                    });
                    x(n, k);
                    let q = function(a) {
                            let b = Object.values(a).filter(a => "required" === a.requirement),
                                c = w(b);
                            if (c) return {
                                kind: "unavailable",
                                requestId: c.id,
                                presentation: "not-found",
                                cause: "not-found"
                            };
                            let d = o(b.flatMap(a => {
                                var b;
                                return "error" === (b = a.outcome).kind ? [b.failure] : "blocked" === b.kind ? b.failures : []
                            }));
                            for (let c of b) {
                                let {
                                    outcome: b
                                } = c;
                                if ("error" === b.kind || "blocked" === b.kind) {
                                    let b = d.length > 0 ? d : [{
                                        requestId: c.id,
                                        classification: "contract"
                                    }];
                                    return {
                                        kind: "error",
                                        failures: b,
                                        recovery: v(a, b)
                                    }
                                }
                                if ("skipped" === b.kind) return {
                                    kind: "error",
                                    failures: [{
                                        requestId: c.id,
                                        classification: "contract"
                                    }],
                                    recovery: m
                                }
                            }
                            let e = b.filter(a => "waiting" === a.outcome.kind);
                            return e.length > 0 ? {
                                kind: "waiting",
                                pendingIds: e.map(a => a.id),
                                reason: p(e.map(a => "waiting" === a.outcome.kind ? a.outcome.reason : "request"))
                            } : {
                                kind: "ready"
                            }
                        }(n),
                        r = {
                            pageState: g,
                            data: Object.fromEntries(Object.entries(n).flatMap(a => {
                                let [b, c] = a;
                                return "required" === c.requirement && "success" === c.outcome.kind ? [
                                    [b, c.outcome.data]
                                ] : []
                            })),
                            optional: Object.fromEntries(Object.entries(n).filter(a => {
                                let [, b] = a;
                                return "optional" === b.requirement
                            })),
                            pagination: Object.fromEntries(Object.entries(n).flatMap(a => {
                                let [b, c] = a;
                                return "required" === c.requirement && "infinite" === c.kind ? [
                                    [b, c.pagination]
                                ] : []
                            }))
                        },
                        s = a.PageBody;
                    return (0, c.jsxs)(c.Fragment, {
                        children: [(0, c.jsx)(u, {
                            visit: f,
                            scopeKey: e,
                            stage: "content",
                            readiness: q,
                            requests: n
                        }), (0, c.jsx)(s, {
                            requests: n,
                            pageState: g,
                            renderContent: b => "ready" === q.kind ? b(r) : (0, c.jsx)(l, {
                                fallback: h,
                                pageId: a.id,
                                readiness: q,
                                stage: "content"
                            })
                        })]
                    })
                }

                function r(b) {
                    if (!h) throw Error("Missing access hook");
                    let d = h(b.context);
                    x(d);
                    let e = function(a) {
                        let b = Object.values(a);
                        for (let c of ["enablement", "permission"]) {
                            let d = b.filter(a => "enablement" === c ? "enablement" === a.purpose : "enablement" !== a.purpose),
                                e = d.map(b => ({
                                    id: b.id,
                                    outcome: function(a, b) {
                                        var c, d;
                                        if ("gate" === a.kind) return a.outcome;
                                        if ("permission" === a.purpose) return null != (c = n.get(a)) ? c : {
                                            kind: "error",
                                            failure: {
                                                requestId: a.id,
                                                classification: "contract"
                                            },
                                            recovery: m
                                        };
                                        let {
                                            outcome: e
                                        } = a;
                                        switch (e.kind) {
                                            case "success":
                                                return {
                                                    kind: "allowed"
                                                };
                                            case "waiting":
                                                return {
                                                    kind: "waiting", reason: e.reason
                                                };
                                            case "error":
                                                return "not-found" === e.presentation ? {
                                                    kind: "denied",
                                                    presentation: "not-found"
                                                } : {
                                                    kind: "error",
                                                    failure: e.failure,
                                                    recovery: e.recovery
                                                };
                                            case "blocked":
                                                return {
                                                    kind: "error", failure: null != (d = e.failures[0]) ? d : {
                                                        requestId: a.id,
                                                        classification: "contract"
                                                    }, recovery: v(b, e.failures)
                                                };
                                            case "skipped":
                                                return {
                                                    kind: "error", failure: {
                                                        requestId: a.id,
                                                        classification: "contract"
                                                    }, recovery: m
                                                };
                                            default:
                                                return e
                                        }
                                    }(b, a)
                                })),
                                f = e.find(a => "denied" === a.outcome.kind);
                            if ((null == f ? void 0 : f.outcome.kind) === "denied") {
                                let a = d.find(a => a.id === f.id);
                                return {
                                    kind: "unavailable",
                                    requestId: f.id,
                                    presentation: f.outcome.presentation,
                                    cause: "enablement" === c ? "disabled" : (null == a ? void 0 : a.purpose) === "access-prerequisite" ? "not-found" : "denied"
                                }
                            }
                            let g = w(d.filter(a => "gate" !== a.kind));
                            if (g) return {
                                kind: "unavailable",
                                requestId: g.id,
                                presentation: "not-found",
                                cause: "not-found"
                            };
                            let h = new Map(e.map(a => [a.id, a.outcome])),
                                i = o(d.flatMap(a => {
                                    if ("gate" !== a.kind && "blocked" === a.outcome.kind) return a.outcome.failures;
                                    let b = h.get(a.id);
                                    return (null == b ? void 0 : b.kind) === "error" ? [b.failure] : []
                                }));
                            if (i.length > 0) {
                                let b = o(i);
                                return {
                                    kind: "error",
                                    failures: b,
                                    recovery: v(a, b)
                                }
                            }
                            let j = e.filter(a => "waiting" === a.outcome.kind);
                            if (j.length > 0) return {
                                kind: "waiting",
                                pendingIds: j.map(a => a.id),
                                reason: p(j.map(a => "waiting" === a.outcome.kind ? a.outcome.reason : "prerequisite"))
                            }
                        }
                        return {
                            kind: "ready"
                        }
                    }(d);
                    if ("ready" !== e.kind) return (0, c.jsxs)(c.Fragment, {
                        children: [(0, c.jsx)(u, {
                            visit: b.visit,
                            scopeKey: b.scopeKey,
                            stage: "access",
                            readiness: e
                        }), (0, c.jsx)(l, {
                            fallback: b.fallback,
                            pageId: a.id,
                            readiness: e,
                            stage: "access"
                        })]
                    });
                    let f = Object.fromEntries(Object.entries(d).flatMap(a => {
                        let [b, c] = a;
                        return "access-prerequisite" === c.purpose && "success" === c.outcome.kind ? [
                            [b, c.outcome.data]
                        ] : []
                    }));
                    return (0, c.jsx)(q, {
                        ...b,
                        access: f,
                        accessIds: Object.keys(d)
                    })
                }
                let s = h ? function(b) {
                        return (0, d.useSyncExternalStore)(A, B, C) ? (0, c.jsx)(r, {
                            ...b
                        }) : (0, c.jsxs)(c.Fragment, {
                            children: [(0, c.jsx)(u, {
                                visit: b.visit,
                                scopeKey: b.scopeKey,
                                stage: "access",
                                readiness: k
                            }), (0, c.jsx)(l, {
                                fallback: b.fallback,
                                pageId: a.id,
                                readiness: k,
                                stage: "access"
                            })]
                        })
                    } : function(a) {
                        return (0, c.jsx)(q, {
                            ...a,
                            access: {}
                        })
                    },
                    D = g ? function(a) {
                        if (!g) throw Error("Missing state hook");
                        let b = g(a.context);
                        return (0, c.jsx)(s, {
                            ...a,
                            pageState: b
                        })
                    } : s;

                function E(b) {
                    let {
                        pageProps: d,
                        layoutContext: e,
                        visit: g,
                        fallback: h
                    } = b;
                    if (!f) throw Error("Missing scope hook");
                    let i = f({
                            pageProps: d,
                            layoutContext: e
                        }),
                        j = h.loading;
                    if ("ready" !== i.kind) return (0, c.jsxs)(c.Fragment, {
                        children: [(0, c.jsx)(u, {
                            visit: g,
                            scopeKey: void 0,
                            stage: "scope",
                            readiness: {
                                kind: "waiting",
                                reason: "prerequisite",
                                pendingIds: z
                            }
                        }), "waiting" === i.kind ? (0, c.jsx)(j, {
                            pageId: a.id,
                            stage: "scope",
                            pendingIds: z
                        }) : (0, c.jsx)("div", {
                            style: {
                                display: "contents"
                            },
                            children: i.content
                        })]
                    });
                    if (0 === i.scopeKey.length) throw Error("Ready scopes require an authority reset key");
                    return (0, c.jsx)(D, {
                        context: i.context,
                        scopeKey: i.scopeKey,
                        visit: g,
                        fallback: h
                    }, i.scopeKey)
                }
                return function(a) {
                    let b = function() {
                        let a = (0, e.W)(),
                            [b] = (0, d.useState)(() => new t),
                            c = null == a ? void 0 : a.unifiedLogger,
                            f = null == a ? void 0 : a.pageContext;
                        return (0, d.useLayoutEffect)(() => {
                            if (!c || !f) return void b.setLogger(void 0);
                            let a = {
                                path: f.path,
                                tags: [...f.tags],
                                rosId: f.rosId
                            };
                            b.setLogger({
                                logWebVitalsEvent: b => c.logWebVitalsEvent({
                                    ...b,
                                    pageContext: a
                                })
                            })
                        }, [b, c, f]), (0, d.useEffect)(() => (b.retain(), () => {
                            b.abandon()
                        }), [b]), b
                    }();
                    return f ? (0, c.jsx)(E, {
                        ...a,
                        visit: b
                    }) : (0, c.jsx)(D, {
                        context: j,
                        scopeKey: "page-mount",
                        visit: b,
                        fallback: a.fallback
                    })
                }
            }(b);
            return Object.assign(function(a) {
                var e;
                let g, h = (e = b.fallback, (0, d.useMemo)(() => {
                        let a = {
                            ...g,
                            ...e
                        };
                        for (let b of k)
                            if (void 0 === a[b]) throw Error("Missing page fallback: ".concat(b));
                        return a
                    }, [g = (0, d.useContext)(j), e])),
                    i = (0, d.useContext)(H);
                if (i === G && b.usePageScope) throw Error("Render scoped pages through their attached getPageLayout callback");
                return (0, c.jsx)(f, {
                    pageProps: a,
                    fallback: h,
                    layoutContext: i
                }, b.id)
            }, b.pageConfig, {
                getPageLayout: (a, d) => {
                    let e = (0, c.jsx)(H.Provider, {
                        value: d,
                        children: a
                    });
                    return b.getPageLayout ? b.getPageLayout(e, d) : e
                }
            })
        }])
    }, 822092, a => {
        let b;
        a.s(["c", 0, a => {
            b = a.unifiedLogger
        }, "g", 0, () => b])
    }, 428256, a => {
        var b = a.i(776203),
            c = a.i(197881),
            d = a.i(415858);
        class e extends Error {
            constructor(a, c, d) {
                super("Creator Wallets API error: ".concat(a, " ").concat(c)), (0, b._)(this, "status", void 0), (0, b._)(this, "statusText", void 0), (0, b._)(this, "body", void 0), this.name = "CreatorWalletsApiError", this.status = a, this.statusText = c, this.body = d
            }
        }
        let f = new Set(Object.values(c.P).filter(a => a !== c.P.Invalid));

        function g(a) {
            return "object" == typeof a && null !== a
        }

        function h(a) {
            return "string" == typeof a && f.has(a)
        }
        a.s(["C", 0, e, "g", 0, function(a) {
            if (!(a instanceof e) || !g(a.body)) return null;
            let {
                details: b
            } = a.body;
            if (!Array.isArray(b)) return null;
            for (let a of b) {
                if (!g(a) || !Array.isArray(a.unmetPrerequisites)) continue;
                let b = a["@type"];
                if ("string" == typeof b && !b.endsWith(".KycPrerequisitesNotMet")) continue;
                let c = a.unmetPrerequisites.filter(h);
                if (c.length > 0) return c
            }
            return null
        }, "n", 0, function(a) {
            let {
                inquiryId: b,
                sessionToken: c
            } = a;
            if (!b || !c) throw TypeError("InitializeSanctionsScreeningEmbedding returned an unexpected payload");
            return {
                inquiryId: b,
                sessionToken: c
            }
        }, "w", 0, async function(a) {
            try {
                return await a
            } catch (a) {
                if (a instanceof d.$ || a instanceof Error && "ResponseError" === a.name && "response" in a && a.response instanceof Response) {
                    let b;
                    try {
                        b = await a.response.clone().json()
                    } catch (a) {
                        b = null
                    }
                    throw new e(a.response.status, a.response.statusText, b)
                }
                throw a
            }
        }])
    }, 762916, a => {
        var b = a.i(60584),
            c = a.i(228096),
            d = a.i(910272),
            e = a.i(785517),
            f = a.i(643766);
        let g = (0, f.createContext)(null);

        function h() {
            let a = (0, f.useContext)(g);
            if (!a) throw Error("No Creator Wallets client found. Wrap this tree in <CreatorWalletsProvider client={createCreatorWalletsClient(...)}>.");
            return a
        }

        function i(a, b) {
            return async function() {
                for (var c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                await a(), await (null == b ? void 0 : b(...d))
            }
        }
        let j = {
            all: ["creatorWallets"],
            onboardingState: a => ["creatorWallets", "onboardingState", null != a ? a : "self"],
            onboardingRequirements: () => ["creatorWallets", "onboardingRequirements", "self"],
            sanctionsScreening: () => ["creatorWallets", "sanctionsScreening", "self"],
            taxRestrictionState: () => ["creatorWallets", "taxRestrictionState", "self"],
            walletBalance: a => ["creatorWallets", "walletBalance", null != a ? a : "self"],
            walletEarningsEstimate: a => ["creatorWallets", "walletEarningsEstimate", null != a ? a : "self"],
            robuxBalance: (a, b) => ["creatorWallets", "robuxBalance", a, b],
            beneficiaries: function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return b ? ["creatorWallets", "beneficiaries", null != a ? a : "self", "includeArchived"] : ["creatorWallets", "beneficiaries", null != a ? a : "self"]
            }
        };
        a.s(["C", 0, function(a) {
            let {
                client: b,
                children: c
            } = a;
            return (0, e.jsx)(g.Provider, {
                value: b,
                children: c
            })
        }, "a", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: a => d.acceptOnboardingTerms(a),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "b", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.acknowledgeOnboardingStatus(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.all
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "c", 0, j, "d", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.archiveBeneficiary(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.beneficiaries(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "e", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.beneficiaries(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.listBeneficiaries(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "f", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: () => d.deleteOnboardingDraft(),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "g", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeBeneficiaryEmbedding(a, e),
                ...c
            })
        }, "h", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycEmbedding(a, e),
                ...c
            })
        }, "i", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycRfiEmbedding(a, e),
                ...c
            })
        }, "j", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.initiateWithdrawal(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.walletBalance(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "k", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.onboardingRequirements(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getOnboardingRequirements({
                        signal: c
                    })
                },
                ...a
            })
        }, "l", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.onboardingState(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.getOnboardingState(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "m", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.saveBeneficiary(a, g),
                onSuccess: i(() => f.invalidateQueries({
                    queryKey: j.beneficiaries(g)
                }), null == d ? void 0 : d.onSuccess)
            })
        }, "n", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: a => d.selectOnboardingAccountType(a),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "o", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.walletBalance(e),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return c.getWalletBalance(e, {
                        signal: b
                    })
                },
                ...b
            })
        }, "p", 0, function(a) {
            var b, c;
            return null != (b = null != (c = a.isPending) ? c : a.isLoading) && b
        }, "q", 0, function(a) {
            let c = h();
            return (0, b.f)({
                mutationFn: () => c.initializeSanctionsScreeningEmbedding(),
                ...a
            })
        }, "r", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: async a => {
                    let b = await d.optOutTaxRestrictionCase(a);
                    return e.setQueryData(j.taxRestrictionState(), b), b
                },
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.all
                }), null == a ? void 0 : a.onSuccess),
                onError: i(() => e.invalidateQueries({
                    queryKey: j.taxRestrictionState()
                }), null == a ? void 0 : a.onError)
            })
        }, "s", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.sanctionsScreening(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getSanctionsScreening({
                        signal: c
                    })
                },
                ...a
            })
        }, "t", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: () => d.startSanctionsScreening(),
                onSuccess: i(() => Promise.all([e.invalidateQueries({
                    queryKey: j.sanctionsScreening()
                }), e.invalidateQueries({
                    queryKey: j.onboardingRequirements()
                })]), null == a ? void 0 : a.onSuccess)
            })
        }, "v", 0, function(a) {
            let b = h();
            return (0, d.f)({
                queryKey: j.taxRestrictionState(),
                queryFn: a => {
                    let {
                        signal: c
                    } = a;
                    return b.getTaxRestrictionState({
                        signal: c
                    })
                },
                ...a
            })
        }])
    }, 929036, a => {
        var b = "u" > typeof globalThis ? globalThis : window;
        a.s(["a", 0, function(a) {
            return a && a.__esModule && Object.prototype.hasOwnProperty.call(a, "default") ? a.default : a
        }, "c", 0, b, "g", 0, function(a) {
            if (Object.prototype.hasOwnProperty.call(a, "__esModule")) return a;
            var b = a.default;
            if ("function" == typeof b) {
                var c = function a() {
                    var c = !1;
                    try {
                        c = this instanceof a
                    } catch (a) {}
                    return c ? Reflect.construct(b, arguments, this.constructor) : b.apply(this, arguments)
                };
                c.prototype = b.prototype
            } else c = {};
            return Object.defineProperty(c, "__esModule", {
                value: !0
            }), Object.keys(a).forEach(function(b) {
                var d = Object.getOwnPropertyDescriptor(a, b);
                Object.defineProperty(c, b, d.get ? d : {
                    enumerable: !0,
                    get: function() {
                        return a[b]
                    }
                })
            }), c
        }])
    }]
})(), 135739, (a, b, c) => {
    ! function() {
        "use strict";
        var a = {
                294: function(a) {
                    var b, c = "object" == typeof Reflect ? Reflect : null,
                        d = c && "function" == typeof c.apply ? c.apply : function(a, b, c) {
                            return Function.prototype.apply.call(a, b, c)
                        };
                    b = c && "function" == typeof c.ownKeys ? c.ownKeys : Object.getOwnPropertySymbols ? function(a) {
                        return Object.getOwnPropertyNames(a).concat(Object.getOwnPropertySymbols(a))
                    } : function(a) {
                        return Object.getOwnPropertyNames(a)
                    };
                    var e = Number.isNaN || function(a) {
                        return a != a
                    };

                    function f() {
                        f.init.call(this)
                    }
                    a.exports = f, a.exports.once = function(a, b) {
                        return new Promise(function(c, d) {
                            var e, f, g;

                            function h(c) {
                                a.removeListener(b, i), d(c)
                            }

                            function i() {
                                "function" == typeof a.removeListener && a.removeListener("error", h), c([].slice.call(arguments))
                            }
                            p(a, b, i, {
                                once: !0
                            }), "error" !== b && (e = a, f = h, g = {
                                once: !0
                            }, "function" == typeof e.on && p(e, "error", f, g))
                        })
                    }, f.EventEmitter = f, f.prototype._events = void 0, f.prototype._eventsCount = 0, f.prototype._maxListeners = void 0;
                    var g = 10;

                    function h(a) {
                        if ("function" != typeof a) throw TypeError('The "listener" argument must be of type Function. Received type ' + typeof a)
                    }

                    function i(a) {
                        return void 0 === a._maxListeners ? f.defaultMaxListeners : a._maxListeners
                    }

                    function j(a, b, c, d) {
                        if (h(c), void 0 === (f = a._events) ? (f = a._events = Object.create(null), a._eventsCount = 0) : (void 0 !== f.newListener && (a.emit("newListener", b, c.listener ? c.listener : c), f = a._events), g = f[b]), void 0 === g) g = f[b] = c, ++a._eventsCount;
                        else if ("function" == typeof g ? g = f[b] = d ? [c, g] : [g, c] : d ? g.unshift(c) : g.push(c), (e = i(a)) > 0 && g.length > e && !g.warned) {
                            g.warned = !0;
                            var e, f, g, j = Error("Possible EventEmitter memory leak detected. " + g.length + " " + String(b) + " listeners added. Use emitter.setMaxListeners() to increase limit");
                            j.name = "MaxListenersExceededWarning", j.emitter = a, j.type = b, j.count = g.length, console && console.warn && console.warn(j)
                        }
                        return a
                    }

                    function k() {
                        if (!this.fired) return (this.target.removeListener(this.type, this.wrapFn), this.fired = !0, 0 == arguments.length) ? this.listener.call(this.target) : this.listener.apply(this.target, arguments)
                    }

                    function l(a, b, c) {
                        var d = {
                                fired: !1,
                                wrapFn: void 0,
                                target: a,
                                type: b,
                                listener: c
                            },
                            e = k.bind(d);
                        return e.listener = c, d.wrapFn = e, e
                    }

                    function m(a, b, c) {
                        var d = a._events;
                        if (void 0 === d) return [];
                        var e = d[b];
                        return void 0 === e ? [] : "function" == typeof e ? c ? [e.listener || e] : [e] : c ? function(a) {
                            for (var b = Array(a.length), c = 0; c < b.length; ++c) b[c] = a[c].listener || a[c];
                            return b
                        }(e) : o(e, e.length)
                    }

                    function n(a) {
                        var b = this._events;
                        if (void 0 !== b) {
                            var c = b[a];
                            if ("function" == typeof c) return 1;
                            if (void 0 !== c) return c.length
                        }
                        return 0
                    }

                    function o(a, b) {
                        for (var c = Array(b), d = 0; d < b; ++d) c[d] = a[d];
                        return c
                    }

                    function p(a, b, c, d) {
                        if ("function" == typeof a.on) d.once ? a.once(b, c) : a.on(b, c);
                        else if ("function" == typeof a.addEventListener) a.addEventListener(b, function e(f) {
                            d.once && a.removeEventListener(b, e), c(f)
                        });
                        else throw TypeError('The "emitter" argument must be of type EventEmitter. Received type ' + typeof a)
                    }
                    Object.defineProperty(f, "defaultMaxListeners", {
                        enumerable: !0,
                        get: function() {
                            return g
                        },
                        set: function(a) {
                            if ("number" != typeof a || a < 0 || e(a)) throw RangeError('The value of "defaultMaxListeners" is out of range. It must be a non-negative number. Received ' + a + ".");
                            g = a
                        }
                    }), f.init = function() {
                        (void 0 === this._events || this._events === Object.getPrototypeOf(this)._events) && (this._events = Object.create(null), this._eventsCount = 0), this._maxListeners = this._maxListeners || void 0
                    }, f.prototype.setMaxListeners = function(a) {
                        if ("number" != typeof a || a < 0 || e(a)) throw RangeError('The value of "n" is out of range. It must be a non-negative number. Received ' + a + ".");
                        return this._maxListeners = a, this
                    }, f.prototype.getMaxListeners = function() {
                        return i(this)
                    }, f.prototype.emit = function(a) {
                        for (var b = [], c = 1; c < arguments.length; c++) b.push(arguments[c]);
                        var e = "error" === a,
                            f = this._events;
                        if (void 0 !== f) e = e && void 0 === f.error;
                        else if (!e) return !1;
                        if (e) {
                            if (b.length > 0 && (g = b[0]), g instanceof Error) throw g;
                            var g, h = Error("Unhandled error." + (g ? " (" + g.message + ")" : ""));
                            throw h.context = g, h
                        }
                        var i = f[a];
                        if (void 0 === i) return !1;
                        if ("function" == typeof i) d(i, this, b);
                        else
                            for (var j = i.length, k = o(i, j), c = 0; c < j; ++c) d(k[c], this, b);
                        return !0
                    }, f.prototype.addListener = function(a, b) {
                        return j(this, a, b, !1)
                    }, f.prototype.on = f.prototype.addListener, f.prototype.prependListener = function(a, b) {
                        return j(this, a, b, !0)
                    }, f.prototype.once = function(a, b) {
                        return h(b), this.on(a, l(this, a, b)), this
                    }, f.prototype.prependOnceListener = function(a, b) {
                        return h(b), this.prependListener(a, l(this, a, b)), this
                    }, f.prototype.removeListener = function(a, b) {
                        var c, d, e, f, g;
                        if (h(b), void 0 === (d = this._events) || void 0 === (c = d[a])) return this;
                        if (c === b || c.listener === b) 0 == --this._eventsCount ? this._events = Object.create(null) : (delete d[a], d.removeListener && this.emit("removeListener", a, c.listener || b));
                        else if ("function" != typeof c) {
                            for (e = -1, f = c.length - 1; f >= 0; f--)
                                if (c[f] === b || c[f].listener === b) {
                                    g = c[f].listener, e = f;
                                    break
                                } if (e < 0) return this;
                            0 === e ? c.shift() : function(a, b) {
                                for (; b + 1 < a.length; b++) a[b] = a[b + 1];
                                a.pop()
                            }(c, e), 1 === c.length && (d[a] = c[0]), void 0 !== d.removeListener && this.emit("removeListener", a, g || b)
                        }
                        return this
                    }, f.prototype.off = f.prototype.removeListener, f.prototype.removeAllListeners = function(a) {
                        var b, c, d;
                        if (void 0 === (c = this._events)) return this;
                        if (void 0 === c.removeListener) return 0 == arguments.length ? (this._events = Object.create(null), this._eventsCount = 0) : void 0 !== c[a] && (0 == --this._eventsCount ? this._events = Object.create(null) : delete c[a]), this;
                        if (0 == arguments.length) {
                            var e, f = Object.keys(c);
                            for (d = 0; d < f.length; ++d) "removeListener" !== (e = f[d]) && this.removeAllListeners(e);
                            return this.removeAllListeners("removeListener"), this._events = Object.create(null), this._eventsCount = 0, this
                        }
                        if ("function" == typeof(b = c[a])) this.removeListener(a, b);
                        else if (void 0 !== b)
                            for (d = b.length - 1; d >= 0; d--) this.removeListener(a, b[d]);
                        return this
                    }, f.prototype.listeners = function(a) {
                        return m(this, a, !0)
                    }, f.prototype.rawListeners = function(a) {
                        return m(this, a, !1)
                    }, f.listenerCount = function(a, b) {
                        return "function" == typeof a.listenerCount ? a.listenerCount(b) : n.call(a, b)
                    }, f.prototype.listenerCount = n, f.prototype.eventNames = function() {
                        return this._eventsCount > 0 ? b(this._events) : []
                    }
                }
            },
            c = {};

        function d(b) {
            var e = c[b];
            if (void 0 !== e) return e.exports;
            var f = c[b] = {
                    exports: {}
                },
                g = !0;
            try {
                a[b](f, f.exports, d), g = !1
            } finally {
                g && delete c[b]
            }
            return f.exports
        }
        d.ab = "/ROOT/links/@/next/16.5.0/c11b991cdf7ad5c0359b3850472a71304b6d3599848f9be241697f47a878b4b5/node_modules/next/dist/compiled/events/", b.exports = d(294)
    }()
}, 670777, (a, b, c) => {
    b.exports = {
        "OpenGraph.Title": "Creator Dashboard",
        "OpenGraph.Description": "Make anything you can imagine. Everything you need to start building on Roblox for free; join a global community of Creators and publish instantly to the world."
    }
}, 811683, (a, b, c) => {
    b.exports = {
        "OpenGraph.Description": "创作你能想象出的一切。免费为你提供在 Roblox 上开始创作所需的一切资源；加入全球创作者社区并立即向全世界发布你的创作。",
        "OpenGraph.Title": "创作中心"
    }
}]);

//# debugId=153c1399-b223-88b0-f2cc-2f17d20f46fa
//# sourceMappingURL=431terlr4nyi7.js.map