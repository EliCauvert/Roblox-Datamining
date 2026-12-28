;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "68995382-7f87-194d-1906-34a790464124")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 460423, a => {
        var b = a.i(913826);
        a.s(["z", 0, b])
    }, 828200, 377007, a => {
        var b = a.i(785517),
            c = (0, a.i(266062).c)((0, b.jsx)("path", {
                d: "M19 6.41 17.59 5 12 10.59 6.41 5 5 6.41 10.59 12 5 17.59 6.41 19 12 13.41 17.59 19 19 17.59 13.41 12z"
            }), "Close");
        a.s(["C", 0, c], 377007), a.s(["f", 0, c], 828200)
    }, 779767, 948538, a => {
        var b, c, d, e, f, g = a.i(225226),
            h = a.i(643766),
            i = a.i(231543),
            j = a.i(130933),
            k = a.i(433659),
            l = a.i(179183),
            m = a.i(365434),
            n = a.i(415014),
            o = a.i(677484),
            p = a.i(785517),
            q = a.i(49167),
            r = a.i(920310);
        a.i(386856), a.i(100489), a.i(475252);
        var s = a.i(611785),
            t = a.i(621083),
            u = a.i(908257),
            v = a.i(268953),
            w = {};
        Object.defineProperty(w, "__esModule", {
            value: !0
        });
        var x = w.default = void 0,
            y = function(a) {
                if (a && a.__esModule) return a;
                if (null === a || "object" != typeof a && "function" != typeof a) return {
                    default: a
                };
                var b = A(void 0);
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
            }(h.default),
            z = m.f;

        function A(a) {
            if ("function" != typeof WeakMap) return null;
            var b = new WeakMap,
                c = new WeakMap;
            return (A = function(a) {
                return a ? c : b
            })(a)
        }
        x = w.default = function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : null,
                b = y.useContext(z.ThemeContext);
            return b && 0 !== Object.keys(b).length ? b : a
        };
        var B = "bottom",
            C = "right",
            D = "left",
            E = "auto",
            F = ["top", B, C, D],
            G = "start",
            H = "viewport",
            I = "popper",
            J = F.reduce(function(a, b) {
                return a.concat([b + "-" + G, b + "-end"])
            }, []),
            K = [].concat(F, [E]).reduce(function(a, b) {
                return a.concat([b, b + "-" + G, b + "-end"])
            }, []),
            L = ["beforeRead", "read", "afterRead", "beforeMain", "main", "afterMain", "beforeWrite", "write", "afterWrite"];

        function M(a) {
            return a ? (a.nodeName || "").toLowerCase() : null
        }

        function N(a) {
            if (null == a) return window;
            if ("[object Window]" !== a.toString()) {
                var b = a.ownerDocument;
                return b && b.defaultView || window
            }
            return a
        }

        function O(a) {
            return a instanceof N(a).Element || a instanceof Element
        }

        function P(a) {
            return a instanceof N(a).HTMLElement || a instanceof HTMLElement
        }

        function Q(a) {
            return "u" > typeof ShadowRoot && (a instanceof N(a).ShadowRoot || a instanceof ShadowRoot)
        }

        function R(a) {
            return a.split("-")[0]
        }
        var S = Math.max,
            T = Math.min,
            U = Math.round;

        function V() {
            var a = navigator.userAgentData;
            return null != a && a.brands && Array.isArray(a.brands) ? a.brands.map(function(a) {
                return a.brand + "/" + a.version
            }).join(" ") : navigator.userAgent
        }

        function W() {
            return !/^((?!chrome|android).)*safari/i.test(V())
        }

        function X(a, b, c) {
            void 0 === b && (b = !1), void 0 === c && (c = !1);
            var d = a.getBoundingClientRect(),
                e = 1,
                f = 1;
            b && P(a) && (e = a.offsetWidth > 0 && U(d.width) / a.offsetWidth || 1, f = a.offsetHeight > 0 && U(d.height) / a.offsetHeight || 1);
            var g = (O(a) ? N(a) : window).visualViewport,
                h = !W() && c,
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

        function Y(a) {
            var b = X(a),
                c = a.offsetWidth,
                d = a.offsetHeight;
            return 1 >= Math.abs(b.width - c) && (c = b.width), 1 >= Math.abs(b.height - d) && (d = b.height), {
                x: a.offsetLeft,
                y: a.offsetTop,
                width: c,
                height: d
            }
        }

        function Z(a, b) {
            var c = b.getRootNode && b.getRootNode();
            if (a.contains(b)) return !0;
            if (c && Q(c)) {
                var d = b;
                do {
                    if (d && a.isSameNode(d)) return !0;
                    d = d.parentNode || d.host
                } while (d)
            }
            return !1
        }

        function $(a) {
            return N(a).getComputedStyle(a)
        }

        function _(a) {
            return ((O(a) ? a.ownerDocument : a.document) || window.document).documentElement
        }

        function aa(a) {
            return "html" === M(a) ? a : a.assignedSlot || a.parentNode || (Q(a) ? a.host : null) || _(a)
        }

        function ab(a) {
            return P(a) && "fixed" !== $(a).position ? a.offsetParent : null
        }

        function ac(a) {
            for (var b = N(a), c = ab(a); c && ["table", "td", "th"].indexOf(M(c)) >= 0 && "static" === $(c).position;) c = ab(c);
            return c && ("html" === M(c) || "body" === M(c) && "static" === $(c).position) ? b : c || function(a) {
                var b = /firefox/i.test(V());
                if (/Trident/i.test(V()) && P(a) && "fixed" === $(a).position) return null;
                var c = aa(a);
                for (Q(c) && (c = c.host); P(c) && 0 > ["html", "body"].indexOf(M(c));) {
                    var d = $(c);
                    if ("none" !== d.transform || "none" !== d.perspective || "paint" === d.contain || -1 !== ["transform", "perspective"].indexOf(d.willChange) || b && "filter" === d.willChange || b && d.filter && "none" !== d.filter) return c;
                    c = c.parentNode
                }
                return null
            }(a) || b
        }

        function ad(a) {
            return ["top", "bottom"].indexOf(a) >= 0 ? "x" : "y"
        }

        function ae(a, b, c) {
            return S(a, T(b, c))
        }

        function af(a) {
            return Object.assign({}, {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0
            }, a)
        }

        function ag(a, b) {
            return b.reduce(function(b, c) {
                return b[c] = a, b
            }, {})
        }

        function ah(a) {
            return a.split("-")[1]
        }
        var ai = {
            top: "auto",
            right: "auto",
            bottom: "auto",
            left: "auto"
        };

        function aj(a) {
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
                t = D,
                u = "top",
                v = window;
            if (j) {
                var w = ac(c),
                    x = "clientHeight",
                    y = "clientWidth";
                w === N(c) && "static" !== $(w = _(c)).position && "absolute" === h && (x = "scrollHeight", y = "scrollWidth"), ("top" === e || (e === D || e === C) && "end" === f) && (u = B, p -= (l && w === v && v.visualViewport ? v.visualViewport.height : w[x]) - d.height, p *= i ? 1 : -1), (e === D || ("top" === e || e === B) && "end" === f) && (t = C, n -= (l && w === v && v.visualViewport ? v.visualViewport.width : w[y]) - d.width, n *= i ? 1 : -1)
            }
            var z, A, E, F, G, H, I = Object.assign({
                    position: h
                }, j && ai),
                J = !0 === k ? (z = {
                    x: n,
                    y: p
                }, A = N(c), E = z.x, F = z.y, {
                    x: U(E * (G = A.devicePixelRatio || 1)) / G || 0,
                    y: U(F * G) / G || 0
                }) : {
                    x: n,
                    y: p
                };
            return n = J.x, p = J.y, i ? Object.assign({}, I, ((H = {})[u] = s ? "0" : "", H[t] = r ? "0" : "", H.transform = 1 >= (v.devicePixelRatio || 1) ? "translate(" + n + "px, " + p + "px)" : "translate3d(" + n + "px, " + p + "px, 0)", H)) : Object.assign({}, I, ((b = {})[u] = s ? p + "px" : "", b[t] = r ? n + "px" : "", b.transform = "", b))
        }
        var ak = {
                passive: !0
            },
            al = {
                left: "right",
                right: "left",
                bottom: "top",
                top: "bottom"
            };

        function am(a) {
            return a.replace(/left|right|bottom|top/g, function(a) {
                return al[a]
            })
        }
        var an = {
            start: "end",
            end: "start"
        };

        function ao(a) {
            return a.replace(/start|end/g, function(a) {
                return an[a]
            })
        }

        function ap(a) {
            var b = N(a);
            return {
                scrollLeft: b.pageXOffset,
                scrollTop: b.pageYOffset
            }
        }

        function aq(a) {
            return X(_(a)).left + ap(a).scrollLeft
        }

        function ar(a) {
            var b = $(a),
                c = b.overflow,
                d = b.overflowX,
                e = b.overflowY;
            return /auto|scroll|overlay|hidden/.test(c + e + d)
        }

        function as(a, b) {
            void 0 === b && (b = []);
            var c, d = function a(b) {
                    return ["html", "body", "#document"].indexOf(M(b)) >= 0 ? b.ownerDocument.body : P(b) && ar(b) ? b : a(aa(b))
                }(a),
                e = d === (null == (c = a.ownerDocument) ? void 0 : c.body),
                f = N(d),
                g = e ? [f].concat(f.visualViewport || [], ar(d) ? d : []) : d,
                h = b.concat(g);
            return e ? h : h.concat(as(aa(g)))
        }

        function at(a) {
            return Object.assign({}, a, {
                left: a.x,
                top: a.y,
                right: a.x + a.width,
                bottom: a.y + a.height
            })
        }

        function au(a, b, c) {
            var d, e, f, g, h, i, j, k, l, m;
            return b === H ? at(function(a, b) {
                var c = N(a),
                    d = _(a),
                    e = c.visualViewport,
                    f = d.clientWidth,
                    g = d.clientHeight,
                    h = 0,
                    i = 0;
                if (e) {
                    f = e.width, g = e.height;
                    var j = W();
                    (j || !j && "fixed" === b) && (h = e.offsetLeft, i = e.offsetTop)
                }
                return {
                    width: f,
                    height: g,
                    x: h + aq(a),
                    y: i
                }
            }(a, c)) : O(b) ? ((d = X(b, !1, "fixed" === c)).top = d.top + b.clientTop, d.left = d.left + b.clientLeft, d.bottom = d.top + b.clientHeight, d.right = d.left + b.clientWidth, d.width = b.clientWidth, d.height = b.clientHeight, d.x = d.left, d.y = d.top, d) : at((e = _(a), g = _(e), h = ap(e), i = null == (f = e.ownerDocument) ? void 0 : f.body, j = S(g.scrollWidth, g.clientWidth, i ? i.scrollWidth : 0, i ? i.clientWidth : 0), k = S(g.scrollHeight, g.clientHeight, i ? i.scrollHeight : 0, i ? i.clientHeight : 0), l = -h.scrollLeft + aq(e), m = -h.scrollTop, "rtl" === $(i || g).direction && (l += S(g.clientWidth, i ? i.clientWidth : 0) - j), {
                width: j,
                height: k,
                x: l,
                y: m
            }))
        }

        function av(a) {
            var b, c = a.reference,
                d = a.element,
                e = a.placement,
                f = e ? R(e) : null,
                g = e ? ah(e) : null,
                h = c.x + c.width / 2 - d.width / 2,
                i = c.y + c.height / 2 - d.height / 2;
            switch (f) {
                case "top":
                    b = {
                        x: h,
                        y: c.y - d.height
                    };
                    break;
                case B:
                    b = {
                        x: h,
                        y: c.y + c.height
                    };
                    break;
                case C:
                    b = {
                        x: c.x + c.width,
                        y: i
                    };
                    break;
                case D:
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
            var j = f ? ad(f) : null;
            if (null != j) {
                var k = "y" === j ? "height" : "width";
                switch (g) {
                    case G:
                        b[j] = b[j] - (c[k] / 2 - d[k] / 2);
                        break;
                    case "end":
                        b[j] = b[j] + (c[k] / 2 - d[k] / 2)
                }
            }
            return b
        }

        function aw(a, b) {
            void 0 === b && (b = {});
            var c, d, e, f, g, h, i, j, k = b,
                l = k.placement,
                m = void 0 === l ? a.placement : l,
                n = k.strategy,
                o = void 0 === n ? a.strategy : n,
                p = k.boundary,
                q = k.rootBoundary,
                r = k.elementContext,
                s = void 0 === r ? I : r,
                t = k.altBoundary,
                u = k.padding,
                v = void 0 === u ? 0 : u,
                w = af("number" != typeof v ? v : ag(v, F)),
                x = a.rects.popper,
                y = a.elements[void 0 !== t && t ? s === I ? "reference" : I : s],
                z = (c = O(y) ? y : y.contextElement || _(a.elements.popper), d = void 0 === p ? "clippingParents" : p, e = void 0 === q ? H : q, i = (h = [].concat("clippingParents" === d ? (f = as(aa(c)), O(g = ["absolute", "fixed"].indexOf($(c).position) >= 0 && P(c) ? ac(c) : c) ? f.filter(function(a) {
                    return O(a) && Z(a, g) && "body" !== M(a)
                }) : []) : [].concat(d), [e]))[0], (j = h.reduce(function(a, b) {
                    var d = au(c, b, o);
                    return a.top = S(d.top, a.top), a.right = T(d.right, a.right), a.bottom = T(d.bottom, a.bottom), a.left = S(d.left, a.left), a
                }, au(c, i, o))).width = j.right - j.left, j.height = j.bottom - j.top, j.x = j.left, j.y = j.top, j),
                A = X(a.elements.reference),
                D = av({
                    reference: A,
                    element: x,
                    strategy: "absolute",
                    placement: m
                }),
                E = at(Object.assign({}, x, D)),
                G = s === I ? E : A,
                J = {
                    top: z.top - G.top + w.top,
                    bottom: G.bottom - z.bottom + w.bottom,
                    left: z.left - G.left + w.left,
                    right: G.right - z.right + w.right
                },
                K = a.modifiersData.offset;
            if (s === I && K) {
                var L = K[m];
                Object.keys(J).forEach(function(a) {
                    var b = [C, B].indexOf(a) >= 0 ? 1 : -1,
                        c = ["top", B].indexOf(a) >= 0 ? "y" : "x";
                    J[a] += L[c] * b
                })
            }
            return J
        }

        function ax(a, b, c) {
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

        function ay(a) {
            return ["top", C, B, D].some(function(b) {
                return a[b] >= 0
            })
        }
        var az = {
            placement: "bottom",
            modifiers: [],
            strategy: "absolute"
        };

        function aA() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return !b.some(function(a) {
                return !(a && "function" == typeof a.getBoundingClientRect)
            })
        }
        var aB = (d = void 0 === (c = (b = {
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
                        i = N(b.elements.popper),
                        j = [].concat(b.scrollParents.reference, b.scrollParents.popper);
                    return f && j.forEach(function(a) {
                            a.addEventListener("scroll", c.update, ak)
                        }), h && i.addEventListener("resize", c.update, ak),
                        function() {
                            f && j.forEach(function(a) {
                                a.removeEventListener("scroll", c.update, ak)
                            }), h && i.removeEventListener("resize", c.update, ak)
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
                    b.modifiersData[c] = av({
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
                            placement: R(b.placement),
                            variation: ah(b.placement),
                            popper: b.elements.popper,
                            popperRect: b.rects.popper,
                            gpuAcceleration: void 0 === d || d,
                            isFixed: "fixed" === b.options.strategy
                        };
                    null != b.modifiersData.popperOffsets && (b.styles.popper = Object.assign({}, b.styles.popper, aj(Object.assign({}, h, {
                        offsets: b.modifiersData.popperOffsets,
                        position: b.options.strategy,
                        adaptive: void 0 === e || e,
                        roundOffsets: g
                    })))), null != b.modifiersData.arrow && (b.styles.arrow = Object.assign({}, b.styles.arrow, aj(Object.assign({}, h, {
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
                        P(e) && M(e) && (Object.assign(e.style, c), Object.keys(d).forEach(function(a) {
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
                                P(d) && M(d) && (Object.assign(d.style, f), Object.keys(e).forEach(function(a) {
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
                        g = K.reduce(function(a, c) {
                            var d, e, g, h, i, j;
                            return a[c] = (d = b.rects, g = [D, "top"].indexOf(e = R(c)) >= 0 ? -1 : 1, i = (h = "function" == typeof f ? f(Object.assign({}, d, {
                                placement: c
                            })) : f)[0], j = h[1], i = i || 0, j = (j || 0) * g, [D, C].indexOf(e) >= 0 ? {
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
                        for (var e = c.mainAxis, f = void 0 === e || e, g = c.altAxis, h = void 0 === g || g, i = c.fallbackPlacements, j = c.padding, k = c.boundary, l = c.rootBoundary, m = c.altBoundary, n = c.flipVariations, o = void 0 === n || n, p = c.allowedAutoPlacements, q = b.options.placement, r = R(q), s = i || (r !== q && o ? function(a) {
                                if (R(a) === E) return [];
                                var b = am(a);
                                return [ao(a), b, ao(b)]
                            }(q) : [am(q)]), t = [q].concat(s).reduce(function(a, c) {
                                var d, e, f, g, h, i, m, n, q, r, s, t;
                                return a.concat(R(c) === E ? (e = (d = {
                                    placement: c,
                                    boundary: k,
                                    rootBoundary: l,
                                    padding: j,
                                    flipVariations: o,
                                    allowedAutoPlacements: p
                                }).placement, f = d.boundary, g = d.rootBoundary, h = d.padding, i = d.flipVariations, n = void 0 === (m = d.allowedAutoPlacements) ? K : m, 0 === (s = (r = (q = ah(e)) ? i ? J : J.filter(function(a) {
                                    return ah(a) === q
                                }) : F).filter(function(a) {
                                    return n.indexOf(a) >= 0
                                })).length && (s = r), Object.keys(t = s.reduce(function(a, c) {
                                    return a[c] = aw(b, {
                                        placement: c,
                                        boundary: f,
                                        rootBoundary: g,
                                        padding: h
                                    })[R(c)], a
                                }, {})).sort(function(a, b) {
                                    return t[a] - t[b]
                                })) : c)
                            }, []), u = b.rects.reference, v = b.rects.popper, w = new Map, x = !0, y = t[0], z = 0; z < t.length; z++) {
                            var A = t[z],
                                H = R(A),
                                I = ah(A) === G,
                                L = ["top", B].indexOf(H) >= 0,
                                M = L ? "width" : "height",
                                N = aw(b, {
                                    placement: A,
                                    boundary: k,
                                    rootBoundary: l,
                                    altBoundary: m,
                                    padding: j
                                }),
                                O = L ? I ? C : D : I ? B : "top";
                            u[M] > v[M] && (O = am(O));
                            var P = am(O),
                                Q = [];
                            if (f && Q.push(N[H] <= 0), h && Q.push(N[O] <= 0, N[P] <= 0), Q.every(function(a) {
                                    return a
                                })) {
                                y = A, x = !1;
                                break
                            }
                            w.set(A, Q)
                        }
                        if (x)
                            for (var S = function(a) {
                                    var b = t.find(function(b) {
                                        var c = w.get(b);
                                        if (c) return c.slice(0, a).every(function(a) {
                                            return a
                                        })
                                    });
                                    if (b) return y = b, "break"
                                }, T = o ? 3 : 1; T > 0 && "break" !== S(T); T--);
                        b.placement !== y && (b.modifiersData[d]._skip = !0, b.placement = y, b.reset = !0)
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
                        o = aw(b, {
                            boundary: g,
                            rootBoundary: h,
                            padding: j,
                            altBoundary: i
                        }),
                        p = R(b.placement),
                        q = ah(b.placement),
                        r = !q,
                        s = ad(p),
                        t = "x" === s ? "y" : "x",
                        u = b.modifiersData.popperOffsets,
                        v = b.rects.reference,
                        w = b.rects.popper,
                        x = "function" == typeof n ? n(Object.assign({}, b.rects, {
                            placement: b.placement
                        })) : n,
                        y = "number" == typeof x ? {
                            mainAxis: x,
                            altAxis: x
                        } : Object.assign({
                            mainAxis: 0,
                            altAxis: 0
                        }, x),
                        z = b.modifiersData.offset ? b.modifiersData.offset[b.placement] : null,
                        A = {
                            x: 0,
                            y: 0
                        };
                    if (u) {
                        if (void 0 === e || e) {
                            var E, F = "y" === s ? "top" : D,
                                H = "y" === s ? B : C,
                                I = "y" === s ? "height" : "width",
                                J = u[s],
                                K = J + o[F],
                                L = J - o[H],
                                M = l ? -w[I] / 2 : 0,
                                N = q === G ? v[I] : w[I],
                                O = q === G ? -w[I] : -v[I],
                                P = b.elements.arrow,
                                Q = l && P ? Y(P) : {
                                    width: 0,
                                    height: 0
                                },
                                U = b.modifiersData["arrow#persistent"] ? b.modifiersData["arrow#persistent"].padding : {
                                    top: 0,
                                    right: 0,
                                    bottom: 0,
                                    left: 0
                                },
                                V = U[F],
                                W = U[H],
                                X = ae(0, v[I], Q[I]),
                                Z = r ? v[I] / 2 - M - X - V - y.mainAxis : N - X - V - y.mainAxis,
                                $ = r ? -v[I] / 2 + M + X + W + y.mainAxis : O + X + W + y.mainAxis,
                                _ = b.elements.arrow && ac(b.elements.arrow),
                                aa = _ ? "y" === s ? _.clientTop || 0 : _.clientLeft || 0 : 0,
                                ab = null != (E = null == z ? void 0 : z[s]) ? E : 0,
                                af = ae(l ? T(K, J + Z - ab - aa) : K, J, l ? S(L, J + $ - ab) : L);
                            u[s] = af, A[s] = af - J
                        }
                        if (void 0 !== f && f) {
                            var ag, ai, aj = "x" === s ? "top" : D,
                                ak = "x" === s ? B : C,
                                al = u[t],
                                am = "y" === t ? "height" : "width",
                                an = al + o[aj],
                                ao = al - o[ak],
                                ap = -1 !== ["top", D].indexOf(p),
                                aq = null != (ai = null == z ? void 0 : z[t]) ? ai : 0,
                                ar = ap ? an : al - v[am] - w[am] - aq + y.altAxis,
                                as = ap ? al + v[am] + w[am] - aq - y.altAxis : ao,
                                at = l && ap ? (ag = ae(ar, al, as)) > as ? as : ag : ae(l ? ar : an, al, l ? as : ao);
                            u[t] = at, A[t] = at - al
                        }
                        b.modifiersData[d] = A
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
                        h = R(c.placement),
                        i = ad(h),
                        j = [D, C].indexOf(h) >= 0 ? "height" : "width";
                    if (f && g) {
                        var k, l = (k = e.padding, af("number" != typeof(k = "function" == typeof k ? k(Object.assign({}, c.rects, {
                                placement: c.placement
                            })) : k) ? k : ag(k, F))),
                            m = Y(f),
                            n = "y" === i ? "top" : D,
                            o = "y" === i ? B : C,
                            p = c.rects.reference[j] + c.rects.reference[i] - g[i] - c.rects.popper[j],
                            q = g[i] - c.rects.reference[i],
                            r = ac(f),
                            s = r ? "y" === i ? r.clientHeight || 0 : r.clientWidth || 0 : 0,
                            t = l[n],
                            u = s - m[j] - l[o],
                            v = s / 2 - m[j] / 2 + (p / 2 - q / 2),
                            w = ae(t, v, u);
                        c.modifiersData[d] = ((b = {})[i] = w, b.centerOffset = w - v, b)
                    }
                },
                effect: function(a) {
                    var b = a.state,
                        c = a.options.element,
                        d = void 0 === c ? "[data-popper-arrow]" : c;
                    null != d && ("string" != typeof d || (d = b.elements.popper.querySelector(d))) && Z(b.elements.popper, d) && (b.elements.arrow = d)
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
                        g = aw(b, {
                            elementContext: "reference"
                        }),
                        h = aw(b, {
                            altBoundary: !0
                        }),
                        i = ax(g, d),
                        j = ax(h, e, f),
                        k = ay(i),
                        l = ay(j);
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
        }).defaultModifiers) ? [] : c, f = void 0 === (e = b.defaultOptions) ? az : e, function(a, b, c) {
            void 0 === c && (c = f);
            var e, g, h = {
                    placement: "bottom",
                    orderedModifiers: [],
                    options: Object.assign({}, az, f),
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
                            reference: O(a) ? as(a) : a.contextElement ? as(a.contextElement) : [],
                            popper: as(b)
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
                        }), o = n, L.reduce(function(a, b) {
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
                            if (aA(b, c)) {
                                h.rects = {
                                    reference: (d = ac(c), e = "fixed" === h.options.strategy, l = P(d), m = P(d) && (g = U((f = d.getBoundingClientRect()).width) / d.offsetWidth || 1, i = U(f.height) / d.offsetHeight || 1, 1 !== g || 1 !== i), n = _(d), o = X(b, m, e), p = {
                                        scrollLeft: 0,
                                        scrollTop: 0
                                    }, q = {
                                        x: 0,
                                        y: 0
                                    }, (l || !l && !e) && (("body" !== M(d) || ar(n)) && (p = d !== N(d) && P(d) ? {
                                        scrollLeft: d.scrollLeft,
                                        scrollTop: d.scrollTop
                                    } : ap(d)), P(d) ? ((q = X(d, !0)).x += d.clientLeft, q.y += d.clientTop) : n && (q.x = aq(n))), {
                                        x: o.left + p.scrollLeft - q.x,
                                        y: o.top + p.scrollTop - q.y,
                                        width: o.width,
                                        height: o.height
                                    }),
                                    popper: Y(c)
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
            if (!aA(a, b)) return k;

            function l() {
                i.forEach(function(a) {
                    return a()
                }), i = []
            }
            return k.setOptions(c).then(function(a) {
                !j && c.onFirstUpdate && c.onFirstUpdate(a)
            }), k
        });

        function aC(a) {
            return (0, k.g)("MuiPopper", a)
        }(0, o.g)("MuiPopper", ["root"]);
        let aD = ["anchorEl", "children", "direction", "disablePortal", "modifiers", "open", "placement", "popperOptions", "popperRef", "slotProps", "slots", "TransitionProps", "ownerState"],
            aE = ["anchorEl", "children", "container", "direction", "disablePortal", "keepMounted", "modifiers", "open", "placement", "popperOptions", "popperRef", "style", "transition", "slotProps", "slots"];

        function aF(a) {
            return "function" == typeof a ? a() : a
        }
        let aG = {},
            aH = h.forwardRef(function(a, b) {
                var c;
                let {
                    anchorEl: d,
                    children: e,
                    direction: f,
                    disablePortal: g,
                    modifiers: i,
                    open: j,
                    placement: n,
                    popperOptions: o,
                    popperRef: q,
                    slotProps: r = {},
                    slots: v = {},
                    TransitionProps: w
                } = a, x = (0, k._)(a, aD), y = h.useRef(null), z = (0, s.u)(y, b), A = h.useRef(null), B = (0, s.u)(A, q), C = h.useRef(B);
                (0, t.u)(() => {
                    C.current = B
                }, [B]), h.useImperativeHandle(q, () => A.current, []);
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
                    }(n, f),
                    [E, F] = h.useState(D),
                    [G, H] = h.useState(aF(d));
                h.useEffect(() => {
                    A.current && A.current.forceUpdate()
                }), h.useEffect(() => {
                    d && H(aF(d))
                }, [d]), (0, t.u)(() => {
                    if (!G || !j) return;
                    let a = [{
                        name: "preventOverflow",
                        options: {
                            altBoundary: g
                        }
                    }, {
                        name: "flip",
                        options: {
                            altBoundary: g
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
                    null != i && (a = a.concat(i)), o && null != o.modifiers && (a = a.concat(o.modifiers));
                    let b = aB(G, y.current, (0, l._)({
                        placement: D
                    }, o, {
                        modifiers: a
                    }));
                    return C.current(b), () => {
                        b.destroy(), C.current(null)
                    }
                }, [G, g, i, j, o, D]);
                let I = {
                    placement: E
                };
                null !== w && (I.TransitionProps = w);
                let J = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, m.a)({
                            root: ["root"]
                        }, aC, b)
                    })(a),
                    K = null != (c = v.root) ? c : "div",
                    L = (0, u.u)({
                        elementType: K,
                        externalSlotProps: r.root,
                        externalForwardedProps: x,
                        additionalProps: {
                            role: "tooltip",
                            ref: z
                        },
                        ownerState: a,
                        className: J.root
                    });
                return (0, p.jsx)(K, (0, l._)({}, L, {
                    children: "function" == typeof e ? e(I) : e
                }))
            }),
            aI = h.forwardRef(function(a, b) {
                let c, {
                        anchorEl: d,
                        children: e,
                        container: f,
                        direction: g = "ltr",
                        disablePortal: i = !1,
                        keepMounted: j = !1,
                        modifiers: m,
                        open: n,
                        placement: o = "bottom",
                        popperOptions: s = aG,
                        popperRef: t,
                        style: u,
                        transition: v = !1,
                        slotProps: w = {},
                        slots: x = {}
                    } = a,
                    y = (0, k._)(a, aE),
                    [z, A] = h.useState(!0);
                if (!j && !n && (!v || z)) return null;
                if (f) c = f;
                else if (d) {
                    let a = aF(d);
                    c = a && void 0 !== a.nodeType ? (0, q.o)(a).body : (0, q.o)(null).body
                }
                let B = v ? {
                    in: n,
                    onEnter: () => {
                        A(!1)
                    },
                    onExited: () => {
                        A(!0)
                    }
                } : void 0;
                return (0, p.jsx)(r.P, {
                    disablePortal: i,
                    container: c,
                    children: (0, p.jsx)(aH, (0, l._)({
                        anchorEl: d,
                        direction: g,
                        disablePortal: i,
                        modifiers: m,
                        ref: b,
                        open: v ? !z : n,
                        placement: o,
                        popperOptions: s,
                        popperRef: t,
                        slotProps: w,
                        slots: x
                    }, y, {
                        style: (0, l._)({
                            position: "fixed",
                            top: 0,
                            left: 0,
                            display: n || !j || v && !z ? void 0 : "none"
                        }, u),
                        TransitionProps: B,
                        children: e
                    }))
                })
            }),
            aJ = ["anchorEl", "component", "components", "componentsProps", "container", "disablePortal", "keepMounted", "modifiers", "open", "placement", "popperOptions", "popperRef", "transition", "slots", "slotProps"],
            aK = (0, m.s)(aI, {
                name: "MuiPopper",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({}),
            aL = h.forwardRef(function(a, b) {
                var c;
                let d = x(),
                    e = (0, v.u)({
                        props: a,
                        name: "MuiPopper"
                    }),
                    {
                        anchorEl: f,
                        component: g,
                        components: h,
                        componentsProps: i,
                        container: j,
                        disablePortal: m,
                        keepMounted: n,
                        modifiers: o,
                        open: q,
                        placement: r,
                        popperOptions: s,
                        popperRef: t,
                        transition: u,
                        slots: w,
                        slotProps: y
                    } = e,
                    z = (0, k._)(e, aJ),
                    A = null != (c = null == w ? void 0 : w.root) ? c : null == h ? void 0 : h.Root,
                    B = (0, l._)({
                        anchorEl: f,
                        container: j,
                        disablePortal: m,
                        keepMounted: n,
                        modifiers: o,
                        open: q,
                        placement: r,
                        popperOptions: s,
                        popperRef: t,
                        transition: u
                    }, z);
                return (0, p.jsx)(aK, (0, l._)({
                    as: g,
                    direction: null == d ? void 0 : d.direction,
                    slots: {
                        root: A
                    },
                    slotProps: null != y ? y : i
                }, B, {
                    ref: b
                }))
            });
        a.s(["M", 0, aL], 948538);
        var aM = a.i(657698),
            aN = a.i(535545),
            aO = a.i(546538),
            aP = a.i(144796),
            aQ = a.i(370961),
            aR = a.i(929960),
            aS = a.i(839592),
            aT = a.i(550934),
            aU = a.i(219155);

        function aV(a) {
            return (0, k.g)("MuiTooltip", a)
        }
        a.i(648335);
        var aW = (0, o.g)("MuiTooltip", ["popper", "popperInteractive", "popperArrow", "popperClose", "tooltip", "tooltipArrow", "touch", "tooltipPlacementLeft", "tooltipPlacementRight", "tooltipPlacementTop", "tooltipPlacementBottom", "arrow"]);
        let aX = ["arrow", "children", "classes", "components", "componentsProps", "describeChild", "disableFocusListener", "disableHoverListener", "disableInteractive", "disableTouchListener", "enterDelay", "enterNextDelay", "enterTouchDelay", "followCursor", "id", "leaveDelay", "leaveTouchDelay", "onClose", "onOpen", "open", "placement", "PopperComponent", "PopperProps", "slotProps", "slots", "title", "TransitionComponent", "TransitionProps"],
            aY = (0, m.s)(aL, {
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
                return (0, l._)({
                    zIndex: (b.vars || b).zIndex.tooltip,
                    pointerEvents: "none"
                }, !c.disableInteractive && {
                    pointerEvents: "auto"
                }, !d && {
                    pointerEvents: "none"
                }, c.arrow && {
                    ['&[data-popper-placement*="bottom"] .'.concat(aW.arrow)]: {
                        top: 0,
                        marginTop: "-0.71em",
                        "&::before": {
                            transformOrigin: "0 100%"
                        }
                    },
                    ['&[data-popper-placement*="top"] .'.concat(aW.arrow)]: {
                        bottom: 0,
                        marginBottom: "-0.71em",
                        "&::before": {
                            transformOrigin: "100% 0"
                        }
                    },
                    ['&[data-popper-placement*="right"] .'.concat(aW.arrow)]: (0, l._)({}, c.isRtl ? {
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
                    ['&[data-popper-placement*="left"] .'.concat(aW.arrow)]: (0, l._)({}, c.isRtl ? {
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
            aZ = (0, m.s)("div", {
                name: "MuiTooltip",
                slot: "Tooltip",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.tooltip, c.touch && b.touch, c.arrow && b.tooltipArrow, b["tooltipPlacement".concat((0, k.a)(c.placement.split("-")[0]))]]
                }
            })(a => {
                let {
                    theme: b,
                    ownerState: c
                } = a;
                return (0, l._)({
                    backgroundColor: b.vars ? b.vars.palette.Tooltip.bg : (0, k.b)(b.palette.grey[700], .92),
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
                    [".".concat(aW.popper, '[data-popper-placement*="left"] &')]: (0, l._)({
                        transformOrigin: "right center"
                    }, c.isRtl ? (0, l._)({
                        marginLeft: "14px"
                    }, c.touch && {
                        marginLeft: "24px"
                    }) : (0, l._)({
                        marginRight: "14px"
                    }, c.touch && {
                        marginRight: "24px"
                    })),
                    [".".concat(aW.popper, '[data-popper-placement*="right"] &')]: (0, l._)({
                        transformOrigin: "left center"
                    }, c.isRtl ? (0, l._)({
                        marginRight: "14px"
                    }, c.touch && {
                        marginRight: "24px"
                    }) : (0, l._)({
                        marginLeft: "14px"
                    }, c.touch && {
                        marginLeft: "24px"
                    })),
                    [".".concat(aW.popper, '[data-popper-placement*="top"] &')]: (0, l._)({
                        transformOrigin: "center bottom",
                        marginBottom: "14px"
                    }, c.touch && {
                        marginBottom: "24px"
                    }),
                    [".".concat(aW.popper, '[data-popper-placement*="bottom"] &')]: (0, l._)({
                        transformOrigin: "center top",
                        marginTop: "14px"
                    }, c.touch && {
                        marginTop: "24px"
                    })
                })
            }),
            a$ = (0, m.s)("span", {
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
                    color: b.vars ? b.vars.palette.Tooltip.bg : (0, k.b)(b.palette.grey[700], .9),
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
            a_ = !1,
            a0 = new aN.T,
            a1 = {
                x: 0,
                y: 0
            };

        function a2(a, b) {
            return function(c) {
                for (var d = arguments.length, e = Array(d > 1 ? d - 1 : 0), f = 1; f < d; f++) e[f - 1] = arguments[f];
                b && b(c, ...e), a(c, ...e)
            }
        }
        let a3 = h.forwardRef(function(a, b) {
            var c, d, e, f, g, i, j, o, q, r, t, u, w, x, y, z, A, B, C;
            let D = (0, v.u)({
                    props: a,
                    name: "MuiTooltip"
                }),
                {
                    arrow: E = !1,
                    children: F,
                    components: G = {},
                    componentsProps: H = {},
                    describeChild: I = !1,
                    disableFocusListener: J = !1,
                    disableHoverListener: K = !1,
                    disableInteractive: L = !1,
                    disableTouchListener: M = !1,
                    enterDelay: N = 100,
                    enterNextDelay: O = 0,
                    enterTouchDelay: P = 700,
                    followCursor: Q = !1,
                    id: R,
                    leaveDelay: S = 0,
                    leaveTouchDelay: T = 1500,
                    onClose: U,
                    onOpen: V,
                    open: W,
                    placement: X = "bottom",
                    PopperComponent: Y,
                    PopperProps: Z = {},
                    slotProps: $ = {},
                    slots: _ = {},
                    title: aa,
                    TransitionComponent: ab = aT.G,
                    TransitionProps: ac
                } = D,
                ad = (0, k._)(D, aX),
                ae = h.isValidElement(F) ? F : (0, p.jsx)("span", {
                    children: F
                }),
                af = (0, aM.u)(),
                ag = (0, n.u)(),
                [ah, ai] = h.useState(),
                [aj, ak] = h.useState(null),
                al = h.useRef(!1),
                am = L || Q,
                an = (0, aN.u)(),
                ao = (0, aN.u)(),
                ap = (0, aN.u)(),
                aq = (0, aN.u)(),
                [ar, as] = (0, aO.u)({
                    controlled: W,
                    default: !1,
                    name: "Tooltip",
                    state: "open"
                }),
                at = ar,
                au = (0, aP.u)(R),
                av = h.useRef(),
                aw = (0, aQ.u)(() => {
                    void 0 !== av.current && (document.body.style.WebkitUserSelect = av.current, av.current = void 0), aq.clear()
                });
            h.useEffect(() => aw, [aw]);
            let ax = a => {
                    a0.clear(), a_ = !0, as(!0), V && !at && V(a)
                },
                ay = (0, aQ.u)(a => {
                    a0.start(800 + S, () => {
                        a_ = !1
                    }), as(!1), U && at && U(a), an.start(af.transitions.duration.shortest, () => {
                        al.current = !1
                    })
                }),
                az = a => {
                    al.current && "touchstart" !== a.type || (ah && ah.removeAttribute("title"), ao.clear(), ap.clear(), N || a_ && O ? ao.start(a_ ? O : N, () => {
                        ax(a)
                    }) : ax(a))
                },
                aA = a => {
                    ao.clear(), ap.start(S, () => {
                        ay(a)
                    })
                },
                {
                    isFocusVisibleRef: aB,
                    onBlur: aC,
                    onFocus: aD,
                    ref: aE
                } = (0, aR.u)(),
                [, aF] = h.useState(!1),
                aG = a => {
                    aC(a), !1 === aB.current && (aF(!1), aA(a))
                },
                aH = a => {
                    ah || ai(a.currentTarget), aD(a), !0 === aB.current && (aF(!0), az(a))
                },
                aI = a => {
                    al.current = !0;
                    let b = ae.props;
                    b.onTouchStart && b.onTouchStart(a)
                };
            h.useEffect(() => {
                if (at) return document.addEventListener("keydown", a), () => {
                    document.removeEventListener("keydown", a)
                };

                function a(a) {
                    "Escape" !== a.key && "Esc" !== a.key || ay(a)
                }
            }, [ay, at]);
            let aJ = (0, s.u)((0, aS.g)(ae), aE, ai, b);
            aa || 0 === aa || (at = !1);
            let aK = h.useRef(),
                aW = {},
                a3 = "string" == typeof aa;
            I ? (aW.title = at || !a3 || K ? null : aa, aW["aria-describedby"] = at ? au : null) : (aW["aria-label"] = a3 ? aa : null, aW["aria-labelledby"] = at && !a3 ? au : null);
            let a4 = (0, l._)({}, aW, ad, ae.props, {
                    className: (0, m.c)(ad.className, ae.props.className),
                    onTouchStart: aI,
                    ref: aJ
                }, Q ? {
                    onMouseMove: a => {
                        let b = ae.props;
                        b.onMouseMove && b.onMouseMove(a), a1 = {
                            x: a.clientX,
                            y: a.clientY
                        }, aK.current && aK.current.update()
                    }
                } : {}),
                a5 = {};
            M || (a4.onTouchStart = a => {
                aI(a), ap.clear(), an.clear(), aw(), av.current = document.body.style.WebkitUserSelect, document.body.style.WebkitUserSelect = "none", aq.start(P, () => {
                    document.body.style.WebkitUserSelect = av.current, az(a)
                })
            }, a4.onTouchEnd = a => {
                ae.props.onTouchEnd && ae.props.onTouchEnd(a), aw(), ap.start(T, () => {
                    ay(a)
                })
            }), K || (a4.onMouseOver = a2(az, a4.onMouseOver), a4.onMouseLeave = a2(aA, a4.onMouseLeave), am || (a5.onMouseOver = az, a5.onMouseLeave = aA)), J || (a4.onFocus = a2(aH, a4.onFocus), a4.onBlur = a2(aG, a4.onBlur), am || (a5.onFocus = aH, a5.onBlur = aG));
            let a6 = h.useMemo(() => {
                    var a;
                    let b = [{
                        name: "arrow",
                        enabled: !!aj,
                        options: {
                            element: aj,
                            padding: 4
                        }
                    }];
                    return null != (a = Z.popperOptions) && a.modifiers && (b = b.concat(Z.popperOptions.modifiers)), (0, l._)({}, Z.popperOptions, {
                        modifiers: b
                    })
                }, [aj, Z]),
                a7 = (0, l._)({}, D, {
                    isRtl: ag,
                    arrow: E,
                    disableInteractive: am,
                    placement: X,
                    PopperComponentProp: Y,
                    touch: al.current
                }),
                a8 = (a => {
                    let {
                        classes: b,
                        disableInteractive: c,
                        arrow: d,
                        touch: e,
                        placement: f
                    } = a, g = {
                        popper: ["popper", !c && "popperInteractive", d && "popperArrow"],
                        tooltip: ["tooltip", d && "tooltipArrow", e && "touch", "tooltipPlacement".concat((0, k.a)(f.split("-")[0]))],
                        arrow: ["arrow"]
                    };
                    return (0, m.a)(g, aV, b)
                })(a7),
                a9 = null != (c = null != (d = _.popper) ? d : G.Popper) ? c : aY,
                ba = null != (e = null != (f = null != (g = _.transition) ? g : G.Transition) ? f : ab) ? e : aT.G,
                bb = null != (i = null != (j = _.tooltip) ? j : G.Tooltip) ? i : aZ,
                bc = null != (o = null != (q = _.arrow) ? q : G.Arrow) ? o : a$,
                bd = (0, aU.a)(a9, (0, l._)({}, Z, null != (r = $.popper) ? r : H.popper, {
                    className: (0, m.c)(a8.popper, null == Z ? void 0 : Z.className, null == (t = null != (u = $.popper) ? u : H.popper) ? void 0 : t.className)
                }), a7),
                be = (0, aU.a)(ba, (0, l._)({}, ac, null != (w = $.transition) ? w : H.transition), a7),
                bf = (0, aU.a)(bb, (0, l._)({}, null != (x = $.tooltip) ? x : H.tooltip, {
                    className: (0, m.c)(a8.tooltip, null == (y = null != (z = $.tooltip) ? z : H.tooltip) ? void 0 : y.className)
                }), a7),
                bg = (0, aU.a)(bc, (0, l._)({}, null != (A = $.arrow) ? A : H.arrow, {
                    className: (0, m.c)(a8.arrow, null == (B = null != (C = $.arrow) ? C : H.arrow) ? void 0 : B.className)
                }), a7);
            return (0, p.jsxs)(h.Fragment, {
                children: [h.cloneElement(ae, a4), (0, p.jsx)(a9, (0, l._)({
                    as: null != Y ? Y : aL,
                    placement: X,
                    anchorEl: Q ? {
                        getBoundingClientRect: () => ({
                            top: a1.y,
                            left: a1.x,
                            right: a1.x,
                            bottom: a1.y,
                            width: 0,
                            height: 0
                        })
                    } : ah,
                    popperRef: aK,
                    open: !!ah && at,
                    id: au,
                    transition: !0
                }, a5, bd, {
                    popperOptions: a6,
                    children: a => {
                        let {
                            TransitionProps: b
                        } = a;
                        return (0, p.jsx)(ba, (0, l._)({
                            timeout: af.transitions.duration.shorter
                        }, b, be, {
                            children: (0, p.jsxs)(bb, (0, l._)({}, bf, {
                                children: [aa, E ? (0, p.jsx)(bc, (0, l._)({}, bg, {
                                    ref: ak
                                })) : null]
                            }))
                        }))
                    }
                }))]
            })
        });
        var a4 = (0, i.f)({
                name: "Tooltip"
            })(function(a) {
                return {
                    tooltip: (0, g._)({
                        color: a.palette.content.inverse,
                        backgroundColor: a.palette.actionV2.primary.fill
                    }, a.typography.tooltip),
                    arrow: {
                        color: a.palette.actionV2.primary.fill
                    }
                }
            }),
            a5 = (0, h.forwardRef)(function(a, b) {
                var c = a.classes,
                    d = a.className,
                    e = (0, g.a)(a, ["classes", "className"]),
                    f = a4(void 0, {
                        props: {
                            classes: (0, j.f)(c, d)
                        }
                    });
                return h.default.createElement(a3, (0, g._)({}, e, {
                    classes: f.classes,
                    ref: b
                }))
            });
        a.s(["f", 0, a5], 779767)
    }, 676061, 759815, a => {
        let b, c, d, e, f, g;
        var h = a.i(225226),
            i = a.i(643766),
            j = a.i(231543),
            k = a.i(130933),
            l = a.i(527100),
            m = a.i(433659),
            n = a.i(179183),
            o = a.i(365434),
            p = a.i(415014),
            q = a.i(677484),
            r = a.i(785517),
            s = a.i(268953),
            t = a.i(397439);

        function u() {
            let a = (0, l._)(["\n  0% {\n    left: -35%;\n    right: 100%;\n  }\n\n  60% {\n    left: 100%;\n    right: -90%;\n  }\n\n  100% {\n    left: 100%;\n    right: -90%;\n  }\n"]);
            return u = function() {
                return a
            }, a
        }

        function v() {
            let a = (0, l._)(["\n  0% {\n    left: -200%;\n    right: 100%;\n  }\n\n  60% {\n    left: 107%;\n    right: -8%;\n  }\n\n  100% {\n    left: 107%;\n    right: -8%;\n  }\n"]);
            return v = function() {
                return a
            }, a
        }

        function w() {
            let a = (0, l._)(["\n  0% {\n    opacity: 1;\n    background-position: 0 -23px;\n  }\n\n  60% {\n    opacity: 0;\n    background-position: 0 -23px;\n  }\n\n  100% {\n    opacity: 1;\n    background-position: -200px -23px;\n  }\n"]);
            return w = function() {
                return a
            }, a
        }

        function x() {
            let a = (0, l._)(["\n    animation: ", " 3s infinite linear;\n  "]);
            return x = function() {
                return a
            }, a
        }

        function y() {
            let a = (0, l._)(["\n      width: auto;\n      animation: ", " 2.1s cubic-bezier(0.65, 0.815, 0.735, 0.395) infinite;\n    "]);
            return y = function() {
                return a
            }, a
        }

        function z() {
            let a = (0, l._)(["\n      width: auto;\n      animation: ", " 2.1s cubic-bezier(0.165, 0.84, 0.44, 1) 1.15s infinite;\n    "]);
            return z = function() {
                return a
            }, a
        }

        function A(a) {
            return (0, m.g)("MuiLinearProgress", a)
        }(0, q.g)("MuiLinearProgress", ["root", "colorPrimary", "colorSecondary", "determinate", "indeterminate", "buffer", "query", "dashed", "dashedColorPrimary", "dashedColorSecondary", "bar", "barColorPrimary", "barColorSecondary", "bar1Indeterminate", "bar1Determinate", "bar1Buffer", "bar2Indeterminate", "bar2Buffer"]);
        let B = ["className", "color", "value", "valueBuffer", "variant"],
            C = (0, t.q)(b || (b = u())),
            D = (0, t.q)(c || (c = v())),
            E = (0, t.q)(d || (d = w())),
            F = (a, b) => "inherit" === b ? "currentColor" : a.vars ? a.vars.palette.LinearProgress["".concat(b, "Bg")] : "light" === a.palette.mode ? (0, m.l)(a.palette[b].main, .62) : (0, m.j)(a.palette[b].main, .5),
            G = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, b["color".concat((0, m.a)(c.color))], b[c.variant]]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    position: "relative",
                    overflow: "hidden",
                    display: "block",
                    height: 4,
                    zIndex: 0,
                    "@media print": {
                        colorAdjust: "exact"
                    },
                    backgroundColor: F(c, b.color)
                }, "inherit" === b.color && "buffer" !== b.variant && {
                    backgroundColor: "none",
                    "&::before": {
                        content: '""',
                        position: "absolute",
                        left: 0,
                        top: 0,
                        right: 0,
                        bottom: 0,
                        backgroundColor: "currentColor",
                        opacity: .3
                    }
                }, "buffer" === b.variant && {
                    backgroundColor: "transparent"
                }, "query" === b.variant && {
                    transform: "rotate(180deg)"
                })
            }),
            H = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Dashed",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.dashed, b["dashedColor".concat((0, m.a)(c.color))]]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a, d = F(c, b.color);
                return (0, n._)({
                    position: "absolute",
                    marginTop: 0,
                    height: "100%",
                    width: "100%"
                }, "inherit" === b.color && {
                    opacity: .3
                }, {
                    backgroundImage: "radial-gradient(".concat(d, " 0%, ").concat(d, " 16%, transparent 42%)"),
                    backgroundSize: "10px 10px",
                    backgroundPosition: "0 -23px"
                })
            }, (0, t.m)(e || (e = x()), E)),
            I = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Bar1",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.bar, b["barColor".concat((0, m.a)(c.color))], ("indeterminate" === c.variant || "query" === c.variant) && b.bar1Indeterminate, "determinate" === c.variant && b.bar1Determinate, "buffer" === c.variant && b.bar1Buffer]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    width: "100%",
                    position: "absolute",
                    left: 0,
                    bottom: 0,
                    top: 0,
                    transition: "transform 0.2s linear",
                    transformOrigin: "left",
                    backgroundColor: "inherit" === b.color ? "currentColor" : (c.vars || c).palette[b.color].main
                }, "determinate" === b.variant && {
                    transition: "transform .4s linear"
                }, "buffer" === b.variant && {
                    zIndex: 1,
                    transition: "transform .4s linear"
                })
            }, a => {
                let {
                    ownerState: b
                } = a;
                return ("indeterminate" === b.variant || "query" === b.variant) && (0, t.m)(f || (f = y()), C)
            }),
            J = (0, o.s)("span", {
                name: "MuiLinearProgress",
                slot: "Bar2",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.bar, b["barColor".concat((0, m.a)(c.color))], ("indeterminate" === c.variant || "query" === c.variant) && b.bar2Indeterminate, "buffer" === c.variant && b.bar2Buffer]
                }
            })(a => {
                let {
                    ownerState: b,
                    theme: c
                } = a;
                return (0, n._)({
                    width: "100%",
                    position: "absolute",
                    left: 0,
                    bottom: 0,
                    top: 0,
                    transition: "transform 0.2s linear",
                    transformOrigin: "left"
                }, "buffer" !== b.variant && {
                    backgroundColor: "inherit" === b.color ? "currentColor" : (c.vars || c).palette[b.color].main
                }, "inherit" === b.color && {
                    opacity: .3
                }, "buffer" === b.variant && {
                    backgroundColor: F(c, b.color),
                    transition: "transform .4s linear"
                })
            }, a => {
                let {
                    ownerState: b
                } = a;
                return ("indeterminate" === b.variant || "query" === b.variant) && (0, t.m)(g || (g = z()), D)
            }),
            K = i.forwardRef(function(a, b) {
                let c = (0, s.u)({
                        props: a,
                        name: "MuiLinearProgress"
                    }),
                    {
                        className: d,
                        color: e = "primary",
                        value: f,
                        valueBuffer: g,
                        variant: h = "indeterminate"
                    } = c,
                    i = (0, m._)(c, B),
                    j = (0, n._)({}, c, {
                        color: e,
                        variant: h
                    }),
                    k = (a => {
                        let {
                            classes: b,
                            variant: c,
                            color: d
                        } = a, e = {
                            root: ["root", "color".concat((0, m.a)(d)), c],
                            dashed: ["dashed", "dashedColor".concat((0, m.a)(d))],
                            bar1: ["bar", "barColor".concat((0, m.a)(d)), ("indeterminate" === c || "query" === c) && "bar1Indeterminate", "determinate" === c && "bar1Determinate", "buffer" === c && "bar1Buffer"],
                            bar2: ["bar", "buffer" !== c && "barColor".concat((0, m.a)(d)), "buffer" === c && "color".concat((0, m.a)(d)), ("indeterminate" === c || "query" === c) && "bar2Indeterminate", "buffer" === c && "bar2Buffer"]
                        };
                        return (0, o.a)(e, A, b)
                    })(j),
                    l = (0, p.u)(),
                    q = {},
                    t = {},
                    u = {};
                if (("determinate" === h || "buffer" === h) && void 0 !== f) {
                    q["aria-valuenow"] = Math.round(f), q["aria-valuemin"] = 0, q["aria-valuemax"] = 100;
                    let a = f - 100;
                    l && (a = -a), t.transform = "translateX(".concat(a, "%)")
                }
                if ("buffer" === h && void 0 !== g) {
                    let a = (g || 0) - 100;
                    l && (a = -a), u.transform = "translateX(".concat(a, "%)")
                }
                return (0, r.jsxs)(G, (0, n._)({
                    className: (0, o.c)(k.root, d),
                    ownerState: j,
                    role: "progressbar"
                }, q, {
                    ref: b
                }, i, {
                    children: ["buffer" === h ? (0, r.jsx)(H, {
                        className: k.dashed,
                        ownerState: j
                    }) : null, (0, r.jsx)(I, {
                        className: k.bar1,
                        ownerState: j,
                        style: t
                    }), "determinate" === h ? null : (0, r.jsx)(J, {
                        className: k.bar2,
                        ownerState: j,
                        style: u
                    })]
                }))
            });
        a.s(["M", 0, K], 759815);
        var L = (0, j.f)({
                name: "LinearProgress"
            })(function(a) {
                var b = a.palette.components.divider;
                return {
                    colorSecondary: {
                        backgroundColor: b
                    },
                    buffer: {
                        backgroundColor: "transparent"
                    },
                    dashedColorSecondary: {
                        backgroundImage: "linear-gradient(to right, ".concat(b, ", ").concat(b, " 50%, transparent 50%, transparent 100%)")
                    },
                    dashedColorPrimary: {
                        backgroundImage: "linear-gradient(to right, ".concat(a.palette.actionV2.primaryBrand.fill, ", ").concat(a.palette.actionV2.primaryBrand.fill, " 50%, transparent 50%, transparent 100%)")
                    },
                    colorPrimary: {
                        backgroundColor: a.palette.components.linearProgress.backgroundSecondary
                    }
                }
            }),
            M = (0, i.forwardRef)(function(a, b) {
                var c = a.classes,
                    d = a.className,
                    e = (0, h.a)(a, ["classes", "className"]),
                    f = L(void 0, {
                        props: {
                            classes: (0, k.f)(c, d)
                        }
                    });
                return i.default.createElement(K, (0, h._)({}, e, {
                    classes: f.classes,
                    ref: b
                }))
            });
        a.s(["f", 0, M], 676061)
    }, 775444, a => {
        var b = a.i(869702);
        a.s(["f", () => b.pE])
    }, 215680, 386877, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(927828),
            g = a.i(190663);
        a.i(785517);
        var h = (0, d.f)({
                name: "IconButton"
            })(function(a, c) {
                var d, e, h, i, j, k, l, m, n, o, p = c.color,
                    q = c.variant,
                    r = {
                        color: a.palette.actionV2.primaryBrand.fill
                    },
                    s = {
                        color: a.palette.content.standard
                    },
                    t = {
                        color: a.palette.content.alert.important
                    };
                return "contained" === q && (Object.assign(r, ((d = {
                    color: a.palette.content.static.light,
                    backgroundColor: a.palette.actionV2.primaryBrand.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.primaryBrand.containedHoverFocus
                }, d)), Object.assign(s, ((e = {
                    color: a.palette.content.inverse,
                    backgroundColor: a.palette.actionV2.primary.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.primary.containedHoverFocus
                }, e)), Object.assign(t, ((h = {
                    color: a.palette.content.static.light,
                    backgroundColor: a.palette.actionV2.important.fill
                })["&:hover, &.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.actionV2.important.containedHoverFocus
                }, h))), "onMediaLight" === p || "onMediaDark" === p ? ((i = {
                    backdropFilter: "blur(5px)",
                    "-webkit-backdrop-filter": "blur(5px)",
                    color: a.palette.content.static.light,
                    backgroundColor: "transparent",
                    "&:hover": {
                        backgroundColor: a.palette.components.mediaButtons[p].hover
                    }
                })["&.".concat(f.b.focusVisible)] = {
                    zIndex: 0,
                    backgroundColor: a.palette.components.mediaButtons[p].focus
                }, i["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    zIndex: -1,
                    color: a.palette.components.mediaButtons[p].focus
                }, i["&.".concat(g.i.disabled)] = {
                    color: a.palette.states.disabled
                }, o = i, "contained" === q && Object.assign(o, ((j = {
                    backgroundColor: a.palette.components.mediaButtons[p].fill
                })["&.".concat(g.i.disabled)] = (0, b._)((0, b._)({}, o["&.".concat(g.i.disabled)]), {
                    backgroundColor: a.palette.components.mediaButtons[p].fill
                }), j))) : ((k = {})["&.".concat(f.b.focusVisible)] = {
                    zIndex: 0
                }, k["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    zIndex: -1
                }, k["&.".concat(g.i.disabled)] = {
                    color: a.palette.states.disabled
                }, o = k, "default" === p && Object.assign(o, ((l = {
                    color: a.palette.states.active,
                    "&:hover": {
                        color: a.palette.content.standard,
                        backgroundColor: a.palette.states.hover
                    }
                })["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    color: a.palette.content.standard,
                    backgroundColor: a.palette.states.focus
                }, l)), "contained" === q && Object.assign(o, ((m = {
                    backgroundColor: a.palette.actionV2.secondary.fill,
                    "&:hover": (0, b._)((0, b._)({}, o["&:hover"]), {
                        backgroundColor: a.palette.actionV2.secondary.containedHoverFocus
                    })
                })["&.".concat(g.i.disabled)] = (0, b._)((0, b._)({}, o["&.".concat(g.i.disabled)]), {
                    backgroundColor: a.palette.states.disabledBackground
                }), m)), "outlined" === q && Object.assign(o, (0, b._)((0, b._)({}, a.border.radius.circle), ((n = {
                    border: "1px solid ".concat(a.palette.surface.outline),
                    "&:hover": (0, b._)((0, b._)({}, o["&:hover"]), {
                        backgroundColor: a.palette.states.hover
                    })
                })["&.".concat(f.b.focusVisible, " .").concat(f.t.root)] = {
                    backgroundColor: a.palette.states.focus
                }, n)))), {
                    root: o,
                    colorPrimary: r,
                    colorSecondary: s,
                    colorError: t,
                    sizeSmall: {
                        padding: 4
                    }
                }
            }),
            i = (0, c.forwardRef)(function(a, d) {
                var f = a.children,
                    i = a.classes,
                    j = a.className,
                    k = a.color,
                    l = void 0 === k ? "primary" : k,
                    m = a.variant,
                    n = (0, b.a)(a, ["children", "classes", "className", "color", "variant"]),
                    o = h({
                        color: l,
                        variant: void 0 === m ? "default" : m
                    }, {
                        props: {
                            classes: (0, e.f)(i, j)
                        }
                    }),
                    p = "onMediaLight" === l || "onMediaDark" === l ? "default" : l;
                return c.default.createElement(g.I, (0, b._)({}, n, {
                    classes: o.classes,
                    color: p,
                    ref: d
                }), f)
            });
        a.s(["f", 0, i], 386877), a.s(["f", 0, i], 215680)
    }, 581577, 532308, a => {
        let b;
        var c = a.i(643766),
            d = a.i(252842),
            e = a.i(67243),
            f = a.i(870999),
            g = a.i(47277),
            h = a.i(676061),
            i = a.i(215680),
            j = a.i(828200),
            k = a.i(433285),
            l = a.i(148792),
            m = a.i(415858),
            n = function(a, b) {
                return (n = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function o(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            n(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function p(a, b, c, d) {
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

        function q(a, b) {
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

        function r(a, b) {
            return null == a ? a : {
                id: a.id,
                type: a.type
            }
        }

        function s(a) {
            var b;
            return null == (b = a) ? b : {
                ids: b.ids
            }
        }

        function t(a) {
            if (void 0 !== a) return null === a ? null : {
                ids: a.ids
            }
        }

        function u(a) {
            var b;
            return null == (b = a) ? b : {
                owner: r(b.owner),
                resources: (0, m.A)(b.resources, s)
            }
        }

        function v(a) {
            if (void 0 !== a) return null === a ? null : {
                owner: function(a) {
                    if (void 0 !== a) return null === a ? null : {
                        id: a.id,
                        type: a.type
                    }
                }(a.owner),
                resources: (0, m.A)(a.resources, t)
            }
        }

        function w(a) {
            return a
        }

        function x(a) {
            return a
        }

        function y(a) {
            return a
        }

        function z(a) {
            return a
        }

        function A(a) {
            var b;
            return null == (b = a) ? b : {
                scopeType: b.scopeType,
                operations: b.operations
            }
        }

        function B(a) {
            if (void 0 !== a) return null === a ? null : {
                scopeType: a.scopeType,
                operations: a.operations
            }
        }

        function C(a, b) {
            return null == a ? a : {
                requestedCategory: (0, m.u)(a, "requestedCategory") ? a.requestedCategory : void 0,
                videoUri: (0, m.u)(a, "videoUri") ? a.videoUri : void 0,
                categoryJustification: (0, m.u)(a, "categoryJustification") ? a.categoryJustification : void 0
            }
        }

        function D(a, b) {
            return null == a ? a : {
                lastApprovedVersionNumber: (0, m.u)(a, "lastApprovedVersionNumber") ? a.lastApprovedVersionNumber : void 0,
                versionNumber: a.versionNumber,
                isInReview: a.isInReview
            }
        }

        function E(a) {
            var b;
            return null == (b = a) ? b : {
                redirectUris: b.redirectUris,
                allowedScopes: b.allowedScopes.map(A),
                versionInfo: D(b.versionInfo),
                isBanned: b.isBanned,
                createdUtc: new Date(b.createdUtc),
                updatedUtc: new Date(b.updatedUtc),
                reviewSubmission: (0, m.u)(b, "reviewSubmission") ? C(b.reviewSubmission) : void 0,
                applicationId: b.applicationId,
                owner: r(b.owner),
                name: b.name,
                summary: b.summary,
                tosUri: (0, m.u)(b, "tosUri") ? b.tosUri : void 0,
                privacyUri: (0, m.u)(b, "privacyUri") ? b.privacyUri : void 0,
                entryPointUri: (0, m.u)(b, "entryPointUri") ? b.entryPointUri : void 0,
                imageAssetId: (0, m.u)(b, "imageAssetId") ? b.imageAssetId : void 0,
                isFirstParty: (0, m.u)(b, "isFirstParty") ? b.isFirstParty : void 0
            }
        }

        function F(a, b) {
            return null == a ? a : {
                applications: a.applications.map(E),
                nextPageCursor: (0, m.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
            }
        }

        function G(a) {
            var b, c;
            return null == (b = a) ? b : {
                authorizationId: b.authorizationId,
                application: null == (c = b.application) ? c : {
                    applicationId: c.applicationId,
                    owner: r(c.owner),
                    name: c.name,
                    summary: c.summary,
                    tosUri: (0, m.u)(c, "tosUri") ? c.tosUri : void 0,
                    privacyUri: (0, m.u)(c, "privacyUri") ? c.privacyUri : void 0,
                    entryPointUri: (0, m.u)(c, "entryPointUri") ? c.entryPointUri : void 0,
                    imageAssetId: (0, m.u)(c, "imageAssetId") ? c.imageAssetId : void 0,
                    isFirstParty: (0, m.u)(c, "isFirstParty") ? c.isFirstParty : void 0
                },
                scopes: b.scopes.map(A),
                resourceInfo: b.resourceInfo.map(u),
                createdUtc: new Date(b.createdUtc),
                refreshedUtc: new Date(b.refreshedUtc)
            }
        }

        function H(a, b) {
            return null == a ? a : {
                applicationSecret: a.applicationSecret,
                redirectUris: a.redirectUris,
                allowedScopes: a.allowedScopes.map(A),
                versionInfo: D(a.versionInfo),
                isBanned: a.isBanned,
                createdUtc: new Date(a.createdUtc),
                updatedUtc: new Date(a.updatedUtc),
                reviewSubmission: (0, m.u)(a, "reviewSubmission") ? C(a.reviewSubmission) : void 0,
                applicationId: a.applicationId,
                owner: r(a.owner),
                name: a.name,
                summary: a.summary,
                tosUri: (0, m.u)(a, "tosUri") ? a.tosUri : void 0,
                privacyUri: (0, m.u)(a, "privacyUri") ? a.privacyUri : void 0,
                entryPointUri: (0, m.u)(a, "entryPointUri") ? a.entryPointUri : void 0,
                imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0,
                isFirstParty: (0, m.u)(a, "isFirstParty") ? a.isFirstParty : void 0
            }
        }

        function I(a, b) {
            return null == a ? a : {
                resourceInfos: a.resource_infos.map(u)
            }
        }

        function J(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function K(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function L(a) {
            var b;
            return null == (b = a) ? b : {
                scopeType: b.scopeType,
                operation: b.operation,
                targetType: (0, m.u)(b, "targetType") ? b.targetType : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                riskLevel: (0, m.u)(b, "riskLevel") ? b.riskLevel : void 0,
                groupAllowed: (0, m.u)(b, "groupAllowed") ? b.groupAllowed : void 0,
                firstPartyOAuthOnly: (0, m.u)(b, "firstPartyOAuthOnly") ? b.firstPartyOAuthOnly : void 0,
                categories: (0, m.u)(b, "categories") ? b.categories : void 0
            }
        }

        function M(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function N(a) {
            return a
        }

        function O(a) {
            return a
        }

        function P(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                descriptionTranslationKey: (0, m.u)(b, "descriptionTranslationKey") ? b.descriptionTranslationKey : void 0,
                riskLevel: (0, m.u)(b, "riskLevel") ? b.riskLevel : void 0
            }
        }

        function Q(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                environments: (0, m.u)(b, "environments") ? null === b.environments ? null : b.environments.map(O) : void 0,
                targetType: (0, m.u)(b, "targetType") ? b.targetType : void 0,
                operations: b.operations,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                product: (0, m.u)(b, "product") ? b.product : void 0,
                operationOverrides: b.operationOverrides.map(P),
                authenticationSystems: b.authenticationSystems.map(N),
                groupAllowedOperations: (0, m.u)(b, "groupAllowedOperations") ? b.groupAllowedOperations : void 0
            }
        }

        function R(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                type: b.type,
                constraints: b.constraints,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function S(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                requiredParts: b.requiredParts,
                optionalParts: b.optionalParts,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function T(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0,
                product: (0, m.u)(b, "product") ? b.product : void 0
            }
        }

        function U(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                type: (0, m.u)(b, "type") ? b.type : void 0,
                constraints: (0, m.u)(b, "constraints") ? b.constraints : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function V(a) {
            var b;
            return null == (b = a) ? b : {
                name: b.name,
                requiredParts: (0, m.u)(b, "requiredParts") ? b.requiredParts : void 0,
                optionalParts: (0, m.u)(b, "optionalParts") ? b.optionalParts : void 0,
                translationKey: (0, m.u)(b, "translationKey") ? b.translationKey : void 0
            }
        }

        function W(a) {
            var b;
            return null == (b = a) ? b : {
                id: b.id,
                agreementType: b.agreementType,
                clientType: b.clientType,
                regulationType: b.regulationType,
                displayUrl: b.displayUrl
            }
        }

        function X(a) {
            if (void 0 !== a) return null === a ? null : {
                name: a.name,
                summary: a.summary,
                redirectUris: a.redirectUris,
                allowedScopes: void 0 === a.allowedScopes ? void 0 : null === a.allowedScopes ? null : a.allowedScopes.map(B),
                tosUri: a.tosUri,
                privacyUri: a.privacyUri,
                entryPointUri: a.entryPointUri
            }
        }

        function Y(a) {
            var b;
            return null == (b = a) ? b : {
                alg: b.alg,
                enc: (0, m.u)(b, "enc") ? b.enc : void 0,
                kty: b.kty,
                kid: b.kid,
                use: b.use,
                n: (0, m.u)(b, "n") ? b.n : void 0,
                e: (0, m.u)(b, "e") ? b.e : void 0,
                d: (0, m.u)(b, "d") ? b.d : void 0,
                p: (0, m.u)(b, "p") ? b.p : void 0,
                q: (0, m.u)(b, "q") ? b.q : void 0,
                dp: (0, m.u)(b, "dp") ? b.dp : void 0,
                dq: (0, m.u)(b, "dq") ? b.dq : void 0,
                qi: (0, m.u)(b, "qi") ? b.qi : void 0,
                crv: (0, m.u)(b, "crv") ? b.crv : void 0,
                x: (0, m.u)(b, "x") ? b.x : void 0,
                y: (0, m.u)(b, "y") ? b.y : void 0,
                k: (0, m.u)(b, "k") ? b.k : void 0
            }
        }

        function Z(a, b) {
            return null == a ? a : {
                keys: a.keys.map(Y)
            }
        }
        var $ = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.applicationCreateApplicationForGroupRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new m.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling applicationCreateApplicationForGroup.");
                                    if (null === a.applicationCreateApplicationForUserRequest || void 0 === a.applicationCreateApplicationForUserRequest) throw new m.w("applicationCreateApplicationForUserRequest", "Required parameter requestParameters.applicationCreateApplicationForUserRequest was null or undefined when calling applicationCreateApplicationForGroup.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/groups/{groupId}/applications".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/applications",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: X(a.applicationCreateApplicationForUserRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return H(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForGroup = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationCreateApplicationForGroupRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForUserRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new m.w("userId", "Required parameter requestParameters.userId was null or undefined when calling applicationCreateApplicationForUser.");
                                    if (null === a.applicationCreateApplicationForUserRequest || void 0 === a.applicationCreateApplicationForUserRequest) throw new m.w("applicationCreateApplicationForUserRequest", "Required parameter requestParameters.applicationCreateApplicationForUserRequest was null or undefined when calling applicationCreateApplicationForUser.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/users/{userId}/applications".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/applications",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: X(a.applicationCreateApplicationForUserRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return H(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationCreateApplicationForUser = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationCreateApplicationForUserRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationDeleteApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationDeleteApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationDeleteApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationDeleteApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationGetApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return E(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationGetApplicationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationManagementMetadataRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/metadata",
                                        schemaPath: "/v1/applications/metadata",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            isCreateUserApplicationsAllowed: a.isCreateUserApplicationsAllowed,
                                            isViewUserApplicationsAllowed: a.isViewUserApplicationsAllowed,
                                            isUpdateUserApplicationsAllowed: a.isUpdateUserApplicationsAllowed,
                                            isDeleteUserApplicationsAllowed: a.isDeleteUserApplicationsAllowed,
                                            actions: a.actions.map(w),
                                            minNameLength: a.minNameLength,
                                            maxNameLength: a.maxNameLength,
                                            maxSummaryLength: a.maxSummaryLength,
                                            maxRedirectUriCount: a.maxRedirectUriCount,
                                            maxRedirectUriLength: a.maxRedirectUriLength,
                                            maxActiveApplications: a.maxActiveApplications,
                                            maxVideoUriLength: a.maxVideoUriLength,
                                            maxCategoryJustificationLength: a.maxCategoryJustificationLength
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationGetApplicationManagementMetadata = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationGetApplicationManagementMetadataRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForGroupRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.groupId || void 0 === a.groupId) throw new m.w("groupId", "Required parameter requestParameters.groupId was null or undefined when calling applicationListApplicationsForGroup.");
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/groups/{groupId}/applications".replace("{".concat("groupId", "}"), encodeURIComponent(String(a.groupId))),
                                        schemaPath: "/v1/groups/{groupId}/applications",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return F(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForGroup = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationListApplicationsForGroupRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForUserRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.userId || void 0 === a.userId) throw new m.w("userId", "Required parameter requestParameters.userId was null or undefined when calling applicationListApplicationsForUser.");
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/users/{userId}/applications".replace("{".concat("userId", "}"), encodeURIComponent(String(a.userId))),
                                        schemaPath: "/v1/users/{userId}/applications",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return F(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationListApplicationsForUser = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationListApplicationsForUserRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationPrivatizeApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationPrivatizeApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/privatize".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/privatize",
                                        method: "PATCH",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationPrivatizeApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationPrivatizeApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationPublishApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationPublishApplication.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/publish".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/publish",
                                        method: "PATCH",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationPublishApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationPublishApplicationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationRegenerateApplicationSecretRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationRegenerateApplicationSecret.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}/secret".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/secret",
                                        method: "POST",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            applicationSecret: a.applicationSecret
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationRegenerateApplicationSecret = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationRegenerateApplicationSecretRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationUpdateApplicationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationUpdateApplication.");
                                    if (null === a.applicationUpdateApplicationRequest || void 0 === a.applicationUpdateApplicationRequest) throw new m.w("applicationUpdateApplicationRequest", "Required parameter requestParameters.applicationUpdateApplicationRequest was null or undefined when calling applicationUpdateApplication.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/{applicationId}".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}",
                                        method: "PATCH",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                name: a.name,
                                                summary: a.summary,
                                                redirectUris: a.redirectUris,
                                                allowedScopes: void 0 === a.allowedScopes ? void 0 : null === a.allowedScopes ? null : a.allowedScopes.map(B),
                                                tosUri: a.tosUri,
                                                privacyUri: a.privacyUri,
                                                entryPointUri: a.entryPointUri,
                                                reviewSubmission: function(a) {
                                                    if (void 0 !== a) return null === a ? null : {
                                                        requestedCategory: a.requestedCategory,
                                                        videoUri: a.videoUri,
                                                        categoryJustification: a.categoryJustification
                                                    }
                                                }(a.reviewSubmission)
                                            }
                                        }(a.applicationUpdateApplicationRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return E(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationUpdateApplication = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationUpdateApplicationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationUploadApplicationImageRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e, f;
                        return q(this, function(g) {
                            switch (g.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling applicationUploadApplicationImage.");
                                    if (null === a.imageFile || void 0 === a.imageFile) throw new m.w("imageFile", "Required parameter requestParameters.imageFile was null or undefined when calling applicationUploadApplicationImage.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), e = (0, m.I)([{
                                        contentType: "multipart/form-data"
                                    }]) ? new FormData : new URLSearchParams, void 0 !== a.imageFile && e.append("imageFile", a.imageFile), [4, this.request({
                                        path: "/v1/applications/{applicationId}/image".replace("{".concat("applicationId", "}"), encodeURIComponent(String(a.applicationId))),
                                        schemaPath: "/v1/applications/{applicationId}/image",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: e
                                    }, b)];
                                case 1:
                                    return f = g.sent(), [2, new m.H(f, function(a) {
                                        return null == a ? a : {
                                            imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.applicationUploadApplicationImage = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationUploadApplicationImageRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationNameRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.name || void 0 === a.name) throw new m.w("name", "Required parameter requestParameters.name was null or undefined when calling applicationValidateApplicationName.");
                                    return c = {}, void 0 !== a.name && (c.name = a.name), void 0 !== a.applicationId && (c.applicationId = a.applicationId), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/names/validate",
                                        schemaPath: "/v1/applications/names/validate",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationName = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationValidateApplicationNameRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationSummaryRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.summary || void 0 === a.summary) throw new m.w("summary", "Required parameter requestParameters.summary was null or undefined when calling applicationValidateApplicationSummary.");
                                    return c = {}, void 0 !== a.summary && (c.summary = a.summary), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/applications/summary/validate",
                                        schemaPath: "/v1/applications/summary/validate",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.applicationValidateApplicationSummary = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.applicationValidateApplicationSummaryRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b
            }(m._),
            _ = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.authorizationDeleteAuthorizationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.authorizationId || void 0 === a.authorizationId) throw new m.w("authorizationId", "Required parameter requestParameters.authorizationId was null or undefined when calling authorizationDeleteAuthorization.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/{authorizationId}".replace("{".concat("authorizationId", "}"), encodeURIComponent(String(a.authorizationId))),
                                        schemaPath: "/v1/authorizations/{authorizationId}",
                                        method: "DELETE",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.authorizationDeleteAuthorization = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationDeleteAuthorizationRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.authorizationId || void 0 === a.authorizationId) throw new m.w("authorizationId", "Required parameter requestParameters.authorizationId was null or undefined when calling authorizationGetAuthorization.");
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/{authorizationId}".replace("{".concat("authorizationId", "}"), encodeURIComponent(String(a.authorizationId))),
                                        schemaPath: "/v1/authorizations/{authorizationId}",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return G(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorization = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationGetAuthorizationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationResourcesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.applicationId || void 0 === a.applicationId) throw new m.w("applicationId", "Required parameter requestParameters.applicationId was null or undefined when calling authorizationGetAuthorizationResources.");
                                    if (null === a.partialScopes || void 0 === a.partialScopes) throw new m.w("partialScopes", "Required parameter requestParameters.partialScopes was null or undefined when calling authorizationGetAuthorizationResources.");
                                    return c = {}, void 0 !== a.applicationId && (c.applicationId = a.applicationId), void 0 !== a.partialScopes && (c.partialScopes = a.partialScopes), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/resources",
                                        schemaPath: "/v1/authorizations/resources",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return I(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationGetAuthorizationResources = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationGetAuthorizationResourcesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.authorizationListAuthorizationsRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.limit && (c.limit = a.limit), void 0 !== a.sortOrder && (c.sortOrder = a.sortOrder), void 0 !== a.cursor && (c.cursor = a.cursor), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations",
                                        schemaPath: "/v1/authorizations",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            authorizations: a.authorizations.map(G),
                                            nextPageCursor: (0, m.u)(a, "nextPageCursor") ? a.nextPageCursor : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.authorizationListAuthorizations = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.authorizationListAuthorizationsRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._),
            aa = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                o(b, a), b.prototype.certificateGetAccessTokenCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certificates/access-tokens",
                                        schemaPath: "/v1/certificates/access-tokens",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetAccessTokenCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetAccessTokenCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.certificateGetDefaultCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certs",
                                        schemaPath: "/v1/certs",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetDefaultCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetDefaultCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.certificateGetIdentityTokenCertificatesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/certificates/identity-tokens",
                                        schemaPath: "/v1/certificates/identity-tokens",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return Z(a)
                                    })]
                            }
                        })
                    })
                }, b.prototype.certificateGetIdentityTokenCertificates = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.certificateGetIdentityTokenCertificatesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }
            }(m._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.discoveryGetDiscoveryConfigurationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/.well-known/openid-configuration",
                                        schemaPath: "/.well-known/openid-configuration",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            issuer: a.issuer,
                                            authorizationEndpoint: a.authorization_endpoint,
                                            tokenEndpoint: a.token_endpoint,
                                            introspectionEndpoint: a.introspection_endpoint,
                                            revocationEndpoint: a.revocation_endpoint,
                                            resourcesEndpoint: a.resources_endpoint,
                                            userinfoEndpoint: a.userinfo_endpoint,
                                            jwksUri: a.jwks_uri,
                                            registrationEndpoint: a.registration_endpoint,
                                            serviceDocumentation: a.service_documentation,
                                            scopesSupported: a.scopes_supported,
                                            responseTypesSupported: a.response_types_supported,
                                            subjectTypesSupported: a.subject_types_supported,
                                            idTokenSigningAlgValuesSupported: a.id_token_signing_alg_values_supported,
                                            claimsSupported: a.claims_supported,
                                            tokenEndpointAuthMethodsSupported: a.token_endpoint_auth_methods_supported
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.discoveryGetDiscoveryConfiguration = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.discoveryGetDiscoveryConfigurationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._)),
            ab = (function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                o(b, a), b.prototype.externalVerificationSetExternalVerificationTypesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.externalVerificationSetExternalVerificationTypesRequest || void 0 === a.externalVerificationSetExternalVerificationTypesRequest) throw new m.w("externalVerificationSetExternalVerificationTypesRequest", "Required parameter requestParameters.externalVerificationSetExternalVerificationTypesRequest was null or undefined when calling externalVerificationSetExternalVerificationTypes.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/verification-types",
                                        schemaPath: "/v1/verification-types",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                token: a.token
                                            }
                                        }(a.externalVerificationSetExternalVerificationTypesRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.externalVerificationSetExternalVerificationTypes = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.externalVerificationSetExternalVerificationTypesRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }
            }(m._), function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.permissionRequestCreateAuthorizationGrantRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.permissionRequestCreateAuthorizationGrantRequest || void 0 === a.permissionRequestCreateAuthorizationGrantRequest) throw new m.w("permissionRequestCreateAuthorizationGrantRequest", "Required parameter requestParameters.permissionRequestCreateAuthorizationGrantRequest was null or undefined when calling permissionRequestCreateAuthorizationGrant.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations",
                                        schemaPath: "/v1/authorizations",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                clientId: a.clientId,
                                                responseTypes: a.responseTypes.map(z),
                                                redirectUri: a.redirectUri,
                                                scopes: a.scopes.map(B),
                                                state: a.state,
                                                nonce: a.nonce,
                                                codeChallenge: a.codeChallenge,
                                                codeChallengeMethod: a.codeChallengeMethod,
                                                resourceInfos: void 0 === a.resourceInfos ? void 0 : null === a.resourceInfos ? null : a.resourceInfos.map(v)
                                            }
                                        }(a.permissionRequestCreateAuthorizationGrantRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            location: a.location
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateAuthorizationGrant = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestCreateAuthorizationGrantRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateMagicAuthorizationGrantRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.permissionRequestCreateMagicAuthorizationGrantRequest || void 0 === a.permissionRequestCreateMagicAuthorizationGrantRequest) throw new m.w("permissionRequestCreateMagicAuthorizationGrantRequest", "Required parameter requestParameters.permissionRequestCreateMagicAuthorizationGrantRequest was null or undefined when calling permissionRequestCreateMagicAuthorizationGrant.");
                                    return c = {}, (d = {})["Content-Type"] = "application/json-patch+json", void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorizations/magic",
                                        schemaPath: "/v1/authorizations/magic",
                                        method: "POST",
                                        headers: d,
                                        query: c,
                                        body: function(a) {
                                            if (void 0 !== a) return null === a ? null : {
                                                clientId: a.clientId,
                                                scopes: a.scopes.map(B),
                                                nonce: a.nonce
                                            }
                                        }(a.permissionRequestCreateMagicAuthorizationGrantRequest)
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            code: a.code
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestCreateMagicAuthorizationGrant = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestCreateMagicAuthorizationGrantRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.permissionRequestGetAuthorizationEndpointRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.clientId && (c.client_id = a.clientId), void 0 !== a.responseType && (c.response_type = a.responseType), void 0 !== a.redirectUri && (c.redirect_uri = a.redirectUri), void 0 !== a.scope && (c.scope = a.scope), void 0 !== a.state && (c.state = a.state), void 0 !== a.nonce && (c.nonce = a.nonce), void 0 !== a.prompt && (c.prompt = a.prompt), void 0 !== a.codeChallenge && (c.code_challenge = a.codeChallenge), void 0 !== a.codeChallengeMethod && (c.code_challenge_method = a.codeChallengeMethod), void 0 !== a.rlt && (c.rlt = a.rlt), void 0 !== a.studioTraceId && (c.studio_trace_id = a.studioTraceId), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/authorize",
                                        schemaPath: "/v1/authorize",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.V(e)]
                            }
                        })
                    })
                }, b.prototype.permissionRequestGetAuthorizationEndpoint = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestGetAuthorizationEndpointRaw(a, b)];
                                case 1:
                                    return c.sent(), [2]
                            }
                        })
                    })
                }, b.prototype.permissionRequestValidatePermissionRequestRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.clientId || void 0 === a.clientId) throw new m.w("clientId", "Required parameter requestParameters.clientId was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.redirectUri || void 0 === a.redirectUri) throw new m.w("redirectUri", "Required parameter requestParameters.redirectUri was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.scopes || void 0 === a.scopes) throw new m.w("scopes", "Required parameter requestParameters.scopes was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    if (null === a.responseTypes || void 0 === a.responseTypes) throw new m.w("responseTypes", "Required parameter requestParameters.responseTypes was null or undefined when calling permissionRequestValidatePermissionRequest.");
                                    return c = {}, void 0 !== a.clientId && (c.clientId = a.clientId), void 0 !== a.redirectUri && (c.redirectUri = a.redirectUri), void 0 !== a.scopes && (c.scopes = a.scopes), void 0 !== a.responseTypes && (c.responseTypes = a.responseTypes), void 0 !== a.prompts && (c.prompts = a.prompts), void 0 !== a.rlt && (c.rlt = a.rlt), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/permission-request",
                                        schemaPath: "/v1/permission-request",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopes: a.scopes.map(A),
                                            responseTypes: a.responseTypes.map(y),
                                            promptTypes: a.promptTypes.map(x),
                                            userAgreements: a.userAgreements.map(W),
                                            applicationId: a.applicationId,
                                            owner: r(a.owner),
                                            name: a.name,
                                            summary: a.summary,
                                            tosUri: (0, m.u)(a, "tosUri") ? a.tosUri : void 0,
                                            privacyUri: (0, m.u)(a, "privacyUri") ? a.privacyUri : void 0,
                                            entryPointUri: (0, m.u)(a, "entryPointUri") ? a.entryPointUri : void 0,
                                            imageAssetId: (0, m.u)(a, "imageAssetId") ? a.imageAssetId : void 0,
                                            isFirstParty: (0, m.u)(a, "isFirstParty") ? a.isFirstParty : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.permissionRequestValidatePermissionRequest = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        return q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.permissionRequestValidatePermissionRequestRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._)),
            ac = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return o(b, a), b.prototype.scopeGetScopeConfigurationRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, void 0 !== a.returnBetaScopes && (c.returnBetaScopes = a.returnBetaScopes), d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/scope-configuration",
                                        schemaPath: "/v1/scope-configuration",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopeTypes: a.scopeTypes.map(Q),
                                            targetTypes: a.targetTypes.map(S),
                                            targetParts: a.targetParts.map(R),
                                            products: a.products.map(M),
                                            oidcScopes: a.oidcScopes
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopeConfiguration = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.scopeGetScopeConfigurationRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopesRaw = function(a, b) {
                    return p(this, void 0, void 0, function() {
                        var c, d, e;
                        return q(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/scopes",
                                        schemaPath: "/v1/scopes",
                                        method: "GET",
                                        headers: d,
                                        query: c
                                    }, b)];
                                case 1:
                                    return e = f.sent(), [2, new m.H(e, function(a) {
                                        return null == a ? a : {
                                            scopes: a.scopes.map(L),
                                            scopeTypes: a.scopeTypes.map(T),
                                            targetTypes: a.targetTypes.map(V),
                                            targetParts: a.targetParts.map(U),
                                            products: a.products.map(K),
                                            operations: a.operations.map(J),
                                            oidcScopes: a.oidcScopes
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.scopeGetScopes = function() {
                    return p(this, arguments, void 0, function(a, b) {
                        return void 0 === a && (a = {}), q(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.scopeGetScopesRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(m._);
        (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            o(b, a), b.prototype.tokenGetTokenAuthorizationResourcesRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenGetTokenAuthorizationResources.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/resources",
                                    schemaPath: "/v1/token/resources",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return I(a)
                                })]
                        }
                    })
                })
            }, b.prototype.tokenGetTokenAuthorizationResources = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenGetTokenAuthorizationResourcesRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.tokenIntrospectTokenRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenIntrospectToken.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/introspect",
                                    schemaPath: "/v1/token/introspect",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return null == a ? a : {
                                        active: a.active,
                                        jti: (0, m.u)(a, "jti") ? a.jti : void 0,
                                        iss: (0, m.u)(a, "iss") ? a.iss : void 0,
                                        tokenType: (0, m.u)(a, "token_type") ? a.token_type : void 0,
                                        clientId: (0, m.u)(a, "client_id") ? a.client_id : void 0,
                                        aud: (0, m.u)(a, "aud") ? a.aud : void 0,
                                        sub: (0, m.u)(a, "sub") ? a.sub : void 0,
                                        scope: (0, m.u)(a, "scope") ? a.scope : void 0,
                                        exp: (0, m.u)(a, "exp") ? a.exp : void 0,
                                        iat: (0, m.u)(a, "iat") ? a.iat : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.tokenIntrospectToken = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenIntrospectTokenRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.tokenRevokeTokenRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.token || void 0 === a.token) throw new m.w("token", "Required parameter requestParameters.token was null or undefined when calling tokenRevokeToken.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.token && e.append("token", a.token), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token/revoke",
                                    schemaPath: "/v1/token/revoke",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.V(f)]
                        }
                    })
                })
            }, b.prototype.tokenRevokeToken = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenRevokeTokenRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.tokenUseAuthorizationGrantRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return q(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.grantType || void 0 === a.grantType) throw new m.w("grantType", "Required parameter requestParameters.grantType was null or undefined when calling tokenUseAuthorizationGrant.");
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), (0, m.I)([{
                                    contentType: "application/x-www-form-urlencoded"
                                }]), e = new URLSearchParams, void 0 !== a.grantType && e.append("grant_type", a.grantType), void 0 !== a.code && e.append("code", a.code), void 0 !== a.codeVerifier && e.append("code_verifier", a.codeVerifier), void 0 !== a.refreshToken && e.append("refresh_token", a.refreshToken), void 0 !== a.clientId && e.append("client_id", a.clientId), void 0 !== a.clientSecret && e.append("client_secret", a.clientSecret), [4, this.request({
                                    path: "/v1/token",
                                    schemaPath: "/v1/token",
                                    method: "POST",
                                    headers: d,
                                    query: c,
                                    body: e
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new m.H(f, function(a) {
                                    return null == a ? a : {
                                        accessToken: a.access_token,
                                        refreshToken: (0, m.u)(a, "refresh_token") ? a.refresh_token : void 0,
                                        tokenType: a.token_type,
                                        expiresIn: a.expires_in,
                                        idToken: (0, m.u)(a, "id_token") ? a.id_token : void 0,
                                        scope: (0, m.u)(a, "scope") ? a.scope : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.tokenUseAuthorizationGrant = function(a, b) {
                return p(this, void 0, void 0, function() {
                    return q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.tokenUseAuthorizationGrantRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        })(m._),
        function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            o(b, a), b.prototype.userInfoGetUserInfoRaw = function(a, b) {
                return p(this, void 0, void 0, function() {
                    var c, d, e;
                    return q(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return c = {}, d = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (d["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v1/userinfo",
                                    schemaPath: "/v1/userinfo",
                                    method: "GET",
                                    headers: d,
                                    query: c
                                }, b)];
                            case 1:
                                return e = f.sent(), [2, new m.H(e, function(a) {
                                    return null == a ? a : {
                                        sub: a.sub,
                                        name: (0, m.u)(a, "name") ? a.name : void 0,
                                        nickname: (0, m.u)(a, "nickname") ? a.nickname : void 0,
                                        preferredUsername: (0, m.u)(a, "preferred_username") ? a.preferred_username : void 0,
                                        createdAt: (0, m.u)(a, "created_at") ? a.created_at : void 0,
                                        profile: (0, m.u)(a, "profile") ? a.profile : void 0,
                                        picture: (0, m.u)(a, "picture") ? a.picture : void 0,
                                        email: (0, m.u)(a, "email") ? a.email : void 0,
                                        emailVerified: (0, m.u)(a, "email_verified") ? a.email_verified : void 0,
                                        verified: (0, m.u)(a, "verified") ? a.verified : void 0,
                                        ageChecked: (0, m.u)(a, "age_checked") ? a.age_checked : void 0,
                                        ageBracket: (0, m.u)(a, "age_bracket") ? a.age_bracket : void 0,
                                        premium: (0, m.u)(a, "premium") ? a.premium : void 0,
                                        roles: (0, m.u)(a, "roles") ? a.roles : void 0,
                                        internalUser: (0, m.u)(a, "internal_user") ? a.internal_user : void 0,
                                        attributes: (0, m.u)(a, "attributes") ? a.attributes : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.userInfoGetUserInfo = function() {
                return p(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), q(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.userInfoGetUserInfoRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(m._), a.s(["E", 0, $, "I", 0, aa, "d", 0, _, "f", 0, ab, "l", 0, ac, "o", 0, {
            InternalError: "InternalError",
            NotAuthenticated: "NotAuthenticated",
            MissingArgument: "MissingArgument",
            DuplicateValuesArgument: "DuplicateValuesArgument",
            InvalidArgument: "InvalidArgument",
            InvalidRequest: "InvalidRequest",
            ArgumentExceedsLimit: "ArgumentExceedsLimit",
            AuthorizationUnauthorizedAccess: "AuthorizationUnauthorizedAccess",
            AuthorizationNotFound: "AuthorizationNotFound",
            ApplicationUnauthorizedAccess: "ApplicationUnauthorizedAccess",
            ApplicationNotFound: "ApplicationNotFound",
            TargetUnauthorizedAccess: "TargetUnauthorizedAccess",
            TargetNotFound: "TargetNotFound",
            ApplicationNameTaken: "ApplicationNameTaken",
            TextInappropriate: "TextInappropriate",
            InvalidScope: "InvalidScope",
            MalformedRedirectUri: "MalformedRedirectUri",
            IllegalSchemeRedirectUri: "IllegalSchemeRedirectUri",
            RedirectUriMismatch: "RedirectUriMismatch",
            ScopeMismatch: "ScopeMismatch",
            AccessDenied: "AccessDenied",
            SettingsChangeRequired: "SettingsChangeRequired",
            LuobuCreatorMobileBindingMissing: "LuobuCreatorMobileBindingMissing",
            AgeCheckRequired: "AgeCheckRequired",
            EmailVerificationRequired: "EmailVerificationRequired",
            InvalidPromptValue: "InvalidPromptValue",
            InvalidResponseTypeValue: "InvalidResponseTypeValue",
            IllegalPrompt: "IllegalPrompt",
            InteractionRequired: "InteractionRequired",
            LoginRequired: "LoginRequired",
            AccountSelectionRequired: "AccountSelectionRequired",
            ConsentRequired: "ConsentRequired",
            GroupNotFound: "GroupNotFound",
            Conflict: "Conflict",
            UnauthorizedAccess: "UnauthorizedAccess",
            ActiveApplicationLimitExceeded: "ActiveApplicationLimitExceeded",
            AuthorizationLimitExceeded: "AuthorizationLimitExceeded",
            InvalidImageFile: "InvalidImageFile",
            ApplicationStatusConflict: "ApplicationStatusConflict",
            InvalidOrigin: "InvalidOrigin",
            InvalidVerificationToken: "InvalidVerificationToken",
            PublishLimitExceeded: "PublishLimitExceeded",
            ApplicationModerated: "ApplicationModerated",
            ReviewSubmissionRequired: "ReviewSubmissionRequired"
        }], 532308);
        let ad = (0, c.createContext)(null);
        ad.displayName = "StudioResources";
        let ae = (0, e.f)()(() => ({
            closeIcon: {
                position: "absolute",
                right: 8,
                top: 8
            },
            studioIcon: {
                width: 80
            },
            dialogText: {
                marginTop: 20,
                marginBottom: 20,
                textAlign: "center"
            }
        }));
        var af, ag = a => {
                let {
                    logoSrc: b,
                    translations: d
                } = a, {
                    classes: {
                        studioIcon: e,
                        dialogText: i
                    }
                } = ae();
                return c.default.createElement(c.default.Fragment, null, c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-loading",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement("img", {
                    width: 64,
                    className: e,
                    src: b,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: i
                    },
                    variant: "body1",
                    color: "secondary"
                }, d["Message.CheckingStudio"])), c.default.createElement(h.f, {
                    title: "progress bar"
                }))
            },
            ah = a => {
                let {
                    logoSrc: b,
                    translations: d,
                    onClose: e
                } = a, {
                    classes: {
                        closeIcon: h,
                        studioIcon: k,
                        dialogText: l
                    }
                } = ae();
                return c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-error",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement(i.f, {
                    className: h,
                    color: "secondary",
                    "aria-label": "close",
                    onClick: e,
                    size: "large"
                }, c.default.createElement(j.f, null)), c.default.createElement("img", {
                    width: 64,
                    className: k,
                    src: b,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: l
                    },
                    variant: "body1",
                    color: "secondary"
                }, d["Message.OpenStudioError"]))
            },
            ai = a => {
                let {
                    downloadUrl: b,
                    logoSrc: d,
                    translations: e,
                    onClose: h,
                    onDownload: l
                } = a, {
                    classes: {
                        closeIcon: m,
                        studioIcon: n,
                        dialogText: o
                    }
                } = ae();
                return c.default.createElement(f.f, {
                    container: !0,
                    "data-testid": "studio-dialog-download",
                    direction: "column",
                    alignItems: "center"
                }, c.default.createElement(i.f, {
                    className: m,
                    color: "secondary",
                    "aria-label": "close",
                    onClick: h,
                    size: "large"
                }, c.default.createElement(j.f, null)), c.default.createElement("img", {
                    width: 64,
                    className: n,
                    src: d,
                    alt: "studio logo"
                }), c.default.createElement(g.f, {
                    classes: {
                        root: o
                    },
                    variant: "body1",
                    color: "secondary"
                }, e["Message.StartYourCreation"]), c.default.createElement(k.f, {
                    "data-testid": "cancel-studio-dialog-button",
                    variant: "contained",
                    onClick: () => {
                        l(), window.open(b, "_blank")
                    },
                    "aria-label": e["Action.DownloadStudio"]
                }, e["Action.DownloadStudio"]))
            };
        let aj = "sitetest1",
            ak = "sitetest2",
            al = "sitetest3",
            am = "production",
            an = "luobu";
        var ao = ((af = {}).Default = "Default", af.ReturnFromLogin = "ReturnFromLogin", af.EditPlace = "EditPlace", af.EditPlaceRevision = "EditPlaceRevision", af.ViewAsset = "ViewAsset", af);
        let ap = async (a, b, c) => {
            let d = "".concat(a, "/product-experimentation-platform/v1/projects/1/layers/").concat(b, "/values?parameters=").concat(c);
            return (await fetch(d, {
                headers: {
                    "Content-Type": "application/json"
                },
                credentials: "include"
            })).json()
        }, aq = async a => null != b ? b : b = (async a => {
            var b, c, e, f, g;
            let h = (0, d.W)();
            if (h === d.o.macOS) {
                let d = await ap(a, "CreatorHubStudioInMac", "enablePersonalizedInstallerInMac,enablePersonalizedStudioLaunchInMac");
                return {
                    enablePersonalizedInstaller: !1,
                    enableDummyCodeInInstaller: !1,
                    enablePersonalizedInstallerInMac: null != (b = d.enablePersonalizedInstallerInMac) && b,
                    enablePersonalizedStudioLaunch: !1,
                    enablePersonalizedStudioLaunchInMac: null != (c = d.enablePersonalizedStudioLaunchInMac) && c
                }
            }
            if (h === d.o.Windows) {
                let b = await ap(a, "CreatorHubStudio", "enableDummyCodeInInstaller,enablePersonalizedInstaller,enablePersonalizedStudioLaunch");
                return {
                    enablePersonalizedInstaller: null != (e = b.enablePersonalizedInstaller) && e,
                    enableDummyCodeInInstaller: null != (f = b.enableDummyCodeInInstaller) && f,
                    enablePersonalizedInstallerInMac: !1,
                    enablePersonalizedStudioLaunch: null != (g = b.enablePersonalizedStudioLaunch) && g,
                    enablePersonalizedStudioLaunchInMac: !1
                }
            }
            return {
                enablePersonalizedInstaller: !1,
                enableDummyCodeInInstaller: !1,
                enablePersonalizedInstallerInMac: !1,
                enablePersonalizedStudioLaunch: !1,
                enablePersonalizedStudioLaunchInMac: !1
            }
        })(a), ar = [{
            scopeType: "openid",
            operations: ["read"]
        }, {
            scopeType: "credentials",
            operations: ["read"]
        }, {
            scopeType: "profile",
            operations: ["read"]
        }, {
            scopeType: "age",
            operations: ["read"]
        }, {
            scopeType: "roles",
            operations: ["read"]
        }, {
            scopeType: "premium",
            operations: ["read"]
        }, {
            scopeType: "verification",
            operations: ["read"]
        }];

        function as(a) {
            let b = new Uint8Array(a);
            globalThis.crypto.getRandomValues(b);
            let c = "";
            return b.forEach(a => {
                c += String.fromCharCode(a)
            }), btoa(c)
        }
        let at = async a => {
            let {
                clientId: b,
                bedev2BasePath: c
            } = a, d = new ab(new m.x({
                basePath: "".concat(c, "/oauth"),
                credentials: "include",
                enableMrRouter: !0
            })), e = as(64);
            try {
                let a = await aq(c);
                if (null == a ? void 0 : a.enableDummyCodeInInstaller) return as(33).replaceAll("+", "-").replaceAll("/", "_").replace(/=+$/, "");
                if (!a || !a.enablePersonalizedInstaller && !a.enablePersonalizedInstallerInMac || "function" != typeof d.permissionRequestCreateMagicAuthorizationGrant) return;
                return (await d.permissionRequestCreateMagicAuthorizationGrant({
                    permissionRequestCreateMagicAuthorizationGrantRequest: {
                        clientId: b,
                        scopes: ar,
                        nonce: e
                    }
                })).code
            } catch (a) {
                return
            }
        }, au = [{
            scopeType: "openid",
            operations: ["read"]
        }, {
            scopeType: "credentials",
            operations: ["read"]
        }, {
            scopeType: "profile",
            operations: ["read"]
        }, {
            scopeType: "age",
            operations: ["read"]
        }, {
            scopeType: "roles",
            operations: ["read"]
        }, {
            scopeType: "premium",
            operations: ["read"]
        }, {
            scopeType: "verification",
            operations: ["read"]
        }], av = a => {
            let b = ["".concat(a.protocolScheme, ":1"), "launchtime:".concat(Date.now()), "avatar", "browsertrackerid:".concat((() => {
                let a = (0, d.M)("RBXEventTrackerV2") || (0, d.M)("RBXEventTracker");
                if (a) {
                    let b = a.match(/browserid=([^&]*)/i);
                    if (b) return b[1] || ""
                }
                return ""
            })()), "robloxLocale:".concat(a.locale), "gameLocale:".concat(a.locale), "channel:".concat(a.channel), "browser:".concat(d.E.getCurrentBrowser()), "userId:".concat(a.userId), "distributorType:".concat(a.distributorType)];
            return void 0 !== a.authCode && "" !== a.authCode && b.push("authCode:".concat(a.authCode), "authCodeType:magic"), void 0 !== a.baseUrl && b.push("baseUrl:".concat(encodeURIComponent(a.baseUrl))), a.task === ao.ViewAsset ? (b.push("launchmode:asset"), b.push("assetid:".concat(a.assetId))) : (b.push("launchmode:edit"), a.task === ao.EditPlace && (b.push("task:".concat(a.task), "placeId:".concat(a.placeId), "universeId:".concat(a.universeId)), a.adPlacementId && (b.push("adPlacementId:".concat(a.adPlacementId)), a.referrerId && b.push("referrerId:".concat(a.referrerId)))), a.task === ao.EditPlaceRevision && (b.push("task:".concat(a.task), "placeId:".concat(a.placeId), "universeId:".concat(a.universeId), "placeversion:".concat(a.placeVersion)), a.scriptUniqueId && b.push("openscriptfromid:".concat(a.scriptUniqueId)), a.scriptPath && b.push("openscriptpath:".concat(a.scriptPath)), null != a.startLine && null != a.endLine && b.push("startline:".concat(a.startLine), "endline:".concat(a.endLine)), null != a.startCharacter && null != a.endCharacter && b.push("startcharacter:".concat(a.startCharacter), "endcharacter:".concat(a.endCharacter))), (a.task === ao.Default || a.task === ao.ReturnFromLogin) && b.push("task:".concat(a.task))), b.join("+")
        }, aw = (0, e.f)()(a => ({
            dialog: {
                backgroundColor: a.palette.background.media,
                padding: "40px 20px 30px 20px",
                minWidth: 400
            }
        }));
        async function ax(a) {
            return Array.from(new Uint8Array(await crypto.subtle.digest("SHA-1", new TextEncoder().encode(a)))).map(a => a.toString(16).padStart(2, "0")).join("")
        }
        let ay = {
                [aj]: "5248896133416875863",
                [ak]: "3992715735343249042",
                [al]: "5462362171564719537",
                [am]: "7968549422692352298"
            },
            az = {
                [aj]: "6593031293946509533",
                [ak]: "6280195288255344888",
                [al]: "5437780827214302073",
                [am]: "6154550030602747221"
            },
            aA = "https://setup.c.robloxdev.cn",
            aB = "".concat(aA, "/cjv/RobloxStudioInstallerCJV.exe"),
            aC = "".concat(aA, "/mac/cjv/RobloxStudioCJV.dmg");
        a.s(["S", 0, a => {
            let {
                resources: b,
                children: d
            } = a;
            return c.default.createElement(ad.Provider, {
                value: b
            }, d)
        }, "T", 0, (a, b) => {
            let e = (0, d.W)(),
                f = function() {
                    let a = (0, c.useContext)(ad);
                    if (null === a) throw Error("Cannot load required studio resources, please make sure the provider has been properly set up");
                    return a
                }(),
                {
                    classes: {
                        dialog: g
                    }
                } = aw(),
                [h, i] = (0, c.useState)(),
                [j, k] = (0, c.useState)(),
                n = (0, c.useRef)(h),
                o = (0, c.useRef)(void 0),
                p = (0, c.useCallback)(async () => {
                    let a = await at(f);
                    return void 0 === a ? f.downloadURL : "".concat(f.downloadURL, "?code=").concat(a)
                }, [f]),
                q = (0, c.useCallback)(async () => void 0 === j ? void 0 : ax(j), [j]),
                r = (0, c.useCallback)(a => {
                    o.current = a
                }, []),
                s = (0, c.useCallback)(a => {
                    n.current = a, i(a)
                }, []),
                t = (0, c.useRef)(b);
            (0, c.useEffect)(() => {
                t.current = b
            }, [b]);
            let u = (0, c.useCallback)(() => {
                    var a, b;
                    let c = o.current;
                    r(void 0), s(void 0), void 0 !== c && (null == (b = t.current) || null == (a = b.close) || a.call(b, c))
                }, [r, s]),
                v = (0, c.useCallback)(() => {
                    "Download" === n.current && u()
                }, [u]);
            (0, c.useEffect)(() => (window.addEventListener("blur", v), () => {
                window.removeEventListener("blur", v)
            }), [v]);
            let w = (0, c.useCallback)(async (a, c) => {
                    let {
                        userId: d,
                        locale: e,
                        protocolScheme: g,
                        distributorType: h,
                        baseUrl: i
                    } = c;
                    try {
                        var j, l, n, o;
                        let c, p;
                        r(a), s("Loading"), null == b || null == (l = b.startAttempt) || l.call(b, a);
                        let [q, t, u] = await Promise.all([f.fetchUserChannel(), at(f), (async (a, b) => {
                            let {
                                clientId: c,
                                bedev2BasePath: d
                            } = a, e, f, g, h = new ab(new m.x({
                                basePath: "".concat(d, "/oauth"),
                                credentials: "include",
                                enableMrRouter: !0
                            })), i = (f = new Uint8Array(64), globalThis.crypto.getRandomValues(f), g = "", f.forEach(a => {
                                g += String.fromCharCode(a)
                            }), btoa(g));
                            try {
                                e = await aq(d)
                            } catch (a) {
                                return
                            }
                            if (e && (e.enablePersonalizedStudioLaunch || e.enablePersonalizedStudioLaunchInMac) && "permissionRequestCreateMagicAuthorizationGrant" in h && "function" == typeof h.permissionRequestCreateMagicAuthorizationGrant) try {
                                return (await h.permissionRequestCreateMagicAuthorizationGrant({
                                    permissionRequestCreateMagicAuthorizationGrantRequest: {
                                        clientId: c,
                                        scopes: au,
                                        nonce: i
                                    }
                                })).code
                            } catch (a) {
                                try {
                                    null == b || b(a instanceof Error ? a : Error(String(a)))
                                } catch (a) {}
                                return
                            }
                        })(f, b => f.onError(b, a))]);
                        k(t);
                        let v = {
                                userId: null != (j = null == d ? void 0 : d.toString()) ? j : "",
                                locale: e,
                                protocolScheme: g,
                                distributorType: h,
                                baseUrl: i,
                                channel: q,
                                authCode: u
                            },
                            w = "";
                        switch (a.task) {
                            case ao.EditPlace:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    universeId: a.universeId,
                                    placeId: a.placeId,
                                    adPlacementId: a.adPlacementId,
                                    referrerId: a.referrerId
                                });
                                break;
                            case ao.EditPlaceRevision:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    universeId: a.universeId,
                                    placeId: a.placeId,
                                    placeVersion: a.placeVersion,
                                    scriptUniqueId: a.scriptUniqueId,
                                    scriptPath: a.scriptPath,
                                    startLine: a.startLine,
                                    endLine: a.endLine,
                                    startCharacter: a.startCharacter,
                                    endCharacter: a.endCharacter
                                });
                                break;
                            case ao.ViewAsset:
                                w = av({
                                    ...v,
                                    task: a.task,
                                    assetId: a.assetId
                                });
                                break;
                            case ao.Default:
                            case ao.ReturnFromLogin:
                                w = av({
                                    ...v,
                                    task: a.task
                                })
                        }
                        o = w, (c = document.querySelector('[data-testid="studio-protocol-iframe"]')) && c.remove(), (p = document.createElement("iframe")).style.display = "none", p.src = o, p.setAttribute("data-testid", "studio-protocol-iframe"), document.body.appendChild(p);
                        let x = void 0 !== u && "" !== u,
                            y = x ? await ax(u).catch(() => "hash_failed") : void 0;
                        null == b || null == (n = b.startSuccess) || n.call(b, a, {
                            hasAuthCode: x,
                            authCodeHash: y
                        }), await new Promise(a => {
                            setTimeout(a, 3e3)
                        }), s("Download")
                    } catch (b) {
                        s("Error"), f.onError(b instanceof Error ? b : Error(String(b)), a)
                    }
                }, [b, r, s, f]),
                x = void 0 === j ? f.downloadURL : "".concat(f.downloadURL, "?code=").concat(j);
            return {
                open: w,
                dialog: (0, c.useMemo)(() => c.default.createElement(l.f, {
                    classes: {
                        paper: g
                    },
                    maxWidth: "XSmall",
                    open: void 0 !== h
                }, "Loading" === h && c.default.createElement(ag, {
                    logoSrc: f.logoSrc,
                    translations: a
                }), "Error" === h && c.default.createElement(ah, {
                    onClose: u,
                    logoSrc: f.logoSrc,
                    translations: a
                }), "Download" === h && c.default.createElement(ai, {
                    onClose: u,
                    onDownload: () => {
                        var a;
                        void 0 !== o.current && (null == b || null == (a = b.download) || a.call(b, o.current, {
                            getDownloadCode: q
                        }))
                    },
                    downloadUrl: x,
                    logoSrc: f.logoSrc,
                    translations: a
                })), [u, g, h, q, x, b, f.logoSrc, a]),
                isCompatible: e === d.o.Windows || e === d.o.macOS,
                getStudioDownloadUrlAsync: p
            }
        }, "e", 0, ao, "q", 0, function(a) {
            let {
                logoSrc: b,
                environment: c,
                target: e,
                fetchers: f,
                errorHandler: g
            } = a, h, i = e === an ? az[c] : ay[c];
            return {
                logoSrc: b,
                downloadURL: (h = (0, d.W)(), e === an ? h === d.o.macOS ? aC : aB : c === am ? "https://www.roblox.com/download/studio" : "https://www.".concat(c, ".robloxlabs.com/download/studio")),
                bedev2BasePath: c === am ? "https://apis.roblox.com" : "https://apis.".concat(c, ".robloxlabs.com"),
                clientId: i,
                async fetchUserChannel() {
                    let a = await f.userChannel();
                    return void 0 === a || "LIVE" === a.toUpperCase() ? "" : a
                },
                onError(a, b) {
                    null == g || g(a, b)
                }
            }
        }], 581577)
    }]);
})()

//# debugId=68995382-7f87-194d-1906-34a790464124
//# sourceMappingURL=1rocyzaymoqmu.js.map