;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "56b48271-8b67-8754-2dd7-40d6f583d5a3")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 980891, 350303, a => {
        let b, c = ["top", "right", "bottom", "left"],
            d = c.reduce((a, b) => a.concat(b, b + "-start", b + "-end"), []),
            e = Math.min,
            f = Math.max,
            g = Math.round,
            h = Math.floor,
            i = a => ({
                x: a,
                y: a
            }),
            j = {
                left: "right",
                right: "left",
                bottom: "top",
                top: "bottom"
            };

        function k(a, b) {
            return "function" == typeof a ? a(b) : a
        }

        function l(a) {
            return a.split("-")[0]
        }

        function m(a) {
            return a.split("-")[1]
        }

        function n(a) {
            return "x" === a ? "y" : "x"
        }

        function o(a) {
            return "y" === a ? "height" : "width"
        }

        function p(a) {
            let b = a[0];
            return "t" === b || "b" === b ? "y" : "x"
        }

        function q(a, b, c) {
            void 0 === c && (c = !1);
            let d = m(a),
                e = n(p(a)),
                f = o(e),
                g = "x" === e ? d === (c ? "end" : "start") ? "right" : "left" : "start" === d ? "bottom" : "top";
            return b.reference[f] > b.floating[f] && (g = w(g)), [g, w(g)]
        }

        function r(a) {
            return a.includes("start") ? a.replace("start", "end") : a.replace("end", "start")
        }
        let s = ["left", "right"],
            t = ["right", "left"],
            u = ["top", "bottom"],
            v = ["bottom", "top"];

        function w(a) {
            let b = l(a);
            return j[b] + a.slice(b.length)
        }

        function x(a) {
            return "number" != typeof a ? {
                top: 0,
                right: 0,
                bottom: 0,
                left: 0,
                ...a
            } : {
                top: a,
                right: a,
                bottom: a,
                left: a
            }
        }

        function y(a) {
            let {
                x: b,
                y: c,
                width: d,
                height: e
            } = a;
            return {
                width: d,
                height: e,
                top: c,
                left: b,
                right: b + d,
                bottom: c + e,
                x: b,
                y: c
            }
        }

        function z(a, b, c) {
            let d, {
                    reference: e,
                    floating: f
                } = a,
                g = p(b),
                h = n(p(b)),
                i = o(h),
                j = l(b),
                k = "y" === g,
                q = e.x + e.width / 2 - f.width / 2,
                r = e.y + e.height / 2 - f.height / 2,
                s = e[i] / 2 - f[i] / 2;
            switch (j) {
                case "top":
                    d = {
                        x: q,
                        y: e.y - f.height
                    };
                    break;
                case "bottom":
                    d = {
                        x: q,
                        y: e.y + e.height
                    };
                    break;
                case "right":
                    d = {
                        x: e.x + e.width,
                        y: r
                    };
                    break;
                case "left":
                    d = {
                        x: e.x - f.width,
                        y: r
                    };
                    break;
                default:
                    d = {
                        x: e.x,
                        y: e.y
                    }
            }
            switch (m(b)) {
                case "start":
                    d[h] -= s * (c && k ? -1 : 1);
                    break;
                case "end":
                    d[h] += s * (c && k ? -1 : 1)
            }
            return d
        }
        async function A(a, b) {
            var c;
            void 0 === b && (b = {});
            let {
                x: d,
                y: e,
                platform: f,
                rects: g,
                elements: h,
                strategy: i
            } = a, {
                boundary: j = "clippingAncestors",
                rootBoundary: l = "viewport",
                elementContext: m = "floating",
                altBoundary: n = !1,
                padding: o = 0
            } = k(b, a), p = x(o), q = h[n ? "floating" === m ? "reference" : "floating" : m], r = y(await f.getClippingRect({
                element: null == (c = await (null == f.isElement ? void 0 : f.isElement(q))) || c ? q : q.contextElement || await (null == f.getDocumentElement ? void 0 : f.getDocumentElement(h.floating)),
                boundary: j,
                rootBoundary: l,
                strategy: i
            })), s = "floating" === m ? {
                x: d,
                y: e,
                width: g.floating.width,
                height: g.floating.height
            } : g.reference, t = await (null == f.getOffsetParent ? void 0 : f.getOffsetParent(h.floating)), u = await (null == f.isElement ? void 0 : f.isElement(t)) && await (null == f.getScale ? void 0 : f.getScale(t)) || {
                x: 1,
                y: 1
            }, v = y(f.convertOffsetParentRelativeRectToViewportRelativeRect ? await f.convertOffsetParentRelativeRectToViewportRelativeRect({
                elements: h,
                rect: s,
                offsetParent: t,
                strategy: i
            }) : s);
            return {
                top: (r.top - v.top + p.top) / u.y,
                bottom: (v.bottom - r.bottom + p.bottom) / u.y,
                left: (r.left - v.left + p.left) / u.x,
                right: (v.right - r.right + p.right) / u.x
            }
        }

        function B(a, b) {
            return {
                top: a.top - b.height,
                right: a.right - b.width,
                bottom: a.bottom - b.height,
                left: a.left - b.width
            }
        }

        function C(a) {
            return c.some(b => a[b] >= 0)
        }

        function D(a) {
            let b = e(...a.map(a => a.left)),
                c = e(...a.map(a => a.top));
            return {
                x: b,
                y: c,
                width: f(...a.map(a => a.right)) - b,
                height: f(...a.map(a => a.bottom)) - c
            }
        }
        let E = new Set(["left", "top"]);

        function F() {
            return "u" > typeof window
        }

        function G(a) {
            return J(a) ? (a.nodeName || "").toLowerCase() : "#document"
        }

        function H(a) {
            var b;
            return (null == a || null == (b = a.ownerDocument) ? void 0 : b.defaultView) || window
        }

        function I(a) {
            var b;
            return null == (b = (J(a) ? a.ownerDocument : a.document) || window.document) ? void 0 : b.documentElement
        }

        function J(a) {
            return !!F() && (a instanceof Node || a instanceof H(a).Node)
        }

        function K(a) {
            return !!F() && (a instanceof Element || a instanceof H(a).Element)
        }

        function L(a) {
            return !!F() && (a instanceof HTMLElement || a instanceof H(a).HTMLElement)
        }

        function M(a) {
            return !(!F() || "u" < typeof ShadowRoot) && (a instanceof ShadowRoot || a instanceof H(a).ShadowRoot)
        }

        function N(a) {
            let {
                overflow: b,
                overflowX: c,
                overflowY: d,
                display: e
            } = V(a);
            return /auto|scroll|overlay|hidden|clip/.test(b + d + c) && "inline" !== e && "contents" !== e
        }

        function O(a) {
            try {
                if (a.matches(":popover-open")) return !0
            } catch (a) {}
            try {
                return a.matches(":modal")
            } catch (a) {
                return !1
            }
        }
        let P = /transform|translate|scale|rotate|perspective|filter/,
            Q = /paint|layout|strict|content/,
            R = a => !!a && "none" !== a;

        function S(a) {
            let b = K(a) ? V(a) : a;
            return R(b.transform) || R(b.translate) || R(b.scale) || R(b.rotate) || R(b.perspective) || !T() && (R(b.backdropFilter) || R(b.filter)) || P.test(b.willChange || "") || Q.test(b.contain || "")
        }

        function T() {
            return null == b && (b = "u" > typeof CSS && CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")), b
        }

        function U(a) {
            return /^(html|body|#document)$/.test(G(a))
        }

        function V(a) {
            return H(a).getComputedStyle(a)
        }

        function W(a) {
            return K(a) ? {
                scrollLeft: a.scrollLeft,
                scrollTop: a.scrollTop
            } : {
                scrollLeft: a.scrollX,
                scrollTop: a.scrollY
            }
        }

        function X(a) {
            if ("html" === G(a)) return a;
            let b = a.assignedSlot || a.parentNode || M(a) && a.host || I(a);
            return M(b) ? b.host : b
        }

        function Y(a, b, c) {
            var d;
            void 0 === b && (b = []), void 0 === c && (c = !0);
            let e = function a(b) {
                    let c = X(b);
                    return U(c) ? b.ownerDocument ? b.ownerDocument.body : b.body : L(c) && N(c) ? c : a(c)
                }(a),
                f = e === (null == (d = a.ownerDocument) ? void 0 : d.body),
                g = H(e);
            if (!f) return b.concat(e, Y(e, [], c));
            {
                let a = Z(g);
                return b.concat(g, g.visualViewport || [], N(e) ? e : [], a && c ? Y(a) : [])
            }
        }

        function Z(a) {
            return a.parent && Object.getPrototypeOf(a.parent) ? a.frameElement : null
        }

        function $(a) {
            let b = V(a),
                c = parseFloat(b.width) || 0,
                d = parseFloat(b.height) || 0,
                e = L(a),
                f = e ? a.offsetWidth : c,
                h = e ? a.offsetHeight : d,
                i = g(c) !== f || g(d) !== h;
            return i && (c = f, d = h), {
                width: c,
                height: d,
                $: i
            }
        }

        function _(a) {
            return K(a) ? a : a.contextElement
        }

        function aa(a) {
            let b = _(a);
            if (!L(b)) return i(1);
            let c = b.getBoundingClientRect(),
                {
                    width: d,
                    height: e,
                    $: f
                } = $(b),
                h = (f ? g(c.width) : c.width) / d,
                j = (f ? g(c.height) : c.height) / e;
            return h && Number.isFinite(h) || (h = 1), j && Number.isFinite(j) || (j = 1), {
                x: h,
                y: j
            }
        }
        let ab = i(0);

        function ac(a) {
            let b = H(a);
            return T() && b.visualViewport ? {
                x: b.visualViewport.offsetLeft,
                y: b.visualViewport.offsetTop
            } : ab
        }

        function ad(a, b, c, d) {
            var e;
            void 0 === b && (b = !1), void 0 === c && (c = !1);
            let f = a.getBoundingClientRect(),
                g = _(a),
                h = i(1);
            b && (d ? K(d) && (h = aa(d)) : h = aa(a));
            let j = (void 0 === (e = c) && (e = !1), d && (!e || d === H(g)) && e) ? ac(g) : i(0),
                k = (f.left + j.x) / h.x,
                l = (f.top + j.y) / h.y,
                m = f.width / h.x,
                n = f.height / h.y;
            if (g) {
                let a = H(g),
                    b = d && K(d) ? H(d) : d,
                    c = a,
                    e = Z(c);
                for (; e && d && b !== c;) {
                    let a = aa(e),
                        b = e.getBoundingClientRect(),
                        d = V(e),
                        f = b.left + (e.clientLeft + parseFloat(d.paddingLeft)) * a.x,
                        g = b.top + (e.clientTop + parseFloat(d.paddingTop)) * a.y;
                    k *= a.x, l *= a.y, m *= a.x, n *= a.y, k += f, l += g, e = Z(c = H(e))
                }
            }
            return y({
                width: m,
                height: n,
                x: k,
                y: l
            })
        }

        function ae(a, b) {
            let c = W(a).scrollLeft;
            return b ? b.left + c : ad(I(a)).left + c
        }

        function af(a, b) {
            let c = a.getBoundingClientRect();
            return {
                x: c.left + b.scrollLeft - ae(a, c),
                y: c.top + b.scrollTop
            }
        }

        function ag(a, b, c) {
            var d;
            let e;
            if ("viewport" === b) e = function(a, b) {
                let c = H(a),
                    d = I(a),
                    e = c.visualViewport,
                    f = d.clientWidth,
                    g = d.clientHeight,
                    h = 0,
                    i = 0;
                if (e) {
                    f = e.width, g = e.height;
                    let a = T();
                    (!a || a && "fixed" === b) && (h = e.offsetLeft, i = e.offsetTop)
                }
                let j = ae(d);
                if (j <= 0) {
                    let a = d.ownerDocument,
                        b = a.body,
                        c = getComputedStyle(b),
                        e = "CSS1Compat" === a.compatMode && parseFloat(c.marginLeft) + parseFloat(c.marginRight) || 0,
                        g = Math.abs(d.clientWidth - b.clientWidth - e);
                    g <= 25 && (f -= g)
                } else j <= 25 && (f += j);
                return {
                    width: f,
                    height: g,
                    x: h,
                    y: i
                }
            }(a, c);
            else if ("document" === b) {
                let b, c, g, h, i, j, k;
                d = I(a), b = I(d), c = W(d), g = d.ownerDocument.body, h = f(b.scrollWidth, b.clientWidth, g.scrollWidth, g.clientWidth), i = f(b.scrollHeight, b.clientHeight, g.scrollHeight, g.clientHeight), j = -c.scrollLeft + ae(d), k = -c.scrollTop, "rtl" === V(g).direction && (j += f(b.clientWidth, g.clientWidth) - h), e = {
                    width: h,
                    height: i,
                    x: j,
                    y: k
                }
            } else if (K(b)) {
                let a, d, f, g, h, j;
                d = (a = ad(b, !0, "fixed" === c)).top + b.clientTop, f = a.left + b.clientLeft, g = L(b) ? aa(b) : i(1), h = b.clientWidth * g.x, j = b.clientHeight * g.y, e = {
                    width: h,
                    height: j,
                    x: f * g.x,
                    y: d * g.y
                }
            } else {
                let c = ac(a);
                e = {
                    x: b.x - c.x,
                    y: b.y - c.y,
                    width: b.width,
                    height: b.height
                }
            }
            return y(e)
        }

        function ah(a) {
            return "static" === V(a).position
        }

        function ai(a, b) {
            if (!L(a) || "fixed" === V(a).position) return null;
            if (b) return b(a);
            let c = a.offsetParent;
            return I(a) === c && (c = c.ownerDocument.body), c
        }

        function aj(a, b) {
            var c;
            let d = H(a);
            if (O(a)) return d;
            if (!L(a)) {
                let b = X(a);
                for (; b && !U(b);) {
                    if (K(b) && !ah(b)) return b;
                    b = X(b)
                }
                return d
            }
            let e = ai(a, b);
            for (; e && (c = e, /^(table|td|th)$/.test(G(c))) && ah(e);) e = ai(e, b);
            return e && U(e) && ah(e) && !S(e) ? d : e || function(a) {
                let b = X(a);
                for (; L(b) && !U(b);) {
                    if (S(b)) return b;
                    if (O(b)) break;
                    b = X(b)
                }
                return null
            }(a) || d
        }
        let ak = {
            convertOffsetParentRelativeRectToViewportRelativeRect: function(a) {
                let {
                    elements: b,
                    rect: c,
                    offsetParent: d,
                    strategy: e
                } = a, f = "fixed" === e, g = I(d), h = !!b && O(b.floating);
                if (d === g || h && f) return c;
                let j = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    k = i(1),
                    l = i(0),
                    m = L(d);
                if ((m || !m && !f) && (("body" !== G(d) || N(g)) && (j = W(d)), m)) {
                    let a = ad(d);
                    k = aa(d), l.x = a.x + d.clientLeft, l.y = a.y + d.clientTop
                }
                let n = !g || m || f ? i(0) : af(g, j);
                return {
                    width: c.width * k.x,
                    height: c.height * k.y,
                    x: c.x * k.x - j.scrollLeft * k.x + l.x + n.x,
                    y: c.y * k.y - j.scrollTop * k.y + l.y + n.y
                }
            },
            getDocumentElement: I,
            getClippingRect: function(a) {
                let {
                    element: b,
                    boundary: c,
                    rootBoundary: d,
                    strategy: g
                } = a, h = [..."clippingAncestors" === c ? O(b) ? [] : function(a, b) {
                    let c = b.get(a);
                    if (c) return c;
                    let d = Y(a, [], !1).filter(a => K(a) && "body" !== G(a)),
                        e = null,
                        f = "fixed" === V(a).position,
                        g = f ? X(a) : a;
                    for (; K(g) && !U(g);) {
                        let b = V(g),
                            c = S(g);
                        c || "fixed" !== b.position || (e = null), (f ? c || e : !(!c && "static" === b.position && e && ("absolute" === e.position || "fixed" === e.position) || N(g) && !c && function a(b, c) {
                            let d = X(b);
                            return !(d === c || !K(d) || U(d)) && ("fixed" === V(d).position || a(d, c))
                        }(a, g))) ? e = b : d = d.filter(a => a !== g), g = X(g)
                    }
                    return b.set(a, d), d
                }(b, this._c) : [].concat(c), d], i = ag(b, h[0], g), j = i.top, k = i.right, l = i.bottom, m = i.left;
                for (let a = 1; a < h.length; a++) {
                    let c = ag(b, h[a], g);
                    j = f(c.top, j), k = e(c.right, k), l = e(c.bottom, l), m = f(c.left, m)
                }
                return {
                    width: k - m,
                    height: l - j,
                    x: m,
                    y: j
                }
            },
            getOffsetParent: aj,
            getElementRects: async function(a) {
                let b = this.getOffsetParent || aj,
                    c = this.getDimensions,
                    d = await c(a.floating);
                return {
                    reference: function(a, b, c) {
                        let d = L(b),
                            e = I(b),
                            f = "fixed" === c,
                            g = ad(a, !0, f, b),
                            h = {
                                scrollLeft: 0,
                                scrollTop: 0
                            },
                            j = i(0);
                        if (d || !d && !f)
                            if (("body" !== G(b) || N(e)) && (h = W(b)), d) {
                                let a = ad(b, !0, f, b);
                                j.x = a.x + b.clientLeft, j.y = a.y + b.clientTop
                            } else e && (j.x = ae(e));
                        f && !d && e && (j.x = ae(e));
                        let k = !e || d || f ? i(0) : af(e, h);
                        return {
                            x: g.left + h.scrollLeft - j.x - k.x,
                            y: g.top + h.scrollTop - j.y - k.y,
                            width: g.width,
                            height: g.height
                        }
                    }(a.reference, await b(a.floating), a.strategy),
                    floating: {
                        x: 0,
                        y: 0,
                        width: d.width,
                        height: d.height
                    }
                }
            },
            getClientRects: function(a) {
                return Array.from(a.getClientRects())
            },
            getDimensions: function(a) {
                let {
                    width: b,
                    height: c
                } = $(a);
                return {
                    width: b,
                    height: c
                }
            },
            getScale: aa,
            isElement: K,
            isRTL: function(a) {
                return "rtl" === V(a).direction
            }
        };

        function al(a, b) {
            return a.x === b.x && a.y === b.y && a.width === b.width && a.height === b.height
        }
        let am = function(a) {
                return void 0 === a && (a = 0), {
                    name: "offset",
                    options: a,
                    async fn(b) {
                        var c, d;
                        let {
                            x: e,
                            y: f,
                            placement: g,
                            middlewareData: h
                        } = b, i = await async function(a, b) {
                            let {
                                placement: c,
                                platform: d,
                                elements: e
                            } = a, f = await (null == d.isRTL ? void 0 : d.isRTL(e.floating)), g = l(c), h = m(c), i = "y" === p(c), j = E.has(g) ? -1 : 1, n = f && i ? -1 : 1, o = k(b, a), {
                                mainAxis: q,
                                crossAxis: r,
                                alignmentAxis: s
                            } = "number" == typeof o ? {
                                mainAxis: o,
                                crossAxis: 0,
                                alignmentAxis: null
                            } : {
                                mainAxis: o.mainAxis || 0,
                                crossAxis: o.crossAxis || 0,
                                alignmentAxis: o.alignmentAxis
                            };
                            return h && "number" == typeof s && (r = "end" === h ? -1 * s : s), i ? {
                                x: r * n,
                                y: q * j
                            } : {
                                x: q * j,
                                y: r * n
                            }
                        }(b, a);
                        return g === (null == (c = h.offset) ? void 0 : c.placement) && null != (d = h.arrow) && d.alignmentOffset ? {} : {
                            x: e + i.x,
                            y: f + i.y,
                            data: {
                                ...i,
                                placement: g
                            }
                        }
                    }
                }
            },
            an = function(a) {
                return void 0 === a && (a = {}), {
                    name: "shift",
                    options: a,
                    async fn(b) {
                        let {
                            x: c,
                            y: d,
                            placement: g,
                            platform: h
                        } = b, {
                            mainAxis: i = !0,
                            crossAxis: j = !1,
                            limiter: m = {
                                fn: a => {
                                    let {
                                        x: b,
                                        y: c
                                    } = a;
                                    return {
                                        x: b,
                                        y: c
                                    }
                                }
                            },
                            ...o
                        } = k(a, b), q = {
                            x: c,
                            y: d
                        }, r = await h.detectOverflow(b, o), s = p(l(g)), t = n(s), u = q[t], v = q[s];
                        if (i) {
                            let a = "y" === t ? "top" : "left",
                                b = "y" === t ? "bottom" : "right",
                                c = u + r[a],
                                d = u - r[b];
                            u = f(c, e(u, d))
                        }
                        if (j) {
                            let a = "y" === s ? "top" : "left",
                                b = "y" === s ? "bottom" : "right",
                                c = v + r[a],
                                d = v - r[b];
                            v = f(c, e(v, d))
                        }
                        let w = m.fn({
                            ...b,
                            [t]: u,
                            [s]: v
                        });
                        return {
                            ...w,
                            data: {
                                x: w.x - c,
                                y: w.y - d,
                                enabled: {
                                    [t]: i,
                                    [s]: j
                                }
                            }
                        }
                    }
                }
            },
            ao = function(a) {
                return void 0 === a && (a = {}), {
                    name: "flip",
                    options: a,
                    async fn(b) {
                        var c, d, e, f, g;
                        let h, i, j, {
                                placement: n,
                                middlewareData: o,
                                rects: x,
                                initialPlacement: y,
                                platform: z,
                                elements: A
                            } = b,
                            {
                                mainAxis: B = !0,
                                crossAxis: C = !0,
                                fallbackPlacements: D,
                                fallbackStrategy: E = "bestFit",
                                fallbackAxisSideDirection: F = "none",
                                flipAlignment: G = !0,
                                ...H
                            } = k(a, b);
                        if (null != (c = o.arrow) && c.alignmentOffset) return {};
                        let I = l(n),
                            J = p(y),
                            K = l(y) === y,
                            L = await (null == z.isRTL ? void 0 : z.isRTL(A.floating)),
                            M = D || (K || !G ? [w(y)] : (h = w(y), [r(y), h, r(h)])),
                            N = "none" !== F;
                        !D && N && M.push(...(i = m(y), j = function(a, b, c) {
                            switch (a) {
                                case "top":
                                case "bottom":
                                    if (c) return b ? t : s;
                                    return b ? s : t;
                                case "left":
                                case "right":
                                    return b ? u : v;
                                default:
                                    return []
                            }
                        }(l(y), "start" === F, L), i && (j = j.map(a => a + "-" + i), G && (j = j.concat(j.map(r)))), j));
                        let O = [y, ...M],
                            P = await z.detectOverflow(b, H),
                            Q = [],
                            R = (null == (d = o.flip) ? void 0 : d.overflows) || [];
                        if (B && Q.push(P[I]), C) {
                            let a = q(n, x, L);
                            Q.push(P[a[0]], P[a[1]])
                        }
                        if (R = [...R, {
                                placement: n,
                                overflows: Q
                            }], !Q.every(a => a <= 0)) {
                            let a = ((null == (e = o.flip) ? void 0 : e.index) || 0) + 1,
                                b = O[a];
                            if (b && ("alignment" !== C || J === p(b) || R.every(a => p(a.placement) !== J || a.overflows[0] > 0))) return {
                                data: {
                                    index: a,
                                    overflows: R
                                },
                                reset: {
                                    placement: b
                                }
                            };
                            let c = null == (f = R.filter(a => a.overflows[0] <= 0).sort((a, b) => a.overflows[1] - b.overflows[1])[0]) ? void 0 : f.placement;
                            if (!c) switch (E) {
                                case "bestFit": {
                                    let a = null == (g = R.filter(a => {
                                        if (N) {
                                            let b = p(a.placement);
                                            return b === J || "y" === b
                                        }
                                        return !0
                                    }).map(a => [a.placement, a.overflows.filter(a => a > 0).reduce((a, b) => a + b, 0)]).sort((a, b) => a[1] - b[1])[0]) ? void 0 : g[0];
                                    a && (c = a);
                                    break
                                }
                                case "initialPlacement":
                                    c = y
                            }
                            if (n !== c) return {
                                reset: {
                                    placement: c
                                }
                            }
                        }
                        return {}
                    }
                }
            },
            ap = function(a) {
                return void 0 === a && (a = {}), {
                    name: "size",
                    options: a,
                    async fn(b) {
                        var c, d;
                        let g, h, {
                                placement: i,
                                rects: j,
                                platform: n,
                                elements: o
                            } = b,
                            {
                                apply: q = () => {},
                                ...r
                            } = k(a, b),
                            s = await n.detectOverflow(b, r),
                            t = l(i),
                            u = m(i),
                            v = "y" === p(i),
                            {
                                width: w,
                                height: x
                            } = j.floating;
                        "top" === t || "bottom" === t ? (g = t, h = u === (await (null == n.isRTL ? void 0 : n.isRTL(o.floating)) ? "start" : "end") ? "left" : "right") : (h = t, g = "end" === u ? "top" : "bottom");
                        let y = x - s.top - s.bottom,
                            z = w - s.left - s.right,
                            A = e(x - s[g], y),
                            B = e(w - s[h], z),
                            C = !b.middlewareData.shift,
                            D = A,
                            E = B;
                        if (null != (c = b.middlewareData.shift) && c.enabled.x && (E = z), null != (d = b.middlewareData.shift) && d.enabled.y && (D = y), C && !u) {
                            let a = f(s.left, 0),
                                b = f(s.right, 0),
                                c = f(s.top, 0),
                                d = f(s.bottom, 0);
                            v ? E = w - 2 * (0 !== a || 0 !== b ? a + b : f(s.left, s.right)) : D = x - 2 * (0 !== c || 0 !== d ? c + d : f(s.top, s.bottom))
                        }
                        await q({
                            ...b,
                            availableWidth: E,
                            availableHeight: D
                        });
                        let F = await n.getDimensions(o.floating);
                        return w !== F.width || x !== F.height ? {
                            reset: {
                                rects: !0
                            }
                        } : {}
                    }
                }
            },
            aq = function(a) {
                return void 0 === a && (a = {}), {
                    name: "hide",
                    options: a,
                    async fn(b) {
                        let {
                            rects: c,
                            platform: d
                        } = b, {
                            strategy: e = "referenceHidden",
                            ...f
                        } = k(a, b);
                        switch (e) {
                            case "referenceHidden": {
                                let a = B(await d.detectOverflow(b, {
                                    ...f,
                                    elementContext: "reference"
                                }), c.reference);
                                return {
                                    data: {
                                        referenceHiddenOffsets: a,
                                        referenceHidden: C(a)
                                    }
                                }
                            }
                            case "escaped": {
                                let a = B(await d.detectOverflow(b, {
                                    ...f,
                                    altBoundary: !0
                                }), c.floating);
                                return {
                                    data: {
                                        escapedOffsets: a,
                                        escaped: C(a)
                                    }
                                }
                            }
                            default:
                                return {}
                        }
                    }
                }
            },
            ar = a => ({
                name: "arrow",
                options: a,
                async fn(b) {
                    let {
                        x: c,
                        y: d,
                        placement: g,
                        rects: h,
                        platform: i,
                        elements: j,
                        middlewareData: l
                    } = b, {
                        element: q,
                        padding: r = 0
                    } = k(a, b) || {};
                    if (null == q) return {};
                    let s = x(r),
                        t = {
                            x: c,
                            y: d
                        },
                        u = n(p(g)),
                        v = o(u),
                        w = await i.getDimensions(q),
                        y = "y" === u,
                        z = y ? "clientHeight" : "clientWidth",
                        A = h.reference[v] + h.reference[u] - t[u] - h.floating[v],
                        B = t[u] - h.reference[u],
                        C = await (null == i.getOffsetParent ? void 0 : i.getOffsetParent(q)),
                        D = C ? C[z] : 0;
                    D && await (null == i.isElement ? void 0 : i.isElement(C)) || (D = j.floating[z] || h.floating[v]);
                    let E = D / 2 - w[v] / 2 - 1,
                        F = e(s[y ? "top" : "left"], E),
                        G = e(s[y ? "bottom" : "right"], E),
                        H = D - w[v] - G,
                        I = D / 2 - w[v] / 2 + (A / 2 - B / 2),
                        J = f(F, e(I, H)),
                        K = !l.arrow && null != m(g) && I !== J && h.reference[v] / 2 - (I < F ? F : G) - w[v] / 2 < 0,
                        L = K ? I < F ? I - F : I - H : 0;
                    return {
                        [u]: t[u] + L,
                        data: {
                            [u]: J,
                            centerOffset: I - J - L,
                            ...K && {
                                alignmentOffset: L
                            }
                        },
                        reset: K
                    }
                }
            }),
            as = function(a) {
                return void 0 === a && (a = {}), {
                    options: a,
                    fn(b) {
                        let {
                            x: c,
                            y: d,
                            placement: e,
                            rects: f,
                            middlewareData: g
                        } = b, {
                            offset: h = 0,
                            mainAxis: i = !0,
                            crossAxis: j = !0
                        } = k(a, b), m = {
                            x: c,
                            y: d
                        }, o = p(e), q = n(o), r = m[q], s = m[o], t = k(h, b), u = "number" == typeof t ? {
                            mainAxis: t,
                            crossAxis: 0
                        } : {
                            mainAxis: 0,
                            crossAxis: 0,
                            ...t
                        };
                        if (i) {
                            let a = "y" === q ? "height" : "width",
                                b = f.reference[q] - f.floating[a] + u.mainAxis,
                                c = f.reference[q] + f.reference[a] - u.mainAxis;
                            r < b ? r = b : r > c && (r = c)
                        }
                        if (j) {
                            var v, w;
                            let a = "y" === q ? "width" : "height",
                                b = E.has(l(e)),
                                c = f.reference[o] - f.floating[a] + (b && (null == (v = g.offset) ? void 0 : v[o]) || 0) + (b ? 0 : u.crossAxis),
                                d = f.reference[o] + f.reference[a] + (b ? 0 : (null == (w = g.offset) ? void 0 : w[o]) || 0) - (b ? u.crossAxis : 0);
                            s < c ? s = c : s > d && (s = d)
                        }
                        return {
                            [q]: r,
                            [o]: s
                        }
                    }
                }
            },
            at = (a, b, c) => {
                let d = new Map,
                    e = {
                        platform: ak,
                        ...c
                    },
                    f = {
                        ...e.platform,
                        _c: d
                    };
                return (async (a, b, c) => {
                    let {
                        placement: d = "bottom",
                        strategy: e = "absolute",
                        middleware: f = [],
                        platform: g
                    } = c, h = g.detectOverflow ? g : {
                        ...g,
                        detectOverflow: A
                    }, i = await (null == g.isRTL ? void 0 : g.isRTL(b)), j = await g.getElementRects({
                        reference: a,
                        floating: b,
                        strategy: e
                    }), {
                        x: k,
                        y: l
                    } = z(j, d, i), m = d, n = 0, o = {};
                    for (let c = 0; c < f.length; c++) {
                        let p = f[c];
                        if (!p) continue;
                        let {
                            name: q,
                            fn: r
                        } = p, {
                            x: s,
                            y: t,
                            data: u,
                            reset: v
                        } = await r({
                            x: k,
                            y: l,
                            initialPlacement: d,
                            placement: m,
                            strategy: e,
                            middlewareData: o,
                            rects: j,
                            platform: h,
                            elements: {
                                reference: a,
                                floating: b
                            }
                        });
                        k = null != s ? s : k, l = null != t ? t : l, o[q] = {
                            ...o[q],
                            ...u
                        }, v && n < 50 && (n++, "object" == typeof v && (v.placement && (m = v.placement), v.rects && (j = !0 === v.rects ? await g.getElementRects({
                            reference: a,
                            floating: b,
                            strategy: e
                        }) : v.rects), {
                            x: k,
                            y: l
                        } = z(j, m, i)), c = -1)
                    }
                    return {
                        x: k,
                        y: l,
                        placement: m,
                        strategy: e,
                        middlewareData: o
                    }
                })(a, b, {
                    ...e,
                    platform: f
                })
            };
        a.s(["A", 0, at, "P", 0, ar, "T", 0, am, "c", 0, aq, "e", 0, an, "g", 0, function(a) {
            return void 0 === a && (a = {}), {
                name: "inline",
                options: a,
                async fn(b) {
                    let {
                        placement: c,
                        elements: d,
                        rects: g,
                        platform: h,
                        strategy: i
                    } = b, {
                        padding: j = 2,
                        x: m,
                        y: n
                    } = k(a, b), o = Array.from(await (null == h.getClientRects ? void 0 : h.getClientRects(d.reference)) || []), q = function(a) {
                        let b = a.slice().sort((a, b) => a.y - b.y),
                            c = [],
                            d = null;
                        for (let a = 0; a < b.length; a++) {
                            let e = b[a];
                            !d || e.y - d.y > d.height / 2 ? c.push([e]) : c[c.length - 1].push(e), d = e
                        }
                        return c.map(a => y(D(a)))
                    }(o), r = y(D(o)), s = x(j), t = await h.getElementRects({
                        reference: {
                            getBoundingClientRect: function() {
                                if (2 === q.length && q[0].left > q[1].right && null != m && null != n) return q.find(a => m > a.left - s.left && m < a.right + s.right && n > a.top - s.top && n < a.bottom + s.bottom) || r;
                                if (q.length >= 2) {
                                    if ("y" === p(c)) {
                                        let a = q[0],
                                            b = q[q.length - 1],
                                            d = "top" === l(c),
                                            e = a.top,
                                            f = b.bottom,
                                            g = d ? a.left : b.left,
                                            h = d ? a.right : b.right;
                                        return {
                                            top: e,
                                            bottom: f,
                                            left: g,
                                            right: h,
                                            width: h - g,
                                            height: f - e,
                                            x: g,
                                            y: e
                                        }
                                    }
                                    let a = "left" === l(c),
                                        b = f(...q.map(a => a.right)),
                                        d = e(...q.map(a => a.left)),
                                        g = q.filter(c => a ? c.left === d : c.right === b),
                                        h = g[0].top,
                                        i = g[g.length - 1].bottom;
                                    return {
                                        top: h,
                                        bottom: i,
                                        left: d,
                                        right: b,
                                        width: b - d,
                                        height: i - h,
                                        x: d,
                                        y: h
                                    }
                                }
                                return r
                            }
                        },
                        floating: d.floating,
                        strategy: i
                    });
                    return g.reference.x !== t.reference.x || g.reference.y !== t.reference.y || g.reference.width !== t.reference.width || g.reference.height !== t.reference.height ? {
                        reset: {
                            rects: t
                        }
                    } : {}
                }
            }
        }, "n", 0, function(a, b, c, d) {
            let g;
            void 0 === d && (d = {});
            let {
                ancestorScroll: i = !0,
                ancestorResize: j = !0,
                elementResize: k = "function" == typeof ResizeObserver,
                layoutShift: l = "function" == typeof IntersectionObserver,
                animationFrame: m = !1
            } = d, n = _(a), o = i || j ? [...n ? Y(n) : [], ...b ? Y(b) : []] : [];
            o.forEach(a => {
                i && a.addEventListener("scroll", c, {
                    passive: !0
                }), j && a.addEventListener("resize", c)
            });
            let p = n && l ? function(a, b) {
                    let c, d = null,
                        g = I(a);

                    function i() {
                        var a;
                        clearTimeout(c), null == (a = d) || a.disconnect(), d = null
                    }
                    return ! function j(k, l) {
                        void 0 === k && (k = !1), void 0 === l && (l = 1), i();
                        let m = a.getBoundingClientRect(),
                            {
                                left: n,
                                top: o,
                                width: p,
                                height: q
                            } = m;
                        if (k || b(), !p || !q) return;
                        let r = {
                                rootMargin: -h(o) + "px " + -h(g.clientWidth - (n + p)) + "px " + -h(g.clientHeight - (o + q)) + "px " + -h(n) + "px",
                                threshold: f(0, e(1, l)) || 1
                            },
                            s = !0;

                        function t(b) {
                            let d = b[0].intersectionRatio;
                            if (d !== l) {
                                if (!s) return j();
                                d ? j(!1, d) : c = setTimeout(() => {
                                    j(!1, 1e-7)
                                }, 1e3)
                            }
                            1 !== d || al(m, a.getBoundingClientRect()) || j(), s = !1
                        }
                        try {
                            d = new IntersectionObserver(t, {
                                ...r,
                                root: g.ownerDocument
                            })
                        } catch (a) {
                            d = new IntersectionObserver(t, r)
                        }
                        d.observe(a)
                    }(!0), i
                }(n, c) : null,
                q = -1,
                r = null;
            k && (r = new ResizeObserver(a => {
                let [d] = a;
                d && d.target === n && r && b && (r.unobserve(b), cancelAnimationFrame(q), q = requestAnimationFrame(() => {
                    var a;
                    null == (a = r) || a.observe(b)
                })), c()
            }), n && !m && r.observe(n), b && r.observe(b));
            let s = m ? ad(a) : null;
            return m && function b() {
                let d = ad(a);
                s && !al(s, d) && c(), s = d, g = requestAnimationFrame(b)
            }(), c(), () => {
                var a;
                o.forEach(a => {
                    i && a.removeEventListener("scroll", c), j && a.removeEventListener("resize", c)
                }), null == p || p(), null == (a = r) || a.disconnect(), r = null, m && cancelAnimationFrame(g)
            }
        }, "o", 0, as, "p", 0, function(a) {
            return void 0 === a && (a = {}), {
                name: "autoPlacement",
                options: a,
                async fn(b) {
                    var c, e, f, g;
                    let {
                        rects: h,
                        middlewareData: i,
                        placement: j,
                        platform: n,
                        elements: o
                    } = b, {
                        crossAxis: p = !1,
                        alignment: s,
                        allowedPlacements: t = d,
                        autoAlignment: u = !0,
                        ...v
                    } = k(a, b), w = void 0 !== s || t === d ? ((g = s || null) ? [...t.filter(a => m(a) === g), ...t.filter(a => m(a) !== g)] : t.filter(a => l(a) === a)).filter(a => !g || m(a) === g || !!u && r(a) !== a) : t, x = await n.detectOverflow(b, v), y = (null == (c = i.autoPlacement) ? void 0 : c.index) || 0, z = w[y];
                    if (null == z) return {};
                    let A = q(z, h, await (null == n.isRTL ? void 0 : n.isRTL(o.floating)));
                    if (j !== z) return {
                        reset: {
                            placement: w[0]
                        }
                    };
                    let B = [x[l(z)], x[A[0]], x[A[1]]],
                        C = [...(null == (e = i.autoPlacement) ? void 0 : e.overflows) || [], {
                            placement: z,
                            overflows: B
                        }],
                        D = w[y + 1];
                    if (D) return {
                        data: {
                            index: y + 1,
                            overflows: C
                        },
                        reset: {
                            placement: D
                        }
                    };
                    let E = C.map(a => {
                            let b = m(a.placement);
                            return [a.placement, b && p ? a.overflows.slice(0, 2).reduce((a, b) => a + b, 0) : a.overflows[0], a.overflows]
                        }).sort((a, b) => a[1] - b[1]),
                        F = (null == (f = E.filter(a => a[2].slice(0, m(a[0]) ? 2 : 3).every(a => a <= 0))[0]) ? void 0 : f[0]) || E[0][0];
                    return F !== j ? {
                        data: {
                            index: y + 1,
                            overflows: C
                        },
                        reset: {
                            placement: F
                        }
                    } : {}
                }
            }
        }, "q", 0, ap, "x", 0, ao], 350303);
        var au = a.i(643766),
            av = a.i(860663),
            aw = "u" > typeof document ? au.useLayoutEffect : function() {};

        function ax(a, b) {
            let c, d, e;
            if (a === b) return !0;
            if (typeof a != typeof b) return !1;
            if ("function" == typeof a && a.toString() === b.toString()) return !0;
            if (a && b && "object" == typeof a) {
                if (Array.isArray(a)) {
                    if ((c = a.length) !== b.length) return !1;
                    for (d = c; 0 != d--;)
                        if (!ax(a[d], b[d])) return !1;
                    return !0
                }
                if ((c = (e = Object.keys(a)).length) !== Object.keys(b).length) return !1;
                for (d = c; 0 != d--;)
                    if (!({}).hasOwnProperty.call(b, e[d])) return !1;
                for (d = c; 0 != d--;) {
                    let c = e[d];
                    if (("_owner" !== c || !a.$$typeof) && !ax(a[c], b[c])) return !1
                }
                return !0
            }
            return a != a && b != b
        }

        function ay(a) {
            return "u" < typeof window ? 1 : (a.ownerDocument.defaultView || window).devicePixelRatio || 1
        }

        function az(a, b) {
            let c = ay(a);
            return Math.round(b * c) / c
        }

        function aA(a) {
            let b = au.useRef(a);
            return aw(() => {
                b.current = a
            }), b
        }
        a.s(["E", 0, function(a) {
            void 0 === a && (a = {});
            let {
                placement: b = "bottom",
                strategy: c = "absolute",
                middleware: d = [],
                platform: e,
                elements: {
                    reference: f,
                    floating: g
                } = {},
                transform: h = !0,
                whileElementsMounted: i,
                open: j
            } = a, [k, l] = au.useState({
                x: 0,
                y: 0,
                strategy: c,
                placement: b,
                middlewareData: {},
                isPositioned: !1
            }), [m, n] = au.useState(d);
            ax(m, d) || n(d);
            let [o, p] = au.useState(null), [q, r] = au.useState(null), s = au.useCallback(a => {
                a !== w.current && (w.current = a, p(a))
            }, []), t = au.useCallback(a => {
                a !== x.current && (x.current = a, r(a))
            }, []), u = f || o, v = g || q, w = au.useRef(null), x = au.useRef(null), y = au.useRef(k), z = null != i, A = aA(i), B = aA(e), C = aA(j), D = au.useCallback(() => {
                if (!w.current || !x.current) return;
                let a = {
                    placement: b,
                    strategy: c,
                    middleware: m
                };
                B.current && (a.platform = B.current), at(w.current, x.current, a).then(a => {
                    let b = {
                        ...a,
                        isPositioned: !1 !== C.current
                    };
                    E.current && !ax(y.current, b) && (y.current = b, av.flushSync(() => {
                        l(b)
                    }))
                })
            }, [m, b, c, B, C]);
            aw(() => {
                !1 === j && y.current.isPositioned && (y.current.isPositioned = !1, l(a => ({
                    ...a,
                    isPositioned: !1
                })))
            }, [j]);
            let E = au.useRef(!1);
            aw(() => (E.current = !0, () => {
                E.current = !1
            }), []), aw(() => {
                if (u && (w.current = u), v && (x.current = v), u && v) {
                    if (A.current) return A.current(u, v, D);
                    D()
                }
            }, [u, v, D, A, z]);
            let F = au.useMemo(() => ({
                    reference: w,
                    floating: x,
                    setReference: s,
                    setFloating: t
                }), [s, t]),
                G = au.useMemo(() => ({
                    reference: u,
                    floating: v
                }), [u, v]),
                H = au.useMemo(() => {
                    let a = {
                        position: c,
                        left: 0,
                        top: 0
                    };
                    if (!G.floating) return a;
                    let b = az(G.floating, k.x),
                        d = az(G.floating, k.y);
                    return h ? {
                        ...a,
                        transform: "translate(" + b + "px, " + d + "px)",
                        ...ay(G.floating) >= 1.5 && {
                            willChange: "transform"
                        }
                    } : {
                        position: c,
                        left: b,
                        top: d
                    }
                }, [c, h, G.floating, k.x, k.y]);
            return au.useMemo(() => ({
                ...k,
                update: D,
                refs: F,
                elements: G,
                floatingStyles: H
            }), [k, D, F, G, H])
        }, "P", 0, (a, b) => {
            let c = {
                name: "arrow",
                options: a,
                fn(b) {
                    let {
                        element: c,
                        padding: d
                    } = "function" == typeof a ? a(b) : a;
                    return c && ({}).hasOwnProperty.call(c, "current") ? null != c.current ? ar({
                        element: c.current,
                        padding: d
                    }).fn(b) : {} : c ? ar({
                        element: c,
                        padding: d
                    }).fn(b) : {}
                }
            };
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }, "T", 0, (a, b) => {
            let c = am(a);
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }, "c", 0, (a, b) => {
            let c = aq(a);
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }, "e", 0, (a, b) => {
            let c = an(a);
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }, "n", 0, (a, b) => ({
            fn: as(a).fn,
            options: [a, b]
        }), "o", 0, (a, b) => {
            let c = ap(a);
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }, "x", 0, (a, b) => {
            let c = ao(a);
            return {
                name: c.name,
                fn: c.fn,
                options: [a, b]
            }
        }], 980891)
    }, 790067, 292123, a => {
        a.s(["f", 0, function(a, b) {
            let [c, d] = b;
            return Math.min(d, Math.max(c, a))
        }], 790067);
        var b = a.i(643766),
            c = a.i(859726),
            d = a.i(120297),
            e = a.i(393225),
            f = a.i(785517);
        a.s(["f", 0, function(a) {
            let g = a + "CollectionProvider",
                [h, i] = (0, c.c)(g),
                [j, k] = h(g, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }),
                l = a => {
                    let {
                        scope: c,
                        children: d
                    } = a, e = b.default.useRef(null), g = b.default.useRef(new Map).current;
                    return (0, f.jsx)(j, {
                        scope: c,
                        itemMap: g,
                        collectionRef: e,
                        children: d
                    })
                };
            l.displayName = g;
            let m = a + "CollectionSlot",
                n = (0, e.f)(m),
                o = b.default.forwardRef((a, b) => {
                    let {
                        scope: c,
                        children: e
                    } = a, g = k(m, c), h = (0, d.j)(b, g.collectionRef);
                    return (0, f.jsx)(n, {
                        ref: h,
                        children: e
                    })
                });
            o.displayName = m;
            let p = a + "CollectionItemSlot",
                q = "data-radix-collection-item",
                r = (0, e.f)(p),
                s = b.default.forwardRef((a, c) => {
                    let {
                        scope: e,
                        children: g,
                        ...h
                    } = a, i = b.default.useRef(null), j = (0, d.j)(c, i), l = k(p, e);
                    return b.default.useEffect(() => (l.itemMap.set(i, {
                        ref: i,
                        ...h
                    }), () => void l.itemMap.delete(i))), (0, f.jsx)(r, {
                        ...{
                            [q]: ""
                        },
                        ref: j,
                        children: g
                    })
                });
            return s.displayName = p, [{
                Provider: l,
                Slot: o,
                ItemSlot: s
            }, function(c) {
                let d = k(a + "CollectionConsumer", c);
                return b.default.useCallback(() => {
                    let a = d.collectionRef.current;
                    if (!a) return [];
                    let b = Array.from(a.querySelectorAll("[".concat(q, "]")));
                    return Array.from(d.itemMap.values()).sort((a, c) => b.indexOf(a.ref.current) - b.indexOf(c.ref.current))
                }, [d.collectionRef, d.itemMap])
            }, i]
        }], 292123)
    }, 754416, 983363, 987410, 169829, 729208, 806416, 819205, 620225, 820215, a => {
        function b(a, b) {
            let {
                checkForDefaultPrevented: c = !0
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return function(d) {
                if (null == a || a(d), !1 === c || !d.defaultPrevented) return null == b ? void 0 : b(d)
            }
        }
        a.s(["f", 0, b], 754416);
        var c, d, e = a.i(643766);

        function f(a, b) {
            if ("function" == typeof a) return a(b);
            null != a && (a.current = b)
        }

        function g() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return a => {
                let c = !1,
                    d = b.map(b => {
                        let d = f(b, a);
                        return c || "function" != typeof d || (c = !0), d
                    });
                if (c) return () => {
                    for (let a = 0; a < d.length; a++) {
                        let c = d[a];
                        "function" == typeof c ? c() : f(b[a], null)
                    }
                }
            }
        }

        function h() {
            for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
            return e.useCallback(g(...b), b)
        }
        a.s(["Q", 0, g, "j", 0, h], 983363);
        var i = a.i(785517);
        a.s(["f", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                c = [],
                d = () => {
                    let b = c.map(a => e.createContext(a));
                    return function(c) {
                        let d = (null == c ? void 0 : c[a]) || b;
                        return e.useMemo(() => ({
                            ["__scope".concat(a)]: {
                                ...c,
                                [a]: d
                            }
                        }), [c, d])
                    }
                };
            return d.scopeName = a, [function(b, d) {
                let f = e.createContext(d),
                    g = c.length;
                c = [...c, d];
                let h = b => {
                    var c;
                    let {
                        scope: d,
                        children: h,
                        ...j
                    } = b, k = (null == d || null == (c = d[a]) ? void 0 : c[g]) || f, l = e.useMemo(() => j, Object.values(j));
                    return (0, i.jsx)(k.Provider, {
                        value: l,
                        children: h
                    })
                };
                return h.displayName = b + "Provider", [h, function(c, h) {
                    var i;
                    let j = (null == h || null == (i = h[a]) ? void 0 : i[g]) || f,
                        k = e.useContext(j);
                    if (k) return k;
                    if (void 0 !== d) return d;
                    throw Error("`".concat(c, "` must be used within `").concat(b, "`"))
                }]
            }, function() {
                for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                let d = b[0];
                if (1 === b.length) return d;
                let f = () => {
                    let a = b.map(a => ({
                        useScope: a(),
                        scopeName: a.scopeName
                    }));
                    return function(b) {
                        let c = a.reduce((a, c) => {
                            let {
                                useScope: d,
                                scopeName: e
                            } = c, f = d(b)["__scope".concat(e)];
                            return {
                                ...a,
                                ...f
                            }
                        }, {});
                        return e.useMemo(() => ({
                            ["__scope".concat(d.scopeName)]: c
                        }), [c])
                    }
                };
                return f.scopeName = d.scopeName, f
            }(d, ...b)]
        }], 987410);
        var j = a.i(860663),
            k = e.forwardRef((a, b) => {
                let {
                    children: c,
                    ...d
                } = a, f = e.Children.toArray(c), g = f.find(n);
                if (g) {
                    let a = g.props.children,
                        c = f.map(b => b !== g ? b : e.Children.count(a) > 1 ? e.Children.only(null) : e.isValidElement(a) ? a.props.children : null);
                    return (0, i.jsx)(l, {
                        ...d,
                        ref: b,
                        children: e.isValidElement(a) ? e.cloneElement(a, void 0, c) : null
                    })
                }
                return (0, i.jsx)(l, {
                    ...d,
                    ref: b,
                    children: c
                })
            });
        k.displayName = "Slot";
        var l = e.forwardRef((a, b) => {
            let {
                children: c,
                ...d
            } = a;
            if (e.isValidElement(c)) {
                var f, h, i;
                let a, j, k = (j = (a = null == (h = Object.getOwnPropertyDescriptor((f = c).props, "ref")) ? void 0 : h.get) && "isReactWarning" in a && a.isReactWarning) ? f.ref : (j = (a = null == (i = Object.getOwnPropertyDescriptor(f, "ref")) ? void 0 : i.get) && "isReactWarning" in a && a.isReactWarning) ? f.props.ref : f.props.ref || f.ref;
                return e.cloneElement(c, {
                    ... function(a, b) {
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
                    }(d, c.props),
                    ref: b ? g(b, k) : k
                })
            }
            return e.Children.count(c) > 1 ? e.Children.only(null) : null
        });
        l.displayName = "SlotClone";
        var m = a => {
            let {
                children: b
            } = a;
            return (0, i.jsx)(i.Fragment, {
                children: b
            })
        };

        function n(a) {
            return e.isValidElement(a) && a.type === m
        }
        a.s(["M", 0, k, "V", 0, m], 169829);
        var o = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce((a, b) => {
            let c = e.forwardRef((a, c) => {
                let {
                    asChild: d,
                    ...e
                } = a, f = d ? k : b;
                return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, i.jsx)(f, {
                    ...e,
                    ref: c
                })
            });
            return c.displayName = "Primitive.".concat(b), {
                ...a,
                [b]: c
            }
        }, {});

        function p(a, b) {
            a && j.flushSync(() => a.dispatchEvent(b))
        }

        function q(a) {
            let b = e.useRef(a);
            return e.useEffect(() => {
                b.current = a
            }), e.useMemo(() => function() {
                for (var a, c = arguments.length, d = Array(c), e = 0; e < c; e++) d[e] = arguments[e];
                return null == (a = b.current) ? void 0 : a.call(b, ...d)
            }, [])
        }
        a.s(["V", 0, o, "u", 0, p], 729208), a.s(["f", 0, q], 806416);
        var r = "dismissableLayer.update",
            s = e.createContext({
                layers: new Set,
                layersWithOutsidePointerEventsDisabled: new Set,
                branches: new Set
            }),
            t = e.forwardRef((a, d) => {
                var f, g;
                let {
                    disableOutsidePointerEvents: j = !1,
                    onEscapeKeyDown: k,
                    onPointerDownOutside: l,
                    onFocusOutside: m,
                    onInteractOutside: n,
                    onDismiss: p,
                    ...t
                } = a, w = e.useContext(s), [x, y] = e.useState(null), z = null != (f = null == x ? void 0 : x.ownerDocument) ? f : null == (g = globalThis) ? void 0 : g.document, [, A] = e.useState({}), B = h(d, a => y(a)), C = Array.from(w.layers), [D] = [...w.layersWithOutsidePointerEventsDisabled].slice(-1), E = C.indexOf(D), F = x ? C.indexOf(x) : -1, G = w.layersWithOutsidePointerEventsDisabled.size > 0, H = F >= E, I = function(a) {
                    var b;
                    let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        d = q(a),
                        f = e.useRef(!1),
                        g = e.useRef(() => {});
                    return e.useEffect(() => {
                        let a = a => {
                                if (a.target && !f.current) {
                                    let b = function() {
                                            v("dismissableLayer.pointerDownOutside", d, e, {
                                                discrete: !0
                                            })
                                        },
                                        e = {
                                            originalEvent: a
                                        };
                                    "touch" === a.pointerType ? (c.removeEventListener("click", g.current), g.current = b, c.addEventListener("click", g.current, {
                                        once: !0
                                    })) : b()
                                } else c.removeEventListener("click", g.current);
                                f.current = !1
                            },
                            b = window.setTimeout(() => {
                                c.addEventListener("pointerdown", a)
                            }, 0);
                        return () => {
                            window.clearTimeout(b), c.removeEventListener("pointerdown", a), c.removeEventListener("click", g.current)
                        }
                    }, [c, d]), {
                        onPointerDownCapture: () => f.current = !0
                    }
                }(a => {
                    let b = a.target,
                        c = [...w.branches].some(a => a.contains(b));
                    H && !c && (null == l || l(a), null == n || n(a), a.defaultPrevented || null == p || p())
                }, z), J = function(a) {
                    var b;
                    let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        d = q(a),
                        f = e.useRef(!1);
                    return e.useEffect(() => {
                        let a = a => {
                            a.target && !f.current && v("dismissableLayer.focusOutside", d, {
                                originalEvent: a
                            }, {
                                discrete: !1
                            })
                        };
                        return c.addEventListener("focusin", a), () => c.removeEventListener("focusin", a)
                    }, [c, d]), {
                        onFocusCapture: () => f.current = !0,
                        onBlurCapture: () => f.current = !1
                    }
                }(a => {
                    let b = a.target;
                    ![...w.branches].some(a => a.contains(b)) && (null == m || m(a), null == n || n(a), a.defaultPrevented || null == p || p())
                }, z);
                return ! function(a) {
                    var b;
                    let c = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null == (b = globalThis) ? void 0 : b.document,
                        d = q(a);
                    e.useEffect(() => {
                        let a = a => {
                            "Escape" === a.key && d(a)
                        };
                        return c.addEventListener("keydown", a, {
                            capture: !0
                        }), () => c.removeEventListener("keydown", a, {
                            capture: !0
                        })
                    }, [d, c])
                }(a => {
                    F === w.layers.size - 1 && (null == k || k(a), !a.defaultPrevented && p && (a.preventDefault(), p()))
                }, z), e.useEffect(() => {
                    if (x) return j && (0 === w.layersWithOutsidePointerEventsDisabled.size && (c = z.body.style.pointerEvents, z.body.style.pointerEvents = "none"), w.layersWithOutsidePointerEventsDisabled.add(x)), w.layers.add(x), u(), () => {
                        j && 1 === w.layersWithOutsidePointerEventsDisabled.size && (z.body.style.pointerEvents = c)
                    }
                }, [x, z, j, w]), e.useEffect(() => () => {
                    x && (w.layers.delete(x), w.layersWithOutsidePointerEventsDisabled.delete(x), u())
                }, [x, w]), e.useEffect(() => {
                    let a = () => A({});
                    return document.addEventListener(r, a), () => document.removeEventListener(r, a)
                }, []), (0, i.jsx)(o.div, {
                    ...t,
                    ref: B,
                    style: {
                        pointerEvents: G ? H ? "auto" : "none" : void 0,
                        ...a.style
                    },
                    onFocusCapture: b(a.onFocusCapture, J.onFocusCapture),
                    onBlurCapture: b(a.onBlurCapture, J.onBlurCapture),
                    onPointerDownCapture: b(a.onPointerDownCapture, I.onPointerDownCapture)
                })
            });

        function u() {
            let a = new CustomEvent(r);
            document.dispatchEvent(a)
        }

        function v(a, b, c, d) {
            let {
                discrete: e
            } = d, f = c.originalEvent.target, g = new CustomEvent(a, {
                bubbles: !1,
                cancelable: !0,
                detail: c
            });
            b && f.addEventListener(a, b, {
                once: !0
            }), e ? p(f, g) : f.dispatchEvent(g)
        }
        t.displayName = "DismissableLayer", e.forwardRef((a, b) => {
            let c = e.useContext(s),
                d = e.useRef(null),
                f = h(b, d);
            return e.useEffect(() => {
                let a = d.current;
                if (a) return c.branches.add(a), () => {
                    c.branches.delete(a)
                }
            }, [c.branches]), (0, i.jsx)(o.div, {
                ...a,
                ref: f
            })
        }).displayName = "DismissableLayerBranch", a.s(["f", 0, t], 819205);
        var w = (null == (d = globalThis) ? void 0 : d.document) ? e.useLayoutEffect : () => {};
        a.s(["f", 0, w], 620225);
        var x = e["useId".toString()] || (() => void 0),
            y = 0;
        a.s(["f", 0, function(a) {
            let [b, c] = e.useState(x());
            return w(() => {
                a || c(a => null != a ? a : String(y++))
            }, [a]), a || (b ? "radix-".concat(b) : "")
        }], 820215)
    }, 950020, a => {
        "u" > typeof window && window.document && window.document.createElement, a.s(["f", 0, function(a, b) {
            let {
                checkForDefaultPrevented: c = !0
            } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
            return function(d) {
                if (null == a || a(d), !1 === c || !d.defaultPrevented) return null == b ? void 0 : b(d)
            }
        }])
    }, 855076, a => {
        var b = a.i(643766),
            c = a.i(760869),
            d = a.i(785517),
            e = b.forwardRef((a, b) => {
                let {
                    children: e,
                    width: f = 10,
                    height: g = 5,
                    ...h
                } = a;
                return (0, d.jsx)(c.V.svg, {
                    ...h,
                    ref: b,
                    width: f,
                    height: g,
                    viewBox: "0 0 30 10",
                    preserveAspectRatio: "none",
                    children: a.asChild ? e : (0, d.jsx)("polygon", {
                        points: "0,0 30,0 15,10"
                    })
                })
            });
        e.displayName = "Arrow", a.s(["f", 0, e])
    }, 692178, a => {
        a.i(402793), a.i(854530), a.i(422176);
        var b = a.i(643766),
            c = a.i(859726),
            d = a.i(120297),
            e = a.i(831153),
            f = a.i(785517);
        a.s(["f", 0, function(a) {
            let g = a + "CollectionProvider",
                [h, i] = (0, c.c)(g),
                [j, k] = h(g, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }),
                l = a => {
                    let {
                        scope: c,
                        children: d
                    } = a, e = b.default.useRef(null), g = b.default.useRef(new Map).current;
                    return (0, f.jsx)(j, {
                        scope: c,
                        itemMap: g,
                        collectionRef: e,
                        children: d
                    })
                };
            l.displayName = g;
            let m = a + "CollectionSlot",
                n = (0, e.f)(m),
                o = b.default.forwardRef((a, b) => {
                    let {
                        scope: c,
                        children: e
                    } = a, g = k(m, c), h = (0, d.j)(b, g.collectionRef);
                    return (0, f.jsx)(n, {
                        ref: h,
                        children: e
                    })
                });
            o.displayName = m;
            let p = a + "CollectionItemSlot",
                q = "data-radix-collection-item",
                r = (0, e.f)(p),
                s = b.default.forwardRef((a, c) => {
                    let {
                        scope: e,
                        children: g,
                        ...h
                    } = a, i = b.default.useRef(null), j = (0, d.j)(c, i), l = k(p, e);
                    return b.default.useEffect(() => (l.itemMap.set(i, {
                        ref: i,
                        ...h
                    }), () => void l.itemMap.delete(i))), (0, f.jsx)(r, {
                        ...{
                            [q]: ""
                        },
                        ref: j,
                        children: g
                    })
                });
            return s.displayName = p, [{
                Provider: l,
                Slot: o,
                ItemSlot: s
            }, function(c) {
                let d = k(a + "CollectionConsumer", c);
                return b.default.useCallback(() => {
                    let a = d.collectionRef.current;
                    if (!a) return [];
                    let b = Array.from(a.querySelectorAll("[".concat(q, "]")));
                    return Array.from(d.itemMap.values()).sort((a, c) => b.indexOf(a.ref.current) - b.indexOf(c.ref.current))
                }, [d.collectionRef, d.itemMap])
            }, i]
        }])
    }, 981896, a => {
        var b = a.i(643766);
        a.i(785517);
        var c = b.createContext(void 0);
        a.s(["f", 0, function(a) {
            let d = b.useContext(c);
            return a || d || "ltr"
        }])
    }, 539377, a => {
        var b = a.i(643766),
            c = a.i(7724),
            d = a.i(120297),
            e = a.i(859726),
            f = a.i(434378),
            g = a.i(505953),
            h = a.i(615951),
            i = a.i(257165),
            j = a.i(718810),
            k = a.i(517365),
            l = a.i(644227),
            m = a.i(760869),
            n = a.i(393225),
            o = a.i(493430),
            p = a.i(714724),
            q = a.i(633089),
            r = a.i(785517),
            s = "Popover",
            [t, u] = (0, e.c)(s, [j.y]),
            v = (0, j.y)(),
            [w, x] = t(s),
            y = a => {
                let {
                    __scopePopover: c,
                    children: d,
                    open: e,
                    defaultOpen: f,
                    onOpenChange: g,
                    modal: h = !1
                } = a, k = v(c), l = b.useRef(null), [m, n] = b.useState(!1), [p = !1, q] = (0, o.f)({
                    prop: e,
                    defaultProp: f,
                    onChange: g
                });
                return (0, r.jsx)(j.F, {
                    ...k,
                    children: (0, r.jsx)(w, {
                        scope: c,
                        contentId: (0, i.f)(),
                        triggerRef: l,
                        open: p,
                        onOpenChange: q,
                        onOpenToggle: b.useCallback(() => q(a => !a), [q]),
                        hasCustomAnchor: m,
                        onCustomAnchorAdd: b.useCallback(() => n(!0), []),
                        onCustomAnchorRemove: b.useCallback(() => n(!1), []),
                        modal: h,
                        children: d
                    })
                })
            };
        y.displayName = s;
        var z = "PopoverAnchor",
            A = b.forwardRef((a, c) => {
                let {
                    __scopePopover: d,
                    ...e
                } = a, f = x(z, d), g = v(d), {
                    onCustomAnchorAdd: h,
                    onCustomAnchorRemove: i
                } = f;
                return b.useEffect(() => (h(), () => i()), [h, i]), (0, r.jsx)(j.g, {
                    ...g,
                    ...e,
                    ref: c
                })
            });
        A.displayName = z;
        var B = "PopoverTrigger",
            C = b.forwardRef((a, b) => {
                let {
                    __scopePopover: e,
                    ...f
                } = a, g = x(B, e), h = v(e), i = (0, d.j)(b, g.triggerRef), k = (0, r.jsx)(m.V.button, {
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": g.open,
                    "aria-controls": g.contentId,
                    "data-state": Q(g.open),
                    ...f,
                    ref: i,
                    onClick: (0, c.f)(a.onClick, g.onOpenToggle)
                });
                return g.hasCustomAnchor ? k : (0, r.jsx)(j.g, {
                    asChild: !0,
                    ...h,
                    children: k
                })
            });
        C.displayName = B;
        var D = "PopoverPortal",
            [E, F] = t(D, {
                forceMount: void 0
            }),
            G = a => {
                let {
                    __scopePopover: b,
                    forceMount: c,
                    children: d,
                    container: e
                } = a, f = x(D, b);
                return (0, r.jsx)(E, {
                    scope: b,
                    forceMount: c,
                    children: (0, r.jsx)(l.f, {
                        present: c || f.open,
                        children: (0, r.jsx)(k.f, {
                            asChild: !0,
                            container: e,
                            children: d
                        })
                    })
                })
            };
        G.displayName = D;
        var H = "PopoverContent",
            I = b.forwardRef((a, b) => {
                let c = F(H, a.__scopePopover),
                    {
                        forceMount: d = c.forceMount,
                        ...e
                    } = a,
                    f = x(H, a.__scopePopover);
                return (0, r.jsx)(l.f, {
                    present: d || f.open,
                    children: f.modal ? (0, r.jsx)(K, {
                        ...e,
                        ref: b
                    }) : (0, r.jsx)(L, {
                        ...e,
                        ref: b
                    })
                })
            });
        I.displayName = H;
        var J = (0, n.f)("PopoverContent.RemoveScroll"),
            K = b.forwardRef((a, e) => {
                let f = x(H, a.__scopePopover),
                    g = b.useRef(null),
                    h = (0, d.j)(e, g),
                    i = b.useRef(!1);
                return b.useEffect(() => {
                    let a = g.current;
                    if (a) return (0, p.f)(a)
                }, []), (0, r.jsx)(q.f, {
                    as: J,
                    allowPinchZoom: !0,
                    children: (0, r.jsx)(M, {
                        ...a,
                        ref: h,
                        trapFocus: f.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: (0, c.f)(a.onCloseAutoFocus, a => {
                            var b;
                            a.preventDefault(), i.current || null == (b = f.triggerRef.current) || b.focus()
                        }),
                        onPointerDownOutside: (0, c.f)(a.onPointerDownOutside, a => {
                            let b = a.detail.originalEvent,
                                c = 0 === b.button && !0 === b.ctrlKey;
                            i.current = 2 === b.button || c
                        }, {
                            checkForDefaultPrevented: !1
                        }),
                        onFocusOutside: (0, c.f)(a.onFocusOutside, a => a.preventDefault(), {
                            checkForDefaultPrevented: !1
                        })
                    })
                })
            }),
            L = b.forwardRef((a, c) => {
                let d = x(H, a.__scopePopover),
                    e = b.useRef(!1),
                    f = b.useRef(!1);
                return (0, r.jsx)(M, {
                    ...a,
                    ref: c,
                    trapFocus: !1,
                    disableOutsidePointerEvents: !1,
                    onCloseAutoFocus: b => {
                        var c, g;
                        null == (c = a.onCloseAutoFocus) || c.call(a, b), b.defaultPrevented || (e.current || null == (g = d.triggerRef.current) || g.focus(), b.preventDefault()), e.current = !1, f.current = !1
                    },
                    onInteractOutside: b => {
                        var c, g;
                        null == (c = a.onInteractOutside) || c.call(a, b), b.defaultPrevented || (e.current = !0, "pointerdown" === b.detail.originalEvent.type && (f.current = !0));
                        let h = b.target;
                        (null == (g = d.triggerRef.current) ? void 0 : g.contains(h)) && b.preventDefault(), "focusin" === b.detail.originalEvent.type && f.current && b.preventDefault()
                    }
                })
            }),
            M = b.forwardRef((a, b) => {
                let {
                    __scopePopover: c,
                    trapFocus: d,
                    onOpenAutoFocus: e,
                    onCloseAutoFocus: i,
                    disableOutsidePointerEvents: k,
                    onEscapeKeyDown: l,
                    onPointerDownOutside: m,
                    onFocusOutside: n,
                    onInteractOutside: o,
                    ...p
                } = a, q = x(H, c), s = v(c);
                return (0, g.f)(), (0, r.jsx)(h.f, {
                    asChild: !0,
                    loop: !0,
                    trapped: d,
                    onMountAutoFocus: e,
                    onUnmountAutoFocus: i,
                    children: (0, r.jsx)(f.f, {
                        asChild: !0,
                        disableOutsidePointerEvents: k,
                        onInteractOutside: o,
                        onEscapeKeyDown: l,
                        onPointerDownOutside: m,
                        onFocusOutside: n,
                        onDismiss: () => q.onOpenChange(!1),
                        children: (0, r.jsx)(j.c, {
                            "data-state": Q(q.open),
                            role: "dialog",
                            id: q.contentId,
                            ...s,
                            ...p,
                            ref: b,
                            style: {
                                ...p.style,
                                "--radix-popover-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-popover-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-popover-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-popover-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-popover-trigger-height": "var(--radix-popper-anchor-height)"
                            }
                        })
                    })
                })
            }),
            N = "PopoverClose",
            O = b.forwardRef((a, b) => {
                let {
                    __scopePopover: d,
                    ...e
                } = a, f = x(N, d);
                return (0, r.jsx)(m.V.button, {
                    type: "button",
                    ...e,
                    ref: b,
                    onClick: (0, c.f)(a.onClick, () => f.onOpenChange(!1))
                })
            });
        O.displayName = N;
        var P = b.forwardRef((a, b) => {
            let {
                __scopePopover: c,
                ...d
            } = a, e = v(c);
            return (0, r.jsx)(j.j, {
                ...e,
                ...d,
                ref: b
            })
        });

        function Q(a) {
            return a ? "open" : "closed"
        }
        P.displayName = "PopoverArrow", a.s(["F", 0, y, "K", 0, O, "c", 0, I, "d", 0, C, "g", 0, A, "j", 0, P, "z", 0, G])
    }, 718810, a => {
        var b = a.i(643766),
            c = a.i(980891),
            d = a.i(350303),
            e = a.i(855076),
            f = a.i(120297),
            g = a.i(859726),
            h = a.i(760869),
            i = a.i(103649),
            j = a.i(206350),
            k = a.i(842769),
            l = a.i(785517),
            m = "Popper",
            [n, o] = (0, g.c)(m),
            [p, q] = n(m),
            r = a => {
                let {
                    __scopePopper: c,
                    children: d
                } = a, [e, f] = b.useState(null);
                return (0, l.jsx)(p, {
                    scope: c,
                    anchor: e,
                    onAnchorChange: f,
                    children: d
                })
            };
        r.displayName = m;
        var s = "PopperAnchor",
            t = b.forwardRef((a, c) => {
                let {
                    __scopePopper: d,
                    virtualRef: e,
                    ...g
                } = a, i = q(s, d), j = b.useRef(null), k = (0, f.j)(c, j);
                return b.useEffect(() => {
                    i.onAnchorChange((null == e ? void 0 : e.current) || j.current)
                }), e ? null : (0, l.jsx)(h.V.div, {
                    ...g,
                    ref: k
                })
            });
        t.displayName = s;
        var u = "PopperContent",
            [v, w] = n(u),
            x = b.forwardRef((a, e) => {
                var g, m, n, o, p, r, s, t;
                let {
                    __scopePopper: w,
                    side: x = "bottom",
                    sideOffset: y = 0,
                    align: z = "center",
                    alignOffset: A = 0,
                    arrowPadding: E = 0,
                    avoidCollisions: F = !0,
                    collisionBoundary: G = [],
                    collisionPadding: H = 0,
                    sticky: I = "partial",
                    hideWhenDetached: J = !1,
                    updatePositionStrategy: K = "optimized",
                    onPlaced: L,
                    ...M
                } = a, N = q(u, w), [O, P] = b.useState(null), Q = (0, f.j)(e, a => P(a)), [R, S] = b.useState(null), T = (0, k.f)(R), U = null != (g = null == T ? void 0 : T.width) ? g : 0, V = null != (m = null == T ? void 0 : T.height) ? m : 0, W = "number" == typeof H ? H : {
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0,
                    ...H
                }, X = Array.isArray(G) ? G : [G], Y = X.length > 0, Z = {
                    padding: W,
                    boundary: X.filter(B),
                    altBoundary: Y
                }, {
                    refs: $,
                    floatingStyles: _,
                    placement: aa,
                    isPositioned: ab,
                    middlewareData: ac
                } = (0, c.E)({
                    strategy: "fixed",
                    placement: x + ("center" !== z ? "-" + z : ""),
                    whileElementsMounted: function() {
                        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                        return (0, d.n)(...b, {
                            animationFrame: "always" === K
                        })
                    },
                    elements: {
                        reference: N.anchor
                    },
                    middleware: [(0, c.T)({
                        mainAxis: y + V,
                        alignmentAxis: A
                    }), F && (0, c.e)({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === I ? (0, c.n)() : void 0,
                        ...Z
                    }), F && (0, c.x)({
                        ...Z
                    }), (0, c.o)({
                        ...Z,
                        apply: a => {
                            let {
                                elements: b,
                                rects: c,
                                availableWidth: d,
                                availableHeight: e
                            } = a, {
                                width: f,
                                height: g
                            } = c.reference, h = b.floating.style;
                            h.setProperty("--radix-popper-available-width", "".concat(d, "px")), h.setProperty("--radix-popper-available-height", "".concat(e, "px")), h.setProperty("--radix-popper-anchor-width", "".concat(f, "px")), h.setProperty("--radix-popper-anchor-height", "".concat(g, "px"))
                        }
                    }), R && (0, c.P)({
                        element: R,
                        padding: E
                    }), C({
                        arrowWidth: U,
                        arrowHeight: V
                    }), J && (0, c.c)({
                        strategy: "referenceHidden",
                        ...Z
                    })]
                }), [ad, ae] = D(aa), af = (0, i.f)(L);
                (0, j.f)(() => {
                    ab && (null == af || af())
                }, [ab, af]);
                let ag = null == (n = ac.arrow) ? void 0 : n.x,
                    ah = null == (o = ac.arrow) ? void 0 : o.y,
                    ai = (null == (p = ac.arrow) ? void 0 : p.centerOffset) !== 0,
                    [aj, ak] = b.useState();
                return (0, j.f)(() => {
                    O && ak(window.getComputedStyle(O).zIndex)
                }, [O]), (0, l.jsx)("div", {
                    ref: $.setFloating,
                    "data-radix-popper-content-wrapper": "",
                    style: {
                        ..._,
                        transform: ab ? _.transform : "translate(0, -200%)",
                        minWidth: "max-content",
                        zIndex: aj,
                        "--radix-popper-transform-origin": [null == (r = ac.transformOrigin) ? void 0 : r.x, null == (s = ac.transformOrigin) ? void 0 : s.y].join(" "),
                        ...(null == (t = ac.hide) ? void 0 : t.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }
                    },
                    dir: a.dir,
                    children: (0, l.jsx)(v, {
                        scope: w,
                        placedSide: ad,
                        onArrowChange: S,
                        arrowX: ag,
                        arrowY: ah,
                        shouldHideArrow: ai,
                        children: (0, l.jsx)(h.V.div, {
                            "data-side": ad,
                            "data-align": ae,
                            ...M,
                            ref: Q,
                            style: {
                                ...M.style,
                                animation: ab ? void 0 : "none"
                            }
                        })
                    })
                })
            });
        x.displayName = u;
        var y = "PopperArrow",
            z = {
                top: "bottom",
                right: "left",
                bottom: "top",
                left: "right"
            },
            A = b.forwardRef(function(a, b) {
                let {
                    __scopePopper: c,
                    ...d
                } = a, f = w(y, c), g = z[f.placedSide];
                return (0, l.jsx)("span", {
                    ref: f.onArrowChange,
                    style: {
                        position: "absolute",
                        left: f.arrowX,
                        top: f.arrowY,
                        [g]: 0,
                        transformOrigin: {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [f.placedSide],
                        transform: {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [f.placedSide],
                        visibility: f.shouldHideArrow ? "hidden" : void 0
                    },
                    children: (0, l.jsx)(e.f, {
                        ...d,
                        ref: b,
                        style: {
                            ...d.style,
                            display: "block"
                        }
                    })
                })
            });

        function B(a) {
            return null !== a
        }
        A.displayName = y;
        var C = a => ({
            name: "transformOrigin",
            options: a,
            fn(b) {
                var c, d, e, f, g;
                let {
                    placement: h,
                    rects: i,
                    middlewareData: j
                } = b, k = (null == (e = j.arrow) ? void 0 : e.centerOffset) !== 0, l = k ? 0 : a.arrowWidth, m = k ? 0 : a.arrowHeight, [n, o] = D(h), p = {
                    start: "0%",
                    center: "50%",
                    end: "100%"
                } [o], q = (null != (c = null == (f = j.arrow) ? void 0 : f.x) ? c : 0) + l / 2, r = (null != (d = null == (g = j.arrow) ? void 0 : g.y) ? d : 0) + m / 2, s = "", t = "";
                return "bottom" === n ? (s = k ? p : "".concat(q, "px"), t = "".concat(-m, "px")) : "top" === n ? (s = k ? p : "".concat(q, "px"), t = "".concat(i.floating.height + m, "px")) : "right" === n ? (s = "".concat(-m, "px"), t = k ? p : "".concat(r, "px")) : "left" === n && (s = "".concat(i.floating.width + m, "px"), t = k ? p : "".concat(r, "px")), {
                    data: {
                        x: s,
                        y: t
                    }
                }
            }
        });

        function D(a) {
            let [b, c = "center"] = a.split("-");
            return [b, c]
        }
        a.s(["F", 0, r, "c", 0, x, "g", 0, t, "j", 0, A, "y", 0, o])
    }, 546633, a => {
        var b = a.i(643766);
        a.i(860663);
        var c = a.i(831153),
            d = a.i(785517),
            e = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce((a, e) => {
                let f = (0, c.f)("Primitive.".concat(e)),
                    g = b.forwardRef((a, b) => {
                        let {
                            asChild: c,
                            ...g
                        } = a;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, d.jsx)(c ? f : e, {
                            ...g,
                            ref: b
                        })
                    });
                return g.displayName = "Primitive.".concat(e), {
                    ...a,
                    [e]: g
                }
            }, {});
        a.s(["f", 0, e])
    }, 114903, a => {
        var b = a.i(643766),
            c = a.i(950020),
            d = a.i(692178),
            e = a.i(120297),
            f = a.i(859726),
            g = a.i(257165),
            h = a.i(546633),
            i = a.i(103649),
            j = a.i(517952),
            k = a.i(981896),
            l = a.i(785517),
            m = "rovingFocusGroup.onEntryFocus",
            n = {
                bubbles: !1,
                cancelable: !0
            },
            o = "RovingFocusGroup",
            [p, q, r] = (0, d.f)(o),
            [s, t] = (0, f.c)(o, [r]),
            [u, v] = s(o),
            w = b.forwardRef((a, b) => (0, l.jsx)(p.Provider, {
                scope: a.__scopeRovingFocusGroup,
                children: (0, l.jsx)(p.Slot, {
                    scope: a.__scopeRovingFocusGroup,
                    children: (0, l.jsx)(x, {
                        ...a,
                        ref: b
                    })
                })
            }));
        w.displayName = o;
        var x = b.forwardRef((a, d) => {
                let {
                    __scopeRovingFocusGroup: f,
                    orientation: g,
                    loop: p = !1,
                    dir: r,
                    currentTabStopId: s,
                    defaultCurrentTabStopId: t,
                    onCurrentTabStopIdChange: v,
                    onEntryFocus: w,
                    preventScrollOnEntryFocus: x = !1,
                    ...y
                } = a, z = b.useRef(null), A = (0, e.j)(d, z), C = (0, k.f)(r), [D, E] = (0, j.f)({
                    prop: s,
                    defaultProp: null != t ? t : null,
                    onChange: v,
                    caller: o
                }), [F, G] = b.useState(!1), H = (0, i.f)(w), I = q(f), J = b.useRef(!1), [K, L] = b.useState(0);
                return b.useEffect(() => {
                    let a = z.current;
                    if (a) return a.addEventListener(m, H), () => a.removeEventListener(m, H)
                }, [H]), (0, l.jsx)(u, {
                    scope: f,
                    orientation: g,
                    dir: C,
                    loop: p,
                    currentTabStopId: D,
                    onItemFocus: b.useCallback(a => E(a), [E]),
                    onItemShiftTab: b.useCallback(() => G(!0), []),
                    onFocusableItemAdd: b.useCallback(() => L(a => a + 1), []),
                    onFocusableItemRemove: b.useCallback(() => L(a => a - 1), []),
                    children: (0, l.jsx)(h.f.div, {
                        tabIndex: F || 0 === K ? -1 : 0,
                        "data-orientation": g,
                        ...y,
                        ref: A,
                        style: {
                            outline: "none",
                            ...a.style
                        },
                        onMouseDown: (0, c.f)(a.onMouseDown, () => {
                            J.current = !0
                        }),
                        onFocus: (0, c.f)(a.onFocus, a => {
                            let b = !J.current;
                            if (a.target === a.currentTarget && b && !F) {
                                let b = new CustomEvent(m, n);
                                if (a.currentTarget.dispatchEvent(b), !b.defaultPrevented) {
                                    let a = I().filter(a => a.focusable);
                                    B([a.find(a => a.active), a.find(a => a.id === D), ...a].filter(Boolean).map(a => a.ref.current), x)
                                }
                            }
                            J.current = !1
                        }),
                        onBlur: (0, c.f)(a.onBlur, () => G(!1))
                    })
                })
            }),
            y = "RovingFocusGroupItem",
            z = b.forwardRef((a, d) => {
                let {
                    __scopeRovingFocusGroup: e,
                    focusable: f = !0,
                    active: i = !1,
                    tabStopId: j,
                    children: k,
                    ...m
                } = a, n = (0, g.f)(), o = j || n, r = v(y, e), s = r.currentTabStopId === o, t = q(e), {
                    onFocusableItemAdd: u,
                    onFocusableItemRemove: w,
                    currentTabStopId: x
                } = r;
                return b.useEffect(() => {
                    if (f) return u(), () => w()
                }, [f, u, w]), (0, l.jsx)(p.ItemSlot, {
                    scope: e,
                    id: o,
                    focusable: f,
                    active: i,
                    children: (0, l.jsx)(h.f.span, {
                        tabIndex: s ? 0 : -1,
                        "data-orientation": r.orientation,
                        ...m,
                        ref: d,
                        onMouseDown: (0, c.f)(a.onMouseDown, a => {
                            f ? r.onItemFocus(o) : a.preventDefault()
                        }),
                        onFocus: (0, c.f)(a.onFocus, () => r.onItemFocus(o)),
                        onKeyDown: (0, c.f)(a.onKeyDown, a => {
                            if ("Tab" === a.key && a.shiftKey) return void r.onItemShiftTab();
                            if (a.target !== a.currentTarget) return;
                            let b = function(a, b, c) {
                                var d;
                                let e = (d = a.key, "rtl" !== c ? d : "ArrowLeft" === d ? "ArrowRight" : "ArrowRight" === d ? "ArrowLeft" : d);
                                if (!("vertical" === b && ["ArrowLeft", "ArrowRight"].includes(e)) && !("horizontal" === b && ["ArrowUp", "ArrowDown"].includes(e))) return A[e]
                            }(a, r.orientation, r.dir);
                            if (void 0 !== b) {
                                if (a.metaKey || a.ctrlKey || a.altKey || a.shiftKey) return;
                                a.preventDefault();
                                let e = t().filter(a => a.focusable).map(a => a.ref.current);
                                if ("last" === b) e.reverse();
                                else if ("prev" === b || "next" === b) {
                                    var c, d;
                                    "prev" === b && e.reverse();
                                    let f = e.indexOf(a.currentTarget);
                                    e = r.loop ? (c = e, d = f + 1, c.map((a, b) => c[(d + b) % c.length])) : e.slice(f + 1)
                                }
                                setTimeout(() => B(e))
                            }
                        }),
                        children: "function" == typeof k ? k({
                            isCurrentTabStop: s,
                            hasTabStop: null != x
                        }) : k
                    })
                })
            });
        z.displayName = y;
        var A = {
            ArrowLeft: "prev",
            ArrowUp: "prev",
            ArrowRight: "next",
            ArrowDown: "next",
            PageUp: "first",
            Home: "first",
            PageDown: "last",
            End: "last"
        };

        function B(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                c = document.activeElement;
            for (let d of a)
                if (d === c || (d.focus({
                        preventScroll: b
                    }), document.activeElement !== c)) return
        }
        a.s(["B", 0, t, "F", 0, w, "M", 0, z])
    }, 548223, a => {
        var b = a.i(643766),
            c = a.i(860663),
            d = a.i(790067),
            e = a.i(7724),
            f = a.i(292123),
            g = a.i(120297),
            h = a.i(859726),
            i = a.i(981896),
            j = a.i(434378),
            k = a.i(505953),
            l = a.i(615951),
            m = a.i(257165),
            n = a.i(718810),
            o = a.i(517365),
            p = a.i(760869),
            q = a.i(393225),
            r = a.i(103649),
            s = a.i(493430),
            t = a.i(206350),
            u = a.i(179510),
            v = a.i(785517),
            w = b.forwardRef((a, b) => (0, v.jsx)(p.V.span, {
                ...a,
                ref: b,
                style: {
                    position: "absolute",
                    border: 0,
                    width: 1,
                    height: 1,
                    padding: 0,
                    margin: -1,
                    overflow: "hidden",
                    clip: "rect(0, 0, 0, 0)",
                    whiteSpace: "nowrap",
                    wordWrap: "normal",
                    ...a.style
                }
            }));
        w.displayName = "VisuallyHidden";
        var x = a.i(714724),
            y = a.i(633089),
            z = [" ", "Enter", "ArrowUp", "ArrowDown"],
            A = [" ", "Enter"],
            B = "Select",
            [C, D, E] = (0, f.f)(B),
            [F, G] = (0, h.c)(B, [E, n.y]),
            H = (0, n.y)(),
            [I, J] = F(B),
            [K, L] = F(B),
            M = a => {
                let {
                    __scopeSelect: c,
                    children: d,
                    open: e,
                    defaultOpen: f,
                    onOpenChange: g,
                    value: h,
                    defaultValue: j,
                    onValueChange: k,
                    dir: l,
                    name: o,
                    autoComplete: p,
                    disabled: q,
                    required: r,
                    form: t
                } = a, u = H(c), [w, x] = b.useState(null), [y, z] = b.useState(null), [A, B] = b.useState(!1), D = (0, i.f)(l), [E = !1, F] = (0, s.f)({
                    prop: e,
                    defaultProp: f,
                    onChange: g
                }), [G, J] = (0, s.f)({
                    prop: h,
                    defaultProp: j,
                    onChange: k
                }), L = b.useRef(null), M = !w || t || !!w.closest("form"), [N, O] = b.useState(new Set), P = Array.from(N).map(a => a.props.value).join(";");
                return (0, v.jsx)(n.F, {
                    ...u,
                    children: (0, v.jsxs)(I, {
                        required: r,
                        scope: c,
                        trigger: w,
                        onTriggerChange: x,
                        valueNode: y,
                        onValueNodeChange: z,
                        valueNodeHasChildren: A,
                        onValueNodeHasChildrenChange: B,
                        contentId: (0, m.f)(),
                        value: G,
                        onValueChange: J,
                        open: E,
                        onOpenChange: F,
                        dir: D,
                        triggerPointerDownPosRef: L,
                        disabled: q,
                        children: [(0, v.jsx)(C.Provider, {
                            scope: c,
                            children: (0, v.jsx)(K, {
                                scope: a.__scopeSelect,
                                onNativeOptionAdd: b.useCallback(a => {
                                    O(b => new Set(b).add(a))
                                }, []),
                                onNativeOptionRemove: b.useCallback(a => {
                                    O(b => {
                                        let c = new Set(b);
                                        return c.delete(a), c
                                    })
                                }, []),
                                children: d
                            })
                        }), M ? (0, v.jsxs)(au, {
                            "aria-hidden": !0,
                            required: r,
                            tabIndex: -1,
                            name: o,
                            autoComplete: p,
                            value: G,
                            onChange: a => J(a.target.value),
                            disabled: q,
                            form: t,
                            children: [void 0 === G ? (0, v.jsx)("option", {
                                value: ""
                            }) : null, Array.from(N)]
                        }, P) : null]
                    })
                })
            };
        M.displayName = B;
        var N = "SelectTrigger",
            O = b.forwardRef((a, c) => {
                let {
                    __scopeSelect: d,
                    disabled: f = !1,
                    ...h
                } = a, i = H(d), j = J(N, d), k = j.disabled || f, l = (0, g.j)(c, j.onTriggerChange), m = D(d), o = b.useRef("touch"), [q, r, s] = av(a => {
                    let b = m().filter(a => !a.disabled),
                        c = b.find(a => a.value === j.value),
                        d = aw(b, a, c);
                    void 0 !== d && j.onValueChange(d.value)
                }), t = a => {
                    k || (j.onOpenChange(!0), s()), a && (j.triggerPointerDownPosRef.current = {
                        x: Math.round(a.pageX),
                        y: Math.round(a.pageY)
                    })
                };
                return (0, v.jsx)(n.g, {
                    asChild: !0,
                    ...i,
                    children: (0, v.jsx)(p.V.button, {
                        type: "button",
                        role: "combobox",
                        "aria-controls": j.contentId,
                        "aria-expanded": j.open,
                        "aria-required": j.required,
                        "aria-autocomplete": "none",
                        dir: j.dir,
                        "data-state": j.open ? "open" : "closed",
                        disabled: k,
                        "data-disabled": k ? "" : void 0,
                        "data-placeholder": at(j.value) ? "" : void 0,
                        ...h,
                        ref: l,
                        onClick: (0, e.f)(h.onClick, a => {
                            a.currentTarget.focus(), "mouse" !== o.current && t(a)
                        }),
                        onPointerDown: (0, e.f)(h.onPointerDown, a => {
                            o.current = a.pointerType;
                            let b = a.target;
                            b.hasPointerCapture(a.pointerId) && b.releasePointerCapture(a.pointerId), 0 === a.button && !1 === a.ctrlKey && "mouse" === a.pointerType && (t(a), a.preventDefault())
                        }),
                        onKeyDown: (0, e.f)(h.onKeyDown, a => {
                            let b = "" !== q.current;
                            a.ctrlKey || a.altKey || a.metaKey || 1 !== a.key.length || r(a.key), (!b || " " !== a.key) && z.includes(a.key) && (t(), a.preventDefault())
                        })
                    })
                })
            });
        O.displayName = N;
        var P = "SelectValue",
            Q = b.forwardRef((a, b) => {
                let {
                    __scopeSelect: c,
                    className: d,
                    style: e,
                    children: f,
                    placeholder: h = "",
                    ...i
                } = a, j = J(P, c), {
                    onValueNodeHasChildrenChange: k
                } = j, l = void 0 !== f, m = (0, g.j)(b, j.onValueNodeChange);
                return (0, t.f)(() => {
                    k(l)
                }, [k, l]), (0, v.jsx)(p.V.span, {
                    ...i,
                    ref: m,
                    style: {
                        pointerEvents: "none"
                    },
                    children: at(j.value) ? (0, v.jsx)(v.Fragment, {
                        children: h
                    }) : f
                })
            });
        Q.displayName = P;
        var R = b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                children: d,
                ...e
            } = a;
            return (0, v.jsx)(p.V.span, {
                "aria-hidden": !0,
                ...e,
                ref: b,
                children: d || "▼"
            })
        });
        R.displayName = "SelectIcon";
        var S = a => (0, v.jsx)(o.f, {
            asChild: !0,
            ...a
        });
        S.displayName = "SelectPortal";
        var T = "SelectContent",
            U = b.forwardRef((a, d) => {
                let e = J(T, a.__scopeSelect),
                    [f, g] = b.useState();
                return ((0, t.f)(() => {
                    g(new DocumentFragment)
                }, []), e.open) ? (0, v.jsx)(Y, {
                    ...a,
                    ref: d
                }) : f ? c.createPortal((0, v.jsx)(V, {
                    scope: a.__scopeSelect,
                    children: (0, v.jsx)(C.Slot, {
                        scope: a.__scopeSelect,
                        children: (0, v.jsx)("div", {
                            children: a.children
                        })
                    })
                }), f) : null
            });
        U.displayName = T;
        var [V, W] = F(T), X = (0, q.f)("SelectContent.RemoveScroll"), Y = b.forwardRef((a, c) => {
            let {
                __scopeSelect: d,
                position: f = "item-aligned",
                onCloseAutoFocus: h,
                onEscapeKeyDown: i,
                onPointerDownOutside: m,
                side: n,
                sideOffset: o,
                align: p,
                alignOffset: q,
                arrowPadding: r,
                collisionBoundary: s,
                collisionPadding: t,
                sticky: u,
                hideWhenDetached: w,
                avoidCollisions: z,
                ...A
            } = a, B = J(T, d), [C, E] = b.useState(null), [F, G] = b.useState(null), H = (0, g.j)(c, a => E(a)), [I, K] = b.useState(null), [L, M] = b.useState(null), N = D(d), [O, P] = b.useState(!1), Q = b.useRef(!1);
            b.useEffect(() => {
                if (C) return (0, x.f)(C)
            }, [C]), (0, k.f)();
            let R = b.useCallback(a => {
                    let [b, ...c] = N().map(a => a.ref.current), [d] = c.slice(-1), e = document.activeElement;
                    for (let c of a)
                        if (c === e || (null == c || c.scrollIntoView({
                                block: "nearest"
                            }), c === b && F && (F.scrollTop = 0), c === d && F && (F.scrollTop = F.scrollHeight), null == c || c.focus(), document.activeElement !== e)) return
                }, [N, F]),
                S = b.useCallback(() => R([I, C]), [R, I, C]);
            b.useEffect(() => {
                O && S()
            }, [O, S]);
            let {
                onOpenChange: U,
                triggerPointerDownPosRef: W
            } = B;
            b.useEffect(() => {
                if (C) {
                    let a = {
                            x: 0,
                            y: 0
                        },
                        b = b => {
                            var c, d, e, f;
                            a = {
                                x: Math.abs(Math.round(b.pageX) - (null != (c = null == (e = W.current) ? void 0 : e.x) ? c : 0)),
                                y: Math.abs(Math.round(b.pageY) - (null != (d = null == (f = W.current) ? void 0 : f.y) ? d : 0))
                            }
                        },
                        c = c => {
                            a.x <= 10 && a.y <= 10 ? c.preventDefault() : C.contains(c.target) || U(!1), document.removeEventListener("pointermove", b), W.current = null
                        };
                    return null !== W.current && (document.addEventListener("pointermove", b), document.addEventListener("pointerup", c, {
                        capture: !0,
                        once: !0
                    })), () => {
                        document.removeEventListener("pointermove", b), document.removeEventListener("pointerup", c, {
                            capture: !0
                        })
                    }
                }
            }, [C, U, W]), b.useEffect(() => {
                let a = () => U(!1);
                return window.addEventListener("blur", a), window.addEventListener("resize", a), () => {
                    window.removeEventListener("blur", a), window.removeEventListener("resize", a)
                }
            }, [U]);
            let [Y, _] = av(a => {
                let b = N().filter(a => !a.disabled),
                    c = b.find(a => a.ref.current === document.activeElement),
                    d = aw(b, a, c);
                d && setTimeout(() => d.ref.current.focus())
            }), aa = b.useCallback((a, b, c) => {
                let d = !Q.current && !c;
                (void 0 !== B.value && B.value === b || d) && (K(a), d && (Q.current = !0))
            }, [B.value]), ab = b.useCallback(() => null == C ? void 0 : C.focus(), [C]), ac = b.useCallback((a, b, c) => {
                let d = !Q.current && !c;
                (void 0 !== B.value && B.value === b || d) && M(a)
            }, [B.value]), ad = "popper" === f ? $ : Z, ae = ad === $ ? {
                side: n,
                sideOffset: o,
                align: p,
                alignOffset: q,
                arrowPadding: r,
                collisionBoundary: s,
                collisionPadding: t,
                sticky: u,
                hideWhenDetached: w,
                avoidCollisions: z
            } : {};
            return (0, v.jsx)(V, {
                scope: d,
                content: C,
                viewport: F,
                onViewportChange: G,
                itemRefCallback: aa,
                selectedItem: I,
                onItemLeave: ab,
                itemTextRefCallback: ac,
                focusSelectedItem: S,
                selectedItemText: L,
                position: f,
                isPositioned: O,
                searchRef: Y,
                children: (0, v.jsx)(y.f, {
                    as: X,
                    allowPinchZoom: !0,
                    children: (0, v.jsx)(l.f, {
                        asChild: !0,
                        trapped: B.open,
                        onMountAutoFocus: a => {
                            a.preventDefault()
                        },
                        onUnmountAutoFocus: (0, e.f)(h, a => {
                            var b;
                            null == (b = B.trigger) || b.focus({
                                preventScroll: !0
                            }), a.preventDefault()
                        }),
                        children: (0, v.jsx)(j.f, {
                            asChild: !0,
                            disableOutsidePointerEvents: !0,
                            onEscapeKeyDown: i,
                            onPointerDownOutside: m,
                            onFocusOutside: a => a.preventDefault(),
                            onDismiss: () => B.onOpenChange(!1),
                            children: (0, v.jsx)(ad, {
                                role: "listbox",
                                id: B.contentId,
                                "data-state": B.open ? "open" : "closed",
                                dir: B.dir,
                                onContextMenu: a => a.preventDefault(),
                                ...A,
                                ...ae,
                                onPlaced: () => P(!0),
                                ref: H,
                                style: {
                                    display: "flex",
                                    flexDirection: "column",
                                    outline: "none",
                                    ...A.style
                                },
                                onKeyDown: (0, e.f)(A.onKeyDown, a => {
                                    let b = a.ctrlKey || a.altKey || a.metaKey;
                                    if ("Tab" === a.key && a.preventDefault(), b || 1 !== a.key.length || _(a.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(a.key)) {
                                        let b = N().filter(a => !a.disabled).map(a => a.ref.current);
                                        if (["ArrowUp", "End"].includes(a.key) && (b = b.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(a.key)) {
                                            let c = a.target,
                                                d = b.indexOf(c);
                                            b = b.slice(d + 1)
                                        }
                                        setTimeout(() => R(b)), a.preventDefault()
                                    }
                                })
                            })
                        })
                    })
                })
            })
        });
        Y.displayName = "SelectContentImpl";
        var Z = b.forwardRef((a, c) => {
            let {
                __scopeSelect: e,
                onPlaced: f,
                ...h
            } = a, i = J(T, e), j = W(T, e), [k, l] = b.useState(null), [m, n] = b.useState(null), o = (0, g.j)(c, a => n(a)), q = D(e), r = b.useRef(!1), s = b.useRef(!0), {
                viewport: u,
                selectedItem: w,
                selectedItemText: x,
                focusSelectedItem: y
            } = j, z = b.useCallback(() => {
                if (i.trigger && i.valueNode && k && m && u && w && x) {
                    let a = i.trigger.getBoundingClientRect(),
                        b = m.getBoundingClientRect(),
                        c = i.valueNode.getBoundingClientRect(),
                        e = x.getBoundingClientRect();
                    if ("rtl" !== i.dir) {
                        let f = e.left - b.left,
                            g = c.left - f,
                            h = a.left - g,
                            i = a.width + h,
                            j = Math.max(i, b.width),
                            l = window.innerWidth - 10,
                            m = (0, d.f)(g, [10, Math.max(10, l - j)]);
                        k.style.minWidth = i + "px", k.style.left = m + "px"
                    } else {
                        let f = b.right - e.right,
                            g = window.innerWidth - c.right - f,
                            h = window.innerWidth - a.right - g,
                            i = a.width + h,
                            j = Math.max(i, b.width),
                            l = window.innerWidth - 10,
                            m = (0, d.f)(g, [10, Math.max(10, l - j)]);
                        k.style.minWidth = i + "px", k.style.right = m + "px"
                    }
                    let g = q(),
                        h = window.innerHeight - 20,
                        j = u.scrollHeight,
                        l = window.getComputedStyle(m),
                        n = parseInt(l.borderTopWidth, 10),
                        o = parseInt(l.paddingTop, 10),
                        p = parseInt(l.borderBottomWidth, 10),
                        s = n + o + j + parseInt(l.paddingBottom, 10) + p,
                        t = Math.min(5 * w.offsetHeight, s),
                        v = window.getComputedStyle(u),
                        y = parseInt(v.paddingTop, 10),
                        z = parseInt(v.paddingBottom, 10),
                        A = a.top + a.height / 2 - 10,
                        B = w.offsetHeight / 2,
                        C = n + o + (w.offsetTop + B);
                    if (C <= A) {
                        let a = g.length > 0 && w === g[g.length - 1].ref.current;
                        k.style.bottom = "0px";
                        let b = Math.max(h - A, B + (a ? z : 0) + (m.clientHeight - u.offsetTop - u.offsetHeight) + p);
                        k.style.height = C + b + "px"
                    } else {
                        let a = g.length > 0 && w === g[0].ref.current;
                        k.style.top = "0px";
                        let b = Math.max(A, n + u.offsetTop + (a ? y : 0) + B);
                        k.style.height = b + (s - C) + "px", u.scrollTop = C - A + u.offsetTop
                    }
                    k.style.margin = "".concat(10, "px 0"), k.style.minHeight = t + "px", k.style.maxHeight = h + "px", null == f || f(), requestAnimationFrame(() => r.current = !0)
                }
            }, [q, i.trigger, i.valueNode, k, m, u, w, x, i.dir, f]);
            (0, t.f)(() => z(), [z]);
            let [A, B] = b.useState();
            (0, t.f)(() => {
                m && B(window.getComputedStyle(m).zIndex)
            }, [m]);
            let C = b.useCallback(a => {
                a && !0 === s.current && (z(), null == y || y(), s.current = !1)
            }, [z, y]);
            return (0, v.jsx)(_, {
                scope: e,
                contentWrapper: k,
                shouldExpandOnScrollRef: r,
                onScrollButtonChange: C,
                children: (0, v.jsx)("div", {
                    ref: l,
                    style: {
                        display: "flex",
                        flexDirection: "column",
                        position: "fixed",
                        zIndex: A
                    },
                    children: (0, v.jsx)(p.V.div, {
                        ...h,
                        ref: o,
                        style: {
                            boxSizing: "border-box",
                            maxHeight: "100%",
                            ...h.style
                        }
                    })
                })
            })
        });
        Z.displayName = "SelectItemAlignedPosition";
        var $ = b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                align: d = "start",
                collisionPadding: e = 10,
                ...f
            } = a, g = H(c);
            return (0, v.jsx)(n.c, {
                ...g,
                ...f,
                ref: b,
                align: d,
                collisionPadding: e,
                style: {
                    boxSizing: "border-box",
                    ...f.style,
                    "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                    "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                    "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                    "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                    "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
                }
            })
        });
        $.displayName = "SelectPopperPosition";
        var [_, aa] = F(T, {}), ab = "SelectViewport", ac = b.forwardRef((a, c) => {
            let {
                __scopeSelect: d,
                nonce: f,
                ...h
            } = a, i = W(ab, d), j = aa(ab, d), k = (0, g.j)(c, i.onViewportChange), l = b.useRef(0);
            return (0, v.jsxs)(v.Fragment, {
                children: [(0, v.jsx)("style", {
                    dangerouslySetInnerHTML: {
                        __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                    },
                    nonce: f
                }), (0, v.jsx)(C.Slot, {
                    scope: d,
                    children: (0, v.jsx)(p.V.div, {
                        "data-radix-select-viewport": "",
                        role: "presentation",
                        ...h,
                        ref: k,
                        style: {
                            position: "relative",
                            flex: 1,
                            overflow: "hidden auto",
                            ...h.style
                        },
                        onScroll: (0, e.f)(h.onScroll, a => {
                            let b = a.currentTarget,
                                {
                                    contentWrapper: c,
                                    shouldExpandOnScrollRef: d
                                } = j;
                            if ((null == d ? void 0 : d.current) && c) {
                                let a = Math.abs(l.current - b.scrollTop);
                                if (a > 0) {
                                    let d = window.innerHeight - 20,
                                        e = Math.max(parseFloat(c.style.minHeight), parseFloat(c.style.height));
                                    if (e < d) {
                                        let f = e + a,
                                            g = Math.min(d, f),
                                            h = f - g;
                                        c.style.height = g + "px", "0px" === c.style.bottom && (b.scrollTop = h > 0 ? h : 0, c.style.justifyContent = "flex-end")
                                    }
                                }
                            }
                            l.current = b.scrollTop
                        })
                    })
                })]
            })
        });
        ac.displayName = ab;
        var ad = "SelectGroup",
            [ae, af] = F(ad);
        b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                ...d
            } = a, e = (0, m.f)();
            return (0, v.jsx)(ae, {
                scope: c,
                id: e,
                children: (0, v.jsx)(p.V.div, {
                    role: "group",
                    "aria-labelledby": e,
                    ...d,
                    ref: b
                })
            })
        }).displayName = ad;
        var ag = "SelectLabel";
        b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                ...d
            } = a, e = af(ag, c);
            return (0, v.jsx)(p.V.div, {
                id: e.id,
                ...d,
                ref: b
            })
        }).displayName = ag;
        var ah = "SelectItem",
            [ai, aj] = F(ah),
            ak = b.forwardRef((a, c) => {
                let {
                    __scopeSelect: d,
                    value: f,
                    disabled: h = !1,
                    textValue: i,
                    ...j
                } = a, k = J(ah, d), l = W(ah, d), n = k.value === f, [o, q] = b.useState(null != i ? i : ""), [r, s] = b.useState(!1), t = (0, g.j)(c, a => {
                    var b;
                    return null == (b = l.itemRefCallback) ? void 0 : b.call(l, a, f, h)
                }), u = (0, m.f)(), w = b.useRef("touch"), x = () => {
                    h || (k.onValueChange(f), k.onOpenChange(!1))
                };
                if ("" === f) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
                return (0, v.jsx)(ai, {
                    scope: d,
                    value: f,
                    disabled: h,
                    textId: u,
                    isSelected: n,
                    onItemTextChange: b.useCallback(a => {
                        q(b => {
                            var c;
                            return b || (null != (c = null == a ? void 0 : a.textContent) ? c : "").trim()
                        })
                    }, []),
                    children: (0, v.jsx)(C.ItemSlot, {
                        scope: d,
                        value: f,
                        disabled: h,
                        textValue: o,
                        children: (0, v.jsx)(p.V.div, {
                            role: "option",
                            "aria-labelledby": u,
                            "data-highlighted": r ? "" : void 0,
                            "aria-selected": n && r,
                            "data-state": n ? "checked" : "unchecked",
                            "aria-disabled": h || void 0,
                            "data-disabled": h ? "" : void 0,
                            tabIndex: h ? void 0 : -1,
                            ...j,
                            ref: t,
                            onFocus: (0, e.f)(j.onFocus, () => s(!0)),
                            onBlur: (0, e.f)(j.onBlur, () => s(!1)),
                            onClick: (0, e.f)(j.onClick, () => {
                                "mouse" !== w.current && x()
                            }),
                            onPointerUp: (0, e.f)(j.onPointerUp, () => {
                                "mouse" === w.current && x()
                            }),
                            onPointerDown: (0, e.f)(j.onPointerDown, a => {
                                w.current = a.pointerType
                            }),
                            onPointerMove: (0, e.f)(j.onPointerMove, a => {
                                if (w.current = a.pointerType, h) {
                                    var b;
                                    null == (b = l.onItemLeave) || b.call(l)
                                } else "mouse" === w.current && a.currentTarget.focus({
                                    preventScroll: !0
                                })
                            }),
                            onPointerLeave: (0, e.f)(j.onPointerLeave, a => {
                                if (a.currentTarget === document.activeElement) {
                                    var b;
                                    null == (b = l.onItemLeave) || b.call(l)
                                }
                            }),
                            onKeyDown: (0, e.f)(j.onKeyDown, a => {
                                var b;
                                ((null == (b = l.searchRef) ? void 0 : b.current) === "" || " " !== a.key) && (A.includes(a.key) && x(), " " === a.key && a.preventDefault())
                            })
                        })
                    })
                })
            });
        ak.displayName = ah;
        var al = "SelectItemText",
            am = b.forwardRef((a, d) => {
                let {
                    __scopeSelect: e,
                    className: f,
                    style: h,
                    ...i
                } = a, j = J(al, e), k = W(al, e), l = aj(al, e), m = L(al, e), [n, o] = b.useState(null), q = (0, g.j)(d, a => o(a), l.onItemTextChange, a => {
                    var b;
                    return null == (b = k.itemTextRefCallback) ? void 0 : b.call(k, a, l.value, l.disabled)
                }), r = null == n ? void 0 : n.textContent, s = b.useMemo(() => (0, v.jsx)("option", {
                    value: l.value,
                    disabled: l.disabled,
                    children: r
                }, l.value), [l.disabled, l.value, r]), {
                    onNativeOptionAdd: u,
                    onNativeOptionRemove: w
                } = m;
                return (0, t.f)(() => (u(s), () => w(s)), [u, w, s]), (0, v.jsxs)(v.Fragment, {
                    children: [(0, v.jsx)(p.V.span, {
                        id: l.textId,
                        ...i,
                        ref: q
                    }), l.isSelected && j.valueNode && !j.valueNodeHasChildren ? c.createPortal(i.children, j.valueNode) : null]
                })
            });
        am.displayName = al;
        var an = "SelectItemIndicator",
            ao = b.forwardRef((a, b) => {
                let {
                    __scopeSelect: c,
                    ...d
                } = a;
                return aj(an, c).isSelected ? (0, v.jsx)(p.V.span, {
                    "aria-hidden": !0,
                    ...d,
                    ref: b
                }) : null
            });
        ao.displayName = an;
        var ap = "SelectScrollUpButton";
        b.forwardRef((a, c) => {
            let d = W(ap, a.__scopeSelect),
                e = aa(ap, a.__scopeSelect),
                [f, h] = b.useState(!1),
                i = (0, g.j)(c, e.onScrollButtonChange);
            return (0, t.f)(() => {
                if (d.viewport && d.isPositioned) {
                    let a = function() {
                            h(b.scrollTop > 0)
                        },
                        b = d.viewport;
                    return a(), b.addEventListener("scroll", a), () => b.removeEventListener("scroll", a)
                }
            }, [d.viewport, d.isPositioned]), f ? (0, v.jsx)(ar, {
                ...a,
                ref: i,
                onAutoScroll: () => {
                    let {
                        viewport: a,
                        selectedItem: b
                    } = d;
                    a && b && (a.scrollTop = a.scrollTop - b.offsetHeight)
                }
            }) : null
        }).displayName = ap;
        var aq = "SelectScrollDownButton";
        b.forwardRef((a, c) => {
            let d = W(aq, a.__scopeSelect),
                e = aa(aq, a.__scopeSelect),
                [f, h] = b.useState(!1),
                i = (0, g.j)(c, e.onScrollButtonChange);
            return (0, t.f)(() => {
                if (d.viewport && d.isPositioned) {
                    let a = function() {
                            let a = b.scrollHeight - b.clientHeight;
                            h(Math.ceil(b.scrollTop) < a)
                        },
                        b = d.viewport;
                    return a(), b.addEventListener("scroll", a), () => b.removeEventListener("scroll", a)
                }
            }, [d.viewport, d.isPositioned]), f ? (0, v.jsx)(ar, {
                ...a,
                ref: i,
                onAutoScroll: () => {
                    let {
                        viewport: a,
                        selectedItem: b
                    } = d;
                    a && b && (a.scrollTop = a.scrollTop + b.offsetHeight)
                }
            }) : null
        }).displayName = aq;
        var ar = b.forwardRef((a, c) => {
            let {
                __scopeSelect: d,
                onAutoScroll: f,
                ...g
            } = a, h = W("SelectScrollButton", d), i = b.useRef(null), j = D(d), k = b.useCallback(() => {
                null !== i.current && (window.clearInterval(i.current), i.current = null)
            }, []);
            return b.useEffect(() => () => k(), [k]), (0, t.f)(() => {
                var a;
                let b = j().find(a => a.ref.current === document.activeElement);
                null == b || null == (a = b.ref.current) || a.scrollIntoView({
                    block: "nearest"
                })
            }, [j]), (0, v.jsx)(p.V.div, {
                "aria-hidden": !0,
                ...g,
                ref: c,
                style: {
                    flexShrink: 0,
                    ...g.style
                },
                onPointerDown: (0, e.f)(g.onPointerDown, () => {
                    null === i.current && (i.current = window.setInterval(f, 50))
                }),
                onPointerMove: (0, e.f)(g.onPointerMove, () => {
                    var a;
                    null == (a = h.onItemLeave) || a.call(h), null === i.current && (i.current = window.setInterval(f, 50))
                }),
                onPointerLeave: (0, e.f)(g.onPointerLeave, () => {
                    k()
                })
            })
        });
        b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                ...d
            } = a;
            return (0, v.jsx)(p.V.div, {
                "aria-hidden": !0,
                ...d,
                ref: b
            })
        }).displayName = "SelectSeparator";
        var as = "SelectArrow";

        function at(a) {
            return "" === a || void 0 === a
        }
        b.forwardRef((a, b) => {
            let {
                __scopeSelect: c,
                ...d
            } = a, e = H(c), f = J(as, c), g = W(as, c);
            return f.open && "popper" === g.position ? (0, v.jsx)(n.j, {
                ...e,
                ...d,
                ref: b
            }) : null
        }).displayName = as;
        var au = b.forwardRef((a, c) => {
            let {
                value: d,
                ...e
            } = a, f = b.useRef(null), h = (0, g.j)(c, f), i = (0, u.f)(d);
            return b.useEffect(() => {
                let a = f.current,
                    b = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
                if (i !== d && b) {
                    let c = new Event("change", {
                        bubbles: !0
                    });
                    b.call(a, d), a.dispatchEvent(c)
                }
            }, [i, d]), (0, v.jsx)(w, {
                asChild: !0,
                children: (0, v.jsx)("select", {
                    ...e,
                    ref: h,
                    defaultValue: d
                })
            })
        });

        function av(a) {
            let c = (0, r.f)(a),
                d = b.useRef(""),
                e = b.useRef(0),
                f = b.useCallback(a => {
                    let b = d.current + a;
                    c(b),
                        function a(b) {
                            d.current = b, window.clearTimeout(e.current), "" !== b && (e.current = window.setTimeout(() => a(""), 1e3))
                        }(b)
                }, [c]),
                g = b.useCallback(() => {
                    d.current = "", window.clearTimeout(e.current)
                }, []);
            return b.useEffect(() => () => window.clearTimeout(e.current), []), [d, f, g]
        }

        function aw(a, b, c) {
            var d, e;
            let f = b.length > 1 && Array.from(b).every(a => a === b[0]) ? b[0] : b,
                g = c ? a.indexOf(c) : -1,
                h = (d = a, e = Math.max(g, 0), d.map((a, b) => d[(e + b) % d.length]));
            1 === f.length && (h = h.filter(a => a !== c));
            let i = h.find(a => a.textValue.toLowerCase().startsWith(f.toLowerCase()));
            return i !== c ? i : void 0
        }
        au.displayName = "BubbleSelect", a.s(["A", 0, Q, "F", 0, M, "M", 0, ak, "W", 0, R, "c", 0, U, "d", 0, O, "j", 0, ao, "n", 0, ac, "s", 0, am, "z", 0, S], 548223)
    }, 831153, a => {
        var b = a.i(643766),
            c = a.i(120297),
            d = a.i(785517),
            e = Symbol("radix.slottable");

        function f(a) {
            return b.isValidElement(a) && "function" == typeof a.type && "__radixId" in a.type && a.type.__radixId === e
        }
        a.s(["f", 0, function(a) {
            var e;
            let g, h = (e = a, (g = b.forwardRef((a, d) => {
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
                                        let d = f(...b);
                                        return e(...b), d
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
                        return e.type !== b.Fragment && (l.ref = d ? (0, c.Q)(d, k) : k), b.cloneElement(e, l)
                    }
                    return b.Children.count(e) > 1 ? b.Children.only(null) : null
                })).displayName = "".concat(e, ".SlotClone"), g),
                i = b.forwardRef((a, c) => {
                    let {
                        children: e,
                        ...g
                    } = a, i = b.Children.toArray(e), j = i.find(f);
                    if (j) {
                        let a = j.props.children,
                            e = i.map(c => c !== j ? c : b.Children.count(a) > 1 ? b.Children.only(null) : b.isValidElement(a) ? a.props.children : null);
                        return (0, d.jsx)(h, {
                            ...g,
                            ref: c,
                            children: b.isValidElement(a) ? b.cloneElement(a, void 0, e) : null
                        })
                    }
                    return (0, d.jsx)(h, {
                        ...g,
                        ref: c,
                        children: e
                    })
                });
            return i.displayName = "".concat(a, ".Slot"), i
        }])
    }, 866491, a => {
        var b = a.i(643766),
            c = a.i(754416),
            d = a.i(983363),
            e = a.i(987410),
            f = a.i(819205),
            g = a.i(820215),
            h = a.i(980891),
            i = a.i(350303),
            j = a.i(729208),
            k = a.i(785517),
            l = b.forwardRef((a, b) => {
                let {
                    children: c,
                    width: d = 10,
                    height: e = 5,
                    ...f
                } = a;
                return (0, k.jsx)(j.V.svg, {
                    ...f,
                    ref: b,
                    width: d,
                    height: e,
                    viewBox: "0 0 30 10",
                    preserveAspectRatio: "none",
                    children: a.asChild ? c : (0, k.jsx)("polygon", {
                        points: "0,0 30,0 15,10"
                    })
                })
            });
        l.displayName = "Arrow";
        var m = a.i(806416),
            n = a.i(620225),
            o = "Popper",
            [p, q] = (0, e.f)(o),
            [r, s] = p(o),
            t = a => {
                let {
                    __scopePopper: c,
                    children: d
                } = a, [e, f] = b.useState(null);
                return (0, k.jsx)(r, {
                    scope: c,
                    anchor: e,
                    onAnchorChange: f,
                    children: d
                })
            };
        t.displayName = o;
        var u = "PopperAnchor",
            v = b.forwardRef((a, c) => {
                let {
                    __scopePopper: e,
                    virtualRef: f,
                    ...g
                } = a, h = s(u, e), i = b.useRef(null), l = (0, d.j)(c, i);
                return b.useEffect(() => {
                    h.onAnchorChange((null == f ? void 0 : f.current) || i.current)
                }), f ? null : (0, k.jsx)(j.V.div, {
                    ...g,
                    ref: l
                })
            });
        v.displayName = u;
        var w = "PopperContent",
            [x, y] = p(w),
            z = b.forwardRef((a, c) => {
                var e, f, g, l, o, p, q, r;
                let {
                    __scopePopper: t,
                    side: u = "bottom",
                    sideOffset: v = 0,
                    align: y = "center",
                    alignOffset: z = 0,
                    arrowPadding: A = 0,
                    avoidCollisions: B = !0,
                    collisionBoundary: C = [],
                    collisionPadding: G = 0,
                    sticky: H = "partial",
                    hideWhenDetached: I = !1,
                    updatePositionStrategy: J = "optimized",
                    onPlaced: K,
                    ...L
                } = a, M = s(w, t), [N, O] = b.useState(null), P = (0, d.j)(c, a => O(a)), [Q, R] = b.useState(null), S = function(a) {
                    let [c, d] = b.useState(void 0);
                    return (0, n.f)(() => {
                        if (a) {
                            d({
                                width: a.offsetWidth,
                                height: a.offsetHeight
                            });
                            let b = new ResizeObserver(b => {
                                let c, e;
                                if (!Array.isArray(b) || !b.length) return;
                                let f = b[0];
                                if ("borderBoxSize" in f) {
                                    let a = f.borderBoxSize,
                                        b = Array.isArray(a) ? a[0] : a;
                                    c = b.inlineSize, e = b.blockSize
                                } else c = a.offsetWidth, e = a.offsetHeight;
                                d({
                                    width: c,
                                    height: e
                                })
                            });
                            return b.observe(a, {
                                box: "border-box"
                            }), () => b.unobserve(a)
                        }
                        d(void 0)
                    }, [a]), c
                }(Q), T = null != (e = null == S ? void 0 : S.width) ? e : 0, U = null != (f = null == S ? void 0 : S.height) ? f : 0, V = "number" == typeof G ? G : {
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0,
                    ...G
                }, W = Array.isArray(C) ? C : [C], X = W.length > 0, Y = {
                    padding: V,
                    boundary: W.filter(D),
                    altBoundary: X
                }, {
                    refs: Z,
                    floatingStyles: $,
                    placement: _,
                    isPositioned: aa,
                    middlewareData: ab
                } = (0, h.E)({
                    strategy: "fixed",
                    placement: u + ("center" !== y ? "-" + y : ""),
                    whileElementsMounted: function() {
                        for (var a = arguments.length, b = Array(a), c = 0; c < a; c++) b[c] = arguments[c];
                        return (0, i.n)(...b, {
                            animationFrame: "always" === J
                        })
                    },
                    elements: {
                        reference: M.anchor
                    },
                    middleware: [(0, h.T)({
                        mainAxis: v + U,
                        alignmentAxis: z
                    }), B && (0, h.e)({
                        mainAxis: !0,
                        crossAxis: !1,
                        limiter: "partial" === H ? (0, h.n)() : void 0,
                        ...Y
                    }), B && (0, h.x)({
                        ...Y
                    }), (0, h.o)({
                        ...Y,
                        apply: a => {
                            let {
                                elements: b,
                                rects: c,
                                availableWidth: d,
                                availableHeight: e
                            } = a, {
                                width: f,
                                height: g
                            } = c.reference, h = b.floating.style;
                            h.setProperty("--radix-popper-available-width", "".concat(d, "px")), h.setProperty("--radix-popper-available-height", "".concat(e, "px")), h.setProperty("--radix-popper-anchor-width", "".concat(f, "px")), h.setProperty("--radix-popper-anchor-height", "".concat(g, "px"))
                        }
                    }), Q && (0, h.P)({
                        element: Q,
                        padding: A
                    }), E({
                        arrowWidth: T,
                        arrowHeight: U
                    }), I && (0, h.c)({
                        strategy: "referenceHidden",
                        ...Y
                    })]
                }), [ac, ad] = F(_), ae = (0, m.f)(K);
                (0, n.f)(() => {
                    aa && (null == ae || ae())
                }, [aa, ae]);
                let af = null == (g = ab.arrow) ? void 0 : g.x,
                    ag = null == (l = ab.arrow) ? void 0 : l.y,
                    ah = (null == (o = ab.arrow) ? void 0 : o.centerOffset) !== 0,
                    [ai, aj] = b.useState();
                return (0, n.f)(() => {
                    N && aj(window.getComputedStyle(N).zIndex)
                }, [N]), (0, k.jsx)("div", {
                    ref: Z.setFloating,
                    "data-radix-popper-content-wrapper": "",
                    style: {
                        ...$,
                        transform: aa ? $.transform : "translate(0, -200%)",
                        minWidth: "max-content",
                        zIndex: ai,
                        "--radix-popper-transform-origin": [null == (p = ab.transformOrigin) ? void 0 : p.x, null == (q = ab.transformOrigin) ? void 0 : q.y].join(" "),
                        ...(null == (r = ab.hide) ? void 0 : r.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }
                    },
                    dir: a.dir,
                    children: (0, k.jsx)(x, {
                        scope: t,
                        placedSide: ac,
                        onArrowChange: R,
                        arrowX: af,
                        arrowY: ag,
                        shouldHideArrow: ah,
                        children: (0, k.jsx)(j.V.div, {
                            "data-side": ac,
                            "data-align": ad,
                            ...L,
                            ref: P,
                            style: {
                                ...L.style,
                                animation: aa ? void 0 : "none"
                            }
                        })
                    })
                })
            });
        z.displayName = w;
        var A = "PopperArrow",
            B = {
                top: "bottom",
                right: "left",
                bottom: "top",
                left: "right"
            },
            C = b.forwardRef(function(a, b) {
                let {
                    __scopePopper: c,
                    ...d
                } = a, e = y(A, c), f = B[e.placedSide];
                return (0, k.jsx)("span", {
                    ref: e.onArrowChange,
                    style: {
                        position: "absolute",
                        left: e.arrowX,
                        top: e.arrowY,
                        [f]: 0,
                        transformOrigin: {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [e.placedSide],
                        transform: {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [e.placedSide],
                        visibility: e.shouldHideArrow ? "hidden" : void 0
                    },
                    children: (0, k.jsx)(l, {
                        ...d,
                        ref: b,
                        style: {
                            ...d.style,
                            display: "block"
                        }
                    })
                })
            });

        function D(a) {
            return null !== a
        }
        C.displayName = A;
        var E = a => ({
            name: "transformOrigin",
            options: a,
            fn(b) {
                var c, d, e, f, g;
                let {
                    placement: h,
                    rects: i,
                    middlewareData: j
                } = b, k = (null == (e = j.arrow) ? void 0 : e.centerOffset) !== 0, l = k ? 0 : a.arrowWidth, m = k ? 0 : a.arrowHeight, [n, o] = F(h), p = {
                    start: "0%",
                    center: "50%",
                    end: "100%"
                } [o], q = (null != (c = null == (f = j.arrow) ? void 0 : f.x) ? c : 0) + l / 2, r = (null != (d = null == (g = j.arrow) ? void 0 : g.y) ? d : 0) + m / 2, s = "", t = "";
                return "bottom" === n ? (s = k ? p : "".concat(q, "px"), t = "".concat(-m, "px")) : "top" === n ? (s = k ? p : "".concat(q, "px"), t = "".concat(i.floating.height + m, "px")) : "right" === n ? (s = "".concat(-m, "px"), t = k ? p : "".concat(r, "px")) : "left" === n && (s = "".concat(i.floating.width + m, "px"), t = k ? p : "".concat(r, "px")), {
                    data: {
                        x: s,
                        y: t
                    }
                }
            }
        });

        function F(a) {
            let [b, c = "center"] = a.split("-");
            return [b, c]
        }
        var G = a.i(860663),
            H = b.forwardRef((a, c) => {
                var d, e;
                let {
                    container: f,
                    ...g
                } = a, [h, i] = b.useState(!1);
                (0, n.f)(() => i(!0), []);
                let l = f || h && (null == (e = globalThis) || null == (d = e.document) ? void 0 : d.body);
                return l ? G.default.createPortal((0, k.jsx)(j.V.div, {
                    ...g,
                    ref: c
                }), l) : null
            });
        H.displayName = "Portal";
        var I = a => {
            var c, e, f;
            let g, h, {
                    present: i,
                    children: j
                } = a,
                k = function(a) {
                    var c, d;
                    let [e, f] = b.useState(), g = b.useRef({}), h = b.useRef(a), i = b.useRef("none"), [j, k] = (c = a ? "mounted" : "unmounted", d = {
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
                        let c = d[a][b];
                        return null != c ? c : a
                    }, c));
                    return b.useEffect(() => {
                        let a = J(g.current);
                        i.current = "mounted" === j ? a : "none"
                    }, [j]), (0, n.f)(() => {
                        let b = g.current,
                            c = h.current;
                        if (c !== a) {
                            let d = i.current,
                                e = J(b);
                            a ? k("MOUNT") : "none" === e || (null == b ? void 0 : b.display) === "none" ? k("UNMOUNT") : c && d !== e ? k("ANIMATION_OUT") : k("UNMOUNT"), h.current = a
                        }
                    }, [a, k]), (0, n.f)(() => {
                        if (e) {
                            var a;
                            let b, c = null != (a = e.ownerDocument.defaultView) ? a : window,
                                d = a => {
                                    let d = J(g.current).includes(a.animationName);
                                    if (a.target === e && d && (k("ANIMATION_END"), !h.current)) {
                                        let a = e.style.animationFillMode;
                                        e.style.animationFillMode = "forwards", b = c.setTimeout(() => {
                                            "forwards" === e.style.animationFillMode && (e.style.animationFillMode = a)
                                        })
                                    }
                                },
                                f = a => {
                                    a.target === e && (i.current = J(g.current))
                                };
                            return e.addEventListener("animationstart", f), e.addEventListener("animationcancel", d), e.addEventListener("animationend", d), () => {
                                c.clearTimeout(b), e.removeEventListener("animationstart", f), e.removeEventListener("animationcancel", d), e.removeEventListener("animationend", d)
                            }
                        }
                        k("ANIMATION_END")
                    }, [e, k]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(j),
                        ref: b.useCallback(a => {
                            a && (g.current = getComputedStyle(a)), f(a)
                        }, [])
                    }
                }(i),
                l = "function" == typeof j ? j({
                    present: k.isPresent
                }) : b.Children.only(j),
                m = (0, d.j)(k.ref, (h = (g = null == (e = Object.getOwnPropertyDescriptor((c = l).props, "ref")) ? void 0 : e.get) && "isReactWarning" in g && g.isReactWarning) ? c.ref : (h = (g = null == (f = Object.getOwnPropertyDescriptor(c, "ref")) ? void 0 : f.get) && "isReactWarning" in g && g.isReactWarning) ? c.props.ref : c.props.ref || c.ref);
            return "function" == typeof j || k.isPresent ? b.cloneElement(l, {
                ref: m
            }) : null
        };

        function J(a) {
            return (null == a ? void 0 : a.animationName) || "none"
        }
        I.displayName = "Presence";
        var K = a.i(169829),
            L = b.forwardRef((a, b) => (0, k.jsx)(j.V.span, {
                ...a,
                ref: b,
                style: {
                    position: "absolute",
                    border: 0,
                    width: 1,
                    height: 1,
                    padding: 0,
                    margin: -1,
                    overflow: "hidden",
                    clip: "rect(0, 0, 0, 0)",
                    whiteSpace: "nowrap",
                    wordWrap: "normal",
                    ...a.style
                }
            }));
        L.displayName = "VisuallyHidden";
        var [M, N] = (0, e.f)("Tooltip", [q]), O = q(), P = "TooltipProvider", Q = "tooltip.open", [R, S] = M(P), T = a => {
            let {
                __scopeTooltip: c,
                delayDuration: d = 700,
                skipDelayDuration: e = 300,
                disableHoverableContent: f = !1,
                children: g
            } = a, [h, i] = b.useState(!0), j = b.useRef(!1), l = b.useRef(0);
            return b.useEffect(() => {
                let a = l.current;
                return () => window.clearTimeout(a)
            }, []), (0, k.jsx)(R, {
                scope: c,
                isOpenDelayed: h,
                delayDuration: d,
                onOpen: b.useCallback(() => {
                    window.clearTimeout(l.current), i(!1)
                }, []),
                onClose: b.useCallback(() => {
                    window.clearTimeout(l.current), l.current = window.setTimeout(() => i(!0), e)
                }, [e]),
                isPointerInTransitRef: j,
                onPointerInTransitChange: b.useCallback(a => {
                    j.current = a
                }, []),
                disableHoverableContent: f,
                children: g
            })
        };
        T.displayName = P;
        var U = "Tooltip",
            [V, W] = M(U),
            X = a => {
                let {
                    __scopeTooltip: c,
                    children: d,
                    open: e,
                    defaultOpen: f = !1,
                    onOpenChange: h,
                    disableHoverableContent: i,
                    delayDuration: j
                } = a, l = S(U, a.__scopeTooltip), n = O(c), [o, p] = b.useState(null), q = (0, g.f)(), r = b.useRef(0), s = null != i ? i : l.disableHoverableContent, u = null != j ? j : l.delayDuration, v = b.useRef(!1), [w = !1, x] = function(a) {
                    let {
                        prop: c,
                        defaultProp: d,
                        onChange: e = () => {}
                    } = a, [f, g] = function(a) {
                        let {
                            defaultProp: c,
                            onChange: d
                        } = a, e = b.useState(c), [f] = e, g = b.useRef(f), h = (0, m.f)(d);
                        return b.useEffect(() => {
                            g.current !== f && (h(f), g.current = f)
                        }, [f, g, h]), e
                    }({
                        defaultProp: d,
                        onChange: e
                    }), h = void 0 !== c, i = h ? c : f, j = (0, m.f)(e);
                    return [i, b.useCallback(a => {
                        if (h) {
                            let b = "function" == typeof a ? a(c) : a;
                            b !== c && j(b)
                        } else g(a)
                    }, [h, c, g, j])]
                }({
                    prop: e,
                    defaultProp: f,
                    onChange: a => {
                        a ? (l.onOpen(), document.dispatchEvent(new CustomEvent(Q))) : l.onClose(), null == h || h(a)
                    }
                }), y = b.useMemo(() => w ? v.current ? "delayed-open" : "instant-open" : "closed", [w]), z = b.useCallback(() => {
                    window.clearTimeout(r.current), r.current = 0, v.current = !1, x(!0)
                }, [x]), A = b.useCallback(() => {
                    window.clearTimeout(r.current), r.current = 0, x(!1)
                }, [x]), B = b.useCallback(() => {
                    window.clearTimeout(r.current), r.current = window.setTimeout(() => {
                        v.current = !0, x(!0), r.current = 0
                    }, u)
                }, [u, x]);
                return b.useEffect(() => () => {
                    r.current && (window.clearTimeout(r.current), r.current = 0)
                }, []), (0, k.jsx)(t, {
                    ...n,
                    children: (0, k.jsx)(V, {
                        scope: c,
                        contentId: q,
                        open: w,
                        stateAttribute: y,
                        trigger: o,
                        onTriggerChange: p,
                        onTriggerEnter: b.useCallback(() => {
                            l.isOpenDelayed ? B() : z()
                        }, [l.isOpenDelayed, B, z]),
                        onTriggerLeave: b.useCallback(() => {
                            s ? A() : (window.clearTimeout(r.current), r.current = 0)
                        }, [A, s]),
                        onOpen: z,
                        onClose: A,
                        disableHoverableContent: s,
                        children: d
                    })
                })
            };
        X.displayName = U;
        var Y = "TooltipTrigger",
            Z = b.forwardRef((a, e) => {
                let {
                    __scopeTooltip: f,
                    ...g
                } = a, h = W(Y, f), i = S(Y, f), l = O(f), m = b.useRef(null), n = (0, d.j)(e, m, h.onTriggerChange), o = b.useRef(!1), p = b.useRef(!1), q = b.useCallback(() => o.current = !1, []);
                return b.useEffect(() => () => document.removeEventListener("pointerup", q), [q]), (0, k.jsx)(v, {
                    asChild: !0,
                    ...l,
                    children: (0, k.jsx)(j.V.button, {
                        "aria-describedby": h.open ? h.contentId : void 0,
                        "data-state": h.stateAttribute,
                        ...g,
                        ref: n,
                        onPointerMove: (0, c.f)(a.onPointerMove, a => {
                            "touch" !== a.pointerType && (p.current || i.isPointerInTransitRef.current || (h.onTriggerEnter(), p.current = !0))
                        }),
                        onPointerLeave: (0, c.f)(a.onPointerLeave, () => {
                            h.onTriggerLeave(), p.current = !1
                        }),
                        onPointerDown: (0, c.f)(a.onPointerDown, () => {
                            o.current = !0, document.addEventListener("pointerup", q, {
                                once: !0
                            })
                        }),
                        onFocus: (0, c.f)(a.onFocus, () => {
                            o.current || h.onOpen()
                        }),
                        onBlur: (0, c.f)(a.onBlur, h.onClose),
                        onClick: (0, c.f)(a.onClick, h.onClose)
                    })
                })
            });
        Z.displayName = Y;
        var $ = "TooltipPortal",
            [_, aa] = M($, {
                forceMount: void 0
            }),
            ab = a => {
                let {
                    __scopeTooltip: b,
                    forceMount: c,
                    children: d,
                    container: e
                } = a, f = W($, b);
                return (0, k.jsx)(_, {
                    scope: b,
                    forceMount: c,
                    children: (0, k.jsx)(I, {
                        present: c || f.open,
                        children: (0, k.jsx)(H, {
                            asChild: !0,
                            container: e,
                            children: d
                        })
                    })
                })
            };
        ab.displayName = $;
        var ac = "TooltipContent",
            ad = b.forwardRef((a, b) => {
                let c = aa(ac, a.__scopeTooltip),
                    {
                        forceMount: d = c.forceMount,
                        side: e = "top",
                        ...f
                    } = a,
                    g = W(ac, a.__scopeTooltip);
                return (0, k.jsx)(I, {
                    present: d || g.open,
                    children: g.disableHoverableContent ? (0, k.jsx)(ah, {
                        side: e,
                        ...f,
                        ref: b
                    }) : (0, k.jsx)(ae, {
                        side: e,
                        ...f,
                        ref: b
                    })
                })
            }),
            ae = b.forwardRef((a, c) => {
                let e = W(ac, a.__scopeTooltip),
                    f = S(ac, a.__scopeTooltip),
                    g = b.useRef(null),
                    h = (0, d.j)(c, g),
                    [i, j] = b.useState(null),
                    {
                        trigger: l,
                        onClose: m
                    } = e,
                    n = g.current,
                    {
                        onPointerInTransitChange: o
                    } = f,
                    p = b.useCallback(() => {
                        j(null), o(!1)
                    }, [o]),
                    q = b.useCallback((a, b) => {
                        let c, d = a.currentTarget,
                            e = {
                                x: a.clientX,
                                y: a.clientY
                            },
                            f = function(a, b) {
                                let c = Math.abs(b.top - a.y),
                                    d = Math.abs(b.bottom - a.y),
                                    e = Math.abs(b.right - a.x),
                                    f = Math.abs(b.left - a.x);
                                switch (Math.min(c, d, e, f)) {
                                    case f:
                                        return "left";
                                    case e:
                                        return "right";
                                    case c:
                                        return "top";
                                    case d:
                                        return "bottom";
                                    default:
                                        throw Error("unreachable")
                                }
                            }(e, d.getBoundingClientRect()),
                            g = function(a, b) {
                                let c = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 5,
                                    d = [];
                                switch (b) {
                                    case "top":
                                        d.push({
                                            x: a.x - c,
                                            y: a.y + c
                                        }, {
                                            x: a.x + c,
                                            y: a.y + c
                                        });
                                        break;
                                    case "bottom":
                                        d.push({
                                            x: a.x - c,
                                            y: a.y - c
                                        }, {
                                            x: a.x + c,
                                            y: a.y - c
                                        });
                                        break;
                                    case "left":
                                        d.push({
                                            x: a.x + c,
                                            y: a.y - c
                                        }, {
                                            x: a.x + c,
                                            y: a.y + c
                                        });
                                        break;
                                    case "right":
                                        d.push({
                                            x: a.x - c,
                                            y: a.y - c
                                        }, {
                                            x: a.x - c,
                                            y: a.y + c
                                        })
                                }
                                return d
                            }(e, f),
                            h = function(a) {
                                let {
                                    top: b,
                                    right: c,
                                    bottom: d,
                                    left: e
                                } = a;
                                return [{
                                    x: e,
                                    y: b
                                }, {
                                    x: c,
                                    y: b
                                }, {
                                    x: c,
                                    y: d
                                }, {
                                    x: e,
                                    y: d
                                }]
                            }(b.getBoundingClientRect());
                        j(((c = [...g, ...h].slice()).sort((a, b) => a.x < b.x ? -1 : a.x > b.x ? 1 : a.y < b.y ? -1 : 1 * !!(a.y > b.y)), function(a) {
                            if (a.length <= 1) return a.slice();
                            let b = [];
                            for (let c = 0; c < a.length; c++) {
                                let d = a[c];
                                for (; b.length >= 2;) {
                                    let a = b[b.length - 1],
                                        c = b[b.length - 2];
                                    if ((a.x - c.x) * (d.y - c.y) >= (a.y - c.y) * (d.x - c.x)) b.pop();
                                    else break
                                }
                                b.push(d)
                            }
                            b.pop();
                            let c = [];
                            for (let b = a.length - 1; b >= 0; b--) {
                                let d = a[b];
                                for (; c.length >= 2;) {
                                    let a = c[c.length - 1],
                                        b = c[c.length - 2];
                                    if ((a.x - b.x) * (d.y - b.y) >= (a.y - b.y) * (d.x - b.x)) c.pop();
                                    else break
                                }
                                c.push(d)
                            }
                            return (c.pop(), 1 === b.length && 1 === c.length && b[0].x === c[0].x && b[0].y === c[0].y) ? b : b.concat(c)
                        }(c))), o(!0)
                    }, [o]);
                return b.useEffect(() => () => p(), [p]), b.useEffect(() => {
                    if (l && n) {
                        let a = a => q(a, n),
                            b = a => q(a, l);
                        return l.addEventListener("pointerleave", a), n.addEventListener("pointerleave", b), () => {
                            l.removeEventListener("pointerleave", a), n.removeEventListener("pointerleave", b)
                        }
                    }
                }, [l, n, q, p]), b.useEffect(() => {
                    if (i) {
                        let a = a => {
                            let b = a.target,
                                c = {
                                    x: a.clientX,
                                    y: a.clientY
                                },
                                d = (null == l ? void 0 : l.contains(b)) || (null == n ? void 0 : n.contains(b)),
                                e = ! function(a, b) {
                                    let {
                                        x: c,
                                        y: d
                                    } = a, e = !1;
                                    for (let a = 0, f = b.length - 1; a < b.length; f = a++) {
                                        let g = b[a].x,
                                            h = b[a].y,
                                            i = b[f].x,
                                            j = b[f].y;
                                        h > d != j > d && c < (i - g) * (d - h) / (j - h) + g && (e = !e)
                                    }
                                    return e
                                }(c, i);
                            d ? p() : e && (p(), m())
                        };
                        return document.addEventListener("pointermove", a), () => document.removeEventListener("pointermove", a)
                    }
                }, [l, n, i, m, p]), (0, k.jsx)(ah, {
                    ...a,
                    ref: h
                })
            }),
            [af, ag] = M(U, {
                isInside: !1
            }),
            ah = b.forwardRef((a, c) => {
                let {
                    __scopeTooltip: d,
                    children: e,
                    "aria-label": g,
                    onEscapeKeyDown: h,
                    onPointerDownOutside: i,
                    ...j
                } = a, l = W(ac, d), m = O(d), {
                    onClose: n
                } = l;
                return b.useEffect(() => (document.addEventListener(Q, n), () => document.removeEventListener(Q, n)), [n]), b.useEffect(() => {
                    if (l.trigger) {
                        let a = a => {
                            let b = a.target;
                            (null == b ? void 0 : b.contains(l.trigger)) && n()
                        };
                        return window.addEventListener("scroll", a, {
                            capture: !0
                        }), () => window.removeEventListener("scroll", a, {
                            capture: !0
                        })
                    }
                }, [l.trigger, n]), (0, k.jsx)(f.f, {
                    asChild: !0,
                    disableOutsidePointerEvents: !1,
                    onEscapeKeyDown: h,
                    onPointerDownOutside: i,
                    onFocusOutside: a => a.preventDefault(),
                    onDismiss: n,
                    children: (0, k.jsxs)(z, {
                        "data-state": l.stateAttribute,
                        ...m,
                        ...j,
                        ref: c,
                        style: {
                            ...j.style,
                            "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                            "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                            "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                            "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                            "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                        },
                        children: [(0, k.jsx)(K.V, {
                            children: e
                        }), (0, k.jsx)(af, {
                            scope: d,
                            isInside: !0,
                            children: (0, k.jsx)(L, {
                                id: l.contentId,
                                role: "tooltip",
                                children: g || e
                            })
                        })]
                    })
                })
            });
        ad.displayName = ac;
        var ai = "TooltipArrow",
            aj = b.forwardRef((a, b) => {
                let {
                    __scopeTooltip: c,
                    ...d
                } = a, e = O(c);
                return ag(ai, c).isInside ? null : (0, k.jsx)(C, {
                    ...e,
                    ...d,
                    ref: b
                })
            });
        aj.displayName = ai, a.s(["F", 0, X, "c", 0, ad, "d", 0, Z, "g", 0, T, "j", 0, aj, "z", 0, ab], 866491)
    }, 517952, a => {
        var b = a.i(643766),
            c = a.i(206350);
        b[" useEffectEvent ".trim().toString()], b[" useInsertionEffect ".trim().toString()];
        var d = b[" useInsertionEffect ".trim().toString()] || c.f;
        Symbol("RADIX:SYNC_STATE"), a.s(["f", 0, function(a) {
            let {
                prop: c,
                defaultProp: e,
                onChange: f = () => {},
                caller: g
            } = a, [h, i, j] = function(a) {
                let {
                    defaultProp: c,
                    onChange: e
                } = a, [f, g] = b.useState(c), h = b.useRef(f), i = b.useRef(e);
                return d(() => {
                    i.current = e
                }, [e]), b.useEffect(() => {
                    if (h.current !== f) {
                        var a;
                        null == (a = i.current) || a.call(i, f), h.current = f
                    }
                }, [f, h]), [f, g, i]
            }({
                defaultProp: e,
                onChange: f
            }), k = void 0 !== c, l = k ? c : h;
            {
                let a = b.useRef(void 0 !== c);
                b.useEffect(() => {
                    let b = a.current;
                    if (b !== k) {
                        let a = k ? "controlled" : "uncontrolled";
                        console.warn("".concat(g, " is changing from ").concat(b ? "controlled" : "uncontrolled", " to ").concat(a, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
                    }
                    a.current = k
                }, [k, g])
            }
            return [l, b.useCallback(a => {
                if (k) {
                    let d = "function" == typeof a ? a(c) : a;
                    if (d !== c) {
                        var b;
                        null == (b = j.current) || b.call(j, d)
                    }
                } else i(a)
            }, [k, c, i, j])]
        }], 517952)
    }, 179510, a => {
        var b = a.i(643766);
        a.s(["f", 0, function(a) {
            let c = b.useRef({
                value: a,
                previous: a
            });
            return b.useMemo(() => (c.current.value !== a && (c.current.previous = c.current.value, c.current.value = a), c.current.previous), [a])
        }])
    }, 842769, a => {
        var b = a.i(643766),
            c = a.i(206350);
        a.s(["f", 0, function(a) {
            let [d, e] = b.useState(void 0);
            return (0, c.f)(() => {
                if (a) {
                    e({
                        width: a.offsetWidth,
                        height: a.offsetHeight
                    });
                    let b = new ResizeObserver(b => {
                        let c, d;
                        if (!Array.isArray(b) || !b.length) return;
                        let f = b[0];
                        if ("borderBoxSize" in f) {
                            let a = f.borderBoxSize,
                                b = Array.isArray(a) ? a[0] : a;
                            c = b.inlineSize, d = b.blockSize
                        } else c = a.offsetWidth, d = a.offsetHeight;
                        e({
                            width: c,
                            height: d
                        })
                    });
                    return b.observe(a, {
                        box: "border-box"
                    }), () => b.unobserve(a)
                }
                e(void 0)
            }, [a]), d
        }])
    }, 430308, a => {
        var b = a.i(249024),
            c = a.i(335020),
            d = a.i(643766);
        let e = {
                XSmall: "size-300",
                Small: "size-400",
                Medium: "size-500",
                Large: "size-600",
                XLarge: "size-700"
            },
            f = (0, d.forwardRef)((a, f) => {
                let {
                    src: g,
                    alt: h,
                    initials: i,
                    icon: j = "icon-filled-person",
                    size: k = "Medium",
                    className: l,
                    ...m
                } = a, [n, o] = (0, d.useState)(), p = !!g && g !== n;
                return d.default.createElement("span", {
                    ref: f,
                    role: h ? "img" : void 0,
                    "aria-label": h || void 0,
                    "aria-hidden": !h || void 0,
                    ...m,
                    className: (0, c.U)("foundation-web-avatar-icon inline-flex items-center justify-center shrink-0 [overflow:hidden] radius-circle select-none bg-shift-200 content-emphasis", e[k], l)
                }, p ? d.default.createElement("img", {
                    src: g,
                    alt: "",
                    className: "size-full [object-fit:cover]",
                    onError: () => o(g)
                }) : d.default.createElement("span", {
                    "aria-hidden": !0,
                    className: "inline-flex items-center justify-center size-full"
                }, i ? d.default.createElement("span", {
                    className: "text-caption-small text-no-wrap"
                }, i) : d.default.createElement(b.f, {
                    name: j,
                    className: "!size-[75%]"
                })))
            });
        f.displayName = "AvatarIcon", a.s(["f", 0, f])
    }, 92578, a => {
        var b = a.i(368999),
            c = a.i(975421),
            d = a.i(634753),
            e = a.i(713670),
            f = a.i(200921),
            g = a.i(335020),
            h = a.i(643766),
            i = a.i(548223);
        let j = (0, h.createContext)(null),
            k = {
                XSmall: "size-300",
                Small: "size-400",
                Medium: "size-500",
                Large: "size-600"
            },
            l = {
                XSmall: "padding-x-medium",
                Small: "padding-x-medium",
                Medium: "padding-x-medium",
                Large: "padding-x-large"
            },
            m = {
                XSmall: "text-title-small",
                Small: "text-title-small",
                Medium: "text-title-medium",
                Large: "text-title-large"
            },
            n = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-medium",
                Large: "text-body-large"
            },
            o = {
                XSmall: "gap-xsmall",
                Small: "gap-small",
                Medium: "gap-small",
                Large: "gap-small"
            },
            p = {
                XSmall: "radius-small",
                Small: "radius-medium",
                Medium: "radius-medium",
                Large: "radius-medium"
            },
            q = {
                XSmall: "height-600",
                Small: "height-800",
                Medium: "height-1000",
                Large: "height-1200"
            },
            r = (0, h.forwardRef)((a, r) => {
                let {
                    label: s,
                    labelTooltip: t,
                    ariaLabelledBy: u,
                    ariaLabel: v,
                    className: w,
                    size: x,
                    variant: y = "Standard",
                    value: z,
                    placeholder: A,
                    isDisabled: B,
                    hasError: C,
                    hint: D,
                    onValueChange: E,
                    onOpenChange: F,
                    children: G
                } = a, H = (0, c.f)(), [I, J] = (0, h.useState)(!1), [K, L] = (0, h.useState)(!1), M = void 0 !== z && "" !== z || I;
                (0, h.useEffect)(() => {
                    let a = a => {
                            (0, e.f)(a) && L(!0)
                        },
                        b = () => L(!1);
                    return window.addEventListener("keydown", a, !0), window.addEventListener("pointerdown", b, !0), () => {
                        window.removeEventListener("keydown", a, !0), window.removeEventListener("pointerdown", b, !0)
                    }
                }, []);
                let N = (0, h.useMemo)(() => ({
                        size: x,
                        hasSelection: M,
                        isKeyboardNavigation: K
                    }), [x, M, K]),
                    O = s ? h.default.createElement("span", {
                        id: H,
                        className: (0, g.U)(m[x], "content-emphasis")
                    }, s) : null;
                return h.default.createElement(j.Provider, {
                    value: N
                }, h.default.createElement("div", {
                    className: (0, g.U)("flex flex-col", B && ["opacity-[0.5]", "pointer-events-none"], o[x], w)
                }, O && (t ? h.default.createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, O, h.default.createElement(d.f, t)) : O), h.default.createElement(i.F, {
                    value: z,
                    disabled: B,
                    onValueChange: a => {
                        void 0 === z && J(!0), null == E || E(a)
                    },
                    onOpenChange: F
                }, h.default.createElement(i.d, {
                    onPointerDownCapture: () => L(!1),
                    className: (0, g.U)("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", f.L[y], f.U[y], p[x], q[x], l[x], n[x], C ? "stroke-system-alert" : "stroke-contrast-alpha", K && (C ? "focus-visible:stroke-system-alert" : "focus-visible:stroke-system-emphasis"), M ? "content-emphasis" : "content-default"),
                    ref: r,
                    "aria-labelledby": s ? H : u,
                    "aria-label": v
                }, h.default.createElement(b.v, null), h.default.createElement("div", {
                    className: "grow-1 text-truncate-split text-align-x-left"
                }, h.default.createElement(i.A, {
                    placeholder: A
                })), h.default.createElement(i.W, {
                    className: (0, g.U)(k[x], "icon icon-regular-chevron-large-down")
                })), h.default.createElement(i.z, null, h.default.createElement(i.c, {
                    position: "popper",
                    onPointerMoveCapture: () => L(!1),
                    className: "padding-y-small foundation-web-portal-zindex",
                    style: {
                        maxHeight: "var(--radix-select-content-available-height)"
                    }
                }, G))), D && h.default.createElement("span", {
                    className: (0, g.U)("text-caption-small", {
                        "content-system-alert": C,
                        "content-default": !C
                    })
                }, D)))
            });
        r.displayName = "Dropdown", a.s(["d", 0, j, "x", 0, r])
    }, 296699, a => {
        var b = a.i(368999),
            c = a.i(249024),
            d = a.i(962310),
            e = a.i(652316),
            f = a.i(430308),
            g = a.i(92578),
            h = a.i(335020),
            i = a.i(643766),
            j = a.i(637068),
            k = a.i(548223),
            l = a.i(114903);
        let m = {
                XSmall: "radius-medium",
                Small: "radius-large",
                Medium: "radius-large",
                Large: "radius-large"
            },
            n = {
                XSmall: "padding-xsmall",
                Small: "padding-small",
                Medium: "padding-small",
                Large: "padding-small"
            },
            o = {
                XSmall: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-xsmall)*2)]",
                Small: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]",
                Medium: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]",
                Large: "[.foundation-web-menu-section+&]:[margin-block-start:calc(var(--padding-small)*2)]"
            },
            p = {
                XSmall: "[margin-inline:calc(var(--padding-xsmall)*-1)] [margin-block:var(--padding-xsmall)]",
                Small: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]",
                Medium: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]",
                Large: "[margin-inline:calc(var(--padding-small)*-1)] [margin-block:var(--padding-small)]"
            },
            q = {
                XSmall: "padding-x-small",
                Small: "padding-x-small",
                Medium: "padding-x-[var(--size-250)]",
                Large: "padding-x-[var(--size-350)]"
            },
            r = {
                XSmall: "padding-right-small",
                Small: "padding-right-small",
                Medium: "padding-right-[var(--size-250)]",
                Large: "padding-right-[var(--size-350)]"
            },
            s = {
                XSmall: "padding-y-xsmall",
                Small: "padding-y-small",
                Medium: "padding-y-small",
                Large: "padding-y-medium"
            },
            t = {
                XSmall: "gap-x-[var(--size-150)]",
                Small: "gap-x-[var(--size-150)]",
                Medium: "gap-x-[var(--size-150)]",
                Large: "gap-x-small"
            },
            u = {
                XSmall: "size-400",
                Small: "size-500",
                Medium: "size-500",
                Large: "size-600"
            },
            v = {
                XSmall: "Small",
                Small: "Medium",
                Medium: "Medium",
                Large: "Large"
            },
            w = {
                XSmall: "Small",
                Small: "Medium",
                Medium: "Medium",
                Large: "Large"
            },
            x = {
                XSmall: "XSmall",
                Small: "Small",
                Medium: "Medium",
                Large: "Large"
            },
            y = {
                XSmall: "Small",
                Small: "Small",
                Medium: "Medium",
                Large: "Large"
            },
            z = {
                XSmall: "XSmall",
                Small: "XSmall",
                Medium: "XSmall",
                Large: "Small"
            },
            A = {
                XSmall: "min-height-600",
                Small: "min-height-800",
                Medium: "min-height-1000",
                Large: "min-height-1200"
            },
            B = {
                XSmall: "gap-y-xxsmall",
                Small: "gap-y-xxsmall",
                Medium: "gap-y-xsmall",
                Large: "gap-y-xsmall"
            },
            C = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-medium",
                Large: "text-body-large"
            },
            D = {
                XSmall: "text-caption-small",
                Small: "text-caption-small",
                Medium: "text-caption-medium",
                Large: "text-caption-large"
            },
            E = {
                XSmall: "padding-left-[var(--size-500)]",
                Small: "padding-left-[var(--size-600)]",
                Medium: "padding-left-[var(--size-700)]",
                Large: "padding-left-[var(--size-800)]"
            },
            F = {
                XSmall: "text-body-small",
                Small: "text-body-small",
                Medium: "text-body-small",
                Large: "text-body-medium"
            },
            G = {
                XSmall: "radius-small",
                Small: "radius-medium",
                Medium: "radius-medium",
                Large: "radius-medium"
            },
            H = {
                XSmall: "width-500",
                Small: "width-600",
                Medium: "width-700",
                Large: "width-800"
            },
            I = {
                XSmall: "height-400",
                Small: "height-400",
                Medium: "height-500",
                Large: "height-600"
            },
            J = "height-[1lh]",
            K = (a, b) => (0, h.U)(H[a], b ? J : I[a]),
            L = a => {
                let {
                    children: b
                } = a;
                return i.default.createElement("span", {
                    className: (0, h.U)("flex items-center shrink-0", J)
                }, b)
            },
            M = (a, b) => b && null != a ? i.default.createElement(L, null, a) : a,
            N = (a, b, d) => {
                if (null == a || !1 === a) return null;
                let e = i.default.isValidElement(a) && (a.type === V || a.type === c.f),
                    f = i.default.isValidElement(a) && a.type === c.f ? i.default.cloneElement(a, {
                        size: w[b]
                    }) : a,
                    g = i.default.createElement("span", {
                        "data-testid": "foundation-web-menu-leading",
                        className: (0, h.U)("inline-flex shrink-0 items-center justify-center", e && u[b])
                    }, f);
                return d ? i.default.createElement(L, null, g) : g
            },
            O = {
                XSmall: "Small",
                Small: "Small",
                Medium: "Medium",
                Large: "Large"
            },
            P = i.default.forwardRef((a, b) => {
                let {
                    size: d,
                    className: e,
                    ...f
                } = a;
                return i.default.createElement(c.f, {
                    ref: b,
                    name: "icon-regular-check",
                    size: O[d],
                    className: (0, h.U)("content-emphasis", e),
                    ...f
                })
            });
        P.displayName = "CheckIcon";
        let Q = a => {
                let {
                    size: b,
                    mode: c,
                    checked: d,
                    hasDescription: e
                } = a;
                return i.default.createElement("span", {
                    "aria-hidden": !0,
                    "data-testid": "foundation-web-menu-item-check",
                    className: (0, h.U)("flex items-center justify-center shrink-0", K(b, e))
                }, "dropdown" === c ? i.default.createElement(k.j, {
                    asChild: !0
                }, i.default.createElement(P, {
                    size: b
                })) : d && i.default.createElement(P, {
                    size: b
                }))
            },
            R = (0, i.createContext)(null),
            S = (0, i.createContext)(null),
            T = (0, i.createContext)(!1),
            U = () => {
                let a = (0, i.useContext)(R);
                if (!a) throw Error("Menu components must be used within a Menu");
                return a
            },
            V = a => {
                let {
                    type: b,
                    src: c,
                    alt: d
                } = a, {
                    size: e
                } = U(), [g, j] = (0, i.useState)();
                if ("Media" === b) {
                    let a = !!c && c !== g;
                    return i.default.createElement("span", {
                        "data-testid": "foundation-web-menu-leading-media",
                        className: (0, h.U)("inline-flex shrink-0 [overflow:hidden] radius-xsmall bg-shift-200", u[e])
                    }, a ? i.default.createElement("img", {
                        alt: null != d ? d : "",
                        className: "size-full [object-fit:cover]",
                        src: c,
                        onError: () => j(c)
                    }) : null)
                }
                return i.default.createElement(f.f, {
                    alt: d,
                    size: v[e],
                    src: c
                })
            };
        a.s(["E", 0, V, "K", 0, a => {
            let {
                size: b
            } = U(), {
                type: d
            } = a;
            if ("Hint" === d) {
                let {
                    text: b
                } = a;
                return i.default.createElement("span", {
                    "data-testid": "foundation-web-menu-trailing-hint",
                    className: "inline-flex items-center shrink-0 padding-x-xsmall radius-small bg-shift-200 text-caption-medium content-muted"
                }, b)
            }
            if ("Badge" === d) {
                let {
                    icon: c,
                    label: d,
                    variant: f = "Contrast"
                } = a;
                return i.default.createElement(e.t, {
                    className: "shrink-0",
                    "data-testid": "foundation-web-menu-trailing-badge",
                    icon: c,
                    label: d,
                    size: z[b],
                    variant: f
                })
            }
            let {
                name: f
            } = a;
            return i.default.createElement("span", {
                "data-testid": "foundation-web-menu-trailing",
                className: (0, h.U)("inline-flex shrink-0 items-center justify-center", u[b])
            }, i.default.createElement(c.f, {
                className: "content-emphasis",
                name: f,
                size: x[b]
            }))
        }, "T", 0, a => {
            let {
                children: b,
                className: c,
                title: d
            } = a, {
                size: e,
                mode: f,
                hasCheckedItem: j
            } = U(), k = (0, i.useContext)(g.d), l = "dropdown" === f && (null == k ? void 0 : k.hasSelection) === !0 || "standalone" === f && j;
            return i.default.createElement("div", {
                role: "group",
                "aria-label": d || void 0,
                className: (0, h.U)("foundation-web-menu-section", o[e], c)
            }, d ? i.default.createElement("div", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-menu-section-title",
                className: (0, h.U)("foundation-web-menu-section-title content-default width-full [box-sizing:border-box] margin-bottom-[var(--gap-xxsmall)]", D[e], l ? [E[e], r[e]] : q[e])
            }, d) : null, b)
        }, "U", 0, a => {
            let {
                title: b,
                description: c,
                leading: d,
                trailing: e,
                disabled: f,
                className: j
            } = a, {
                size: k,
                mode: l,
                hasCheckedItem: m
            } = U(), n = (0, i.useContext)(g.d), o = "dropdown" === l && (null == n ? void 0 : n.hasSelection) === !0 || "standalone" === l && m, p = (0, h.U)("foundation-web-menu-label flex content-default text-truncate-split text-align-x-left width-full [box-sizing:border-box]", c ? "items-start" : "items-center", C[k], A[k], o ? "padding-left-none" : q[k], o && r[k], s[k], o ? void 0 : t[k], f && "opacity-[0.5]", j), u = i.default.createElement(i.default.Fragment, null, N(d, k, !!c), i.default.createElement("div", {
                className: (0, h.U)("grow-1 min-width-0 flex flex-col", B[k])
            }, i.default.createElement("span", {
                className: "foundation-web-menu-label-title min-width-0 text-no-wrap text-truncate-split content-emphasis"
            }, b), c && i.default.createElement("div", {
                className: (0, h.U)("foundation-web-menu-label-description content-muted min-width-0", F[k])
            }, c)), M(e, !!c));
            return i.default.createElement("div", {
                role: "none",
                "data-testid": "foundation-web-menu-label",
                className: p
            }, o && i.default.createElement("span", {
                "aria-hidden": !0,
                "data-testid": "foundation-web-menu-label-check-spacer",
                className: (0, h.U)("shrink-0", K(k, !!c))
            }), o ? i.default.createElement("div", {
                className: (0, h.U)("flex grow-1 min-width-0", c ? "items-start" : "items-center", t[k])
            }, u) : u)
        }, "Z", 0, a => {
            let {
                className: b
            } = a, {
                size: c
            } = U();
            return i.default.createElement("div", {
                role: "separator",
                className: (0, h.U)("foundation-web-menu-separator", p[c], b)
            })
        }, "d", 0, a => {
            let e, f, {
                    value: m,
                    leading: n,
                    title: o,
                    description: p,
                    submenu: u,
                    trailing: v,
                    isChecked: w = !1,
                    disabled: x,
                    className: z,
                    onSelect: D,
                    asChild: E,
                    children: H,
                    ...I
                } = a,
                {
                    size: J,
                    mode: K,
                    hasCheckedItem: L,
                    registerCheckedItem: O
                } = U(),
                P = (0, i.useContext)(g.d);
            (0, i.useLayoutEffect)(() => {
                if ("standalone" === K && w) return O()
            }, [K, w, O]);
            let R = void 0 !== u,
                V = "standalone" === K && R,
                W = (0, i.useContext)(S),
                [X, Y] = (0, i.useState)(!1),
                Z = (0, i.useCallback)(() => {
                    Y(!1), null == W || W()
                }, [W]);
            if ("dropdown" === K && R) throw Error("MenuItem `submenu` is only supported in a standalone Menu.");
            let $ = "dropdown" === K && (null == P ? void 0 : P.hasSelection) === !0 || "standalone" === K && L,
                _ = (0, h.U)(b.Y, "foundation-web-menu-item flex content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full [box-sizing:border-box]", p ? "items-start" : "items-center", "dropdown" === K && !(null == P ? void 0 : P.isKeyboardNavigation) && "focus-visible:outline-none", C[J], A[J], $ ? "padding-left-none" : q[J], $ && r[J], s[J], $ ? void 0 : t[J], G[J], x && "opacity-[0.5]", x && "pointer-events-none", z),
                aa = "dropdown" === K ? "group-data-[highlighted]/interactable:bg-[var(--color-state-hover)]" : void 0,
                ab = i.default.createElement("span", {
                    className: "foundation-web-menu-item-title min-width-0 text-no-wrap text-truncate-split content-emphasis"
                }, o);
            switch (K) {
                case "dropdown":
                    ab = i.default.createElement(k.s, {
                        asChild: !0
                    }, ab);
                    break;
                case "standalone":
                    break;
                default:
                    console.error("Invalid menu mode:", K)
            }
            let ac = i.default.createElement(i.default.Fragment, null, N(n, J, !!p), i.default.createElement("div", {
                    className: (0, h.U)("grow-1 min-width-0 flex flex-col", B[J])
                }, ab, p && i.default.createElement("div", {
                    className: (0, h.U)("foundation-web-menu-item-description content-muted min-width-0", F[J])
                }, p)), M(V ? i.default.createElement(c.f, {
                    className: "content-emphasis",
                    "data-testid": "foundation-web-menu-item-chevron",
                    name: "icon-regular-chevron-small-right",
                    size: y[J]
                }) : v, !!p)),
                ad = a => i.default.createElement(i.default.Fragment, null, !x && i.default.createElement(b.v, {
                    className: aa
                }), $ && i.default.createElement(Q, {
                    size: J,
                    mode: K,
                    checked: w,
                    hasDescription: !!p
                }), $ ? i.default.createElement("div", {
                    "data-testid": "foundation-web-menu-item-row",
                    className: (0, h.U)("flex grow-1 min-width-0", p ? "items-start" : "items-center", t[J])
                }, a) : a),
                ae = ad(ac);
            "standalone" === K && (e = L ? "menuitemcheckbox" : "menuitem");
            let af = "standalone" === K && L ? w : void 0,
                ag = a => {
                    if (!x) {
                        if (V) {
                            a.preventDefault(), Y(a => !a);
                            return
                        }
                        null == D || D(), null == W || W()
                    }
                },
                ah = a => {
                    var b;
                    null == (b = I.onKeyDown) || b.call(I, a), a.defaultPrevented || x || !V || "ArrowRight" !== a.key || (a.preventDefault(), Y(!0))
                };
            if (E) {
                let {
                    as: a,
                    ...b
                } = I, c = i.default.Children.only(H), d = void 0 === o && c.props.children;
                f = i.default.createElement(j.M, {
                    ...b,
                    role: e,
                    "aria-checked": af,
                    "aria-disabled": x || void 0,
                    "aria-haspopup": V ? "menu" : void 0,
                    className: _,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: x ? void 0 : ag,
                    onKeyDown: ah
                }, d ? i.default.cloneElement(c, {}, ad(c.props.children)) : i.default.cloneElement(c, {}, ae))
            } else if ("a" === I.as) {
                let {
                    as: a,
                    href: b,
                    ...c
                } = I;
                f = i.default.createElement("a", {
                    ...c,
                    role: e,
                    "aria-checked": af,
                    "aria-disabled": x,
                    "aria-haspopup": V ? "menu" : void 0,
                    href: x || V ? void 0 : b,
                    className: _,
                    style: {
                        outlineOffset: 0,
                        textDecoration: "none"
                    },
                    onClick: x ? void 0 : ag,
                    onKeyDown: ah
                }, ae)
            } else {
                let {
                    as: a,
                    ...b
                } = I;
                f = i.default.createElement("button", {
                    type: "button",
                    ...b,
                    role: e,
                    "aria-checked": af,
                    "aria-disabled": x,
                    "aria-haspopup": V ? "menu" : void 0,
                    className: _,
                    style: {
                        outlineOffset: 0
                    },
                    onClick: x ? void 0 : ag,
                    onKeyDown: ah
                }, ae)
            }
            if ("dropdown" === K) return i.default.createElement(k.M, {
                value: m,
                disabled: x,
                asChild: !0
            }, f);
            let ai = i.default.createElement(l.M, {
                asChild: !0,
                focusable: !x,
                tabStopId: m
            }, f);
            return V && !x ? i.default.createElement(d.V, {
                open: X,
                onOpenChange: Y
            }, i.default.createElement(d.J, {
                asChild: !0
            }, ai), i.default.createElement(d.T, {
                side: "right",
                align: "start",
                role: "menu",
                "aria-label": null != o ? o : m,
                onKeyDown: a => {
                    "ArrowLeft" === a.key && (a.preventDefault(), a.stopPropagation(), Y(!1))
                }
            }, i.default.createElement(T.Provider, {
                value: !0
            }, i.default.createElement(S.Provider, {
                value: Z
            }, u)))) : ai
        }, "k", 0, a => {
            var b;
            let {
                children: c,
                className: d,
                size: e
            } = a, f = (0, i.useContext)(g.d), j = f ? "dropdown" : "standalone", o = null != (b = null != e ? e : null == f ? void 0 : f.size) ? b : "Medium", [p, q] = (0, i.useState)(0), r = (0, i.useCallback)(() => (q(a => a + 1), () => q(a => a - 1)), []), s = "standalone" === j && p > 0, t = (0, i.useContext)(T), u = (0, i.useMemo)(() => ({
                size: o,
                mode: j,
                hasCheckedItem: s,
                registerCheckedItem: r
            }), [o, j, s, r]), v = (0, h.U)("foundation-web-menu bg-surface-200 stroke-standard stroke-default shadow-transient-high", m[o], n[o], "[box-sizing:border-box]", d), w = "standalone" === j ? i.default.createElement(l.F, {
                asChild: !0,
                orientation: "vertical",
                loop: !0
            }, i.default.createElement("div", {
                role: t ? "none" : "menu",
                tabIndex: -1,
                className: v
            }, c)) : i.default.createElement("div", {
                className: v
            }, c);
            return i.default.createElement(R.Provider, {
                value: u
            }, "dropdown" === j ? i.default.createElement(k.n, {
                asChild: !0,
                style: {
                    width: "var(--radix-popper-anchor-width)"
                }
            }, w) : w)
        }])
    }, 962310, a => {
        var b = a.i(323056),
            c = a.i(335020),
            d = a.i(643766),
            e = a.i(539377);
        let f = a => {
            var b, c, d, e, f, g;
            let h = null != (b = null == (d = (e = window).matchMedia) || null == (c = d.call(e, "(pointer: coarse)")) ? void 0 : c.matches) && b,
                i = null == (f = document.activeElement) ? void 0 : f.matches(":focus-visible");
            if (h && !i) return void a.preventDefault();
            let j = null == (g = a.currentTarget) ? void 0 : g.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
            j && (a.preventDefault(), j.focus())
        };
        a.s(["I", 0, function(a) {
            let {
                children: b,
                ...c
            } = a;
            return d.createElement(e.K, c, b)
        }, "J", 0, function(a) {
            let {
                asChild: b,
                disabled: c,
                className: f,
                children: g
            } = a;
            return d.createElement(e.d, {
                asChild: b,
                disabled: c,
                className: f
            }, g)
        }, "T", 0, function(a) {
            let {
                side: g = "bottom",
                align: h = "center",
                sideOffset: i = 4,
                hasBeak: j = !1,
                className: k,
                children: l,
                ariaLabel: m,
                onOpenAutoFocus: n,
                ...o
            } = a, [p, q] = d.useState(0), r = d.useCallback(a => {
                let b;
                a && q(Math.max(...[(b = window.getComputedStyle(a)).borderTopLeftRadius, b.borderTopRightRadius, b.borderBottomRightRadius, b.borderBottomLeftRadius].map(a => Number.parseFloat(a) || 0)))
            }, []);
            return d.createElement(b.f.Provider, {
                value: null
            }, d.createElement(e.z, null, d.createElement(e.c, {
                ref: j ? r : void 0,
                side: g,
                align: h,
                sideOffset: i,
                arrowPadding: j ? p : void 0,
                ...o,
                "aria-label": null != m ? m : o["aria-label"],
                onOpenAutoFocus: null != n ? n : f,
                className: (0, c.U)("foundation-web-portal-zindex", k)
            }, j && d.createElement(e.j, {
                asChild: !0
            }, d.createElement("span", {
                className: "foundation-web-popover-beak"
            })), l)))
        }, "V", 0, function(a) {
            let {
                open: b,
                defaultOpen: c,
                onOpenChange: f,
                children: g
            } = a;
            return d.createElement(e.F, {
                open: b,
                defaultOpen: c,
                onOpenChange: f
            }, g)
        }, "r", 0, function(a) {
            let {
                asChild: b,
                className: c,
                children: f
            } = a;
            return d.createElement(e.g, {
                asChild: b,
                className: c
            }, f)
        }])
    }, 590404, a => {
        var b = a.i(605365),
            c = a.i(335020),
            d = a.i(643766),
            e = a.i(866491);
        a.s(["W", 0, function(a) {
            let {
                position: f,
                hasBeak: g = !0,
                title: h,
                description: i,
                ariaLabel: j,
                delayDurationMs: k = 500,
                children: l,
                open: m,
                onOpenChange: n,
                contentClassName: o
            } = a, [p, q] = f.split("-"), r = null != j ? j : "string" == typeof h && null == i ? h : void 0;
            return d.createElement(e.g, {
                delayDuration: k
            }, d.createElement(e.F, {
                open: m,
                onOpenChange: n
            }, l, d.createElement(e.z, null, d.createElement(e.c, {
                side: p,
                align: q,
                "aria-label": r,
                className: (0, c.U)("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", o),
                sideOffset: 5
            }, g && d.createElement(e.j, {
                asChild: !0
            }, d.createElement(b.f, {
                className: "content-[var(--inverse-surface-0)]"
            })), d.createElement("div", {
                className: "flex flex-col text-truncate-split"
            }, d.createElement("div", {
                className: "text-caption-medium content-inverse-default"
            }, h), i && d.createElement("div", {
                className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
            }, i))))))
        }, "y", 0, function(a) {
            let {
                children: b,
                asChild: c,
                className: f
            } = a;
            return d.createElement(e.d, {
                asChild: c,
                className: f
            }, b)
        }])
    }, 605365, a => {
        var b = a.i(335020),
            c = a.i(643766);
        a.s(["f", 0, function(a) {
            let {
                className: d
            } = a;
            return c.default.createElement("svg", {
                xmlns: "http://www.w3.org/2000/svg",
                width: "13",
                height: "6",
                viewBox: "0 0 13 6",
                fill: "none",
                className: (0, b.U)("block", d),
                style: {
                    marginTop: -1
                }
            }, c.default.createElement("path", {
                d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                fill: "currentColor"
            }))
        }])
    }, 634753, a => {
        var b = a.i(249024),
            c = a.i(590404),
            d = a.i(643766);
        a.s(["f", 0, a => {
            let {
                title: e,
                description: f,
                position: g = "top-center"
            } = a;
            return d.default.createElement(c.W, {
                position: g,
                title: e,
                description: f
            }, d.default.createElement(c.y, {
                asChild: !0
            }, d.default.createElement("span", {
                role: "button",
                tabIndex: 0,
                "aria-label": e,
                className: "flex items-center content-muted",
                "data-testid": "label-tooltip-trigger"
            }, d.default.createElement(b.f, {
                name: "icon-regular-circle-i",
                size: "Small"
            }))))
        }])
    }, 200921, a => {
        a.s(["L", 0, {
            Standard: "bg-none",
            Contrast: "bg-shift-200",
            Utility: "bg-none"
        }, "U", 0, {
            Standard: "stroke-standard",
            Contrast: "stroke-none",
            Utility: "stroke-none"
        }, "_", 0, ["Standard", "Contrast", "Utility"]])
    }, 713670, a => {
        let b = ["Alt", "Control", "Meta", "Shift"];
        a.s(["f", 0, a => !(a.metaKey || a.ctrlKey || a.altKey || b.includes(a.key))])
    }]);
})()

//# debugId=56b48271-8b67-8754-2dd7-40d6f583d5a3
//# sourceMappingURL=30cezhqzoo86-.js.map