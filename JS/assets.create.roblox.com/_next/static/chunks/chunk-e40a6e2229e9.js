;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "8c83f187-aeff-7f07-51bb-aa5f3ea91a1a")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, (() => {
    "use strict";
    return [244556, (a, b, c) => {
        function d(a, b, c, d) {
            return !1
        }
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "getDomainLocale", {
            enumerable: !0,
            get: function() {
                return d
            }
        }), a.r(530917), ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 897523, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        });
        var d = {
            default: function() {
                return y
            },
            useLinkStatus: function() {
                return x
            }
        };
        for (var e in d) Object.defineProperty(c, e, {
            enumerable: !0,
            get: d[e]
        });
        let f = a.r(173376),
            g = a.r(785517),
            h = f._(a.r(643766)),
            i = a.r(746239),
            j = a.r(301345),
            k = a.r(426779),
            l = a.r(151055),
            m = a.r(688118),
            n = a.r(196387),
            o = a.r(126687),
            p = a.r(244556),
            q = a.r(999740),
            r = a.r(8928),
            s = new Set;

        function t(a, b, c, d) {
            if (!("u" < typeof window) && (0, j.isLocalURL)(b)) {
                if (!d.bypassPrefetchedCheck) {
                    let e = b + "%" + c + "%" + (void 0 !== d.locale ? d.locale : "locale" in a ? a.locale : void 0);
                    if (s.has(e)) return;
                    s.add(e)
                }
                a.prefetch(b, c, d).catch(a => {})
            }
        }

        function u(a) {
            return "string" == typeof a ? a : (0, k.formatUrl)(a)
        }
        let v = h.default.forwardRef(function(a, b) {
                let c, d, {
                    href: e,
                    as: f,
                    children: k,
                    prefetch: s = null,
                    passHref: v,
                    replace: w,
                    shallow: x,
                    scroll: y,
                    locale: z,
                    onClick: A,
                    onNavigate: B,
                    onMouseEnter: C,
                    onTouchStart: D,
                    legacyBehavior: E = !1,
                    transitionTypes: F,
                    ...G
                } = a;
                c = k, E && ("string" == typeof c || "number" == typeof c) && (c = (0, g.jsx)("a", {
                    children: c
                }));
                let H = h.default.useContext(n.RouterContext),
                    I = !1 !== s,
                    {
                        href: J,
                        as: K
                    } = h.default.useMemo(() => {
                        if (!H) {
                            let a = u(e);
                            return {
                                href: a,
                                as: f ? u(f) : a
                            }
                        }
                        let [a, b] = (0, i.resolveHref)(H, e, !0);
                        return {
                            href: a,
                            as: f ? (0, i.resolveHref)(H, f) : b || a
                        }
                    }, [H, e, f]),
                    L = h.default.useRef(J),
                    M = h.default.useRef(K);
                E && (d = h.default.Children.only(c));
                let N = E ? d && "object" == typeof d && d.ref : b,
                    [O, P, Q] = (0, o.useIntersection)({
                        rootMargin: "200px"
                    }),
                    R = h.default.useCallback(a => {
                        (M.current !== K || L.current !== J) && (Q(), M.current = K, L.current = J), O(a)
                    }, [K, J, Q, O]),
                    S = (0, r.useMergedRef)(R, N);
                h.default.useEffect(() => {
                    !H || P && I && t(H, J, K, {
                        bypassPrefetchedCheck: !1,
                        locale: z
                    })
                }, [K, J, P, z, I, null == H ? void 0 : H.locale, H]);
                let T = {
                    ref: S,
                    onClick(a) {
                        E || "function" != typeof A || A(a), E && d.props && "function" == typeof d.props.onClick && d.props.onClick(a), !H || a.defaultPrevented || function(a, b, c, d, e, f, g, h, i) {
                            let k, {
                                nodeName: l
                            } = a.currentTarget;
                            if (!("A" === l.toUpperCase() && ((k = a.currentTarget.getAttribute("target")) && "_self" !== k || a.metaKey || a.ctrlKey || a.shiftKey || a.altKey || a.nativeEvent && 2 === a.nativeEvent.which) || a.currentTarget.hasAttribute("download"))) {
                                if (!(0, j.isLocalURL)(c)) {
                                    e && (a.preventDefault(), location.replace(c));
                                    return
                                }
                                a.preventDefault(), (() => {
                                    if (i) {
                                        let a = !1;
                                        if (i({
                                                preventDefault: () => {
                                                    a = !0
                                                }
                                            }), a) return
                                    }
                                    let a = null == g || g;
                                    "beforePopState" in b ? b[e ? "replace" : "push"](c, d, {
                                        shallow: f,
                                        locale: h,
                                        scroll: a
                                    }) : b[e ? "replace" : "push"](d || c, {
                                        scroll: a
                                    })
                                })()
                            }
                        }(a, H, J, K, w, x, y, z, B)
                    },
                    onMouseEnter(a) {
                        E || "function" != typeof C || C(a), E && d.props && "function" == typeof d.props.onMouseEnter && d.props.onMouseEnter(a), H && t(H, J, K, {
                            locale: z,
                            priority: !0,
                            bypassPrefetchedCheck: !0
                        })
                    },
                    onTouchStart: function(a) {
                        E || "function" != typeof D || D(a), E && d.props && "function" == typeof d.props.onTouchStart && d.props.onTouchStart(a), H && t(H, J, K, {
                            locale: z,
                            priority: !0,
                            bypassPrefetchedCheck: !0
                        })
                    }
                };
                if ((0, l.isAbsoluteUrl)(K)) T.href = K;
                else if (!E || v || "a" === d.type && !("href" in d.props)) {
                    let a = void 0 !== z ? z : null == H ? void 0 : H.locale;
                    T.href = (null == H ? void 0 : H.isLocaleDomain) && (0, p.getDomainLocale)(K, a, null == H ? void 0 : H.locales, null == H ? void 0 : H.domainLocales) || (0, q.addBasePath)((0, m.addLocale)(K, a, null == H ? void 0 : H.defaultLocale))
                }
                return E ? h.default.cloneElement(d, T) : (0, g.jsx)("a", {
                    ...G,
                    ...T,
                    children: c
                })
            }),
            w = (0, h.createContext)({
                pending: !1
            }),
            x = () => (0, h.useContext)(w),
            y = v;
        ("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 126687, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "useIntersection", {
            enumerable: !0,
            get: function() {
                return i
            }
        });
        let d = a.r(643766),
            e = a.r(942307),
            f = "function" == typeof IntersectionObserver,
            g = new Map,
            h = [];

        function i(a) {
            let {
                rootRef: b,
                rootMargin: c,
                disabled: i
            } = a, j = i || !f, [k, l] = (0, d.useState)(!1), m = (0, d.useRef)(null), n = (0, d.useCallback)(a => {
                m.current = a
            }, []);
            return (0, d.useEffect)(() => {
                if (f) {
                    if (j || k) return;
                    let a = m.current;
                    if (a && a.tagName) return function(a, b, c) {
                        let {
                            id: d,
                            observer: e,
                            elements: f
                        } = function(a) {
                            let b, c = {
                                    root: a.root || null,
                                    margin: a.rootMargin || ""
                                },
                                d = h.find(a => a.root === c.root && a.margin === c.margin);
                            if (d && (b = g.get(d))) return b;
                            let e = new Map;
                            return b = {
                                id: c,
                                observer: new IntersectionObserver(a => {
                                    a.forEach(a => {
                                        let b = e.get(a.target),
                                            c = a.isIntersecting || a.intersectionRatio > 0;
                                        b && c && b(c)
                                    })
                                }, a),
                                elements: e
                            }, h.push(c), g.set(c, b), b
                        }(c);
                        return f.set(a, b), e.observe(a),
                            function() {
                                if (f.delete(a), e.unobserve(a), 0 === f.size) {
                                    e.disconnect(), g.delete(d);
                                    let a = h.findIndex(a => a.root === d.root && a.margin === d.margin);
                                    a > -1 && h.splice(a, 1)
                                }
                            }
                    }(a, a => a && l(a), {
                        root: null == b ? void 0 : b.current,
                        rootMargin: c
                    })
                } else if (!k) {
                    let a = (0, e.requestIdleCallback)(() => l(!0));
                    return () => (0, e.cancelIdleCallback)(a)
                }
            }, [j, c, b, k, m.current]), [n, k, (0, d.useCallback)(() => {
                l(!1)
            }, [])]
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 8928, (a, b, c) => {
        Object.defineProperty(c, "__esModule", {
            value: !0
        }), Object.defineProperty(c, "useMergedRef", {
            enumerable: !0,
            get: function() {
                return e
            }
        });
        let d = a.r(643766);

        function e(a, b) {
            let c = (0, d.useRef)(null),
                e = (0, d.useRef)(null);
            return (0, d.useCallback)(d => {
                if (null === d) {
                    let a = c.current;
                    a && (c.current = null, a());
                    let b = e.current;
                    b && (e.current = null, b())
                } else a && (c.current = f(a, d)), b && (e.current = f(b, d))
            }, [a, b])
        }

        function f(a, b) {
            if ("function" != typeof a) return a.current = b, () => {
                a.current = null
            };
            {
                let c = a(b);
                return "function" == typeof c ? c : () => a(null)
            }
        }("function" == typeof c.default || "object" == typeof c.default && null !== c.default) && void 0 === c.default.__esModule && (Object.defineProperty(c.default, "__esModule", {
            value: !0
        }), Object.assign(c.default, c), b.exports = c.default)
    }, 948538, a => {
        var b, c, d, e, f, g = a.i(179183),
            h = a.i(433659),
            i = a.i(643766),
            j = a.i(365434),
            k = a.i(677484),
            l = a.i(785517),
            m = a.i(49167),
            n = a.i(920310);
        a.i(386856), a.i(100489), a.i(475252);
        var o = a.i(611785),
            p = a.i(621083),
            q = a.i(908257),
            r = a.i(268953),
            s = {};
        Object.defineProperty(s, "__esModule", {
            value: !0
        });
        var t = s.default = void 0,
            u = function(a) {
                if (a && a.__esModule) return a;
                if (null === a || "object" != typeof a && "function" != typeof a) return {
                    default: a
                };
                var b = w(void 0);
                if (b && b.has(a)) return b.get(a);
                var c = {
                        __proto__: null
                    },
                    d = Object.defineProperty && Object.getOwnPropertyDescriptor;
                for (var e in a)
                    if ("default" !== e && Object.prototype.hasOwnProperty.call(a, e)) {
                        var f = d ? Object.getOwnPropertyDescriptor(a, e) : null;
                        f && (f.get || f.set) ? Object.defineProperty(c, e, f) : c[e] = a[e]
                    } return c.default = a, b && b.set(a, c), c
            }(i.default),
            v = j.f;

        function w(a) {
            if ("function" != typeof WeakMap) return null;
            var b = new WeakMap,
                c = new WeakMap;
            return (w = function(a) {
                return a ? c : b
            })(a)
        }
        t = s.default = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : null,
                b = u.useContext(v.ThemeContext);
            return b && 0 !== Object.keys(b).length ? b : a
        };
        var x = "bottom",
            y = "right",
            z = "left",
            A = "auto",
            B = ["top", x, y, z],
            C = "start",
            D = "viewport",
            E = "popper",
            F = B.reduce(function(a, b) {
                return a.concat([b + "-" + C, b + "-end"])
            }, []),
            G = [].concat(B, [A]).reduce(function(a, b) {
                return a.concat([b, b + "-" + C, b + "-end"])
            }, []),
            H = ["beforeRead", "read", "afterRead", "beforeMain", "main", "afterMain", "beforeWrite", "write", "afterWrite"];

        function I(a) {
            return a ? (a.nodeName || "").toLowerCase() : null
        }

        function J(a) {
            if (null == a) return window;
            if ("[object Window]" !== a.toString()) {
                var b = a.ownerDocument;
                return b && b.defaultView || window
            }
            return a
        }

        function K(a) {
            return a instanceof J(a).Element || a instanceof Element
        }

        function L(a) {
            return a instanceof J(a).HTMLElement || a instanceof HTMLElement
        }

        function M(a) {
            return "u" > typeof ShadowRoot && (a instanceof J(a).ShadowRoot || a instanceof ShadowRoot)
        }

        function N(a) {
            return a.split("-")[0]
        }
        var O = Math.max,
            P = Math.min,
            Q = Math.round;

        function R() {
            var a = navigator.userAgentData;
            return null != a && a.brands && Array.isArray(a.brands) ? a.brands.map(function(a) {
                return a.brand + "/" + a.version
            }).join(" ") : navigator.userAgent
        }

        function S() {
            return !/^((?!chrome|android).)*safari/i.test(R())
        }

        function T(a, b, c) {
            void 0 === b && (b = !1), void 0 === c && (c = !1);
            var d = a.getBoundingClientRect(),
                e = 1,
                f = 1;
            b && L(a) && (e = a.offsetWidth > 0 && Q(d.width) / a.offsetWidth || 1, f = a.offsetHeight > 0 && Q(d.height) / a.offsetHeight || 1);
            var g = (K(a) ? J(a) : window).visualViewport,
                h = !S() && c,
                i = (d.left + (h && g ? g.offsetLeft : 0)) / e,
                j = (d.top + (h && g ? g.offsetTop : 0)) / f,
                k = d.width / e,
                l = d.height / f;
            return {
                width: k,
                height: l,
                top: j,
                right: i + k,
                bottom: j + l,
                left: i,
                x: i,
                y: j
            }
        }

        function U(a) {
            var b = T(a),
                c = a.offsetWidth,
                d = a.offsetHeight;
            return 1 >= Math.abs(b.width - c) && (c = b.width), 1 >= Math.abs(b.height - d) && (d = b.height), {
                x: a.offsetLeft,
                y: a.offsetTop,
                width: c,
                height: d
            }
        }

        function V(a, b) {
            var c = b.getRootNode && b.getRootNode();
            if (a.contains(b)) return !0;
            if (c && M(c)) {
                var d = b;
                do {
                    if (d && a.isSameNode(d)) return !0;
                    d = d.parentNode || d.host
                } while (d)
            }
            return !1
        }

        function W(a) {
            return J(a).getComputedStyle(a)
        }

        function X(a) {
            return ((K(a) ? a.ownerDocument : a.document) || window.document).documentElement
        }

        function Y(a) {
            return "html" === I(a) ? a : a.assignedSlot || a.parentNode || (M(a) ? a.host : null) || X(a)
        }

        function Z(a) {
            return L(a) && "fixed" !== W(a).position ? a.offsetParent : null
        }

        function $(a) {
            for (var b = J(a), c = Z(a); c && ["table", "td", "th"].indexOf(I(c)) >= 0 && "static" === W(c).position;) c = Z(c);
            return c && ("html" === I(c) || "body" === I(c) && "static" === W(c).position) ? b : c || function(a) {
                var b = /firefox/i.test(R());
                if (/Trident/i.test(R()) && L(a) && "fixed" === W(a).position) return null;
                var c = Y(a);
                for (M(c) && (c = c.host); L(c) && 0 > ["html", "body"].indexOf(I(c));) {
                    var d = W(c);
                    if ("none" !== d.transform || "none" !== d.perspective || "paint" === d.contain || -1 !== ["transform", "perspective"].indexOf(d.willChange) || b && "filter" === d.willChange || b && d.filter && "none" !== d.filter) return c;
                    c = c.parentNode
                }
                return null
            }(a) || b
        }

        function _(a) {
            return ["top", "bottom"].indexOf(a) >= 0 ? "x" : "y"
        }

        function aa(a, b, c) {
            return O(a, P(b, c))
        }

        function ab(a) {
            return Object.assign({}, {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0
            }, a)
        }

        function ac(a, b) {
            return b.reduce(function(b, c) {
                return b[c] = a, b
            }, {})
        }

        function ad(a) {
            return a.split("-")[1]
        }
        var ae = {
            top: "auto",
            right: "auto",
            bottom: "auto",
            left: "auto"
        };

        function af(a) {
            var b, c = a.popper,
                d = a.popperRect,
                e = a.placement,
                f = a.variation,
                g = a.offsets,
                h = a.position,
                i = a.gpuAcceleration,
                j = a.adaptive,
                k = a.roundOffsets,
                l = a.isFixed,
                m = g.x,
                n = void 0 === m ? 0 : m,
                o = g.y,
                p = void 0 === o ? 0 : o,
                q = "function" == typeof k ? k({
                    x: n,
                    y: p
                }) : {
                    x: n,
                    y: p
                };
            n = q.x, p = q.y;
            var r = g.hasOwnProperty("x"),
                s = g.hasOwnProperty("y"),
                t = z,
                u = "top",
                v = window;
            if (j) {
                var w = $(c),
                    A = "clientHeight",
                    B = "clientWidth";
                w === J(c) && "static" !== W(w = X(c)).position && "absolute" === h && (A = "scrollHeight", B = "scrollWidth"), ("top" === e || (e === z || e === y) && "end" === f) && (u = x, p -= (l && w === v && v.visualViewport ? v.visualViewport.height : w[A]) - d.height, p *= i ? 1 : -1), (e === z || ("top" === e || e === x) && "end" === f) && (t = y, n -= (l && w === v && v.visualViewport ? v.visualViewport.width : w[B]) - d.width, n *= i ? 1 : -1)
            }
            var C, D, E, F, G, H, I = Object.assign({
                    position: h
                }, j && ae),
                K = !0 === k ? (C = {
                    x: n,
                    y: p
                }, D = J(c), E = C.x, F = C.y, {
                    x: Q(E * (G = D.devicePixelRatio || 1)) / G || 0,
                    y: Q(F * G) / G || 0
                }) : {
                    x: n,
                    y: p
                };
            return n = K.x, p = K.y, i ? Object.assign({}, I, ((H = {})[u] = s ? "0" : "", H[t] = r ? "0" : "", H.transform = 1 >= (v.devicePixelRatio || 1) ? "translate(" + n + "px, " + p + "px)" : "translate3d(" + n + "px, " + p + "px, 0)", H)) : Object.assign({}, I, ((b = {})[u] = s ? p + "px" : "", b[t] = r ? n + "px" : "", b.transform = "", b))
        }
        var ag = {
                passive: !0
            },
            ah = {
                left: "right",
                right: "left",
                bottom: "top",
                top: "bottom"
            };

        function ai(a) {
            return a.replace(/left|right|bottom|top/g, function(a) {
                return ah[a]
            })
        }
        var aj = {
            start: "end",
            end: "start"
        };

        function ak(a) {
            return a.replace(/start|end/g, function(a) {
                return aj[a]
            })
        }

        function al(a) {
            var b = J(a);
            return {
                scrollLeft: b.pageXOffset,
                scrollTop: b.pageYOffset
            }
        }

        function am(a) {
            return T(X(a)).left + al(a).scrollLeft
        }

        function an(a) {
            var b = W(a),
                c = b.overflow,
                d = b.overflowX,
                e = b.overflowY;
            return /auto|scroll|overlay|hidden/.test(c + e + d)
        }

        function ao(a, b) {
            void 0 === b && (b = []);
            var c, d = function a(b) {
                    return ["html", "body", "#document"].indexOf(I(b)) >= 0 ? b.ownerDocument.body : L(b) && an(b) ? b : a(Y(b))
                }(a),
                e = d === (null == (c = a.ownerDocument) ? void 0 : c.body),
                f = J(d),
                g = e ? [f].concat(f.visualViewport || [], an(d) ? d : []) : d,
                h = b.concat(g);
            return e ? h : h.concat(ao(Y(g)))
        }

        function ap(a) {
            return Object.assign({}, a, {
                left: a.x,
                top: a.y,
                right: a.x + a.width,
                bottom: a.y + a.height
            })
        }

        function aq(a, b, c) {
            var d, e, f, g, h, i, j, k, l, m;
            return b === D ? ap(function(a, b) {
                var c = J(a),
                    d = X(a),
                    e = c.visualViewport,
                    f = d.clientWidth,
                    g = d.clientHeight,
                    h = 0,
                    i = 0;
                if (e) {
                    f = e.width, g = e.height;
                    var j = S();
                    (j || !j && "fixed" === b) && (h = e.offsetLeft, i = e.offsetTop)
                }
                return {
                    width: f,
                    height: g,
                    x: h + am(a),
                    y: i
                }
            }(a, c)) : K(b) ? ((d = T(b, !1, "fixed" === c)).top = d.top + b.clientTop, d.left = d.left + b.clientLeft, d.bottom = d.top + b.clientHeight, d.right = d.left + b.clientWidth, d.width = b.clientWidth, d.height = b.clientHeight, d.x = d.left, d.y = d.top, d) : ap((e = X(a), g = X(e), h = al(e), i = null == (f = e.ownerDocument) ? void 0 : f.body, j = O(g.scrollWidth, g.clientWidth, i ? i.scrollWidth : 0, i ? i.clientWidth : 0), k = O(g.scrollHeight, g.clientHeight, i ? i.scrollHeight : 0, i ? i.clientHeight : 0), l = -h.scrollLeft + am(e), m = -h.scrollTop, "rtl" === W(i || g).direction && (l += O(g.clientWidth, i ? i.clientWidth : 0) - j), {
                width: j,
                height: k,
                x: l,
                y: m
            }))
        }

        function ar(a) {
            var b, c = a.reference,
                d = a.element,
                e = a.placement,
                f = e ? N(e) : null,
                g = e ? ad(e) : null,
                h = c.x + c.width / 2 - d.width / 2,
                i = c.y + c.height / 2 - d.height / 2;
            switch (f) {
                case "top":
                    b = {
                        x: h,
                        y: c.y - d.height
                    };
                    break;
                case x:
                    b = {
                        x: h,
                        y: c.y + c.height
                    };
                    break;
                case y:
                    b = {
                        x: c.x + c.width,
                        y: i
                    };
                    break;
                case z:
                    b = {
                        x: c.x - d.width,
                        y: i
                    };
                    break;
                default:
                    b = {
                        x: c.x,
                        y: c.y
                    }
            }
            var j = f ? _(f) : null;
            if (null != j) {
                var k = "y" === j ? "height" : "width";
                switch (g) {
                    case C:
                        b[j] = b[j] - (c[k] / 2 - d[k] / 2);
                        break;
                    case "end":
                        b[j] = b[j] + (c[k] / 2 - d[k] / 2)
                }
            }
            return b
        }

        function as(a, b) {
            void 0 === b && (b = {});
            var c, d, e, f, g, h, i, j, k = b,
                l = k.placement,
                m = void 0 === l ? a.placement : l,
                n = k.strategy,
                o = void 0 === n ? a.strategy : n,
                p = k.boundary,
                q = k.rootBoundary,
                r = k.elementContext,
                s = void 0 === r ? E : r,
                t = k.altBoundary,
                u = k.padding,
                v = void 0 === u ? 0 : u,
                w = ab("number" != typeof v ? v : ac(v, B)),
                z = a.rects.popper,
                A = a.elements[void 0 !== t && t ? s === E ? "reference" : E : s],
                C = (c = K(A) ? A : A.contextElement || X(a.elements.popper), d = void 0 === p ? "clippingParents" : p, e = void 0 === q ? D : q, i = (h = [].concat("clippingParents" === d ? (f = ao(Y(c)), K(g = ["absolute", "fixed"].indexOf(W(c).position) >= 0 && L(c) ? $(c) : c) ? f.filter(function(a) {
                    return K(a) && V(a, g) && "body" !== I(a)
                }) : []) : [].concat(d), [e]))[0], (j = h.reduce(function(a, b) {
                    var d = aq(c, b, o);
                    return a.top = O(d.top, a.top), a.right = P(d.right, a.right), a.bottom = P(d.bottom, a.bottom), a.left = O(d.left, a.left), a
                }, aq(c, i, o))).width = j.right - j.left, j.height = j.bottom - j.top, j.x = j.left, j.y = j.top, j),
                F = T(a.elements.reference),
                G = ar({
                    reference: F,
                    element: z,
                    strategy: "absolute",
                    placement: m
                }),
                H = ap(Object.assign({}, z, G)),
                J = s === E ? H : F,
                M = {
                    top: C.top - J.top + w.top,
                    bottom: J.bottom - C.bottom + w.bottom,
                    left: C.left - J.left + w.left,
                    right: J.right - C.right + w.right
                },
                N = a.modifiersData.offset;
            if (s === E && N) {
                var Q = N[m];
                Object.keys(M).forEach(function(a) {
                    var b = [y, x].indexOf(a) >= 0 ? 1 : -1,
                        c = ["top", x].indexOf(a) >= 0 ? "y" : "x";
                    M[a] += Q[c] * b
                })
            }
            return M
        }

        function at(a, b, c) {
            return void 0 === c && (c = {
                x: 0,
                y: 0
            }), {
                top: a.top - b.height - c.y,
                right: a.right - b.width + c.x,
                bottom: a.bottom - b.height + c.y,
                left: a.left - b.width - c.x
            }
        }

        function au(a) {
            return ["top", y, x, z].some(function(b) {
                return a[b] >= 0
            })
        }
        var av = {
            placement: "bottom",
            modifiers: [],
            strategy: "absolute"
        };

        function aw() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return !b.some(function(a) {
                return !(a && "function" == typeof a.getBoundingClientRect)
            })
        }
        var ax = (d = void 0 === (c = (b = {
            defaultModifiers: [{
                name: "eventListeners",
                enabled: !0,
                phase: "write",
                fn: function() {},
                effect: function(a) {
                    var b = a.state,
                        c = a.instance,
                        d = a.options,
                        e = d.scroll,
                        f = void 0 === e || e,
                        g = d.resize,
                        h = void 0 === g || g,
                        i = J(b.elements.popper),
                        j = [].concat(b.scrollParents.reference, b.scrollParents.popper);
                    return f && j.forEach(function(a) {
                            a.addEventListener("scroll", c.update, ag)
                        }), h && i.addEventListener("resize", c.update, ag),
                        function() {
                            f && j.forEach(function(a) {
                                a.removeEventListener("scroll", c.update, ag)
                            }), h && i.removeEventListener("resize", c.update, ag)
                        }
                },
                data: {}
            }, {
                name: "popperOffsets",
                enabled: !0,
                phase: "read",
                fn: function(a) {
                    var b = a.state,
                        c = a.name;
                    b.modifiersData[c] = ar({
                        reference: b.rects.reference,
                        element: b.rects.popper,
                        strategy: "absolute",
                        placement: b.placement
                    })
                },
                data: {}
            }, {
                name: "computeStyles",
                enabled: !0,
                phase: "beforeWrite",
                fn: function(a) {
                    var b = a.state,
                        c = a.options,
                        d = c.gpuAcceleration,
                        e = c.adaptive,
                        f = c.roundOffsets,
                        g = void 0 === f || f,
                        h = {
                            placement: N(b.placement),
                            variation: ad(b.placement),
                            popper: b.elements.popper,
                            popperRect: b.rects.popper,
                            gpuAcceleration: void 0 === d || d,
                            isFixed: "fixed" === b.options.strategy
                        };
                    null != b.modifiersData.popperOffsets && (b.styles.popper = Object.assign({}, b.styles.popper, af(Object.assign({}, h, {
                        offsets: b.modifiersData.popperOffsets,
                        position: b.options.strategy,
                        adaptive: void 0 === e || e,
                        roundOffsets: g
                    })))), null != b.modifiersData.arrow && (b.styles.arrow = Object.assign({}, b.styles.arrow, af(Object.assign({}, h, {
                        offsets: b.modifiersData.arrow,
                        position: "absolute",
                        adaptive: !1,
                        roundOffsets: g
                    })))), b.attributes.popper = Object.assign({}, b.attributes.popper, {
                        "data-popper-placement": b.placement
                    })
                },
                data: {}
            }, {
                name: "applyStyles",
                enabled: !0,
                phase: "write",
                fn: function(a) {
                    var b = a.state;
                    Object.keys(b.elements).forEach(function(a) {
                        var c = b.styles[a] || {},
                            d = b.attributes[a] || {},
                            e = b.elements[a];
                        L(e) && I(e) && (Object.assign(e.style, c), Object.keys(d).forEach(function(a) {
                            var b = d[a];
                            !1 === b ? e.removeAttribute(a) : e.setAttribute(a, !0 === b ? "" : b)
                        }))
                    })
                },
                effect: function(a) {
                    var b = a.state,
                        c = {
                            popper: {
                                position: b.options.strategy,
                                left: "0",
                                top: "0",
                                margin: "0"
                            },
                            arrow: {
                                position: "absolute"
                            },
                            reference: {}
                        };
                    return Object.assign(b.elements.popper.style, c.popper), b.styles = c, b.elements.arrow && Object.assign(b.elements.arrow.style, c.arrow),
                        function() {
                            Object.keys(b.elements).forEach(function(a) {
                                var d = b.elements[a],
                                    e = b.attributes[a] || {},
                                    f = Object.keys(b.styles.hasOwnProperty(a) ? b.styles[a] : c[a]).reduce(function(a, b) {
                                        return a[b] = "", a
                                    }, {});
                                L(d) && I(d) && (Object.assign(d.style, f), Object.keys(e).forEach(function(a) {
                                    d.removeAttribute(a)
                                }))
                            })
                        }
                },
                requires: ["computeStyles"]
            }, {
                name: "offset",
                enabled: !0,
                phase: "main",
                requires: ["popperOffsets"],
                fn: function(a) {
                    var b = a.state,
                        c = a.options,
                        d = a.name,
                        e = c.offset,
                        f = void 0 === e ? [0, 0] : e,
                        g = G.reduce(function(a, c) {
                            var d, e, g, h, i, j;
                            return a[c] = (d = b.rects, g = [z, "top"].indexOf(e = N(c)) >= 0 ? -1 : 1, i = (h = "function" == typeof f ? f(Object.assign({}, d, {
                                placement: c
                            })) : f)[0], j = h[1], i = i || 0, j = (j || 0) * g, [z, y].indexOf(e) >= 0 ? {
                                x: j,
                                y: i
                            } : {
                                x: i,
                                y: j
                            }), a
                        }, {}),
                        h = g[b.placement],
                        i = h.x,
                        j = h.y;
                    null != b.modifiersData.popperOffsets && (b.modifiersData.popperOffsets.x += i, b.modifiersData.popperOffsets.y += j), b.modifiersData[d] = g
                }
            }, {
                name: "flip",
                enabled: !0,
                phase: "main",
                fn: function(a) {
                    var b = a.state,
                        c = a.options,
                        d = a.name;
                    if (!b.modifiersData[d]._skip) {
                        for (var e = c.mainAxis, f = void 0 === e || e, g = c.altAxis, h = void 0 === g || g, i = c.fallbackPlacements, j = c.padding, k = c.boundary, l = c.rootBoundary, m = c.altBoundary, n = c.flipVariations, o = void 0 === n || n, p = c.allowedAutoPlacements, q = b.options.placement, r = N(q), s = i || (r !== q && o ? function(a) {
                                if (N(a) === A) return [];
                                var b = ai(a);
                                return [ak(a), b, ak(b)]
                            }(q) : [ai(q)]), t = [q].concat(s).reduce(function(a, c) {
                                var d, e, f, g, h, i, m, n, q, r, s, t;
                                return a.concat(N(c) === A ? (e = (d = {
                                    placement: c,
                                    boundary: k,
                                    rootBoundary: l,
                                    padding: j,
                                    flipVariations: o,
                                    allowedAutoPlacements: p
                                }).placement, f = d.boundary, g = d.rootBoundary, h = d.padding, i = d.flipVariations, n = void 0 === (m = d.allowedAutoPlacements) ? G : m, 0 === (s = (r = (q = ad(e)) ? i ? F : F.filter(function(a) {
                                    return ad(a) === q
                                }) : B).filter(function(a) {
                                    return n.indexOf(a) >= 0
                                })).length && (s = r), Object.keys(t = s.reduce(function(a, c) {
                                    return a[c] = as(b, {
                                        placement: c,
                                        boundary: f,
                                        rootBoundary: g,
                                        padding: h
                                    })[N(c)], a
                                }, {})).sort(function(a, b) {
                                    return t[a] - t[b]
                                })) : c)
                            }, []), u = b.rects.reference, v = b.rects.popper, w = new Map, D = !0, E = t[0], H = 0; H < t.length; H++) {
                            var I = t[H],
                                J = N(I),
                                K = ad(I) === C,
                                L = ["top", x].indexOf(J) >= 0,
                                M = L ? "width" : "height",
                                O = as(b, {
                                    placement: I,
                                    boundary: k,
                                    rootBoundary: l,
                                    altBoundary: m,
                                    padding: j
                                }),
                                P = L ? K ? y : z : K ? x : "top";
                            u[M] > v[M] && (P = ai(P));
                            var Q = ai(P),
                                R = [];
                            if (f && R.push(O[J] <= 0), h && R.push(O[P] <= 0, O[Q] <= 0), R.every(function(a) {
                                    return a
                                })) {
                                E = I, D = !1;
                                break
                            }
                            w.set(I, R)
                        }
                        if (D)
                            for (var S = function(a) {
                                    var b = t.find(function(b) {
                                        var c = w.get(b);
                                        if (c) return c.slice(0, a).every(function(a) {
                                            return a
                                        })
                                    });
                                    if (b) return E = b, "break"
                                }, T = o ? 3 : 1; T > 0 && "break" !== S(T); T--);
                        b.placement !== E && (b.modifiersData[d]._skip = !0, b.placement = E, b.reset = !0)
                    }
                },
                requiresIfExists: ["offset"],
                data: {
                    _skip: !1
                }
            }, {
                name: "preventOverflow",
                enabled: !0,
                phase: "main",
                fn: function(a) {
                    var b = a.state,
                        c = a.options,
                        d = a.name,
                        e = c.mainAxis,
                        f = c.altAxis,
                        g = c.boundary,
                        h = c.rootBoundary,
                        i = c.altBoundary,
                        j = c.padding,
                        k = c.tether,
                        l = void 0 === k || k,
                        m = c.tetherOffset,
                        n = void 0 === m ? 0 : m,
                        o = as(b, {
                            boundary: g,
                            rootBoundary: h,
                            padding: j,
                            altBoundary: i
                        }),
                        p = N(b.placement),
                        q = ad(b.placement),
                        r = !q,
                        s = _(p),
                        t = "x" === s ? "y" : "x",
                        u = b.modifiersData.popperOffsets,
                        v = b.rects.reference,
                        w = b.rects.popper,
                        A = "function" == typeof n ? n(Object.assign({}, b.rects, {
                            placement: b.placement
                        })) : n,
                        B = "number" == typeof A ? {
                            mainAxis: A,
                            altAxis: A
                        } : Object.assign({
                            mainAxis: 0,
                            altAxis: 0
                        }, A),
                        D = b.modifiersData.offset ? b.modifiersData.offset[b.placement] : null,
                        E = {
                            x: 0,
                            y: 0
                        };
                    if (u) {
                        if (void 0 === e || e) {
                            var F, G = "y" === s ? "top" : z,
                                H = "y" === s ? x : y,
                                I = "y" === s ? "height" : "width",
                                J = u[s],
                                K = J + o[G],
                                L = J - o[H],
                                M = l ? -w[I] / 2 : 0,
                                Q = q === C ? v[I] : w[I],
                                R = q === C ? -w[I] : -v[I],
                                S = b.elements.arrow,
                                T = l && S ? U(S) : {
                                    width: 0,
                                    height: 0
                                },
                                V = b.modifiersData["arrow#persistent"] ? b.modifiersData["arrow#persistent"].padding : {
                                    top: 0,
                                    right: 0,
                                    bottom: 0,
                                    left: 0
                                },
                                W = V[G],
                                X = V[H],
                                Y = aa(0, v[I], T[I]),
                                Z = r ? v[I] / 2 - M - Y - W - B.mainAxis : Q - Y - W - B.mainAxis,
                                ab = r ? -v[I] / 2 + M + Y + X + B.mainAxis : R + Y + X + B.mainAxis,
                                ac = b.elements.arrow && $(b.elements.arrow),
                                ae = ac ? "y" === s ? ac.clientTop || 0 : ac.clientLeft || 0 : 0,
                                af = null != (F = null == D ? void 0 : D[s]) ? F : 0,
                                ag = aa(l ? P(K, J + Z - af - ae) : K, J, l ? O(L, J + ab - af) : L);
                            u[s] = ag, E[s] = ag - J
                        }
                        if (void 0 !== f && f) {
                            var ah, ai, aj = "x" === s ? "top" : z,
                                ak = "x" === s ? x : y,
                                al = u[t],
                                am = "y" === t ? "height" : "width",
                                an = al + o[aj],
                                ao = al - o[ak],
                                ap = -1 !== ["top", z].indexOf(p),
                                aq = null != (ai = null == D ? void 0 : D[t]) ? ai : 0,
                                ar = ap ? an : al - v[am] - w[am] - aq + B.altAxis,
                                at = ap ? al + v[am] + w[am] - aq - B.altAxis : ao,
                                au = l && ap ? (ah = aa(ar, al, at)) > at ? at : ah : aa(l ? ar : an, al, l ? at : ao);
                            u[t] = au, E[t] = au - al
                        }
                        b.modifiersData[d] = E
                    }
                },
                requiresIfExists: ["offset"]
            }, {
                name: "arrow",
                enabled: !0,
                phase: "main",
                fn: function(a) {
                    var b, c = a.state,
                        d = a.name,
                        e = a.options,
                        f = c.elements.arrow,
                        g = c.modifiersData.popperOffsets,
                        h = N(c.placement),
                        i = _(h),
                        j = [z, y].indexOf(h) >= 0 ? "height" : "width";
                    if (f && g) {
                        var k, l = (k = e.padding, ab("number" != typeof(k = "function" == typeof k ? k(Object.assign({}, c.rects, {
                                placement: c.placement
                            })) : k) ? k : ac(k, B))),
                            m = U(f),
                            n = "y" === i ? "top" : z,
                            o = "y" === i ? x : y,
                            p = c.rects.reference[j] + c.rects.reference[i] - g[i] - c.rects.popper[j],
                            q = g[i] - c.rects.reference[i],
                            r = $(f),
                            s = r ? "y" === i ? r.clientHeight || 0 : r.clientWidth || 0 : 0,
                            t = l[n],
                            u = s - m[j] - l[o],
                            v = s / 2 - m[j] / 2 + (p / 2 - q / 2),
                            w = aa(t, v, u);
                        c.modifiersData[d] = ((b = {})[i] = w, b.centerOffset = w - v, b)
                    }
                },
                effect: function(a) {
                    var b = a.state,
                        c = a.options.element,
                        d = void 0 === c ? "[data-popper-arrow]" : c;
                    null != d && ("string" != typeof d || (d = b.elements.popper.querySelector(d))) && V(b.elements.popper, d) && (b.elements.arrow = d)
                },
                requires: ["popperOffsets"],
                requiresIfExists: ["preventOverflow"]
            }, {
                name: "hide",
                enabled: !0,
                phase: "main",
                requiresIfExists: ["preventOverflow"],
                fn: function(a) {
                    var b = a.state,
                        c = a.name,
                        d = b.rects.reference,
                        e = b.rects.popper,
                        f = b.modifiersData.preventOverflow,
                        g = as(b, {
                            elementContext: "reference"
                        }),
                        h = as(b, {
                            altBoundary: !0
                        }),
                        i = at(g, d),
                        j = at(h, e, f),
                        k = au(i),
                        l = au(j);
                    b.modifiersData[c] = {
                        referenceClippingOffsets: i,
                        popperEscapeOffsets: j,
                        isReferenceHidden: k,
                        hasPopperEscaped: l
                    }, b.attributes.popper = Object.assign({}, b.attributes.popper, {
                        "data-popper-reference-hidden": k,
                        "data-popper-escaped": l
                    })
                }
            }]
        }).defaultModifiers) ? [] : c, f = void 0 === (e = b.defaultOptions) ? av : e, function(a, b, c) {
            void 0 === c && (c = f);
            var e, g, h = {
                    placement: "bottom",
                    orderedModifiers: [],
                    options: Object.assign({}, av, f),
                    modifiersData: {},
                    elements: {
                        reference: a,
                        popper: b
                    },
                    attributes: {},
                    styles: {}
                },
                i = [],
                j = !1,
                k = {
                    state: h,
                    setOptions: function(c) {
                        var e = "function" == typeof c ? c(h.options) : c;
                        l(), h.options = Object.assign({}, f, h.options, e), h.scrollParents = {
                            reference: K(a) ? ao(a) : a.contextElement ? ao(a.contextElement) : [],
                            popper: ao(b)
                        };
                        var g, j, m, n, o, p, q = (g = Object.keys(p = [].concat(d, h.options.modifiers).reduce(function(a, b) {
                            var c = a[b.name];
                            return a[b.name] = c ? Object.assign({}, c, b, {
                                options: Object.assign({}, c.options, b.options),
                                data: Object.assign({}, c.data, b.data)
                            }) : b, a
                        }, {})).map(function(a) {
                            return p[a]
                        }), j = new Map, m = new Set, n = [], g.forEach(function(a) {
                            j.set(a.name, a)
                        }), g.forEach(function(a) {
                            m.has(a.name) || function a(b) {
                                m.add(b.name), [].concat(b.requires || [], b.requiresIfExists || []).forEach(function(b) {
                                    if (!m.has(b)) {
                                        var c = j.get(b);
                                        c && a(c)
                                    }
                                }), n.push(b)
                            }(a)
                        }), o = n, H.reduce(function(a, b) {
                            return a.concat(o.filter(function(a) {
                                return a.phase === b
                            }))
                        }, []));
                        return h.orderedModifiers = q.filter(function(a) {
                            return a.enabled
                        }), h.orderedModifiers.forEach(function(a) {
                            var b = a.name,
                                c = a.options,
                                d = a.effect;
                            if ("function" == typeof d) {
                                var e = d({
                                    state: h,
                                    name: b,
                                    instance: k,
                                    options: void 0 === c ? {} : c
                                });
                                i.push(e || function() {})
                            }
                        }), k.update()
                    },
                    forceUpdate: function() {
                        if (!j) {
                            var a = h.elements,
                                b = a.reference,
                                c = a.popper;
                            if (aw(b, c)) {
                                h.rects = {
                                    reference: (d = $(c), e = "fixed" === h.options.strategy, l = L(d), m = L(d) && (g = Q((f = d.getBoundingClientRect()).width) / d.offsetWidth || 1, i = Q(f.height) / d.offsetHeight || 1, 1 !== g || 1 !== i), n = X(d), o = T(b, m, e), p = {
                                        scrollLeft: 0,
                                        scrollTop: 0
                                    }, q = {
                                        x: 0,
                                        y: 0
                                    }, (l || !l && !e) && (("body" !== I(d) || an(n)) && (p = d !== J(d) && L(d) ? {
                                        scrollLeft: d.scrollLeft,
                                        scrollTop: d.scrollTop
                                    } : al(d)), L(d) ? ((q = T(d, !0)).x += d.clientLeft, q.y += d.clientTop) : n && (q.x = am(n))), {
                                        x: o.left + p.scrollLeft - q.x,
                                        y: o.top + p.scrollTop - q.y,
                                        width: o.width,
                                        height: o.height
                                    }),
                                    popper: U(c)
                                }, h.reset = !1, h.placement = h.options.placement, h.orderedModifiers.forEach(function(a) {
                                    return h.modifiersData[a.name] = Object.assign({}, a.data)
                                });
                                for (var d, e, f, g, i, l, m, n, o, p, q, r = 0; r < h.orderedModifiers.length; r++)
                                    if (!0 !== h.reset) {
                                        var s = h.orderedModifiers[r],
                                            t = s.fn,
                                            u = s.options,
                                            v = void 0 === u ? {} : u,
                                            w = s.name;
                                        "function" == typeof t && (h = t({
                                            state: h,
                                            options: v,
                                            name: w,
                                            instance: k
                                        }) || h)
                                    } else h.reset = !1, r = -1
                            }
                        }
                    },
                    update: (e = function() {
                        return new Promise(function(a) {
                            k.forceUpdate(), a(h)
                        })
                    }, function() {
                        return g || (g = new Promise(function(a) {
                            Promise.resolve().then(function() {
                                g = void 0, a(e())
                            })
                        })), g
                    }),
                    destroy: function() {
                        l(), j = !0
                    }
                };
            if (!aw(a, b)) return k;

            function l() {
                i.forEach(function(a) {
                    return a()
                }), i = []
            }
            return k.setOptions(c).then(function(a) {
                !j && c.onFirstUpdate && c.onFirstUpdate(a)
            }), k
        });

        function ay(a) {
            return (0, h.g)("MuiPopper", a)
        }(0, k.g)("MuiPopper", ["root"]);
        let az = ["anchorEl", "children", "direction", "disablePortal", "modifiers", "open", "placement", "popperOptions", "popperRef", "slotProps", "slots", "TransitionProps", "ownerState"],
            aA = ["anchorEl", "children", "container", "direction", "disablePortal", "keepMounted", "modifiers", "open", "placement", "popperOptions", "popperRef", "style", "transition", "slotProps", "slots"];

        function aB(a) {
            return "function" == typeof a ? a() : a
        }
        let aC = {},
            aD = i.forwardRef(function(a, b) {
                var c;
                let {
                    anchorEl: d,
                    children: e,
                    direction: f,
                    disablePortal: k,
                    modifiers: m,
                    open: n,
                    placement: r,
                    popperOptions: s,
                    popperRef: t,
                    slotProps: u = {},
                    slots: v = {},
                    TransitionProps: w
                } = a, x = (0, h._)(a, az), y = i.useRef(null), z = (0, o.u)(y, b), A = i.useRef(null), B = (0, o.u)(A, t), C = i.useRef(B);
                (0, p.u)(() => {
                    C.current = B
                }, [B]), i.useImperativeHandle(t, () => A.current, []);
                let D = function(a, b) {
                        if ("ltr" === b) return a;
                        switch (a) {
                            case "bottom-end":
                                return "bottom-start";
                            case "bottom-start":
                                return "bottom-end";
                            case "top-end":
                                return "top-start";
                            case "top-start":
                                return "top-end";
                            default:
                                return a
                        }
                    }(r, f),
                    [E, F] = i.useState(D),
                    [G, H] = i.useState(aB(d));
                i.useEffect(() => {
                    A.current && A.current.forceUpdate()
                }), i.useEffect(() => {
                    d && H(aB(d))
                }, [d]), (0, p.u)(() => {
                    if (!G || !n) return;
                    let a = [{
                        name: "preventOverflow",
                        options: {
                            altBoundary: k
                        }
                    }, {
                        name: "flip",
                        options: {
                            altBoundary: k
                        }
                    }, {
                        name: "onUpdate",
                        enabled: !0,
                        phase: "afterWrite",
                        fn: a => {
                            let {
                                state: b
                            } = a;
                            F(b.placement)
                        }
                    }];
                    null != m && (a = a.concat(m)), s && null != s.modifiers && (a = a.concat(s.modifiers));
                    let b = ax(G, y.current, (0, g._)({
                        placement: D
                    }, s, {
                        modifiers: a
                    }));
                    return C.current(b), () => {
                        b.destroy(), C.current(null)
                    }
                }, [G, k, m, n, s, D]);
                let I = {
                    placement: E
                };
                null !== w && (I.TransitionProps = w);
                let J = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, j.a)({
                            root: ["root"]
                        }, ay, b)
                    })(a),
                    K = null != (c = v.root) ? c : "div",
                    L = (0, q.u)({
                        elementType: K,
                        externalSlotProps: u.root,
                        externalForwardedProps: x,
                        additionalProps: {
                            role: "tooltip",
                            ref: z
                        },
                        ownerState: a,
                        className: J.root
                    });
                return (0, l.jsx)(K, (0, g._)({}, L, {
                    children: "function" == typeof e ? e(I) : e
                }))
            }),
            aE = i.forwardRef(function(a, b) {
                let c, {
                        anchorEl: d,
                        children: e,
                        container: f,
                        direction: j = "ltr",
                        disablePortal: k = !1,
                        keepMounted: o = !1,
                        modifiers: p,
                        open: q,
                        placement: r = "bottom",
                        popperOptions: s = aC,
                        popperRef: t,
                        style: u,
                        transition: v = !1,
                        slotProps: w = {},
                        slots: x = {}
                    } = a,
                    y = (0, h._)(a, aA),
                    [z, A] = i.useState(!0);
                if (!o && !q && (!v || z)) return null;
                if (f) c = f;
                else if (d) {
                    let a = aB(d);
                    c = a && void 0 !== a.nodeType ? (0, m.o)(a).body : (0, m.o)(null).body
                }
                let B = v ? {
                    in: q,
                    onEnter: () => {
                        A(!1)
                    },
                    onExited: () => {
                        A(!0)
                    }
                } : void 0;
                return (0, l.jsx)(n.P, {
                    disablePortal: k,
                    container: c,
                    children: (0, l.jsx)(aD, (0, g._)({
                        anchorEl: d,
                        direction: j,
                        disablePortal: k,
                        modifiers: p,
                        ref: b,
                        open: v ? !z : q,
                        placement: r,
                        popperOptions: s,
                        popperRef: t,
                        slotProps: w,
                        slots: x
                    }, y, {
                        style: (0, g._)({
                            position: "fixed",
                            top: 0,
                            left: 0,
                            display: q || !o || v && !z ? void 0 : "none"
                        }, u),
                        TransitionProps: B,
                        children: e
                    }))
                })
            }),
            aF = ["anchorEl", "component", "components", "componentsProps", "container", "disablePortal", "keepMounted", "modifiers", "open", "placement", "popperOptions", "popperRef", "transition", "slots", "slotProps"],
            aG = (0, j.s)(aE, {
                name: "MuiPopper",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({}),
            aH = i.forwardRef(function(a, b) {
                var c;
                let d = t(),
                    e = (0, r.u)({
                        props: a,
                        name: "MuiPopper"
                    }),
                    {
                        anchorEl: f,
                        component: i,
                        components: j,
                        componentsProps: k,
                        container: m,
                        disablePortal: n,
                        keepMounted: o,
                        modifiers: p,
                        open: q,
                        placement: s,
                        popperOptions: u,
                        popperRef: v,
                        transition: w,
                        slots: x,
                        slotProps: y
                    } = e,
                    z = (0, h._)(e, aF),
                    A = null != (c = null == x ? void 0 : x.root) ? c : null == j ? void 0 : j.Root,
                    B = (0, g._)({
                        anchorEl: f,
                        container: m,
                        disablePortal: n,
                        keepMounted: o,
                        modifiers: p,
                        open: q,
                        placement: s,
                        popperOptions: u,
                        popperRef: v,
                        transition: w
                    }, z);
                return (0, l.jsx)(aG, (0, g._)({
                    as: i,
                    direction: null == d ? void 0 : d.direction,
                    slots: {
                        root: A
                    },
                    slotProps: null != y ? y : k
                }, B, {
                    ref: b
                }))
            });
        a.s(["M", 0, aH])
    }, 779767, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(433659),
            g = a.i(179183),
            h = a.i(365434),
            i = a.i(415014),
            j = a.i(677484),
            k = a.i(785517),
            l = a.i(948538),
            m = a.i(268953),
            n = a.i(657698),
            o = a.i(535545),
            p = a.i(546538),
            q = a.i(144796),
            r = a.i(370961),
            s = a.i(929960),
            t = a.i(611785),
            u = a.i(839592),
            v = a.i(550934),
            w = a.i(219155);

        function x(a) {
            return (0, f.g)("MuiTooltip", a)
        }
        a.i(648335);
        var y = (0, j.g)("MuiTooltip", ["popper", "popperInteractive", "popperArrow", "popperClose", "tooltip", "tooltipArrow", "touch", "tooltipPlacementLeft", "tooltipPlacementRight", "tooltipPlacementTop", "tooltipPlacementBottom", "arrow"]);
        let z = ["arrow", "children", "classes", "components", "componentsProps", "describeChild", "disableFocusListener", "disableHoverListener", "disableInteractive", "disableTouchListener", "enterDelay", "enterNextDelay", "enterTouchDelay", "followCursor", "id", "leaveDelay", "leaveTouchDelay", "onClose", "onOpen", "open", "placement", "PopperComponent", "PopperProps", "slotProps", "slots", "title", "TransitionComponent", "TransitionProps"],
            A = (0, h.s)(l.M, {
                name: "MuiTooltip",
                slot: "Popper",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.popper, !c.disableInteractive && b.popperInteractive, c.arrow && b.popperArrow, !c.open && b.popperClose]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c,
                    open: d
                } = a;
                return (0, g._)({
                    zIndex: (b.vars || b).zIndex.tooltip,
                    pointerEvents: "none"
                }, !c.disableInteractive && {
                    pointerEvents: "auto"
                }, !d && {
                    pointerEvents: "none"
                }, c.arrow && {
                    ['&[data-popper-placement*="bottom"] .'.concat(y.arrow)]: {
                        top: 0,
                        marginTop: "-0.71em",
                        "&::before": {
                            transformOrigin: "0 100%"
                        }
                    },
                    ['&[data-popper-placement*="top"] .'.concat(y.arrow)]: {
                        bottom: 0,
                        marginBottom: "-0.71em",
                        "&::before": {
                            transformOrigin: "100% 0"
                        }
                    },
                    ['&[data-popper-placement*="right"] .'.concat(y.arrow)]: (0, g._)({}, c.isRtl ? {
                        right: 0,
                        marginRight: "-0.71em"
                    } : {
                        left: 0,
                        marginLeft: "-0.71em"
                    }, {
                        height: "1em",
                        width: "0.71em",
                        "&::before": {
                            transformOrigin: "100% 100%"
                        }
                    }),
                    ['&[data-popper-placement*="left"] .'.concat(y.arrow)]: (0, g._)({}, c.isRtl ? {
                        left: 0,
                        marginLeft: "-0.71em"
                    } : {
                        right: 0,
                        marginRight: "-0.71em"
                    }, {
                        height: "1em",
                        width: "0.71em",
                        "&::before": {
                            transformOrigin: "0 0"
                        }
                    })
                })
            }),
            B = (0, h.s)("div", {
                name: "MuiTooltip",
                slot: "Tooltip",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.tooltip, c.touch && b.touch, c.arrow && b.tooltipArrow, b["tooltipPlacement".concat((0, f.a)(c.placement.split("-")[0]))]]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, g._)({
                    backgroundColor: b.vars ? b.vars.palette.Tooltip.bg : (0, f.b)(b.palette.grey[700], .92),
                    borderRadius: (b.vars || b).shape.borderRadius,
                    color: (b.vars || b).palette.common.white,
                    fontFamily: b.typography.fontFamily,
                    padding: "4px 8px",
                    fontSize: b.typography.pxToRem(11),
                    maxWidth: 300,
                    margin: 2,
                    wordWrap: "break-word",
                    fontWeight: b.typography.fontWeightMedium
                }, c.arrow && {
                    position: "relative",
                    margin: 0
                }, c.touch && {
                    padding: "8px 16px",
                    fontSize: b.typography.pxToRem(14),
                    lineHeight: Math.round(16 / 14 * 1e5) / 1e5 + "em",
                    fontWeight: b.typography.fontWeightRegular
                }, {
                    [".".concat(y.popper, '[data-popper-placement*="left"] &')]: (0, g._)({
                        transformOrigin: "right center"
                    }, c.isRtl ? (0, g._)({
                        marginLeft: "14px"
                    }, c.touch && {
                        marginLeft: "24px"
                    }) : (0, g._)({
                        marginRight: "14px"
                    }, c.touch && {
                        marginRight: "24px"
                    })),
                    [".".concat(y.popper, '[data-popper-placement*="right"] &')]: (0, g._)({
                        transformOrigin: "left center"
                    }, c.isRtl ? (0, g._)({
                        marginRight: "14px"
                    }, c.touch && {
                        marginRight: "24px"
                    }) : (0, g._)({
                        marginLeft: "14px"
                    }, c.touch && {
                        marginLeft: "24px"
                    })),
                    [".".concat(y.popper, '[data-popper-placement*="top"] &')]: (0, g._)({
                        transformOrigin: "center bottom",
                        marginBottom: "14px"
                    }, c.touch && {
                        marginBottom: "24px"
                    }),
                    [".".concat(y.popper, '[data-popper-placement*="bottom"] &')]: (0, g._)({
                        transformOrigin: "center top",
                        marginTop: "14px"
                    }, c.touch && {
                        marginTop: "24px"
                    })
                })
            }),
            C = (0, h.s)("span", {
                name: "MuiTooltip",
                slot: "Arrow",
                overridesResolver: (a, b) => b.arrow
            })(a => {
                let {
                    theme: b
                } = a;
                return {
                    overflow: "hidden",
                    position: "absolute",
                    width: "1em",
                    height: "0.71em",
                    boxSizing: "border-box",
                    color: b.vars ? b.vars.palette.Tooltip.bg : (0, f.b)(b.palette.grey[700], .9),
                    "&::before": {
                        content: '""',
                        margin: "auto",
                        display: "block",
                        width: "100%",
                        height: "100%",
                        backgroundColor: "currentColor",
                        transform: "rotate(45deg)"
                    }
                }
            }),
            D = !1,
            E = new o.T,
            F = {
                x: 0,
                y: 0
            };

        function G(a, b) {
            return function(c) {
                for (var d = arguments.length, e = Array(d > 1 ? d - 1 : 0), f = 1; f < d; f++) e[f - 1] = arguments[f];
                b && b(c, ...e), a(c, ...e)
            }
        }
        let H = c.forwardRef(function(a, b) {
            var d, e, j, y, H, I, J, K, L, M, N, O, P, Q, R, S, T, U, V;
            let W = (0, m.u)({
                    props: a,
                    name: "MuiTooltip"
                }),
                {
                    arrow: X = !1,
                    children: Y,
                    components: Z = {},
                    componentsProps: $ = {},
                    describeChild: _ = !1,
                    disableFocusListener: aa = !1,
                    disableHoverListener: ab = !1,
                    disableInteractive: ac = !1,
                    disableTouchListener: ad = !1,
                    enterDelay: ae = 100,
                    enterNextDelay: af = 0,
                    enterTouchDelay: ag = 700,
                    followCursor: ah = !1,
                    id: ai,
                    leaveDelay: aj = 0,
                    leaveTouchDelay: ak = 1500,
                    onClose: al,
                    onOpen: am,
                    open: an,
                    placement: ao = "bottom",
                    PopperComponent: ap,
                    PopperProps: aq = {},
                    slotProps: ar = {},
                    slots: as = {},
                    title: at,
                    TransitionComponent: au = v.G,
                    TransitionProps: av
                } = W,
                aw = (0, f._)(W, z),
                ax = c.isValidElement(Y) ? Y : (0, k.jsx)("span", {
                    children: Y
                }),
                ay = (0, n.u)(),
                az = (0, i.u)(),
                [aA, aB] = c.useState(),
                [aC, aD] = c.useState(null),
                aE = c.useRef(!1),
                aF = ac || ah,
                aG = (0, o.u)(),
                aH = (0, o.u)(),
                aI = (0, o.u)(),
                aJ = (0, o.u)(),
                [aK, aL] = (0, p.u)({
                    controlled: an,
                    default: !1,
                    name: "Tooltip",
                    state: "open"
                }),
                aM = aK,
                aN = (0, q.u)(ai),
                aO = c.useRef(),
                aP = (0, r.u)(() => {
                    void 0 !== aO.current && (document.body.style.WebkitUserSelect = aO.current, aO.current = void 0), aJ.clear()
                });
            c.useEffect(() => aP, [aP]);
            let aQ = a => {
                    E.clear(), D = !0, aL(!0), am && !aM && am(a)
                },
                aR = (0, r.u)(a => {
                    E.start(800 + aj, () => {
                        D = !1
                    }), aL(!1), al && aM && al(a), aG.start(ay.transitions.duration.shortest, () => {
                        aE.current = !1
                    })
                }),
                aS = a => {
                    aE.current && "touchstart" !== a.type || (aA && aA.removeAttribute("title"), aH.clear(), aI.clear(), ae || D && af ? aH.start(D ? af : ae, () => {
                        aQ(a)
                    }) : aQ(a))
                },
                aT = a => {
                    aH.clear(), aI.start(aj, () => {
                        aR(a)
                    })
                },
                {
                    isFocusVisibleRef: aU,
                    onBlur: aV,
                    onFocus: aW,
                    ref: aX
                } = (0, s.u)(),
                [, aY] = c.useState(!1),
                aZ = a => {
                    aV(a), !1 === aU.current && (aY(!1), aT(a))
                },
                a$ = a => {
                    aA || aB(a.currentTarget), aW(a), !0 === aU.current && (aY(!0), aS(a))
                },
                a_ = a => {
                    aE.current = !0;
                    let b = ax.props;
                    b.onTouchStart && b.onTouchStart(a)
                };
            c.useEffect(() => {
                if (aM) return document.addEventListener("keydown", a), () => {
                    document.removeEventListener("keydown", a)
                };

                function a(a) {
                    "Escape" !== a.key && "Esc" !== a.key || aR(a)
                }
            }, [aR, aM]);
            let a0 = (0, t.u)((0, u.g)(ax), aX, aB, b);
            at || 0 === at || (aM = !1);
            let a1 = c.useRef(),
                a2 = {},
                a3 = "string" == typeof at;
            _ ? (a2.title = aM || !a3 || ab ? null : at, a2["aria-describedby"] = aM ? aN : null) : (a2["aria-label"] = a3 ? at : null, a2["aria-labelledby"] = aM && !a3 ? aN : null);
            let a4 = (0, g._)({}, a2, aw, ax.props, {
                    className: (0, h.c)(aw.className, ax.props.className),
                    onTouchStart: a_,
                    ref: a0
                }, ah ? {
                    onMouseMove: a => {
                        let b = ax.props;
                        b.onMouseMove && b.onMouseMove(a), F = {
                            x: a.clientX,
                            y: a.clientY
                        }, a1.current && a1.current.update()
                    }
                } : {}),
                a5 = {};
            ad || (a4.onTouchStart = a => {
                a_(a), aI.clear(), aG.clear(), aP(), aO.current = document.body.style.WebkitUserSelect, document.body.style.WebkitUserSelect = "none", aJ.start(ag, () => {
                    document.body.style.WebkitUserSelect = aO.current, aS(a)
                })
            }, a4.onTouchEnd = a => {
                ax.props.onTouchEnd && ax.props.onTouchEnd(a), aP(), aI.start(ak, () => {
                    aR(a)
                })
            }), ab || (a4.onMouseOver = G(aS, a4.onMouseOver), a4.onMouseLeave = G(aT, a4.onMouseLeave), aF || (a5.onMouseOver = aS, a5.onMouseLeave = aT)), aa || (a4.onFocus = G(a$, a4.onFocus), a4.onBlur = G(aZ, a4.onBlur), aF || (a5.onFocus = a$, a5.onBlur = aZ));
            let a6 = c.useMemo(() => {
                    var a;
                    let b = [{
                        name: "arrow",
                        enabled: !!aC,
                        options: {
                            element: aC,
                            padding: 4
                        }
                    }];
                    return null != (a = aq.popperOptions) && a.modifiers && (b = b.concat(aq.popperOptions.modifiers)), (0, g._)({}, aq.popperOptions, {
                        modifiers: b
                    })
                }, [aC, aq]),
                a7 = (0, g._)({}, W, {
                    isRtl: az,
                    arrow: X,
                    disableInteractive: aF,
                    placement: ao,
                    PopperComponentProp: ap,
                    touch: aE.current
                }),
                a8 = (a => {
                    let {
                        classes: b,
                        disableInteractive: c,
                        arrow: d,
                        touch: e,
                        placement: g
                    } = a, i = {
                        popper: ["popper", !c && "popperInteractive", d && "popperArrow"],
                        tooltip: ["tooltip", d && "tooltipArrow", e && "touch", "tooltipPlacement".concat((0, f.a)(g.split("-")[0]))],
                        arrow: ["arrow"]
                    };
                    return (0, h.a)(i, x, b)
                })(a7),
                a9 = null != (d = null != (e = as.popper) ? e : Z.Popper) ? d : A,
                ba = null != (j = null != (y = null != (H = as.transition) ? H : Z.Transition) ? y : au) ? j : v.G,
                bb = null != (I = null != (J = as.tooltip) ? J : Z.Tooltip) ? I : B,
                bc = null != (K = null != (L = as.arrow) ? L : Z.Arrow) ? K : C,
                bd = (0, w.a)(a9, (0, g._)({}, aq, null != (M = ar.popper) ? M : $.popper, {
                    className: (0, h.c)(a8.popper, null == aq ? void 0 : aq.className, null == (N = null != (O = ar.popper) ? O : $.popper) ? void 0 : N.className)
                }), a7),
                be = (0, w.a)(ba, (0, g._)({}, av, null != (P = ar.transition) ? P : $.transition), a7),
                bf = (0, w.a)(bb, (0, g._)({}, null != (Q = ar.tooltip) ? Q : $.tooltip, {
                    className: (0, h.c)(a8.tooltip, null == (R = null != (S = ar.tooltip) ? S : $.tooltip) ? void 0 : R.className)
                }), a7),
                bg = (0, w.a)(bc, (0, g._)({}, null != (T = ar.arrow) ? T : $.arrow, {
                    className: (0, h.c)(a8.arrow, null == (U = null != (V = ar.arrow) ? V : $.arrow) ? void 0 : U.className)
                }), a7);
            return (0, k.jsxs)(c.Fragment, {
                children: [c.cloneElement(ax, a4), (0, k.jsx)(a9, (0, g._)({
                    as: null != ap ? ap : l.M,
                    placement: ao,
                    anchorEl: ah ? {
                        getBoundingClientRect: () => ({
                            top: F.y,
                            left: F.x,
                            right: F.x,
                            bottom: F.y,
                            width: 0,
                            height: 0
                        })
                    } : aA,
                    popperRef: a1,
                    open: !!aA && aM,
                    id: aN,
                    transition: !0
                }, a5, bd, {
                    popperOptions: a6,
                    children: a => {
                        let {
                            TransitionProps: b
                        } = a;
                        return (0, k.jsx)(ba, (0, g._)({
                            timeout: ay.transitions.duration.shorter
                        }, b, be, {
                            children: (0, k.jsxs)(bb, (0, g._)({}, bf, {
                                children: [at, X ? (0, k.jsx)(bc, (0, g._)({}, bg, {
                                    ref: aD
                                })) : null]
                            }))
                        }))
                    }
                }))]
            })
        });
        var I = (0, d.f)({
                name: "Tooltip"
            })(function(a) {
                return {
                    tooltip: (0, b._)({
                        color: a.palette.content.inverse,
                        backgroundColor: a.palette.actionV2.primary.fill
                    }, a.typography.tooltip),
                    arrow: {
                        color: a.palette.actionV2.primary.fill
                    }
                }
            }),
            J = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.className,
                    h = (0, b.a)(a, ["classes", "className"]),
                    i = I(void 0, {
                        props: {
                            classes: (0, e.f)(f, g)
                        }
                    });
                return c.default.createElement(H, (0, b._)({}, h, {
                    classes: i.classes,
                    ref: d
                }))
            });
        a.s(["f", 0, J], 779767)
    }]
})(), 220100, (a, b, c) => {
    b.exports = a.r(897523)
}]);

//# debugId=8c83f187-aeff-7f07-51bb-aa5f3ea91a1a
//# sourceMappingURL=1ku-wc6bt0cvr.js.map