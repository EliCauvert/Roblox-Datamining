! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "75c8ea021d88a585e600315aa1a4ebc451b3176b"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "72380f84-0a87-4027-8ded-217909afabad", e._sentryDebugIdIdentifier = "sentry-dbid-72380f84-0a87-4027-8ded-217909afabad")
    } catch (e) {}
}(),
function() {
    var e = {
            844: function(e, t, n) {
                "use strict";

                function r(e) {
                    return e && "u" > typeof Symbol && e.constructor === Symbol ? "symbol" : typeof e
                }
                n.r(t), n.d(t, {
                    _: function() {
                        return r
                    }
                })
            },
            818: function(e, t, n) {
                var r = n(844);
                ! function() {
                    "use strict";
                    if (("u" < typeof window ? "undefined" : r._(window)) === "object") {
                        if ("IntersectionObserver" in window && "IntersectionObserverEntry" in window && "intersectionRatio" in window.IntersectionObserverEntry.prototype) {
                            "isIntersecting" in window.IntersectionObserverEntry.prototype || Object.defineProperty(window.IntersectionObserverEntry.prototype, "isIntersecting", {
                                get: function() {
                                    return this.intersectionRatio > 0
                                }
                            });
                            return
                        }
                        var e = function(e) {
                                for (var t = e, n = o(t); n;) n = o(t = n.ownerDocument);
                                return t
                            }(window.document),
                            t = [],
                            n = null,
                            i = null;
                        s.prototype.THROTTLE_TIMEOUT = 100, s.prototype.POLL_INTERVAL = null, s.prototype.USE_MUTATION_OBSERVER = !0, s._setupCrossOriginUpdater = function() {
                            return n || (n = function(e, n) {
                                i = e && n ? p(e, n) : d(), t.forEach(function(e) {
                                    e._checkForIntersections()
                                })
                            }), n
                        }, s._resetCrossOriginUpdater = function() {
                            n = null, i = null
                        }, s.prototype.observe = function(e) {
                            if (!this._observationTargets.some(function(t) {
                                    return t.element == e
                                })) {
                                if (!(e && 1 == e.nodeType)) throw Error("target must be an Element");
                                this._registerInstance(), this._observationTargets.push({
                                    element: e,
                                    entry: null
                                }), this._monitorIntersections(e.ownerDocument), this._checkForIntersections()
                            }
                        }, s.prototype.unobserve = function(e) {
                            this._observationTargets = this._observationTargets.filter(function(t) {
                                return t.element != e
                            }), this._unmonitorIntersections(e.ownerDocument), 0 == this._observationTargets.length && this._unregisterInstance()
                        }, s.prototype.disconnect = function() {
                            this._observationTargets = [], this._unmonitorAllIntersections(), this._unregisterInstance()
                        }, s.prototype.takeRecords = function() {
                            var e = this._queuedEntries.slice();
                            return this._queuedEntries = [], e
                        }, s.prototype._initThresholds = function(e) {
                            var t = e || [0];
                            return Array.isArray(t) || (t = [t]), t.sort().filter(function(e, t, n) {
                                if ("number" != typeof e || isNaN(e) || e < 0 || e > 1) throw Error("threshold must be a number between 0 and 1 inclusively");
                                return e !== n[t - 1]
                            })
                        }, s.prototype._parseRootMargin = function(e) {
                            var t = (e || "0px").split(/\s+/).map(function(e) {
                                var t = /^(-?\d*\.?\d+)(px|%)$/.exec(e);
                                if (!t) throw Error("rootMargin must be specified in pixels or percent");
                                return {
                                    value: parseFloat(t[1]),
                                    unit: t[2]
                                }
                            });
                            return t[1] = t[1] || t[0], t[2] = t[2] || t[0], t[3] = t[3] || t[1], t
                        }, s.prototype._monitorIntersections = function(t) {
                            var n = t.defaultView;
                            if (n && -1 == this._monitoringDocuments.indexOf(t)) {
                                var r = this._checkForIntersections,
                                    i = null,
                                    a = null;
                                if (this.POLL_INTERVAL ? i = n.setInterval(r, this.POLL_INTERVAL) : (l(n, "resize", r, !0), l(t, "scroll", r, !0), this.USE_MUTATION_OBSERVER && "MutationObserver" in n && (a = new n.MutationObserver(r)).observe(t, {
                                        attributes: !0,
                                        childList: !0,
                                        characterData: !0,
                                        subtree: !0
                                    })), this._monitoringDocuments.push(t), this._monitoringUnsubscribes.push(function() {
                                        var e = t.defaultView;
                                        e && (i && e.clearInterval(i), c(e, "resize", r, !0)), c(t, "scroll", r, !0), a && a.disconnect()
                                    }), t != (this.root && (this.root.ownerDocument || this.root) || e)) {
                                    var s = o(t);
                                    s && this._monitorIntersections(s.ownerDocument)
                                }
                            }
                        }, s.prototype._unmonitorIntersections = function(t) {
                            var n = this._monitoringDocuments.indexOf(t);
                            if (-1 != n) {
                                var r = this.root && (this.root.ownerDocument || this.root) || e;
                                if (!this._observationTargets.some(function(e) {
                                        var n = e.element.ownerDocument;
                                        if (n == t) return !0;
                                        for (; n && n != r;) {
                                            var i = o(n);
                                            if ((n = i && i.ownerDocument) == t) return !0
                                        }
                                        return !1
                                    })) {
                                    var i = this._monitoringUnsubscribes[n];
                                    if (this._monitoringDocuments.splice(n, 1), this._monitoringUnsubscribes.splice(n, 1), i(), t != r) {
                                        var a = o(t);
                                        a && this._unmonitorIntersections(a.ownerDocument)
                                    }
                                }
                            }
                        }, s.prototype._unmonitorAllIntersections = function() {
                            var e = this._monitoringUnsubscribes.slice(0);
                            this._monitoringDocuments.length = 0, this._monitoringUnsubscribes.length = 0;
                            for (var t = 0; t < e.length; t++) e[t]()
                        }, s.prototype._checkForIntersections = function() {
                            if (this.root || !n || i) {
                                var e = this._rootIsInDom(),
                                    t = e ? this._getRootRect() : d();
                                this._observationTargets.forEach(function(r) {
                                    var i = r.element,
                                        o = u(i),
                                        s = this._rootContainsTarget(i),
                                        l = r.entry,
                                        c = e && s && this._computeTargetAndRootIntersection(i, o, t),
                                        f = null;
                                    this._rootContainsTarget(i) ? (!n || this.root) && (f = t) : f = d();
                                    var p = r.entry = new a({
                                        time: window.performance && performance.now && performance.now(),
                                        target: i,
                                        boundingClientRect: o,
                                        rootBounds: f,
                                        intersectionRect: c
                                    });
                                    l ? e && s ? this._hasCrossedThreshold(l, p) && this._queuedEntries.push(p) : l && l.isIntersecting && this._queuedEntries.push(p) : this._queuedEntries.push(p)
                                }, this), this._queuedEntries.length && this._callback(this.takeRecords(), this)
                            }
                        }, s.prototype._computeTargetAndRootIntersection = function(t, r, o) {
                            if ("none" != window.getComputedStyle(t).display) {
                                for (var a = r, s = m(t), l = !1; !l && s;) {
                                    var c = null,
                                        d = 1 == s.nodeType ? window.getComputedStyle(s) : {};
                                    if ("none" == d.display) return null;
                                    if (s == this.root || 9 == s.nodeType)
                                        if (l = !0, s == this.root || s == e) n && !this.root ? i && (0 != i.width || 0 != i.height) ? c = i : (s = null, c = null, a = null) : c = o;
                                        else {
                                            var f = m(s),
                                                h = f && u(f),
                                                v = f && this._computeTargetAndRootIntersection(f, h, o);
                                            h && v ? (s = f, c = p(h, v)) : (s = null, a = null)
                                        }
                                    else {
                                        var g = s.ownerDocument;
                                        s != g.body && s != g.documentElement && "visible" != d.overflow && (c = u(s))
                                    }
                                    if (c && (a = function(e, t) {
                                            var n = Math.max(e.top, t.top),
                                                r = Math.min(e.bottom, t.bottom),
                                                i = Math.max(e.left, t.left),
                                                o = Math.min(e.right, t.right),
                                                a = o - i,
                                                s = r - n;
                                            return a >= 0 && s >= 0 && {
                                                top: n,
                                                bottom: r,
                                                left: i,
                                                right: o,
                                                width: a,
                                                height: s
                                            } || null
                                        }(c, a)), !a) break;
                                    s = s && m(s)
                                }
                                return a
                            }
                        }, s.prototype._getRootRect = function() {
                            var t;
                            if (this.root && !v(this.root)) t = u(this.root);
                            else {
                                var n = v(this.root) ? this.root : e,
                                    r = n.documentElement,
                                    i = n.body;
                                t = {
                                    top: 0,
                                    left: 0,
                                    right: r.clientWidth || i.clientWidth,
                                    width: r.clientWidth || i.clientWidth,
                                    bottom: r.clientHeight || i.clientHeight,
                                    height: r.clientHeight || i.clientHeight
                                }
                            }
                            return this._expandRectByRootMargin(t)
                        }, s.prototype._expandRectByRootMargin = function(e) {
                            var t = this._rootMarginValues.map(function(t, n) {
                                    return "px" == t.unit ? t.value : t.value * (n % 2 ? e.width : e.height) / 100
                                }),
                                n = {
                                    top: e.top - t[0],
                                    right: e.right + t[1],
                                    bottom: e.bottom + t[2],
                                    left: e.left - t[3]
                                };
                            return n.width = n.right - n.left, n.height = n.bottom - n.top, n
                        }, s.prototype._hasCrossedThreshold = function(e, t) {
                            var n = e && e.isIntersecting ? e.intersectionRatio || 0 : -1,
                                r = t.isIntersecting ? t.intersectionRatio || 0 : -1;
                            if (n !== r)
                                for (var i = 0; i < this.thresholds.length; i++) {
                                    var o = this.thresholds[i];
                                    if (o == n || o == r || o < n != o < r) return !0
                                }
                        }, s.prototype._rootIsInDom = function() {
                            return !this.root || h(e, this.root)
                        }, s.prototype._rootContainsTarget = function(t) {
                            var n = this.root && (this.root.ownerDocument || this.root) || e;
                            return h(n, t) && (!this.root || n == t.ownerDocument)
                        }, s.prototype._registerInstance = function() {
                            0 > t.indexOf(this) && t.push(this)
                        }, s.prototype._unregisterInstance = function() {
                            var e = t.indexOf(this); - 1 != e && t.splice(e, 1)
                        }, window.IntersectionObserver = s, window.IntersectionObserverEntry = a
                    }

                    function o(e) {
                        try {
                            return e.defaultView && e.defaultView.frameElement || null
                        } catch (e) {
                            return null
                        }
                    }

                    function a(e) {
                        this.time = e.time, this.target = e.target, this.rootBounds = f(e.rootBounds), this.boundingClientRect = f(e.boundingClientRect), this.intersectionRect = f(e.intersectionRect || d()), this.isIntersecting = !!e.intersectionRect;
                        var t = this.boundingClientRect,
                            n = t.width * t.height,
                            r = this.intersectionRect,
                            i = r.width * r.height;
                        n ? this.intersectionRatio = Number((i / n).toFixed(4)) : this.intersectionRatio = +!!this.isIntersecting
                    }

                    function s(e, t) {
                        var n, r, i, o = t || {};
                        if ("function" != typeof e) throw Error("callback must be a function");
                        if (o.root && 1 != o.root.nodeType && 9 != o.root.nodeType) throw Error("root must be a Document or Element");
                        this._checkForIntersections = (n = this._checkForIntersections.bind(this), r = this.THROTTLE_TIMEOUT, i = null, function() {
                            i || (i = setTimeout(function() {
                                n(), i = null
                            }, r))
                        }), this._callback = e, this._observationTargets = [], this._queuedEntries = [], this._rootMarginValues = this._parseRootMargin(o.rootMargin), this.thresholds = this._initThresholds(o.threshold), this.root = o.root || null, this.rootMargin = this._rootMarginValues.map(function(e) {
                            return e.value + e.unit
                        }).join(" "), this._monitoringDocuments = [], this._monitoringUnsubscribes = []
                    }

                    function l(e, t, n, r) {
                        "function" == typeof e.addEventListener ? e.addEventListener(t, n, r || !1) : "function" == typeof e.attachEvent && e.attachEvent("on" + t, n)
                    }

                    function c(e, t, n, r) {
                        "function" == typeof e.removeEventListener ? e.removeEventListener(t, n, r || !1) : "function" == typeof e.detachEvent && e.detachEvent("on" + t, n)
                    }

                    function u(e) {
                        var t;
                        try {
                            t = e.getBoundingClientRect()
                        } catch (e) {}
                        return t ? (t.width && t.height || (t = {
                            top: t.top,
                            right: t.right,
                            bottom: t.bottom,
                            left: t.left,
                            width: t.right - t.left,
                            height: t.bottom - t.top
                        }), t) : d()
                    }

                    function d() {
                        return {
                            top: 0,
                            bottom: 0,
                            left: 0,
                            right: 0,
                            width: 0,
                            height: 0
                        }
                    }

                    function f(e) {
                        return !e || "x" in e ? e : {
                            top: e.top,
                            y: e.top,
                            bottom: e.bottom,
                            left: e.left,
                            x: e.left,
                            right: e.right,
                            width: e.width,
                            height: e.height
                        }
                    }

                    function p(e, t) {
                        var n = t.top - e.top,
                            r = t.left - e.left;
                        return {
                            top: n,
                            left: r,
                            height: t.height,
                            width: t.width,
                            bottom: n + t.height,
                            right: r + t.width
                        }
                    }

                    function h(e, t) {
                        for (var n = t; n;) {
                            if (n == e) return !0;
                            n = m(n)
                        }
                        return !1
                    }

                    function m(t) {
                        var n = t.parentNode;
                        return 9 == t.nodeType && t != e ? o(t) : (n && n.assignedSlot && (n = n.assignedSlot.parentNode), n && 11 == n.nodeType && n.host) ? n.host : n
                    }

                    function v(e) {
                        return e && 9 === e.nodeType
                    }
                }()
            },
            977: function(e, t, n) {
                var r = n(844),
                    i = 0 / 0,
                    o = /^\s+|\s+$/g,
                    a = /^[-+]0x[0-9a-f]+$/i,
                    s = /^0b[01]+$/i,
                    l = /^0o[0-7]+$/i,
                    c = parseInt,
                    u = (void 0 === n.g ? "undefined" : r._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                    d = ("u" < typeof self ? "undefined" : r._(self)) == "object" && self && self.Object === Object && self,
                    f = u || d || Function("return this")(),
                    p = Object.prototype.toString,
                    h = Math.max,
                    m = Math.min,
                    v = function() {
                        return f.Date.now()
                    };

                function g(e) {
                    var t = void 0 === e ? "undefined" : r._(e);
                    return !!e && ("object" == t || "function" == t)
                }

                function b(e) {
                    if ("number" == typeof e) return e;
                    if ((void 0 === (t = e) ? "undefined" : r._(t)) == "symbol" || t && (void 0 === t ? "undefined" : r._(t)) == "object" && "[object Symbol]" == p.call(t)) return i;
                    if (g(e)) {
                        var t, n = "function" == typeof e.valueOf ? e.valueOf() : e;
                        e = g(n) ? n + "" : n
                    }
                    if ("string" != typeof e) return 0 === e ? e : +e;
                    e = e.replace(o, "");
                    var u = s.test(e);
                    return u || l.test(e) ? c(e.slice(2), u ? 2 : 8) : a.test(e) ? i : +e
                }
                e.exports = function(e, t, n) {
                    var r, i, o, a, s, l, c = 0,
                        u = !1,
                        d = !1,
                        f = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function p(t) {
                        var n = r,
                            o = i;
                        return r = i = void 0, c = t, a = e.apply(o, n)
                    }

                    function y(e) {
                        var n = e - l,
                            r = e - c;
                        return void 0 === l || n >= t || n < 0 || d && r >= o
                    }

                    function w() {
                        var e, n, r, i = v();
                        if (y(i)) return x(i);
                        s = setTimeout(w, (e = i - l, n = i - c, r = t - e, d ? m(r, o - n) : r))
                    }

                    function x(e) {
                        return (s = void 0, f && r) ? p(e) : (r = i = void 0, a)
                    }

                    function I() {
                        var e, n = v(),
                            o = y(n);
                        if (r = arguments, i = this, l = n, o) {
                            if (void 0 === s) return c = e = l, s = setTimeout(w, t), u ? p(e) : a;
                            if (d) return s = setTimeout(w, t), p(l)
                        }
                        return void 0 === s && (s = setTimeout(w, t)), a
                    }
                    return t = b(t) || 0, g(n) && (u = !!n.leading, o = (d = "maxWait" in n) ? h(b(n.maxWait) || 0, t) : o, f = "trailing" in n ? !!n.trailing : f), I.cancel = function() {
                        void 0 !== s && clearTimeout(s), c = 0, r = l = i = s = void 0
                    }, I.flush = function() {
                        return void 0 === s ? a : x(v())
                    }, I
                }
            }
        },
        t = {};

    function n(r) {
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var o = t[r] = {
            exports: {}
        };
        return e[r](o, o.exports, n), o.exports
    }
    n.m = e, n.n = function(e) {
            var t = e && e.__esModule ? function() {
                return e.default
            } : function() {
                return e
            };
            return n.d(t, {
                a: t
            }), t
        }, n.d = function(e, t) {
            for (var r in t) n.o(t, r) && !n.o(e, r) && Object.defineProperty(e, r, {
                enumerable: !0,
                get: t[r]
            })
        }, n.g = function() {
            if ("object" == typeof globalThis) return globalThis;
            try {
                return this || Function("return this")()
            } catch (e) {
                if ("object" == typeof window) return window
            }
        }(), n.o = function(e, t) {
            return Object.prototype.hasOwnProperty.call(e, t)
        }, n.r = function(e) {
            "u" > typeof Symbol && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
                value: "Module"
            }), Object.defineProperty(e, "__esModule", {
                value: !0
            })
        }, n.nc = void 0, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A, T, _, k, L, M, D, F = window.ReactJSX,
                z = window.Roblox["core-scripts"].util.ready,
                U = n.n(z),
                W = window.Roblox["core-scripts"].react,
                B = window.TanstackQuery;

            function V(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }
            var G = n(844),
                H = window.React,
                X = n.n(H),
                q = n(977),
                Y = n.n(q);
            n(818);
            var $ = function(e, t) {
                    if (0 === e.length || 0 === t) return [e];
                    for (var n = [], r = 0; r < e.length; r += t) n.push(e.slice(r, r + t));
                    return n
                },
                K = function(e, t, n) {
                    var r = [];
                    return t.forEach(function(t) {
                        if (null == t ? void 0 : t.isIntersecting) {
                            var i = e.findIndex(function(e) {
                                return e === t.target
                            });
                            i >= 0 && (r.push(i), n.unobserve(t.target))
                        }
                    }), r.sort(function(e, t) {
                        return e - t
                    })
                },
                Z = function(e, t, n) {
                    var r = (0, H.useRef)(new Set),
                        i = (0, H.useRef)(new Set),
                        o = (0, H.useRef)(null),
                        a = (0, H.useCallback)(function() {
                            $(Array.from(i.current).filter(function(e) {
                                return !r.current.has(e)
                            }), 25).filter(function(e) {
                                return e.length > 0
                            }).forEach(function(e) {
                                n(e), e.forEach(function(e) {
                                    return r.current.add(e)
                                })
                            }), i.current.clear()
                        }, [n]),
                        s = (0, H.useMemo)(function() {
                            return Y()(function() {
                                return a()
                            }, 200)
                        }, [a]);
                    (0, H.useEffect)(function() {
                        var t, n, r = Array.from(null != (t = null == e || null == (n = e.current) ? void 0 : n.children) ? t : []).filter(function(e) {
                            return V(e, HTMLElement)
                        });
                        return o.current && (o.current(), o.current = null), o.current = function(e, t) {
                                var n = e.elements,
                                    r = e.threshold;
                                try {
                                    var i = new window.IntersectionObserver(t, {
                                        threshold: r
                                    });
                                    return n.forEach(function(e) {
                                            i.observe(e)
                                        }),
                                        function() {
                                            return i.disconnect()
                                        }
                                } catch (e) {}
                                return function() {}
                            }({
                                elements: r,
                                threshold: .5
                            }, function(e, t) {
                                s.cancel(), K(r, e, t).forEach(function(e) {
                                    return i.current.add(e)
                                }), s()
                            }),
                            function() {
                                s.cancel(), o.current && (o.current(), o.current = null)
                            }
                    }, [e, t, s, i])
                };
            (t = C || (C = {})).ItemImpressions = "itemImpressions", t.ItemAction = "itemAction", (r = S || (S = {})).Games = "Games", r.Home = "Home", r.SearchLanding = "SearchLanding", r.Spotlight = "Spotlight", r.UserProfile = "UserProfile", r.GameDetail = "GameDetail", r.SongList = "SongList", r.SearchPage = "SearchPage", r.PreAuthLanding = "PreAuthLanding", (i = P || (P = {})).HomePageSessionInfo = "homePageSessionInfo", i.DiscoverPageSessionInfo = "discoverPageSessionInfo", i.GameSearchSessionInfo = "gameSearchSessionInfo", i.SpotlightPageSessionInfo = "spotlightPageSessionInfo", i.PreAuthLandingPageSessionInfo = "preAuthLandingPageSessionInfo", (o = R || (R = {})).ContentType = "contentType", o.Context = "context", o.CollectionId = "collectionId", o.CollectionPosition = "collectionPosition", o.CollectionComponentType = "collectionComponentType", o.InteractionUuid = "interactionUuid", (a = N || (N = {})).User = "User", a.Game = "Game", a.Song = "Song", a.Look = "Look", a.Description = "Description", (s = j || (j = {})).Online = "online", s.InGame = "inGame", s.InStudio = "inStudio", s.Offline = "offline", (l = O || (O = {})).Friend = "friend", l.NotFriend = "notFriend", (c = A || (A = {})).ItemIds = "itemIds", c.ItemPositions = "itemPositions", c.RowNumbers = "rowNumbers", c.FeedRowNumbers = "feedRowNumbers", c.PositionsInRow = "positionsInRow", c.PositionsInTopic = "positionsInTopic", c.TotalNumberOfItems = "totalNumberOfItems", (u = T || (T = {})).Presences = "presences", u.PresenceUniverseIds = "presenceUniverseIds", u.FriendStatuses = "friendStatuses", u.SourceCarousel = "sourceCarousel", (d = _ || (_ = {})).ItemId = "itemId", d.ItemPosition = "itemPosition", d.ItemComponentType = "itemComponentType", d.RowNumber = "rowNumber", d.FeedRowNumber = "feedRowNumber", d.PositionInRow = "positionInRow", d.PositionInTopic = "positionInTopic", d.TotalNumberOfItems = "totalNumberOfItems", d.ActionType = "actionType", (f = k || (k = {})).Presence = "presence", f.PresenceUniverseId = "presenceUniverseId", f.FriendStatus = "friendStatus", f.SourceCarousel = "sourceCarousel";
            var J = function(e) {
                return Object.keys(e).reduce(function(t, n) {
                    var r, i = (r = e[n], Array.isArray(r) && 1 ? r.join(",") : (void 0 === r ? "undefined" : (0, G._)(r)) === "object" && r ? JSON.stringify(r) : "number" == typeof r || "string" == typeof r ? r : "boolean" == typeof r ? +!!r : void 0);
                    return void 0 !== i && (t[n] = i), t
                }, {})
            };

            function Q(e, t, n, r, i, o, a) {
                try {
                    var s = e[o](a),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function ee(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var o = e.apply(t, n);

                        function a(e) {
                            Q(o, r, i, a, s, "next", e)
                        }

                        function s(e) {
                            Q(o, r, i, a, s, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function et(e) {
                if (Array.isArray(e)) return e
            }

            function en() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function er(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function ei(e, t) {
                if (e) {
                    if ("string" == typeof e) return er(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return er(e, t)
                }
            }

            function eo(e, t) {
                return et(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var o = [],
                            a = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(a = (n = i.next()).done) && (o.push(n.value), !t || o.length !== t); a = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                a || null == i.return || i.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return o
                    }
                }(e, t) || ei(e, t) || en()
            }

            function ea(e, t) {
                var n, r, i, o = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    s = Object.defineProperty;
                return s(a, "next", {
                    value: l(0)
                }), s(a, "throw", {
                    value: l(1)
                }), s(a, "return", {
                    value: l(2)
                }), "function" == typeof Symbol && s(a, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), a;

                function l(s) {
                    return function(l) {
                        var c = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, c[0] && (o = 0)), o;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
                                    break;
                                case 4:
                                    return o.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    o.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = o.ops.pop(), o.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        o = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        o.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && o.label < i[1]) {
                                        o.label = i[1], i = c;
                                        break
                                    }
                                    if (i && o.label < i[2]) {
                                        o.label = i[2], o.ops.push(c);
                                        break
                                    }
                                    i[2] && o.ops.pop(), o.trys.pop();
                                    continue
                            }
                            c = t.call(e, o)
                        } catch (e) {
                            c = [6, e], r = 0
                        } finally {
                            n = i = 0
                        }
                        if (5 & c[0]) throw c[1];
                        return {
                            value: c[0] ? c[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var es = window.Roblox.ExperimentationService,
                el = n.n(es),
                ec = window.Roblox["core-scripts"].realtime,
                eu = n.n(ec),
                ed = window.Roblox["core-scripts"].dataStore,
                ef = n.n(ed);

            function ep(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function eh(e) {
                return function(e) {
                    if (Array.isArray(e)) return er(e)
                }(e) || ep(e) || ei(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            var em = window.Roblox["core-scripts"].environmentUrls,
                ev = n.n(em),
                eg = window.Roblox["core-scripts"].http.http,
                eb = function() {
                    return ee(function() {
                        var e;
                        return ea(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return e = {
                                        url: "".concat(ev().friendsApi, "/v1/my/new-friend-requests/count"),
                                        retryable: !0,
                                        withCredentials: !0
                                    }, [4, eg.get(e)];
                                case 1:
                                    return [2, t.sent().data.count]
                            }
                        })
                    })()
                },
                ey = ((p = ey || {}).WebHomeFriendsCarousel = "WebHomeFriendsCarousel", p.WebProfileFriendsCarousel = "WebProfileFriendsCarousel", p),
                ew = function(e) {
                    var t = e.friendsCount,
                        n = e.profileUserId,
                        r = e.isOwnUser,
                        i = e.carouselName,
                        o = e.translate,
                        a = "(".concat(null != t ? t : 0, ")"),
                        s = r ? "".concat(ev().websiteUrl, "/users/friends#!/friends") : "".concat(ev().websiteUrl, "/users/").concat(n, "/friends#!/friends"),
                        l = "Label.Friends";
                    return i === ey.WebProfileFriendsCarousel ? (0, F.jsx)("div", {
                        className: "container-header people-list-header",
                        children: (0, F.jsxs)("a", {
                            href: s,
                            className: "items-center inline-flex",
                            children: [(0, F.jsxs)("h2", {
                                className: "content-emphasis text-heading-small padding-none inline-block",
                                children: [o(l), null != t && (0, F.jsx)("span", {
                                    className: "friends-count",
                                    children: a
                                })]
                            }), (0, F.jsx)("span", {
                                className: "icon-chevron-heavy-right"
                            })]
                        })
                    }) : (0, F.jsxs)("div", {
                        className: "container-header people-list-header",
                        children: [null == t ? (0, F.jsx)("h2", {
                            children: o(l)
                        }) : (0, F.jsxs)("h2", {
                            children: [o(l), (0, F.jsx)("span", {
                                className: "friends-count",
                                children: a
                            })]
                        }), (0, F.jsx)("a", {
                            href: s,
                            className: "btn-secondary-xs btn-more see-all-link-icon",
                            children: o("Heading.SeeAll")
                        })]
                    })
                },
                ex = window.RobloxPresence,
                eI = n.n(ex);

            function eE() {
                for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                    var n, r, i = "";
                    if ("string" == typeof t || "number" == typeof t) i += t;
                    else if ("object" == (void 0 === t ? "undefined" : (0, G._)(t)))
                        if (Array.isArray(t)) {
                            var o = t.length;
                            for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                        } else
                            for (r in t) t[r] && (i && (i += " "), i += r);
                    return i
                }(e)) && (r && (r += " "), r += t);
                return r
            }

            function eC(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function eS(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        eC(e, t, n[t])
                    })
                }
                return e
            }

            function eP(e, t) {
                if (null == e) return {};
                var n, r, i, o = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
                    return o
                }
                if (o = function(e, t) {
                        if (null == e) return {};
                        var n, r, i = {},
                            o = Object.getOwnPropertyNames(e);
                        for (r = 0; r < o.length; r++) n = o[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                        return i
                    }(e, t), Object.getOwnPropertySymbols)
                    for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (o[r] = e[r]);
                return o
            }

            function eR(e) {
                return et(e) || ep(e) || ei(e) || en()
            }
            var eN = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                ej = X().forwardRef(function(e, t) {
                    var n = eR([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, eP(r, ["name", "size", "className", "children"])),
                        c = eo(i, 1)[0];
                    return X().createElement("span", eS({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: eE("grow-0 shrink-0 basis-auto icon", o, eN[void 0 === a ? "Medium" : a], s)
                    }, l))
                });
            ej.displayName = "Icon";
            var eO = function(e) {
                    var t = e.titleText,
                        n = e.size,
                        r = void 0 === n ? "XSmall" : n,
                        i = e.className;
                    return (0, F.jsxs)("span", {
                        className: eE("relative inline-flex items-center justify-center", i),
                        role: "img",
                        "aria-label": t,
                        title: t,
                        children: [(0, F.jsx)(ej, {
                            name: "icon-filled-verified-backplate",
                            className: "content-system-emphasis",
                            size: r
                        }), (0, F.jsx)(ej, {
                            name: "icon-filled-verified-check",
                            className: "absolute content-[white]",
                            size: r
                        })]
                    })
                },
                eA = window.Roblox["core-scripts"].guac,
                eT = "web-plus-identity-badge",
                e_ = function() {
                    var e = (0, B.useQuery)({
                        queryKey: ["guac/".concat(eT)],
                        queryFn: function() {
                            return (0, eA.callBehaviour)(eT)
                        },
                        staleTime: 1 / 0
                    }).data;
                    return (void 0 === e ? "undefined" : (0, G._)(e)) === "object" && null !== e && !0 === e.plusIdentityBadgeEnabled
                },
                ek = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                eL = X().forwardRef(function(e, t) {
                    var n = eR([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, eP(r, ["name", "size", "className", "children"])),
                        c = eo(i, 1)[0];
                    return X().createElement("span", eS({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: eE("grow-0 shrink-0 basis-auto icon", o, ek[void 0 === a ? "Medium" : a], s)
                    }, l))
                });
            eL.displayName = "Icon";
            var eM = function(e) {
                    var t = e.isVerified,
                        n = e.isRobloxPlus,
                        r = e.isPremium,
                        i = e.isRobloxAdmin,
                        o = e.size,
                        a = void 0 === o ? "Large" : o,
                        s = e.plusBadgeAriaLabel,
                        l = !0 === n,
                        c = !0 === r && !l,
                        u = !0 === t,
                        d = !0 === i;
                    return u || l || c || d ? (0, F.jsxs)("span", {
                        className: "items-center gap-xxsmall inline-flex shrink-0 [--icon-size-small:1em]",
                        children: [u && (0, F.jsxs)("span", {
                            className: "relative flex items-center justify-center",
                            children: [(0, F.jsx)(eL, {
                                name: "icon-filled-verified-backplate",
                                className: "content-system-emphasis",
                                size: a
                            }), (0, F.jsx)(eL, {
                                name: "icon-filled-verified-check",
                                className: "absolute",
                                style: {
                                    color: "white"
                                },
                                size: a
                            })]
                        }), l && (0, F.jsx)(eL, {
                            name: "icon-regular-roblox-plus",
                            className: "content-system-contrast",
                            size: a,
                            "aria-label": s
                        }), c && (0, F.jsx)(eL, {
                            name: "icon-filled-premium",
                            className: "content-system-contrast",
                            size: a
                        }), d && (0, F.jsx)(eL, {
                            name: "icon-filled-tilt",
                            className: "content-system-contrast",
                            size: a
                        })]
                    }) : null
                },
                eD = window.ReactStyleGuide,
                eF = window.RobloxThumbnails,
                ez = function(e) {
                    var t = e.id,
                        n = e.userProfileUrl,
                        r = e.handleImageClick,
                        i = e.translate,
                        o = (0, eF.useProfileFrameExperiment)(),
                        a = (0, F.jsx)(eF.Thumbnail2d, {
                            type: eF.ThumbnailTypes.avatarHeadshot,
                            size: eF.DefaultThumbnailSize,
                            targetId: t,
                            containerClass: "avatar-card-image",
                            includeProfileFrame: o
                        });
                    return (0, F.jsx)(eD.AvatarCardItem.Headshot, {
                        statusIcon: (0, F.jsx)(eI().PresenceStatusIcon, {
                            translate: i,
                            userId: t
                        }),
                        thumbnail: a,
                        imageLink: n,
                        handleImageClick: r
                    })
                },
                eU = function(e) {
                    var t = e.id,
                        n = e.displayName,
                        r = e.userProfileUrl,
                        i = e.userPresence,
                        o = e.hasVerifiedBadge,
                        a = e.isRobloxPlus,
                        s = e.sendClickEvent,
                        l = e.translate,
                        c = e_() && !0 === a;
                    return (0, F.jsxs)("div", {
                        className: "flex flex-col gap-xsmall hover:underline",
                        children: [(0, F.jsx)(ez, {
                            id: t,
                            translate: l,
                            userProfileUrl: r,
                            handleImageClick: s
                        }), (0, F.jsxs)("a", {
                            href: r,
                            onClick: s,
                            "data-testid": "friends-carousel-tile-labels",
                            className: "flex flex-col items-center gap-xxsmall max-width-2400 text-no-wrap",
                            children: [(0, F.jsxs)("div", {
                                className: "width-full flex justify-center items-center gap-xxsmall text-title-small",
                                children: [(0, F.jsx)("span", {
                                    className: "text-truncate-end",
                                    children: n
                                }), o && (0, F.jsxs)("div", {
                                    className: "friend-tile-verified-badge",
                                    children: [(0, F.jsx)("div", {
                                        className: "friend-tile-spacer"
                                    }), (0, F.jsx)(eO, {
                                        size: "Medium",
                                        className: "verified-badge",
                                        titleText: l("Creator.VerifiedBadgeIconAccessibilityText", void 0, "Verified Badge Icon")
                                    })]
                                }), c && (0, F.jsx)(eM, {
                                    isRobloxPlus: !0,
                                    size: "Small",
                                    plusBadgeAriaLabel: l("Label.RobloxPlusSubscriber", void 0, "Roblox Plus subscriber")
                                })]
                            }), null != i && (0, F.jsx)("div", {
                                className: "width-full content-muted text-label-small text-truncate-end",
                                children: i
                            })]
                        })]
                    })
                },
                eW = window.CoreRobloxUtilities,
                eB = window.Roblox["core-scripts"].meta.device,
                eV = globalThis.window,
                eG = void 0 === eV ? void 0 : eV,
                eH = function(e) {
                    return "string" == typeof e || "number" == typeof e ? e : void 0
                },
                eX = function(e) {
                    var t;
                    return null != (t = eH(e)) ? t : String(e)
                },
                eq = function(e) {
                    return "string" == typeof e ? e : void 0
                },
                eY = function() {
                    var e;
                    return null == eG || null == (e = eG.Roblox) ? void 0 : e.GameLauncher
                },
                e$ = function() {
                    var e = eY();
                    return null == e ? null : {
                        followPlayerIntoGame: function(t) {
                            return ee(function() {
                                return ea(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return [4, e.followPlayerIntoGame(eX(t.userId), eq(t.joinAttemptId), eq(t.joinAttemptOrigin))];
                                        case 1:
                                            return n.sent(), [2]
                                    }
                                })
                            })()
                        },
                        joinGameInstance: function(t, n) {
                            return ee(function() {
                                return ea(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return [4, e.joinGameInstance(eX(t.placeId), eX(t.gameId), !0, !0 === t.isPlayTogetherGame, eq(t.joinAttemptId), eq(t.joinAttemptOrigin), eH(t.referredByPlayerId), n)];
                                        case 1:
                                            return r.sent(), [2]
                                    }
                                })
                            })()
                        },
                        joinPrivateGame: function(t, n) {
                            return ee(function() {
                                return ea(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return [4, e.joinPrivateGame(eX(t.placeId), eH(t.accessCode), eH(t.linkCode), eq(t.joinAttemptId), eq(t.joinAttemptOrigin), n)];
                                        case 1:
                                            return r.sent(), [2]
                                    }
                                })
                            })()
                        },
                        joinMultiplayerGame: function(t, n) {
                            return ee(function() {
                                return ea(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return [4, e.joinMultiplayerGame(eX(t.placeId), !0, !0 === t.isPlayTogetherGame, eq(t.joinAttemptId), eq(t.joinAttemptOrigin), {
                                                launchData: eq(t.launchData),
                                                eventId: eq(t.eventId),
                                                getPlayOnWeb: n
                                            }, eH(t.referredByPlayerId), "true" === t.isEarlyTesting || !0 === t.isEarlyTesting, "true" === t.showedMaturityRating || !0 === t.showedMaturityRating)];
                                        case 1:
                                            return r.sent(), [2]
                                    }
                                })
                            })()
                        },
                        editGameInStudio: function(t) {
                            return ee(function() {
                                return ea(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            return e.editGameInStudio(eX(t.placeId), eX(t.universeId), !0, !0, !1, t.startTeamTest, t.instanceId, t.annotationId), [4, Promise.resolve()];
                                        case 1:
                                            return n.sent(), [2]
                                    }
                                })
                            })()
                        }
                    }
                };

            function eK(e, t) {
                return t = null != t ? t : {}, Object.getOwnPropertyDescriptors ? Object.defineProperties(e, Object.getOwnPropertyDescriptors(t)) : (function(e) {
                    var t = Object.keys(e);
                    if (Object.getOwnPropertySymbols) {
                        var n = Object.getOwnPropertySymbols(e);
                        t.push.apply(t, n)
                    }
                    return t
                })(Object(t)).forEach(function(n) {
                    Object.defineProperty(e, n, Object.getOwnPropertyDescriptor(t, n))
                }), e
            }
            var eZ = function(e) {
                    var t = e.className;
                    return X().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: eE("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                eJ = function(e) {
                    var t = e.width,
                        n = e.height;
                    return X().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, X().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                eQ = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                e0 = X().forwardRef(function(e, t) {
                    var n = eR([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, eP(r, ["name", "size", "className", "children"])),
                        c = eo(i, 1)[0];
                    return X().createElement("span", eS({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: eE("grow-0 shrink-0 basis-auto icon", o, eQ[void 0 === a ? "Medium" : a], s)
                    }, l))
                });

            function e1(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function e2() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = e1(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : e1(t[e], null)
                        }
                    }
                }
            }

            function e4() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return H.useCallback(e2.apply(void 0, eh(t)), t)
            }
            e0.displayName = "Icon";
            var e5 = Symbol.for("react.lazy"),
                e3 = H[" use ".trim().toString()];

            function e8(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, G._)(e)) === "object" && "$$typeof" in e && e.$$typeof === e5 && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, G._)(t)) === "object" && null !== t && "then" in t
            }
            var e7 = ((e = H.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eP(e, ["children"]);
                    if (e8(n) && "function" == typeof e3 && (n = e3(n._payload)), H.isValidElement(n)) {
                        var i, o, a, s, l, c = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            u = function(e, t) {
                                var n = eS({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        o = t[r];
                                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = o.apply(void 0, eh(t));
                                        return i.apply(void 0, eh(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = eS({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                }(r);
                                return eS({}, e, n)
                            }(r, n.props);
                        return n.type !== H.Fragment && (u.ref = t ? e2(t, c) : c), H.cloneElement(n, u)
                    }
                    return H.Children.count(n) > 1 ? H.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), h = e, (m = H.forwardRef(function(e, t) {
                    var n = e.children,
                        r = eP(e, ["children"]);
                    e8(n) && "function" == typeof e3 && (n = e3(n._payload));
                    var i = H.Children.toArray(n),
                        o = i.find(e9);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : H.Children.count(a) > 1 ? H.Children.only(null) : H.isValidElement(a) ? a.props.children : null
                            });
                        return (0, F.jsx)(h, eK(eS({}, r), {
                            ref: t,
                            children: H.isValidElement(a) ? H.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, F.jsx)(h, eK(eS({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), m),
                e6 = Symbol("radix.slottable");

            function e9(e) {
                return H.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === e6
            }
            var te = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                tt = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                tn = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                tr = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                ti = (0, H.forwardRef)(function(e, t) {
                    var n = eR([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        c = void 0 !== l && l,
                        u = r.isLoading,
                        d = void 0 !== u && u,
                        f = r.icon,
                        p = r.size,
                        h = void 0 === p ? "Large" : p,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        g = r.asChild,
                        b = eP(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        y = eo(i, 1)[0],
                        w = eE("foundation-web-button", c ? "opacity-[0.5]" : ["relative clip group/interactable focus-visible:outline-focus disabled:outline-none", "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", tt[h], c ? tr[v] : tn[v], a),
                        x = eS({
                            textDecoration: "none"
                        }, s),
                        I = function(e) {
                            return X().createElement(X().Fragment, null, X().createElement(eZ, null), d && X().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, X().createElement(eJ, {
                                width: te[h],
                                height: te[h]
                            })), X().createElement("span", {
                                className: eE("flex items-center min-width-0", "Large" === h || "Medium" === h ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && X().createElement(e0, {
                                name: f,
                                size: h
                            }), X().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        b.as;
                        var E = eP(b, ["as"]),
                            C = X().Children.only(o);
                        return X().createElement(e7, eK(eS({
                            ref: y
                        }, E), {
                            className: w,
                            style: x,
                            "aria-disabled": c || void 0
                        }), X().cloneElement(C, {}, I(C.props.children)))
                    }
                    if ("a" === b.as) {
                        b.as;
                        var S = b.href,
                            P = eP(b, ["as", "href"]);
                        return X().createElement("a", eK(eS({
                            ref: y
                        }, P), {
                            "aria-disabled": c,
                            href: c ? void 0 : S,
                            className: w,
                            style: x
                        }), I(o))
                    }
                    b.as;
                    var R = eP(b, ["as"]);
                    return X().createElement("button", eK(eS({
                        ref: y,
                        type: "button"
                    }, R), {
                        disabled: c,
                        className: w,
                        style: x
                    }), I(o))
                }),
                to = new Set(["_self", "_parent", "_top"]),
                ta = {
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                ts = {
                    Standard: "content-emphasis",
                    Emphasis: "content-emphasis",
                    Inverse: "content-inverse-default"
                },
                tl = (0, H.forwardRef)(function(e, t) {
                    var n, r, i, o = eR([e, t]),
                        a = o[0],
                        s = o.slice(1),
                        l = a.children,
                        c = a.className,
                        u = a.size,
                        d = a.color,
                        f = a.variant,
                        p = a.underline,
                        h = void 0 === p ? "hover" : p,
                        m = a.isExternal,
                        v = a.asChild,
                        g = eP(a, ["children", "className", "size", "color", "variant", "underline", "isExternal", "asChild"]),
                        b = eo(s, 1)[0],
                        y = (n = null != (i = g.as) ? i : "a", r = "button" === g.as ? void 0 : g.target, void 0 !== m ? m : "button" !== n && void 0 !== r && !to.has(r)),
                        w = eE("foundation-web-link", "button" === g.as && "bg-none stroke-none padding-none appearance-none [text-align:inherit]", ("Standalone" === (void 0 === f ? "Standalone" : f) || y) && "inline-flex items-center gap-xsmall", void 0 !== u && ta[u], ts[void 0 === d ? "Emphasis" : d], "always" === h ? "underline" : "no-underline", "hover" === h && "hover:underline", "motion-safe:transition-opacity", "hover:cursor-pointer hover:[opacity:0.8]", "radius-xsmall focus-visible:[outline-style:solid] focus-visible:[outline-width:var(--stroke-standard)] focus-visible:[outline-color:var(--color-system-emphasis)]", c),
                        x = y ? X().createElement("span", {
                            "aria-hidden": !0,
                            "data-testid": "foundation-web-icon",
                            className: eE("grow-0 shrink-0 basis-auto icon size-[1em]", "icon-regular-arrow-up-right-from-square")
                        }) : null;
                    if (v) {
                        g.as;
                        var I = eP(g, ["as"]),
                            E = X().Children.only(l);
                        return X().isValidElement(E) ? X().createElement(e7, eK(eS({
                            ref: b
                        }, I), {
                            className: w
                        }), X().cloneElement(E, {}, X().createElement(X().Fragment, null, E.props.children, x))) : null
                    }
                    if ("button" === g.as) {
                        g.as;
                        var C = g.type,
                            S = eP(g, ["as", "type"]);
                        return X().createElement("button", eK(eS({
                            ref: b,
                            type: null != C ? C : "button"
                        }, S), {
                            className: w
                        }), l, x)
                    }
                    g.as;
                    var P = eP(g, ["as"]);
                    return X().createElement("a", eK(eS({
                        ref: b
                    }, P), {
                        className: w
                    }), l, x)
                });
            tl.displayName = "Link";
            var tc = /^rbxassetid:\/\/(\d+)$/,
                tu = function() {
                    var e, t;
                    return {
                        promise: new Promise(function(n, r) {
                            e = n, t = r
                        }),
                        resolve: e,
                        reject: t
                    }
                },
                td = function(e, t) {
                    var n, r = e.delay,
                        i = e.maxSize,
                        o = [],
                        a = tu(),
                        s = function() {
                            var e = a.resolve,
                                n = a.reject,
                                r = o;
                            o = [], a = tu(), t(r).then(e).catch(n)
                        };
                    return function(e) {
                        0 === o.length && (n = setTimeout(s, r)), o.push(e);
                        var t = a.promise;
                        return null != i && o.length >= i && (clearTimeout(n), s()), t
                    }
                },
                tf = function(e, t, n) {
                    var r = td(e, t);
                    return function(e) {
                        return r(e).then(function(t) {
                            return n(t, e)
                        })
                    }
                },
                tp = tf({
                    delay: 10,
                    maxSize: 50
                }, function(e) {
                    return ee(function() {
                        var t;
                        return ea(this, function(n) {
                            switch (n.label) {
                                case 0:
                                    if (0 === e.length) return [2, {
                                        displayRating: []
                                    }];
                                    return t = {
                                        url: "".concat(ev().apiGatewayUrl, "/experience-guidelines-service/v2beta1/batch-rating-display"),
                                        withCredentials: !0,
                                        retryable: !0
                                    }, [4, eg.post(t, {
                                        universeIds: e
                                    })];
                                case 1:
                                    return [2, n.sent().data]
                            }
                        })
                    })()
                }, function(e, t) {
                    var n, r;
                    return null != (n = null == (r = e.displayRating) ? void 0 : r.find(function(e) {
                        return Number(e.universeId) === t
                    })) ? n : null
                }),
                th = "Social.Friends";

            function tm(e) {
                var t, n = (null == (t = (0, B.useQuery)({
                        queryKey: ["ixp/".concat(th)],
                        queryFn: function() {
                            return ee(function() {
                                return ea(this, function(e) {
                                    switch (e.label) {
                                        case 0:
                                            return e.trys.push([0, 2, , 3]), [4, el().getAllValuesForLayer(th)];
                                        case 1:
                                            return [2, e.sent()];
                                        case 2:
                                            return e.sent(), [2, {}];
                                        case 3:
                                            return [2]
                                    }
                                })
                            })()
                        },
                        staleTime: 1 / 0
                    }).data) ? void 0 : t.enableRatingLogo) === !0,
                    r = null != e && e > 0 ? e : null,
                    i = (0, B.useQuery)({
                        queryKey: ["experienceGuidelinesRatingDisplay", null != r ? r : 0],
                        queryFn: function() {
                            return tp(null != r ? r : 0)
                        },
                        enabled: null !== r && n,
                        staleTime: 3e5,
                        retry: 1
                    }).data;
                return (0, H.useMemo)(function() {
                    return null !== r && n ? function(e) {
                        if ((null == e ? void 0 : e.sourceType) !== "RATING_SOURCE_TYPE_RA") return null;
                        var t, n = e.fullIconVariant,
                            r = null == n ? void 0 : n.contentId,
                            i = null == n ? void 0 : n.aspectRatio;
                        if ("string" != typeof r || "number" != typeof i || !(i > 0) || !Number.isFinite(i)) return null;
                        var o = null == (t = tc.exec(r)) ? void 0 : t[1];
                        return null == o ? null : {
                            src: "".concat(ev().assetDeliveryApi, "/v1/asset?id=").concat(o),
                            aspectRatio: i,
                            alt: ["string" == typeof e.source ? e.source.trim() : "", "string" == typeof e.rating ? e.rating.trim() : ""].filter(function(e) {
                                return "" !== e
                            }).join(" ")
                        }
                    }(i) : null
                }, [r, n, i])
            }
            var tv = function(e) {
                    var t = e.universeId,
                        n = e.className,
                        r = tm(t),
                        i = eo((0, H.useState)(null), 2),
                        o = i[0],
                        a = i[1];
                    return ((0, H.useEffect)(function() {
                        a(null)
                    }, [null == r ? void 0 : r.src]), null === r || o === r.src) ? null : (0, F.jsx)("img", {
                        src: r.src,
                        alt: r.alt,
                        "data-testid": "experience-rating-icon",
                        className: n ? "shrink-0 height-1300 ".concat(n) : "shrink-0 height-1300",
                        style: {
                            aspectRatio: String(r.aspectRatio),
                            objectFit: "contain"
                        },
                        onError: function() {
                            a(r.src)
                        }
                    })
                },
                tg = function(e) {
                    var t = e.displayName,
                        n = e.userPresence,
                        r = e.universeId,
                        i = e.userProfileUrl,
                        o = e.canChat,
                        a = e.translate,
                        s = e.launchGame,
                        l = e.gameUrl,
                        c = e.placeId,
                        u = e.sendGameRowClickEvent,
                        d = e.startChat,
                        f = tm(r),
                        p = (0, F.jsxs)(H.Fragment, {
                            children: [(0, F.jsx)("span", {
                                className: "shrink-0 radius-small clip",
                                style: {
                                    display: "inline-block",
                                    width: 40,
                                    height: 40
                                },
                                children: (0, F.jsx)(eF.Thumbnail2d, {
                                    type: eF.ThumbnailTypes.gameIcon,
                                    size: eF.ThumbnailGameIconSize.size150,
                                    targetId: r,
                                    imgClassName: "width-full height-full",
                                    containerClass: "width-full height-full"
                                })
                            }), (0, F.jsxs)("span", {
                                className: "friend-presence-info flex flex-col justify-center min-width-0 fill",
                                children: [(0, F.jsxs)("span", {
                                    className: "friend-tile-is-playing text-body-medium content-default text-truncate-end text-no-wrap",
                                    children: [t, " ", a("Text.IsPlaying")]
                                }), (0, F.jsx)("span", {
                                    className: "friend-tile-game-name text-title-medium content-emphasis text-truncate-end text-no-wrap",
                                    children: n
                                })]
                            }), (0, F.jsx)(tv, {
                                universeId: r
                            })]
                        }),
                        h = null != c && "" !== l;
                    return (0, F.jsx)("div", {
                        className: "friend-tile-dropdown friend-tile-dropdown--iarc",
                        style: {
                            backgroundColor: "transparent",
                            borderRadius: 0
                        },
                        children: (0, F.jsxs)("div", {
                            className: "in-game-friend-card--iarc flex flex-col items-start justify-center padding-y-large padding-x-large gap-medium radius-medium stroke-standard stroke-default ".concat(null != f ? "bg-over-media-100" : "bg-over-media-300", " width-full"),
                            style: {
                                boxSizing: "border-box"
                            },
                            children: [h ? (0, F.jsx)("a", {
                                href: l,
                                onClick: u,
                                className: "flex items-center gap-small width-full min-width-0",
                                style: {
                                    color: "inherit",
                                    textDecoration: "none"
                                },
                                children: p
                            }) : (0, F.jsx)("div", {
                                className: "flex items-center gap-small width-full min-width-0",
                                children: p
                            }), (0, F.jsxs)("div", {
                                className: "in-game-friend-card-actions flex flex-col self-stretch gap-small",
                                children: [(0, F.jsx)(ti, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: s,
                                    children: a("Action.Join")
                                }), o && (0, F.jsx)(ti, {
                                    variant: "Standard",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: d,
                                    children: a("Action.Chat")
                                }), (0, F.jsx)(tl, {
                                    href: i,
                                    color: "Standard",
                                    underline: "none",
                                    className: "flex items-center justify-center self-stretch height-600 text-label-medium content-action-standard",
                                    children: a("Label.ViewProfile")
                                })]
                            })]
                        })
                    })
                },
                tb = function(e) {
                    var t, n = e.friend,
                        r = e.displayName,
                        i = e.userProfileUrl,
                        o = e.userPresence,
                        a = e.isInGame,
                        s = e.gameUrl,
                        l = e.universeId,
                        c = e.canChat,
                        u = e.translate,
                        d = e.sendGameRowClickEvent,
                        f = function() {
                            eW.chatService.startDesktopAndMobileWebChat({
                                userId: n.id
                            })
                        };
                    return a && null != o ? (0, F.jsx)(tg, {
                        displayName: r,
                        userPresence: o,
                        universeId: l,
                        userProfileUrl: i,
                        canChat: c,
                        translate: u,
                        launchGame: function() {
                            return ee(function() {
                                var e;
                                return ea(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, function(e) {
                                                return ee(function(e) {
                                                    var t, n, r, i, o, a;
                                                    return ea(this, function(s) {
                                                        switch (s.label) {
                                                            case 0:
                                                                if (t = e.friendUserId, n = e.joinAttemptId, r = (0, eB.getDeviceMeta)(), i = {
                                                                        userId: t,
                                                                        joinAttemptId: n,
                                                                        joinAttemptOrigin: "JoinUser"
                                                                    }, !(null == r ? void 0 : r.isInApp)) return [3, 4];
                                                                if (!r.isDesktop) return [3, 2];
                                                                return [4, null == (o = e$()) ? void 0 : o.followPlayerIntoGame(i)];
                                                            case 1:
                                                                return s.sent(), [3, 3];
                                                            case 2:
                                                                window.location.href = "/games/start?userID=".concat(t, "&joinAttemptId=").concat(n, "&joinAttemptOrigin=JoinUser"), s.label = 3;
                                                            case 3:
                                                                return [3, 8];
                                                            case 4:
                                                                if (!((null == r ? void 0 : r.isAndroidDevice) || (null == r ? void 0 : r.isChromeOs))) return [3, 5];
                                                                return window.location.href = "intent://userId=".concat(t, "&joinAttemptId=").concat(n, "&joinAttemptOrigin=JoinUser#Intent;scheme=robloxmobile;package=com.roblox.client;S.browser_fallback_url=https%3A%2F%2Fplay.google.com%2Fstore%2Fapps%2Fdetails%3Fid%3Dcom.roblox.client;end"), [3, 8];
                                                            case 5:
                                                                if (!(null == r ? void 0 : r.isIosDevice)) return [3, 6];
                                                                return window.location.href = "robloxmobile://userId=".concat(t, "&joinAttemptId=").concat(n, "&joinAttemptOrigin=JoinUser"), [3, 8];
                                                            case 6:
                                                                return [4, null == (a = e$()) ? void 0 : a.followPlayerIntoGame(i)];
                                                            case 7:
                                                                s.sent(), s.label = 8;
                                                            case 8:
                                                                return [2]
                                                        }
                                                    })
                                                }).apply(this, arguments)
                                            }({
                                                friendUserId: n.id,
                                                joinAttemptId: null != (e = n.presence.gameId) ? e : ""
                                            })];
                                        case 1:
                                            return t.sent(), [2]
                                    }
                                })
                            })()
                        },
                        gameUrl: s,
                        placeId: null != (t = n.presence.placeId) ? t : null,
                        sendGameRowClickEvent: d,
                        startChat: f
                    }) : (0, F.jsx)("div", {
                        className: "friend-tile-dropdown",
                        children: (0, F.jsxs)("ul", {
                            children: [c && (0, F.jsx)("li", {
                                children: (0, F.jsxs)("button", {
                                    type: "button",
                                    className: "friend-tile-dropdown-button",
                                    onClick: f,
                                    children: [(0, F.jsx)("span", {
                                        className: "icon-chat-gray"
                                    }), " ", u("Label.Chat", {
                                        username: r
                                    })]
                                })
                            }), (0, F.jsx)("li", {
                                children: (0, F.jsxs)("button", {
                                    type: "button",
                                    className: "friend-tile-dropdown-button",
                                    onClick: function() {
                                        window.open(i)
                                    },
                                    children: [(0, F.jsx)("span", {
                                        className: "icon-viewdetails"
                                    }), " ", u("Label.ViewProfile")]
                                })
                            })]
                        })
                    })
                };

            function ty(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function tw(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return H.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return H.useMemo(function() {
                                return eC({}, "__scope".concat(e), eK(eS({}, n), eC({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var i = H.createContext(r),
                        o = n.length;
                    n = eh(n).concat([r]);
                    var a = function(t) {
                        var n, r = t.scope,
                            a = t.children,
                            s = eP(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                            c = H.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, F.jsx)(l.Provider, {
                            value: c,
                            children: a
                        })
                    };
                    return a.displayName = t + "Provider", [a, function(n, a) {
                        var s, l = (null == a || null == (s = a[e]) ? void 0 : s[o]) || i,
                            c = H.useContext(l);
                        if (c) return c;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, tx.apply(void 0, [r].concat(eh(t)))]
            }

            function tx() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var i = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                i = n.scopeName;
                            return eS({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return H.useMemo(function() {
                            return eC({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var tI = window.RadixUI["react-dismissable-layer"],
                tE = window.RadixUI["react-focus-guards"],
                tC = window.RadixUI["react-focus-scope"],
                tS = (null == (L = globalThis) ? void 0 : L.document) ? H.useLayoutEffect : function() {},
                tP = H[" useId ".trim().toString()] || function() {},
                tR = 0,
                tN = ["top", "right", "bottom", "left"],
                tj = Math.min,
                tO = Math.max,
                tA = Math.round,
                tT = Math.floor,
                t_ = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                tk = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                tL = {
                    start: "end",
                    end: "start"
                };

            function tM(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function tD(e) {
                return e.split("-")[0]
            }

            function tF(e) {
                return e.split("-")[1]
            }

            function tz(e) {
                return "x" === e ? "y" : "x"
            }

            function tU(e) {
                return "y" === e ? "height" : "width"
            }
            var tW = new Set(["top", "bottom"]);

            function tB(e) {
                return tW.has(tD(e)) ? "y" : "x"
            }

            function tV(e) {
                return e.replace(/start|end/g, function(e) {
                    return tL[e]
                })
            }
            var tG = ["left", "right"],
                tH = ["right", "left"],
                tX = ["top", "bottom"],
                tq = ["bottom", "top"];

            function tY(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return tk[e]
                })
            }

            function t$(e) {
                return "number" != typeof e ? eS({
                    top: 0,
                    right: 0,
                    bottom: 0,
                    left: 0
                }, e) : {
                    top: e,
                    right: e,
                    bottom: e,
                    left: e
                }
            }

            function tK(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    i = e.height;
                return {
                    width: r,
                    height: i,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + i,
                    x: t,
                    y: n
                }
            }

            function tZ(e, t, n) {
                var r, i = e.reference,
                    o = e.floating,
                    a = tB(t),
                    s = tz(tB(t)),
                    l = tU(s),
                    c = tD(t),
                    u = "y" === a,
                    d = i.x + i.width / 2 - o.width / 2,
                    f = i.y + i.height / 2 - o.height / 2,
                    p = i[l] / 2 - o[l] / 2;
                switch (c) {
                    case "top":
                        r = {
                            x: d,
                            y: i.y - o.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: d,
                            y: i.y + i.height
                        };
                        break;
                    case "right":
                        r = {
                            x: i.x + i.width,
                            y: f
                        };
                        break;
                    case "left":
                        r = {
                            x: i.x - o.width,
                            y: f
                        };
                        break;
                    default:
                        r = {
                            x: i.x,
                            y: i.y
                        }
                }
                switch (tF(t)) {
                    case "start":
                        r[s] -= p * (n && u ? -1 : 1);
                        break;
                    case "end":
                        r[s] += p * (n && u ? -1 : 1)
                }
                return r
            }

            function tJ(e, t) {
                return ee(function() {
                    var n, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A, T;
                    return ea(this, function(_) {
                        switch (_.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, s = e.elements, l = e.strategy, d = void 0 === (u = (c = tM(t, e)).boundary) ? "clippingAncestors" : u, p = void 0 === (f = c.rootBoundary) ? "viewport" : f, m = void 0 === (h = c.elementContext) ? "floating" : h, g = void 0 !== (v = c.altBoundary) && v, y = t$(void 0 === (b = c.padding) ? 0 : b), w = "floating" === m ? "reference" : "floating", x = s[g ? w : m], E = o.getClippingRect, C = {}, [4, null == o.isElement ? void 0 : o.isElement(x)];
                            case 1:
                                if (!(null == (n = _.sent()) || n)) return [3, 2];
                                return S = x, [3, 5];
                            case 2:
                                if (P = x.contextElement) return [3, 4];
                                return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(s.floating)];
                            case 3:
                                P = _.sent(), _.label = 4;
                            case 4:
                                S = P, _.label = 5;
                            case 5:
                                return [4, E.apply(o, [(C.element = S, C.boundary = d, C.rootBoundary = p, C.strategy = l, C)])];
                            case 6:
                                return I = tK.apply(void 0, [_.sent()]), R = "floating" === m ? {
                                    x: r,
                                    y: i,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(s.floating)];
                            case 7:
                                return N = _.sent(), [4, null == o.isElement ? void 0 : o.isElement(N)];
                            case 8:
                                if (!_.sent()) return [3, 10];
                                return [4, null == o.getScale ? void 0 : o.getScale(N)];
                            case 9:
                                return O = _.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                O = {
                                    x: 1,
                                    y: 1
                                }, _.label = 11;
                            case 11:
                                if (j = O, !o.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, o.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: s,
                                    rect: R,
                                    offsetParent: N,
                                    strategy: l
                                })];
                            case 12:
                                return T = _.sent(), [3, 14];
                            case 13:
                                T = R, _.label = 14;
                            case 14:
                                return A = tK.apply(void 0, [T]), [2, {
                                    top: (I.top - A.top + y.top) / j.y,
                                    bottom: (A.bottom - I.bottom + y.bottom) / j.y,
                                    left: (I.left - A.left + y.left) / j.x,
                                    right: (A.right - I.right + y.right) / j.x
                                }]
                        }
                    })
                })()
            }

            function tQ(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function t0(e) {
                return tN.some(function(t) {
                    return e[t] >= 0
                })
            }
            var t1 = new Set(["left", "top"]);

            function t2() {
                return "u" > typeof window
            }

            function t4(e) {
                return t8(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function t5(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function t3(e) {
                var t;
                return null == (t = (t8(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function t8(e) {
                return !!t2() && (V(e, Node) || V(e, t5(e).Node))
            }

            function t7(e) {
                return !!t2() && (V(e, Element) || V(e, t5(e).Element))
            }

            function t6(e) {
                return !!t2() && (V(e, HTMLElement) || V(e, t5(e).HTMLElement))
            }

            function t9(e) {
                return !(!t2() || "u" < typeof ShadowRoot) && (V(e, ShadowRoot) || V(e, t5(e).ShadowRoot))
            }
            var ne = new Set(["inline", "contents"]);

            function nt(e) {
                var t = nf(e),
                    n = t.overflow,
                    r = t.overflowX,
                    i = t.overflowY,
                    o = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !ne.has(o)
            }
            var nn = new Set(["table", "td", "th"]),
                nr = [":popover-open", ":modal"];

            function ni(e) {
                return nr.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var no = ["transform", "translate", "scale", "rotate", "perspective"],
                na = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                ns = ["paint", "layout", "strict", "content"];

            function nl(e) {
                var t = nc(),
                    n = t7(e) ? nf(e) : e;
                return no.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || na.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || ns.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function nc() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var nu = new Set(["html", "body", "#document"]);

            function nd(e) {
                return nu.has(t4(e))
            }

            function nf(e) {
                return t5(e).getComputedStyle(e)
            }

            function np(e) {
                return t7(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function nh(e) {
                if ("html" === t4(e)) return e;
                var t = e.assignedSlot || e.parentNode || t9(e) && e.host || t3(e);
                return t9(t) ? t.host : t
            }

            function nm(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, i = function e(t) {
                        var n = nh(t);
                        return nd(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : t6(n) && nt(n) ? n : e(n)
                    }(e),
                    o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = t5(i);
                if (o) {
                    var s = nv(a);
                    return t.concat(a, a.visualViewport || [], nt(i) ? i : [], s && n ? nm(s) : [])
                }
                return t.concat(i, nm(i, [], n))
            }

            function nv(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function ng(e) {
                var t = nf(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    i = t6(e),
                    o = i ? e.offsetWidth : n,
                    a = i ? e.offsetHeight : r,
                    s = tA(n) !== o || tA(r) !== a;
                return s && (n = o, r = a), {
                    width: n,
                    height: r,
                    $: s
                }
            }

            function nb(e) {
                return t7(e) ? e : e.contextElement
            }

            function ny(e) {
                var t = nb(e);
                if (!t6(t)) return t_(1);
                var n = t.getBoundingClientRect(),
                    r = ng(t),
                    i = r.width,
                    o = r.height,
                    a = r.$,
                    s = (a ? tA(n.width) : n.width) / i,
                    l = (a ? tA(n.height) : n.height) / o;
                return s && Number.isFinite(s) || (s = 1), l && Number.isFinite(l) || (l = 1), {
                    x: s,
                    y: l
                }
            }
            var nw = t_(0);

            function nx(e) {
                var t = t5(e);
                return nc() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : nw
            }

            function nI(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var i, o = e.getBoundingClientRect(),
                    a = nb(e),
                    s = t_(1);
                t && (r ? t7(r) && (s = ny(r)) : s = ny(e));
                var l = (void 0 === (i = n) && (i = !1), r && (!i || r === t5(a)) && i) ? nx(a) : t_(0),
                    c = (o.left + l.x) / s.x,
                    u = (o.top + l.y) / s.y,
                    d = o.width / s.x,
                    f = o.height / s.y;
                if (a)
                    for (var p = t5(a), h = r && t7(r) ? t5(r) : r, m = p, v = nv(m); v && r && h !== m;) {
                        var g = ny(v),
                            b = v.getBoundingClientRect(),
                            y = nf(v),
                            w = b.left + (v.clientLeft + parseFloat(y.paddingLeft)) * g.x,
                            x = b.top + (v.clientTop + parseFloat(y.paddingTop)) * g.y;
                        c *= g.x, u *= g.y, d *= g.x, f *= g.y, c += w, u += x, v = nv(m = t5(v))
                    }
                return tK({
                    width: d,
                    height: f,
                    x: c,
                    y: u
                })
            }

            function nE(e, t) {
                var n = np(e).scrollLeft;
                return t ? t.left + n : nI(t3(e)).left + n
            }

            function nC(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - nE(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var nS = new Set(["absolute", "fixed"]);

            function nP(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = t5(e),
                        r = t3(e),
                        i = n.visualViewport,
                        o = r.clientWidth,
                        a = r.clientHeight,
                        s = 0,
                        l = 0;
                    if (i) {
                        o = i.width, a = i.height;
                        var c = nc();
                        (!c || c && "fixed" === t) && (s = i.offsetLeft, l = i.offsetTop)
                    }
                    var u = nE(r);
                    if (u <= 0) {
                        var d = r.ownerDocument,
                            f = d.body,
                            p = getComputedStyle(f),
                            h = "CSS1Compat" === d.compatMode && parseFloat(p.marginLeft) + parseFloat(p.marginRight) || 0,
                            m = Math.abs(r.clientWidth - f.clientWidth - h);
                        m <= 25 && (o -= m)
                    } else u <= 25 && (o += u);
                    return {
                        width: o,
                        height: a,
                        x: s,
                        y: l
                    }
                }(e, n);
                else if ("document" === t) i = t3(e), o = t3(i), a = np(i), s = i.ownerDocument.body, l = tO(o.scrollWidth, o.clientWidth, s.scrollWidth, s.clientWidth), c = tO(o.scrollHeight, o.clientHeight, s.scrollHeight, s.clientHeight), u = -a.scrollLeft + nE(i), d = -a.scrollTop, "rtl" === nf(s).direction && (u += tO(o.clientWidth, s.clientWidth) - l), r = {
                    width: l,
                    height: c,
                    x: u,
                    y: d
                };
                else if (t7(t)) p = (f = nI(t, !0, "fixed" === n)).top + t.clientTop, h = f.left + t.clientLeft, m = t6(t) ? ny(t) : t_(1), r = {
                    width: t.clientWidth * m.x,
                    height: t.clientHeight * m.y,
                    x: h * m.x,
                    y: p * m.y
                };
                else {
                    var r, i, o, a, s, l, c, u, d, f, p, h, m, v = nx(e);
                    r = {
                        x: t.x - v.x,
                        y: t.y - v.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return tK(r)
            }

            function nR(e, t, n) {
                var r = t6(t),
                    i = t3(t),
                    o = "fixed" === n,
                    a = nI(e, !0, o, t),
                    s = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    l = t_(0);
                if (r || !r && !o)
                    if (("body" !== t4(t) || nt(i)) && (s = np(t)), r) {
                        var c = nI(t, !0, o, t);
                        l.x = c.x + t.clientLeft, l.y = c.y + t.clientTop
                    } else i && (l.x = nE(i));
                o && !r && i && (l.x = nE(i));
                var u = !i || r || o ? t_(0) : nC(i, s);
                return {
                    x: a.left + s.scrollLeft - l.x - u.x,
                    y: a.top + s.scrollTop - l.y - u.y,
                    width: a.width,
                    height: a.height
                }
            }

            function nN(e) {
                return "static" === nf(e).position
            }

            function nj(e, t) {
                if (!t6(e) || "fixed" === nf(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return t3(e) === n && (n = n.ownerDocument.body), n
            }

            function nO(e, t) {
                var n, r = t5(e);
                if (ni(e)) return r;
                if (!t6(e)) {
                    for (var i = nh(e); i && !nd(i);) {
                        if (t7(i) && !nN(i)) return i;
                        i = nh(i)
                    }
                    return r
                }
                for (var o = nj(e, t); o && (n = o, nn.has(t4(n))) && nN(o);) o = nj(o, t);
                return o && nd(o) && nN(o) && !nl(o) ? r : o || function(e) {
                    for (var t = nh(e); t6(t) && !nd(t);) {
                        if (nl(t)) return t;
                        if (ni(t)) break;
                        t = nh(t)
                    }
                    return null
                }(e) || r
            }
            var nA = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        i = "fixed" === e.strategy,
                        o = t3(r),
                        a = !!t && ni(t.floating);
                    if (r === o || a && i) return n;
                    var s = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        l = t_(1),
                        c = t_(0),
                        u = t6(r);
                    if ((u || !u && !i) && (("body" !== t4(r) || nt(o)) && (s = np(r)), t6(r))) {
                        var d = nI(r);
                        l = ny(r), c.x = d.x + r.clientLeft, c.y = d.y + r.clientTop
                    }
                    var f = !o || u || i ? t_(0) : nC(o, s);
                    return {
                        width: n.width * l.x,
                        height: n.height * l.y,
                        x: n.x * l.x - s.scrollLeft * l.x + c.x + f.x,
                        y: n.y * l.y - s.scrollTop * l.y + c.y + f.y
                    }
                },
                getDocumentElement: t3,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        i = e.strategy,
                        o = eh("clippingAncestors" === n ? ni(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = nm(e, [], !1).filter(function(e) {
                                    return t7(e) && "body" !== t4(e)
                                }), i = null, o = "fixed" === nf(e).position, a = o ? nh(e) : e; t7(a) && !nd(a);) {
                                var s = nf(a),
                                    l = nl(a);
                                l || "fixed" !== s.position || (i = null), (o ? !l && !i : !l && "static" === s.position && !!i && nS.has(i.position) || nt(a) && !l && function e(t, n) {
                                    var r = nh(t);
                                    return !(r === n || !t7(r) || nd(r)) && ("fixed" === nf(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : i = s, a = nh(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        a = o[0],
                        s = o.reduce(function(e, n) {
                            var r = nP(t, n, i);
                            return e.top = tO(r.top, e.top), e.right = tj(r.right, e.right), e.bottom = tj(r.bottom, e.bottom), e.left = tO(r.left, e.left), e
                        }, nP(t, a, i));
                    return {
                        width: s.right - s.left,
                        height: s.bottom - s.top,
                        x: s.left,
                        y: s.top
                    }
                },
                getOffsetParent: nO,
                getElementRects: function(e) {
                    return ee(function() {
                        var t, n, r, i;
                        return ea(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = this.getOffsetParent || nO, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = nR.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
                                        x: 0,
                                        y: 0,
                                        width: n.width,
                                        height: n.height
                                    }, r)]
                            }
                        })
                    }).call(this)
                },
                getClientRects: function(e) {
                    return Array.from(e.getClientRects())
                },
                getDimensions: function(e) {
                    var t = ng(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: ny,
                isElement: t7,
                isRTL: function(e) {
                    return "rtl" === nf(e).direction
                }
            };

            function nT(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function n_(e, t, n, r) {
                void 0 === r && (r = {});
                var i, o = r.ancestorScroll,
                    a = void 0 === o || o,
                    s = r.ancestorResize,
                    l = void 0 === s || s,
                    c = r.elementResize,
                    u = void 0 === c ? "function" == typeof ResizeObserver : c,
                    d = r.layoutShift,
                    f = void 0 === d ? "function" == typeof IntersectionObserver : d,
                    p = r.animationFrame,
                    h = void 0 !== p && p,
                    m = nb(e),
                    v = a || l ? eh(m ? nm(m) : []).concat(eh(nm(t))) : [];
                v.forEach(function(e) {
                    a && e.addEventListener("scroll", n, {
                        passive: !0
                    }), l && e.addEventListener("resize", n)
                });
                var g = m && f ? function(e, t) {
                        var n, r = null,
                            i = t3(e);

                        function o() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(s, l) {
                            void 0 === s && (s = !1), void 0 === l && (l = 1), o();
                            var c = e.getBoundingClientRect(),
                                u = c.left,
                                d = c.top,
                                f = c.width,
                                p = c.height;
                            if (s || t(), f && p) {
                                var h = {
                                        rootMargin: -tT(d) + "px " + -tT(i.clientWidth - (u + f)) + "px " + -tT(i.clientHeight - (d + p)) + "px " + -tT(u) + "px",
                                        threshold: tO(0, tj(1, l)) || 1
                                    },
                                    m = !0;
                                try {
                                    r = new IntersectionObserver(v, eK(eS({}, h), {
                                        root: i.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(v, h)
                                }
                                r.observe(e)
                            }

                            function v(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== l) {
                                    if (!m) return a();
                                    r ? a(!1, r) : n = setTimeout(function() {
                                        a(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || nT(c, e.getBoundingClientRect()) || a(), m = !1
                            }
                        }(!0), o
                    }(m, n) : null,
                    b = -1,
                    y = null;
                u && (y = new ResizeObserver(function(e) {
                    var r = eo(e, 1)[0];
                    r && r.target === m && y && (y.unobserve(t), cancelAnimationFrame(b), b = requestAnimationFrame(function() {
                        var e;
                        null == (e = y) || e.observe(t)
                    })), n()
                }), m && !h && y.observe(m), y.observe(t));
                var w = h ? nI(e) : null;
                return h && function t() {
                        var r = nI(e);
                        w && !nT(w, r) && n(), w = r, i = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        v.forEach(function(e) {
                            a && e.removeEventListener("scroll", n), l && e.removeEventListener("resize", n)
                        }), null == g || g(), null == (e = y) || e.disconnect(), y = null, h && cancelAnimationFrame(i)
                    }
            }
            var nk = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return ee(function() {
                                var n, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A, T, _, k, L, M, D, F;
                                return ea(this, function(z) {
                                    switch (z.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, s = t.elements, l = t.middlewareData, u = (c = tM(e, t) || {}).element, f = void 0 === (d = c.padding) ? 0 : d, null == u) return [2, {}];
                                            return p = t$(f), h = {
                                                x: n,
                                                y: r
                                            }, v = tU(m = tz(tB(i))), [4, a.getDimensions(u)];
                                        case 1:
                                            return g = z.sent(), y = (b = "y" === m) ? "top" : "left", w = b ? "bottom" : "right", x = b ? "clientHeight" : "clientWidth", I = o.reference[v] + o.reference[m] - h[m] - o.floating[v], E = h[m] - o.reference[m], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(u)];
                                        case 2:
                                            if (P = !(S = (C = z.sent()) ? C[x] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(C)];
                                        case 3:
                                            P = !z.sent(), z.label = 4;
                                        case 4:
                                            return P && (S = s.floating[x] || o.floating[v]), R = I / 2 - E / 2, N = S / 2 - g[v] / 2 - 1, j = tj(p[y], N), O = tj(p[w], N), A = j, T = S - g[v] - O, k = tO(A, tj(_ = S / 2 - g[v] / 2 + R, T)), M = (L = !l.arrow && null != tF(i) && _ !== k && o.reference[v] / 2 - (_ < A ? j : O) - g[v] / 2 < 0) ? _ < A ? _ - A : _ - T : 0, [2, (eC(F = {}, m, h[m] + M), eC(F, "data", eS((eC(D = {}, m, k), eC(D, "centerOffset", _ - k - M), D), L && {
                                                alignmentOffset: M
                                            })), eC(F, "reset", L), F)]
                                    }
                                })
                            })()
                        }
                    }
                },
                nL = function(e, t, n) {
                    var r, i = new Map,
                        o = eS({
                            platform: nA
                        }, n),
                        a = eK(eS({}, o.platform), {
                            _c: i
                        });
                    return r = eK(eS({}, o), {
                        platform: a
                    }), ee(function() {
                        var n, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N;
                        return ea(this, function(j) {
                            switch (j.label) {
                                case 0:
                                    return i = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (o = r.strategy) ? "absolute" : o, l = void 0 === (s = r.middleware) ? [] : s, c = r.platform, u = l.filter(Boolean), [4, null == c.isRTL ? void 0 : c.isRTL(t)];
                                case 1:
                                    return d = j.sent(), [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    h = (p = tZ(f = j.sent(), i, d)).x, m = p.y, v = i, g = {}, b = 0, y = 0, j.label = 3;
                                case 3:
                                    if (!(y < u.length)) return [3, 11];
                                    return x = (w = u[y]).name, [4, (0, w.fn)({
                                        x: h,
                                        y: m,
                                        initialPlacement: i,
                                        placement: v,
                                        strategy: a,
                                        middlewareData: g,
                                        rects: f,
                                        platform: c,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (E = (I = j.sent()).x, C = I.y, S = I.data, P = I.reset, h = null != E ? E : h, m = null != C ? C : m, g = eK(eS({}, g), eC({}, x, eS({}, g[x], S))), !(P && b <= 50)) return [3, 10];
                                    if (b++, (void 0 === P ? "undefined" : (0, G._)(P)) !== "object") return [3, 9];
                                    if (P.placement && (v = P.placement), !P.rects) return [3, 8];
                                    if (!0 !== P.rects) return [3, 6];
                                    return [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return R = j.sent(), [3, 7];
                                case 6:
                                    R = P.rects, j.label = 7;
                                case 7:
                                    f = R, j.label = 8;
                                case 8:
                                    h = (N = tZ(f, v, d)).x, m = N.y, j.label = 9;
                                case 9:
                                    y = -1, j.label = 10;
                                case 10:
                                    return y++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: h,
                                        y: m,
                                        placement: v,
                                        strategy: a,
                                        middlewareData: g
                                    }]
                            }
                        })
                    })()
                },
                nM = window.ReactDOM,
                nD = n.n(nM),
                nF = "u" > typeof document ? H.useLayoutEffect : function() {};

            function nz(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, G._)(e)) !== (void 0 === t ? "undefined" : (0, G._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, G._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!nz(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, i[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, i, o = i[r];
                        if (("_owner" !== o || !e.$$typeof) && !nz(e[o], t[o])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function nU(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function nW(e, t) {
                var n = nU(e);
                return Math.round(t * n) / n
            }

            function nB(e) {
                var t = H.useRef(e);
                return nF(function() {
                    t.current = e
                }), t
            }
            var nV = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return ee(function() {
                                var t, r, i, o, a, s, l;
                                return ea(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            var u;
                                            return i = e.x, o = e.y, a = e.placement, s = e.middlewareData, [4, (u = n, ee(function() {
                                                var t, n, r, i, o, a, s, l, c, d, f, p, h, m;
                                                return ea(this, function(v) {
                                                    switch (v.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return i = v.sent(), o = tD(t), a = tF(t), s = "y" === tB(t), l = t1.has(o) ? -1 : 1, c = i && s ? -1 : 1, p = (f = "number" == typeof(d = tM(u, e)) ? {
                                                                mainAxis: d,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: d.mainAxis || 0,
                                                                crossAxis: d.crossAxis || 0,
                                                                alignmentAxis: d.alignmentAxis
                                                            }).mainAxis, h = f.crossAxis, m = f.alignmentAxis, a && "number" == typeof m && (h = "end" === a ? -1 * m : m), [2, s ? {
                                                                x: h * c,
                                                                y: p * l
                                                            } : {
                                                                x: p * l,
                                                                y: h * c
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (l = c.sent(), a === (null == (t = s.offset) ? void 0 : t.placement) && null != (r = s.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: i + l.x,
                                                y: o + l.y,
                                                data: eK(eS({}, l), {
                                                    placement: a
                                                })
                                            }]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                nG = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return ee(function() {
                                var t, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j;
                                return ea(this, function(O) {
                                    switch (O.label) {
                                        case 0:
                                            return t = e.x, r = e.y, i = e.placement, s = void 0 === (a = (o = tM(n, e)).mainAxis) || a, c = void 0 !== (l = o.crossAxis) && l, d = void 0 === (u = o.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : u, f = eP(o, ["mainAxis", "crossAxis", "limiter"]), p = {
                                                x: t,
                                                y: r
                                            }, [4, tJ(e, f)];
                                        case 1:
                                            return h = O.sent(), g = p[v = tz(m = tB(tD(i)))], b = p[m], s && (y = "y" === v ? "top" : "left", w = "y" === v ? "bottom" : "right", x = g + h[y], I = g - h[w], g = tO(x, tj(g, I))), c && (E = "y" === m ? "top" : "left", C = "y" === m ? "bottom" : "right", S = b + h[E], P = b - h[C], b = tO(S, tj(b, P))), N = d.fn(eK(eS({}, e), (eC(R = {}, v, g), eC(R, m, b), R))), [2, eK(eS({}, N), {
                                                data: {
                                                    x: N.x - t,
                                                    y: N.y - r,
                                                    enabled: (eC(j = {}, v, s), eC(j, m, c), j)
                                                }
                                            })]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                nH = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                i = e.y,
                                o = e.placement,
                                a = e.rects,
                                s = e.middlewareData,
                                l = tM(n, e),
                                c = l.offset,
                                u = l.mainAxis,
                                d = l.crossAxis,
                                f = {
                                    x: r,
                                    y: i
                                },
                                p = tB(o),
                                h = tz(p),
                                m = f[h],
                                v = f[p],
                                g = tM(void 0 === c ? 0 : c, e),
                                b = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : eS({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === u || u) {
                                var y = "y" === h ? "height" : "width",
                                    w = a.reference[h] - a.floating[y] + b.mainAxis,
                                    x = a.reference[h] + a.reference[y] - b.mainAxis;
                                m < w ? m = w : m > x && (m = x)
                            }
                            if (void 0 === d || d) {
                                var I, E, C = "y" === h ? "width" : "height",
                                    S = t1.has(tD(o)),
                                    P = a.reference[p] - a.floating[C] + (S && (null == (I = s.offset) ? void 0 : I[p]) || 0) + (S ? 0 : b.crossAxis),
                                    R = a.reference[p] + a.reference[C] + (S ? 0 : (null == (E = s.offset) ? void 0 : E[p]) || 0) - (S ? b.crossAxis : 0);
                                v < P ? v = P : v > R && (v = R)
                            }
                            return eC(t = {}, h, m), eC(t, p, v), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                nX = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return ee(function() {
                                var t, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A, T, _, k, L, M, D, F, z, U, W;
                                return ea(this, function(B) {
                                    var V, G, H, X, q, Y, $, K, Z, J, Q, ee, et, en, er;
                                    switch (B.label) {
                                        case 0:
                                            if (i = e.placement, o = e.middlewareData, a = e.rects, s = e.initialPlacement, l = e.platform, c = e.elements, f = void 0 === (d = (u = tM(n, e)).mainAxis) || d, h = void 0 === (p = u.crossAxis) || p, m = u.fallbackPlacements, g = void 0 === (v = u.fallbackStrategy) ? "bestFit" : v, y = void 0 === (b = u.fallbackAxisSideDirection) ? "none" : b, x = void 0 === (w = u.flipAlignment) || w, I = eP(u, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = o.arrow) && t.alignmentOffset) return [2, {}];
                                            return E = tD(i), C = tB(s), S = tD(s) === s, [4, null == l.isRTL ? void 0 : l.isRTL(c.floating)];
                                        case 1:
                                            return P = B.sent(), R = m || (S || !x ? [tY(s)] : (G = tY(V = s), [tV(V), G, tV(G)])), N = "none" !== y, !m && N && (j = R).push.apply(j, eh((H = s, X = x, q = y, Y = P, $ = tF(H), K = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? tH : tG;
                                                        return t ? tG : tH;
                                                    case "left":
                                                    case "right":
                                                        return t ? tX : tq;
                                                    default:
                                                        return []
                                                }
                                            }(tD(H), "start" === q, Y), $ && (K = K.map(function(e) {
                                                return e + "-" + $
                                            }), X && (K = K.concat(K.map(tV)))), K))), O = [s].concat(eh(R)), [4, tJ(e, I)];
                                        case 2:
                                            if (A = B.sent(), T = [], _ = (null == (r = o.flip) ? void 0 : r.overflows) || [], f && T.push(A[E]), h && (Z = i, J = a, void 0 === (Q = P) && (Q = !1), ee = tF(Z), en = tU(et = tz(tB(Z))), er = "x" === et ? ee === (Q ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", J.reference[en] > J.floating[en] && (er = tY(er)), k = [er, tY(er)], T.push(A[k[0]], A[k[1]])), _ = eh(_).concat([{
                                                    placement: i,
                                                    overflows: T
                                                }]), !T.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((F = O[D = ((null == (L = o.flip) ? void 0 : L.index) || 0) + 1]) && ("alignment" !== h || C === tB(F) || _.every(function(e) {
                                                        return tB(e.placement) !== C || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: D,
                                                        overflows: _
                                                    },
                                                    reset: {
                                                        placement: F
                                                    }
                                                }];
                                                if (!(z = null == (M = _.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : M.placement)) switch (g) {
                                                    case "bestFit":
                                                        (W = null == (U = _.filter(function(e) {
                                                            if (N) {
                                                                var t = tB(e.placement);
                                                                return t === C || "y" === t
                                                            }
                                                            return !0
                                                        }).map(function(e) {
                                                            return [e.placement, e.overflows.filter(function(e) {
                                                                return e > 0
                                                            }).reduce(function(e, t) {
                                                                return e + t
                                                            }, 0)]
                                                        }).sort(function(e, t) {
                                                            return e[1] - t[1]
                                                        })[0]) ? void 0 : U[0]) && (z = W);
                                                        break;
                                                    case "initialPlacement":
                                                        z = s
                                                }
                                                if (i !== z) return [2, {
                                                    reset: {
                                                        placement: z
                                                    }
                                                }]
                                            }
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                nq = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return ee(function() {
                                var t, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A;
                                return ea(this, function(T) {
                                    switch (T.label) {
                                        case 0:
                                            return i = e.placement, o = e.rects, a = e.platform, s = e.elements, u = void 0 === (c = (l = tM(n, e)).apply) ? function() {} : c, [4, tJ(e, eP(l, ["apply"]))];
                                        case 1:
                                            if (d = T.sent(), f = tD(i), p = tF(i), h = "y" === tB(i), v = (m = o.floating).width, g = m.height, "top" !== f && "bottom" !== f) return [3, 3];
                                            return b = f, [4, null == a.isRTL ? void 0 : a.isRTL(s.floating)];
                                        case 2:
                                            return y = p === (T.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            y = f, b = "end" === p ? "top" : "bottom", T.label = 4;
                                        case 4:
                                            return w = g - d.top - d.bottom, x = v - d.left - d.right, I = tj(g - d[b], w), E = tj(v - d[y], x), C = !e.middlewareData.shift, S = I, P = E, null != (t = e.middlewareData.shift) && t.enabled.x && (P = x), null != (r = e.middlewareData.shift) && r.enabled.y && (S = w), C && !p && (R = tO(d.left, 0), N = tO(d.right, 0), j = tO(d.top, 0), O = tO(d.bottom, 0), h ? P = v - 2 * (0 !== R || 0 !== N ? R + N : tO(d.left, d.right)) : S = g - 2 * (0 !== j || 0 !== O ? j + O : tO(d.top, d.bottom))), [4, u(eK(eS({}, e), {
                                                availableWidth: P,
                                                availableHeight: S
                                            }))];
                                        case 5:
                                            return T.sent(), [4, a.getDimensions(s.floating)];
                                        case 6:
                                            if (A = T.sent(), v !== A.width || g !== A.height) return [2, {
                                                reset: {
                                                    rects: !0
                                                }
                                            }];
                                            return [2, {}]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                nY = function(e, t) {
                    var n;
                    return eK(eS({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return ee(function() {
                                var t, r, i, o, a, s, l;
                                return ea(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            switch (t = e.rects, o = void 0 === (i = (r = tM(n, e)).strategy) ? "referenceHidden" : i, a = eP(r, ["strategy"]), o) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, tJ(e, eK(eS({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: s = tQ(c.sent(), t.reference),
                                                    referenceHidden: t0(s)
                                                }
                                            }];
                                        case 3:
                                            return [4, tJ(e, eK(eS({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: l = tQ(c.sent(), t.floating),
                                                    escaped: t0(l)
                                                }
                                            }];
                                        case 5:
                                            return [2, {}];
                                        case 6:
                                            return [2]
                                    }
                                })
                            })()
                        }
                    })), {
                        options: [e, t]
                    })
                },
                n$ = function(e, t) {
                    return eK(eS({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                i = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? nk({
                                element: r.current,
                                padding: i
                            }).fn(t) : {} : r ? nk({
                                element: r,
                                padding: i
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                };

            function nK(e) {
                var t, n, r = (t = e, (n = H.forwardRef(function(e, t) {
                        var n = e.children,
                            r = eP(e, ["children"]);
                        if (H.isValidElement(n)) {
                            var i, o, a, s, l, c = (l = (s = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                u = function(e, t) {
                                    var n = eS({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            o = t[r];
                                        /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            o.apply(void 0, eh(t)), i.apply(void 0, eh(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = eS({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                    }(r);
                                    return eS({}, e, n)
                                }(r, n.props);
                            return n.type !== H.Fragment && (u.ref = t ? e2(t, c) : c), H.cloneElement(n, u)
                        }
                        return H.Children.count(n) > 1 ? H.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = H.forwardRef(function(e, t) {
                        var n = e.children,
                            i = eP(e, ["children"]),
                            o = H.Children.toArray(n),
                            a = o.find(nJ);
                        if (a) {
                            var s = a.props.children,
                                l = o.map(function(e) {
                                    return e !== a ? e : H.Children.count(s) > 1 ? H.Children.only(null) : H.isValidElement(s) ? s.props.children : null
                                });
                            return (0, F.jsx)(r, eK(eS({}, i), {
                                ref: t,
                                children: H.isValidElement(s) ? H.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, F.jsx)(r, eK(eS({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var nZ = Symbol("radix.slottable");

            function nJ(e) {
                return H.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === nZ
            }
            var nQ = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = nK("Primitive.".concat(t)),
                        r = H.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = eP(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, F.jsx)(a, eK(eS({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), eK(eS({}, e), eC({}, t, r))
                }, {}),
                n0 = H.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        i = e.height,
                        o = eP(e, ["children", "width", "height"]);
                    return (0, F.jsx)(nQ.svg, eK(eS({}, o), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === i ? 5 : i,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, F.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function n1(e) {
                var t = H.useRef(e);
                return H.useEffect(function() {
                    t.current = e
                }), H.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(eh(r)))
                    }
                }, [])
            }
            n0.displayName = "Arrow";
            var n2 = "Popper",
                n4 = eo(tw(n2), 2),
                n5 = n4[0],
                n3 = n4[1],
                n8 = eo(n5(n2), 2),
                n7 = n8[0],
                n6 = n8[1],
                n9 = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = eo(H.useState(null), 2),
                        i = r[0],
                        o = r[1];
                    return (0, F.jsx)(n7, {
                        scope: t,
                        anchor: i,
                        onAnchorChange: o,
                        children: n
                    })
                };
            n9.displayName = n2;
            var re = "PopperAnchor",
                rt = H.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        i = eP(e, ["__scopePopper", "virtualRef"]),
                        o = n6(re, n),
                        a = H.useRef(null),
                        s = e4(t, a);
                    return H.useEffect(function() {
                        o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, F.jsx)(nQ.div, eK(eS({}, i), {
                        ref: s
                    }))
                });
            rt.displayName = re;
            var rn = "PopperContent",
                rr = eo(n5(rn), 2),
                ri = rr[0],
                ro = rr[1],
                ra = H.forwardRef(function(e, t) {
                    var n, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x, I, E, C, S, P, R, N, j, O, A, T, _, k, L, M, D, z, U, W, B, V, G, X, q, Y, $, K, Z, J, Q, ee, et, en, er, ei, ea = e.__scopePopper,
                        es = e.side,
                        el = e.sideOffset,
                        ec = e.align,
                        eu = void 0 === ec ? "center" : ec,
                        ed = e.alignOffset,
                        ef = e.arrowPadding,
                        ep = e.avoidCollisions,
                        em = void 0 === ep || ep,
                        ev = e.collisionBoundary,
                        eg = void 0 === ev ? [] : ev,
                        eb = e.collisionPadding,
                        ey = void 0 === eb ? 0 : eb,
                        ew = e.sticky,
                        ex = e.hideWhenDetached,
                        eI = e.updatePositionStrategy,
                        eE = void 0 === eI ? "optimized" : eI,
                        eR = e.onPlaced,
                        eN = eP(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        ej = n6(rn, ea),
                        eO = eo(H.useState(null), 2),
                        eA = eO[0],
                        eT = eO[1],
                        e_ = e4(t, function(e) {
                            return eT(e)
                        }),
                        ek = eo(H.useState(null), 2),
                        eL = ek[0],
                        eM = ek[1],
                        eD = (r = (n = eo(H.useState(void 0), 2))[0], i = n[1], tS(function() {
                            if (eL) {
                                i({
                                    width: eL.offsetWidth,
                                    height: eL.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var o = r.borderBoxSize,
                                                a = Array.isArray(o) ? o[0] : o;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = eL.offsetWidth, n = eL.offsetHeight;
                                        i({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(eL, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(eL)
                                    }
                            }
                            i(void 0)
                        }, [eL]), r),
                        eF = null != (Z = null == eD ? void 0 : eD.width) ? Z : 0,
                        ez = null != (J = null == eD ? void 0 : eD.height) ? J : 0,
                        eU = "number" == typeof ey ? ey : eS({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, ey),
                        eW = Array.isArray(eg) ? eg : [eg],
                        eB = eW.length > 0,
                        eV = {
                            padding: eU,
                            boundary: eW.filter(ru),
                            altBoundary: eB
                        },
                        eG = (s = void 0 === (a = (o = {
                            strategy: "fixed",
                            placement: (void 0 === es ? "bottom" : es) + ("center" !== eu ? "-" + eu : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return n_.apply(void 0, eh(t).concat([{
                                    animationFrame: "always" === eE
                                }]))
                            },
                            elements: {
                                reference: ej.anchor
                            },
                            middleware: [nV({
                                mainAxis: (void 0 === el ? 0 : el) + ez,
                                alignmentAxis: void 0 === ed ? 0 : ed
                            }), em && nG(eS({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === ew ? "partial" : ew) ? nH() : void 0
                            }, eV)), em && nX(eS({}, eV)), nq(eK(eS({}, eV), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        i = e.availableHeight,
                                        o = n.reference,
                                        a = o.width,
                                        s = o.height,
                                        l = t.floating.style;
                                    l.setProperty("--radix-popper-available-width", "".concat(r, "px")), l.setProperty("--radix-popper-available-height", "".concat(i, "px")), l.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), l.setProperty("--radix-popper-anchor-height", "".concat(s, "px"))
                                }
                            })), eL && n$({
                                element: eL,
                                padding: void 0 === ef ? 0 : ef
                            }), rd({
                                arrowWidth: eF,
                                arrowHeight: ez
                            }), void 0 !== ex && ex && nY(eS({
                                strategy: "referenceHidden"
                            }, eV))]
                        }).placement) ? "bottom" : a, c = void 0 === (l = o.strategy) ? "absolute" : l, d = void 0 === (u = o.middleware) ? [] : u, f = o.platform, m = (h = void 0 === (p = o.elements) ? {} : p).reference, v = h.floating, b = void 0 === (g = o.transform) || g, y = o.whileElementsMounted, w = o.open, I = (x = eo(H.useState({
                            x: 0,
                            y: 0,
                            strategy: c,
                            placement: s,
                            middlewareData: {},
                            isPositioned: !1
                        }), 2))[0], E = x[1], S = (C = eo(H.useState(d), 2))[0], P = C[1], nz(S, d) || P(d), N = (R = eo(H.useState(null), 2))[0], j = R[1], A = (O = eo(H.useState(null), 2))[0], T = O[1], _ = H.useCallback(function(e) {
                            e !== D.current && (D.current = e, j(e))
                        }, []), k = H.useCallback(function(e) {
                            e !== z.current && (z.current = e, T(e))
                        }, []), L = m || N, M = v || A, D = H.useRef(null), z = H.useRef(null), U = H.useRef(I), W = null != y, B = nB(y), V = nB(f), G = nB(w), X = H.useCallback(function() {
                            if (D.current && z.current) {
                                var e = {
                                    placement: s,
                                    strategy: c,
                                    middleware: S
                                };
                                V.current && (e.platform = V.current), nL(D.current, z.current, e).then(function(e) {
                                    var t = eK(eS({}, e), {
                                        isPositioned: !1 !== G.current
                                    });
                                    q.current && !nz(U.current, t) && (U.current = t, nM.flushSync(function() {
                                        E(t)
                                    }))
                                })
                            }
                        }, [S, s, c, V, G]), nF(function() {
                            !1 === w && U.current.isPositioned && (U.current.isPositioned = !1, E(function(e) {
                                return eK(eS({}, e), {
                                    isPositioned: !1
                                })
                            }))
                        }, [w]), q = H.useRef(!1), nF(function() {
                            return q.current = !0,
                                function() {
                                    q.current = !1
                                }
                        }, []), nF(function() {
                            if (L && (D.current = L), M && (z.current = M), L && M) {
                                if (B.current) return B.current(L, M, X);
                                X()
                            }
                        }, [L, M, X, B, W]), Y = H.useMemo(function() {
                            return {
                                reference: D,
                                floating: z,
                                setReference: _,
                                setFloating: k
                            }
                        }, [_, k]), $ = H.useMemo(function() {
                            return {
                                reference: L,
                                floating: M
                            }
                        }, [L, M]), K = H.useMemo(function() {
                            var e = {
                                position: c,
                                left: 0,
                                top: 0
                            };
                            if (!$.floating) return e;
                            var t = nW($.floating, I.x),
                                n = nW($.floating, I.y);
                            return b ? eS(eK(eS({}, e), {
                                transform: "translate(" + t + "px, " + n + "px)"
                            }), nU($.floating) >= 1.5 && {
                                willChange: "transform"
                            }) : {
                                position: c,
                                left: t,
                                top: n
                            }
                        }, [c, b, $.floating, I.x, I.y]), H.useMemo(function() {
                            return eK(eS({}, I), {
                                update: X,
                                refs: Y,
                                elements: $,
                                floatingStyles: K
                            })
                        }, [I, X, Y, $, K])),
                        eH = eG.refs,
                        eX = eG.floatingStyles,
                        eq = eG.placement,
                        eY = eG.isPositioned,
                        e$ = eG.middlewareData,
                        eZ = eo(rf(eq), 2),
                        eJ = eZ[0],
                        eQ = eZ[1],
                        e0 = n1(eR);
                    tS(function() {
                        eY && (null == e0 || e0())
                    }, [eY, e0]);
                    var e1 = null == (Q = e$.arrow) ? void 0 : Q.x,
                        e2 = null == (ee = e$.arrow) ? void 0 : ee.y,
                        e5 = (null == (et = e$.arrow) ? void 0 : et.centerOffset) !== 0,
                        e3 = eo(H.useState(), 2),
                        e8 = e3[0],
                        e7 = e3[1];
                    return tS(function() {
                        eA && e7(window.getComputedStyle(eA).zIndex)
                    }, [eA]), (0, F.jsx)("div", {
                        ref: eH.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: eS(eK(eS({}, eX), eC({
                            transform: eY ? eX.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: e8
                        }, "--radix-popper-transform-origin", [null == (en = e$.transformOrigin) ? void 0 : en.x, null == (er = e$.transformOrigin) ? void 0 : er.y].join(" "))), (null == (ei = e$.hide) ? void 0 : ei.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, F.jsx)(ri, {
                            scope: ea,
                            placedSide: eJ,
                            onArrowChange: eM,
                            arrowX: e1,
                            arrowY: e2,
                            shouldHideArrow: e5,
                            children: (0, F.jsx)(nQ.div, eK(eS({
                                "data-side": eJ,
                                "data-align": eQ
                            }, eN), {
                                ref: e_,
                                style: eK(eS({}, eN.style), {
                                    animation: eY ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            ra.displayName = rn;
            var rs = "PopperArrow",
                rl = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                rc = H.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        i = eP(e, ["__scopePopper"]),
                        o = ro(rs, r),
                        a = rl[o.placedSide];
                    return (0, F.jsx)("span", {
                        ref: o.onArrowChange,
                        style: (eC(n = {
                            position: "absolute",
                            left: o.arrowX,
                            top: o.arrowY
                        }, a, 0), eC(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [o.placedSide]), eC(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [o.placedSide]), eC(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, F.jsx)(n0, eK(eS({}, i), {
                            ref: t,
                            style: eK(eS({}, i.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function ru(e) {
                return null !== e
            }
            rc.displayName = rs;
            var rd = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, i, o, a, s = t.placement,
                            l = t.rects,
                            c = t.middlewareData,
                            u = (null == (i = c.arrow) ? void 0 : i.centerOffset) !== 0,
                            d = u ? 0 : e.arrowWidth,
                            f = u ? 0 : e.arrowHeight,
                            p = eo(rf(s), 2),
                            h = p[0],
                            m = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [p[1]],
                            v = (null != (n = null == (o = c.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (a = c.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
                            b = "",
                            y = "";
                        return "bottom" === h ? (b = u ? m : "".concat(v, "px"), y = "".concat(-f, "px")) : "top" === h ? (b = u ? m : "".concat(v, "px"), y = "".concat(l.floating.height + f, "px")) : "right" === h ? (b = "".concat(-f, "px"), y = u ? m : "".concat(g, "px")) : "left" === h && (b = "".concat(l.floating.width + f, "px"), y = u ? m : "".concat(g, "px")), {
                            data: {
                                x: b,
                                y: y
                            }
                        }
                    }
                }
            };

            function rf(e) {
                var t = eo(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var rp = H.forwardRef(function(e, t) {
                var n, r, i = e.container,
                    o = eP(e, ["container"]),
                    a = eo(H.useState(!1), 2),
                    s = a[0],
                    l = a[1];
                tS(function() {
                    return l(!0)
                }, []);
                var c = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return c ? nD().createPortal((0, F.jsx)(nQ.div, eK(eS({}, o), {
                    ref: t
                })), c) : null
            });
            rp.displayName = "Portal";
            var rh = function(e) {
                var t, n, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b = e.present,
                    y = e.children,
                    w = (t = b, o = (i = eo(H.useState(), 2))[0], a = i[1], s = H.useRef({}), l = H.useRef(t), c = H.useRef("none"), d = (u = eo((n = t ? "mounted" : "unmounted", r = {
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
                    }, H.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], H.useEffect(function() {
                        var e = rm(s.current);
                        c.current = "mounted" === d ? e : "none"
                    }, [d]), tS(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = c.current,
                                i = rm(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), tS(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = rm(s.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (c.current = rm(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: H.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    x = "function" == typeof y ? y({
                        present: w.isPresent
                    }) : H.Children.only(y),
                    I = e4(w.ref, (g = (v = null == (h = Object.getOwnPropertyDescriptor((p = x).props, "ref")) ? void 0 : h.get) && "isReactWarning" in v && v.isReactWarning) ? p.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof y || w.isPresent ? H.cloneElement(x, {
                    ref: I
                }) : null
            };

            function rm(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            rh.displayName = "Presence";
            var rv = new WeakMap,
                rg = new WeakMap,
                rb = {},
                ry = 0,
                rw = function(e) {
                    return e && (e.host || rw(e.parentNode))
                },
                rx = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = rw(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    rb[n] || (rb[n] = new WeakMap);
                    var o = rb[n],
                        a = [],
                        s = new Set,
                        l = new Set(i),
                        c = function(e) {
                            !e || s.has(e) || (s.add(e), c(e.parentNode))
                        };
                    i.forEach(c);
                    var u = function(e) {
                        !e || l.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (s.has(e)) u(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    l = (rv.get(e) || 0) + 1,
                                    c = (o.get(e) || 0) + 1;
                                rv.set(e, l), o.set(e, c), a.push(e), 1 === l && i && rg.set(e, !0), 1 === c && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return u(t), s.clear(), ry++,
                        function() {
                            a.forEach(function(e) {
                                var t = rv.get(e) - 1,
                                    i = o.get(e) - 1;
                                rv.set(e, t), o.set(e, i), t || (rg.has(e) || e.removeAttribute(r), rg.delete(e)), i || e.removeAttribute(n)
                            }), --ry || (rv = new WeakMap, rv = new WeakMap, rg = new WeakMap, rb = {})
                        }
                },
                rI = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), rx(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                rE = function() {
                    return (rE = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function rC(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var rS = "right-scroll-bar-position",
                rP = "width-before-scroll-bar";

            function rR(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var rN = "u" > typeof window ? H.useLayoutEffect : H.useEffect,
                rj = new WeakMap,
                rO = (void 0 === v && (v = {}), (void 0 === g && (g = function(e) {
                    return e
                }), b = [], y = !1, w = {
                    read: function() {
                        if (y) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return b.length ? b[b.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = g(e, y);
                        return b.push(t),
                            function() {
                                b = b.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (y = !0; b.length;) {
                            var t = b;
                            b = [], t.forEach(e)
                        }
                        b = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return b
                            }
                        }
                    },
                    assignMedium: function(e) {
                        y = !0;
                        var t = [];
                        if (b.length) {
                            var n = b;
                            b = [], n.forEach(e), t = b
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), b = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), b
                            }
                        }
                    }
                }).options = rE({
                    async: !0,
                    ssr: !1
                }, v), w),
                rA = function() {},
                rT = H.forwardRef(function(e, t) {
                    var n, r, i, o, a = H.useRef(null),
                        s = H.useState({
                            onScrollCapture: rA,
                            onWheelCapture: rA,
                            onTouchMoveCapture: rA
                        }),
                        l = s[0],
                        c = s[1],
                        u = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        p = e.removeScrollBar,
                        h = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        g = e.noRelative,
                        b = e.noIsolation,
                        y = e.inert,
                        w = e.allowPinchZoom,
                        x = e.as,
                        I = e.gapMode,
                        E = rC(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        C = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return rR(t, e)
                            })
                        }, (i = (0, H.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return i.value
                                    },
                                    set current(value) {
                                        var e = i.value;
                                        e !== value && (i.value = value, i.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, o = i.facade, rN(function() {
                            var e = rj.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || rR(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || rR(e, i)
                                })
                            }
                            rj.set(o, n)
                        }, [n]), o),
                        S = rE(rE({}, E), l);
                    return H.createElement(H.Fragment, null, h && H.createElement(v, {
                        sideCar: rO,
                        removeScrollBar: p,
                        shards: m,
                        noRelative: g,
                        noIsolation: b,
                        inert: y,
                        setCallbacks: c,
                        allowPinchZoom: !!w,
                        lockRef: a,
                        gapMode: I
                    }), u ? H.cloneElement(H.Children.only(d), rE(rE({}, S), {
                        ref: C
                    })) : H.createElement(void 0 === x ? "div" : x, rE({}, S, {
                        className: f,
                        ref: C
                    }), d))
                });
            rT.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, rT.classNames = {
                fullWidth: rP,
                zeroRight: rS
            };
            var r_ = function(e) {
                var t = e.sideCar,
                    n = rC(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return H.createElement(r, rE({}, n))
            };
            r_.isSideCarExport = !0;
            var rk = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = M || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var i, o;
                                (i = t).styleSheet ? i.styleSheet.cssText = r : i.appendChild(document.createTextNode(r)), o = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(o)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                rL = function() {
                    var e = rk();
                    return function(t, n) {
                        H.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                rM = function() {
                    var e = rL();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                rD = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                rF = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                rz = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [rF(n), rF(r), rF(i)]
                },
                rU = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return rD;
                    var t = rz(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                rW = rM(),
                rB = "data-scroll-locked",
                rV = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(rB, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(rS, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(rP, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(rS, " .").concat(rS, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rP, " .").concat(rP, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(rB, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                rG = function() {
                    var e = parseInt(document.body.getAttribute(rB) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                rH = function() {
                    H.useEffect(function() {
                        return document.body.setAttribute(rB, (rG() + 1).toString()),
                            function() {
                                var e = rG() - 1;
                                e <= 0 ? document.body.removeAttribute(rB) : document.body.setAttribute(rB, e.toString())
                            }
                    }, [])
                },
                rX = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    rH();
                    var o = H.useMemo(function() {
                        return rU(i)
                    }, [i]);
                    return H.createElement(rW, {
                        styles: rV(o, !t, i, n ? "" : "!important")
                    })
                },
                rq = !1;
            if ("u" > typeof window) try {
                var rY = Object.defineProperty({}, "passive", {
                    get: function() {
                        return rq = !0, !0
                    }
                });
                window.addEventListener("test", rY, rY), window.removeEventListener("test", rY, rY)
            } catch (e) {
                rq = !1
            }
            var r$ = !!rq && {
                    passive: !1
                },
                rK = function(e, t) {
                    if (!V(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                rZ = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && V(r, ShadowRoot) && (r = r.host), rJ(e, r)) {
                            var i = rQ(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                rJ = function(e, t) {
                    return "v" === e ? rK(t, "overflowY") : rK(t, "overflowX")
                },
                rQ = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                r0 = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        s = a * r,
                        l = n.target,
                        c = t.contains(l),
                        u = !1,
                        d = s > 0,
                        f = 0,
                        p = 0;
                    do {
                        if (!l) break;
                        var h = rQ(e, l),
                            m = h[0],
                            v = h[1] - h[2] - a * m;
                        (m || v) && rJ(e, l) && (f += v, p += m);
                        var g = l.parentNode;
                        l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!c && l !== document.body || c && (t.contains(l) || t === l));
                    return d && (i && 1 > Math.abs(f) || !i && s > f) ? u = !0 : !d && (i && 1 > Math.abs(p) || !i && -s > p) && (u = !0), u
                },
                r1 = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                r2 = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                r4 = function(e) {
                    return e && "current" in e ? e.current : e
                },
                r5 = 0,
                r3 = [],
                r8 = (x = function(e) {
                    var t = H.useRef([]),
                        n = H.useRef([0, 0]),
                        r = H.useRef(),
                        i = H.useState(r5++)[0],
                        o = H.useState(rM)[0],
                        a = H.useRef(e);
                    H.useEffect(function() {
                        a.current = e
                    }, [e]), H.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(r4), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(i))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(i)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(i))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var s = H.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = r1(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - o[0],
                                c = "deltaY" in e ? e.deltaY : s[1] - o[1],
                                u = e.target,
                                d = Math.abs(l) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === u.type) return !1;
                            var f = rZ(d, u);
                            if (!f) return !0;
                            if (f ? i = d : (i = "v" === d ? "h" : "v", f = rZ(d, u)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (l || c) && (r.current = i), !i) return !0;
                            var p = r.current || i;
                            return r0(p, t, e, "h" === p ? l : c, !0)
                        }, []),
                        l = H.useCallback(function(e) {
                            if (r3.length && r3[r3.length - 1] === o) {
                                var n = "deltaY" in e ? r2(e) : r1(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(r4).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? s(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = H.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) V(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        u = H.useCallback(function(e) {
                            n.current = r1(e), r.current = void 0
                        }, []),
                        d = H.useCallback(function(t) {
                            c(t.type, r2(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        f = H.useCallback(function(t) {
                            c(t.type, r1(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    H.useEffect(function() {
                        return r3.push(o), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", l, r$), document.addEventListener("touchmove", l, r$), document.addEventListener("touchstart", u, r$),
                            function() {
                                r3 = r3.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", l, r$), document.removeEventListener("touchmove", l, r$), document.removeEventListener("touchstart", u, r$)
                            }
                    }, []);
                    var p = e.removeScrollBar,
                        h = e.inert;
                    return H.createElement(H.Fragment, null, h ? H.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, p ? H.createElement(rX, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, rO.useMedium(x), r_),
                r7 = H.forwardRef(function(e, t) {
                    return H.createElement(rT, rE({}, e, {
                        ref: t,
                        sideCar: r8
                    }))
                });
            r7.classNames = rT.classNames;
            var r6 = "Popover",
                r9 = eo(tw(r6, [n3]), 2),
                ie = r9[0];
            r9[1];
            var it = n3(),
                ir = eo(ie(r6), 2),
                ii = ir[0],
                io = ir[1],
                ia = function(e) {
                    var t, n, r, i, o, a, s, l, c, u, d, f, p, h, m, v, g, b, y, w, x = e.__scopePopover,
                        I = e.children,
                        E = e.open,
                        C = e.defaultOpen,
                        S = e.onOpenChange,
                        P = e.modal,
                        R = it(x),
                        N = H.useRef(null),
                        j = eo(H.useState(!1), 2),
                        O = j[0],
                        A = j[1],
                        T = eo((c = (l = {
                            prop: E,
                            defaultProp: C,
                            onChange: S
                        }).prop, p = (f = eo((n = (t = {
                            defaultProp: l.defaultProp,
                            onChange: d = void 0 === (u = l.onChange) ? function() {} : u
                        }).defaultProp, r = t.onChange, o = eo(i = H.useState(n), 1)[0], a = H.useRef(o), s = n1(r), H.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], h = f[1], v = (m = void 0 !== c) ? c : p, g = n1(d), [v, H.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && g(t)
                            } else h(e)
                        }, [m, c, h, g])]), 2),
                        _ = T[0],
                        k = T[1];
                    return (0, F.jsx)(n9, eK(eS({}, R), {
                        children: (0, F.jsx)(ii, {
                            scope: x,
                            contentId: (y = (b = eo(H.useState(tP()), 2))[0], w = b[1], tS(function() {
                                w(function(e) {
                                    return null != e ? e : String(tR++)
                                })
                            }, [void 0]), y ? "radix-".concat(y) : ""),
                            triggerRef: N,
                            open: void 0 !== _ && _,
                            onOpenChange: k,
                            onOpenToggle: H.useCallback(function() {
                                return k(function(e) {
                                    return !e
                                })
                            }, [k]),
                            hasCustomAnchor: O,
                            onCustomAnchorAdd: H.useCallback(function() {
                                return A(!0)
                            }, []),
                            onCustomAnchorRemove: H.useCallback(function() {
                                return A(!1)
                            }, []),
                            modal: void 0 !== P && P,
                            children: I
                        })
                    }))
                };
            ia.displayName = r6;
            var is = "PopoverAnchor",
                il = H.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = eP(e, ["__scopePopover"]),
                        i = io(is, n),
                        o = it(n),
                        a = i.onCustomAnchorAdd,
                        s = i.onCustomAnchorRemove;
                    return H.useEffect(function() {
                        return a(),
                            function() {
                                return s()
                            }
                    }, [a, s]), (0, F.jsx)(rt, eK(eS({}, o, r), {
                        ref: t
                    }))
                });
            il.displayName = is;
            var ic = "PopoverTrigger";
            H.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = eP(e, ["__scopePopover"]),
                    i = io(ic, n),
                    o = it(n),
                    a = e4(t, i.triggerRef),
                    s = (0, F.jsx)(nQ.button, eK(eS({
                        type: "button",
                        "aria-haspopup": "dialog",
                        "aria-expanded": i.open,
                        "aria-controls": i.contentId,
                        "data-state": iE(i.open)
                    }, r), {
                        ref: a,
                        onClick: ty(e.onClick, i.onOpenToggle)
                    }));
                return i.hasCustomAnchor ? s : (0, F.jsx)(rt, eK(eS({
                    asChild: !0
                }, o), {
                    children: s
                }))
            }).displayName = ic;
            var iu = "PopoverPortal",
                id = eo(ie(iu, {
                    forceMount: void 0
                }), 2),
                ip = id[0],
                ih = id[1],
                im = function(e) {
                    var t = e.__scopePopover,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = io(iu, t);
                    return (0, F.jsx)(ip, {
                        scope: t,
                        forceMount: n,
                        children: (0, F.jsx)(rh, {
                            present: n || o.open,
                            children: (0, F.jsx)(rp, {
                                asChild: !0,
                                container: i,
                                children: r
                            })
                        })
                    })
                };
            im.displayName = iu;
            var iv = "PopoverContent",
                ig = H.forwardRef(function(e, t) {
                    var n = ih(iv, e.__scopePopover),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = eP(e, ["forceMount"]),
                        a = io(iv, e.__scopePopover);
                    return (0, F.jsx)(rh, {
                        present: i || a.open,
                        children: a.modal ? (0, F.jsx)(iy, eK(eS({}, o), {
                            ref: t
                        })) : (0, F.jsx)(iw, eK(eS({}, o), {
                            ref: t
                        }))
                    })
                });
            ig.displayName = iv;
            var ib = nK("PopoverContent.RemoveScroll"),
                iy = H.forwardRef(function(e, t) {
                    var n = io(iv, e.__scopePopover),
                        r = H.useRef(null),
                        i = e4(t, r),
                        o = H.useRef(!1);
                    return H.useEffect(function() {
                        var e = r.current;
                        if (e) return rI(e)
                    }, []), (0, F.jsx)(r7, {
                        as: ib,
                        allowPinchZoom: !0,
                        children: (0, F.jsx)(ix, eK(eS({}, e), {
                            ref: i,
                            trapFocus: n.open,
                            disableOutsidePointerEvents: !0,
                            onCloseAutoFocus: ty(e.onCloseAutoFocus, function(e) {
                                var t;
                                e.preventDefault(), o.current || null == (t = n.triggerRef.current) || t.focus()
                            }),
                            onPointerDownOutside: ty(e.onPointerDownOutside, function(e) {
                                var t = e.detail.originalEvent,
                                    n = 0 === t.button && !0 === t.ctrlKey;
                                o.current = 2 === t.button || n
                            }, {
                                checkForDefaultPrevented: !1
                            }),
                            onFocusOutside: ty(e.onFocusOutside, function(e) {
                                return e.preventDefault()
                            }, {
                                checkForDefaultPrevented: !1
                            })
                        }))
                    })
                }),
                iw = H.forwardRef(function(e, t) {
                    var n = io(iv, e.__scopePopover),
                        r = H.useRef(!1),
                        i = H.useRef(!1);
                    return (0, F.jsx)(ix, eK(eS({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var o, a;
                            null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var o, a, s = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(s)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                ix = H.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = e.disableOutsidePointerEvents,
                        s = e.onEscapeKeyDown,
                        l = e.onPointerDownOutside,
                        c = e.onFocusOutside,
                        u = e.onInteractOutside,
                        d = eP(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                        f = io(iv, n),
                        p = it(n);
                    return (0, tE.useFocusGuards)(), (0, F.jsx)(tC.FocusScope, {
                        asChild: !0,
                        loop: !0,
                        trapped: r,
                        onMountAutoFocus: i,
                        onUnmountAutoFocus: o,
                        children: (0, F.jsx)(tI.DismissableLayer, {
                            asChild: !0,
                            disableOutsidePointerEvents: a,
                            onInteractOutside: u,
                            onEscapeKeyDown: s,
                            onPointerDownOutside: l,
                            onFocusOutside: c,
                            onDismiss: function() {
                                return f.onOpenChange(!1)
                            },
                            children: (0, F.jsx)(ra, eK(eS({
                                "data-state": iE(f.open),
                                role: "dialog",
                                id: f.contentId
                            }, p, d), {
                                ref: t,
                                style: eS({}, d.style, {
                                    "--radix-popover-content-transform-origin": "var(--radix-popper-transform-origin)",
                                    "--radix-popover-content-available-width": "var(--radix-popper-available-width)",
                                    "--radix-popover-content-available-height": "var(--radix-popper-available-height)",
                                    "--radix-popover-trigger-width": "var(--radix-popper-anchor-width)",
                                    "--radix-popover-trigger-height": "var(--radix-popper-anchor-height)"
                                })
                            }))
                        })
                    })
                }),
                iI = "PopoverClose";

            function iE(e) {
                return e ? "open" : "closed"
            }
            H.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = eP(e, ["__scopePopover"]),
                    i = io(iI, n);
                return (0, F.jsx)(nQ.button, eK(eS({
                    type: "button"
                }, r), {
                    ref: t,
                    onClick: ty(e.onClick, function() {
                        return i.onOpenChange(!1)
                    })
                }))
            }).displayName = iI, H.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = eP(e, ["__scopePopover"]),
                    i = it(n);
                return (0, F.jsx)(rc, eK(eS({}, i, r), {
                    ref: t
                }))
            }).displayName = "PopoverArrow";
            var iC = function(e) {
                var t, n, r, i, o, a, s = null != (t = null == (r = (i = window).matchMedia) || null == (n = r.call(i, "(pointer: coarse)")) ? void 0 : n.matches) && t,
                    l = null == (o = document.activeElement) ? void 0 : o.matches(":focus-visible");
                if (s && !l) return void e.preventDefault();
                var c = null == (a = e.currentTarget) ? void 0 : a.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
                c && (e.preventDefault(), c.focus())
            };

            function iS(e) {
                var t = e.open,
                    n = e.defaultOpen,
                    r = e.onOpenChange,
                    i = e.children;
                return H.createElement(ia, {
                    open: t,
                    defaultOpen: n,
                    onOpenChange: r
                }, i)
            }

            function iP(e) {
                var t = e.side,
                    n = e.align,
                    r = e.sideOffset,
                    i = e.className,
                    o = e.children,
                    a = e.ariaLabel,
                    s = e.onOpenAutoFocus,
                    l = eP(e, ["side", "align", "sideOffset", "className", "children", "ariaLabel", "onOpenAutoFocus"]);
                return H.createElement(im, null, H.createElement(ig, eK(eS({
                    side: void 0 === t ? "bottom" : t,
                    align: void 0 === n ? "center" : n,
                    sideOffset: void 0 === r ? 4 : r
                }, l), {
                    "aria-label": null != a ? a : l["aria-label"],
                    onOpenAutoFocus: null != s ? s : iC,
                    className: eE("foundation-web-portal-zindex", i)
                }), o))
            }

            function iR(e) {
                var t = e.asChild,
                    n = e.className,
                    r = e.children;
                return H.createElement(il, {
                    asChild: t,
                    className: n
                }, r)
            }
            var iN = function(e) {
                    var t = e.trigger,
                        n = e.content,
                        r = e.dropdownWidth,
                        i = e.ariaLabel,
                        o = eo((0, H.useState)(!1), 2),
                        a = o[0],
                        s = o[1],
                        l = (0, H.useRef)(null),
                        c = (0, H.useRef)(null),
                        u = (0, H.useCallback)(function() {
                            s(!0)
                        }, []),
                        d = (0, H.useCallback)(function(e) {
                            var t, n, r, i, o = e.relatedTarget;
                            null == o ? s(!1) : null != (t = null == (r = l.current) ? void 0 : r.contains(o)) && t || null != (n = null == (i = c.current) ? void 0 : i.contains(o)) && n || s(!1)
                        }, []);
                    return (0, F.jsxs)(iS, {
                        open: a,
                        onOpenChange: s,
                        children: [(0, F.jsx)(iR, {
                            asChild: !0,
                            children: (0, F.jsx)("div", {
                                ref: l,
                                onMouseEnter: u,
                                onMouseLeave: d,
                                children: t
                            })
                        }), (0, F.jsx)(iP, {
                            side: "bottom",
                            align: "center",
                            sideOffset: 0,
                            collisionPadding: 24,
                            ariaLabel: i,
                            onOpenAutoFocus: function(e) {
                                e.preventDefault()
                            },
                            children: (0, F.jsx)("div", {
                                ref: c,
                                style: {
                                    width: r
                                },
                                onMouseEnter: u,
                                onMouseLeave: d,
                                children: n
                            })
                        })]
                    })
                },
                ij = window.Roblox["core-scripts"].eventStream,
                iO = function(e, t, n) {
                    return t ? j.InGame : e && "Studio" === n ? j.InStudio : e ? j.Online : j.Offline
                },
                iA = function(e, t, n, r, i, o, a, s) {
                    var l = arguments.length > 8 && void 0 !== arguments[8] ? arguments[8] : "OpenProfile",
                        c = (0, H.useCallback)(function() {
                            var c, u;
                            return eC(u = {}, R.Context, r), eC(u, R.ContentType, N.User), eC(u, R.CollectionId, o), eC(u, R.CollectionPosition, void 0 !== a ? a + 1 : -1), eC(u, _.TotalNumberOfItems, s), eC(u, _.ActionType, l), eC(u, _.ItemId, e.id.toString()), eC(u, _.ItemPosition, t + 1), eC(u, _.PositionInTopic, t + 1), eC(u, _.RowNumber, 1), eC(u, k.Presence, iO(e.presence.isOnline, e.presence.isInGame, e.presence.lastLocation)), eC(u, k.PresenceUniverseId, null != (c = e.presence.universeId) ? c : -1), eC(u, k.FriendStatus, "friend"), eC(u, k.SourceCarousel, n), eC(u, P.HomePageSessionInfo, i), u
                        }, [e, t, i, o, a, n, r, s, l]);
                    return (0, H.useCallback)(function() {
                        var e = c();
                        (0, ij.sendEvent)({
                            name: C.ItemAction,
                            type: C.ItemAction,
                            context: r
                        }, J(eS({}, e)))
                    }, [c, r])
                },
                iT = function(e) {
                    var t, n, r, i = e.friend,
                        o = e.friendIndex,
                        a = e.isOwnUser,
                        s = e.translate,
                        l = e.canChat,
                        c = e.carouselName,
                        u = e.eventContext,
                        d = e.homePageSessionInfo,
                        f = e.sortId,
                        p = e.sortPosition,
                        h = e.totalNumberOfFriends,
                        m = "".concat(ev().websiteUrl, "/users/").concat(i.id, "/profile"),
                        v = null != (t = i.combinedName) ? t : s("Label.UnavailableFriendName"),
                        g = eI().usePresence(i.id, void 0),
                        b = null != g.gameId,
                        y = tm(b ? g.universeId : null),
                        w = b ? g.lastLocation : null,
                        x = null != w && w.length > 15 ? "".concat(w.slice(0, 15), "...") : w,
                        I = b ? "".concat(ev().websiteUrl, "/games/").concat(null != (n = g.placeId) ? n : "") : "",
                        E = iA(i, o, c, u, d, f, p, h),
                        C = iA(i, o, c, u, d, f, p, h, "OpenGameDetails");
                    return (0, F.jsx)("div", {
                        className: "friends-carousel-tile",
                        children: (0, F.jsx)(iN, {
                            ariaLabel: v,
                            trigger: (0, F.jsx)("button", {
                                type: "button",
                                className: "options-dropdown",
                                id: "friend-tile-button",
                                onClick: function() {},
                                children: (0, F.jsx)(eU, {
                                    id: i.id,
                                    displayName: v,
                                    userProfileUrl: m,
                                    userPresence: x,
                                    translate: s,
                                    hasVerifiedBadge: i.hasVerifiedBadge,
                                    isRobloxPlus: i.isRobloxPlus,
                                    sendClickEvent: E
                                })
                            }),
                            content: a ? (0, F.jsx)(tb, {
                                friend: i,
                                isInGame: b,
                                universeId: null != (r = g.universeId) ? r : 0,
                                displayName: v,
                                userProfileUrl: m,
                                userPresence: w,
                                translate: s,
                                gameUrl: I,
                                canChat: l,
                                sendGameRowClickEvent: C
                            }) : (0, F.jsx)("div", {}),
                            dropdownWidth: null == x ? 240 : null != y ? 300 : 260
                        })
                    })
                },
                i_ = "function" == typeof crypto.randomUUID,
                ik = function() {
                    var e = new Uint8Array(16);
                    crypto.getRandomValues(e);
                    var t = Array.from(e, function(e, t) {
                        return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
                    });
                    return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
                },
                iL = function(e, t, n, r, i, o, a) {
                    var s, l = (0, H.useCallback)(function(e) {
                            if (t) {
                                var s, l = e.filter(function(e) {
                                    return e < t.length
                                });
                                return eC(s = {}, R.Context, r), eC(s, R.ContentType, N.User), eC(s, R.CollectionId, o), eC(s, R.CollectionPosition, void 0 !== a ? a + 1 : -1), eC(s, A.TotalNumberOfItems, t.length), eC(s, A.ItemIds, l.map(function(e) {
                                    var n, r;
                                    return null != (n = null == (r = t[e]) ? void 0 : r.id.toString()) ? n : "-1"
                                })), eC(s, A.ItemPositions, l.map(function(e) {
                                    return e + 1
                                })), eC(s, A.PositionsInTopic, l.map(function(e) {
                                    return e + 1
                                })), eC(s, A.RowNumbers, l.map(function() {
                                    return 1
                                })), eC(s, T.Presences, l.map(function(e) {
                                    var n, r, i;
                                    return iO(null == (n = t[e]) ? void 0 : n.presence.isOnline, null == (r = t[e]) ? void 0 : r.presence.isInGame, null == (i = t[e]) ? void 0 : i.presence.lastLocation)
                                })), eC(s, T.PresenceUniverseIds, l.map(function(e) {
                                    var n, r;
                                    return null != (n = null == (r = t[e]) ? void 0 : r.presence.universeId) ? n : -1
                                })), eC(s, T.FriendStatuses, l.map(function() {
                                    return O.Friend
                                })), eC(s, T.SourceCarousel, n), eC(s, P.HomePageSessionInfo, i), eC(s, R.InteractionUuid, i_ ? crypto.randomUUID() : ik()), s
                            }
                        }, [t, i, o, a, n, r]),
                        c = (0, H.useCallback)(function(e) {
                            var t, n = l(e);
                            void 0 !== n ? (0, ij.sendEvent)({
                                name: C.ItemImpressions,
                                type: C.ItemImpressions,
                                context: r
                            }, J(eS({}, n))) : null == (t = window.EventTracker) || t.fireEvent("WebHomePageFriendsCarouselItemImpressionsUndefinedError")
                        }, [l, r]);
                    Z(e, null != (s = null == t ? void 0 : t.length) ? s : 0, c)
                },
                iM = {
                    Success: "bg-system-success",
                    Warning: "bg-system-warning",
                    Alert: "bg-system-alert",
                    Emphasis: "bg-system-emphasis",
                    Neutral: "bg-system-neutral",
                    Standard: "bg-action-standard",
                    Voice: "bg-[var(--color-extended-orange-600)]"
                },
                iD = {
                    Success: "content-system-success",
                    Warning: "content-system-warning",
                    Alert: "content-system-alert",
                    Emphasis: "content-system-emphasis",
                    Neutral: "content-system-neutral",
                    Standard: "content-[var(--color-action-standard-background)]",
                    Voice: "content-[var(--color-extended-orange-600)]"
                },
                iF = {
                    Emphasis: "content-[var(--dark-mode-content-emphasis)]",
                    Standard: "content-emphasis"
                },
                iz = {
                    XSmall: "size-100",
                    Small: "size-150",
                    Medium: "size-200",
                    Large: "size-250",
                    XLarge: "size-300"
                },
                iU = {
                    Medium: "min-width-400 height-400 text-label-small",
                    Large: "min-width-500 height-500 text-label-medium"
                },
                iW = {
                    Circle: "radius-circle",
                    Square: "radius-none"
                },
                iB = X().forwardRef(function(e, t) {
                    if ("Numeric" === e.variant) {
                        e.variant;
                        var n = e.color,
                            r = void 0 === n ? "Emphasis" : n,
                            i = e.size,
                            o = e.value,
                            a = e.className,
                            s = eP(e, ["variant", "color", "size", "value", "className"]);
                        return X().createElement("div", eK(eS({
                            ref: t
                        }, s), {
                            className: eE("foundation-web-status-indicator inline-flex justify-center items-center radius-circle", iU[void 0 === i ? "Medium" : i], iM[r], iF[r], a)
                        }), X().createElement("span", {
                            className: "padding-x-xsmall"
                        }, o))
                    }
                    e.variant;
                    var l = e.color,
                        c = void 0 === l ? "Emphasis" : l,
                        u = e.size,
                        d = void 0 === u ? "Medium" : u,
                        f = e.shape,
                        p = void 0 === f ? "Circle" : f,
                        h = e.mask,
                        m = (e.value, e.className),
                        v = e.style,
                        g = eP(e, ["variant", "color", "size", "shape", "mask", "value", "className", "style"]),
                        b = h ? "[outline:solid_3px]" : void 0;
                    return "Ring" === p ? X().createElement("div", eK(eS({
                        ref: t
                    }, g), {
                        className: eE("foundation-web-status-indicator flex justify-center items-center radius-circle", iz[d], iD[c], b, m),
                        style: h ? eK(eS({}, v), {
                            backgroundColor: h,
                            outlineColor: h
                        }) : v
                    }), X().createElement("svg", {
                        viewBox: "0 0 20 20",
                        className: "size-full"
                    }, X().createElement("path", {
                        d: "M10 20C15.5228 20 20 15.5228 20 10C20 4.47715 15.5228 0 10 0C4.47715 0 0 4.47715 0 10C0 15.5228 4.47715 20 10 20ZM10 15C12.7614 15 15 12.7614 15 10C15 7.23858 12.7614 5 10 5C7.23858 5 5 7.23858 5 10C5 12.7614 7.23858 15 10 15Z",
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor"
                    }))) : X().createElement("div", eK(eS({
                        ref: t
                    }, g), {
                        className: eE("foundation-web-status-indicator", iz[d], iM[c], iW[p], b, m),
                        style: h ? eK(eS({}, v), {
                            outlineColor: h
                        }) : v
                    }))
                });
            iB.displayName = "StatusIndicator";
            var iV = function(e) {
                    var t = e.translate,
                        n = e.badgeCount;
                    return (0, F.jsx)("div", {
                        className: "friends-carousel-tile",
                        children: (0, F.jsx)("button", {
                            type: "button",
                            id: "friend-tile-button",
                            children: (0, F.jsxs)("a", {
                                href: "/users/friends#!/friend-requests",
                                className: "flex flex-col gap-xsmall",
                                children: [(0, F.jsxs)("div", {
                                    className: "add-friends-icon-container",
                                    children: [n > 0 && (0, F.jsx)(iB, {
                                        variant: "Numeric",
                                        size: "Large",
                                        value: n > 99 ? "99+" : String(n),
                                        className: "absolute top-[var(--size-100)] right-[var(--size-100)] [z-index:1]"
                                    }), (0, F.jsx)(e0, {
                                        className: "add-friends-icon content-secondary",
                                        name: "icon-filled-plus-large",
                                        size: "XLarge"
                                    })]
                                }), (0, F.jsx)("div", {
                                    "data-testid": "friends-carousel-tile-labels",
                                    className: "max-width-2400 text-title-small text-no-wrap text-truncate-end text-align-x-center",
                                    children: t("Label.AddFriends")
                                })]
                            })
                        })
                    })
                },
                iG = function(e) {
                    var t = e.friendsList,
                        n = e.isOwnUser,
                        r = e.translate,
                        i = e.canChat,
                        o = e.carouselName,
                        a = e.eventContext,
                        s = e.homePageSessionInfo,
                        l = e.sortId,
                        c = e.sortPosition,
                        u = e.badgeCount,
                        d = e.isAddFriendsTileEnabled,
                        f = (0, H.useRef)(null),
                        p = eo((0, H.useState)(t), 2),
                        h = p[0],
                        m = p[1],
                        v = eo((0, H.useState)(!1), 2),
                        g = v[0],
                        b = v[1],
                        y = eo((0, H.useState)(null), 2),
                        w = y[0],
                        x = y[1],
                        I = (0, H.useRef)(null),
                        E = o === ey.WebHomeFriendsCarousel && d;
                    return (0, H.useEffect)(function() {
                        var e = f.current;
                        if (null != e) {
                            var t = new ResizeObserver(function() {
                                x(e.offsetWidth)
                            });
                            return t.observe(e),
                                function() {
                                    t.disconnect()
                                }
                        }
                    }, []), (0, H.useEffect)(function() {
                        var e, n, r = null != w ? w : null == (n = f.current) ? void 0 : n.offsetWidth,
                            i = null != (e = null == t ? void 0 : t.length) ? e : 0;
                        if (null != r && null != t) {
                            var o = Math.floor(r / 110);
                            b(110 * (E ? i + 1 : i) > r), m(t.slice(0, o - !!E))
                        }
                    }, [w, t, E]), iL(I, t, o, a, s, l, c), (0, F.jsx)("div", {
                        children: (0, F.jsx)("div", {
                            ref: function(e) {
                                return f.current = e, f.current
                            },
                            className: "friends-carousel-container",
                            children: null == h ? (0, F.jsx)("span", {
                                className: "spinner spinner-default"
                            }) : (0, F.jsxs)("div", {
                                ref: I,
                                className: g ? "friends-carousel-list-container" : "friends-carousel-list-container-not-full",
                                children: [E ? (0, F.jsx)(iV, {
                                    translate: r,
                                    badgeCount: u,
                                    "data-testid": "add-friends-tile"
                                }, "add-friends-tile") : null, h.map(function(e, u) {
                                    var d;
                                    return (0, F.jsx)("div", {
                                        children: (0, F.jsx)(iT, {
                                            friend: e,
                                            friendIndex: u,
                                            translate: r,
                                            isOwnUser: n,
                                            canChat: i,
                                            carouselName: o,
                                            eventContext: a,
                                            homePageSessionInfo: s,
                                            sortId: l,
                                            sortPosition: c,
                                            totalNumberOfFriends: null != (d = null == t ? void 0 : t.length) ? d : 0
                                        })
                                    }, e.id)
                                })]
                            })
                        })
                    })
                },
                iH = window.Roblox["core-scripts"].meta.user,
                iX = ev().apiGatewayUrl,
                iq = function(e) {
                    return ee(function() {
                        var t, n;
                        return ea(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    if (null == (n = null == (t = (0, iH.authenticatedUser)()) ? void 0 : t.id)) return [2, {
                                        users: [{
                                            isBlocked: !1,
                                            isBlockingViewer: !1,
                                            userId: 0
                                        }]
                                    }];
                                    return [4, eg.post({
                                        url: "".concat(iX, "/user-blocking-api/v1/users/batch-check-reciprocal-block"),
                                        withCredentials: !0
                                    }, {
                                        userIds: e,
                                        requesterId: n
                                    })];
                                case 1:
                                    return [2, r.sent().data]
                            }
                        })
                    })()
                };
            tf({
                delay: 10,
                maxSize: 50
            }, iq, function(e, t) {
                var n;
                return (null == (n = e.users.find(function(e) {
                    return e.userId === t
                })) ? void 0 : n.isBlocked) === !0
            });
            var iY = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : null,
                        n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : null;
                    return {
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(ev().apiGatewayUrl, "/access-management/v1/upsell-feature-access?featureName=").concat(e).concat(t ? "&extraParameters=".concat(t) : "").concat(n ? "&successfulActions=".concat(n) : "")
                    }
                },
                i$ = ["FriendshipNotifications", "TrustedConnectionNotifications"],
                iK = "fulfilled",
                iZ = ef().userDataStore,
                iJ = function(e) {
                    var t = e.profileUserId,
                        n = e.isOwnUser,
                        r = e.carouselName,
                        i = e.eventContext,
                        o = e.homePageSessionInfo,
                        a = e.sortId,
                        s = e.sortPosition,
                        l = e.onVisibilityResolved,
                        c = eo((0, H.useState)(null), 2),
                        u = c[0],
                        d = c[1],
                        f = eo((0, H.useState)(null), 2),
                        p = f[0],
                        h = f[1],
                        m = eo((0, H.useState)(!1), 2),
                        v = m[0],
                        g = m[1],
                        b = eo((0, H.useState)(null), 2),
                        y = b[0],
                        w = b[1],
                        x = eo((0, H.useState)(!1), 2),
                        I = x[0],
                        E = x[1],
                        C = eo((0, H.useState)(!1), 2),
                        S = C[0],
                        P = C[1],
                        R = eo((0, H.useState)({
                            isBadgeEnabled: !1,
                            isAddFriendsTileEnabledWeb: !1
                        }), 2),
                        N = R[0],
                        j = R[1],
                        O = (0, W.useTranslation)().translate;
                    return (0, H.useEffect)(function() {
                        iZ.clearUserDataStoreCache()
                    }, []), (0, H.useEffect)(function() {
                        if (I) {
                            var e = function() {
                                    return ee(function() {
                                        return ea(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, eb()];
                                                case 1:
                                                    return w(e.sent()), [3, 3];
                                                case 2:
                                                    return console.error("Error fetching friend request count:", e.sent()), [3, 3];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })()
                                },
                                t = eu().GetClient();
                            return i$.forEach(function(n) {
                                    t.Subscribe(n, e)
                                }),
                                function() {
                                    i$.forEach(function(n) {
                                        t.Unsubscribe(n, e)
                                    })
                                }
                        }
                    }, [I]), (0, H.useEffect)(function() {
                        ee(function() {
                            var e, i, o, a, s, l, c, u, f, p, m, v, b;
                            return ea(this, function(y) {
                                var x;
                                switch (y.label) {
                                    case 0:
                                        return [4, Promise.allSettled([ee(function() {
                                            var e;
                                            return ea(this, function(n) {
                                                switch (n.label) {
                                                    case 0:
                                                        return e = {
                                                            url: "".concat(ev().friendsApi, "/v1/users/").concat(t, "/friends/count"),
                                                            retryable: !0,
                                                            withCredentials: !0
                                                        }, [4, eg.get(e)];
                                                    case 1:
                                                        return [2, n.sent().data]
                                                }
                                            })
                                        })(), ee(function() {
                                            var e, r, i, o, a, s, l, c, u, d, f, p, h, m, v;
                                            return ea(this, function(g) {
                                                var b;
                                                switch (g.label) {
                                                    case 0:
                                                        return [4, Promise.all([ee(function() {
                                                            return ea(this, function(e) {
                                                                switch (e.label) {
                                                                    case 0:
                                                                        if (!n) return [2, []];
                                                                        e.label = 1;
                                                                    case 1:
                                                                        return e.trys.push([1, 3, , 4]), [4, ee(function() {
                                                                            var e;
                                                                            return ea(this, function(n) {
                                                                                switch (n.label) {
                                                                                    case 0:
                                                                                        return e = {
                                                                                            url: "".concat(ev().friendsApi, "/v1/users/").concat(t, "/friends/online"),
                                                                                            retryable: !0,
                                                                                            withCredentials: !0
                                                                                        }, [4, eg.get(e)];
                                                                                    case 1:
                                                                                        return [2, n.sent().data]
                                                                                }
                                                                            })
                                                                        })()];
                                                                    case 2:
                                                                        return [2, e.sent().data];
                                                                    case 3:
                                                                        return console.error("Error fetching online friends:", e.sent()), [2, []];
                                                                    case 4:
                                                                        return [2]
                                                                }
                                                            })
                                                        })(), ee(function() {
                                                            return ea(this, function(e) {
                                                                switch (e.label) {
                                                                    case 0:
                                                                        return e.trys.push([0, 2, , 3]), [4, ee(function() {
                                                                            var e, r;
                                                                            return ea(this, function(i) {
                                                                                switch (i.label) {
                                                                                    case 0:
                                                                                        return e = "".concat(ev().friendsApi, "/v1/users/").concat(t, "/friends/find"), r = {
                                                                                            url: n ? "".concat(e, "?userSort=1") : e,
                                                                                            retryable: !0,
                                                                                            withCredentials: !0
                                                                                        }, [4, eg.get(r)];
                                                                                    case 1:
                                                                                        return [2, i.sent().data]
                                                                                }
                                                                            })
                                                                        })()];
                                                                    case 1:
                                                                        return [2, e.sent().PageItems];
                                                                    case 2:
                                                                        return console.error("Error fetching friends:", e.sent()), [2, []];
                                                                    case 3:
                                                                        return [2]
                                                                }
                                                            })
                                                        })()])];
                                                    case 1:
                                                        r = (e = eo.apply(void 0, [g.sent(), 2]))[0], i = e[1], r.sort(function(e, t) {
                                                            return t.sortScore - e.sortScore
                                                        }), o = new Map, a = !0, s = !1, l = void 0;
                                                        try {
                                                            for (c = r[Symbol.iterator](); !(a = (u = c.next()).done); a = !0) d = u.value, o.set(d.id, d.userPresence)
                                                        } catch (e) {
                                                            s = !0, l = e
                                                        } finally {
                                                            try {
                                                                a || null == c.return || c.return()
                                                            } finally {
                                                                if (s) throw l
                                                            }
                                                        }
                                                        if (f = r.map(function(e) {
                                                                return e.id
                                                            }), p = i.filter(function(e) {
                                                                return !f.includes(e.id)
                                                            }).map(function(e) {
                                                                return e.id
                                                            }), 0 === (h = eh(f).concat(eh(p))).length) return [2, []];
                                                        return [4, (b = h, ee(function() {
                                                            var e, t;
                                                            return ea(this, function(n) {
                                                                switch (n.label) {
                                                                    case 0:
                                                                        return e = {
                                                                            url: "".concat(ev().apiGatewayUrl, "/user-profile-api/v1/user/profiles/get-profiles"),
                                                                            retryable: !0,
                                                                            withCredentials: !0
                                                                        }, t = {
                                                                            userIds: b,
                                                                            fields: ["names.combinedName", "isVerified", "hasRobloxSubscription"]
                                                                        }, [4, eg.post(e, t)];
                                                                    case 1:
                                                                        return [2, n.sent().data]
                                                                }
                                                            })
                                                        })())];
                                                    case 2:
                                                        return m = new Map(g.sent().profileDetails.map(function(e) {
                                                            return [e.userId, e]
                                                        })), v = [], h.forEach(function(e) {
                                                            var t, n, r, i, a, s, l = o.has(e),
                                                                c = {
                                                                    isOnline: l,
                                                                    isInGame: l && (null == (n = o.get(e)) ? void 0 : n.UserPresenceType) === "InGame",
                                                                    lastLocation: l ? null == (r = o.get(e)) ? void 0 : r.lastLocation : void 0,
                                                                    gameId: l ? null == (i = o.get(e)) ? void 0 : i.gameInstanceId : void 0,
                                                                    universeId: l ? null == (a = o.get(e)) ? void 0 : a.universeId : void 0,
                                                                    placeId: l ? null == (s = o.get(e)) ? void 0 : s.placeId : void 0
                                                                },
                                                                u = m.get(e);
                                                            v.push({
                                                                id: e,
                                                                combinedName: null == u ? void 0 : u.names.combinedName,
                                                                presence: c,
                                                                hasVerifiedBadge: null != (t = null == u ? void 0 : u.isVerified) && t,
                                                                isRobloxPlus: (null == u ? void 0 : u.hasRobloxSubscription) === !0
                                                            })
                                                        }), [2, v]
                                                }
                                            })
                                        })(), ee(function() {
                                            return ea(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        return [4, eg.get({
                                                            url: "".concat(ev().chatApi, "/v1/metadata"),
                                                            withCredentials: !0
                                                        })];
                                                    case 1:
                                                        return [2, {
                                                            chatEnabled: e.sent().data.isChatUserMessagesEnabled
                                                        }]
                                                }
                                            })
                                        })(), eb(), ee(function() {
                                            return ea(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        if (n) return [2, !1];
                                                        return [4, ee(function() {
                                                            var e, n;
                                                            return ea(this, function(r) {
                                                                switch (r.label) {
                                                                    case 0:
                                                                        return r.trys.push([0, 2, , 3]), [4, iq([t])];
                                                                    case 1:
                                                                        return [2, null == (e = null == (n = r.sent().users[0]) ? void 0 : n.isBlockingViewer) || e];
                                                                    case 2:
                                                                        return console.error(r.sent()), [3, 3];
                                                                    case 3:
                                                                        return [2, !0]
                                                                }
                                                            })
                                                        })()];
                                                    case 1:
                                                        if (e.sent()) return [2, !0];
                                                        return [4, ee(function() {
                                                            return ea(this, function(e) {
                                                                switch (e.label) {
                                                                    case 0:
                                                                        var n;
                                                                        return e.trys.push([0, 2, , 3]), [4, (n = [{
                                                                            name: "vieweeUserId",
                                                                            type: "UserId",
                                                                            value: "".concat(t)
                                                                        }], ee(function() {
                                                                            var e;
                                                                            return ea(this, function(t) {
                                                                                switch (t.label) {
                                                                                    case 0:
                                                                                        return e = iY("MustHideConnections", n ? btoa(JSON.stringify(n)) : null, void 0), [4, eg.get(e)];
                                                                                    case 1:
                                                                                        return [2, t.sent().data]
                                                                                }
                                                                            })
                                                                        })())];
                                                                    case 1:
                                                                        return [2, "Granted" === e.sent().access];
                                                                    case 2:
                                                                        return console.error(e.sent()), [3, 3];
                                                                    case 3:
                                                                        return [2, !0]
                                                                }
                                                            })
                                                        })()];
                                                    case 2:
                                                        return [2, e.sent()]
                                                }
                                            })
                                        })(), ee(function() {
                                            var e;
                                            return ea(this, function(t) {
                                                switch (t.label) {
                                                    case 0:
                                                        return t.trys.push([0, 2, , 3]), [4, el().getAllValuesForLayer("Social.Friends")];
                                                    case 1:
                                                        return [2, {
                                                            isBadgeEnabled: !0 === (e = t.sent()).enableNewFriendRequestsBadge,
                                                            isAddFriendsTileEnabledWeb: !0 === e.enableAddFriendsTileOnWeb
                                                        }];
                                                    case 2:
                                                        return console.error("Error fetching experimentation config:", t.sent()), [2, {
                                                            isBadgeEnabled: !1,
                                                            isAddFriendsTileEnabledWeb: !1
                                                        }];
                                                    case 3:
                                                        return [2]
                                                }
                                            })
                                        })()])];
                                    case 1:
                                        return i = (e = eo.apply(void 0, [y.sent(), 6]))[0], o = e[1], a = e[2], s = e[3], l = e[4], c = e[5], u = i.status === iK ? i.value.count : 0, f = o.status === iK ? o.value : [], p = a.status === iK && a.value.chatEnabled, m = s.status === iK ? s.value : 0, v = c.status === iK ? c.value : {
                                            isBadgeEnabled: !1,
                                            isAddFriendsTileEnabledWeb: !1
                                        }, b = l.status !== iK || l.value, d(u), h(f), g(p), w(m), j(v), E((x = v.isAddFriendsTileEnabledWeb, !b && (r !== ey.WebHomeFriendsCarousel ? 0 !== u : 0 !== u || x && 0 !== m))), P(!0), [2]
                                }
                            })
                        })().catch(function(e) {
                            console.error(e)
                        })
                    }, [t, n, r]), (0, H.useEffect)(function() {
                        S && (null == l || l(I))
                    }, [S, I, l]), I ? (0, F.jsxs)("div", {
                        className: "react-friends-carousel-container",
                        children: [(0, F.jsx)(ew, {
                            friendsCount: u,
                            translate: O,
                            profileUserId: t,
                            isOwnUser: n,
                            carouselName: r
                        }), (0, F.jsx)(iG, {
                            badgeCount: N.isBadgeEnabled && null != y ? y : 0,
                            friendsList: p,
                            translate: O,
                            isOwnUser: n,
                            canChat: v,
                            carouselName: r,
                            eventContext: i,
                            homePageSessionInfo: o,
                            sortId: a,
                            sortPosition: s,
                            isAddFriendsTileEnabled: N.isAddFriendsTileEnabledWeb
                        })]
                    }) : (0, F.jsx)("div", {
                        className: "friends-carousel-0-friends"
                    })
                },
                iQ = JSON.parse('{"P":["CommonUI.Features","Feature.PeopleList","Feature.Friends","Feature.Profile","Feature.RobloxSubscription","Feature.ProfileBadges"]}'),
                i0 = document.querySelector('meta[name="user-data"]'),
                i1 = parseInt(null != (D = null == i0 ? void 0 : i0.getAttribute("data-userid")) ? D : "", 10),
                i2 = Number.isNaN(i1) ? null : i1,
                i4 = null != (I = null == (E = /\/users\/(\d+)\//g.exec(window.location.pathname)) ? void 0 : E[1]) ? I : null,
                i5 = parseInt(null != i4 ? i4 : "", 10),
                i3 = Number.isNaN(i5) ? null : i5;
            U()(function() {
                var e = document.getElementById("friends-carousel-container");
                e && (0, W.renderWithErrorBoundary)((0, F.jsx)(B.QueryClientProvider, {
                    client: W.queryClient,
                    children: (0, F.jsx)(W.TranslationProvider, {
                        config: iQ.P,
                        children: (0, F.jsx)(iJ, {
                            profileUserId: null != i3 ? i3 : 0,
                            isOwnUser: i3 === i2,
                            carouselName: ey.WebProfileFriendsCarousel,
                            eventContext: S.UserProfile,
                            homePageSessionInfo: void 0,
                            sortId: void 0,
                            sortPosition: void 0
                        })
                    })
                }), e)
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "FriendsCarousel");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/friendsCarousel-0113b8bbcb1586fc.js.map