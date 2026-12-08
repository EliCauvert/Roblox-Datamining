;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "991d75fb-8c36-11f1-25ac-598ba678b734")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 363717, a => {
    "use strict";
    var b, c = a.i(643766),
        d = a.i(67243),
        e = a.i(59203),
        f = a.i(215680),
        g = a.i(869702),
        g = g,
        h = a.i(969492),
        i = g,
        j = g,
        k = g,
        l = g,
        m = a.i(225226),
        n = a.i(231543),
        o = a.i(130933),
        p = a.i(348134);
    a.i(785517);
    var q = (0, n.f)({
            name: "Video"
        })(function(a) {
            return {
                media: {
                    width: "100%"
                },
                header: {
                    position: "absolute",
                    top: 0,
                    left: 0,
                    width: "100%",
                    background: a.palette.media.topOverlay,
                    zIndex: 10
                }
            }
        }),
        r = (0, c.forwardRef)(function(a, b) {
            var d = a.children,
                e = a.classes,
                f = a.headerContent,
                g = a.className,
                h = (0, m.a)(a, ["children", "classes", "headerContent", "className"]),
                i = q(void 0, {
                    props: {
                        classes: (0, o.f)(e, g)
                    }
                }).classes,
                j = i.header,
                k = (0, m.a)(i, ["header"]);
            return c.default.createElement(c.Fragment, null, f && c.default.createElement("div", {
                className: j
            }, f), c.default.createElement(p.M, (0, m._)({}, h, {
                component: "video",
                classes: k,
                ref: b
            }), d))
        }),
        s = a.i(95656),
        t = a.i(252842),
        u = a.i(11682),
        v = function() {
            return (v = Object.assign || function(a) {
                for (var b, c = 1, d = arguments.length; c < d; c++)
                    for (var e in b = arguments[c]) Object.prototype.hasOwnProperty.call(b, e) && (a[e] = b[e]);
                return a
            }).apply(this, arguments)
        };

    function w(a, b) {
        var c = {};
        for (var d in a) Object.prototype.hasOwnProperty.call(a, d) && 0 > b.indexOf(d) && (c[d] = a[d]);
        if (null != a && "function" == typeof Object.getOwnPropertySymbols) {
            var e = 0;
            for (d = Object.getOwnPropertySymbols(a); e < d.length; e++) 0 > b.indexOf(d[e]) && Object.prototype.propertyIsEnumerable.call(a, d[e]) && (c[d[e]] = a[d[e]])
        }
        return c
    }

    function x(a, b, c, d) {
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

    function y(a, b) {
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
    var z, A, B, C, D, E = (0, d.f)()(function() {
            return {
                container: {
                    position: "relative"
                }
            }
        }),
        F = (0, d.f)()(function(a) {
            return {
                controls: {
                    position: "absolute",
                    bottom: 0,
                    left: 0,
                    width: "100%",
                    height: "100%",
                    zIndex: 10
                },
                controlsWrapper: {
                    height: "100%",
                    width: "100%",
                    display: "flex",
                    flexDirection: "column",
                    justifyContent: "end",
                    background: "linear-gradient(transparent 0%, transparent 80%, rgba(0, 0, 0, 0.3) 90%, rgba(0, 0, 0, 0.6) 100%)"
                },
                controlsFooter: {
                    display: "flex",
                    flexDirection: "column",
                    justifyContent: "end",
                    padding: a.spacing(1, 2.5),
                    "& .MuiSlider-root": {
                        color: a.palette.content.static.light
                    },
                    "& .MuiSlider-thumb": {
                        backgroundColor: a.palette.content.static.light
                    },
                    "& .MuiSlider-track": {
                        backgroundColor: a.palette.content.static.light
                    },
                    "& .MuiSlider-rail": {
                        backgroundColor: a.palette.content.static.light
                    },
                    "&.noTransitions": {
                        "& .MuiSlider-thumb": {
                            transition: "none !important"
                        },
                        "& .MuiSlider-track": {
                            transition: "none !important"
                        }
                    }
                },
                controlsRow: {
                    display: "flex",
                    alignItems: "center",
                    justifyContent: "space-between"
                },
                rightControls: {
                    display: "flex",
                    alignItems: "center",
                    marginLeft: "auto",
                    gap: a.spacing(1)
                },
                volumeControl: {
                    position: "relative",
                    display: "flex",
                    alignItems: "center"
                },
                volumeSlider: {
                    width: 80,
                    position: "absolute",
                    right: "100%",
                    marginRight: a.spacing(1),
                    opacity: 0,
                    visibility: "hidden",
                    transition: "opacity 0.2s, visibility 0.2s",
                    "&.expanded": {
                        opacity: 1,
                        visibility: "visible"
                    }
                },
                overlayButton: {
                    flex: 1,
                    outline: "none !important",
                    "&:focus": {
                        outline: "none !important",
                        boxShadow: "none !important"
                    },
                    "&:focus-visible": {
                        outline: "none !important"
                    }
                },
                mobileControls: {
                    position: "absolute",
                    bottom: 0,
                    left: 0,
                    width: "100%",
                    height: "100%",
                    zIndex: 1e3,
                    pointerEvents: "auto"
                },
                noTransitions: {
                    "& .MuiSlider-thumb": {
                        transition: "none !important"
                    },
                    "& .MuiSlider-track": {
                        transition: "none !important"
                    },
                    "& .MuiSlider-rail": {
                        transition: "none !important"
                    },
                    "& *": {
                        transition: "none !important"
                    }
                }
            }
        });
    (N = z || (z = {})).VideoImpression = "VIDEO_IMPRESSION", N.VideoAction = "VIDEO_ACTION", N.VideoProgress = "VIDEO_PROGRESS", (O = A || (A = {})).Play = "play", O.Pause = "pause", O.Fullscreen = "fullscreen", O.Navigate = "navigate", O.Volume = "volume", O.Scrub = "scrub", O.ExitFullscreen = "exit_fullscreen", O.Hover = "hover", O.Loop = "loop", O.Load = "load", O.Complete = "complete", O.End = "end", (B || (B = {})).Video = "video", (P = C || (C = {})).Home = "Home", P.GameDetails = "GameDetails", P.PreAuthLanding = "PreAuthLanding", P.Spotlight = "Spotlight", (D || (D = {})).VideoEngagementEvent = "videoEngagementEventType";
    var G = {
            error: 0,
            warn: 1,
            info: 2,
            debug: 3
        },
        H = function() {
            function a(a) {
                this.config = "boolean" == typeof a ? {
                    enabled: a,
                    level: "debug",
                    prefix: "[VideoAnalytics]",
                    excludeErrors: !1
                } : {
                    enabled: a.enabled,
                    level: a.level,
                    prefix: a.prefix || "[VideoAnalytics]",
                    excludeErrors: a.excludeErrors || !1
                }
            }
            return a.prototype.shouldLog = function(a) {
                return !!this.config.enabled && (!this.config.excludeErrors || "error" !== a) && G[a] <= G[this.config.level]
            }, a.prototype.formatMessage = function(a, b, c) {
                var d = (new Date).toISOString(),
                    e = a.toUpperCase().padEnd(5),
                    f = "".concat(this.config.prefix, " [").concat(e, "] ").concat(d, " ").concat(b);
                return void 0 !== c ? [f, c] : [f]
            }, a.prototype.error = function(a, b) {
                if (this.shouldLog("error")) {
                    var c = this.formatMessage("error", a, b);
                    console.error.apply(console, c)
                }
            }, a.prototype.warn = function(a, b) {
                if (this.shouldLog("warn")) {
                    var c = this.formatMessage("warn", a, b);
                    console.warn.apply(console, c)
                }
            }, a.prototype.info = function(a, b) {
                if (this.shouldLog("info")) {
                    var c = this.formatMessage("info", a, b);
                    console.log.apply(console, c)
                }
            }, a.prototype.log = function(a, b) {
                if (this.shouldLog("debug")) {
                    var c = this.formatMessage("debug", a, b);
                    console.log.apply(console, c)
                }
            }, a
        }(),
        I = function(a, b) {
            void 0 === b && (b = {});
            var d = (0, c.useState)(!1),
                e = d[0],
                f = d[1],
                g = b.threshold,
                h = void 0 === g ? .8 : g,
                i = b.debugLogger,
                j = b.id;
            return (0, c.useEffect)(function() {
                if (a) {
                    var b = new IntersectionObserver(function(a) {
                        a.forEach(function(a) {
                            f(a.isIntersecting), i && !a.isIntersecting ? i.log("".concat(j, " is no longer visible")) : i && a.isIntersecting && i.log("".concat(j, " is now visible"))
                        })
                    }, {
                        threshold: h
                    });
                    return b.observe(a),
                        function() {
                            b.unobserve(a)
                        }
                }
            }, [a, h, i, j]), e
        },
        J = function(a, b, d, e, f, g, h, i) {
            void 0 === f && (f = !1), void 0 === g && (g = !1), void 0 === h && (h = !1), void 0 === i && (i = !1);
            var j = (0, c.useMemo)(function() {
                    return new H(g)
                }, [g]),
                k = (0, c.useRef)(null),
                l = (0, c.useRef)(!1),
                m = (0, c.useRef)(t.L.generateRandomUuid()),
                n = (0, c.useRef)(t.L.generateRandomUuid()),
                o = (0, c.useRef)(!1),
                p = (0, c.useRef)(!1),
                q = (0, c.useRef)({
                    startTime: null,
                    isPlaying: !1,
                    scrubStartTime: null,
                    scrubStartPosition: null,
                    playStartTime: null,
                    hasPlayedOneSecond: !1
                }),
                r = (0, c.useRef)(!1);
            (0, c.useRef)(!0);
            var u = (0, c.useRef)({
                    startTime: null
                }),
                w = (0, c.useRef)(void 0),
                x = I(f && b ? a.current : null, {
                    threshold: (null == b ? void 0 : b.visibilityThreshold) || .8,
                    debugLogger: j,
                    id: "VideoPlayer"
                }),
                y = I(f && (null == e ? void 0 : e.current) || null, {
                    threshold: (null == b ? void 0 : b.visibilityThreshold) || .8,
                    debugLogger: j,
                    id: "CTAElement"
                }),
                C = (0, c.useCallback)(function(c, e, g) {
                    var h;
                    if (f && k.current && b && a.current) try {
                        var i = a.current,
                            l = i.duration,
                            o = {
                                target: b.target,
                                eventType: "videoEngagementEvent",
                                context: B.Video,
                                localTime: new Date,
                                additionalProperties: v({
                                    videoEngagementEventType: c,
                                    videoAssetId: b.assetId,
                                    sourceId: b.sourceId,
                                    source: b.source,
                                    pageContext: b.pageContext,
                                    impressionId: m.current,
                                    playbackSessionId: n.current,
                                    videoAssetDuration: l,
                                    isVisible: !0,
                                    isAudible: !i.muted && i.volume > 0,
                                    isFullscreen: d,
                                    volumeLevel: i.muted ? 0 : i.volume,
                                    autoplayByDefault: i.autoplay,
                                    actionType: e
                                }, g)
                            };
                        k.current.sendEventViaImg(o), j.log("".concat(c, ": ").concat(JSON.stringify(o))), null == (h = b.onSendEvent) || h.call(b, "".concat(c, ": ").concat(JSON.stringify(o)))
                    } catch (a) {
                        j.error("Failed to send event:", a)
                    }
                }, [f, b, d, j, a]);
            (0, c.useEffect)(function() {
                h && !r.current ? (C(z.VideoAction, A.Hover), r.current = !0) : r.current = h
            }, [C, h]), (0, c.useEffect)(function() {
                if (f && b) {
                    if (!o.current) try {
                        var a, c, d = (c = "production" === (a = b.environment) ? "https://ecsv2.roblox.com" : "https://ecsv2.".concat(a, ".robloxlabs.com"), new s.x({
                            baseUrl: "".concat(c, "/").concat(b.target)
                        }));
                        k.current = new s.P(d), o.current = !0, j.log("Event stream tracker initialized:", {
                            analyticsConfig: b,
                            enableAnalytics: f
                        })
                    } catch (a) {
                        j.error("Failed to initialize event stream tracker:", a)
                    }
                } else j.warn("Analytics not enabled, config not provided")
            }, [f, b, j]);
            var D = (0, c.useCallback)(function() {
                    if (!l.current && a.current && b && x) {
                        var c, d, e, f, g = q.current,
                            j = a.current;
                        d = (c = {
                            hasPlayedOneSecond: g.hasPlayedOneSecond,
                            autoPlayActive: j.autoplay,
                            onHoverActive: h,
                            meetsCtaCriteria: y && x || i
                        }).hasPlayedOneSecond, e = c.autoPlayActive, f = c.onHoverActive, (c.meetsCtaCriteria || e && d || d || f && d) && (C(z.VideoImpression), l.current = !0)
                    }
                }, [a, b, C, h, x, y, i]),
                E = (0, c.useCallback)(function(a, b) {
                    C(z.VideoProgress, void 0, {
                        progressStartTime: a,
                        progressEndTime: b
                    })
                }, [C]),
                F = (0, c.useCallback)(function() {
                    u.current.startTime = Date.now()
                }, []),
                G = (0, c.useCallback)(function() {
                    var a = u.current;
                    null !== a.startTime && (C(z.VideoAction, A.Load, {
                        loadTime: Date.now() - a.startTime
                    }), a.startTime = null)
                }, [C]),
                J = (0, c.useCallback)(function(a, c) {
                    var d, e;
                    if (f && b) {
                        var g = q.current;
                        null !== g.playStartTime && !g.hasPlayedOneSecond && a - g.playStartTime >= (null != (d = b.impressionPlaybackThreshold) ? d : 1) && (g.hasPlayedOneSecond = !0, D()), c > 0 && b.completionThreshold && !p.current && a / c * 100 >= b.completionThreshold && (null == (e = b.onComplete) || e.call(b), C(z.VideoAction, A.Complete), p.current = !0)
                    }
                }, [f, b, D, C]),
                K = (0, c.useCallback)(function() {
                    var b = q.current;
                    if (a.current && null !== b.startTime) {
                        var c = a.current.currentTime;
                        b.isPlaying && c > b.startTime && E(b.startTime, c), b.startTime = null
                    }
                    C(z.VideoAction, A.Loop)
                }, [C, a, E]),
                L = (0, c.useCallback)(function() {
                    var b = q.current;
                    a.current && (b.startTime = a.current.currentTime, b.isPlaying = !0, b.playStartTime = a.current.currentTime, C(z.VideoAction, A.Play))
                }, [a, C]),
                M = (0, c.useCallback)(function() {
                    var b = q.current;
                    if (a.current && null !== b.startTime) {
                        var c = a.current.currentTime;
                        b.isPlaying && c > b.startTime && E(b.startTime, c), C(z.VideoAction, A.Pause), b.isPlaying = !1, b.startTime = null
                    }
                }, [a, C, E]),
                N = (0, c.useCallback)(function(a, b) {
                    C(z.VideoAction, A.Volume, {
                        volumeLevel: b ? 0 : a
                    })
                }, [C]),
                O = (0, c.useCallback)(function(b) {
                    var c = q.current;
                    c.isPlaying && null !== c.startTime && a.current && (E(c.startTime, b), c.isPlaying = !1), c.scrubStartTime = Date.now(), c.scrubStartPosition = b
                }, [a, E]),
                P = (0, c.useCallback)(function(b) {
                    var c = q.current;
                    if (null !== c.scrubStartTime && null !== c.scrubStartPosition) {
                        var d = c.scrubStartPosition;
                        C(z.VideoAction, A.Scrub, {
                            scrubStartTime: d,
                            scrubEndTime: b
                        }), a.current && !a.current.paused && (c.startTime = b, c.isPlaying = !0), c.scrubStartTime = null, c.scrubStartPosition = null
                    }
                }, [a, C]),
                Q = (0, c.useCallback)(function() {
                    C(z.VideoAction, A.Fullscreen)
                }, [C]),
                R = (0, c.useCallback)(function() {
                    C(z.VideoAction, A.ExitFullscreen)
                }, [C]);
            (0, c.useEffect)(function() {
                void 0 !== w.current && w.current !== d && (d ? Q() : R()), w.current = d
            }, [d, Q, R]);
            var S = (0, c.useCallback)(function() {
                    M(), C(z.VideoAction, A.Navigate, {
                        destination: null == b ? void 0 : b.navigationDestination
                    })
                }, [C, M, b]),
                T = (0, c.useCallback)(function() {
                    var b = q.current;
                    if (a.current && null !== b.startTime) {
                        var c = a.current.currentTime;
                        c > b.startTime && E(b.startTime, c), C(z.VideoAction, A.End)
                    }
                }, [C, E, a]);
            (0, c.useEffect)(function() {
                x && D()
            }, [x, y, D]);
            var U = (0, c.useCallback)(function() {
                a.current && (T(), n.current = t.L.generateRandomUuid(), p.current = !1, q.current = {
                    startTime: null,
                    isPlaying: !1,
                    scrubStartTime: null,
                    scrubStartPosition: null,
                    playStartTime: null,
                    hasPlayedOneSecond: !1
                }, u.current = {
                    startTime: null
                }, j.log("Video reset: New playback session created"))
            }, [a, j, T]);
            return {
                onPlay: L,
                onPause: M,
                onVolumeChange: N,
                onSeekStart: O,
                onSeekEnd: P,
                onFullscreen: Q,
                onExitFullscreen: R,
                onNavigate: S,
                onEnd: T,
                onLoop: K,
                onLoadStart: F,
                onLoadEnd: G,
                onTimeUpdate: J,
                resetVideo: U
            }
        },
        K = (0, c.forwardRef)(function(a, b) {
            var d, m, n = a.videoElementRef,
                o = a.disableVolumeSlider,
                p = a.enableAnalytics,
                q = a.analyticsConfig,
                r = a.fullScreenEnabled,
                s = void 0 !== r && r,
                t = a.debug,
                u = void 0 !== t && t,
                v = a.onHoverActive,
                w = a.ctaObject,
                z = a.loop,
                A = void 0 !== z && z,
                B = a.hidden,
                C = a.initialVolume,
                D = void 0 === C ? 1 : C,
                E = a.isMobileView,
                G = F(),
                K = G.classes,
                L = G.cx,
                M = (0, c.useRef)(null),
                N = (0, c.useState)(!1),
                O = N[0],
                P = N[1],
                Q = (0, c.useState)(0),
                R = Q[0],
                S = Q[1],
                T = (0, c.useState)(1),
                U = T[0],
                V = T[1],
                W = (0, c.useState)(!1),
                X = W[0],
                Y = W[1],
                Z = (0, c.useState)(!1),
                $ = Z[0],
                _ = Z[1],
                aa = (0, c.useState)(!1),
                ab = aa[0],
                ac = aa[1],
                ad = (0, c.useState)(0),
                ae = ad[0],
                af = ad[1],
                ag = (0, c.useState)(!1),
                ah = ag[0],
                ai = ag[1],
                aj = (0, c.useRef)(!1),
                ak = (0, c.useRef)(!1),
                al = (0, c.useRef)(!1),
                am = (0, c.useRef)(!1),
                an = (0, c.useRef)(!0),
                ao = (0, c.useMemo)(function() {
                    return new H(u)
                }, [u]),
                ap = (0, c.useRef)(null);
            (0, c.useEffect)(function() {
                var a = n.current;
                a && (Y(a.muted), V(D), a.volume = D)
            }, [n, D]);
            var aq = I(M.current, {
                    threshold: (null == q ? void 0 : q.visibilityThreshold) || .8,
                    debugLogger: ao,
                    id: "PlayPauseButton"
                }),
                ar = J(n, q, ab, w, void 0 !== p && p, u, void 0 !== v && v, aq);
            (0, c.useImperativeHandle)(b, function() {
                var a = n.current;
                return a ? Object.assign(a, {
                    reset: function() {
                        a.pause(), ar.resetVideo(), a.currentTime = 0, _(!1), aj.current = !1, ak.current = !1, al.current = !1, am.current = !1, ao.log("Video reset: All state and refs have been reset")
                    }
                }) : {}
            }, [n, ar, ao]);
            var as = (0, c.useCallback)(function() {
                    var a = n.current;
                    !a || a.paused || a.ended || (af(a.currentTime), ap.current = requestAnimationFrame(as))
                }, [n]),
                at = (0, c.useCallback)(function() {
                    null == ap.current && (ap.current = requestAnimationFrame(as))
                }, [as]),
                au = (0, c.useCallback)(function() {
                    null != ap.current && (cancelAnimationFrame(ap.current), ap.current = null)
                }, []);
            (0, c.useEffect)(function() {
                return O ? at() : au(), au
            }, [O, at, au]);
            var av = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && (O ? a.pause() : a.play())
                }, [O, n]),
                aw = (0, c.useCallback)(function() {
                    var a, b;
                    if (n.current) return (null == q ? void 0 : q.videoClickAction) ? (a = q.videoClickAction, b = ({
                        fullScreenEnabled: s,
                        onFullscreen: ar.onFullscreen,
                        onExitFullscreen: ar.onExitFullscreen,
                        onNavigate: ar.onNavigate
                    }).onNavigate, void("NAVIGATE" === a && b())) : void av()
                }, [n, q, s, ar, av]),
                ax = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && ar.onTimeUpdate(a.currentTime, a.duration)
                }, [n, ar]),
                ay = (0, c.useCallback)(function() {
                    ar.onLoadStart()
                }, [ar]),
                az = (0, c.useCallback)(function() {
                    ar.onLoadEnd()
                }, [ar]),
                aA = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && (S(a.duration), af(a.currentTime)), az()
                }, [n, az]),
                aB = (0, c.useCallback)(function() {
                    O || ar.onPlay(), P(!0)
                }, [ar, O]),
                aC = (0, c.useCallback)(function() {
                    var a = n.current,
                        b = a && a.duration > 0 && a.duration - a.currentTime <= .1,
                        c = a && a.duration > 0 && a.currentTime / a.duration * 100 >= 100 && !0 === A;
                    b && !c ? (ai(!0), P(!1), a.currentTime = 0, af(0), setTimeout(function() {
                        return ai(!1)
                    }, 50), ar.onPause()) : c ? (ar.onLoop(), a.currentTime = 0, af(0), a.play().catch(function(a) {
                        ao.warn("[VideoControlsOverlay] Loop play failed:", a)
                    })) : (P(!1), ar.onPause())
                }, [n, ar, A, ao]),
                aD = (0, c.useCallback)(function() {
                    ar.onEnd()
                }, [ar]),
                aE = (0, c.useCallback)(function() {
                    var a = n.current;
                    if (a) {
                        var b = a.volume,
                            c = a.muted;
                        V(b), Y(c), am.current || an.current || ar.onVolumeChange(b, c), an.current && (an.current = !1)
                    }
                }, [ar, n]);
            (0, c.useEffect)(function() {
                var a = n.current;
                if (a) return a.addEventListener("volumechange", aE), a.addEventListener("beforeunload", aD), a.addEventListener("timeupdate", ax), a.addEventListener("loadedmetadata", aA), a.addEventListener("play", aB), a.addEventListener("pause", aC), a.addEventListener("loadstart", ay),
                    function() {
                        a.removeEventListener("timeupdate", ax), a.removeEventListener("loadedmetadata", aA), a.removeEventListener("play", aB), a.removeEventListener("pause", aC), a.removeEventListener("loadstart", ay), a.removeEventListener("beforeunload", aD), a.removeEventListener("volumechange", aE)
                    }
            }, [n, ar, ax, aA, aB, aC, ay, az, aD, aE]);
            var aF = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && (aj.current = !0, ak.current = O, O && a.pause(), ar.onSeekStart(a.currentTime))
                }, [n, ar, O]),
                aG = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && aj.current && (aj.current = !1, ar.onSeekEnd(a.currentTime), ak.current && a.play())
                }, [n, ar]),
                aH = (0, c.useCallback)(function(a, b) {
                    var c = n.current;
                    if (c) {
                        var d = Array.isArray(b) ? b[0] : b;
                        c.currentTime = d, af(d)
                    }
                }, [n]),
                aI = (0, c.useCallback)(function(a, b) {
                    if (n.current) {
                        var c = n.current,
                            d = Array.isArray(b) ? b[0] : b;
                        c.muted = 0 === d, c.volume = d
                    }
                }, [n]),
                aJ = (0, c.useCallback)(function(a) {
                    a.stopPropagation(), am.current = !0
                }, []),
                aK = (0, c.useCallback)(function() {
                    am.current && (am.current = !1, ar.onVolumeChange(U, X))
                }, [ar, U, X]);
            (0, c.useEffect)(function() {
                var a = function() {
                    aj.current && aG(), am.current && aK()
                };
                return document.addEventListener("mouseup", a), document.addEventListener("touchend", a),
                    function() {
                        document.removeEventListener("mouseup", a), document.removeEventListener("touchend", a)
                    }
            }, [aG, aK]);
            var aL = (0, c.useCallback)(function() {
                    var a = n.current;
                    a && (a.muted = !a.muted)
                }, [n]),
                aM = (0, c.useCallback)(function() {
                    return x(void 0, void 0, void 0, function() {
                        var a, b;
                        return y(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (!(a = n.current)) return [2];
                                    c.label = 1;
                                case 1:
                                    return c.trys.push([1, 7, , 8]), a.requestFullscreen ? [4, a.requestFullscreen()] : [3, 3];
                                case 2:
                                case 4:
                                    return c.sent(), [3, 6];
                                case 3:
                                    return a.webkitRequestFullscreen ? [4, a.webkitRequestFullscreen()] : [3, 5];
                                case 5:
                                    a.webkitEnterFullscreen && a.webkitEnterFullscreen(), c.label = 6;
                                case 6:
                                    return ac(!0), [3, 8];
                                case 7:
                                    return b = c.sent(), ao.warn("[VideoControlsOverlay] Enter fullscreen failed:", b), [3, 8];
                                case 8:
                                    return [2]
                            }
                        })
                    })
                }, [n, ao]),
                aN = (0, c.useCallback)(function() {
                    return x(void 0, void 0, void 0, function() {
                        var a, b, c;
                        return y(this, function(d) {
                            switch (d.label) {
                                case 0:
                                    a = document, b = n.current, d.label = 1;
                                case 1:
                                    return d.trys.push([1, 7, , 8]), document.exitFullscreen ? [4, document.exitFullscreen()] : [3, 3];
                                case 2:
                                case 4:
                                    return d.sent(), [3, 6];
                                case 3:
                                    return a.webkitExitFullscreen ? [4, a.webkitExitFullscreen()] : [3, 5];
                                case 5:
                                    b && b.webkitExitFullscreen && b.webkitExitFullscreen(), d.label = 6;
                                case 6:
                                    return ac(!1), [3, 8];
                                case 7:
                                    return c = d.sent(), ao.warn("[VideoControlsOverlay] Exit fullscreen failed:", c), [3, 8];
                                case 8:
                                    return [2]
                            }
                        })
                    })
                }, [n, ao]),
                aO = (0, c.useCallback)(function(a) {
                    null == a || a.stopPropagation(), s && (ab ? aN() : aM())
                }, [s, ab, aM, aN]);
            (0, c.useEffect)(function() {
                var a = document,
                    b = n.current,
                    c = function() {
                        ac(!!(document.fullscreenElement || a.webkitFullscreenElement || b && (b.webkitDisplayingFullscreen || "fullscreen" === b.webkitPresentationMode)))
                    };
                return document.addEventListener("fullscreenchange", c), document.addEventListener("webkitfullscreenchange", c), b && (b.addEventListener("webkitbeginfullscreen", c), b.addEventListener("webkitendfullscreen", c)),
                    function() {
                        document.removeEventListener("fullscreenchange", c), document.removeEventListener("webkitfullscreenchange", c), b && (b.removeEventListener("webkitbeginfullscreen", c), b.removeEventListener("webkitendfullscreen", c))
                    }
            }, [n]);
            var aP = (0, c.useCallback)(function(a) {
                    " " === a.key && (a.stopPropagation(), a.preventDefault(), av())
                }, [av]),
                aQ = (0, c.useCallback)(function() {
                    return _(!0)
                }, []),
                aR = (0, c.useCallback)(function() {
                    am.current || _(!1)
                }, []);
            return c.default.createElement("div", {
                className: L(void 0 !== E && E && s ? K.mobileControls : K.controls, ((d = {})[K.noTransitions] = O || ah, d)),
                style: {
                    display: void 0 !== B && B ? "none" : void 0
                }
            }, c.default.createElement("div", {
                className: K.controlsWrapper
            }, c.default.createElement("div", {
                className: K.overlayButton,
                onClick: aw,
                onKeyDown: aP,
                tabIndex: -1,
                role: "button",
                "aria-label": O ? "Pause video" : "Play video"
            }), c.default.createElement("div", {
                className: K.controlsFooter
            }, c.default.createElement(e.f, {
                value: ae,
                max: R || 100,
                onChange: aH,
                onMouseDown: aF,
                onTouchStart: aF,
                onClick: (0, c.useCallback)(function(a) {
                    return a.stopPropagation()
                }, []),
                color: "secondary",
                size: "small",
                step: 1e-6,
                "aria-label": "Video progress"
            }), c.default.createElement("div", {
                className: K.controlsRow
            }, c.default.createElement(f.f, {
                ref: M,
                onClick: function(a) {
                    a.stopPropagation(), av()
                },
                color: "onMediaLight",
                size: "small",
                "aria-label": O ? "Pause" : "Play"
            }, O ? c.default.createElement(g.nI, null) : c.default.createElement(h.f, null)), c.default.createElement("div", {
                className: K.rightControls
            }, c.default.createElement("div", {
                className: K.volumeControl,
                onMouseEnter: aQ,
                onMouseLeave: aR,
                onClick: (0, c.useCallback)(function(a) {
                    return a.stopPropagation()
                }, [])
            }, !o && c.default.createElement(e.f, {
                className: L(((m = {})[K.volumeSlider] = !0, m.expanded = $, m)),
                value: X ? 0 : U,
                max: 1,
                step: 1e-6,
                onChange: aI,
                onMouseDown: aJ,
                onTouchStart: aJ,
                color: "secondary",
                size: "small",
                "aria-label": "Volume"
            }), c.default.createElement(f.f, {
                onClick: aL,
                color: "onMediaLight",
                size: "small",
                "aria-label": X ? "Unmute" : "Mute"
            }, X ? c.default.createElement(i.bv, null) : c.default.createElement(j.Rs, null))), s && c.default.createElement(f.f, {
                onClick: aO,
                color: "onMediaLight",
                size: "small",
                "aria-label": ab ? "Exit fullscreen" : "Enter fullscreen"
            }, ab ? c.default.createElement(k.DG, null) : c.default.createElement(l.eV, null)))))))
        });
    K.displayName = "VideoControlsOverlay";
    var L = function(a) {
            var b = (0, c.useRef)(null);
            return (0, c.useEffect)(function() {
                a && ("function" == typeof a ? a(b.current) : a.current = b.current)
            }), b
        },
        M = function(a, b) {
            var d = a.enableAnalytics,
                e = a.analyticsConfig,
                f = a.headerContent,
                g = a.disableControls,
                h = a.controlsConfig,
                i = a.debug,
                j = a.fullscreenActive,
                k = a.onHoverActive,
                l = a.ctaObject,
                m = a.loop,
                n = w(a, ["enableAnalytics", "analyticsConfig", "headerContent", "disableControls", "controlsConfig", "debug", "fullscreenActive", "onHoverActive", "ctaObject", "loop"]),
                o = L(b),
                p = E().classes;
            return c.default.createElement("div", {
                className: p.container
            }, c.default.createElement(r, v({
                ref: o
            }, n, {
                controls: !1,
                headerContent: f
            })), c.default.createElement(K, v({
                ref: b,
                videoElementRef: o,
                ctaObject: l,
                enableAnalytics: d,
                analyticsConfig: e,
                debug: void 0 !== i && i,
                fullScreenEnabled: void 0 !== j && j,
                onHoverActive: void 0 !== k && k,
                loop: void 0 !== m && m,
                hidden: g
            }, h)))
        };
    M.displayName = "VideoPlayer";
    var N, O, P, Q, R = c.default.forwardRef(M);

    function S(a) {
        return Object.entries(a).filter(function(a) {
            return null != a[1]
        }).map(function(a) {
            var b = a[0],
                c = a[1];
            return "".concat(b, '="').concat(String(c), '"')
        }).join(",")
    }(b = Q || (Q = {})).Home = "Home", b.ExperiencePage = "ExperiencePage", b.CreatorStore = "CreatorStore", b.AdsManager = "AdsManager", b.ProfilePage = "ProfilePage", b.PreAuthLanding = "PreAuthLanding", b.Spotlight = "Spotlight", b.CreatorDashboard = "CreatorDashboard";
    var T = "RESOLUTION",
        U = "FRAME-RATE",
        V = "NAME",
        W = "QUERYPARAM",
        X = "VALUE",
        Y = function(a, b) {
            this.width = a, this.height = b
        },
        Z = function(a) {
            var b = a.get(T);
            return b instanceof Y ? b : void 0
        },
        $ = function(a) {
            var b = (a.get("CODECS") || "").replace(/^"|"$/g, "");
            return "" === b ? "vp9,opus" : b
        },
        _ = function(a) {
            for (var b = a[0], c = -1, d = 0; d < a.length; d += 1) {
                var e = Z(a[d]),
                    f = e ? e.width * e.height : -1;
                f > c && (b = a[d], c = f)
            }
            return b
        },
        aa = function(a) {
            return a.width * a.height
        },
        ab = {
            standard: ["main"],
            fhd: ["fhd", "fhd_beta", "main"]
        },
        ac = function(a, b) {
            if (!a) return b;
            try {
                return JSON.parse(a)
            } catch (a) {
                return b
            }
        },
        ad = function(a) {
            return null != a && "" !== a
        };

    function ae(a, b) {
        for (var c = 0; c < a.length; c += 1) {
            var d = a.start(c),
                e = a.end(c);
            if (b >= d && b < e) return {
                start: d,
                end: e
            }
        }
        return null
    }
    var af = function(a, b) {
            this.name = a, this.value = b
        },
        ag = function() {
            function a(a, b, c, d) {
                var e = this;
                this.duration = function() {
                    return e.durations.reduce(function(a, b) {
                        return a + b
                    }, 0)
                }, this.nextSegmentIdx = function(a) {
                    return e.segmentIdxByTime(a) + 1
                }, this.segmentUrl = function(a) {
                    return new URL(e.segments[a], e.url).toString()
                }, this.url = a, this.segments = b, this.durations = c, this.startTimes = d
            }
            return a.prototype.segmentIdxByTime = function(a) {
                var b = function(a, b, c) {
                    for (var d = 0, e = a.length - 1; d <= e;) {
                        var f = e + d >> 1,
                            g = c(b, a[f]);
                        if (g > 0) d = f + 1;
                        else {
                            if (!(g < 0)) return f;
                            e = f - 1
                        }
                    }
                    return -d - 1
                }(this.startTimes, a, function(a, b) {
                    return a - b
                });
                return b < 0 && (b = -b - 2), b
            }, a.parse = function(b, c) {
                for (var d = this, e = c.split("\n"), f = e.filter(function(a) {
                        return a.startsWith("#EXTINF")
                    }), g = this.getXDefines(e, b.toString()), h = e.filter(function(a) {
                        return !a.startsWith("#") && "" !== a.trim()
                    }).map(function(a) {
                        return d.replaceAllDefines(g, a)
                    }), i = f.map(function(a) {
                        return parseFloat(a.split(":", 2)[1].replace(",", ""))
                    }), j = [0], k = 0; k < i.length; k += 1) {
                    var l = i[k];
                    j.push(j[j.length - 1] + l)
                }
                return new a(b, h, i, j)
            }, a.getXDefines = function(a, b) {
                var c = this,
                    d = this.parseQueryParams(b);
                return a.filter(function(a) {
                    return a.startsWith("#EXT-X-DEFINE")
                }).map(function(a) {
                    var b = c.parseAttrsToMap(a);
                    if (b.has(W)) {
                        var e = b.get(W) || "",
                            f = String(ac(e, e.replace(/^"|"$/g, ""))),
                            g = d.get(f) || "";
                        return new af(f, g)
                    }
                    if (b.has(V) && b.has(X)) {
                        var h = b.get(V) || "",
                            i = String(ac(h, h.replace(/^"|"$/g, ""))),
                            j = b.get(X) || "";
                        return new af(i, String(ac(j, j.replace(/^"|"$/g, ""))))
                    }
                    return new af("", "")
                }).filter(function(a) {
                    return null != a && ad(a.name)
                })
            }, a.parseAttrsToMap = function(a) {
                var b, c = a.indexOf(":");
                if (c < 0) return new Map;
                var d = a.substring(c + 1),
                    e = new Map,
                    f = null == (b = d.match(/[A-Z-]+=/g)) ? void 0 : b.map(function(a) {
                        return a.replace(/=$/, "")
                    }),
                    g = d.split(/[A-Z-]+=/).filter(function(a) {
                        return "" !== a
                    }).map(function(a) {
                        return a.replace(/,$/, "")
                    });
                if (f && g)
                    for (var h = 0; h < f.length; h += 1) h < g.length && e.set(f[h], g[h]);
                return e
            }, a.parseQueryParams = function(a) {
                var b = a.indexOf("?"),
                    c = new Map;
                if (b < 0) return c;
                for (var d = a.substring(b + 1).split("&"), e = 0; e < d.length; e += 1) {
                    var f = d[e],
                        g = f.indexOf("=");
                    if (g >= 1) {
                        var h = f.substring(0, g),
                            i = f.substring(g + 1);
                        c.set(h, i)
                    }
                }
                return c
            }, a.replaceAllDefines = function(a, b) {
                for (var c = b, d = 0; d < a.length; d += 1) {
                    var e = a[d];
                    c = c.replace("{$".concat(e.name, "}"), e.value)
                }
                return c
            }, a.parseMasterManifest = function(a, b) {
                for (var c, d = a.split("\n"), e = this.getXDefines(d, (null == b ? void 0 : b.toString()) || ""), f = new Map, g = 0; g < e.length; g += 1) {
                    var h = e[g];
                    if (f.set(h.name, h.value), "RBX-DURATION" === h.name) {
                        var i = parseFloat(h.value);
                        Number.isNaN(i) || (c = i)
                    }
                }
                var j = d.filter(function(a) {
                    return !a.startsWith("#")
                }).map(function(a) {
                    return a.trim()
                }).filter(function(a) {
                    return ad(a)
                });
                return {
                    streams: d.filter(function(a) {
                        return a.startsWith("#EXT-X-STREAM-INF")
                    }).map(function(a, b) {
                        var c = function(a) {
                                var b, c = a.indexOf(":");
                                if (c < 0) return [];
                                var d = a.substring(c + 1),
                                    e = null == (b = d.match(/[A-Z-]+=/g)) ? void 0 : b.map(function(a) {
                                        return a.replace(/=$/, "")
                                    }),
                                    f = d.split(/[A-Z-]+=/).filter(function(a) {
                                        return "" !== a
                                    }).map(function(a) {
                                        return a.replace(/,$/, "")
                                    });
                                return (null == e ? void 0 : e.map(function(a, b) {
                                    return [a, f[b]]
                                })) || [
                                    []
                                ]
                            }(a),
                            d = new Map;
                        d.set("URL", function(a, b) {
                            for (var c = b, d = 0; d < a.length; d += 1) {
                                var e = a[d];
                                c = c.replace("{$".concat(e.name, "}"), e.value)
                            }
                            return c
                        }(e, j[b]));
                        for (var f = 0; f < c.length; f += 1) {
                            var g = c[f],
                                h = g[0],
                                i = g[1],
                                k = void 0;
                            if ("AVERAGE-BANDWIDTH" === h) k = parseInt(i, 10);
                            else if ("BANDWIDTH" === h) k = parseInt(i, 10);
                            else if (h === T) {
                                var l = i.split("x", 2).map(function(a) {
                                    return parseInt(a, 10)
                                });
                                k = new Y(l[0], l[1])
                            } else k = h === U ? parseFloat(i) : i;
                            d.set(h, k)
                        }
                        return d
                    }),
                    rbxDurationSeconds: c,
                    metadata: f
                }
            }, a
        }();

    function ah(a) {
        return "number" == typeof a.status && (a.status < 200 || a.status >= 300)
    }
    var ai = function() {
            function a(a, b) {
                this.chunkState = new Map, this.videoElement = a, this.sessionId = b.sessionId, this.cmcdInstanceType = b.instanceType, this.cmcdUserKey = b.userKey, this.assetId = b.assetId, this.isReady = !1, this.selectedVariantHeight = 0
            }
            return a.prototype.isPlaying = function() {
                var a = this.videoElement;
                return !!a && !a.paused && !a.ended
            }, a.prototype.buildCmcdSessionHeader = function() {
                var a;
                return S({
                    sid: this.sessionId,
                    cid: this.assetId,
                    "r-videoType": this.videoType || (null == (a = this.manifestMetadata) ? void 0 : a.get("RBX-VIDEOTYPE")) || "Unknown",
                    "r-app": "WWW",
                    "r-instanceType": this.cmcdInstanceType,
                    "r-formatName": "hls",
                    "r-userIdHash": this.cmcdUserKey,
                    "r-ready": this.isReady,
                    "r-playing": this.isPlaying(),
                    "r-hlsVar": this.selectedVariantHeight
                })
            }, a.prototype.downloadBuf = function(a) {
                return x(this, void 0, void 0, function() {
                    var b;
                    return y(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return this.chunkState.set(a, "loading"), [4, fetch(a, {
                                    headers: {
                                        "CMCD-Session": this.buildCmcdSessionHeader()
                                    }
                                })];
                            case 1:
                                return [4, c.sent().blob()];
                            case 2:
                                return [4, c.sent().arrayBuffer()];
                            case 3:
                                return b = c.sent(), this.chunkState.set(a, "loaded"), [2, b]
                        }
                    })
                })
            }, a.prototype.appendSegmentByIdx = function(a) {
                return x(this, void 0, void 0, function() {
                    var b, c, d, e, f, g, h = this;
                    return y(this, function(i) {
                        switch (i.label) {
                            case 0:
                                return null == (b = this.playlist) ? [2] : b.segments[a] ? (c = b.segmentUrl(a), this.chunkState.has(c) ? [3, 2] : [4, this.downloadBuf(c)]) : [2];
                            case 1:
                                d = i.sent(), null == (f = this.sourceBuffer) || f.appendBuffer(d), this.isReady = !0, a === (b.segments.length || 0) - 1 && (e = function() {
                                    var a, b;
                                    null == (a = h.sourceBuffer) || a.removeEventListener("updateend", e), null == (b = h.mediaSource) || b.endOfStream()
                                }, null == (g = this.sourceBuffer) || g.addEventListener("updateend", e)), i.label = 2;
                            case 2:
                                return [2]
                        }
                    })
                })
            }, a.prototype.open = function(a, b, c) {
                return x(this, void 0, void 0, function() {
                    var d, e, f, g, h = this;
                    return y(this, function(i) {
                        switch (i.label) {
                            case 0:
                                return d = new MediaSource, this.mediaSource = d, this.objectUrl = URL.createObjectURL(d), this.videoElement.src = this.objectUrl, [4, fetch(a.toString(), {
                                    headers: {
                                        "CMCD-Session": this.buildCmcdSessionHeader()
                                    }
                                })];
                            case 1:
                                return [4, i.sent().text()];
                            case 2:
                                return e = i.sent(), f = ag.parse(a, e), this.playlist = f, this.frameRate = c, [4, new Promise(function(a, c) {
                                    var e = function() {
                                        try {
                                            var e = d.addSourceBuffer('video/webm; codecs="'.concat(b, '"'));
                                            a(e)
                                        } catch (a) {
                                            c(a)
                                        }
                                    };
                                    "open" === d.readyState ? (d.duration = f.duration(), e()) : d.addEventListener("sourceopen", function() {
                                        d.duration = f.duration(), e()
                                    })
                                })];
                            case 3:
                                return g = i.sent(), this.sourceBuffer = g, [4, this.appendSegmentByIdx(0)];
                            case 4:
                                return i.sent(), this.videoElement.ontimeupdate = function() {
                                    return x(h, void 0, void 0, function() {
                                        var a, b, c;
                                        return y(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return 0 === d.sourceBuffers.length ? [2] : (a = this.videoElement.currentTime, (b = ae(g.buffered, a)) && 3 > Math.abs(b.end - a) ? (c = f.nextSegmentIdx(a), [4, this.appendSegmentByIdx(c)]) : [3, 2]);
                                                case 1:
                                                    e.sent(), e.label = 2;
                                                case 2:
                                                    return [2]
                                            }
                                        })
                                    })
                                }, this.videoElement.onseeking = function() {
                                    return x(h, void 0, void 0, function() {
                                        var a, b;
                                        return y(this, function(c) {
                                            switch (c.label) {
                                                case 0:
                                                    return 0 === d.sourceBuffers.length ? [2] : (a = this.videoElement.currentTime, null != ae(g.buffered, a) ? [3, 2] : (b = f.segmentIdxByTime(a), [4, this.appendSegmentByIdx(b)]));
                                                case 1:
                                                    c.sent(), c.label = 2;
                                                case 2:
                                                    return [2]
                                            }
                                        })
                                    })
                                }, [2]
                        }
                    })
                })
            }, a.fetchManifestFromUrl = function(a, b) {
                return x(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return y(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return [4, fetch(a.toString(), {
                                    headers: {
                                        "CMCD-Session": S({
                                            sid: b.sessionId,
                                            cid: b.assetId,
                                            "r-app": "WWW",
                                            "r-instanceType": b.instanceType,
                                            "r-formatName": "hls",
                                            "r-userIdHash": b.userKey,
                                            "r-ready": !1
                                        })
                                    }
                                })];
                            case 1:
                                return [4, (c = g.sent()).text()];
                            case 2:
                                if (d = g.sent(), c.status < 200 || c.status >= 400) throw Error("ERROR: ".concat(c.status, " ").concat(c.statusText, "\n").concat(d));
                                if (!d.startsWith("#EXTM3U")) throw Error("not an HLS manifest");
                                return f = _((e = ag.parseMasterManifest(d, a)).streams), [2, {
                                    playlistUrl: a,
                                    manifestText: d,
                                    streams: e.streams,
                                    rbxDurationSeconds: e.rbxDurationSeconds,
                                    metadata: e.metadata,
                                    bestStream: f
                                }]
                        }
                    })
                })
            }, a.fetchManifestData = function(a, b) {
                return x(this, void 0, void 0, function() {
                    var c, d, e, f;
                    return y(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return [4, fetch(a, {
                                    method: "GET",
                                    credentials: "include"
                                })];
                            case 1:
                                return [4, (c = g.sent()).text()];
                            case 2:
                                d = g.sent();
                                try {
                                    e = JSON.parse(d)
                                } catch (a) {
                                    if (ah(c)) throw Error("Asset delivery request failed: HTTP ".concat(c.status, " ").concat(c.statusText, ": invalid JSON"));
                                    throw Error("Asset delivery returned invalid JSON")
                                }
                                return f = function(a, b) {
                                    var c, d = "object" == typeof a && null !== a ? a : {},
                                        e = Array.isArray(d.errors) ? d.errors.map(function(a) {
                                            return null == a ? void 0 : a.message
                                        }).filter(function(a) {
                                            return "string" == typeof a && a.length > 0
                                        }) : [];
                                    if (ah(b)) {
                                        var f = e.length > 0 ? ": ".concat(e.join("; ")) : "";
                                        throw Error("Asset delivery request failed: HTTP ".concat(b.status, " ").concat(b.statusText).concat(f))
                                    }
                                    var g = Array.isArray(d.locations) ? null == (c = d.locations[0]) ? void 0 : c.location : void 0;
                                    if ("string" == typeof g && g.length > 0) return new URL(g);
                                    if (e.length > 0) throw Error("Asset delivery request failed: ".concat(e.join("; ")));
                                    throw Error("Asset delivery response missing playlist location")
                                }(e, c), [2, this.fetchManifestFromUrl(f, b)]
                        }
                    })
                })
            }, a.prototype.openFromManifestData = function(a, b, c) {
                return x(this, void 0, void 0, function() {
                    var d, e, f, g;
                    return y(this, function(h) {
                        switch (h.label) {
                            case 0:
                                return d = null != c ? c : a.bestStream, this.manifestMetadata = a.metadata, this.rbxDurationSeconds = a.rbxDurationSeconds, e = Z(d), this.selectedVariantHeight = null != (f = null == e ? void 0 : e.height) ? f : 0, this.videoType = (null == (g = this.manifestMetadata) ? void 0 : g.get("RBX-VIDEOTYPE")) || "Unknown", [4, this.open(new URL(d.get("URL") || "", a.playlistUrl), $(d), d.get(U) || 60)];
                            case 1:
                                return h.sent(), b && b(this), [2]
                        }
                    })
                })
            }, a.prototype.frameVisitOffset = function() {
                return .5 / (this.frameRate || .001)
            }, a.prototype.cleanup = function() {
                try {
                    this.mediaSource && "open" === this.mediaSource.readyState && this.mediaSource.endOfStream()
                } catch (a) {}
                this.sourceBuffer = void 0, this.mediaSource = void 0, this.playlist = void 0, this.chunkState.clear(), this.objectUrl && (URL.revokeObjectURL(this.objectUrl), this.objectUrl = void 0), this.videoElement && (this.videoElement.ontimeupdate = null, this.videoElement.onseeking = null)
            }, a.getRbxDurationFromManifestData = function(a) {
                return a.rbxDurationSeconds
            }, a.prototype.getRbxDuration = function() {
                return this.rbxDurationSeconds
            }, a.prototype.getManifestMetadata = function() {
                return this.manifestMetadata
            }, a.fetchManifestDataFromAssetId = function(b, c, d) {
                return x(this, arguments, void 0, function(b, c, d, e) {
                    var f, g;
                    return void 0 === e && (e = ["main"]), y(this, function(h) {
                        return f = encodeURIComponent(btoa(JSON.stringify(e.map(function(a) {
                            return {
                                format: "hls",
                                majorVersion: "1",
                                fidelity: a
                            }
                        })))), g = "production" === c ? "https://assetdelivery.roblox.com/v2/asset?Id=".concat(b, "&&ContentRepresentationPriorityList=").concat(f) : "https://assetdelivery.".concat(c, ".robloxlabs.com/v2/asset?Id=").concat(b, "&&ContentRepresentationPriorityList=").concat(f), [2, a.fetchManifestData(g, d)]
                    })
                })
            }, a
        }(),
        aj = (0, d.f)()(function(a) {
            return {
                errorContainer: {
                    position: "relative",
                    backgroundColor: a.palette.content.static.dark,
                    width: "100%",
                    height: "100%"
                }
            }
        }),
        ak = function(a, b) {
            var d = a.manifest,
                e = a.manifestUrl,
                f = a.videoAssetId,
                g = a.environment,
                h = a.debug,
                i = a.analyticsConfig,
                j = a.enableAnalytics,
                k = a.onHoverActive,
                l = a.loop,
                m = a.fullscreenActive,
                n = a.onLoadVideoStart,
                o = a.onLoadVideoEnd,
                p = a.onLoadError,
                q = a.cmcdInstanceType,
                r = a.cmcdUserKey,
                s = a.cmcdUserId,
                z = a.maxQuality,
                A = a.adaptiveResolution,
                B = void 0 !== A && A,
                C = w(a, ["manifest", "manifestUrl", "videoAssetId", "environment", "debug", "analyticsConfig", "enableAnalytics", "onHoverActive", "loop", "fullscreenActive", "onLoadVideoStart", "onLoadVideoEnd", "onLoadError", "cmcdInstanceType", "cmcdUserKey", "cmcdUserId", "maxQuality", "adaptiveResolution"]),
                D = L(b),
                E = aj(),
                F = E.classes,
                G = E.cx,
                H = (0, c.useRef)(void 0),
                I = (0, c.useMemo)(function() {
                    var a = [];
                    try {
                        if ("u" > typeof window) {
                            var b = window.navigator.userAgent;
                            (/^((?!chrome|android).)*safari/i.test(b) && ("ManagedMediaSource" in window || a.push("Safari 16 or older is not supported")), window.MediaSource) ? MediaSource.isTypeSupported('video/webm; codecs="vp9,opus"') || a.push("WebM VP9/Opus codec is not supported in this browser"): a.push("MediaSource API is not supported in this browser")
                        }
                    } catch (b) {
                        a.push("Browser compatibility check failed")
                    }
                    return {
                        isSupported: 0 === a.length,
                        errors: a
                    }
                }, []),
                J = (0, c.useMemo)(function() {
                    return t.L.generateRandomUuid()
                }, []),
                K = (0, c.useMemo)(function() {
                    return r || (null != s && "" !== s ? (0, u.md5)(s.toString()) : void 0)
                }, [r, s]),
                M = (0, c.useMemo)(function() {
                    return {
                        instanceType: q,
                        userKey: K,
                        assetId: f,
                        sessionId: J
                    }
                }, [q, K, f, J]),
                N = function(a) {
                    var b = this,
                        d = a.videoAssetId,
                        e = a.environment,
                        f = a.manifestUrl,
                        g = a.cmcdOptions,
                        h = a.enabled,
                        i = void 0 === h || h,
                        j = a.maxQuality,
                        k = void 0 === j ? "standard" : j,
                        l = (0, c.useState)(void 0),
                        m = l[0],
                        n = l[1],
                        o = (0, c.useState)(!1),
                        p = o[0],
                        q = o[1],
                        r = (0, c.useState)(null),
                        s = r[0],
                        t = r[1],
                        u = (0, c.useCallback)(function() {
                            return x(b, void 0, void 0, function() {
                                var a, b, c;
                                return y(this, function(h) {
                                    switch (h.label) {
                                        case 0:
                                            if (!i || !(f || d && e)) return [2];
                                            h.label = 1;
                                        case 1:
                                            return h.trys.push([1, 6, 7, 8]), q(!0), t(null), f ? (a = new URL(f), b = n, [4, ai.fetchManifestFromUrl(a, g)]) : [3, 3];
                                        case 2:
                                            return b.apply(void 0, [h.sent()]), [3, 5];
                                        case 3:
                                            return c = n, [4, ai.fetchManifestDataFromAssetId(d, e, g, ab[k])];
                                        case 4:
                                            c.apply(void 0, [h.sent()]), h.label = 5;
                                        case 5:
                                            return [3, 8];
                                        case 6:
                                            return t(h.sent()), n(void 0), [3, 8];
                                        case 7:
                                            return q(!1), [7];
                                        case 8:
                                            return [2]
                                    }
                                })
                            })
                        }, [d, e, f, i, g, k]),
                        v = null == m ? void 0 : m.rbxDurationSeconds;
                    return (0, c.useEffect)(function() {
                        u()
                    }, [u]), {
                        manifest: m,
                        durationInSeconds: v,
                        loading: p,
                        error: s,
                        refetch: (0, c.useCallback)(function() {
                            u()
                        }, [u])
                    }
                }({
                    videoAssetId: f,
                    environment: g,
                    manifestUrl: e,
                    enabled: !d && I.isSupported,
                    cmcdOptions: M,
                    maxQuality: void 0 === z ? "standard" : z
                }),
                O = d || N.manifest,
                P = void 0 !== O && I.isSupported && !N.error;
            return (0, c.useEffect)(function() {
                N.error && p && p(N.error)
            }, [N.error, p]), (0, c.useEffect)(function() {
                !I.isSupported && p && p(Error("Browser not supported: ".concat(I.errors.join(", "))))
            }, [p, I.isSupported, I.errors]), (0, c.useEffect)(function() {
                var a = D.current;
                if (null != a && void 0 !== O && I.isSupported && !N.error) {
                    var b, c, d = B ? function(a, b) {
                        if (a.length <= 1) return a[0];
                        var c = b.width,
                            d = b.height,
                            e = b.devicePixelRatio;
                        if (c <= 0 || d <= 0) return _(a);
                        var f = e > 0 ? e : 1,
                            g = c * f,
                            h = d * f,
                            i = a.map(function(a) {
                                return {
                                    stream: a,
                                    res: Z(a)
                                }
                            }).filter(function(a) {
                                return null != a.res && a.res.width > 0 && a.res.height > 0
                            });
                        if (0 === i.length) return _(a);
                        var j = i.filter(function(a) {
                            var b = a.res;
                            return b.width >= g && b.height >= h
                        });
                        return j.length > 0 ? j.reduce(function(a, b) {
                            return aa(b.res) < aa(a.res) ? b : a
                        }).stream : i.reduce(function(a, b) {
                            return aa(b.res) > aa(a.res) ? b : a
                        }).stream
                    }(O.streams, (b = "function" == typeof a.getBoundingClientRect ? a.getBoundingClientRect() : {
                        width: 0,
                        height: 0
                    }, c = "u" > typeof window && window.devicePixelRatio > 0 ? window.devicePixelRatio : 1, {
                        width: b.width,
                        height: b.height,
                        devicePixelRatio: c
                    })) : O.bestStream;
                    return x(void 0, void 0, void 0, function() {
                            var b, c;
                            return y(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        return e.trys.push([0, 2, , 3]), null == n || n(), H.current = b = new ai(a, M), [4, b.openFromManifestData(O, function() {
                                            null == o || o()
                                        }, d)];
                                    case 1:
                                        return e.sent(), [3, 3];
                                    case 2:
                                        return c = e.sent(), p && c instanceof Error && p(c), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        }),
                        function() {
                            H.current && (H.current.cleanup(), H.current = void 0)
                        }
                }
            }, [B, O, D, n, o, p, N.error, I.isSupported, M]), P ? c.default.createElement(R, v({
                ref: D,
                debug: void 0 !== h && h,
                analyticsConfig: i,
                enableAnalytics: j,
                onHoverActive: void 0 !== k && k,
                loop: void 0 !== l && l,
                fullscreenActive: void 0 !== m && m
            }, C)) : c.default.createElement("div", {
                className: G(C.className, F.errorContainer)
            })
        };
    ak.displayName = "RobloxVideoPlayer";
    var al = c.default.forwardRef(ak);
    a.s(["Q", 0, Q, "g", 0, al], 363717)
}]);

//# debugId=991d75fb-8c36-11f1-25ac-598ba678b734
//# sourceMappingURL=1g97b60-hnk4s.js.map