;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "7cfbb1d5-7395-26d5-2523-04bfcb416e08")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 735807, a => {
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
                name: "walletRfiCenter",
                defaultValue: !1
            }),
            g = (0, b.f)({
                namespace: "creator-business",
                name: "newTransactionsFlag",
                defaultValue: !1
            });
        a.s(["E", 0, e, "K", 0, g, "O", 0, d, "k", 0, f, "p", 0, c])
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
            }),
            f = (0, b.f)({
                namespace: "groups",
                name: "enableGroupDeactivationEligibilityChecks",
                defaultValue: !1
            });
        a.s(["K", 0, c, "X", 0, f, "Y", 0, d, "d", 0, e])
    }, 66424, a => {
        var b = a.i(278294),
            c = a.i(955565),
            c = c;
        a.i(415858);
        var d = a.i(272593);
        let e = new b.N((0, d.f)("creator-wallets", "bedev2"));

        function f(a) {
            if (void 0 === a) return;
            if (!/^[1-9]\d*$/.test(a)) throw TypeError("Creator Wallet group id must be a positive integer");
            let b = Number(a);
            if (!Number.isSafeInteger(b)) throw TypeError("Creator Wallet group id must be a safe integer");
            return b
        }
        a.s(["f", 0, {
            getOnboardingState(a, b) {
                let d = f(a);
                return (0, c.w)(void 0 === d ? e.v1SelfOnboardingStateGet({}, b) : e.v1GroupCreatorWalletIdGroupIdOnboardingStateGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            getOnboardingRequirements: a => (0, c.w)(e.v1SelfOnboardingRequirementsGet({}, a)),
            selectOnboardingAccountType: a => (0, c.w)(e.v1SelfOnboardingAccountTypeselectPost({
                selectOnboardingAccountTypeRequest: a
            })),
            acceptOnboardingTerms: a => (0, c.w)(e.v1SelfOnboardingTermsacceptPost({
                acceptOnboardingTermsRequest: a
            })),
            deleteOnboardingDraft: () => (0, c.w)(e.v1SelfOnboardingDraftDelete({})),
            acknowledgeOnboardingStatus(a, b) {
                let d = f(b);
                return (0, c.w)(void 0 === d ? e.v1SelfOnboardingStatusacknowledgePost({
                    acknowledgeOnboardingStatusRequest: a
                }) : e.v1GroupCreatorWalletIdGroupIdOnboardingStatusacknowledgePost({
                    creatorWalletIdGroupId: d,
                    acknowledgeOnboardingStatusRequest: a
                }))
            },
            getSanctionsScreening: a => (0, c.w)(e.v1SelfOnboardingSanctionsScreeningGet({}, a)),
            startSanctionsScreening: () => (0, c.w)(e.v1SelfOnboardingSanctionsScreeningstartPost({
                startSanctionsScreeningRequest: {}
            })),
            initializeSanctionsScreeningEmbedding: async () => (function(a) {
                let {
                    inquiryId: b,
                    sessionToken: c
                } = a;
                if (!b || !c) throw TypeError("InitializeSanctionsScreeningEmbedding returned an unexpected payload");
                return {
                    inquiryId: b,
                    sessionToken: c
                }
            })(await (0, c.w)(e.v1SelfOnboardingSanctionsScreeningEmbeddinginitializePost({
                initializeSanctionsScreeningEmbeddingRequest: {}
            }))),
            getTaxRestrictionState: a => (0, c.w)(e.v1SelfTaxRestrictionGet(a)),
            optOutTaxRestrictionCase: a => (0, c.w)(e.v1SelfTaxRestrictionCaseoptOutPost({
                optOutTaxRestrictionCaseRequest: a
            })),
            getWalletBalance(a, b) {
                let d = f(a);
                return (0, c.w)(void 0 === d ? e.v1SelfWalletBalanceGet({}, b) : e.v1GroupCreatorWalletIdGroupIdWalletBalanceGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            getWalletEarningsEstimate(a, b) {
                let d = f(a);
                return (0, c.w)(void 0 === d ? e.v1SelfWalletEarningsEstimateGet({}, b) : e.v1GroupCreatorWalletIdGroupIdWalletEarningsEstimateGet({
                    creatorWalletIdGroupId: d
                }, b))
            },
            getWalletUpcomingPayouts: a => (0, c.w)(e.getWalletUpcomingPayouts(a)),
            listBeneficiaries(a, b, d) {
                let g = f(a),
                    h = (null == d ? void 0 : d.includeArchived) ? {
                        includeArchived: !0
                    } : {};
                return (0, c.w)(void 0 === g ? e.v1SelfWalletBeneficiariesGet(h, b) : e.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesGet({
                    creatorWalletIdGroupId: g,
                    ...h
                }, b))
            },
            initializeKycEmbedding(a, b) {
                let d = f(b);
                return (0, c.w)(void 0 === d ? e.v1SelfOnboardingKycEmbeddinginitializePost({
                    initializeKycEmbeddingRequest: a
                }) : e.v1GroupCreatorWalletIdGroupIdOnboardingKycEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeKycEmbeddingRequest: a
                }))
            },
            initializeKycRfiEmbedding(a, b) {
                let d = f(b);
                return (0, c.w)(void 0 === d ? e.v1SelfOnboardingKycRfiEmbeddinginitializePost({
                    initializeKycRfiEmbeddingRequest: a
                }) : e.v1GroupCreatorWalletIdGroupIdOnboardingKycRfiEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeKycRfiEmbeddingRequest: a
                }))
            },
            listRfis() {
                let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    b = arguments.length > 1 ? arguments[1] : void 0;
                return (0, c.w)(e.v1SelfWalletRfisGet(a, b))
            },
            async initializeBeneficiaryEmbedding(a, b) {
                let d = f(b);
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
                }(await (0, c.w)(void 0 === d ? e.v1SelfWalletBeneficiaryEmbeddinginitializePost({
                    initializeBeneficiaryEmbeddingRequest: a
                }) : e.v1GroupCreatorWalletIdGroupIdWalletBeneficiaryEmbeddinginitializePost({
                    creatorWalletIdGroupId: d,
                    initializeBeneficiaryEmbeddingRequest: a
                })))
            },
            async saveBeneficiary(a, b) {
                let d = f(b);
                return function(a) {
                    let {
                        beneficiary: b
                    } = a;
                    if (!b || "string" != typeof b.beneficiaryId) throw TypeError("SaveBeneficiary returned an unexpected payload");
                    return b
                }(await (0, c.w)(void 0 === d ? e.v1SelfWalletBeneficiariesPost({
                    saveBeneficiaryRequest: a
                }) : e.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesPost({
                    creatorWalletIdGroupId: d,
                    saveBeneficiaryRequest: a
                })))
            },
            archiveBeneficiary(a, b) {
                let d = f(b);
                return (0, c.w)(void 0 === d ? e.v1SelfWalletBeneficiariesBeneficiaryIdDelete({
                    beneficiaryId: a
                }) : e.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdDelete({
                    creatorWalletIdGroupId: d,
                    beneficiaryId: a
                }))
            },
            getBeneficiaryWithdrawalLimit(a, b, d) {
                let g = f(b);
                return (0, c.w)(void 0 === g ? e.v1SelfWalletBeneficiariesBeneficiaryIdWithdrawalLimitGet({
                    beneficiaryId: a
                }, d) : e.v1GroupCreatorWalletIdGroupIdWalletBeneficiariesBeneficiaryIdWithdrawalLimitGet({
                    creatorWalletIdGroupId: g,
                    beneficiaryId: a
                }, d))
            },
            initiateWithdrawal(a, b) {
                let d = f(b);
                return (0, c.w)(e.v1WalletWithdrawalsPost({
                    initiateWithdrawalRequest: {
                        ...a,
                        creatorWalletId: void 0 === d ? a.creatorWalletId : {
                            ...a.creatorWalletId,
                            groupId: d
                        }
                    }
                }))
            },
            getWithdrawal(a, b, d) {
                let g = f(b);
                return (0, c.w)(e.v1WalletWithdrawalsMoneyMovementIntentIdGet({
                    moneyMovementIntentId: a,
                    creatorWalletIdGroupId: g
                }, d))
            }
        }], 66424)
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
    }, 955565, a => {
        var b = a.i(776203),
            c = a.i(415858),
            d = a.i(278294);
        class e extends Error {
            constructor(a, c, d) {
                super("Creator Wallets API error: ".concat(a, " ").concat(c)), (0, b._)(this, "status", void 0), (0, b._)(this, "statusText", void 0), (0, b._)(this, "body", void 0), this.name = "CreatorWalletsApiError", this.status = a, this.statusText = c, this.body = d
            }
        }
        let f = new Set(Object.values(d.P).filter(a => a !== d.P.Invalid));

        function g(a) {
            return "object" == typeof a && null !== a
        }

        function h(a) {
            return "string" == typeof a && f.has(a)
        }
        a.s(["C", 0, e, "a", 0, function(a) {
            return a < 50 ? "lt_50" : a < 250 ? "50_250" : a < 1e3 ? "250_1k" : "1k_plus"
        }, "b", 0, function(a) {
            return a instanceof e && 409 === a.status && g(a.body) && "withdrawal_in_progress" === a.body.message
        }, "c", 0, function() {
            if ("function" == typeof crypto.randomUUID) return crypto.randomUUID();
            let a = new Uint8Array(16);
            return crypto.getRandomValues(a), Array.from(a, a => a.toString(16).padStart(2, "0")).join("")
        }, "g", 0, function(a) {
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
        }, "i", 0, function(a) {
            return a instanceof e && g(a.body) && "Withdrawal amount exceeds the withdrawal limit" === a.body.message
        }, "m", 0, function(a) {
            var b, c;
            return a && (void 0 !== a.units || void 0 !== a.attos) ? (null != (b = a.units) ? b : 0) + (null != (c = a.attos) ? c : 0) / 1e18 : null
        }, "w", 0, async function(a) {
            try {
                return await a
            } catch (a) {
                if (a instanceof c.$ || a instanceof Error && "ResponseError" === a.name && "response" in a && a.response instanceof Response) {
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
    }, 152120, a => {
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
            walletUpcomingPayouts: () => ["creatorWallets", "walletUpcomingPayouts", "self"],
            robuxBalance: (a, b) => ["creatorWallets", "robuxBalance", a, b],
            beneficiaries: function(a) {
                let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return b ? ["creatorWallets", "beneficiaries", null != a ? a : "self", "includeArchived"] : ["creatorWallets", "beneficiaries", null != a ? a : "self"]
            },
            beneficiaryWithdrawalLimits: a => ["creatorWallets", "beneficiaryWithdrawalLimit", null != a ? a : "self"],
            beneficiaryWithdrawalLimit: (a, b) => ["creatorWallets", "beneficiaryWithdrawalLimit", null != b ? b : "self", a],
            withdrawal: (a, b) => ["creatorWallets", "withdrawal", null != b ? b : "self", a]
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
        }, "f", 0, function(a, b, c) {
            var e;
            let f = h(),
                g = null == b ? void 0 : b.groupId,
                i = null != a ? a : "";
            return (0, d.f)({
                queryKey: j.beneficiaryWithdrawalLimit(i, g),
                queryFn: a => {
                    let {
                        signal: b
                    } = a;
                    return f.getBeneficiaryWithdrawalLimit(i, g, {
                        signal: b
                    })
                },
                ...c,
                enabled: "" !== i && (null == (e = null == c ? void 0 : c.enabled) || e)
            })
        }, "g", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: () => d.deleteOnboardingDraft(),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "h", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeBeneficiaryEmbedding(a, e),
                ...c
            })
        }, "i", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycEmbedding(a, e),
                ...c
            })
        }, "j", 0, function(a, c) {
            let d = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                mutationFn: a => d.initializeKycRfiEmbedding(a, e),
                ...c
            })
        }, "k", 0, function(a, d) {
            let e = h(),
                f = (0, c.d)(),
                g = null == a ? void 0 : a.groupId;
            return (0, b.f)({
                ...d,
                mutationFn: a => e.initiateWithdrawal(a, g),
                onSuccess: i(() => Promise.all([f.invalidateQueries({
                    queryKey: j.walletBalance(g)
                }), f.invalidateQueries({
                    queryKey: j.beneficiaryWithdrawalLimits(g),
                    refetchType: "none"
                })]), null == d ? void 0 : d.onSuccess)
            })
        }, "l", 0, function(a) {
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
        }, "m", 0, function(a, b) {
            let c = h(),
                e = null == a ? void 0 : a.groupId;
            return (0, d.f)({
                queryKey: j.onboardingState(e),
                queryFn: async a => {
                    var b;
                    let {
                        signal: d
                    } = a, f = await c.getOnboardingState(e, {
                        signal: d
                    });
                    return void 0 === e ? {
                        ...f,
                        showInvalidTaxInfo: null != (b = f.showInvalidTaxInfo) && b
                    } : f
                },
                ...b
            })
        }, "n", 0, function(a, d) {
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
        }, "o", 0, function(a) {
            let d = h(),
                e = (0, c.d)();
            return (0, b.f)({
                ...a,
                mutationFn: a => d.selectOnboardingAccountType(a),
                onSuccess: i(() => e.invalidateQueries({
                    queryKey: j.onboardingState()
                }), null == a ? void 0 : a.onSuccess)
            })
        }, "p", 0, function(a, b) {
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
        }, "q", 0, function(a) {
            var b, c;
            return null != (b = null != (c = a.isPending) ? c : a.isLoading) && b
        }, "r", 0, function(a) {
            let c = h();
            return (0, b.f)({
                mutationFn: () => c.initializeSanctionsScreeningEmbedding(),
                ...a
            })
        }, "s", 0, function(a) {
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
        }, "t", 0, function(a) {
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
        }, "u", 0, h, "v", 0, function(a) {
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
        }, "w", 0, function(a) {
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
    }]);
})()

//# debugId=7cfbb1d5-7395-26d5-2523-04bfcb416e08
//# sourceMappingURL=2g1nesqn7v9ji.js.map