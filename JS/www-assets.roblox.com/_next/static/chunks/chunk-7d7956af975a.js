;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "9188ac45-4d51-ef22-99ba-d599f299301e")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 376054, 303069, 463075, 136927, 550475, t => {
    "use strict";

    function e(t, e, n) {
        if (!e.has(t)) throw TypeError("attempted to " + n + " private field on non-instance");
        return e.get(t)
    }

    function n(t, e) {
        if (e.has(t)) throw TypeError("Cannot initialize the same private elements twice on an object")
    }
    t.s(["_", 0, e], 303069), t.s(["_", 0, function(t, n) {
        var i = e(t, n, "get");
        return i.get ? i.get.call(t) : i.value
    }], 376054), t.s(["_", 0, n], 463075), t.s(["_", 0, function(t, e, i) {
        n(t, e), e.set(t, i)
    }], 136927), t.s(["_", 0, function(t, n, i) {
        var r = e(t, n, "set");
        if (r.set) r.set.call(t, i);
        else {
            if (!r.writable) throw TypeError("attempted to set read only private field");
            r.value = i
        }
        return i
    }], 550475)
}, 422957, t => {
    "use strict";
    let e = ["top", "right", "bottom", "left"],
        n = e.reduce((t, e) => t.concat(e, e + "-start", e + "-end"), []),
        i = Math.min,
        r = Math.max,
        o = Math.round,
        l = Math.floor,
        a = t => ({
            x: t,
            y: t
        }),
        f = {
            left: "right",
            right: "left",
            bottom: "top",
            top: "bottom"
        },
        c = {
            start: "end",
            end: "start"
        };

    function s(t, e) {
        return "function" == typeof t ? t(e) : t
    }

    function u(t) {
        return t.split("-")[0]
    }

    function h(t) {
        return t.split("-")[1]
    }

    function d(t) {
        return "x" === t ? "y" : "x"
    }

    function m(t) {
        return "y" === t ? "height" : "width"
    }
    let p = new Set(["top", "bottom"]);

    function g(t) {
        return p.has(u(t)) ? "y" : "x"
    }

    function w(t, e, n) {
        void 0 === n && (n = !1);
        let i = h(t),
            r = d(g(t)),
            o = m(r),
            l = "x" === r ? i === (n ? "end" : "start") ? "right" : "left" : "start" === i ? "bottom" : "top";
        return e.reference[o] > e.floating[o] && (l = T(l)), [l, T(l)]
    }

    function y(t) {
        return t.replace(/start|end/g, t => c[t])
    }
    let v = ["left", "right"],
        x = ["right", "left"],
        b = ["top", "bottom"],
        R = ["bottom", "top"];

    function T(t) {
        return t.replace(/left|right|bottom|top/g, t => f[t])
    }

    function L(t) {
        return "number" != typeof t ? {
            top: 0,
            right: 0,
            bottom: 0,
            left: 0,
            ...t
        } : {
            top: t,
            right: t,
            bottom: t,
            left: t
        }
    }

    function A(t) {
        let {
            x: e,
            y: n,
            width: i,
            height: r
        } = t;
        return {
            width: i,
            height: r,
            top: n,
            left: e,
            right: e + i,
            bottom: n + r,
            x: e,
            y: n
        }
    }

    function E(t, e, n) {
        let i, {
                reference: r,
                floating: o
            } = t,
            l = g(e),
            a = d(g(e)),
            f = m(a),
            c = u(e),
            s = "y" === l,
            p = r.x + r.width / 2 - o.width / 2,
            w = r.y + r.height / 2 - o.height / 2,
            y = r[f] / 2 - o[f] / 2;
        switch (c) {
            case "top":
                i = {
                    x: p,
                    y: r.y - o.height
                };
                break;
            case "bottom":
                i = {
                    x: p,
                    y: r.y + r.height
                };
                break;
            case "right":
                i = {
                    x: r.x + r.width,
                    y: w
                };
                break;
            case "left":
                i = {
                    x: r.x - o.width,
                    y: w
                };
                break;
            default:
                i = {
                    x: r.x,
                    y: r.y
                }
        }
        switch (h(e)) {
            case "start":
                i[a] -= y * (n && s ? -1 : 1);
                break;
            case "end":
                i[a] += y * (n && s ? -1 : 1)
        }
        return i
    }
    let C = async (t, e, n) => {
        let {
            placement: i = "bottom",
            strategy: r = "absolute",
            middleware: o = [],
            platform: l
        } = n, a = o.filter(Boolean), f = await (null == l.isRTL ? void 0 : l.isRTL(e)), c = await l.getElementRects({
            reference: t,
            floating: e,
            strategy: r
        }), {
            x: s,
            y: u
        } = E(c, i, f), h = i, d = {}, m = 0;
        for (let n = 0; n < a.length; n++) {
            let {
                name: o,
                fn: p
            } = a[n], {
                x: g,
                y: w,
                data: y,
                reset: v
            } = await p({
                x: s,
                y: u,
                initialPlacement: i,
                placement: h,
                strategy: r,
                middlewareData: d,
                rects: c,
                platform: l,
                elements: {
                    reference: t,
                    floating: e
                }
            });
            s = null != g ? g : s, u = null != w ? w : u, d = {
                ...d,
                [o]: {
                    ...d[o],
                    ...y
                }
            }, v && m <= 50 && (m++, "object" == typeof v && (v.placement && (h = v.placement), v.rects && (c = !0 === v.rects ? await l.getElementRects({
                reference: t,
                floating: e,
                strategy: r
            }) : v.rects), {
                x: s,
                y: u
            } = E(c, h, f)), n = -1)
        }
        return {
            x: s,
            y: u,
            placement: h,
            strategy: r,
            middlewareData: d
        }
    };
    async function S(t, e) {
        var n;
        void 0 === e && (e = {});
        let {
            x: i,
            y: r,
            platform: o,
            rects: l,
            elements: a,
            strategy: f
        } = t, {
            boundary: c = "clippingAncestors",
            rootBoundary: u = "viewport",
            elementContext: h = "floating",
            altBoundary: d = !1,
            padding: m = 0
        } = s(e, t), p = L(m), g = a[d ? "floating" === h ? "reference" : "floating" : h], w = A(await o.getClippingRect({
            element: null == (n = await (null == o.isElement ? void 0 : o.isElement(g))) || n ? g : g.contextElement || await (null == o.getDocumentElement ? void 0 : o.getDocumentElement(a.floating)),
            boundary: c,
            rootBoundary: u,
            strategy: f
        })), y = "floating" === h ? {
            x: i,
            y: r,
            width: l.floating.width,
            height: l.floating.height
        } : l.reference, v = await (null == o.getOffsetParent ? void 0 : o.getOffsetParent(a.floating)), x = await (null == o.isElement ? void 0 : o.isElement(v)) && await (null == o.getScale ? void 0 : o.getScale(v)) || {
            x: 1,
            y: 1
        }, b = A(o.convertOffsetParentRelativeRectToViewportRelativeRect ? await o.convertOffsetParentRelativeRectToViewportRelativeRect({
            elements: a,
            rect: y,
            offsetParent: v,
            strategy: f
        }) : y);
        return {
            top: (w.top - b.top + p.top) / x.y,
            bottom: (b.bottom - w.bottom + p.bottom) / x.y,
            left: (w.left - b.left + p.left) / x.x,
            right: (b.right - w.right + p.right) / x.x
        }
    }

    function O(t, e) {
        return {
            top: t.top - e.height,
            right: t.right - e.width,
            bottom: t.bottom - e.height,
            left: t.left - e.width
        }
    }

    function P(t) {
        return e.some(e => t[e] >= 0)
    }

    function D(t) {
        let e = i(...t.map(t => t.left)),
            n = i(...t.map(t => t.top));
        return {
            x: e,
            y: n,
            width: r(...t.map(t => t.right)) - e,
            height: r(...t.map(t => t.bottom)) - n
        }
    }
    let F = new Set(["left", "top"]);
    async function H(t, e) {
        let {
            placement: n,
            platform: i,
            elements: r
        } = t, o = await (null == i.isRTL ? void 0 : i.isRTL(r.floating)), l = u(n), a = h(n), f = "y" === g(n), c = F.has(l) ? -1 : 1, d = o && f ? -1 : 1, m = s(e, t), {
            mainAxis: p,
            crossAxis: w,
            alignmentAxis: y
        } = "number" == typeof m ? {
            mainAxis: m,
            crossAxis: 0,
            alignmentAxis: null
        } : {
            mainAxis: m.mainAxis || 0,
            crossAxis: m.crossAxis || 0,
            alignmentAxis: m.alignmentAxis
        };
        return a && "number" == typeof y && (w = "end" === a ? -1 * y : y), f ? {
            x: w * d,
            y: p * c
        } : {
            x: p * c,
            y: w * d
        }
    }

    function W() {
        return "u" > typeof window
    }

    function k(t) {
        return V(t) ? (t.nodeName || "").toLowerCase() : "#document"
    }

    function B(t) {
        var e;
        return (null == t || null == (e = t.ownerDocument) ? void 0 : e.defaultView) || window
    }

    function M(t) {
        var e;
        return null == (e = (V(t) ? t.ownerDocument : t.document) || window.document) ? void 0 : e.documentElement
    }

    function V(t) {
        return !!W() && (t instanceof Node || t instanceof B(t).Node)
    }

    function _(t) {
        return !!W() && (t instanceof Element || t instanceof B(t).Element)
    }

    function z(t) {
        return !!W() && (t instanceof HTMLElement || t instanceof B(t).HTMLElement)
    }

    function N(t) {
        return !(!W() || "u" < typeof ShadowRoot) && (t instanceof ShadowRoot || t instanceof B(t).ShadowRoot)
    }
    let j = new Set(["inline", "contents"]);

    function I(t) {
        let {
            overflow: e,
            overflowX: n,
            overflowY: i,
            display: r
        } = tt(t);
        return /auto|scroll|overlay|hidden|clip/.test(e + i + n) && !j.has(r)
    }
    let U = new Set(["table", "td", "th"]),
        q = [":popover-open", ":modal"];

    function K(t) {
        return q.some(e => {
            try {
                return t.matches(e)
            } catch (t) {
                return !1
            }
        })
    }
    let X = ["transform", "translate", "scale", "rotate", "perspective"],
        Y = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
        $ = ["paint", "layout", "strict", "content"];

    function G(t) {
        let e = J(),
            n = _(t) ? tt(t) : t;
        return X.some(t => !!n[t] && "none" !== n[t]) || !!n.containerType && "normal" !== n.containerType || !e && !!n.backdropFilter && "none" !== n.backdropFilter || !e && !!n.filter && "none" !== n.filter || Y.some(t => (n.willChange || "").includes(t)) || $.some(t => (n.contain || "").includes(t))
    }

    function J() {
        return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
    }
    let Q = new Set(["html", "body", "#document"]);

    function Z(t) {
        return Q.has(k(t))
    }

    function tt(t) {
        return B(t).getComputedStyle(t)
    }

    function te(t) {
        return _(t) ? {
            scrollLeft: t.scrollLeft,
            scrollTop: t.scrollTop
        } : {
            scrollLeft: t.scrollX,
            scrollTop: t.scrollY
        }
    }

    function tn(t) {
        if ("html" === k(t)) return t;
        let e = t.assignedSlot || t.parentNode || N(t) && t.host || M(t);
        return N(e) ? e.host : e
    }

    function ti(t, e, n) {
        var i;
        void 0 === e && (e = []), void 0 === n && (n = !0);
        let r = function t(e) {
                let n = tn(e);
                return Z(n) ? e.ownerDocument ? e.ownerDocument.body : e.body : z(n) && I(n) ? n : t(n)
            }(t),
            o = r === (null == (i = t.ownerDocument) ? void 0 : i.body),
            l = B(r);
        if (o) {
            let t = tr(l);
            return e.concat(l, l.visualViewport || [], I(r) ? r : [], t && n ? ti(t) : [])
        }
        return e.concat(r, ti(r, [], n))
    }

    function tr(t) {
        return t.parent && Object.getPrototypeOf(t.parent) ? t.frameElement : null
    }

    function to(t) {
        let e = tt(t),
            n = parseFloat(e.width) || 0,
            i = parseFloat(e.height) || 0,
            r = z(t),
            l = r ? t.offsetWidth : n,
            a = r ? t.offsetHeight : i,
            f = o(n) !== l || o(i) !== a;
        return f && (n = l, i = a), {
            width: n,
            height: i,
            $: f
        }
    }

    function tl(t) {
        return _(t) ? t : t.contextElement
    }

    function ta(t) {
        let e = tl(t);
        if (!z(e)) return a(1);
        let n = e.getBoundingClientRect(),
            {
                width: i,
                height: r,
                $: l
            } = to(e),
            f = (l ? o(n.width) : n.width) / i,
            c = (l ? o(n.height) : n.height) / r;
        return f && Number.isFinite(f) || (f = 1), c && Number.isFinite(c) || (c = 1), {
            x: f,
            y: c
        }
    }
    let tf = a(0);

    function tc(t) {
        let e = B(t);
        return J() && e.visualViewport ? {
            x: e.visualViewport.offsetLeft,
            y: e.visualViewport.offsetTop
        } : tf
    }

    function ts(t, e, n, i) {
        var r;
        void 0 === e && (e = !1), void 0 === n && (n = !1);
        let o = t.getBoundingClientRect(),
            l = tl(t),
            f = a(1);
        e && (i ? _(i) && (f = ta(i)) : f = ta(t));
        let c = (void 0 === (r = n) && (r = !1), i && (!r || i === B(l)) && r) ? tc(l) : a(0),
            s = (o.left + c.x) / f.x,
            u = (o.top + c.y) / f.y,
            h = o.width / f.x,
            d = o.height / f.y;
        if (l) {
            let t = B(l),
                e = i && _(i) ? B(i) : i,
                n = t,
                r = tr(n);
            for (; r && i && e !== n;) {
                let t = ta(r),
                    e = r.getBoundingClientRect(),
                    i = tt(r),
                    o = e.left + (r.clientLeft + parseFloat(i.paddingLeft)) * t.x,
                    l = e.top + (r.clientTop + parseFloat(i.paddingTop)) * t.y;
                s *= t.x, u *= t.y, h *= t.x, d *= t.y, s += o, u += l, r = tr(n = B(r))
            }
        }
        return A({
            width: h,
            height: d,
            x: s,
            y: u
        })
    }

    function tu(t, e) {
        let n = te(t).scrollLeft;
        return e ? e.left + n : ts(M(t)).left + n
    }

    function th(t, e) {
        let n = t.getBoundingClientRect();
        return {
            x: n.left + e.scrollLeft - tu(t, n),
            y: n.top + e.scrollTop
        }
    }
    let td = new Set(["absolute", "fixed"]);

    function tm(t, e, n) {
        var i;
        let o;
        if ("viewport" === e) o = function(t, e) {
            let n = B(t),
                i = M(t),
                r = n.visualViewport,
                o = i.clientWidth,
                l = i.clientHeight,
                a = 0,
                f = 0;
            if (r) {
                o = r.width, l = r.height;
                let t = J();
                (!t || t && "fixed" === e) && (a = r.offsetLeft, f = r.offsetTop)
            }
            let c = tu(i);
            if (c <= 0) {
                let t = i.ownerDocument,
                    e = t.body,
                    n = getComputedStyle(e),
                    r = "CSS1Compat" === t.compatMode && parseFloat(n.marginLeft) + parseFloat(n.marginRight) || 0,
                    l = Math.abs(i.clientWidth - e.clientWidth - r);
                l <= 25 && (o -= l)
            } else c <= 25 && (o += c);
            return {
                width: o,
                height: l,
                x: a,
                y: f
            }
        }(t, n);
        else if ("document" === e) {
            let e, n, l, a, f, c, s;
            i = M(t), e = M(i), n = te(i), l = i.ownerDocument.body, a = r(e.scrollWidth, e.clientWidth, l.scrollWidth, l.clientWidth), f = r(e.scrollHeight, e.clientHeight, l.scrollHeight, l.clientHeight), c = -n.scrollLeft + tu(i), s = -n.scrollTop, "rtl" === tt(l).direction && (c += r(e.clientWidth, l.clientWidth) - a), o = {
                width: a,
                height: f,
                x: c,
                y: s
            }
        } else if (_(e)) {
            let t, i, r, l, f, c;
            i = (t = ts(e, !0, "fixed" === n)).top + e.clientTop, r = t.left + e.clientLeft, l = z(e) ? ta(e) : a(1), f = e.clientWidth * l.x, c = e.clientHeight * l.y, o = {
                width: f,
                height: c,
                x: r * l.x,
                y: i * l.y
            }
        } else {
            let n = tc(t);
            o = {
                x: e.x - n.x,
                y: e.y - n.y,
                width: e.width,
                height: e.height
            }
        }
        return A(o)
    }

    function tp(t) {
        return "static" === tt(t).position
    }

    function tg(t, e) {
        if (!z(t) || "fixed" === tt(t).position) return null;
        if (e) return e(t);
        let n = t.offsetParent;
        return M(t) === n && (n = n.ownerDocument.body), n
    }

    function tw(t, e) {
        var n;
        let i = B(t);
        if (K(t)) return i;
        if (!z(t)) {
            let e = tn(t);
            for (; e && !Z(e);) {
                if (_(e) && !tp(e)) return e;
                e = tn(e)
            }
            return i
        }
        let r = tg(t, e);
        for (; r && (n = r, U.has(k(n))) && tp(r);) r = tg(r, e);
        return r && Z(r) && tp(r) && !G(r) ? i : r || function(t) {
            let e = tn(t);
            for (; z(e) && !Z(e);) {
                if (G(e)) return e;
                if (K(e)) break;
                e = tn(e)
            }
            return null
        }(t) || i
    }
    let ty = async function(t) {
        let e = this.getOffsetParent || tw,
            n = this.getDimensions,
            i = await n(t.floating);
        return {
            reference: function(t, e, n) {
                let i = z(e),
                    r = M(e),
                    o = "fixed" === n,
                    l = ts(t, !0, o, e),
                    f = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    c = a(0);
                if (i || !i && !o)
                    if (("body" !== k(e) || I(r)) && (f = te(e)), i) {
                        let t = ts(e, !0, o, e);
                        c.x = t.x + e.clientLeft, c.y = t.y + e.clientTop
                    } else r && (c.x = tu(r));
                o && !i && r && (c.x = tu(r));
                let s = !r || i || o ? a(0) : th(r, f);
                return {
                    x: l.left + f.scrollLeft - c.x - s.x,
                    y: l.top + f.scrollTop - c.y - s.y,
                    width: l.width,
                    height: l.height
                }
            }(t.reference, await e(t.floating), t.strategy),
            floating: {
                x: 0,
                y: 0,
                width: i.width,
                height: i.height
            }
        }
    }, tv = {
        convertOffsetParentRelativeRectToViewportRelativeRect: function(t) {
            let {
                elements: e,
                rect: n,
                offsetParent: i,
                strategy: r
            } = t, o = "fixed" === r, l = M(i), f = !!e && K(e.floating);
            if (i === l || f && o) return n;
            let c = {
                    scrollLeft: 0,
                    scrollTop: 0
                },
                s = a(1),
                u = a(0),
                h = z(i);
            if ((h || !h && !o) && (("body" !== k(i) || I(l)) && (c = te(i)), z(i))) {
                let t = ts(i);
                s = ta(i), u.x = t.x + i.clientLeft, u.y = t.y + i.clientTop
            }
            let d = !l || h || o ? a(0) : th(l, c);
            return {
                width: n.width * s.x,
                height: n.height * s.y,
                x: n.x * s.x - c.scrollLeft * s.x + u.x + d.x,
                y: n.y * s.y - c.scrollTop * s.y + u.y + d.y
            }
        },
        getDocumentElement: M,
        getClippingRect: function(t) {
            let {
                element: e,
                boundary: n,
                rootBoundary: o,
                strategy: l
            } = t, a = [..."clippingAncestors" === n ? K(e) ? [] : function(t, e) {
                let n = e.get(t);
                if (n) return n;
                let i = ti(t, [], !1).filter(t => _(t) && "body" !== k(t)),
                    r = null,
                    o = "fixed" === tt(t).position,
                    l = o ? tn(t) : t;
                for (; _(l) && !Z(l);) {
                    let e = tt(l),
                        n = G(l);
                    n || "fixed" !== e.position || (r = null), (o ? !n && !r : !n && "static" === e.position && !!r && td.has(r.position) || I(l) && !n && function t(e, n) {
                        let i = tn(e);
                        return !(i === n || !_(i) || Z(i)) && ("fixed" === tt(i).position || t(i, n))
                    }(t, l)) ? i = i.filter(t => t !== l) : r = e, l = tn(l)
                }
                return e.set(t, i), i
            }(e, this._c) : [].concat(n), o], f = a[0], c = a.reduce((t, n) => {
                let o = tm(e, n, l);
                return t.top = r(o.top, t.top), t.right = i(o.right, t.right), t.bottom = i(o.bottom, t.bottom), t.left = r(o.left, t.left), t
            }, tm(e, f, l));
            return {
                width: c.right - c.left,
                height: c.bottom - c.top,
                x: c.left,
                y: c.top
            }
        },
        getOffsetParent: tw,
        getElementRects: ty,
        getClientRects: function(t) {
            return Array.from(t.getClientRects())
        },
        getDimensions: function(t) {
            let {
                width: e,
                height: n
            } = to(t);
            return {
                width: e,
                height: n
            }
        },
        getScale: ta,
        isElement: _,
        isRTL: function(t) {
            return "rtl" === tt(t).direction
        }
    };

    function tx(t, e) {
        return t.x === e.x && t.y === e.y && t.width === e.width && t.height === e.height
    }
    t.s(["arrow", 0, t => ({
        name: "arrow",
        options: t,
        async fn(e) {
            let {
                x: n,
                y: o,
                placement: l,
                rects: a,
                platform: f,
                elements: c,
                middlewareData: u
            } = e, {
                element: p,
                padding: w = 0
            } = s(t, e) || {};
            if (null == p) return {};
            let y = L(w),
                v = {
                    x: n,
                    y: o
                },
                x = d(g(l)),
                b = m(x),
                R = await f.getDimensions(p),
                T = "y" === x,
                A = T ? "clientHeight" : "clientWidth",
                E = a.reference[b] + a.reference[x] - v[x] - a.floating[b],
                C = v[x] - a.reference[x],
                S = await (null == f.getOffsetParent ? void 0 : f.getOffsetParent(p)),
                O = S ? S[A] : 0;
            O && await (null == f.isElement ? void 0 : f.isElement(S)) || (O = c.floating[A] || a.floating[b]);
            let P = O / 2 - R[b] / 2 - 1,
                D = i(y[T ? "top" : "left"], P),
                F = i(y[T ? "bottom" : "right"], P),
                H = O - R[b] - F,
                W = O / 2 - R[b] / 2 + (E / 2 - C / 2),
                k = r(D, i(W, H)),
                B = !u.arrow && null != h(l) && W !== k && a.reference[b] / 2 - (W < D ? D : F) - R[b] / 2 < 0,
                M = B ? W < D ? W - D : W - H : 0;
            return {
                [x]: v[x] + M,
                data: {
                    [x]: k,
                    centerOffset: W - k - M,
                    ...B && {
                        alignmentOffset: M
                    }
                },
                reset: B
            }
        }
    }), "autoPlacement", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "autoPlacement",
            options: t,
            async fn(e) {
                var i, r, o, l;
                let {
                    rects: a,
                    middlewareData: f,
                    placement: c,
                    platform: d,
                    elements: m
                } = e, {
                    crossAxis: p = !1,
                    alignment: g,
                    allowedPlacements: v = n,
                    autoAlignment: x = !0,
                    ...b
                } = s(t, e), R = void 0 !== g || v === n ? ((l = g || null) ? [...v.filter(t => h(t) === l), ...v.filter(t => h(t) !== l)] : v.filter(t => u(t) === t)).filter(t => !l || h(t) === l || !!x && y(t) !== t) : v, T = await S(e, b), L = (null == (i = f.autoPlacement) ? void 0 : i.index) || 0, A = R[L];
                if (null == A) return {};
                let E = w(A, a, await (null == d.isRTL ? void 0 : d.isRTL(m.floating)));
                if (c !== A) return {
                    reset: {
                        placement: R[0]
                    }
                };
                let C = [T[u(A)], T[E[0]], T[E[1]]],
                    O = [...(null == (r = f.autoPlacement) ? void 0 : r.overflows) || [], {
                        placement: A,
                        overflows: C
                    }],
                    P = R[L + 1];
                if (P) return {
                    data: {
                        index: L + 1,
                        overflows: O
                    },
                    reset: {
                        placement: P
                    }
                };
                let D = O.map(t => {
                        let e = h(t.placement);
                        return [t.placement, e && p ? t.overflows.slice(0, 2).reduce((t, e) => t + e, 0) : t.overflows[0], t.overflows]
                    }).sort((t, e) => t[1] - e[1]),
                    F = (null == (o = D.filter(t => t[2].slice(0, h(t[0]) ? 2 : 3).every(t => t <= 0))[0]) ? void 0 : o[0]) || D[0][0];
                return F !== c ? {
                    data: {
                        index: L + 1,
                        overflows: O
                    },
                    reset: {
                        placement: F
                    }
                } : {}
            }
        }
    }, "autoUpdate", 0, function(t, e, n, o) {
        let a;
        void 0 === o && (o = {});
        let {
            ancestorScroll: f = !0,
            ancestorResize: c = !0,
            elementResize: s = "function" == typeof ResizeObserver,
            layoutShift: u = "function" == typeof IntersectionObserver,
            animationFrame: h = !1
        } = o, d = tl(t), m = f || c ? [...d ? ti(d) : [], ...ti(e)] : [];
        m.forEach(t => {
            f && t.addEventListener("scroll", n, {
                passive: !0
            }), c && t.addEventListener("resize", n)
        });
        let p = d && u ? function(t, e) {
                let n, o = null,
                    a = M(t);

                function f() {
                    var t;
                    clearTimeout(n), null == (t = o) || t.disconnect(), o = null
                }
                return ! function c(s, u) {
                    void 0 === s && (s = !1), void 0 === u && (u = 1), f();
                    let h = t.getBoundingClientRect(),
                        {
                            left: d,
                            top: m,
                            width: p,
                            height: g
                        } = h;
                    if (s || e(), !p || !g) return;
                    let w = {
                            rootMargin: -l(m) + "px " + -l(a.clientWidth - (d + p)) + "px " + -l(a.clientHeight - (m + g)) + "px " + -l(d) + "px",
                            threshold: r(0, i(1, u)) || 1
                        },
                        y = !0;

                    function v(e) {
                        let i = e[0].intersectionRatio;
                        if (i !== u) {
                            if (!y) return c();
                            i ? c(!1, i) : n = setTimeout(() => {
                                c(!1, 1e-7)
                            }, 1e3)
                        }
                        1 !== i || tx(h, t.getBoundingClientRect()) || c(), y = !1
                    }
                    try {
                        o = new IntersectionObserver(v, {
                            ...w,
                            root: a.ownerDocument
                        })
                    } catch (t) {
                        o = new IntersectionObserver(v, w)
                    }
                    o.observe(t)
                }(!0), f
            }(d, n) : null,
            g = -1,
            w = null;
        s && (w = new ResizeObserver(t => {
            let [i] = t;
            i && i.target === d && w && (w.unobserve(e), cancelAnimationFrame(g), g = requestAnimationFrame(() => {
                var t;
                null == (t = w) || t.observe(e)
            })), n()
        }), d && !h && w.observe(d), w.observe(e));
        let y = h ? ts(t) : null;
        return h && function e() {
            let i = ts(t);
            y && !tx(y, i) && n(), y = i, a = requestAnimationFrame(e)
        }(), n(), () => {
            var t;
            m.forEach(t => {
                f && t.removeEventListener("scroll", n), c && t.removeEventListener("resize", n)
            }), null == p || p(), null == (t = w) || t.disconnect(), w = null, h && cancelAnimationFrame(a)
        }
    }, "computePosition", 0, (t, e, n) => {
        let i = new Map,
            r = {
                platform: tv,
                ...n
            },
            o = {
                ...r.platform,
                _c: i
            };
        return C(t, e, {
            ...r,
            platform: o
        })
    }, "flip", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "flip",
            options: t,
            async fn(e) {
                var n, i, r, o, l;
                let a, f, c, {
                        placement: d,
                        middlewareData: m,
                        rects: p,
                        initialPlacement: L,
                        platform: A,
                        elements: E
                    } = e,
                    {
                        mainAxis: C = !0,
                        crossAxis: O = !0,
                        fallbackPlacements: P,
                        fallbackStrategy: D = "bestFit",
                        fallbackAxisSideDirection: F = "none",
                        flipAlignment: H = !0,
                        ...W
                    } = s(t, e);
                if (null != (n = m.arrow) && n.alignmentOffset) return {};
                let k = u(d),
                    B = g(L),
                    M = u(L) === L,
                    V = await (null == A.isRTL ? void 0 : A.isRTL(E.floating)),
                    _ = P || (M || !H ? [T(L)] : (a = T(L), [y(L), a, y(a)])),
                    z = "none" !== F;
                !P && z && _.push(...(f = h(L), c = function(t, e, n) {
                    switch (t) {
                        case "top":
                        case "bottom":
                            if (n) return e ? x : v;
                            return e ? v : x;
                        case "left":
                        case "right":
                            return e ? b : R;
                        default:
                            return []
                    }
                }(u(L), "start" === F, V), f && (c = c.map(t => t + "-" + f), H && (c = c.concat(c.map(y)))), c));
                let N = [L, ..._],
                    j = await S(e, W),
                    I = [],
                    U = (null == (i = m.flip) ? void 0 : i.overflows) || [];
                if (C && I.push(j[k]), O) {
                    let t = w(d, p, V);
                    I.push(j[t[0]], j[t[1]])
                }
                if (U = [...U, {
                        placement: d,
                        overflows: I
                    }], !I.every(t => t <= 0)) {
                    let t = ((null == (r = m.flip) ? void 0 : r.index) || 0) + 1,
                        e = N[t];
                    if (e && ("alignment" !== O || B === g(e) || U.every(t => g(t.placement) !== B || t.overflows[0] > 0))) return {
                        data: {
                            index: t,
                            overflows: U
                        },
                        reset: {
                            placement: e
                        }
                    };
                    let n = null == (o = U.filter(t => t.overflows[0] <= 0).sort((t, e) => t.overflows[1] - e.overflows[1])[0]) ? void 0 : o.placement;
                    if (!n) switch (D) {
                        case "bestFit": {
                            let t = null == (l = U.filter(t => {
                                if (z) {
                                    let e = g(t.placement);
                                    return e === B || "y" === e
                                }
                                return !0
                            }).map(t => [t.placement, t.overflows.filter(t => t > 0).reduce((t, e) => t + e, 0)]).sort((t, e) => t[1] - e[1])[0]) ? void 0 : l[0];
                            t && (n = t);
                            break
                        }
                        case "initialPlacement":
                            n = L
                    }
                    if (d !== n) return {
                        reset: {
                            placement: n
                        }
                    }
                }
                return {}
            }
        }
    }, "hide", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "hide",
            options: t,
            async fn(e) {
                let {
                    rects: n
                } = e, {
                    strategy: i = "referenceHidden",
                    ...r
                } = s(t, e);
                switch (i) {
                    case "referenceHidden": {
                        let t = O(await S(e, {
                            ...r,
                            elementContext: "reference"
                        }), n.reference);
                        return {
                            data: {
                                referenceHiddenOffsets: t,
                                referenceHidden: P(t)
                            }
                        }
                    }
                    case "escaped": {
                        let t = O(await S(e, {
                            ...r,
                            altBoundary: !0
                        }), n.floating);
                        return {
                            data: {
                                escapedOffsets: t,
                                escaped: P(t)
                            }
                        }
                    }
                    default:
                        return {}
                }
            }
        }
    }, "inline", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "inline",
            options: t,
            async fn(e) {
                let {
                    placement: n,
                    elements: o,
                    rects: l,
                    platform: a,
                    strategy: f
                } = e, {
                    padding: c = 2,
                    x: h,
                    y: d
                } = s(t, e), m = Array.from(await (null == a.getClientRects ? void 0 : a.getClientRects(o.reference)) || []), p = function(t) {
                    let e = t.slice().sort((t, e) => t.y - e.y),
                        n = [],
                        i = null;
                    for (let t = 0; t < e.length; t++) {
                        let r = e[t];
                        !i || r.y - i.y > i.height / 2 ? n.push([r]) : n[n.length - 1].push(r), i = r
                    }
                    return n.map(t => A(D(t)))
                }(m), w = A(D(m)), y = L(c), v = await a.getElementRects({
                    reference: {
                        getBoundingClientRect: function() {
                            if (2 === p.length && p[0].left > p[1].right && null != h && null != d) return p.find(t => h > t.left - y.left && h < t.right + y.right && d > t.top - y.top && d < t.bottom + y.bottom) || w;
                            if (p.length >= 2) {
                                if ("y" === g(n)) {
                                    let t = p[0],
                                        e = p[p.length - 1],
                                        i = "top" === u(n),
                                        r = t.top,
                                        o = e.bottom,
                                        l = i ? t.left : e.left,
                                        a = i ? t.right : e.right;
                                    return {
                                        top: r,
                                        bottom: o,
                                        left: l,
                                        right: a,
                                        width: a - l,
                                        height: o - r,
                                        x: l,
                                        y: r
                                    }
                                }
                                let t = "left" === u(n),
                                    e = r(...p.map(t => t.right)),
                                    o = i(...p.map(t => t.left)),
                                    l = p.filter(n => t ? n.left === o : n.right === e),
                                    a = l[0].top,
                                    f = l[l.length - 1].bottom;
                                return {
                                    top: a,
                                    bottom: f,
                                    left: o,
                                    right: e,
                                    width: e - o,
                                    height: f - a,
                                    x: o,
                                    y: a
                                }
                            }
                            return w
                        }
                    },
                    floating: o.floating,
                    strategy: f
                });
                return l.reference.x !== v.reference.x || l.reference.y !== v.reference.y || l.reference.width !== v.reference.width || l.reference.height !== v.reference.height ? {
                    reset: {
                        rects: v
                    }
                } : {}
            }
        }
    }, "limitShift", 0, function(t) {
        return void 0 === t && (t = {}), {
            options: t,
            fn(e) {
                let {
                    x: n,
                    y: i,
                    placement: r,
                    rects: o,
                    middlewareData: l
                } = e, {
                    offset: a = 0,
                    mainAxis: f = !0,
                    crossAxis: c = !0
                } = s(t, e), h = {
                    x: n,
                    y: i
                }, m = g(r), p = d(m), w = h[p], y = h[m], v = s(a, e), x = "number" == typeof v ? {
                    mainAxis: v,
                    crossAxis: 0
                } : {
                    mainAxis: 0,
                    crossAxis: 0,
                    ...v
                };
                if (f) {
                    let t = "y" === p ? "height" : "width",
                        e = o.reference[p] - o.floating[t] + x.mainAxis,
                        n = o.reference[p] + o.reference[t] - x.mainAxis;
                    w < e ? w = e : w > n && (w = n)
                }
                if (c) {
                    var b, R;
                    let t = "y" === p ? "width" : "height",
                        e = F.has(u(r)),
                        n = o.reference[m] - o.floating[t] + (e && (null == (b = l.offset) ? void 0 : b[m]) || 0) + (e ? 0 : x.crossAxis),
                        i = o.reference[m] + o.reference[t] + (e ? 0 : (null == (R = l.offset) ? void 0 : R[m]) || 0) - (e ? x.crossAxis : 0);
                    y < n ? y = n : y > i && (y = i)
                }
                return {
                    [p]: w,
                    [m]: y
                }
            }
        }
    }, "offset", 0, function(t) {
        return void 0 === t && (t = 0), {
            name: "offset",
            options: t,
            async fn(e) {
                var n, i;
                let {
                    x: r,
                    y: o,
                    placement: l,
                    middlewareData: a
                } = e, f = await H(e, t);
                return l === (null == (n = a.offset) ? void 0 : n.placement) && null != (i = a.arrow) && i.alignmentOffset ? {} : {
                    x: r + f.x,
                    y: o + f.y,
                    data: {
                        ...f,
                        placement: l
                    }
                }
            }
        }
    }, "shift", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "shift",
            options: t,
            async fn(e) {
                let {
                    x: n,
                    y: o,
                    placement: l
                } = e, {
                    mainAxis: a = !0,
                    crossAxis: f = !1,
                    limiter: c = {
                        fn: t => {
                            let {
                                x: e,
                                y: n
                            } = t;
                            return {
                                x: e,
                                y: n
                            }
                        }
                    },
                    ...h
                } = s(t, e), m = {
                    x: n,
                    y: o
                }, p = await S(e, h), w = g(u(l)), y = d(w), v = m[y], x = m[w];
                if (a) {
                    let t = "y" === y ? "top" : "left",
                        e = "y" === y ? "bottom" : "right",
                        n = v + p[t],
                        o = v - p[e];
                    v = r(n, i(v, o))
                }
                if (f) {
                    let t = "y" === w ? "top" : "left",
                        e = "y" === w ? "bottom" : "right",
                        n = x + p[t],
                        o = x - p[e];
                    x = r(n, i(x, o))
                }
                let b = c.fn({
                    ...e,
                    [y]: v,
                    [w]: x
                });
                return {
                    ...b,
                    data: {
                        x: b.x - n,
                        y: b.y - o,
                        enabled: {
                            [y]: a,
                            [w]: f
                        }
                    }
                }
            }
        }
    }, "size", 0, function(t) {
        return void 0 === t && (t = {}), {
            name: "size",
            options: t,
            async fn(e) {
                var n, o;
                let l, a, {
                        placement: f,
                        rects: c,
                        platform: d,
                        elements: m
                    } = e,
                    {
                        apply: p = () => {},
                        ...w
                    } = s(t, e),
                    y = await S(e, w),
                    v = u(f),
                    x = h(f),
                    b = "y" === g(f),
                    {
                        width: R,
                        height: T
                    } = c.floating;
                "top" === v || "bottom" === v ? (l = v, a = x === (await (null == d.isRTL ? void 0 : d.isRTL(m.floating)) ? "start" : "end") ? "left" : "right") : (a = v, l = "end" === x ? "top" : "bottom");
                let L = T - y.top - y.bottom,
                    A = R - y.left - y.right,
                    E = i(T - y[l], L),
                    C = i(R - y[a], A),
                    O = !e.middlewareData.shift,
                    P = E,
                    D = C;
                if (null != (n = e.middlewareData.shift) && n.enabled.x && (D = A), null != (o = e.middlewareData.shift) && o.enabled.y && (P = L), O && !x) {
                    let t = r(y.left, 0),
                        e = r(y.right, 0),
                        n = r(y.top, 0),
                        i = r(y.bottom, 0);
                    b ? D = R - 2 * (0 !== t || 0 !== e ? t + e : r(y.left, y.right)) : P = T - 2 * (0 !== n || 0 !== i ? n + i : r(y.top, y.bottom))
                }
                await p({
                    ...e,
                    availableWidth: D,
                    availableHeight: P
                });
                let F = await d.getDimensions(m.floating);
                return R !== F.width || T !== F.height ? {
                    reset: {
                        rects: !0
                    }
                } : {}
            }
        }
    }], 422957)
}, 178896, t => {
    "use strict";
    t.s(["composeEventHandlers", 0, function(t, e) {
        let {
            checkForDefaultPrevented: n = !0
        } = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
        return function(i) {
            if (t?.(i), !1 === n || !i.defaultPrevented) return e?.(i)
        }
    }])
}]);

//# debugId=9188ac45-4d51-ef22-99ba-d599f299301e
//# sourceMappingURL=https://internal-assets.rbxcdn.com/_next/static/chunks/0tqd~9h-js47i.js.map