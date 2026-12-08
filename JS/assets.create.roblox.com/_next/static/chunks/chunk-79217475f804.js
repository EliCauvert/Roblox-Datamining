;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "4c3edd78-f39f-a5dc-5c20-87d3a57c2e09")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 714724, a => {
        var b = new WeakMap,
            c = new WeakMap,
            d = {},
            e = 0,
            f = function(a) {
                return a && (a.host || f(a.parentNode))
            },
            g = function(a, g, h, i) {
                var j = (Array.isArray(a) ? a : [a]).map(function(a) {
                    if (g.contains(a)) return a;
                    var b = f(a);
                    return b && g.contains(b) ? b : (console.error("aria-hidden", a, "in not contained inside", g, ". Doing nothing"), null)
                }).filter(function(a) {
                    return !!a
                });
                d[h] || (d[h] = new WeakMap);
                var k = d[h],
                    l = [],
                    m = new Set,
                    n = new Set(j),
                    o = function(a) {
                        !a || m.has(a) || (m.add(a), o(a.parentNode))
                    };
                j.forEach(o);
                var p = function(a) {
                    !a || n.has(a) || Array.prototype.forEach.call(a.children, function(a) {
                        if (m.has(a)) p(a);
                        else try {
                            var d = a.getAttribute(i),
                                e = null !== d && "false" !== d,
                                f = (b.get(a) || 0) + 1,
                                g = (k.get(a) || 0) + 1;
                            b.set(a, f), k.set(a, g), l.push(a), 1 === f && e && c.set(a, !0), 1 === g && a.setAttribute(h, "true"), e || a.setAttribute(i, "true")
                        } catch (b) {
                            console.error("aria-hidden: cannot operate on ", a, b)
                        }
                    })
                };
                return p(g), m.clear(), e++,
                    function() {
                        l.forEach(function(a) {
                            var d = b.get(a) - 1,
                                e = k.get(a) - 1;
                            b.set(a, d), k.set(a, e), d || (c.has(a) || a.removeAttribute(i), c.delete(a)), e || a.removeAttribute(h)
                        }), --e || (b = new WeakMap, b = new WeakMap, c = new WeakMap, d = {})
                    }
            };
        a.s(["f", 0, function(a, b, c) {
            void 0 === c && (c = "data-aria-hidden");
            var d = Array.from(Array.isArray(a) ? a : [a]),
                e = b || ("u" < typeof document ? null : (Array.isArray(a) ? a[0] : a).ownerDocument.body);
            return e ? (d.push.apply(d, Array.from(e.querySelectorAll("[aria-live], script"))), g(d, e, c, "aria-hidden")) : function() {
                return null
            }
        }])
    }, 633089, a => {
        var b, c, d, e, f, g, h = function() {
            return (h = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

        function i(a, b) {
            var c = {};
            for (var d in a) Object.prototype.hasOwnProperty.call(a, d) && 0 > b.indexOf(d) && (c[d] = a[d]);
            if (null != a && "function" == typeof Object.getOwnPropertySymbols)
                for (var e = 0, d = Object.getOwnPropertySymbols(a); e < d.length; e++) 0 > b.indexOf(d[e]) && Object.prototype.propertyIsEnumerable.call(a, d[e]) && (c[d[e]] = a[d[e]]);
            return c
        }
        var j = ("function" == typeof SuppressedError && SuppressedError, a.i(643766)),
            k = "right-scroll-bar-position",
            l = "width-before-scroll-bar";

        function m(a, b) {
            return "function" == typeof a ? a(b) : a && (a.current = b), a
        }
        var n = "u" > typeof window ? j.useLayoutEffect : j.useEffect,
            o = new WeakMap,
            p = (void 0 === b && (b = {}), (void 0 === c && (c = function(a) {
                return a
            }), d = [], e = !1, f = {
                read: function() {
                    if (e) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                    return d.length ? d[d.length - 1] : null
                },
                useMedium: function(a) {
                    var b = c(a, e);
                    return d.push(b),
                        function() {
                            d = d.filter(function(a) {
                                return a !== b
                            })
                        }
                },
                assignSyncMedium: function(a) {
                    for (e = !0; d.length;) {
                        var b = d;
                        d = [], b.forEach(a)
                    }
                    d = {
                        push: function(b) {
                            return a(b)
                        },
                        filter: function() {
                            return d
                        }
                    }
                },
                assignMedium: function(a) {
                    e = !0;
                    var b = [];
                    if (d.length) {
                        var c = d;
                        d = [], c.forEach(a), b = d
                    }
                    var f = function() {
                            var c = b;
                            b = [], c.forEach(a)
                        },
                        g = function() {
                            return Promise.resolve().then(f)
                        };
                    g(), d = {
                        push: function(a) {
                            b.push(a), g()
                        },
                        filter: function(a) {
                            return b = b.filter(a), d
                        }
                    }
                }
            }).options = h({
                async: !0,
                ssr: !1
            }, b), f),
            q = function() {},
            r = j.forwardRef(function(a, b) {
                var c, d, e, f, g = j.useRef(null),
                    k = j.useState({
                        onScrollCapture: q,
                        onWheelCapture: q,
                        onTouchMoveCapture: q
                    }),
                    l = k[0],
                    r = k[1],
                    s = a.forwardProps,
                    t = a.children,
                    u = a.className,
                    v = a.removeScrollBar,
                    w = a.enabled,
                    x = a.shards,
                    y = a.sideCar,
                    z = a.noRelative,
                    A = a.noIsolation,
                    B = a.inert,
                    C = a.allowPinchZoom,
                    D = a.as,
                    E = a.gapMode,
                    F = i(a, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                    G = (c = [g, b], d = function(a) {
                        return c.forEach(function(b) {
                            return m(b, a)
                        })
                    }, (e = (0, j.useState)(function() {
                        return {
                            value: null,
                            callback: d,
                            facade: {
                                get current() {
                                    return e.value
                                },
                                set current(a) {
                                    var b = e.value;
                                    b !== a && (e.value = a, e.callback(a, b))
                                }
                            }
                        }
                    })[0]).callback = d, f = e.facade, n(function() {
                        var a = o.get(f);
                        if (a) {
                            var b = new Set(a),
                                d = new Set(c),
                                e = f.current;
                            b.forEach(function(a) {
                                d.has(a) || m(a, null)
                            }), d.forEach(function(a) {
                                b.has(a) || m(a, e)
                            })
                        }
                        o.set(f, c)
                    }, [c]), f),
                    H = h(h({}, F), l);
                return j.createElement(j.Fragment, null, w && j.createElement(y, {
                    sideCar: p,
                    removeScrollBar: v,
                    shards: x,
                    noRelative: z,
                    noIsolation: A,
                    inert: B,
                    setCallbacks: r,
                    allowPinchZoom: !!C,
                    lockRef: g,
                    gapMode: E
                }), s ? j.cloneElement(j.Children.only(t), h(h({}, H), {
                    ref: G
                })) : j.createElement(void 0 === D ? "div" : D, h({}, H, {
                    className: u,
                    ref: G
                }), t))
            });
        r.defaultProps = {
            enabled: !0,
            removeScrollBar: !0,
            inert: !1
        }, r.classNames = {
            fullWidth: l,
            zeroRight: k
        };
        var s = function(a) {
            var b = a.sideCar,
                c = i(a, ["sideCar"]);
            if (!b) throw Error("Sidecar: please provide `sideCar` property to import the right car");
            var d = b.read();
            if (!d) throw Error("Sidecar medium not found");
            return j.createElement(d, h({}, c))
        };
        s.isSideCarExport = !0;
        var t = function() {
                var a = 0,
                    b = null;
                return {
                    add: function(c) {
                        if (0 == a && (b = function() {
                                if (!document) return null;
                                var a = document.createElement("style");
                                a.type = "text/css";
                                var b = "u" > typeof __webpack_nonce__ ? __webpack_nonce__ : void 0;
                                return b && a.setAttribute("nonce", b), a
                            }())) {
                            var d, e;
                            (d = b).styleSheet ? d.styleSheet.cssText = c : d.appendChild(document.createTextNode(c)), e = b, (document.head || document.getElementsByTagName("head")[0]).appendChild(e)
                        }
                        a++
                    },
                    remove: function() {
                        --a || !b || (b.parentNode && b.parentNode.removeChild(b), b = null)
                    }
                }
            },
            u = function() {
                var a = t();
                return function(b, c) {
                    j.useEffect(function() {
                        return a.add(b),
                            function() {
                                a.remove()
                            }
                    }, [b && c])
                }
            },
            v = function() {
                var a = u();
                return function(b) {
                    return a(b.styles, b.dynamic), null
                }
            },
            w = {
                left: 0,
                top: 0,
                right: 0,
                gap: 0
            },
            x = function(a) {
                return parseInt(a || "", 10) || 0
            },
            y = function(a) {
                var b = window.getComputedStyle(document.body),
                    c = b["padding" === a ? "paddingLeft" : "marginLeft"],
                    d = b["padding" === a ? "paddingTop" : "marginTop"],
                    e = b["padding" === a ? "paddingRight" : "marginRight"];
                return [x(c), x(d), x(e)]
            },
            z = function(a) {
                if (void 0 === a && (a = "margin"), "u" < typeof window) return w;
                var b = y(a),
                    c = document.documentElement.clientWidth,
                    d = window.innerWidth;
                return {
                    left: b[0],
                    top: b[1],
                    right: b[2],
                    gap: Math.max(0, d - c + b[2] - b[0])
                }
            },
            A = v(),
            B = "data-scroll-locked",
            C = function(a, b, c, d) {
                var e = a.left,
                    f = a.top,
                    g = a.right,
                    h = a.gap;
                return void 0 === c && (c = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(d, ";\n   padding-right: ").concat(h, "px ").concat(d, ";\n  }\n  body[").concat(B, "] {\n    overflow: hidden ").concat(d, ";\n    overscroll-behavior: contain;\n    ").concat([b && "position: relative ".concat(d, ";"), "margin" === c && "\n    padding-left: ".concat(e, "px;\n    padding-top: ").concat(f, "px;\n    padding-right: ").concat(g, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(h, "px ").concat(d, ";\n    "), "padding" === c && "padding-right: ".concat(h, "px ").concat(d, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(k, " {\n    right: ").concat(h, "px ").concat(d, ";\n  }\n  \n  .").concat(l, " {\n    margin-right: ").concat(h, "px ").concat(d, ";\n  }\n  \n  .").concat(k, " .").concat(k, " {\n    right: 0 ").concat(d, ";\n  }\n  \n  .").concat(l, " .").concat(l, " {\n    margin-right: 0 ").concat(d, ";\n  }\n  \n  body[").concat(B, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(h, "px;\n  }\n")
            },
            D = function() {
                var a = parseInt(document.body.getAttribute(B) || "0", 10);
                return isFinite(a) ? a : 0
            },
            E = function() {
                j.useEffect(function() {
                    return document.body.setAttribute(B, (D() + 1).toString()),
                        function() {
                            var a = D() - 1;
                            a <= 0 ? document.body.removeAttribute(B) : document.body.setAttribute(B, a.toString())
                        }
                }, [])
            },
            F = function(a) {
                var b = a.noRelative,
                    c = a.noImportant,
                    d = a.gapMode,
                    e = void 0 === d ? "margin" : d;
                E();
                var f = j.useMemo(function() {
                    return z(e)
                }, [e]);
                return j.createElement(A, {
                    styles: C(f, !b, e, c ? "" : "!important")
                })
            },
            G = !1;
        if ("u" > typeof window) try {
            var H = Object.defineProperty({}, "passive", {
                get: function() {
                    return G = !0, !0
                }
            });
            window.addEventListener("test", H, H), window.removeEventListener("test", H, H)
        } catch (a) {
            G = !1
        }
        var I = !!G && {
                passive: !1
            },
            J = function(a, b) {
                if (!(a instanceof Element)) return !1;
                var c = window.getComputedStyle(a);
                return "hidden" !== c[b] && (c.overflowY !== c.overflowX || "TEXTAREA" === a.tagName || "visible" !== c[b])
            },
            K = function(a, b) {
                var c = b.ownerDocument,
                    d = b;
                do {
                    if ("u" > typeof ShadowRoot && d instanceof ShadowRoot && (d = d.host), L(a, d)) {
                        var e = M(a, d);
                        if (e[1] > e[2]) return !0
                    }
                    d = d.parentNode
                } while (d && d !== c.body) return !1
            },
            L = function(a, b) {
                return "v" === a ? J(b, "overflowY") : J(b, "overflowX")
            },
            M = function(a, b) {
                return "v" === a ? [b.scrollTop, b.scrollHeight, b.clientHeight] : [b.scrollLeft, b.scrollWidth, b.clientWidth]
            },
            N = function(a, b, c, d, e) {
                var f, g = (f = window.getComputedStyle(b).direction, "h" === a && "rtl" === f ? -1 : 1),
                    h = g * d,
                    i = c.target,
                    j = b.contains(i),
                    k = !1,
                    l = h > 0,
                    m = 0,
                    n = 0;
                do {
                    if (!i) break;
                    var o = M(a, i),
                        p = o[0],
                        q = o[1] - o[2] - g * p;
                    (p || q) && L(a, i) && (m += q, n += p);
                    var r = i.parentNode;
                    i = r && r.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? r.host : r
                } while (!j && i !== document.body || j && (b.contains(i) || b === i)) return l && (e && 1 > Math.abs(m) || !e && h > m) ? k = !0 : !l && (e && 1 > Math.abs(n) || !e && -h > n) && (k = !0), k
            },
            O = function(a) {
                return "changedTouches" in a ? [a.changedTouches[0].clientX, a.changedTouches[0].clientY] : [0, 0]
            },
            P = function(a) {
                return [a.deltaX, a.deltaY]
            },
            Q = function(a) {
                return a && "current" in a ? a.current : a
            },
            R = 0,
            S = [];
        let T = (g = function(a) {
            var b = j.useRef([]),
                c = j.useRef([0, 0]),
                d = j.useRef(),
                e = j.useState(R++)[0],
                f = j.useState(v)[0],
                g = j.useRef(a);
            j.useEffect(function() {
                g.current = a
            }, [a]), j.useEffect(function() {
                if (a.inert) {
                    document.body.classList.add("block-interactivity-".concat(e));
                    var b = (function(a, b, c) {
                        if (c || 2 == arguments.length)
                            for (var d, e = 0, f = b.length; e < f; e++) !d && e in b || (d || (d = Array.prototype.slice.call(b, 0, e)), d[e] = b[e]);
                        return a.concat(d || Array.prototype.slice.call(b))
                    })([a.lockRef.current], (a.shards || []).map(Q), !0).filter(Boolean);
                    return b.forEach(function(a) {
                            return a.classList.add("allow-interactivity-".concat(e))
                        }),
                        function() {
                            document.body.classList.remove("block-interactivity-".concat(e)), b.forEach(function(a) {
                                return a.classList.remove("allow-interactivity-".concat(e))
                            })
                        }
                }
            }, [a.inert, a.lockRef.current, a.shards]);
            var h = j.useCallback(function(a, b) {
                    if ("touches" in a && 2 === a.touches.length || "wheel" === a.type && a.ctrlKey) return !g.current.allowPinchZoom;
                    var e, f = O(a),
                        h = c.current,
                        i = "deltaX" in a ? a.deltaX : h[0] - f[0],
                        j = "deltaY" in a ? a.deltaY : h[1] - f[1],
                        k = a.target,
                        l = Math.abs(i) > Math.abs(j) ? "h" : "v";
                    if ("touches" in a && "h" === l && "range" === k.type) return !1;
                    var m = window.getSelection(),
                        n = m && m.anchorNode;
                    if (n && (n === k || n.contains(k))) return !1;
                    var o = K(l, k);
                    if (!o) return !0;
                    if (o ? e = l : (e = "v" === l ? "h" : "v", o = K(l, k)), !o) return !1;
                    if (!d.current && "changedTouches" in a && (i || j) && (d.current = e), !e) return !0;
                    var p = d.current || e;
                    return N(p, b, a, "h" === p ? i : j, !0)
                }, []),
                i = j.useCallback(function(a) {
                    if (S.length && S[S.length - 1] === f) {
                        var c = "deltaY" in a ? P(a) : O(a),
                            d = b.current.filter(function(b) {
                                var d;
                                return b.name === a.type && (b.target === a.target || a.target === b.shadowParent) && (d = b.delta, d[0] === c[0] && d[1] === c[1])
                            })[0];
                        if (d && d.should) {
                            a.cancelable && a.preventDefault();
                            return
                        }
                        if (!d) {
                            var e = (g.current.shards || []).map(Q).filter(Boolean).filter(function(b) {
                                return b.contains(a.target)
                            });
                            (e.length > 0 ? h(a, e[0]) : !g.current.noIsolation) && a.cancelable && a.preventDefault()
                        }
                    }
                }, []),
                k = j.useCallback(function(a, c, d, e) {
                    var f = {
                        name: a,
                        delta: c,
                        target: d,
                        should: e,
                        shadowParent: function(a) {
                            for (var b = null; null !== a;) a instanceof ShadowRoot && (b = a.host, a = a.host), a = a.parentNode;
                            return b
                        }(d)
                    };
                    b.current.push(f), setTimeout(function() {
                        b.current = b.current.filter(function(a) {
                            return a !== f
                        })
                    }, 1)
                }, []),
                l = j.useCallback(function(a) {
                    c.current = O(a), d.current = void 0
                }, []),
                m = j.useCallback(function(b) {
                    k(b.type, P(b), b.target, h(b, a.lockRef.current))
                }, []),
                n = j.useCallback(function(b) {
                    k(b.type, O(b), b.target, h(b, a.lockRef.current))
                }, []);
            j.useEffect(function() {
                return S.push(f), a.setCallbacks({
                        onScrollCapture: m,
                        onWheelCapture: m,
                        onTouchMoveCapture: n
                    }), document.addEventListener("wheel", i, I), document.addEventListener("touchmove", i, I), document.addEventListener("touchstart", l, I),
                    function() {
                        S = S.filter(function(a) {
                            return a !== f
                        }), document.removeEventListener("wheel", i, I), document.removeEventListener("touchmove", i, I), document.removeEventListener("touchstart", l, I)
                    }
            }, []);
            var o = a.removeScrollBar,
                p = a.inert;
            return j.createElement(j.Fragment, null, p ? j.createElement(f, {
                styles: "\n  .block-interactivity-".concat(e, " {pointer-events: none;}\n  .allow-interactivity-").concat(e, " {pointer-events: all;}\n")
            }) : null, o ? j.createElement(F, {
                noRelative: a.noRelative,
                gapMode: a.gapMode
            }) : null)
        }, p.useMedium(g), s);
        var U = j.forwardRef(function(a, b) {
            return j.createElement(r, h({}, a, {
                ref: b,
                sideCar: T
            }))
        });
        U.classNames = r.classNames, a.s(["f", 0, U], 633089)
    }, 7724, a => {
        a.s(["f", 0, function(a, b) {
            let {
                checkForDefaultPrevented: c = !0
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return function(d) {
                if (null == a || a(d), !1 === c || !d.defaultPrevented) return null == b ? void 0 : b(d)
            }
        }])
    }, 859726, a => {
        var b = a.i(643766),
            c = a.i(785517);
        a.s(["c", 0, function(a) {
            let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                e = [],
                f = () => {
                    let c = e.map(a => b.createContext(a));
                    return function(d) {
                        let e = (null == d ? void 0 : d[a]) || c;
                        return b.useMemo(() => ({
                            ["__scope".concat(a)]: {
                                ...d,
                                [a]: e
                            }
                        }), [d, e])
                    }
                };
            return f.scopeName = a, [function(d, f) {
                let g = b.createContext(f),
                    h = e.length;
                e = [...e, f];
                let i = d => {
                    var e;
                    let {
                        scope: f,
                        children: i,
                        ...j
                    } = d, k = (null == f || null == (e = f[a]) ? void 0 : e[h]) || g, l = b.useMemo(() => j, Object.values(j));
                    return (0, c.jsx)(k.Provider, {
                        value: l,
                        children: i
                    })
                };
                return i.displayName = d + "Provider", [i, function(c, e) {
                    var i;
                    let j = (null == e || null == (i = e[a]) ? void 0 : i[h]) || g,
                        k = b.useContext(j);
                    if (k) return k;
                    if (void 0 !== f) return f;
                    throw Error("`".concat(c, "` must be used within `").concat(d, "`"))
                }]
            }, function() {
                for (var a = arguments.length, c = Array(a), d = 0; d < a; d++) c[d] = arguments[d];
                let e = c[0];
                if (1 === c.length) return e;
                let f = () => {
                    let a = c.map(a => ({
                        useScope: a(),
                        scopeName: a.scopeName
                    }));
                    return function(c) {
                        let d = a.reduce((a, b) => {
                            let {
                                useScope: d,
                                scopeName: e
                            } = b, f = d(c)["__scope".concat(e)];
                            return {
                                ...a,
                                ...f
                            }
                        }, {});
                        return b.useMemo(() => ({
                            ["__scope".concat(e.scopeName)]: d
                        }), [d])
                    }
                };
                return f.scopeName = e.scopeName, f
            }(f, ...d)]
        }, "e", 0, function(a, d) {
            let e = b.createContext(d),
                f = a => {
                    let {
                        children: d,
                        ...f
                    } = a, g = b.useMemo(() => f, Object.values(f));
                    return (0, c.jsx)(e.Provider, {
                        value: g,
                        children: d
                    })
                };
            return f.displayName = a + "Provider", [f, function(c) {
                let f = b.useContext(e);
                if (f) return f;
                if (void 0 !== d) return d;
                throw Error("`".concat(c, "` must be used within `").concat(a, "`"))
            }]
        }])
    }, 434378, a => {
        var b, c = a.i(643766),
            d = a.i(7724),
            e = a.i(760869),
            f = a.i(120297),
            g = a.i(103649),
            h = a.i(785517),
            i = "dismissableLayer.update",
            j = c.createContext({
                layers: new Set,
                layersWithOutsidePointerEventsDisabled: new Set,
                branches: new Set
            }),
            k = c.forwardRef((a, k) => {
                var n, o;
                let {
                    disableOutsidePointerEvents: p = !1,
                    onEscapeKeyDown: q,
                    onPointerDownOutside: r,
                    onFocusOutside: s,
                    onInteractOutside: t,
                    onDismiss: u,
                    ...v
                } = a, w = c.useContext(j), [x, y] = c.useState(null), z = null != (n = null == x ? void 0 : x.ownerDocument) ? n : null == (o = globalThis) ? void 0 : o.document, [, A] = c.useState({}), B = (0, f.j)(k, a => y(a)), C = Array.from(w.layers), [D] = [...w.layersWithOutsidePointerEventsDisabled].slice(-1), E = C.indexOf(D), F = x ? C.indexOf(x) : -1, G = w.layersWithOutsidePointerEventsDisabled.size > 0, H = F >= E, I = function(a) {
                    var b;
                    let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        e = (0, g.f)(a),
                        f = c.useRef(!1),
                        h = c.useRef(() => {});
                    return c.useEffect(() => {
                        let a = a => {
                                if (a.target && !f.current) {
                                    let b = function() {
                                            m("dismissableLayer.pointerDownOutside", e, c, {
                                                discrete: !0
                                            })
                                        },
                                        c = {
                                            originalEvent: a
                                        };
                                    "touch" === a.pointerType ? (d.removeEventListener("click", h.current), h.current = b, d.addEventListener("click", h.current, {
                                        once: !0
                                    })) : b()
                                } else d.removeEventListener("click", h.current);
                                f.current = !1
                            },
                            b = window.setTimeout(() => {
                                d.addEventListener("pointerdown", a)
                            }, 0);
                        return () => {
                            window.clearTimeout(b), d.removeEventListener("pointerdown", a), d.removeEventListener("click", h.current)
                        }
                    }, [d, e]), {
                        onPointerDownCapture: () => f.current = !0
                    }
                }(a => {
                    let b = a.target,
                        c = [...w.branches].some(a => a.contains(b));
                    H && !c && (null == r || r(a), null == t || t(a), a.defaultPrevented || null == u || u())
                }, z), J = function(a) {
                    var b;
                    let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        e = (0, g.f)(a),
                        f = c.useRef(!1);
                    return c.useEffect(() => {
                        let a = a => {
                            a.target && !f.current && m("dismissableLayer.focusOutside", e, {
                                originalEvent: a
                            }, {
                                discrete: !1
                            })
                        };
                        return d.addEventListener("focusin", a), () => d.removeEventListener("focusin", a)
                    }, [d, e]), {
                        onFocusCapture: () => f.current = !0,
                        onBlurCapture: () => f.current = !1
                    }
                }(a => {
                    let b = a.target;
                    ![...w.branches].some(a => a.contains(b)) && (null == s || s(a), null == t || t(a), a.defaultPrevented || null == u || u())
                }, z);
                return ! function(a) {
                    var b;
                    let d = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        e = (0, g.f)(a);
                    c.useEffect(() => {
                        let a = a => {
                            "Escape" === a.key && e(a)
                        };
                        return d.addEventListener("keydown", a, {
                            capture: !0
                        }), () => d.removeEventListener("keydown", a, {
                            capture: !0
                        })
                    }, [e, d])
                }(a => {
                    F === w.layers.size - 1 && (null == q || q(a), !a.defaultPrevented && u && (a.preventDefault(), u()))
                }, z), c.useEffect(() => {
                    if (x) return p && (0 === w.layersWithOutsidePointerEventsDisabled.size && (b = z.body.style.pointerEvents, z.body.style.pointerEvents = "none"), w.layersWithOutsidePointerEventsDisabled.add(x)), w.layers.add(x), l(), () => {
                        p && 1 === w.layersWithOutsidePointerEventsDisabled.size && (z.body.style.pointerEvents = b)
                    }
                }, [x, z, p, w]), c.useEffect(() => () => {
                    x && (w.layers.delete(x), w.layersWithOutsidePointerEventsDisabled.delete(x), l())
                }, [x, w]), c.useEffect(() => {
                    let a = () => A({});
                    return document.addEventListener(i, a), () => document.removeEventListener(i, a)
                }, []), (0, h.jsx)(e.V.div, {
                    ...v,
                    ref: B,
                    style: {
                        pointerEvents: G ? H ? "auto" : "none" : void 0,
                        ...a.style
                    },
                    onFocusCapture: (0, d.f)(a.onFocusCapture, J.onFocusCapture),
                    onBlurCapture: (0, d.f)(a.onBlurCapture, J.onBlurCapture),
                    onPointerDownCapture: (0, d.f)(a.onPointerDownCapture, I.onPointerDownCapture)
                })
            });

        function l() {
            let a = new CustomEvent(i);
            document.dispatchEvent(a)
        }

        function m(a, b, c, d) {
            let {
                discrete: f
            } = d, g = c.originalEvent.target, h = new CustomEvent(a, {
                bubbles: !1,
                cancelable: !0,
                detail: c
            });
            b && g.addEventListener(a, b, {
                once: !0
            }), f ? (0, e.u)(g, h) : g.dispatchEvent(h)
        }
        k.displayName = "DismissableLayer", c.forwardRef((a, b) => {
            let d = c.useContext(j),
                g = c.useRef(null),
                i = (0, f.j)(b, g);
            return c.useEffect(() => {
                let a = g.current;
                if (a) return d.branches.add(a), () => {
                    d.branches.delete(a)
                }
            }, [d.branches]), (0, h.jsx)(e.V.div, {
                ...a,
                ref: i
            })
        }).displayName = "DismissableLayerBranch", a.s(["f", 0, k], 434378)
    }, 505953, a => {
        var b = a.i(643766),
            c = 0;

        function d() {
            let a = document.createElement("span");
            return a.setAttribute("data-radix-focus-guard", ""), a.tabIndex = 0, a.style.outline = "none", a.style.opacity = "0", a.style.position = "fixed", a.style.pointerEvents = "none", a
        }
        a.s(["f", 0, function() {
            b.useEffect(() => {
                var a, b;
                let e = document.querySelectorAll("[data-radix-focus-guard]");
                return document.body.insertAdjacentElement("afterbegin", null != (a = e[0]) ? a : d()), document.body.insertAdjacentElement("beforeend", null != (b = e[1]) ? b : d()), c++, () => {
                    1 === c && document.querySelectorAll("[data-radix-focus-guard]").forEach(a => a.remove()), c--
                }
            }, [])
        }])
    }, 615951, a => {
        let b;
        var c = a.i(643766),
            d = a.i(120297),
            e = a.i(760869),
            f = a.i(103649),
            g = a.i(785517),
            h = "focusScope.autoFocusOnMount",
            i = "focusScope.autoFocusOnUnmount",
            j = {
                bubbles: !1,
                cancelable: !0
            },
            k = c.forwardRef((a, b) => {
                let {
                    loop: k = !1,
                    trapped: p = !1,
                    onMountAutoFocus: q,
                    onUnmountAutoFocus: r,
                    ...s
                } = a, [t, u] = c.useState(null), v = (0, f.f)(q), w = (0, f.f)(r), x = c.useRef(null), y = (0, d.j)(b, a => u(a)), z = c.useRef({
                    paused: !1,
                    pause() {
                        this.paused = !0
                    },
                    resume() {
                        this.paused = !1
                    }
                }).current;
                c.useEffect(() => {
                    if (p) {
                        let a = function(a) {
                                if (z.paused || !t) return;
                                let b = a.target;
                                t.contains(b) ? x.current = b : n(x.current, {
                                    select: !0
                                })
                            },
                            b = function(a) {
                                if (z.paused || !t) return;
                                let b = a.relatedTarget;
                                null !== b && (t.contains(b) || n(x.current, {
                                    select: !0
                                }))
                            };
                        document.addEventListener("focusin", a), document.addEventListener("focusout", b);
                        let c = new MutationObserver(function(a) {
                            if (document.activeElement === document.body)
                                for (let b of a) b.removedNodes.length > 0 && n(t)
                        });
                        return t && c.observe(t, {
                            childList: !0,
                            subtree: !0
                        }), () => {
                            document.removeEventListener("focusin", a), document.removeEventListener("focusout", b), c.disconnect()
                        }
                    }
                }, [p, t, z.paused]), c.useEffect(() => {
                    if (t) {
                        o.add(z);
                        let a = document.activeElement;
                        if (!t.contains(a)) {
                            let b = new CustomEvent(h, j);
                            t.addEventListener(h, v), t.dispatchEvent(b), b.defaultPrevented || (function(a) {
                                let {
                                    select: b = !1
                                } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, c = document.activeElement;
                                for (let d of a)
                                    if (n(d, {
                                            select: b
                                        }), document.activeElement !== c) return
                            }(l(t).filter(a => "A" !== a.tagName), {
                                select: !0
                            }), document.activeElement === a && n(t))
                        }
                        return () => {
                            t.removeEventListener(h, v), setTimeout(() => {
                                let b = new CustomEvent(i, j);
                                t.addEventListener(i, w), t.dispatchEvent(b), b.defaultPrevented || n(null != a ? a : document.body, {
                                    select: !0
                                }), t.removeEventListener(i, w), o.remove(z)
                            }, 0)
                        }
                    }
                }, [t, v, w, z]);
                let A = c.useCallback(a => {
                    if (!k && !p || z.paused) return;
                    let b = "Tab" === a.key && !a.altKey && !a.ctrlKey && !a.metaKey,
                        c = document.activeElement;
                    if (b && c) {
                        var d;
                        let b, e = a.currentTarget,
                            [f, g] = [m(b = l(d = e), d), m(b.reverse(), d)];
                        f && g ? a.shiftKey || c !== g ? a.shiftKey && c === f && (a.preventDefault(), k && n(g, {
                            select: !0
                        })) : (a.preventDefault(), k && n(f, {
                            select: !0
                        })) : c === e && a.preventDefault()
                    }
                }, [k, p, z.paused]);
                return (0, g.jsx)(e.V.div, {
                    tabIndex: -1,
                    ...s,
                    ref: y,
                    onKeyDown: A
                })
            });

        function l(a) {
            let b = [],
                c = document.createTreeWalker(a, NodeFilter.SHOW_ELEMENT, {
                    acceptNode: a => {
                        let b = "INPUT" === a.tagName && "hidden" === a.type;
                        return a.disabled || a.hidden || b ? NodeFilter.FILTER_SKIP : a.tabIndex >= 0 ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_SKIP
                    }
                });
            for (; c.nextNode();) b.push(c.currentNode);
            return b
        }

        function m(a, b) {
            for (let c of a)
                if (! function(a, b) {
                        let {
                            upTo: c
                        } = b;
                        if ("hidden" === getComputedStyle(a).visibility) return !0;
                        for (; a && (void 0 === c || a !== c);) {
                            if ("none" === getComputedStyle(a).display) return !0;
                            a = a.parentElement
                        }
                        return !1
                    }(c, {
                        upTo: b
                    })) return c
        }

        function n(a) {
            let {
                select: b = !1
            } = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
            if (a && a.focus) {
                var c;
                let d = document.activeElement;
                a.focus({
                    preventScroll: !0
                }), a !== d && (c = a) instanceof HTMLInputElement && "select" in c && b && a.select()
            }
        }
        k.displayName = "FocusScope";
        var o = (b = [], {
            add(a) {
                let c = b[0];
                a !== c && (null == c || c.pause()), (b = p(b, a)).unshift(a)
            },
            remove(a) {
                var c;
                null == (c = (b = p(b, a))[0]) || c.resume()
            }
        });

        function p(a, b) {
            let c = [...a],
                d = c.indexOf(b);
            return -1 !== d && c.splice(d, 1), c
        }
        a.s(["f", 0, k])
    }, 257165, a => {
        var b = a.i(643766),
            c = a.i(206350),
            d = b[" useId ".trim().toString()] || (() => void 0),
            e = 0;
        a.s(["f", 0, function(a) {
            let [f, g] = b.useState(d());
            return (0, c.f)(() => {
                a || g(a => null != a ? a : String(e++))
            }, [a]), a || (f ? "radix-".concat(f) : "")
        }])
    }, 517365, a => {
        var b = a.i(643766),
            c = a.i(860663),
            d = a.i(760869),
            e = a.i(206350),
            f = a.i(785517),
            g = b.forwardRef((a, g) => {
                var h, i;
                let {
                    container: j,
                    ...k
                } = a, [l, m] = b.useState(!1);
                (0, e.f)(() => m(!0), []);
                let n = j || l && (null == (i = globalThis) || null == (h = i.document) ? void 0 : h.body);
                return n ? c.default.createPortal((0, f.jsx)(d.V.div, {
                    ...k,
                    ref: g
                }), n) : null
            });
        g.displayName = "Portal", a.s(["f", 0, g])
    }, 644227, a => {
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
                        let [g, h] = b.useState(), i = b.useRef({}), j = b.useRef(a), k = b.useRef("none"), [l, m] = (c = a ? "mounted" : "unmounted", e = {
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
                                        let d = f(i.current).includes(a.animationName);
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
                                a && (i.current = getComputedStyle(a)), h(a)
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
    }, 760869, 393225, a => {
        var b = a.i(643766),
            c = a.i(860663),
            d = a.i(120297),
            e = a.i(785517);

        function f(a) {
            var c;
            let f, g = (c = a, (f = b.forwardRef((a, c) => {
                    let {
                        children: e,
                        ...f
                    } = a;
                    if (b.isValidElement(e)) {
                        var g, h, i;
                        let a, j, k = (j = (a = null == (h = Object.getOwnPropertyDescriptor((g = e).props, "ref")) ? void 0 : h.get) && "isReactWarning" in a && a.isReactWarning) ? g.ref : (j = (a = null == (i = Object.getOwnPropertyDescriptor(g, "ref")) ? void 0 : i.get) && "isReactWarning" in a && a.isReactWarning) ? g.props.ref : g.props.ref || g.ref,
                            l = function(a, b) {
                                let c = {
                                    ...b
                                };
                                for (let d in b) {
                                    let e = a[d],
                                        f = b[d];
                                    /^on[A-Z]/.test(d) ? e && f ? c[d] = function() {
                                        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                                        f(...b), e(...b)
                                    } : e && (c[d] = e) : "style" === d ? c[d] = {
                                        ...e,
                                        ...f
                                    } : "className" === d && (c[d] = [e, f].filter(Boolean).join(" "))
                                }
                                return {
                                    ...a,
                                    ...c
                                }
                            }(f, e.props);
                        return e.type !== b.Fragment && (l.ref = c ? (0, d.Q)(c, k) : k), b.cloneElement(e, l)
                    }
                    return b.Children.count(e) > 1 ? b.Children.only(null) : null
                })).displayName = "".concat(c, ".SlotClone"), f),
                i = b.forwardRef((a, c) => {
                    let {
                        children: d,
                        ...f
                    } = a, i = b.Children.toArray(d), j = i.find(h);
                    if (j) {
                        let a = j.props.children,
                            d = i.map(c => c !== j ? c : b.Children.count(a) > 1 ? b.Children.only(null) : b.isValidElement(a) ? a.props.children : null);
                        return (0, e.jsx)(g, {
                            ...f,
                            ref: c,
                            children: b.isValidElement(a) ? b.cloneElement(a, void 0, d) : null
                        })
                    }
                    return (0, e.jsx)(g, {
                        ...f,
                        ref: c,
                        children: d
                    })
                });
            return i.displayName = "".concat(a, ".Slot"), i
        }
        var g = Symbol("radix.slottable");

        function h(a) {
            return b.isValidElement(a) && "function" == typeof a.type && "__radixId" in a.type && a.type.__radixId === g
        }
        a.s(["f", 0, f], 393225);
        var i = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce((a, c) => {
            let d = f("Primitive.".concat(c)),
                g = b.forwardRef((a, b) => {
                    let {
                        asChild: f,
                        ...g
                    } = a;
                    return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, e.jsx)(f ? d : c, {
                        ...g,
                        ref: b
                    })
                });
            return g.displayName = "Primitive.".concat(c), {
                ...a,
                [c]: g
            }
        }, {});
        a.s(["V", 0, i, "u", 0, function(a, b) {
            a && c.flushSync(() => a.dispatchEvent(b))
        }], 760869)
    }, 103649, a => {
        var b = a.i(643766);
        a.s(["f", 0, function(a) {
            let c = b.useRef(a);
            return b.useEffect(() => {
                c.current = a
            }), b.useMemo(() => function() {
                for (var a, b = arguments.length, d = Array(b), e = 0; e < b; e++) d[e] = arguments[e];
                return null == (a = c.current) ? void 0 : a.call(c, ...d)
            }, [])
        }])
    }, 493430, a => {
        var b = a.i(643766),
            c = a.i(103649);
        a.s(["f", 0, function(a) {
            let {
                prop: d,
                defaultProp: e,
                onChange: f = () => {}
            } = a, [g, h] = function(a) {
                let {
                    defaultProp: d,
                    onChange: e
                } = a, f = b.useState(d), [g] = f, h = b.useRef(g), i = (0, c.f)(e);
                return b.useEffect(() => {
                    h.current !== g && (i(g), h.current = g)
                }, [g, h, i]), f
            }({
                defaultProp: e,
                onChange: f
            }), i = void 0 !== d, j = i ? d : g, k = (0, c.f)(f);
            return [j, b.useCallback(a => {
                if (i) {
                    let b = "function" == typeof a ? a(d) : a;
                    b !== d && k(b)
                } else h(a)
            }, [i, d, h, k])]
        }])
    }, 206350, a => {
        var b, c = a.i(643766),
            d = (null == (b = globalThis) ? void 0 : b.document) ? c.useLayoutEffect : () => {};
        a.s(["f", 0, d])
    }]);
})()

//# debugId=4c3edd78-f39f-a5dc-5c20-87d3a57c2e09
//# sourceMappingURL=120-v-mbb6c50.js.map