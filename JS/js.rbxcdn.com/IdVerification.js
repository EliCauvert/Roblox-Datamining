! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "fbf5004ae1983629549bd97fa183556e4a49359b"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "9467031b-5ec7-4e37-ac04-8634470004ad", e._sentryDebugIdIdentifier = "sentry-dbid-9467031b-5ec7-4e37-ac04-8634470004ad")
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
            611: function(e, t, n) {
                var r = n(844);
                !
                /*!
                	Copyright (c) 2018 Jed Watson.
                	Licensed under the MIT License (MIT), see
                	http://jedwatson.github.io/classnames
                */
                function() {
                    "use strict";
                    var t = {}.hasOwnProperty;

                    function n() {
                        for (var e = "", a = 0; a < arguments.length; a++) {
                            var o = arguments[a];
                            o && (e = i(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : r._(e)) !== "object") return "";
                                if (Array.isArray(e)) return n.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var a = "";
                                for (var o in e) t.call(e, o) && e[o] && (a = i(a, o));
                                return a
                            }(o)))
                        }
                        return e
                    }

                    function i(e, t) {
                        return t ? e ? e + " " + t : e + t : e
                    }
                    e.exports ? (n.default = n, e.exports = n) : "function" == typeof define && "object" === r._(define.amd) && define.amd ? define("classnames", [], function() {
                        return n
                    }) : window.classNames = n
                }()
            },
            685: function(e) {
                "use strict";
                var t = {
                    single_source_shortest_paths: function(e, n, r) {
                        var i, a, o, s, l, c, u, h = {},
                            f = {};
                        f[n] = 0;
                        var d = t.PriorityQueue.make();
                        for (d.push(n, 0); !d.empty();)
                            for (o in a = (i = d.pop()).value, s = i.cost, l = e[a] || {}) l.hasOwnProperty(o) && (c = s + l[o], u = f[o], (void 0 === f[o] || u > c) && (f[o] = c, d.push(o, c), h[o] = a));
                        if (void 0 !== r && void 0 === f[r]) throw Error(["Could not find a path from ", n, " to ", r, "."].join(""));
                        return h
                    },
                    extract_shortest_path_from_predecessor_list: function(e, t) {
                        for (var n = [], r = t; r;) n.push(r), e[r], r = e[r];
                        return n.reverse(), n
                    },
                    find_path: function(e, n, r) {
                        var i = t.single_source_shortest_paths(e, n, r);
                        return t.extract_shortest_path_from_predecessor_list(i, r)
                    },
                    PriorityQueue: {
                        make: function(e) {
                            var n, r = t.PriorityQueue,
                                i = {};
                            for (n in e = e || {}, r) r.hasOwnProperty(n) && (i[n] = r[n]);
                            return i.queue = [], i.sorter = e.sorter || r.default_sorter, i
                        },
                        default_sorter: function(e, t) {
                            return e.cost - t.cost
                        },
                        push: function(e, t) {
                            this.queue.push({
                                value: e,
                                cost: t
                            }), this.queue.sort(this.sorter)
                        },
                        pop: function() {
                            return this.queue.shift()
                        },
                        empty: function() {
                            return 0 === this.queue.length
                        }
                    }
                };
                e.exports = t
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, i, a = {
                        exports: {}
                    },
                    o = a.exports = {};

                function s() {
                    throw Error("setTimeout has not been defined")
                }

                function l() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    n = "function" == typeof setTimeout ? setTimeout : s
                } catch (e) {
                    n = s
                }
                try {
                    r = "function" == typeof clearTimeout ? clearTimeout : l
                } catch (e) {
                    r = l
                }

                function c(e) {
                    if (n === setTimeout) return setTimeout(e, 0);
                    if ((n === s || !n) && setTimeout) return n = setTimeout, setTimeout(e, 0);
                    try {
                        return n(e, 0)
                    } catch (t) {
                        try {
                            return n.call(null, e, 0)
                        } catch (t) {
                            return n.call(this, e, 0)
                        }
                    }
                }
                var u = [],
                    h = !1,
                    f = -1;

                function d() {
                    h && i && (h = !1, i.length ? u = i.concat(u) : f = -1, u.length && p())
                }

                function p() {
                    if (!h) {
                        var e = c(d);
                        h = !0;
                        for (var t = u.length; t;) {
                            for (i = u, u = []; ++f < t;) i && i[f].run();
                            f = -1, t = u.length
                        }
                        i = null, h = !1,
                            function(e) {
                                if (r === clearTimeout) return clearTimeout(e);
                                if ((r === l || !r) && clearTimeout) return r = clearTimeout, clearTimeout(e);
                                try {
                                    r(e)
                                } catch (t) {
                                    try {
                                        return r.call(null, e)
                                    } catch (t) {
                                        return r.call(this, e)
                                    }
                                }
                            }(e)
                    }
                }

                function m(e, t) {
                    this.fun = e, this.array = t
                }

                function v() {}

                function g() {}
                o.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    u.push(new m(e, t)), 1 !== u.length || h || c(p)
                }, m.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, o.title = "browser", o.browser = !0, o.env = {}, o.argv = [], o.version = "", o.versions = {}, o.on = v, o.addListener = v, o.once = v, o.off = v, o.removeListener = v, o.removeAllListeners = v, o.emit = v, o.prependListener = v, o.prependOnceListener = v, o.listeners = function(e) {
                    return []
                }, o.binding = function(e) {
                    throw Error("process.binding is not supported")
                }, o.cwd = function() {
                    return "/"
                }, o.chdir = function(e) {
                    throw Error("process.chdir is not supported")
                }, o.umask = function() {
                    return 0
                };
                var y = a.exports.browser,
                    b = a.exports.binding,
                    E = {},
                    A = "browser",
                    w = "browser",
                    x = "browser",
                    C = [],
                    N = {
                        nextTick: a.exports.nextTick,
                        title: a.exports.title,
                        browser: y,
                        env: a.exports.env,
                        argv: a.exports.argv,
                        version: a.exports.version,
                        versions: a.exports.versions,
                        on: a.exports.on,
                        addListener: a.exports.addListener,
                        once: a.exports.once,
                        off: a.exports.off,
                        removeListener: a.exports.removeListener,
                        removeAllListeners: a.exports.removeAllListeners,
                        emit: a.exports.emit,
                        emitWarning: g,
                        prependListener: a.exports.prependListener,
                        prependOnceListener: a.exports.prependOnceListener,
                        listeners: a.exports.listeners,
                        binding: b,
                        cwd: a.exports.cwd,
                        chdir: a.exports.chdir,
                        umask: a.exports.umask,
                        exit: g,
                        pid: 1,
                        features: E,
                        kill: g,
                        dlopen: g,
                        uptime: g,
                        memoryUsage: g,
                        uvCounters: g,
                        platform: A,
                        arch: w,
                        execPath: x,
                        execArgv: C
                    };
                t.addListener = a.exports.addListener, t.arch = w, t.argv = a.exports.argv, t.binding = b, t.browser = y, t.chdir = a.exports.chdir, t.cwd = a.exports.cwd, t.default = N, t.dlopen = g, t.emit = a.exports.emit, t.emitWarning = g, t.env = a.exports.env, t.execArgv = C, t.execPath = x, t.exit = g, t.features = E, t.kill = g, t.listeners = a.exports.listeners, t.memoryUsage = g, t.nextTick = a.exports.nextTick, t.off = a.exports.off, t.on = a.exports.on, t.once = a.exports.once, t.pid = 1, t.platform = A, t.prependListener = a.exports.prependListener, t.prependOnceListener = a.exports.prependOnceListener, t.removeAllListeners = a.exports.removeAllListeners, t.removeListener = a.exports.removeListener, t.title = a.exports.title, t.umask = a.exports.umask, t.uptime = g, t.uvCounters = g, t.version = a.exports.version, t.versions = a.exports.versions, e.exports = N
            },
            741: function(e, t, n) {
                var r = n(711),
                    i = n(7),
                    a = n(709),
                    o = n(386);

                function s(e, t, n, a, o) {
                    var s = [].slice.call(arguments, 1),
                        l = s.length,
                        c = "function" == typeof s[l - 1];
                    if (!c && !r()) throw Error("Callback required as last argument");
                    if (c) {
                        if (l < 2) throw Error("Too few arguments provided");
                        2 === l ? (o = n, n = t, t = a = void 0) : 3 === l && (t.getContext && void 0 === o ? (o = a, a = void 0) : (o = a, a = n, n = t, t = void 0))
                    } else {
                        if (l < 1) throw Error("Too few arguments provided");
                        return 1 === l ? (n = t, t = a = void 0) : 2 !== l || t.getContext || (a = n, n = t, t = void 0), new Promise(function(r, o) {
                            try {
                                var s = i.create(n, a);
                                r(e(s, t, a))
                            } catch (e) {
                                o(e)
                            }
                        })
                    }
                    try {
                        var u = i.create(n, a);
                        o(null, e(u, t, a))
                    } catch (e) {
                        o(e)
                    }
                }
                t.create = i.create, t.toCanvas = s.bind(null, a.render), t.toDataURL = s.bind(null, a.renderToDataURL), t.toString = s.bind(null, function(e, t, n) {
                    return o.render(e, n)
                })
            },
            711: function(e) {
                e.exports = function() {
                    return "function" == typeof Promise && Promise.prototype && Promise.prototype.then
                }
            },
            667: function(e, t, n) {
                var r = n(756).getSymbolSize;
                t.getRowColCoords = function(e) {
                    if (1 === e) return [];
                    for (var t = Math.floor(e / 7) + 2, n = r(e), i = 145 === n ? 26 : 2 * Math.ceil((n - 13) / (2 * t - 2)), a = [n - 7], o = 1; o < t - 1; o++) a[o] = a[o - 1] - i;
                    return a.push(6), a.reverse()
                }, t.getPositions = function(e) {
                    for (var n = [], r = t.getRowColCoords(e), i = r.length, a = 0; a < i; a++)
                        for (var o = 0; o < i; o++)(0 !== a || 0 !== o) && (0 !== a || o !== i - 1) && (a !== i - 1 || 0 !== o) && n.push([r[a], r[o]]);
                    return n
                }
            },
            92: function(e, t, n) {
                var r = n(594),
                    i = ["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", " ", "$", "%", "*", "+", "-", ".", "/", ":"];

                function a(e) {
                    this.mode = r.ALPHANUMERIC, this.data = e
                }
                a.getBitsLength = function(e) {
                    return 11 * Math.floor(e / 2) + e % 2 * 6
                }, a.prototype.getLength = function() {
                    return this.data.length
                }, a.prototype.getBitsLength = function() {
                    return a.getBitsLength(this.data.length)
                }, a.prototype.write = function(e) {
                    var t;
                    for (t = 0; t + 2 <= this.data.length; t += 2) {
                        var n = 45 * i.indexOf(this.data[t]);
                        n += i.indexOf(this.data[t + 1]), e.put(n, 11)
                    }
                    this.data.length % 2 && e.put(i.indexOf(this.data[t]), 6)
                }, e.exports = a
            },
            477: function(e) {
                function t() {
                    this.buffer = [], this.length = 0
                }
                t.prototype = {
                    get: function(e) {
                        var t = Math.floor(e / 8);
                        return (this.buffer[t] >>> 7 - e % 8 & 1) == 1
                    },
                    put: function(e, t) {
                        for (var n = 0; n < t; n++) this.putBit((e >>> t - n - 1 & 1) == 1)
                    },
                    getLengthInBits: function() {
                        return this.length
                    },
                    putBit: function(e) {
                        var t = Math.floor(this.length / 8);
                        this.buffer.length <= t && this.buffer.push(0), e && (this.buffer[t] |= 128 >>> this.length % 8), this.length++
                    }
                }, e.exports = t
            },
            898: function(e) {
                function t(e) {
                    if (!e || e < 1) throw Error("BitMatrix size must be defined and greater than 0");
                    this.size = e, this.data = new Uint8Array(e * e), this.reservedBit = new Uint8Array(e * e)
                }
                t.prototype.set = function(e, t, n, r) {
                    var i = e * this.size + t;
                    this.data[i] = n, r && (this.reservedBit[i] = !0)
                }, t.prototype.get = function(e, t) {
                    return this.data[e * this.size + t]
                }, t.prototype.xor = function(e, t, n) {
                    this.data[e * this.size + t] ^= n
                }, t.prototype.isReserved = function(e, t) {
                    return this.reservedBit[e * this.size + t]
                }, e.exports = t
            },
            124: function(e, t, n) {
                var r = n(594);

                function i(e) {
                    this.mode = r.BYTE, "string" == typeof e ? this.data = new TextEncoder().encode(e) : this.data = new Uint8Array(e)
                }
                i.getBitsLength = function(e) {
                    return 8 * e
                }, i.prototype.getLength = function() {
                    return this.data.length
                }, i.prototype.getBitsLength = function() {
                    return i.getBitsLength(this.data.length)
                }, i.prototype.write = function(e) {
                    for (var t = 0, n = this.data.length; t < n; t++) e.put(this.data[t], 8)
                }, e.exports = i
            },
            908: function(e, t, n) {
                var r = n(847),
                    i = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 2, 2, 4, 1, 2, 4, 4, 2, 4, 4, 4, 2, 4, 6, 5, 2, 4, 6, 6, 2, 5, 8, 8, 4, 5, 8, 8, 4, 5, 8, 11, 4, 8, 10, 11, 4, 9, 12, 16, 4, 9, 16, 16, 6, 10, 12, 18, 6, 10, 17, 16, 6, 11, 16, 19, 6, 13, 18, 21, 7, 14, 21, 25, 8, 16, 20, 25, 8, 17, 23, 25, 9, 17, 23, 34, 9, 18, 25, 30, 10, 20, 27, 32, 12, 21, 29, 35, 12, 23, 34, 37, 12, 25, 34, 40, 13, 26, 35, 42, 14, 28, 38, 45, 15, 29, 40, 48, 16, 31, 43, 51, 17, 33, 45, 54, 18, 35, 48, 57, 19, 37, 51, 60, 19, 38, 53, 63, 20, 40, 56, 66, 21, 43, 59, 70, 22, 45, 62, 74, 24, 47, 65, 77, 25, 49, 68, 81],
                    a = [7, 10, 13, 17, 10, 16, 22, 28, 15, 26, 36, 44, 20, 36, 52, 64, 26, 48, 72, 88, 36, 64, 96, 112, 40, 72, 108, 130, 48, 88, 132, 156, 60, 110, 160, 192, 72, 130, 192, 224, 80, 150, 224, 264, 96, 176, 260, 308, 104, 198, 288, 352, 120, 216, 320, 384, 132, 240, 360, 432, 144, 280, 408, 480, 168, 308, 448, 532, 180, 338, 504, 588, 196, 364, 546, 650, 224, 416, 600, 700, 224, 442, 644, 750, 252, 476, 690, 816, 270, 504, 750, 900, 300, 560, 810, 960, 312, 588, 870, 1050, 336, 644, 952, 1110, 360, 700, 1020, 1200, 390, 728, 1050, 1260, 420, 784, 1140, 1350, 450, 812, 1200, 1440, 480, 868, 1290, 1530, 510, 924, 1350, 1620, 540, 980, 1440, 1710, 570, 1036, 1530, 1800, 570, 1064, 1590, 1890, 600, 1120, 1680, 1980, 630, 1204, 1770, 2100, 660, 1260, 1860, 2220, 720, 1316, 1950, 2310, 750, 1372, 2040, 2430];
                t.getBlocksCount = function(e, t) {
                    switch (t) {
                        case r.L:
                            return i[(e - 1) * 4 + 0];
                        case r.M:
                            return i[(e - 1) * 4 + 1];
                        case r.Q:
                            return i[(e - 1) * 4 + 2];
                        case r.H:
                            return i[(e - 1) * 4 + 3];
                        default:
                            return
                    }
                }, t.getTotalCodewordsCount = function(e, t) {
                    switch (t) {
                        case r.L:
                            return a[(e - 1) * 4 + 0];
                        case r.M:
                            return a[(e - 1) * 4 + 1];
                        case r.Q:
                            return a[(e - 1) * 4 + 2];
                        case r.H:
                            return a[(e - 1) * 4 + 3];
                        default:
                            return
                    }
                }
            },
            847: function(e, t) {
                t.L = {
                    bit: 1
                }, t.M = {
                    bit: 0
                }, t.Q = {
                    bit: 3
                }, t.H = {
                    bit: 2
                }, t.isValid = function(e) {
                    return e && void 0 !== e.bit && e.bit >= 0 && e.bit < 4
                }, t.from = function(e, n) {
                    if (t.isValid(e)) return e;
                    try {
                        if ("string" != typeof e) throw Error("Param is not a string");
                        switch (e.toLowerCase()) {
                            case "l":
                            case "low":
                                return t.L;
                            case "m":
                            case "medium":
                                return t.M;
                            case "q":
                            case "quartile":
                                return t.Q;
                            case "h":
                            case "high":
                                return t.H;
                            default:
                                throw Error("Unknown EC Level: " + e)
                        }
                    } catch (e) {
                        return n
                    }
                }
            },
            286: function(e, t, n) {
                var r = n(756).getSymbolSize;
                t.getPositions = function(e) {
                    var t = r(e);
                    return [
                        [0, 0],
                        [t - 7, 0],
                        [0, t - 7]
                    ]
                }
            },
            471: function(e, t, n) {
                var r = n(756),
                    i = r.getBCHDigit(1335);
                t.getEncodedBits = function(e, t) {
                    for (var n = e.bit << 3 | t, a = n << 10; r.getBCHDigit(a) - i >= 0;) a ^= 1335 << r.getBCHDigit(a) - i;
                    return (n << 10 | a) ^ 21522
                }
            },
            601: function(e, t) {
                for (var n = new Uint8Array(512), r = new Uint8Array(256), i = 1, a = 0; a < 255; a++) n[a] = i, r[i] = a, 256 & (i <<= 1) && (i ^= 285);
                for (var o = 255; o < 512; o++) n[o] = n[o - 255];
                t.log = function(e) {
                    if (e < 1) throw Error("log(" + e + ")");
                    return r[e]
                }, t.exp = function(e) {
                    return n[e]
                }, t.mul = function(e, t) {
                    return 0 === e || 0 === t ? 0 : n[r[e] + r[t]]
                }
            },
            791: function(e, t, n) {
                var r = n(594),
                    i = n(756);

                function a(e) {
                    this.mode = r.KANJI, this.data = e
                }
                a.getBitsLength = function(e) {
                    return 13 * e
                }, a.prototype.getLength = function() {
                    return this.data.length
                }, a.prototype.getBitsLength = function() {
                    return a.getBitsLength(this.data.length)
                }, a.prototype.write = function(e) {
                    var t;
                    for (t = 0; t < this.data.length; t++) {
                        var n = i.toSJIS(this.data[t]);
                        if (n >= 33088 && n <= 40956) n -= 33088;
                        else if (n >= 57408 && n <= 60351) n -= 49472;
                        else throw Error("Invalid SJIS character: " + this.data[t] + "\nMake sure your charset is UTF-8");
                        n = (n >>> 8 & 255) * 192 + (255 & n), e.put(n, 13)
                    }
                }, e.exports = a
            },
            682: function(e, t) {
                t.Patterns = {
                    PATTERN000: 0,
                    PATTERN001: 1,
                    PATTERN010: 2,
                    PATTERN011: 3,
                    PATTERN100: 4,
                    PATTERN101: 5,
                    PATTERN110: 6,
                    PATTERN111: 7
                };
                t.isValid = function(e) {
                    return null != e && "" !== e && !isNaN(e) && e >= 0 && e <= 7
                }, t.from = function(e) {
                    return t.isValid(e) ? parseInt(e, 10) : void 0
                }, t.getPenaltyN1 = function(e) {
                    for (var t = e.size, n = 0, r = 0, i = 0, a = null, o = null, s = 0; s < t; s++) {
                        r = i = 0, a = o = null;
                        for (var l = 0; l < t; l++) {
                            var c = e.get(s, l);
                            c === a ? r++ : (r >= 5 && (n += 3 + (r - 5)), a = c, r = 1), (c = e.get(l, s)) === o ? i++ : (i >= 5 && (n += 3 + (i - 5)), o = c, i = 1)
                        }
                        r >= 5 && (n += 3 + (r - 5)), i >= 5 && (n += 3 + (i - 5))
                    }
                    return n
                }, t.getPenaltyN2 = function(e) {
                    for (var t = e.size, n = 0, r = 0; r < t - 1; r++)
                        for (var i = 0; i < t - 1; i++) {
                            var a = e.get(r, i) + e.get(r, i + 1) + e.get(r + 1, i) + e.get(r + 1, i + 1);
                            (4 === a || 0 === a) && n++
                        }
                    return 3 * n
                }, t.getPenaltyN3 = function(e) {
                    for (var t = e.size, n = 0, r = 0, i = 0, a = 0; a < t; a++) {
                        r = i = 0;
                        for (var o = 0; o < t; o++) r = r << 1 & 2047 | e.get(a, o), o >= 10 && (1488 === r || 93 === r) && n++, i = i << 1 & 2047 | e.get(o, a), o >= 10 && (1488 === i || 93 === i) && n++
                    }
                    return 40 * n
                }, t.getPenaltyN4 = function(e) {
                    for (var t = 0, n = e.data.length, r = 0; r < n; r++) t += e.data[r];
                    return 10 * Math.abs(Math.ceil(100 * t / n / 5) - 10)
                }, t.applyMask = function(e, n) {
                    for (var r = n.size, i = 0; i < r; i++)
                        for (var a = 0; a < r; a++) n.isReserved(a, i) || n.xor(a, i, function(e, n, r) {
                            switch (e) {
                                case t.Patterns.PATTERN000:
                                    return (n + r) % 2 == 0;
                                case t.Patterns.PATTERN001:
                                    return n % 2 == 0;
                                case t.Patterns.PATTERN010:
                                    return r % 3 == 0;
                                case t.Patterns.PATTERN011:
                                    return (n + r) % 3 == 0;
                                case t.Patterns.PATTERN100:
                                    return (Math.floor(n / 2) + Math.floor(r / 3)) % 2 == 0;
                                case t.Patterns.PATTERN101:
                                    return n * r % 2 + n * r % 3 == 0;
                                case t.Patterns.PATTERN110:
                                    return (n * r % 2 + n * r % 3) % 2 == 0;
                                case t.Patterns.PATTERN111:
                                    return (n * r % 3 + (n + r) % 2) % 2 == 0;
                                default:
                                    throw Error("bad maskPattern:" + e)
                            }
                        }(e, a, i))
                }, t.getBestMask = function(e, n) {
                    for (var r = Object.keys(t.Patterns).length, i = 0, a = 1 / 0, o = 0; o < r; o++) {
                        n(o), t.applyMask(o, e);
                        var s = t.getPenaltyN1(e) + t.getPenaltyN2(e) + t.getPenaltyN3(e) + t.getPenaltyN4(e);
                        t.applyMask(o, e), s < a && (a = s, i = o)
                    }
                    return i
                }
            },
            594: function(e, t, n) {
                var r = n(352),
                    i = n(318);
                t.NUMERIC = {
                    id: "Numeric",
                    bit: 1,
                    ccBits: [10, 12, 14]
                }, t.ALPHANUMERIC = {
                    id: "Alphanumeric",
                    bit: 2,
                    ccBits: [9, 11, 13]
                }, t.BYTE = {
                    id: "Byte",
                    bit: 4,
                    ccBits: [8, 16, 16]
                }, t.KANJI = {
                    id: "Kanji",
                    bit: 8,
                    ccBits: [8, 10, 12]
                }, t.MIXED = {
                    bit: -1
                }, t.getCharCountIndicator = function(e, t) {
                    if (!e.ccBits) throw Error("Invalid mode: " + e);
                    if (!r.isValid(t)) throw Error("Invalid version: " + t);
                    return t >= 1 && t < 10 ? e.ccBits[0] : t < 27 ? e.ccBits[1] : e.ccBits[2]
                }, t.getBestModeForData = function(e) {
                    return i.testNumeric(e) ? t.NUMERIC : i.testAlphanumeric(e) ? t.ALPHANUMERIC : i.testKanji(e) ? t.KANJI : t.BYTE
                }, t.toString = function(e) {
                    if (e && e.id) return e.id;
                    throw Error("Invalid mode")
                }, t.isValid = function(e) {
                    return e && e.bit && e.ccBits
                }, t.from = function(e, n) {
                    if (t.isValid(e)) return e;
                    try {
                        if ("string" != typeof e) throw Error("Param is not a string");
                        switch (e.toLowerCase()) {
                            case "numeric":
                                return t.NUMERIC;
                            case "alphanumeric":
                                return t.ALPHANUMERIC;
                            case "kanji":
                                return t.KANJI;
                            case "byte":
                                return t.BYTE;
                            default:
                                throw Error("Unknown mode: " + e)
                        }
                    } catch (e) {
                        return n
                    }
                }
            },
            215: function(e, t, n) {
                var r = n(594);

                function i(e) {
                    this.mode = r.NUMERIC, this.data = e.toString()
                }
                i.getBitsLength = function(e) {
                    return 10 * Math.floor(e / 3) + (e % 3 ? e % 3 * 3 + 1 : 0)
                }, i.prototype.getLength = function() {
                    return this.data.length
                }, i.prototype.getBitsLength = function() {
                    return i.getBitsLength(this.data.length)
                }, i.prototype.write = function(e) {
                    for (t = 0; t + 3 <= this.data.length; t += 3) n = parseInt(this.data.substr(t, 3), 10), e.put(n, 10);
                    var t, n, r = this.data.length - t;
                    r > 0 && (n = parseInt(this.data.substr(t), 10), e.put(n, 3 * r + 1))
                }, e.exports = i
            },
            827: function(e, t, n) {
                var r = n(601);
                t.mul = function(e, t) {
                    for (var n = new Uint8Array(e.length + t.length - 1), i = 0; i < e.length; i++)
                        for (var a = 0; a < t.length; a++) n[i + a] ^= r.mul(e[i], t[a]);
                    return n
                }, t.mod = function(e, t) {
                    for (var n = new Uint8Array(e); n.length - t.length >= 0;) {
                        for (var i = n[0], a = 0; a < t.length; a++) n[a] ^= r.mul(t[a], i);
                        for (var o = 0; o < n.length && 0 === n[o];) o++;
                        n = n.slice(o)
                    }
                    return n
                }, t.generateECPolynomial = function(e) {
                    for (var n = new Uint8Array([1]), i = 0; i < e; i++) n = t.mul(n, new Uint8Array([1, r.exp(i)]));
                    return n
                }
            },
            7: function(e, t, n) {
                var r = n(756),
                    i = n(847),
                    a = n(477),
                    o = n(898),
                    s = n(667),
                    l = n(286),
                    c = n(682),
                    u = n(908),
                    h = n(418),
                    f = n(537),
                    d = n(471),
                    p = n(594),
                    m = n(743);

                function v(e, t, n) {
                    var r, i, a = e.size,
                        o = d.getEncodedBits(t, n);
                    for (r = 0; r < 15; r++) i = (o >> r & 1) == 1, r < 6 ? e.set(r, 8, i, !0) : r < 8 ? e.set(r + 1, 8, i, !0) : e.set(a - 15 + r, 8, i, !0), r < 8 ? e.set(8, a - r - 1, i, !0) : r < 9 ? e.set(8, 15 - r - 1 + 1, i, !0) : e.set(8, 15 - r - 1, i, !0);
                    e.set(a - 8, 8, 1, !0)
                }
                t.create = function(e, t) {
                    if (void 0 === e || "" === e) throw Error("No input text");
                    var n, d, g = i.M;
                    return void 0 !== t && (g = i.from(t.errorCorrectionLevel, i.M), n = f.from(t.version), d = c.from(t.maskPattern), t.toSJISFunc && r.setToSJISFunction(t.toSJISFunc)),
                        function(e, t, n, i) {
                            if (Array.isArray(e)) d = m.fromArray(e);
                            else if ("string" == typeof e) {
                                var d, g = t;
                                if (!g) {
                                    var y = m.rawSplit(e);
                                    g = f.getBestVersionForData(y, n)
                                }
                                d = m.fromString(e, g || 40)
                            } else throw Error("Invalid data");
                            var b = f.getBestVersionForData(d, n);
                            if (!b) throw Error("The amount of data is too big to be stored in a QR Code");
                            if (t) {
                                if (t < b) throw Error("\nThe chosen QR Code version cannot contain this amount of data.\nMinimum version required to store current data is: " + b + ".\n")
                            } else t = b;
                            var E = function(e, t, n) {
                                    var i = new a;
                                    n.forEach(function(t) {
                                        i.put(t.mode.bit, 4), i.put(t.getLength(), p.getCharCountIndicator(t.mode, e)), t.write(i)
                                    });
                                    var o = (r.getSymbolTotalCodewords(e) - u.getTotalCodewordsCount(e, t)) * 8;
                                    for (i.getLengthInBits() + 4 <= o && i.put(0, 4); i.getLengthInBits() % 8 != 0;) i.putBit(0);
                                    for (var s = (o - i.getLengthInBits()) / 8, l = 0; l < s; l++) i.put(l % 2 ? 17 : 236, 8);
                                    return function(e, t, n) {
                                        for (var i, a, o = r.getSymbolTotalCodewords(t), s = o - u.getTotalCodewordsCount(t, n), l = u.getBlocksCount(t, n), c = o % l, f = l - c, d = Math.floor(o / l), p = Math.floor(s / l), m = p + 1, v = d - p, g = new h(v), y = 0, b = Array(l), E = Array(l), A = 0, w = new Uint8Array(e.buffer), x = 0; x < l; x++) {
                                            var C = x < f ? p : m;
                                            b[x] = w.slice(y, y + C), E[x] = g.encode(b[x]), y += C, A = Math.max(A, C)
                                        }
                                        var N = new Uint8Array(o),
                                            S = 0;
                                        for (i = 0; i < A; i++)
                                            for (a = 0; a < l; a++) i < b[a].length && (N[S++] = b[a][i]);
                                        for (i = 0; i < v; i++)
                                            for (a = 0; a < l; a++) N[S++] = E[a][i];
                                        return N
                                    }(i, e, t)
                                }(t, n, d),
                                A = new o(r.getSymbolSize(t));
                            ! function(e, t) {
                                for (var n = e.size, r = l.getPositions(t), i = 0; i < r.length; i++)
                                    for (var a = r[i][0], o = r[i][1], s = -1; s <= 7; s++)
                                        if (!(a + s <= -1) && !(n <= a + s))
                                            for (var c = -1; c <= 7; c++) o + c <= -1 || n <= o + c || (s >= 0 && s <= 6 && (0 === c || 6 === c) || c >= 0 && c <= 6 && (0 === s || 6 === s) || s >= 2 && s <= 4 && c >= 2 && c <= 4 ? e.set(a + s, o + c, !0, !0) : e.set(a + s, o + c, !1, !0))
                            }(A, t);
                            for (var w = A.size, x = 8; x < w - 8; x++) {
                                var C = x % 2 == 0;
                                A.set(x, 6, C, !0), A.set(6, x, C, !0)
                            }
                            return ! function(e, t) {
                                for (var n = s.getPositions(t), r = 0; r < n.length; r++)
                                    for (var i = n[r][0], a = n[r][1], o = -2; o <= 2; o++)
                                        for (var l = -2; l <= 2; l++) - 2 === o || 2 === o || -2 === l || 2 === l || 0 === o && 0 === l ? e.set(i + o, a + l, !0, !0) : e.set(i + o, a + l, !1, !0)
                            }(A, t), v(A, n, 0), t >= 7 && function(e, t) {
                                for (var n, r, i, a = e.size, o = f.getEncodedBits(t), s = 0; s < 18; s++) n = Math.floor(s / 3), r = s % 3 + a - 8 - 3, i = (o >> s & 1) == 1, e.set(n, r, i, !0), e.set(r, n, i, !0)
                            }(A, t), ! function(e, t) {
                                for (var n = e.size, r = -1, i = n - 1, a = 7, o = 0, s = n - 1; s > 0; s -= 2)
                                    for (6 === s && s--;;) {
                                        for (var l = 0; l < 2; l++)
                                            if (!e.isReserved(i, s - l)) {
                                                var c = !1;
                                                o < t.length && (c = (t[o] >>> a & 1) == 1), e.set(i, s - l, c), -1 == --a && (o++, a = 7)
                                            } if ((i += r) < 0 || n <= i) {
                                            i -= r, r = -r;
                                            break
                                        }
                                    }
                            }(A, E), isNaN(i) && (i = c.getBestMask(A, v.bind(null, A, n))), c.applyMask(i, A), v(A, n, i), {
                                modules: A,
                                version: t,
                                errorCorrectionLevel: n,
                                maskPattern: i,
                                segments: d
                            }
                        }(e, n, g, d)
                }
            },
            418: function(e, t, n) {
                var r = n(827);

                function i(e) {
                    this.genPoly = void 0, this.degree = e, this.degree && this.initialize(this.degree)
                }
                i.prototype.initialize = function(e) {
                    this.degree = e, this.genPoly = r.generateECPolynomial(this.degree)
                }, i.prototype.encode = function(e) {
                    if (!this.genPoly) throw Error("Encoder not initialized");
                    var t = new Uint8Array(e.length + this.degree);
                    t.set(e);
                    var n = r.mod(t, this.genPoly),
                        i = this.degree - n.length;
                    if (i > 0) {
                        var a = new Uint8Array(this.degree);
                        return a.set(n, i), a
                    }
                    return n
                }, e.exports = i
            },
            318: function(e, t) {
                var n = "[0-9]+",
                    r = "(?:[u3000-u303F]|[u3040-u309F]|[u30A0-u30FF]|[uFF00-uFFEF]|[u4E00-u9FAF]|[u2605-u2606]|[u2190-u2195]|u203B|[u2010u2015u2018u2019u2025u2026u201Cu201Du2225u2260]|[u0391-u0451]|[u00A7u00A8u00B1u00B4u00D7u00F7])+",
                    i = "(?:(?![A-Z0-9 $%*+\\-./:]|" + (r = r.replace(/u/g, "\\u")) + ")(?:.|[\r\n]))+";
                t.KANJI = RegExp(r, "g"), t.BYTE_KANJI = RegExp("[^A-Z0-9 $%*+\\-./:]+", "g"), t.BYTE = RegExp(i, "g"), t.NUMERIC = RegExp(n, "g"), t.ALPHANUMERIC = RegExp("[A-Z $%*+\\-./:]+", "g");
                var a = RegExp("^" + r + "$"),
                    o = RegExp("^" + n + "$"),
                    s = RegExp("^[A-Z0-9 $%*+\\-./:]+$");
                t.testKanji = function(e) {
                    return a.test(e)
                }, t.testNumeric = function(e) {
                    return o.test(e)
                }, t.testAlphanumeric = function(e) {
                    return s.test(e)
                }
            },
            743: function(e, t, n) {
                var r = n(594),
                    i = n(215),
                    a = n(92),
                    o = n(124),
                    s = n(791),
                    l = n(318),
                    c = n(756),
                    u = n(685);

                function h(e) {
                    return unescape(encodeURIComponent(e)).length
                }

                function f(e, t, n) {
                    for (var r, i = []; null !== (r = e.exec(n));) i.push({
                        data: r[0],
                        index: r.index,
                        mode: t,
                        length: r[0].length
                    });
                    return i
                }

                function d(e) {
                    var t, n, i = f(l.NUMERIC, r.NUMERIC, e),
                        a = f(l.ALPHANUMERIC, r.ALPHANUMERIC, e);
                    return c.isKanjiModeEnabled() ? (t = f(l.BYTE, r.BYTE, e), n = f(l.KANJI, r.KANJI, e)) : (t = f(l.BYTE_KANJI, r.BYTE, e), n = []), i.concat(a, t, n).sort(function(e, t) {
                        return e.index - t.index
                    }).map(function(e) {
                        return {
                            data: e.data,
                            mode: e.mode,
                            length: e.length
                        }
                    })
                }

                function p(e, t) {
                    switch (t) {
                        case r.NUMERIC:
                            return i.getBitsLength(e);
                        case r.ALPHANUMERIC:
                            return a.getBitsLength(e);
                        case r.KANJI:
                            return s.getBitsLength(e);
                        case r.BYTE:
                            return o.getBitsLength(e)
                    }
                }

                function m(e, t) {
                    var n, l = r.getBestModeForData(e);
                    if ((n = r.from(t, l)) !== r.BYTE && n.bit < l.bit) throw Error('"' + e + '" cannot be encoded with mode ' + r.toString(n) + ".\n Suggested mode is: " + r.toString(l));
                    switch (n === r.KANJI && !c.isKanjiModeEnabled() && (n = r.BYTE), n) {
                        case r.NUMERIC:
                            return new i(e);
                        case r.ALPHANUMERIC:
                            return new a(e);
                        case r.KANJI:
                            return new s(e);
                        case r.BYTE:
                            return new o(e)
                    }
                }
                t.fromArray = function(e) {
                    return e.reduce(function(e, t) {
                        return "string" == typeof t ? e.push(m(t, null)) : t.data && e.push(m(t.data, t.mode)), e
                    }, [])
                }, t.fromString = function(e, n) {
                    for (var i = function(e, t) {
                            for (var n = {}, i = {
                                    start: {}
                                }, a = ["start"], o = 0; o < e.length; o++) {
                                for (var s = e[o], l = [], c = 0; c < s.length; c++) {
                                    var u = s[c],
                                        h = "" + o + c;
                                    l.push(h), n[h] = {
                                        node: u,
                                        lastCount: 0
                                    }, i[h] = {};
                                    for (var f = 0; f < a.length; f++) {
                                        var d = a[f];
                                        n[d] && n[d].node.mode === u.mode ? (i[d][h] = p(n[d].lastCount + u.length, u.mode) - p(n[d].lastCount, u.mode), n[d].lastCount += u.length) : (n[d] && (n[d].lastCount = u.length), i[d][h] = p(u.length, u.mode) + 4 + r.getCharCountIndicator(u.mode, t))
                                    }
                                }
                                a = l
                            }
                            for (var m = 0; m < a.length; m++) i[a[m]].end = 0;
                            return {
                                map: i,
                                table: n
                            }
                        }(function(e) {
                            for (var t = [], n = 0; n < e.length; n++) {
                                var i = e[n];
                                switch (i.mode) {
                                    case r.NUMERIC:
                                        t.push([i, {
                                            data: i.data,
                                            mode: r.ALPHANUMERIC,
                                            length: i.length
                                        }, {
                                            data: i.data,
                                            mode: r.BYTE,
                                            length: i.length
                                        }]);
                                        break;
                                    case r.ALPHANUMERIC:
                                        t.push([i, {
                                            data: i.data,
                                            mode: r.BYTE,
                                            length: i.length
                                        }]);
                                        break;
                                    case r.KANJI:
                                        t.push([i, {
                                            data: i.data,
                                            mode: r.BYTE,
                                            length: h(i.data)
                                        }]);
                                        break;
                                    case r.BYTE:
                                        t.push([{
                                            data: i.data,
                                            mode: r.BYTE,
                                            length: h(i.data)
                                        }])
                                }
                            }
                            return t
                        }(d(e, c.isKanjiModeEnabled())), n), a = u.find_path(i.map, "start", "end"), o = [], s = 1; s < a.length - 1; s++) o.push(i.table[a[s]].node);
                    return t.fromArray(o.reduce(function(e, t) {
                        var n = e.length - 1 >= 0 ? e[e.length - 1] : null;
                        return n && n.mode === t.mode ? e[e.length - 1].data += t.data : e.push(t), e
                    }, []))
                }, t.rawSplit = function(e) {
                    return t.fromArray(d(e, c.isKanjiModeEnabled()))
                }
            },
            756: function(e, t) {
                var n, r = [0, 26, 44, 70, 100, 134, 172, 196, 242, 292, 346, 404, 466, 532, 581, 655, 733, 815, 901, 991, 1085, 1156, 1258, 1364, 1474, 1588, 1706, 1828, 1921, 2051, 2185, 2323, 2465, 2611, 2761, 2876, 3034, 3196, 3362, 3532, 3706];
                t.getSymbolSize = function(e) {
                    if (!e) throw Error('"version" cannot be null or undefined');
                    if (e < 1 || e > 40) throw Error('"version" should be in range from 1 to 40');
                    return 4 * e + 17
                }, t.getSymbolTotalCodewords = function(e) {
                    return r[e]
                }, t.getBCHDigit = function(e) {
                    for (var t = 0; 0 !== e;) t++, e >>>= 1;
                    return t
                }, t.setToSJISFunction = function(e) {
                    if ("function" != typeof e) throw Error('"toSJISFunc" is not a valid function.');
                    n = e
                }, t.isKanjiModeEnabled = function() {
                    return void 0 !== n
                }, t.toSJIS = function(e) {
                    return n(e)
                }
            },
            352: function(e, t) {
                t.isValid = function(e) {
                    return !isNaN(e) && e >= 1 && e <= 40
                }
            },
            537: function(e, t, n) {
                var r = n(756),
                    i = n(908),
                    a = n(847),
                    o = n(594),
                    s = n(352),
                    l = r.getBCHDigit(7973);

                function c(e, t) {
                    return o.getCharCountIndicator(e, t) + 4
                }
                t.from = function(e, t) {
                    return s.isValid(e) ? parseInt(e, 10) : t
                }, t.getCapacity = function(e, t, n) {
                    if (!s.isValid(e)) throw Error("Invalid QR Code version");
                    void 0 === n && (n = o.BYTE);
                    var a = (r.getSymbolTotalCodewords(e) - i.getTotalCodewordsCount(e, t)) * 8;
                    if (n === o.MIXED) return a;
                    var l = a - c(n, e);
                    switch (n) {
                        case o.NUMERIC:
                            return Math.floor(l / 10 * 3);
                        case o.ALPHANUMERIC:
                            return Math.floor(l / 11 * 2);
                        case o.KANJI:
                            return Math.floor(l / 13);
                        case o.BYTE:
                        default:
                            return Math.floor(l / 8)
                    }
                }, t.getBestVersionForData = function(e, n) {
                    var r, i = a.from(n, a.M);
                    if (Array.isArray(e)) {
                        if (e.length > 1) {
                            for (var s = 1; s <= 40; s++)
                                if (function(e, t) {
                                        var n = 0;
                                        return e.forEach(function(e) {
                                            var r = c(e.mode, t);
                                            n += r + e.getBitsLength()
                                        }), n
                                    }(e, s) <= t.getCapacity(s, i, o.MIXED)) return s;
                            return
                        }
                        if (0 === e.length) return 1;
                        r = e[0]
                    } else r = e;
                    return function(e, n, r) {
                        for (var i = 1; i <= 40; i++)
                            if (n <= t.getCapacity(i, r, e)) return i
                    }(r.mode, r.getLength(), i)
                }, t.getEncodedBits = function(e) {
                    if (!s.isValid(e) || e < 7) throw Error("Invalid QR Code version");
                    for (var t = e << 12; r.getBCHDigit(t) - l >= 0;) t ^= 7973 << r.getBCHDigit(t) - l;
                    return e << 12 | t
                }
            },
            709: function(e, t, n) {
                var r = n(888);
                t.render = function(e, t, n) {
                    var i, a = n,
                        o = t;
                    void 0 !== a || t && t.getContext || (a = t, t = void 0), t || (o = function() {
                        try {
                            return document.createElement("canvas")
                        } catch (e) {
                            throw Error("You need to specify a canvas element")
                        }
                    }()), a = r.getOptions(a);
                    var s = r.getImageWidth(e.modules.size, a),
                        l = o.getContext("2d"),
                        c = l.createImageData(s, s);
                    return r.qrToImageData(c.data, e, a), i = o, l.clearRect(0, 0, i.width, i.height), i.style || (i.style = {}), i.height = s, i.width = s, i.style.height = s + "px", i.style.width = s + "px", l.putImageData(c, 0, 0), o
                }, t.renderToDataURL = function(e, n, r) {
                    var i = r;
                    void 0 !== i || n && n.getContext || (i = n, n = void 0), i || (i = {});
                    var a = t.render(e, n, i),
                        o = i.type || "image/png",
                        s = i.rendererOpts || {};
                    return a.toDataURL(o, s.quality)
                }
            },
            386: function(e, t, n) {
                var r = n(888);

                function i(e, t) {
                    var n = e.a / 255,
                        r = t + '="' + e.hex + '"';
                    return n < 1 ? r + " " + t + '-opacity="' + n.toFixed(2).slice(1) + '"' : r
                }

                function a(e, t, n) {
                    var r = e + t;
                    return void 0 !== n && (r += " " + n), r
                }
                t.render = function(e, t, n) {
                    var o = r.getOptions(t),
                        s = e.modules.size,
                        l = e.modules.data,
                        c = s + 2 * o.margin,
                        u = o.color.light.a ? "<path " + i(o.color.light, "fill") + ' d="M0 0h' + c + "v" + c + 'H0z"/>' : "",
                        h = "<path " + i(o.color.dark, "stroke") + ' d="' + function(e, t, n) {
                            for (var r = "", i = 0, o = !1, s = 0, l = 0; l < e.length; l++) {
                                var c = Math.floor(l % t),
                                    u = Math.floor(l / t);
                                c || o || (o = !0), e[l] ? (s++, l > 0 && c > 0 && e[l - 1] || (r += o ? a("M", c + n, .5 + u + n) : a("m", i, 0), i = 0, o = !1), c + 1 < t && e[l + 1] || (r += a("h", s), s = 0)) : i++
                            }
                            return r
                        }(l, s, o.margin) + '"/>',
                        f = '<svg xmlns="http://www.w3.org/2000/svg" ' + (o.width ? 'width="' + o.width + '" height="' + o.width + '" ' : "") + ('viewBox="0 0 ' + c + " ") + c + '" shape-rendering="crispEdges">' + u + h + "</svg>\n";
                    return "function" == typeof n && n(null, f), f
                }
            },
            888: function(e, t) {
                function n(e) {
                    if ("number" == typeof e && (e = e.toString()), "string" != typeof e) throw Error("Color should be defined as hex string");
                    var t = e.slice().replace("#", "").split("");
                    if (t.length < 3 || 5 === t.length || t.length > 8) throw Error("Invalid hex color: " + e);
                    (3 === t.length || 4 === t.length) && (t = Array.prototype.concat.apply([], t.map(function(e) {
                        return [e, e]
                    }))), 6 === t.length && t.push("F", "F");
                    var n = parseInt(t.join(""), 16);
                    return {
                        r: n >> 24 & 255,
                        g: n >> 16 & 255,
                        b: n >> 8 & 255,
                        a: 255 & n,
                        hex: "#" + t.slice(0, 6).join("")
                    }
                }
                t.getOptions = function(e) {
                    e || (e = {}), e.color || (e.color = {});
                    var t = void 0 === e.margin || null === e.margin || e.margin < 0 ? 4 : e.margin,
                        r = e.width && e.width >= 21 ? e.width : void 0,
                        i = e.scale || 4;
                    return {
                        width: r,
                        scale: r ? 4 : i,
                        margin: t,
                        color: {
                            dark: n(e.color.dark || "#000000ff"),
                            light: n(e.color.light || "#ffffffff")
                        },
                        type: e.type,
                        rendererOpts: e.rendererOpts || {}
                    }
                }, t.getScale = function(e, t) {
                    return t.width && t.width >= e + 2 * t.margin ? t.width / (e + 2 * t.margin) : t.scale
                }, t.getImageWidth = function(e, n) {
                    var r = t.getScale(e, n);
                    return Math.floor((e + 2 * n.margin) * r)
                }, t.qrToImageData = function(e, n, r) {
                    for (var i = n.modules.size, a = n.modules.data, o = t.getScale(i, r), s = Math.floor((i + 2 * r.margin) * o), l = r.margin * o, c = [r.color.light, r.color.dark], u = 0; u < s; u++)
                        for (var h = 0; h < s; h++) {
                            var f = (u * s + h) * 4,
                                d = r.color.light;
                            u >= l && h >= l && u < s - l && h < s - l && (d = c[+!!a[Math.floor((u - l) / o) * i + Math.floor((h - l) / o)]]), e[f++] = d.r, e[f++] = d.g, e[f++] = d.b, e[f] = d.a
                        }
                }
            }
        },
        t = {};

    function n(r) {
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var a = t[r] = {
            exports: {}
        };
        return e[r](a, a.exports, n), a.exports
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
        }, n.o = function(e, t) {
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
            var e, t, r, i, a, o, s, l, c, u, h, f, d, p, m, v, g, y, b, E = window.ReactJSX,
                A = window.Roblox["core-scripts"].util.ready,
                w = n.n(A),
                x = window.Roblox["core-scripts"].react;

            function C(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function N(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        C(e, t, n[t])
                    })
                }
                return e
            }

            function S(e) {
                if (Array.isArray(e)) return e
            }

            function T() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function k(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function I(e, t) {
                if (e) {
                    if ("string" == typeof e) return k(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return k(e, t)
                }
            }

            function B(e, t) {
                return S(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            s = !1;
                        try {
                            for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                        } catch (e) {
                            s = !0, r = e
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (s) throw r
                            }
                        }
                        return a
                    }
                }(e, t) || I(e, t) || T()
            }
            var L = window.React,
                R = n.n(L);

            function M(e, t) {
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

            function P(e) {
                return (P = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function H() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (H = function() {
                    return !!e
                })()
            }
            var O = n(844);

            function U(e, t, n) {
                t = P(t);
                var r = H() ? Reflect.construct(t, n || [], P(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, O._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function j(e, t) {
                return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
            }

            function D(e, t) {
                if (!j(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function V(e, t) {
                return (V = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function F(e, t, n) {
                return (F = H() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && V(i, n.prototype), i
                }).apply(null, arguments)
            }

            function _(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && V(e, t)
            }

            function G(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function K(e) {
                return function(e) {
                    if (Array.isArray(e)) return k(e)
                }(e) || G(e) || I(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function z(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (z = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return F(e, arguments, P(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), V(n, e)
                })(e)
            }

            function Q(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function Y(e, t, n) {
                return t && Q(e.prototype, t), n && Q(e, n), e
            }

            function Z(e, t) {
                var n = t && t.cache ? t.cache : $,
                    r = t && t.serializer ? t.serializer : q;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? W : X;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function W(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.call(this, r), t.set(i, a)), a
            }

            function X(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.apply(this, r), t.set(i, a)), a
            }
            var q = function() {
                    return JSON.stringify(arguments)
                },
                J = function() {
                    function e() {
                        D(this, e), this.cache = Object.create(null)
                    }
                    return Y(e, [{
                        key: "get",
                        value: function(e) {
                            return this.cache[e]
                        }
                    }, {
                        key: "set",
                        value: function(e, t) {
                            this.cache[e] = t
                        }
                    }]), e
                }(),
                $ = {
                    create: function() {
                        return new J
                    }
                },
                ee = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, X.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, W.bind(this, e, n, r)
                    }
                },
                et = function(e) {
                    function t(e, n) {
                        D(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = U(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return _(t, e), t
                }(z(Error)),
                en = ((t = en || {}).MISSING_MESSAGE = "MISSING_MESSAGE", t.MISSING_FORMAT = "MISSING_FORMAT", t.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", t.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", t.INVALID_MESSAGE = "INVALID_MESSAGE", t.INVALID_KEY = "INVALID_KEY", t.FORMATTING_ERROR = "FORMATTING_ERROR", t);

            function er(e, t) {
                return Z(e, {
                    cache: {
                        create: function() {
                            return {
                                get: function(e) {
                                    return t[e]
                                },
                                set: function(e, n) {
                                    t[e] = n
                                }
                            }
                        }
                    },
                    strategy: ee.variadic
                })
            }

            function ei(e, t) {
                return er(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return F(e, K(n))
                }, t)
            }

            function ea(e, t) {
                if (null == e) return {};
                var n, r, i, a = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (i = 0, n = Reflect.ownKeys(Object(e)); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                    return a
                }
                if (a = function(e, t) {
                        if (null == e) return {};
                        var n, r, i = {},
                            a = Object.getOwnPropertyNames(e);
                        for (r = 0; r < a.length; r++) n = a[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (i[n] = e[n]);
                        return i
                    }(e, t), Object.getOwnPropertySymbols)
                    for (i = 0, n = Object.getOwnPropertySymbols(e); i < n.length; i++) r = n[i], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (a[r] = e[r]);
                return a
            }

            function eo() {
                return (eo = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function es(e) {
                return S(e) || G(e) || I(e) || T()
            }
            var el = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                ec = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                eu = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                eh = /^(@+)?(\+|#+)?[rs]?$/g,
                ef = /(\*)(0+)|(#+)(0+)|(0+)/g,
                ed = /^(0+)$/;

            function ep(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(eh, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function em(e) {
                switch (e) {
                    case "sign-auto":
                        return {
                            signDisplay: "auto"
                        };
                    case "sign-accounting":
                    case "()":
                        return {
                            currencySign: "accounting"
                        };
                    case "sign-always":
                    case "+!":
                        return {
                            signDisplay: "always"
                        };
                    case "sign-accounting-always":
                    case "()!":
                        return {
                            signDisplay: "always", currencySign: "accounting"
                        };
                    case "sign-except-zero":
                    case "+?":
                        return {
                            signDisplay: "exceptZero"
                        };
                    case "sign-accounting-except-zero":
                    case "()?":
                        return {
                            signDisplay: "exceptZero", currencySign: "accounting"
                        };
                    case "sign-never":
                    case "+_":
                        return {
                            signDisplay: "never"
                        }
                }
            }

            function ev(e) {
                var t = em(e);
                return t || {}
            }
            var eg = ((r = {})[r.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", r[r.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", r[r.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", r[r.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", r[r.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", r[r.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", r[r.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", r[r.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", r[r.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", r[r.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", r[r.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", r[r.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", r[r.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", r[r.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", r[r.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", r[r.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", r[r.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", r[r.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", r[r.INVALID_TAG = 23] = "INVALID_TAG", r[r.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", r[r.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", r[r.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", r);

            function ey(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, O._)(e)) === "object" && 0 === e.type)
            }

            function eb(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, O._)(e)) === "object" && 1 === e.type)
            }
            var eE = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eA = {
                    "001": ["H", "h"],
                    419: ["h", "H", "hB", "hb"],
                    AC: ["H", "h", "hb", "hB"],
                    AD: ["H", "hB"],
                    AE: ["h", "hB", "hb", "H"],
                    AF: ["H", "hb", "hB", "h"],
                    AG: ["h", "hb", "H", "hB"],
                    AI: ["H", "h", "hb", "hB"],
                    AL: ["h", "H", "hB"],
                    AM: ["H", "hB"],
                    AO: ["H", "hB"],
                    AR: ["h", "H", "hB", "hb"],
                    AS: ["h", "H"],
                    AT: ["H", "hB"],
                    AU: ["h", "hb", "H", "hB"],
                    AW: ["H", "hB"],
                    AX: ["H"],
                    AZ: ["H", "hB", "h"],
                    BA: ["H", "hB", "h"],
                    BB: ["h", "hb", "H", "hB"],
                    BD: ["h", "hB", "H"],
                    BE: ["H", "hB"],
                    BF: ["H", "hB"],
                    BG: ["H", "hB", "h"],
                    BH: ["h", "hB", "hb", "H"],
                    BI: ["H", "h"],
                    BJ: ["H", "hB"],
                    BL: ["H", "hB"],
                    BM: ["h", "hb", "H", "hB"],
                    BN: ["hb", "hB", "h", "H"],
                    BO: ["h", "H", "hB", "hb"],
                    BQ: ["H"],
                    BR: ["H", "hB"],
                    BS: ["h", "hb", "H", "hB"],
                    BT: ["h", "H"],
                    BW: ["H", "h", "hb", "hB"],
                    BY: ["H", "h"],
                    BZ: ["H", "h", "hb", "hB"],
                    CA: ["h", "hb", "H", "hB"],
                    CC: ["H", "h", "hb", "hB"],
                    CD: ["hB", "H"],
                    CF: ["H", "h", "hB"],
                    CG: ["H", "hB"],
                    CH: ["H", "hB", "h"],
                    CI: ["H", "hB"],
                    CK: ["H", "h", "hb", "hB"],
                    CL: ["h", "H", "hB", "hb"],
                    CM: ["H", "h", "hB"],
                    CN: ["H", "hB", "hb", "h"],
                    CO: ["h", "H", "hB", "hb"],
                    CP: ["H"],
                    CR: ["h", "H", "hB", "hb"],
                    CU: ["h", "H", "hB", "hb"],
                    CV: ["H", "hB"],
                    CW: ["H", "hB"],
                    CX: ["H", "h", "hb", "hB"],
                    CY: ["h", "H", "hb", "hB"],
                    CZ: ["H"],
                    DE: ["H", "hB"],
                    DG: ["H", "h", "hb", "hB"],
                    DJ: ["h", "H"],
                    DK: ["H"],
                    DM: ["h", "hb", "H", "hB"],
                    DO: ["h", "H", "hB", "hb"],
                    DZ: ["h", "hB", "hb", "H"],
                    EA: ["H", "h", "hB", "hb"],
                    EC: ["h", "H", "hB", "hb"],
                    EE: ["H", "hB"],
                    EG: ["h", "hB", "hb", "H"],
                    EH: ["h", "hB", "hb", "H"],
                    ER: ["h", "H"],
                    ES: ["H", "hB", "h", "hb"],
                    ET: ["hB", "hb", "h", "H"],
                    FI: ["H"],
                    FJ: ["h", "hb", "H", "hB"],
                    FK: ["H", "h", "hb", "hB"],
                    FM: ["h", "hb", "H", "hB"],
                    FO: ["H", "h"],
                    FR: ["H", "hB"],
                    GA: ["H", "hB"],
                    GB: ["H", "h", "hb", "hB"],
                    GD: ["h", "hb", "H", "hB"],
                    GE: ["H", "hB", "h"],
                    GF: ["H", "hB"],
                    GG: ["H", "h", "hb", "hB"],
                    GH: ["h", "H"],
                    GI: ["H", "h", "hb", "hB"],
                    GL: ["H", "h"],
                    GM: ["h", "hb", "H", "hB"],
                    GN: ["H", "hB"],
                    GP: ["H", "hB"],
                    GQ: ["H", "hB", "h", "hb"],
                    GR: ["h", "H", "hb", "hB"],
                    GS: ["H", "h", "hb", "hB"],
                    GT: ["h", "H", "hB", "hb"],
                    GU: ["h", "hb", "H", "hB"],
                    GW: ["H", "hB"],
                    GY: ["h", "hb", "H", "hB"],
                    HK: ["h", "hB", "hb", "H"],
                    HN: ["h", "H", "hB", "hb"],
                    HR: ["H", "hB"],
                    HU: ["H", "h"],
                    IC: ["H", "h", "hB", "hb"],
                    ID: ["H"],
                    IE: ["H", "h", "hb", "hB"],
                    IL: ["H", "hB"],
                    IM: ["H", "h", "hb", "hB"],
                    IN: ["h", "H"],
                    IO: ["H", "h", "hb", "hB"],
                    IQ: ["h", "hB", "hb", "H"],
                    IR: ["hB", "H"],
                    IS: ["H"],
                    IT: ["H", "hB"],
                    JE: ["H", "h", "hb", "hB"],
                    JM: ["h", "hb", "H", "hB"],
                    JO: ["h", "hB", "hb", "H"],
                    JP: ["H", "K", "h"],
                    KE: ["hB", "hb", "H", "h"],
                    KG: ["H", "h", "hB", "hb"],
                    KH: ["hB", "h", "H", "hb"],
                    KI: ["h", "hb", "H", "hB"],
                    KM: ["H", "h", "hB", "hb"],
                    KN: ["h", "hb", "H", "hB"],
                    KP: ["h", "H", "hB", "hb"],
                    KR: ["h", "H", "hB", "hb"],
                    KW: ["h", "hB", "hb", "H"],
                    KY: ["h", "hb", "H", "hB"],
                    KZ: ["H", "hB"],
                    LA: ["H", "hb", "hB", "h"],
                    LB: ["h", "hB", "hb", "H"],
                    LC: ["h", "hb", "H", "hB"],
                    LI: ["H", "hB", "h"],
                    LK: ["H", "h", "hB", "hb"],
                    LR: ["h", "hb", "H", "hB"],
                    LS: ["h", "H"],
                    LT: ["H", "h", "hb", "hB"],
                    LU: ["H", "h", "hB"],
                    LV: ["H", "hB", "hb", "h"],
                    LY: ["h", "hB", "hb", "H"],
                    MA: ["H", "h", "hB", "hb"],
                    MC: ["H", "hB"],
                    MD: ["H", "hB"],
                    ME: ["H", "hB", "h"],
                    MF: ["H", "hB"],
                    MG: ["H", "h"],
                    MH: ["h", "hb", "H", "hB"],
                    MK: ["H", "h", "hb", "hB"],
                    ML: ["H"],
                    MM: ["hB", "hb", "H", "h"],
                    MN: ["H", "h", "hb", "hB"],
                    MO: ["h", "hB", "hb", "H"],
                    MP: ["h", "hb", "H", "hB"],
                    MQ: ["H", "hB"],
                    MR: ["h", "hB", "hb", "H"],
                    MS: ["H", "h", "hb", "hB"],
                    MT: ["H", "h"],
                    MU: ["H", "h"],
                    MV: ["H", "h"],
                    MW: ["h", "hb", "H", "hB"],
                    MX: ["h", "H", "hB", "hb"],
                    MY: ["hb", "hB", "h", "H"],
                    MZ: ["H", "hB"],
                    NA: ["h", "H", "hB", "hb"],
                    NC: ["H", "hB"],
                    NE: ["H"],
                    NF: ["H", "h", "hb", "hB"],
                    NG: ["H", "h", "hb", "hB"],
                    NI: ["h", "H", "hB", "hb"],
                    NL: ["H", "hB"],
                    NO: ["H", "h"],
                    NP: ["H", "h", "hB"],
                    NR: ["H", "h", "hb", "hB"],
                    NU: ["H", "h", "hb", "hB"],
                    NZ: ["h", "hb", "H", "hB"],
                    OM: ["h", "hB", "hb", "H"],
                    PA: ["h", "H", "hB", "hb"],
                    PE: ["h", "H", "hB", "hb"],
                    PF: ["H", "h", "hB"],
                    PG: ["h", "H"],
                    PH: ["h", "hB", "hb", "H"],
                    PK: ["h", "hB", "H"],
                    PL: ["H", "h"],
                    PM: ["H", "hB"],
                    PN: ["H", "h", "hb", "hB"],
                    PR: ["h", "H", "hB", "hb"],
                    PS: ["h", "hB", "hb", "H"],
                    PT: ["H", "hB"],
                    PW: ["h", "H"],
                    PY: ["h", "H", "hB", "hb"],
                    QA: ["h", "hB", "hb", "H"],
                    RE: ["H", "hB"],
                    RO: ["H", "hB"],
                    RS: ["H", "hB", "h"],
                    RU: ["H"],
                    RW: ["H", "h"],
                    SA: ["h", "hB", "hb", "H"],
                    SB: ["h", "hb", "H", "hB"],
                    SC: ["H", "h", "hB"],
                    SD: ["h", "hB", "hb", "H"],
                    SE: ["H"],
                    SG: ["h", "hb", "H", "hB"],
                    SH: ["H", "h", "hb", "hB"],
                    SI: ["H", "hB"],
                    SJ: ["H"],
                    SK: ["H"],
                    SL: ["h", "hb", "H", "hB"],
                    SM: ["H", "h", "hB"],
                    SN: ["H", "h", "hB"],
                    SO: ["h", "H"],
                    SR: ["H", "hB"],
                    SS: ["h", "hb", "H", "hB"],
                    ST: ["H", "hB"],
                    SV: ["h", "H", "hB", "hb"],
                    SX: ["H", "h", "hb", "hB"],
                    SY: ["h", "hB", "hb", "H"],
                    SZ: ["h", "hb", "H", "hB"],
                    TA: ["H", "h", "hb", "hB"],
                    TC: ["h", "hb", "H", "hB"],
                    TD: ["h", "H", "hB"],
                    TF: ["H", "h", "hB"],
                    TG: ["H", "hB"],
                    TH: ["H", "h"],
                    TJ: ["H", "h"],
                    TL: ["H", "hB", "hb", "h"],
                    TM: ["H", "h"],
                    TN: ["h", "hB", "hb", "H"],
                    TO: ["h", "H"],
                    TR: ["H", "hB"],
                    TT: ["h", "hb", "H", "hB"],
                    TW: ["hB", "hb", "h", "H"],
                    TZ: ["hB", "hb", "H", "h"],
                    UA: ["H", "hB", "h"],
                    UG: ["hB", "hb", "H", "h"],
                    UM: ["h", "hb", "H", "hB"],
                    US: ["h", "hb", "H", "hB"],
                    UY: ["h", "H", "hB", "hb"],
                    UZ: ["H", "hB", "h"],
                    VA: ["H", "h", "hB"],
                    VC: ["h", "hb", "H", "hB"],
                    VE: ["h", "H", "hB", "hb"],
                    VG: ["h", "hb", "H", "hB"],
                    VI: ["h", "hb", "H", "hB"],
                    VN: ["H", "h"],
                    VU: ["h", "H"],
                    WF: ["H", "hB"],
                    WS: ["h", "H"],
                    XK: ["H", "hB", "h"],
                    YE: ["h", "hB", "hb", "H"],
                    YT: ["H", "hB"],
                    ZA: ["H", "h", "hb", "hB"],
                    ZM: ["h", "hb", "H", "hB"],
                    ZW: ["H", "h"],
                    "af-ZA": ["H", "h", "hB", "hb"],
                    "ar-001": ["h", "hB", "hb", "H"],
                    "ca-ES": ["H", "h", "hB"],
                    "en-001": ["h", "hb", "H", "hB"],
                    "en-HK": ["h", "hb", "H", "hB"],
                    "en-IL": ["H", "h", "hb", "hB"],
                    "en-MY": ["h", "hb", "H", "hB"],
                    "es-BR": ["H", "h", "hB", "hb"],
                    "es-ES": ["H", "h", "hB", "hb"],
                    "es-GQ": ["H", "h", "hB", "hb"],
                    "fr-CA": ["H", "h", "hB"],
                    "gl-ES": ["H", "h", "hB"],
                    "gu-IN": ["hB", "hb", "h", "H"],
                    "hi-IN": ["hB", "h", "H"],
                    "it-CH": ["H", "h", "hB"],
                    "it-IT": ["H", "h", "hB"],
                    "kn-IN": ["hB", "h", "H"],
                    "ku-SY": ["H", "hB"],
                    "ml-IN": ["hB", "h", "H"],
                    "mr-IN": ["hB", "hb", "h", "H"],
                    "pa-IN": ["hB", "hb", "h", "H"],
                    "ta-IN": ["hB", "h", "hb", "H"],
                    "te-IN": ["hB", "h", "H"],
                    "zu-ZA": ["H", "hB", "hb", "h"]
                },
                ew = new RegExp("^".concat(eE.source, "*")),
                ex = new RegExp("".concat(eE.source, "*$"));

            function eC(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var eN = !!Object.fromEntries,
                eS = !!String.prototype.trimStart,
                eT = !!String.prototype.trimEnd,
                ek = eN ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var s = B(a.value, 2),
                                l = s[0],
                                c = s[1];
                            t[l] = c
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == o.return || o.return()
                        } finally {
                            if (r) throw i
                        }
                    }
                    return t
                },
                eI = eS ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(ew, "")
                },
                eB = eT ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(ex, "")
                },
                eL = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                eR = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        D(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return Y(e, [{
                        key: "parse",
                        value: function() {
                            if (0 !== this.offset()) throw Error("parser can only be used once");
                            if (this.message.length > 0) {
                                var e = this.message.charCodeAt(0);
                                if (35 !== e && 39 !== e && 60 !== e && 123 !== e && 125 !== e) {
                                    var t = function(e) {
                                        if (0 === e.length) return null;
                                        for (var t = 1, n = 1, r = 0; r < e.length;) {
                                            var i = e.charCodeAt(r);
                                            switch (i) {
                                                case 35:
                                                case 39:
                                                case 60:
                                                case 123:
                                                case 125:
                                                    return null
                                            }
                                            if (10 === i) t++, n = 1, r++;
                                            else if (n++, i >= 55296 && i <= 56319 && r + 1 < e.length) {
                                                var a = e.charCodeAt(r + 1);
                                                r += a >= 56320 && a <= 57343 ? 2 : 1
                                            } else r++
                                        }
                                        return {
                                            offset: e.length,
                                            line: t,
                                            column: n
                                        }
                                    }(this.message);
                                    if (t) {
                                        var n = this.clonePosition();
                                        return this.position = t, {
                                            val: [{
                                                type: 0,
                                                value: this.message,
                                                location: eC(n, this.clonePosition())
                                            }],
                                            err: null
                                        }
                                    }
                                }
                            }
                            return this.parseMessage(0, "", !1)
                        }
                    }, {
                        key: "parseMessage",
                        value: function(e, t, n) {
                            for (var r = []; !this.isEOF();) {
                                var i = this.char();
                                if (123 === i) {
                                    var a = this.parseArgument(e, n);
                                    if (a.err) return a;
                                    r.push(a.val)
                                } else if (125 === i && e > 0) break;
                                else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                                    var o = this.clonePosition();
                                    this.bump(), r.push({
                                        type: 7,
                                        location: eC(o, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && eM(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, eC(this.clonePosition(), this.clonePosition()));
                                else break
                            }
                            return {
                                val: r,
                                err: null
                            }
                        }
                    }, {
                        key: "parseTag",
                        value: function(e, t) {
                            var n = this.clonePosition();
                            this.bump();
                            var r = this.parseTagName();
                            if (this.bumpSpace(), this.bumpIf("/>")) return {
                                val: {
                                    type: 0,
                                    value: "<".concat(r, "/>"),
                                    location: eC(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, eC(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var a = i.val,
                                o = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, eC(n, this.clonePosition()));
                            if (this.isEOF() || !eM(this.char())) return this.error(23, eC(o, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, eC(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: a,
                                    location: eC(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, eC(o, this.clonePosition()))
                        }
                    }, {
                        key: "parseTagName",
                        value: function() {
                            var e, t = this.offset();
                            for (this.bump(); !this.isEOF() && (45 === (e = this.char()) || 46 === e || e >= 48 && e <= 57 || 95 === e || e >= 97 && e <= 122 || e >= 65 && e <= 90 || 183 == e || e >= 192 && e <= 214 || e >= 216 && e <= 246 || e >= 248 && e <= 893 || e >= 895 && e <= 8191 || e >= 8204 && e <= 8205 || e >= 8255 && e <= 8256 || e >= 8304 && e <= 8591 || e >= 11264 && e <= 12271 || e >= 12289 && e <= 55295 || e >= 63744 && e <= 64975 || e >= 65008 && e <= 65533 || e >= 65536 && e <= 983039);) this.bump();
                            return this.message.slice(t, this.offset())
                        }
                    }, {
                        key: "parseLiteral",
                        value: function(e, t) {
                            for (var n = this.clonePosition(), r = "";;) {
                                var i = this.tryParseQuote(t);
                                if (i) {
                                    r += i;
                                    continue
                                }
                                var a = this.tryParseUnquoted(e, t);
                                if (a) {
                                    r += a;
                                    continue
                                }
                                var o = this.tryParseLeftAngleBracket();
                                if (o) {
                                    r += o;
                                    continue
                                }
                                break
                            }
                            return {
                                val: {
                                    type: 0,
                                    value: r,
                                    location: eC(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (eM(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
                        }
                    }, {
                        key: "tryParseQuote",
                        value: function(e) {
                            if (this.isEOF() || 39 !== this.char()) return null;
                            switch (this.peek()) {
                                case 39:
                                    return this.bump(), this.bump(), "'";
                                case 123:
                                case 60:
                                case 62:
                                case 125:
                                    break;
                                case 35:
                                    if ("plural" === e || "selectordinal" === e) break;
                                    return null;
                                default:
                                    return null
                            }
                            this.bump();
                            var t, n = [this.char()];
                            for (this.bump(); !this.isEOF();) {
                                var r = this.char();
                                if (39 === r)
                                    if (39 === this.peek()) n.push(39), this.bump();
                                    else {
                                        this.bump();
                                        break
                                    }
                                else n.push(r);
                                this.bump()
                            }
                            return (t = String).fromCodePoint.apply(t, K(n))
                        }
                    }, {
                        key: "tryParseUnquoted",
                        value: function(e, t) {
                            if (this.isEOF()) return null;
                            var n = this.char();
                            return 60 === n || 123 === n || 35 === n && ("plural" === t || "selectordinal" === t) || 125 === n && e > 0 ? null : (this.bump(), String.fromCodePoint(n))
                        }
                    }, {
                        key: "parseArgument",
                        value: function(e, t) {
                            var n = this.clonePosition();
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eC(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, eC(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, eC(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, eC(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: eC(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eC(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, eC(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, eL.lastIndex = r, null != (t = eL.exec(e)[1]) ? t : ""),
                                a = r + i.length;
                            return this.bumpTo(a), {
                                value: i,
                                location: eC(n, this.clonePosition())
                            }
                        }
                    }, {
                        key: "parseArgumentOptions",
                        value: function(e, t, n, r) {
                            var i = this.clonePosition(),
                                a = this.parseIdentifierIfPossible().value,
                                o = this.clonePosition();
                            switch (a) {
                                case "":
                                    return this.error(4, eC(i, o));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var s, l = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var c = this.clonePosition(),
                                            u = this.parseSimpleArgStyleIfPossible();
                                        if (u.err) return u;
                                        var h = eB(u.val);
                                        if (0 === h.length) return this.error(6, eC(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: h,
                                            styleLocation: eC(c, this.clonePosition())
                                        }
                                    }
                                    var f = this.tryParseArgumentClose(r);
                                    if (f.err) return f;
                                    var d = eC(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var p = eI(l.style.slice(2));
                                        if ("number" === a) {
                                            var m = this.parseNumberSkeletonFromString(p, l.styleLocation);
                                            if (m.err) return m;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: d,
                                                    style: m.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === p.length) return this.error(10, d);
                                        var v, g = p;
                                        return this.locale && (g = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var a = 0; r + 1 < e.length && e.charAt(r + 1) === i;) a++, r++;
                                                    var o = 1 + (1 & a),
                                                        s = a < 2 ? 1 : 3 + (a >> 1),
                                                        l = function(e) {
                                                            var t, n = e.hourCycle;
                                                            if (void 0 === n && e.hourCycles && e.hourCycles.length && (n = e.hourCycles[0]), n) switch (n) {
                                                                case "h24":
                                                                    return "k";
                                                                case "h23":
                                                                    return "H";
                                                                case "h12":
                                                                    return "h";
                                                                case "h11":
                                                                    return "K";
                                                                default:
                                                                    throw Error("Invalid hourCycle")
                                                            }
                                                            var r = e.language;
                                                            return "root" !== r && (t = e.maximize().region), (eA[t || ""] || eA[r || ""] || eA["".concat(r, "-001")] || eA["001"])[0]
                                                        }(t);
                                                    for (("H" == l || "k" == l) && (s = 0); s-- > 0;) n += "a";
                                                    for (; o-- > 0;) n = l + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(p, this.locale)), {
                                            val: {
                                                type: "date" === a ? 3 : 4,
                                                value: n,
                                                location: d,
                                                style: {
                                                    type: 1,
                                                    pattern: g,
                                                    location: l.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, g.replace(el, function(e) {
                                                        var t = e.length;
                                                        switch (e[0]) {
                                                            case "G":
                                                                v.era = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "y":
                                                                v.year = 2 === t ? "2-digit" : "numeric";
                                                                break;
                                                            case "Y":
                                                            case "u":
                                                            case "U":
                                                            case "r":
                                                                throw RangeError("`Y/u/U/r` (year) patterns are not supported, use `y` instead");
                                                            case "q":
                                                            case "Q":
                                                                throw RangeError("`q/Q` (quarter) patterns are not supported");
                                                            case "M":
                                                            case "L":
                                                                v.month = ["numeric", "2-digit", "short", "long", "narrow"][t - 1];
                                                                break;
                                                            case "w":
                                                            case "W":
                                                                throw RangeError("`w/W` (week) patterns are not supported");
                                                            case "d":
                                                                v.day = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "D":
                                                            case "F":
                                                            case "g":
                                                                throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
                                                            case "E":
                                                                v.weekday = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "e":
                                                                if (t < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
                                                                v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "c":
                                                                if (t < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
                                                                v.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "a":
                                                                v.hour12 = !0;
                                                                break;
                                                            case "b":
                                                            case "B":
                                                                throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
                                                            case "h":
                                                                v.hourCycle = "h12", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "H":
                                                                v.hourCycle = "h23", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "K":
                                                                v.hourCycle = "h11", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "k":
                                                                v.hourCycle = "h24", v.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "j":
                                                            case "J":
                                                            case "C":
                                                                throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
                                                            case "m":
                                                                v.minute = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "s":
                                                                v.second = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "S":
                                                            case "A":
                                                                throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
                                                            case "z":
                                                                v.timeZoneName = t < 4 ? "short" : "long";
                                                                break;
                                                            case "Z":
                                                            case "O":
                                                            case "v":
                                                            case "V":
                                                            case "X":
                                                            case "x":
                                                                throw RangeError("`Z/O/v/V/X/x` (timeZone) patterns are not supported, use `z` instead")
                                                        }
                                                        return ""
                                                    }), v) : {}
                                                }
                                            },
                                            err: null
                                        }
                                    }
                                    return {
                                        val: {
                                            type: "number" === a ? 2 : "date" === a ? 3 : 4,
                                            value: n,
                                            location: d,
                                            style: null != (s = null == l ? void 0 : l.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var y = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, eC(y, N({}, y)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        E = 0;
                                    if ("select" !== a && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, eC(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var A = this.tryParseDecimalInteger(13, 14);
                                        if (A.err) return A;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), E = A.val
                                    }
                                    var w = this.tryParsePluralOrSelectOptions(e, a, t, b);
                                    if (w.err) return w;
                                    var x = this.tryParseArgumentClose(r);
                                    if (x.err) return x;
                                    var C = eC(r, this.clonePosition());
                                    if ("select" === a) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: ek(w.val),
                                            location: C
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: ek(w.val),
                                            offset: E,
                                            pluralType: "plural" === a ? "cardinal" : "ordinal",
                                            location: C
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, eC(i, o))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, eC(e, this.clonePosition())) : (this.bump(), {
                                val: !0,
                                err: null
                            })
                        }
                    }, {
                        key: "parseSimpleArgStyleIfPossible",
                        value: function() {
                            for (var e = 0, t = this.clonePosition(); !this.isEOF();) switch (this.char()) {
                                case 39:
                                    this.bump();
                                    var n = this.clonePosition();
                                    if (!this.bumpUntil("'")) return this.error(11, eC(n, this.clonePosition()));
                                    this.bump();
                                    break;
                                case 123:
                                    e += 1, this.bump();
                                    break;
                                case 125:
                                    if (!(e > 0)) return {
                                        val: this.message.slice(t.offset, this.offset()),
                                        err: null
                                    };
                                    e -= 1;
                                    break;
                                default:
                                    this.bump()
                            }
                            return {
                                val: this.message.slice(t.offset, this.offset()),
                                err: null
                            }
                        }
                    }, {
                        key: "parseNumberSkeletonFromString",
                        value: function(e, t) {
                            var n = [];
                            try {
                                n = function(e) {
                                    if (0 === e.length) throw Error("Number skeleton cannot be empty");
                                    var t = e.split(ec).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        a = void 0;
                                    try {
                                        for (var o, s = t[Symbol.iterator](); !(r = (o = s.next()).done); r = !0) {
                                            var l = o.value.split("/");
                                            if (0 === l.length) throw Error("Invalid number skeleton");
                                            var c = es(l),
                                                u = c[0],
                                                h = c.slice(1),
                                                f = !0,
                                                d = !1,
                                                p = void 0;
                                            try {
                                                for (var m, v = h[Symbol.iterator](); !(f = (m = v.next()).done); f = !0) {
                                                    var g = m.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                d = !0, p = e
                                            } finally {
                                                try {
                                                    f || null == v.return || v.return()
                                                } finally {
                                                    if (d) throw p
                                                }
                                            }
                                            n.push({
                                                stem: u,
                                                options: h
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, a = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
                                        } finally {
                                            if (i) throw a
                                        }
                                    }
                                    return n
                                }(e)
                            } catch (e) {
                                return this.error(7, t)
                            }
                            return {
                                val: {
                                    type: 0,
                                    tokens: n,
                                    location: t,
                                    parsedOptions: this.shouldParseSkeletons ? function(e) {
                                        var t = {},
                                            n = !0,
                                            r = !1,
                                            i = void 0;
                                        try {
                                            for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                                var s = a.value;
                                                switch (s.stem) {
                                                    case "percent":
                                                    case "%":
                                                        t.style = "percent";
                                                        continue;
                                                    case "%x100":
                                                        t.style = "percent", t.scale = 100;
                                                        continue;
                                                    case "currency":
                                                        t.style = "currency", t.currency = s.options[0];
                                                        continue;
                                                    case "group-off":
                                                    case ",_":
                                                        t.useGrouping = !1;
                                                        continue;
                                                    case "precision-integer":
                                                    case ".":
                                                        t.maximumFractionDigits = 0;
                                                        continue;
                                                    case "measure-unit":
                                                    case "unit":
                                                        t.style = "unit", t.unit = s.options[0].replace(/^(.*?)-/, "");
                                                        continue;
                                                    case "compact-short":
                                                    case "K":
                                                        t.notation = "compact", t.compactDisplay = "short";
                                                        continue;
                                                    case "compact-long":
                                                    case "KK":
                                                        t.notation = "compact", t.compactDisplay = "long";
                                                        continue;
                                                    case "scientific":
                                                        t = N(M(N({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return N({}, e, ev(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = N(M(N({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return N({}, e, ev(t))
                                                        }, {}));
                                                        continue;
                                                    case "notation-simple":
                                                        t.notation = "standard";
                                                        continue;
                                                    case "unit-width-narrow":
                                                        t.currencyDisplay = "narrowSymbol", t.unitDisplay = "narrow";
                                                        continue;
                                                    case "unit-width-short":
                                                        t.currencyDisplay = "code", t.unitDisplay = "short";
                                                        continue;
                                                    case "unit-width-full-name":
                                                        t.currencyDisplay = "name", t.unitDisplay = "long";
                                                        continue;
                                                    case "unit-width-iso-code":
                                                        t.currencyDisplay = "symbol";
                                                        continue;
                                                    case "scale":
                                                        t.scale = parseFloat(s.options[0]);
                                                        continue;
                                                    case "rounding-mode-floor":
                                                        t.roundingMode = "floor";
                                                        continue;
                                                    case "rounding-mode-ceiling":
                                                        t.roundingMode = "ceil";
                                                        continue;
                                                    case "rounding-mode-down":
                                                        t.roundingMode = "trunc";
                                                        continue;
                                                    case "rounding-mode-up":
                                                        t.roundingMode = "expand";
                                                        continue;
                                                    case "rounding-mode-half-even":
                                                        t.roundingMode = "halfEven";
                                                        continue;
                                                    case "rounding-mode-half-down":
                                                        t.roundingMode = "halfTrunc";
                                                        continue;
                                                    case "rounding-mode-half-up":
                                                        t.roundingMode = "halfExpand";
                                                        continue;
                                                    case "integer-width":
                                                        if (s.options.length > 1) throw RangeError("integer-width stems only accept a single optional option");
                                                        s.options[0].replace(ef, function(e, n, r, i, a, o) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && a) throw Error("We currently do not support maximum integer digits");
                                                            else if (o) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (ed.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (eu.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(eu, function(e, n, r, i, a, o) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : a && o ? (t.minimumFractionDigits = a.length, t.maximumFractionDigits = a.length + o.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = M(N({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = N({}, t, ep(l)));
                                                    continue
                                                }
                                                if (eh.test(s.stem)) {
                                                    t = N({}, t, ep(s.stem));
                                                    continue
                                                }
                                                var c = em(s.stem);
                                                c && (t = N({}, t, c));
                                                var u = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !ed.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                u && (t = N({}, t, u))
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
                                            } finally {
                                                if (r) throw i
                                            }
                                        }
                                        return t
                                    }(n) : {}
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParsePluralOrSelectOptions",
                        value: function(e, t, n, r) {
                            for (var i = !1, a = [], o = new Set, s = r.value, l = r.location;;) {
                                if (0 === s.length) {
                                    var c, u = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var h = this.tryParseDecimalInteger(16, 19);
                                        if (h.err) return h;
                                        l = eC(u, this.clonePosition()), s = this.message.slice(u.offset, this.offset())
                                    } else break
                                }
                                if (o.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (i = !0), this.bumpSpace();
                                var f = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, eC(this.clonePosition(), this.clonePosition()));
                                var d = this.parseMessage(e + 1, t, n);
                                if (d.err) return d;
                                var p = this.tryParseArgumentClose(f);
                                if (p.err) return p;
                                a.push([s, {
                                    value: d.val,
                                    location: eC(f, this.clonePosition())
                                }]), o.add(s), this.bumpSpace(), s = (c = this.parseIdentifierIfPossible()).value, l = c.location
                            }
                            return 0 === a.length ? this.error("select" === t ? 15 : 16, eC(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, eC(this.clonePosition(), this.clonePosition())) : {
                                val: a,
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseDecimalInteger",
                        value: function(e, t) {
                            var n = 1,
                                r = this.clonePosition();
                            this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                            for (var i = !1, a = 0; !this.isEOF();) {
                                var o = this.char();
                                if (o >= 48 && o <= 57) i = !0, a = 10 * a + (o - 48), this.bump();
                                else break
                            }
                            var s = eC(r, this.clonePosition());
                            return i ? Number.isSafeInteger(a *= n) ? {
                                val: a,
                                err: null
                            } : this.error(t, s) : this.error(e, s)
                        }
                    }, {
                        key: "offset",
                        value: function() {
                            return this.position.offset
                        }
                    }, {
                        key: "isEOF",
                        value: function() {
                            return this.offset() === this.message.length
                        }
                    }, {
                        key: "clonePosition",
                        value: function() {
                            return {
                                offset: this.position.offset,
                                line: this.position.line,
                                column: this.position.column
                            }
                        }
                    }, {
                        key: "char",
                        value: function() {
                            var e = this.position.offset;
                            if (e >= this.message.length) throw Error("out of bound");
                            var t = this.message.codePointAt(e);
                            if (void 0 === t) throw Error("Offset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                            return t
                        }
                    }, {
                        key: "error",
                        value: function(e, t) {
                            return {
                                val: null,
                                err: {
                                    kind: e,
                                    message: this.message,
                                    location: t
                                }
                            }
                        }
                    }, {
                        key: "bump",
                        value: function() {
                            if (!this.isEOF()) {
                                var e = this.char();
                                10 === e ? (this.position.line += 1, this.position.column = 1, this.position.offset += 1) : (this.position.column += 1, this.position.offset += e < 65536 ? 1 : 2)
                            }
                        }
                    }, {
                        key: "bumpIf",
                        value: function(e) {
                            if (this.message.startsWith(e, this.offset())) {
                                for (var t = 0; t < e.length; t++) this.bump();
                                return !0
                            }
                            return !1
                        }
                    }, {
                        key: "bumpUntil",
                        value: function(e) {
                            var t = this.offset(),
                                n = this.message.indexOf(e, t);
                            return n >= 0 ? (this.bumpTo(n), !0) : (this.bumpTo(this.message.length), !1)
                        }
                    }, {
                        key: "bumpTo",
                        value: function(e) {
                            if (this.offset() > e) throw Error("targetOffset ".concat(e, " must be greater than or equal to the current offset ").concat(this.offset()));
                            for (e = Math.min(e, this.message.length);;) {
                                var t = this.offset();
                                if (t === e) break;
                                if (t > e) throw Error("targetOffset ".concat(e, " is at invalid UTF-16 code unit boundary"));
                                if (this.bump(), this.isEOF()) break
                            }
                        }
                    }, {
                        key: "bumpSpace",
                        value: function() {
                            for (var e; !this.isEOF() && ((e = this.char()) >= 9 && e <= 13 || 32 === e || 133 === e || e >= 8206 && e <= 8207 || 8232 === e || 8233 === e);) this.bump()
                        }
                    }, {
                        key: "peek",
                        value: function() {
                            if (this.isEOF()) return null;
                            var e, t = this.char(),
                                n = this.offset();
                            return null != (e = this.message.charCodeAt(n + (t >= 65536 ? 2 : 1))) ? e : null
                        }
                    }]), e
                }();

            function eM(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var eP = function(e) {
                    function t(e, n, r) {
                        var i;
                        return D(this, t), (i = U(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return _(t, e), Y(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(z(Error)),
                eH = function(e) {
                    function t(e, n, r, i) {
                        return D(this, t), U(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return _(t, e), t
                }(eP),
                eO = function(e) {
                    function t(e, n, r) {
                        return D(this, t), U(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return _(t, e), t
                }(eP),
                eU = function(e) {
                    function t(e, n) {
                        return D(this, t), U(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return _(t, e), t
                }(eP);

            function ej(e) {
                return {
                    create: function() {
                        return {
                            get: function(t) {
                                return e[t]
                            },
                            set: function(t, n) {
                                e[t] = n
                            }
                        }
                    }
                }
            }
            var eD = ((m = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        a = arguments.length > 2 ? arguments[2] : void 0,
                        o = arguments.length > 3 ? arguments[3] : void 0;
                    if (D(this, e), this.formatterCache = {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        }, this.format = function(e) {
                            var t = r.formatToParts(e);
                            if (1 === t.length) return t[0].value;
                            var n = t.reduce(function(e, t) {
                                return e.length && 0 === t.type && "string" == typeof e[e.length - 1] ? e[e.length - 1] += t.value : e.push(t.value), e
                            }, []);
                            return n.length <= 1 ? n[0] || "" : n
                        }, this.formatToParts = function(e) {
                            return function e(t, n, r, i, a, o, s) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var l = [],
                                    c = !0,
                                    u = !1,
                                    h = void 0;
                                try {
                                    for (var f, d = t[Symbol.iterator](); !(c = (f = d.next()).done); c = !0) {
                                        var p = f.value;
                                        if (0 === p.type) {
                                            l.push({
                                                type: 0,
                                                value: p.value
                                            });
                                            continue
                                        }
                                        if (7 === p.type) {
                                            "number" == typeof o && l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(o)
                                            });
                                            continue
                                        }
                                        var m = p.value;
                                        if (!(a && m in a)) throw new eU(m, s);
                                        var v = a[m];
                                        if (1 === p.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : (0, O._)(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : (0, O._)(v)) === "bigint" ? String(v) : ""), l.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var g = "string" == typeof p.style ? i.date[p.style] : eb(p.style) ? p.style.parsedOptions : void 0;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var y = "string" == typeof p.style ? i.time[p.style] : eb(p.style) ? p.style.parsedOptions : i.time.medium;
                                            l.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : ey(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var E = b.scale || 1;
                                                if ((void 0 === v ? "undefined" : (0, O._)(v)) === "bigint") {
                                                    if (!Number.isInteger(E)) throw TypeError("Cannot apply fractional scale ".concat(E, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    v *= BigInt(E)
                                                } else v *= E
                                            }
                                            l.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, b).format(v)
                                            });
                                            continue
                                        }
                                        if (8 === p.type) {
                                            var A = p.children,
                                                w = p.value,
                                                x = a[w];
                                            if ("function" != typeof x) throw new eO(w, "function", s);
                                            var C = x(e(A, n, r, i, a, o).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(C) || (C = [C]), l.push.apply(l, K(C.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var N = v,
                                                S = (Object.prototype.hasOwnProperty.call(p.options, N) ? p.options[N] : void 0) || p.options.other;
                                            if (!S) throw new eH(p.value, v, Object.keys(p.options), s);
                                            l.push.apply(l, K(e(S.value, n, r, i, a)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var T = "=".concat(v),
                                                k = Object.prototype.hasOwnProperty.call(p.options, T) ? p.options[T] : void 0;
                                            if (!k) {
                                                if (!Intl.PluralRules) throw new eP('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", s);
                                                var I = (void 0 === v ? "undefined" : (0, O._)(v)) === "bigint" ? Number(v) : v,
                                                    B = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(I - (p.offset || 0));
                                                k = (Object.prototype.hasOwnProperty.call(p.options, B) ? p.options[B] : void 0) || p.options.other
                                            }
                                            if (!k) throw new eH(p.value, v, Object.keys(p.options), s);
                                            var L = (void 0 === v ? "undefined" : (0, O._)(v)) === "bigint" ? Number(v) : v;
                                            l.push.apply(l, K(e(k.value, n, r, i, a, L - (p.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    u = !0, h = e
                                } finally {
                                    try {
                                        c || null == d.return || d.return()
                                    } finally {
                                        if (u) throw h
                                    }
                                }
                                return l.length < 2 ? l : l.reduce(function(e, t) {
                                    var n = e[e.length - 1];
                                    return n && 0 === n.type && 0 === t.type ? n.value += t.value : e.push(t), e
                                }, [])
                            }(r.ast, r.locales, r.formatters, r.formats, e, void 0, r.message)
                        }, this.resolvedOptions = function() {
                            var e;
                            return {
                                locale: (null == (e = r.resolvedLocale) ? void 0 : e.toString()) || Intl.NumberFormat.supportedLocalesOf(r.locales)[0]
                            }
                        }, this.getAst = function() {
                            return r.ast
                        }, this.locales = i, this.resolvedLocale = e.resolveLocale(i), "string" == typeof t) {
                        if (this.message = t, !e.__parse) throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
                        var s = o || {},
                            l = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(s), eo({}, s));
                        this.ast = e.__parse(t, M(N({}, l), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = a[t]) ? N({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = N({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, N({}, n)) : n), this.formatters = o && o.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: Z(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return F(Intl.NumberFormat, K(t))
                            }, {
                                cache: ej(e.number),
                                strategy: ee.variadic
                            }),
                            getDateTimeFormat: Z(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return F(Intl.DateTimeFormat, K(t))
                            }, {
                                cache: ej(e.dateTime),
                                strategy: ee.variadic
                            }),
                            getPluralRules: Z(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return F(Intl.PluralRules, K(t))
                            }, {
                                cache: ej(e.pluralRules),
                                strategy: ee.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return Y(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, m.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, m.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new eR(e, t = N({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eg[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && ey(t.style) || (3 === t.type || 4 === t.type) && eb(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, m.formats = {
                number: {
                    integer: {
                        maximumFractionDigits: 0
                    },
                    currency: {
                        style: "currency"
                    },
                    percent: {
                        style: "percent"
                    }
                },
                date: {
                    short: {
                        month: "numeric",
                        day: "numeric",
                        year: "2-digit"
                    },
                    medium: {
                        month: "short",
                        day: "numeric",
                        year: "numeric"
                    },
                    long: {
                        month: "long",
                        day: "numeric",
                        year: "numeric"
                    },
                    full: {
                        weekday: "long",
                        month: "long",
                        day: "numeric",
                        year: "numeric"
                    }
                },
                time: {
                    short: {
                        hour: "numeric",
                        minute: "numeric"
                    },
                    medium: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric"
                    },
                    long: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric",
                        timeZoneName: "short"
                    },
                    full: {
                        hour: "numeric",
                        minute: "numeric",
                        second: "numeric",
                        timeZoneName: "short"
                    }
                }
            }, m);

            function eV() {
                for (var e, t, n, r, i, a = arguments.length, o = Array(a), s = 0; s < a; s++) o[s] = arguments[s];
                var l = B(o, 4),
                    c = (l[0], l[1]),
                    u = l[2],
                    h = l[3];
                if (Array.isArray(c)) throw new et(en.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === c ? "undefined" : (0, O._)(c))) throw new et(en.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof c) {
                    var f = u || /'[{}<#|']/.test(c) ? void 0 : c;
                    if (f) return f
                }
                var d = h.cache,
                    p = h.formats,
                    m = h.formatters,
                    v = h.globalFormats,
                    g = h.locale,
                    y = h.timeZone;
                m.getMessageFormat || (m.getMessageFormat = er(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new eD(t[0], t[1], t[2], N({
                        formatters: m
                    }, t[3]))
                }, d.message));
                try {
                    i = m.getMessageFormat(c, g, (e = eD.formats.date, t = eD.formats.time, n = N({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: N({}, e, n),
                        time: N({}, t, n),
                        number: N({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
                    }, y && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            a = void 0;
                        try {
                            for (var o, s = Object.entries(t)[Symbol.iterator](); !(n = (o = s.next()).done); n = !0) {
                                var l = B(o.value, 2),
                                    c = l[0],
                                    u = l[1];
                                t[c] = N({
                                    timeZone: y
                                }, u)
                            }
                        } catch (e) {
                            i = !0, a = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (i) throw a
                            }
                        }
                    }), r), {
                        formatters: M(N({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, M(N({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : y
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new et(en.INVALID_MESSAGE, void 0)
                }
                var b = i.format(u);
                return (0, L.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function eF() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function e_(e) {
                return eF(e.namespace, e.key)
            }

            function eG(e) {
                console.error(e)
            }

            function eK(e, t, n, r) {
                var i = eF(r, n);
                if (!t) throw Error(i);
                var a = t;
                return n.split(".").forEach(function(t) {
                    var n = a[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    a = n
                }), a
            }
            eV.raw = !0;
            var ez = (0, L.createContext)(void 0);

            function eQ(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    a = e.messages,
                    o = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    c = (0, L.useContext)(ez),
                    u = (0, L.useMemo)(function() {
                        return (null == c ? void 0 : c.cache) || {
                            dateTime: {},
                            number: {},
                            message: {},
                            relativeTime: {},
                            pluralRules: {},
                            list: {},
                            displayNames: {}
                        }
                    }, [i, null == c ? void 0 : c.cache]),
                    h = (0, L.useMemo)(function() {
                        return (null == c ? void 0 : c.formatters) || {
                            getDateTimeFormat: ei(Intl.DateTimeFormat, u.dateTime),
                            getNumberFormat: ei(Intl.NumberFormat, u.number),
                            getPluralRules: ei(Intl.PluralRules, u.pluralRules),
                            getRelativeTimeFormat: ei(Intl.RelativeTimeFormat, u.relativeTime),
                            getListFormat: ei(Intl.ListFormat, u.list),
                            getDisplayNames: ei(Intl.DisplayNames, u.displayNames)
                        }
                    }, [u, null == c ? void 0 : c.formatters]),
                    f = (0, L.useMemo)(function() {
                        var e, t, f, d, p;
                        return M(N({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == c ? void 0 : c.formats : n,
                            getMessageFallback: r || (null == c ? void 0 : c.getMessageFallback),
                            messages: void 0 === a ? null == c ? void 0 : c.messages : a,
                            now: o || (null == c ? void 0 : c.now),
                            onError: s || (null == c ? void 0 : c.onError),
                            timeZone: l || (null == c ? void 0 : c.timeZone)
                        }).formats, f = e.getMessageFallback, d = e.messages, p = e.onError, M(N({}, ea(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: d || void 0,
                            onError: p || eG,
                            getMessageFallback: f || e_
                        }))), {
                            formatters: h,
                            cache: u
                        })
                    }, [u, n, h, r, i, a, o, s, c, l]);
                return (0, E.jsx)(ez.Provider, {
                    value: f,
                    children: t
                })
            }

            function eY() {
                var e = (0, L.useContext)(ez);
                if (!e) throw Error(void 0);
                return e
            }
            var eZ = !1,
                eW = "u" < typeof window,
                eX = window.Roblox["core-lib"].index;
            K(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(K(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var eq = K(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(K(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                eJ = K(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(K(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            K(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(K(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var e$ = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                e0 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                e1 = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                e2 = function(e) {
                    return e >= "0" && e <= "9"
                },
                e3 = /^[0-9a-f]{4}$/i,
                e5 = ["number", "date", "time"],
                e4 = ["plural", "selectordinal"],
                e8 = function() {
                    function e(t) {
                        D(this, e), C(this, "source", void 0), C(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return Y(e, [{
                        key: "parse",
                        value: function() {
                            var e = this.pattern();
                            return null != e && this.position === this.source.length ? e : null
                        }
                    }, {
                        key: "peek",
                        value: function() {
                            return this.source.charAt(this.position)
                        }
                    }, {
                        key: "consume",
                        value: function(e) {
                            return !!this.source.startsWith(e, this.position) && (this.position += e.length, !0)
                        }
                    }, {
                        key: "whitespace",
                        value: function() {
                            for (var e, t = this.position; e = this.peek(), " 	\n\r".includes(e) && "" !== e;) this.position += 1;
                            return this.source.slice(t, this.position)
                        }
                    }, {
                        key: "textChar",
                        value: function() {
                            var e = this.peek();
                            if ("\\" === e) {
                                var t = this.source.charAt(this.position + 1);
                                if ("\\" === t || "{" === t || "}" === t) return this.position += 2, t;
                                if ("#" === t) return this.position += 2, "\\#";
                                var n = "u" === t ? this.source.slice(this.position + 2, this.position + 6) : "",
                                    r = e3.test(n) ? e0(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return e1(e) ? (this.position += 1, e) : null
                        }
                    }, {
                        key: "chars",
                        value: function() {
                            for (var e = "", t = this.textChar(); null != t; t = this.textChar()) e += t;
                            return e
                        }
                    }, {
                        key: "number",
                        value: function() {
                            var e = this.position;
                            if ("0" === this.peek()) this.position += 1;
                            else
                                for (; e2(this.peek());) this.position += 1;
                            return this.position === e ? null : this.source.slice(e, this.position)
                        }
                    }, {
                        key: "options",
                        value: function() {
                            for (var e = [];;) {
                                var t = this.position;
                                this.whitespace();
                                var n = this.position,
                                    r = "";
                                if (this.consume("=")) {
                                    var i = this.number();
                                    null == i ? this.position = n : r = "=".concat(i)
                                }
                                if ("" === r && (r = this.chars()), "" === r) return this.position = t, 0 === e.length ? null : e;
                                if (this.whitespace(), !this.consume("{")) return null;
                                this.whitespace();
                                var a = this.pattern();
                                if (this.whitespace(), null == a || !this.consume("}")) return null;
                                e.push({
                                    selector: r,
                                    elements: a
                                })
                            }
                        }
                    }, {
                        key: "format",
                        value: function(e) {
                            var t, n = this,
                                r = e5.find(function(e) {
                                    return n.consume(e)
                                });
                            if (null != r) {
                                if (this.whitespace(), !this.consume(",")) return {
                                    type: "argument",
                                    id: e,
                                    format: r
                                };
                                this.whitespace();
                                var i = this.chars();
                                return "" === i ? null : {
                                    type: "argument",
                                    id: e,
                                    format: "".concat(r, ", ").concat(i)
                                }
                            }
                            var a = e4.find(function(e) {
                                    return n.consume(e)
                                }),
                                o = null != a ? a : this.consume("select") ? "select" : null;
                            if (null == o || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== o && this.consume("offset:")) {
                                this.whitespace();
                                var s = this.number();
                                if (null == s) return null;
                                t = s
                            }
                            var l = this.options();
                            return null == l ? null : {
                                type: "argument",
                                id: e,
                                format: o,
                                offset: t,
                                options: l
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), e2(this.peek())) t = this.number();
                            else {
                                for (var e, t, n = this.position;
                                    "" !== (e = this.peek()) && !" 	\n\r,.+={}#".includes(e);) this.position += 1;
                                t = this.source.slice(n, this.position)
                            }
                            if (null == t || "" === t) return null;
                            this.whitespace();
                            var r = {
                                type: "argument",
                                id: t
                            };
                            return this.consume(",") && (this.whitespace(), r = this.format(t)), this.whitespace(), null != r && this.consume("}") ? r : null
                        }
                    }, {
                        key: "pattern",
                        value: function() {
                            for (var e = [];;) {
                                if ("{" === this.peek()) {
                                    var t = this.argument();
                                    if (null == t) return null;
                                    e.push(t);
                                    continue
                                }
                                for (var n = "";;) {
                                    var r = this.position,
                                        i = this.whitespace(),
                                        a = this.chars();
                                    if ("" === a) {
                                        this.position = r;
                                        break
                                    }
                                    n += i + a + this.whitespace()
                                }
                                if ("" === n && (n = this.whitespace()), "" === n) return e;
                                e.push({
                                    type: "text",
                                    value: n
                                })
                            }
                        }
                    }]), e
                }(),
                e6 = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                            var c = s.value;
                            "'" === c ? n += "''" : (("{}<".includes(c) || t && "#" === c) && (r || (n += "'", r = !0)), n += c)
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                e7 = function(e, t) {
                    return (t ? e.flatMap(function(e) {
                        if ("text" !== e.type) return [e];
                        for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                            var a = e.value.charAt(i);
                            "#" === a && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                                type: "text",
                                value: n
                            }), t.push({
                                type: "pound"
                            }), n = "") : n += a
                        }
                        return "" !== n && t.push({
                            type: "text",
                            value: n
                        }), t
                    }) : e).map(function(e) {
                        if ("text" === e.type) return e6(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = B(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(e7(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                e9 = function(e) {
                    var t = new e8(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? e6(e, !1) : e7(t, !1)
                },
                te = function(e) {
                    return e.replaceAll(".", ":")
                },
                tt = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                tn = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = B(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [te(n), e9(r)]
                        ]
                    }))
                },
                tr = function(e) {
                    var t = tt(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [te(e), N({}, tn(null == i ? void 0 : i[e]), tn(null == n ? void 0 : n[e]), tn(null == r ? void 0 : r[e]))]
                    }))
                },
                ti = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        a = e.children,
                        o = r.join(","),
                        s = (0, L.useMemo)(function() {
                            return tr(r)
                        }, [o]);
                    return (0, E.jsx)(eQ, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, eX.arrayIncludes)(eJ, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if (j(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = e$.get(n)) ? e : n;
                                    if ((0, eX.arrayIncludes)(eq, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: a
                    })
                },
                ta = window.Roblox,
                to = n.n(ta);

            function ts(e, t, n, r, i, a, o) {
                try {
                    var s = e[a](o),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function tl(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var a = e.apply(t, n);

                        function o(e) {
                            ts(a, r, i, o, s, "next", e)
                        }

                        function s(e) {
                            ts(a, r, i, o, s, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function tc(e, t) {
                var n, r, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & i[0]) throw i[1];
                            return i[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    s = Object.defineProperty;
                return s(o, "next", {
                    value: l(0)
                }), s(o, "throw", {
                    value: l(1)
                }), s(o, "return", {
                    value: l(2)
                }), "function" == typeof Symbol && s(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function l(s) {
                    return function(l) {
                        var c = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, c[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & c[0] ? r.return : c[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, c[1])).done) return i;
                            switch (r = 0, i && (c = [2 & c[0], i.value]), c[0]) {
                                case 0:
                                case 1:
                                    i = c;
                                    break;
                                case 4:
                                    return a.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    a.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = a.ops.pop(), a.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!i || c[1] > i[0] && c[1] < i[3])) {
                                        a.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && a.label < i[1]) {
                                        a.label = i[1], i = c;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(c);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            c = t.call(e, a)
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
            var tu = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, O._)(t)))
                            if (Array.isArray(t)) {
                                var a = t.length;
                                for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                th = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                tf = function(e) {
                    var t = e.className;
                    return R().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: tu("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                td = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                tp = R().forwardRef(function(e, t) {
                    var n = es([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        s = r.className,
                        l = (r.children, ea(r, ["name", "size", "className", "children"])),
                        c = B(i, 1)[0];
                    return R().createElement("span", N({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: tu("grow-0 shrink-0 basis-auto icon", a, td[void 0 === o ? "Medium" : o], s)
                    }, l))
                });
            tp.displayName = "Icon";
            var tm = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                tv = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                tg = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        a = ea(e, ["variant", "size", "isCircular", "className"]);
                    return R().createElement("button", N({
                        type: "button",
                        className: tu("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", th, tv[t], tm[n], r && "radius-circle", i)
                    }, a), R().createElement(tf, null), R().createElement(tp, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function ty(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function tb(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function tE() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = tb(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : tb(t[e], null)
                        }
                    }
                }
            }

            function tA() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return L.useCallback(tE.apply(void 0, K(t)), t)
            }

            function tw() {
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
                            return N({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return L.useMemo(function() {
                            return C({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var tx = (null == (v = globalThis) ? void 0 : v.document) ? L.useLayoutEffect : function() {},
                tC = L[" useId ".trim().toString()] || function() {},
                tN = 0;

            function tS(e) {
                var t = B(L.useState(tC()), 2),
                    n = t[0],
                    r = t[1];
                return tx(function() {
                    e || r(function(e) {
                        return null != e ? e : String(tN++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function tT(e) {
                var t = L.useRef(e);
                return L.useEffect(function() {
                    t.current = e
                }), L.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(K(r)))
                    }
                }, [])
            }
            var tk = window.RadixUI["react-dismissable-layer"],
                tI = window.RadixUI["react-focus-scope"],
                tB = window.ReactDOM,
                tL = n.n(tB);

            function tR(e) {
                var t, n, r = (t = e, (n = L.forwardRef(function(e, t) {
                        var n = e.children,
                            r = ea(e, ["children"]);
                        if (L.isValidElement(n)) {
                            var i, a, o, s, l, c = (l = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                u = function(e, t) {
                                    var n = N({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            a.apply(void 0, K(t)), i.apply(void 0, K(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = N({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                    }(r);
                                    return N({}, e, n)
                                }(r, n.props);
                            return n.type !== L.Fragment && (u.ref = t ? tE(t, c) : c), L.cloneElement(n, u)
                        }
                        return L.Children.count(n) > 1 ? L.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = L.forwardRef(function(e, t) {
                        var n = e.children,
                            i = ea(e, ["children"]),
                            a = L.Children.toArray(n),
                            o = a.find(tP);
                        if (o) {
                            var s = o.props.children,
                                l = a.map(function(e) {
                                    return e !== o ? e : L.Children.count(s) > 1 ? L.Children.only(null) : L.isValidElement(s) ? s.props.children : null
                                });
                            return (0, E.jsx)(r, M(N({}, i), {
                                ref: t,
                                children: L.isValidElement(s) ? L.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, E.jsx)(r, M(N({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var tM = Symbol("radix.slottable");

            function tP(e) {
                return L.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === tM
            }
            var tH = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = tR("Primitive.".concat(t)),
                        r = L.forwardRef(function(e, r) {
                            var i = e.asChild,
                                a = ea(e, ["asChild"]),
                                o = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, E.jsx)(o, M(N({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), M(N({}, e), C({}, t, r))
                }, {}),
                tO = L.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        a = ea(e, ["container"]),
                        o = B(L.useState(!1), 2),
                        s = o[0],
                        l = o[1];
                    tx(function() {
                        return l(!0)
                    }, []);
                    var c = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? tL().createPortal((0, E.jsx)(tH.div, M(N({}, a), {
                        ref: t
                    })), c) : null
                });
            tO.displayName = "Portal";
            var tU = function(e) {
                var t, n, r, i, a, o, s, l, c, u, h, f, d, p, m, v, g, y = e.present,
                    b = e.children,
                    E = (t = y, a = (i = B(L.useState(), 2))[0], o = i[1], s = L.useRef({}), l = L.useRef(t), c = L.useRef("none"), h = (u = B((n = t ? "mounted" : "unmounted", r = {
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
                    }, L.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = u[1], L.useEffect(function() {
                        var e = tj(s.current);
                        c.current = "mounted" === h ? e : "none"
                    }, [h]), tx(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = c.current,
                                i = tj(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), tx(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = tj(s.current).includes(e.animationName);
                                    if (e.target === a && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === a && (c.current = tj(s.current))
                                };
                            return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [a, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(h),
                        ref: L.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), o(e)
                        }, [])
                    }),
                    A = "function" == typeof b ? b({
                        present: E.isPresent
                    }) : L.Children.only(b),
                    w = tA(E.ref, (g = (v = null == (p = Object.getOwnPropertyDescriptor((d = A).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? d.ref : (g = (v = null == (m = Object.getOwnPropertyDescriptor(d, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? d.props.ref : d.props.ref || d.ref);
                return "function" == typeof b || E.isPresent ? L.cloneElement(A, {
                    ref: w
                }) : null
            };

            function tj(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            tU.displayName = "Presence";
            var tD = window.RadixUI["react-focus-guards"],
                tV = function() {
                    return (tV = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function tF(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var t_ = "right-scroll-bar-position",
                tG = "width-before-scroll-bar";

            function tK(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var tz = "u" > typeof window ? L.useLayoutEffect : L.useEffect,
                tQ = new WeakMap,
                tY = (void 0 === i && (i = {}), (void 0 === a && (a = function(e) {
                    return e
                }), o = [], s = !1, l = {
                    read: function() {
                        if (s) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return o.length ? o[o.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = a(e, s);
                        return o.push(t),
                            function() {
                                o = o.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (s = !0; o.length;) {
                            var t = o;
                            o = [], t.forEach(e)
                        }
                        o = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return o
                            }
                        }
                    },
                    assignMedium: function(e) {
                        s = !0;
                        var t = [];
                        if (o.length) {
                            var n = o;
                            o = [], n.forEach(e), t = o
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), o = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), o
                            }
                        }
                    }
                }).options = tV({
                    async: !0,
                    ssr: !1
                }, i), l),
                tZ = function() {},
                tW = L.forwardRef(function(e, t) {
                    var n, r, i, a, o = L.useRef(null),
                        s = L.useState({
                            onScrollCapture: tZ,
                            onWheelCapture: tZ,
                            onTouchMoveCapture: tZ
                        }),
                        l = s[0],
                        c = s[1],
                        u = e.forwardProps,
                        h = e.children,
                        f = e.className,
                        d = e.removeScrollBar,
                        p = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        E = e.allowPinchZoom,
                        A = e.as,
                        w = e.gapMode,
                        x = tF(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        C = (n = [o, t], r = function(e) {
                            return n.forEach(function(t) {
                                return tK(t, e)
                            })
                        }, (i = (0, L.useState)(function() {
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
                        })[0]).callback = r, a = i.facade, tz(function() {
                            var e = tQ.get(a);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = a.current;
                                t.forEach(function(e) {
                                    r.has(e) || tK(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || tK(e, i)
                                })
                            }
                            tQ.set(a, n)
                        }, [n]), a),
                        N = tV(tV({}, x), l);
                    return L.createElement(L.Fragment, null, p && L.createElement(v, {
                        sideCar: tY,
                        removeScrollBar: d,
                        shards: m,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: c,
                        allowPinchZoom: !!E,
                        lockRef: o,
                        gapMode: w
                    }), u ? L.cloneElement(L.Children.only(h), tV(tV({}, N), {
                        ref: C
                    })) : L.createElement(void 0 === A ? "div" : A, tV({}, N, {
                        className: f,
                        ref: C
                    }), h))
                });
            tW.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, tW.classNames = {
                fullWidth: tG,
                zeroRight: t_
            };
            var tX = function(e) {
                var t = e.sideCar,
                    n = tF(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return L.createElement(r, tV({}, n))
            };
            tX.isSideCarExport = !0;
            var tq = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = g || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var i, a;
                                (i = t).styleSheet ? i.styleSheet.cssText = r : i.appendChild(document.createTextNode(r)), a = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(a)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                tJ = function() {
                    var e = tq();
                    return function(t, n) {
                        L.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                t$ = function() {
                    var e = tJ();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                t0 = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                t1 = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                t2 = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [t1(n), t1(r), t1(i)]
                },
                t3 = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return t0;
                    var t = t2(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                t5 = t$(),
                t4 = "data-scroll-locked",
                t8 = function(e, t, n, r) {
                    var i = e.left,
                        a = e.top,
                        o = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(t4, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(a, "px;\n    padding-right: ").concat(o, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(t_, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(tG, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(t_, " .").concat(t_, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(tG, " .").concat(tG, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(t4, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                t6 = function() {
                    var e = parseInt(document.body.getAttribute(t4) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                t7 = function() {
                    L.useEffect(function() {
                        return document.body.setAttribute(t4, (t6() + 1).toString()),
                            function() {
                                var e = t6() - 1;
                                e <= 0 ? document.body.removeAttribute(t4) : document.body.setAttribute(t4, e.toString())
                            }
                    }, [])
                },
                t9 = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    t7();
                    var a = L.useMemo(function() {
                        return t3(i)
                    }, [i]);
                    return L.createElement(t5, {
                        styles: t8(a, !t, i, n ? "" : "!important")
                    })
                },
                ne = !1;
            if ("u" > typeof window) try {
                var nt = Object.defineProperty({}, "passive", {
                    get: function() {
                        return ne = !0, !0
                    }
                });
                window.addEventListener("test", nt, nt), window.removeEventListener("test", nt, nt)
            } catch (e) {
                ne = !1
            }
            var nn = !!ne && {
                    passive: !1
                },
                nr = function(e, t) {
                    if (!j(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                ni = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && j(r, ShadowRoot) && (r = r.host), na(e, r)) {
                            var i = no(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                na = function(e, t) {
                    return "v" === e ? nr(t, "overflowY") : nr(t, "overflowX")
                },
                no = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                ns = function(e, t, n, r, i) {
                    var a, o = (a = window.getComputedStyle(t).direction, "h" === e && "rtl" === a ? -1 : 1),
                        s = o * r,
                        l = n.target,
                        c = t.contains(l),
                        u = !1,
                        h = s > 0,
                        f = 0,
                        d = 0;
                    do {
                        if (!l) break;
                        var p = no(e, l),
                            m = p[0],
                            v = p[1] - p[2] - o * m;
                        (m || v) && na(e, l) && (f += v, d += m);
                        var g = l.parentNode;
                        l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!c && l !== document.body || c && (t.contains(l) || t === l));
                    return h && (i && 1 > Math.abs(f) || !i && s > f) ? u = !0 : !h && (i && 1 > Math.abs(d) || !i && -s > d) && (u = !0), u
                },
                nl = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                nc = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                nu = function(e) {
                    return e && "current" in e ? e.current : e
                },
                nh = 0,
                nf = [],
                nd = (c = function(e) {
                    var t = L.useRef([]),
                        n = L.useRef([0, 0]),
                        r = L.useRef(),
                        i = L.useState(nh++)[0],
                        a = L.useState(t$)[0],
                        o = L.useRef(e);
                    L.useEffect(function() {
                        o.current = e
                    }, [e]), L.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, a = t.length; i < a; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(nu), !0).filter(Boolean);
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
                    var s = L.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !o.current.allowPinchZoom;
                            var i, a = nl(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - a[0],
                                c = "deltaY" in e ? e.deltaY : s[1] - a[1],
                                u = e.target,
                                h = Math.abs(l) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === h && "range" === u.type) return !1;
                            var f = ni(h, u);
                            if (!f) return !0;
                            if (f ? i = h : (i = "v" === h ? "h" : "v", f = ni(h, u)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (l || c) && (r.current = i), !i) return !0;
                            var d = r.current || i;
                            return ns(d, t, e, "h" === d ? l : c, !0)
                        }, []),
                        l = L.useCallback(function(e) {
                            if (nf.length && nf[nf.length - 1] === a) {
                                var n = "deltaY" in e ? nc(e) : nl(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (o.current.shards || []).map(nu).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? s(e, i[0]) : !o.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = L.useCallback(function(e, n, r, i) {
                            var a = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;) j(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(a), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== a
                                })
                            }, 1)
                        }, []),
                        u = L.useCallback(function(e) {
                            n.current = nl(e), r.current = void 0
                        }, []),
                        h = L.useCallback(function(t) {
                            c(t.type, nc(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        f = L.useCallback(function(t) {
                            c(t.type, nl(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    L.useEffect(function() {
                        return nf.push(a), e.setCallbacks({
                                onScrollCapture: h,
                                onWheelCapture: h,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", l, nn), document.addEventListener("touchmove", l, nn), document.addEventListener("touchstart", u, nn),
                            function() {
                                nf = nf.filter(function(e) {
                                    return e !== a
                                }), document.removeEventListener("wheel", l, nn), document.removeEventListener("touchmove", l, nn), document.removeEventListener("touchstart", u, nn)
                            }
                    }, []);
                    var d = e.removeScrollBar,
                        p = e.inert;
                    return L.createElement(L.Fragment, null, p ? L.createElement(a, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, d ? L.createElement(t9, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, tY.useMedium(c), tX),
                np = L.forwardRef(function(e, t) {
                    return L.createElement(tW, tV({}, e, {
                        ref: t,
                        sideCar: nd
                    }))
                });
            np.classNames = tW.classNames;
            var nm = new WeakMap,
                nv = new WeakMap,
                ng = {},
                ny = 0,
                nb = function(e) {
                    return e && (e.host || nb(e.parentNode))
                },
                nE = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = nb(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    ng[n] || (ng[n] = new WeakMap);
                    var a = ng[n],
                        o = [],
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
                                    l = (nm.get(e) || 0) + 1,
                                    c = (a.get(e) || 0) + 1;
                                nm.set(e, l), a.set(e, c), o.push(e), 1 === l && i && nv.set(e, !0), 1 === c && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return u(t), s.clear(), ny++,
                        function() {
                            o.forEach(function(e) {
                                var t = nm.get(e) - 1,
                                    i = a.get(e) - 1;
                                nm.set(e, t), a.set(e, i), t || (nv.has(e) || e.removeAttribute(r), nv.delete(e)), i || e.removeAttribute(n)
                            }), --ny || (nm = new WeakMap, nm = new WeakMap, nv = new WeakMap, ng = {})
                        }
                },
                nA = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), nE(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                nw = "Dialog",
                nx = B(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return L.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return L.useMemo(function() {
                                    return C({}, "__scope".concat(e), M(N({}, n), C({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = L.createContext(r),
                            a = n.length;
                        n = K(n).concat([r]);
                        var o = function(t) {
                            var n, r = t.scope,
                                o = t.children,
                                s = ea(t, ["scope", "children"]),
                                l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                                c = L.useMemo(function() {
                                    return s
                                }, Object.values(s));
                            return (0, E.jsx)(l.Provider, {
                                value: c,
                                children: o
                            })
                        };
                        return o.displayName = t + "Provider", [o, function(n, o) {
                            var s, l = (null == o || null == (s = o[e]) ? void 0 : s[a]) || i,
                                c = L.useContext(l);
                            if (c) return c;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, tw.apply(void 0, [r].concat(K(t)))]
                }(nw), 2),
                nC = nx[0];
            nx[1];
            var nN = B(nC(nw), 2),
                nS = nN[0],
                nT = nN[1],
                nk = function(e) {
                    var t, n, r, i, a, o, s, l, c, u, h, f, d, p, m, v, g, y = e.__scopeDialog,
                        b = e.children,
                        A = e.open,
                        w = e.defaultOpen,
                        x = e.onOpenChange,
                        C = e.modal,
                        N = L.useRef(null),
                        S = L.useRef(null),
                        T = B((c = (l = {
                            prop: A,
                            defaultProp: w,
                            onChange: x
                        }).prop, d = (f = B((n = (t = {
                            defaultProp: l.defaultProp,
                            onChange: h = void 0 === (u = l.onChange) ? function() {} : u
                        }).defaultProp, r = t.onChange, a = B(i = L.useState(n), 1)[0], o = L.useRef(a), s = tT(r), L.useEffect(function() {
                            o.current !== a && (s(a), o.current = a)
                        }, [a, o, s]), i), 2))[0], p = f[1], v = (m = void 0 !== c) ? c : d, g = tT(h), [v, L.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && g(t)
                            } else p(e)
                        }, [m, c, p, g])]), 2),
                        k = T[0],
                        I = T[1];
                    return (0, E.jsx)(nS, {
                        scope: y,
                        triggerRef: N,
                        contentRef: S,
                        contentId: tS(),
                        titleId: tS(),
                        descriptionId: tS(),
                        open: void 0 !== k && k,
                        onOpenChange: I,
                        onOpenToggle: L.useCallback(function() {
                            return I(function(e) {
                                return !e
                            })
                        }, [I]),
                        modal: void 0 === C || C,
                        children: b
                    })
                };
            nk.displayName = nw;
            var nI = "DialogTrigger";
            L.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ea(e, ["__scopeDialog"]),
                    i = nT(nI, n),
                    a = tA(t, i.triggerRef);
                return (0, E.jsx)(tH.button, M(N({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": nW(i.open)
                }, r), {
                    ref: a,
                    onClick: ty(e.onClick, i.onOpenToggle)
                }))
            }).displayName = nI;
            var nB = "DialogPortal",
                nL = B(nC(nB, {
                    forceMount: void 0
                }), 2),
                nR = nL[0],
                nM = nL[1],
                nP = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        a = nT(nB, t);
                    return (0, E.jsx)(nR, {
                        scope: t,
                        forceMount: n,
                        children: L.Children.map(r, function(e) {
                            return (0, E.jsx)(tU, {
                                present: n || a.open,
                                children: (0, E.jsx)(tO, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            nP.displayName = nB;
            var nH = "DialogOverlay",
                nO = L.forwardRef(function(e, t) {
                    var n = nM(nH, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = ea(e, ["forceMount"]),
                        o = nT(nH, e.__scopeDialog);
                    return o.modal ? (0, E.jsx)(tU, {
                        present: i || o.open,
                        children: (0, E.jsx)(nj, M(N({}, a), {
                            ref: t
                        }))
                    }) : null
                });
            nO.displayName = nH;
            var nU = tR("DialogOverlay.RemoveScroll"),
                nj = L.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ea(e, ["__scopeDialog"]),
                        i = nT(nH, n);
                    return (0, E.jsx)(np, {
                        as: nU,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, E.jsx)(tH.div, M(N({
                            "data-state": nW(i.open)
                        }, r), {
                            ref: t,
                            style: N({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                nD = "DialogContent",
                nV = L.forwardRef(function(e, t) {
                    var n = nM(nD, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = ea(e, ["forceMount"]),
                        o = nT(nD, e.__scopeDialog);
                    return (0, E.jsx)(tU, {
                        present: i || o.open,
                        children: o.modal ? (0, E.jsx)(nF, M(N({}, a), {
                            ref: t
                        })) : (0, E.jsx)(n_, M(N({}, a), {
                            ref: t
                        }))
                    })
                });
            nV.displayName = nD;
            var nF = L.forwardRef(function(e, t) {
                    var n = nT(nD, e.__scopeDialog),
                        r = L.useRef(null),
                        i = tA(t, n.contentRef, r);
                    return L.useEffect(function() {
                        var e = r.current;
                        if (e) return nA(e)
                    }, []), (0, E.jsx)(nG, M(N({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: ty(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: ty(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: ty(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                n_ = L.forwardRef(function(e, t) {
                    var n = nT(nD, e.__scopeDialog),
                        r = L.useRef(!1),
                        i = L.useRef(!1);
                    return (0, E.jsx)(nG, M(N({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var a, o;
                            null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var a, o, s = t.target;
                            (null == (o = n.triggerRef.current) ? void 0 : o.contains(s)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                nG = L.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        a = e.onCloseAutoFocus,
                        o = ea(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = nT(nD, n),
                        l = L.useRef(null),
                        c = tA(t, l);
                    return (0, tD.useFocusGuards)(), (0, E.jsxs)(E.Fragment, {
                        children: [(0, E.jsx)(tI.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: a,
                            children: (0, E.jsx)(tk.DismissableLayer, M(N({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": nW(s.open)
                            }, o), {
                                ref: c,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, E.jsxs)(E.Fragment, {
                            children: [(0, E.jsx)(n$, {
                                titleId: s.titleId
                            }), (0, E.jsx)(n0, {
                                contentRef: l,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                nK = "DialogTitle",
                nz = L.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ea(e, ["__scopeDialog"]),
                        i = nT(nK, n);
                    return (0, E.jsx)(tH.h2, M(N({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            nz.displayName = nK;
            var nQ = "DialogDescription";
            L.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ea(e, ["__scopeDialog"]),
                    i = nT(nQ, n);
                return (0, E.jsx)(tH.p, M(N({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = nQ;
            var nY = "DialogClose",
                nZ = L.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ea(e, ["__scopeDialog"]),
                        i = nT(nY, n);
                    return (0, E.jsx)(tH.button, M(N({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: ty(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function nW(e) {
                return e ? "open" : "closed"
            }
            nZ.displayName = nY;
            var nX = "DialogTitleWarning",
                nq = B((u = {
                    contentName: nD,
                    titleName: nK,
                    docsSlug: "dialog"
                }, h = L.createContext(u), (f = function(e) {
                    var t = e.children,
                        n = ea(e, ["children"]),
                        r = L.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, E.jsx)(h.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = nX + "Provider", [f, function(e) {
                    var t = L.useContext(h);
                    if (t) return t;
                    if (void 0 !== u) return u;
                    throw Error("`".concat(e, "` must be used within `").concat(nX, "`"))
                }]), 2),
                nJ = (nq[0], nq[1]),
                n$ = function(e) {
                    var t = e.titleId,
                        n = nJ(nX),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return L.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                n0 = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = nJ("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return L.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                n1 = Symbol("radix.slottable");

            function n2(e) {
                return L.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === n1
            }
            var n3 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, a, o, s = (n = i = "Primitive.".concat(t), (r = L.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ea(e, ["children"]);
                            if (L.isValidElement(n)) {
                                var i, a, o, s, l, c = (l = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    u = function(e, t) {
                                        var n = N({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                a = t[r];
                                            /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = a.apply(void 0, K(t));
                                                return i.apply(void 0, K(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = N({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                        }(r);
                                        return N({}, e, n)
                                    }(r, n.props);
                                return n.type !== L.Fragment && (u.ref = t ? tE(t, c) : c), L.cloneElement(n, u)
                            }
                            return L.Children.count(n) > 1 ? L.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), a = r, (o = L.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ea(e, ["children"]),
                                i = L.Children.toArray(n),
                                o = i.find(n2);
                            if (o) {
                                var s = o.props.children,
                                    l = i.map(function(e) {
                                        return e !== o ? e : L.Children.count(s) > 1 ? L.Children.only(null) : L.isValidElement(s) ? s.props.children : null
                                    });
                                return (0, E.jsx)(a, M(N({}, r), {
                                    ref: t,
                                    children: L.isValidElement(s) ? L.cloneElement(s, void 0, l) : null
                                }))
                            }
                            return (0, E.jsx)(a, M(N({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), o),
                        l = L.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = ea(e, ["asChild"]),
                                a = r ? s : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, E.jsx)(a, M(N({}, i), {
                                ref: n
                            }))
                        });
                    return l.displayName = "Primitive.".concat(t), M(N({}, e), C({}, t, l))
                }, {}),
                n5 = Object.freeze({
                    position: "absolute",
                    border: 0,
                    width: 1,
                    height: 1,
                    padding: 0,
                    margin: -1,
                    overflow: "hidden",
                    clip: "rect(0, 0, 0, 0)",
                    whiteSpace: "nowrap",
                    wordWrap: "normal"
                }),
                n4 = L.forwardRef(function(e, t) {
                    return (0, E.jsx)(n3.span, M(N({}, e), {
                        ref: t,
                        style: N({}, n5, e.style)
                    }))
                });
            n4.displayName = "VisuallyHidden";
            var n8 = (0, L.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                n6 = function() {
                    var e = (0, L.useContext)(n8);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                n7 = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                n9 = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                re = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                rt = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        a = e.type,
                        o = void 0 === a ? "Default" : a,
                        s = e.isModal,
                        l = e.hasCloseAffordance,
                        c = e.closeLabel,
                        u = e.hasMarginTop,
                        h = void 0 === u || u,
                        f = e.hasMarginBottom,
                        d = void 0 === f || f,
                        p = e.hasDescription,
                        m = void 0 !== p && p,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== v && v,
                        y = (0, L.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: o,
                                hasCloseAffordance: l,
                                closeLabel: c,
                                hasMarginTop: h,
                                hasMarginBottom: d,
                                hasDescription: m
                            }
                        }, [i, s, o, l, c, h, d, m]);
                    return (0, L.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), R().createElement(n8.Provider, {
                        value: y
                    }, R().createElement(nk, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            rt.displayName = "Dialog";
            var rn = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    a = e.overlayStyle,
                    o = e.onOpenAutoFocus,
                    s = ea(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    l = n6(),
                    c = l.size,
                    u = l.isModal,
                    h = l.hasCloseAffordance,
                    f = l.closeLabel,
                    d = l.hasDescription,
                    p = tu("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", u && "bg-common-backdrop", i),
                    m = tu("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return R().createElement(nP, null, R().createElement(nO, {
                    className: p,
                    style: a
                }, R().createElement(nV, N({
                    className: m,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: o
                }, !d && {
                    "aria-describedby": void 0
                }, s), h && R().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, R().createElement(nZ, {
                    asChild: !0
                }, R().createElement(tg, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            rn.displayName = "DialogContent";
            var rr = function(e) {
                var t = e.children,
                    n = e.className,
                    r = ea(e, ["children", "className"]),
                    i = n6(),
                    a = i.size,
                    o = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    l = tu(n7[a], o && n9[a], s && re[a], n);
                return R().createElement("div", N({
                    className: l
                }, r), t)
            };
            rr.displayName = "DialogBody";
            var ri = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = ea(e, ["children", "className", "hidden"]),
                    a = R().createElement(nz, N({
                        className: n
                    }, i), t);
                return r ? R().createElement(n4, null, a) : a
            };
            ri.displayName = "DialogTitle";
            var ra = function(e) {
                var t = e.children,
                    n = e.className,
                    r = ea(e, ["children", "className"]),
                    i = n6().size,
                    a = tu(n7[i], re[i], n);
                return R().createElement("div", N({
                    className: a
                }, r), t)
            };
            ra.displayName = "DialogFooter";
            var ro = window.Roblox["core-scripts"].meta.device,
                rs = "SET_USER_EMAIL_STATES",
                rl = "SET_MODAL_STATES",
                rc = "SET_PAGENAME_STATE",
                ru = "SET_INPUT_STATE",
                rh = "SET_ERROR_STATE",
                rf = "SET_EMAIL_UPDATING_STATE",
                rd = "SET_TRIGGER_ORIGIN",
                rp = "SET_INPUT_CLEAR",
                rm = "SET_VERIFICATION_CALLBACK",
                rv = "SET_CALLBACK_READY",
                rg = "CLEANUP_MODAL",
                ry = n(741),
                rb = "primary",
                rE = "secondary",
                rA = n(611),
                rw = n.n(rA),
                rx = function(e) {
                    var t = e.width,
                        n = e.height;
                    return R().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, R().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                rC = Symbol.for("react.lazy"),
                rN = L[" use ".trim().toString()];

            function rS(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, O._)(e)) === "object" && "$$typeof" in e && e.$$typeof === rC && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, O._)(t)) === "object" && null !== t && "then" in t
            }
            var rT = ((e = L.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ea(e, ["children"]);
                    if (rS(n) && "function" == typeof rN && (n = rN(n._payload)), L.isValidElement(n)) {
                        var i, a, o, s, l, c = (l = (s = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in s && s.isReactWarning) ? i.ref : (l = (s = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in s && s.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            u = function(e, t) {
                                var n = N({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, K(t));
                                        return i.apply(void 0, K(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = N({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                }(r);
                                return N({}, e, n)
                            }(r, n.props);
                        return n.type !== L.Fragment && (u.ref = t ? tE(t, c) : c), L.cloneElement(n, u)
                    }
                    return L.Children.count(n) > 1 ? L.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), d = e, (p = L.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ea(e, ["children"]);
                    rS(n) && "function" == typeof rN && (n = rN(n._payload));
                    var i = L.Children.toArray(n),
                        a = i.find(rI);
                    if (a) {
                        var o = a.props.children,
                            s = i.map(function(e) {
                                return e !== a ? e : L.Children.count(o) > 1 ? L.Children.only(null) : L.isValidElement(o) ? o.props.children : null
                            });
                        return (0, E.jsx)(d, M(N({}, r), {
                            ref: t,
                            children: L.isValidElement(o) ? L.cloneElement(o, void 0, s) : null
                        }))
                    }
                    return (0, E.jsx)(d, M(N({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), p),
                rk = Symbol("radix.slottable");

            function rI(e) {
                return L.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rk
            }
            var rB = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                rL = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                rR = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                rM = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                rP = (0, L.forwardRef)(function(e, t) {
                    var n = es([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        c = void 0 !== l && l,
                        u = r.isLoading,
                        h = void 0 !== u && u,
                        f = r.icon,
                        d = r.size,
                        p = void 0 === d ? "Large" : d,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        g = r.asChild,
                        y = ea(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = B(i, 1)[0],
                        E = tu("foundation-web-button", c ? "opacity-[0.5]" : [th, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", rL[p], c ? rM[v] : rR[v], o),
                        A = N({
                            textDecoration: "none"
                        }, s),
                        w = function(e) {
                            return R().createElement(R().Fragment, null, R().createElement(tf, null), h && R().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, R().createElement(rx, {
                                width: rB[p],
                                height: rB[p]
                            })), R().createElement("span", {
                                className: tu("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", h && "invisible")
                            }, f && R().createElement(tp, {
                                name: f,
                                size: p
                            }), R().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var x = ea(y, ["as"]),
                            C = R().Children.only(a);
                        return R().createElement(rT, M(N({
                            ref: b
                        }, x), {
                            className: E,
                            style: A,
                            "aria-disabled": c || void 0
                        }), R().cloneElement(C, {}, w(C.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var S = y.href,
                            T = ea(y, ["as", "href"]);
                        return R().createElement("a", M(N({
                            ref: b
                        }, T), {
                            "aria-disabled": c,
                            href: c ? void 0 : S,
                            className: E,
                            style: A
                        }), w(a))
                    }
                    y.as;
                    var k = ea(y, ["as"]);
                    return R().createElement("button", M(N({
                        ref: b,
                        type: "button"
                    }, k), {
                        disabled: c,
                        className: E,
                        style: A
                    }), w(a))
                }),
                rH = function(e) {
                    var t = e.variant,
                        n = e.className,
                        r = e.isDisabled,
                        i = e.onClick,
                        a = e.children;
                    return (0, E.jsx)(rP, {
                        variant: "Standard",
                        size: "Medium",
                        className: rw()("idv-button", "idv-button-".concat(void 0 === t ? "primary" : t), n),
                        isDisabled: void 0 !== r && r,
                        onClick: i,
                        children: a
                    })
                },
                rO = window.Roblox["core-scripts"].eventStream,
                rU = "ageVerification",
                rj = "voiceChat",
                rD = "avatarVideo",
                rV = "buttonClick",
                rF = {
                    showQRCode: {
                        name: "showQRCode",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationQRCode"
                        }
                    },
                    showAddEmailModal: {
                        name: "showAddEmailModal",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "addEmail"
                        }
                    },
                    useAddEmailField: {
                        name: "useAddEmailField",
                        type: rO.eventTypes.formInteraction,
                        context: rU,
                        params: {
                            btn: "emailAddress",
                            field: "addEmail"
                        }
                    },
                    addEmailConfirm: {
                        name: "addEmailConfirm",
                        type: rV,
                        context: rU,
                        params: {
                            btn: "continue",
                            field: "addEmail"
                        }
                    },
                    showModal: {
                        name: "showModal",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "startAgeVerification"
                        }
                    },
                    verificationLinkClicked: {
                        name: "verificationLinkClicked",
                        type: rV,
                        context: rU,
                        params: {
                            btn: "startSession",
                            field: "startAgeVerification"
                        }
                    },
                    exitIdentityVerification: {
                        name: "exitIdentityVerification",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "dismissed",
                            field: "startAgeVerification"
                        }
                    },
                    verificationInProgress: {
                        name: "verificationInProgress",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationProgress"
                        }
                    },
                    verificationPending: {
                        name: "verificationPending",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationPending"
                        }
                    },
                    successPage: {
                        name: "successPage",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationSucceded"
                        }
                    },
                    successPageClose: {
                        name: "successPageClose",
                        type: rV,
                        context: rU,
                        params: {
                            btn: "Done",
                            field: "ageVerificationSucceded"
                        }
                    },
                    failurePage: {
                        name: "failurePage",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationFailed"
                        }
                    },
                    failurePageClose: {
                        name: "failurePageClose",
                        type: rV,
                        context: rU,
                        params: {
                            btn: "Done",
                            field: "ageVerificationFailed"
                        }
                    },
                    tempBanPage: {
                        name: "tempBanPage",
                        type: rO.eventTypes.modalAction,
                        context: rU,
                        params: {
                            aType: "shown",
                            field: "ageVerificationTempBanned"
                        }
                    },
                    tempBanPageClose: {
                        name: "tempBanPageClose",
                        type: rV,
                        context: rU,
                        params: {
                            btn: "Done",
                            field: "ageVerificationTempBanned"
                        }
                    },
                    joinWithoutVoiceChat: {
                        name: "joinWithoutVoiceChat",
                        type: "joinWithoutVoiceChat",
                        context: rj,
                        params: {
                            dontShowAgain: !1
                        }
                    },
                    closeEnableVoiceChatModal: {
                        name: "closeEnableVoiceChatModal",
                        type: "closeEnableVoiceChatModal",
                        context: rj
                    },
                    showEnableVoiceChatModal: {
                        name: "showEnableVoiceChatModal",
                        type: "showEnableVoiceChatModal",
                        context: rj
                    },
                    enableVoiceChatUpsell: {
                        name: "enableVoiceChatUpsell",
                        type: "enableVoiceChatUpsell",
                        context: rj
                    },
                    learnMoreAboutVoiceRecordingUpsell: {
                        name: "learnMoreAboutVoiceRecordingUpsell",
                        type: "learnMoreAboutVoiceRecordingUpsell",
                        context: rj
                    },
                    joinWithoutAvatarVideo: {
                        name: "joinWithoutAvatarVideo",
                        type: "joinWithoutAvatarVideo",
                        context: rD
                    },
                    showUnifiedChatUpsellModal: {
                        name: "showUnifiedChatUpsellModal",
                        type: "showUnifiedChatUpsellModal",
                        context: rD
                    },
                    enableAvatarVideo: {
                        name: "enableAvatarVideo",
                        type: "enableAvatarVideo",
                        context: rD
                    },
                    learnMoreAvatarVideo: {
                        name: "learnMoreAvatarVideo",
                        type: "learnMoreAvatarVideo",
                        context: rD
                    }
                },
                r_ = "LANDING",
                rG = "EMAIL",
                rK = "SUCCESS_OVERAGE",
                rz = "SUCCESS_UNDERAGE",
                rQ = "SUCCESS",
                rY = "FAILURE",
                rZ = "PENDING",
                rW = "POLLING",
                rX = "ERROR",
                rq = "TEMP_BAN",
                rJ = "VENDOR_LINK",
                r$ = "ENABLE_VOICE_CHAT",
                r0 = "ENABLE_AVATAR_CHAT",
                r1 = "AccountSettings",
                r2 = "WebApp",
                r3 = "parental-verification",
                r5 = "OpenVoiceOptInOverlay",
                r4 = "OpenCameraOptInOverlay",
                r8 = "OpenIdentityVerificationModal",
                r6 = window.Roblox["core-scripts"].http.http,
                r7 = globalThis.window,
                r9 = void 0 === r7 ? void 0 : r7,
                ie = window.Roblox["core-lib"].http.index,
                it = window.Roblox["core-lib"].url.index,
                ir = function(e, t) {
                    var n = it.Url.parse(new URL(e.url, null == r9 ? void 0 : r9.location.origin).href).getOrThrow();
                    return t ? n.withSearchParams(Object.entries(t).flatMap(function(e) {
                        var t = B(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [n, "string" == typeof r || "number" == typeof r || "boolean" == typeof r ? String(r) : JSON.stringify(r)]
                        ]
                    })) : n
                },
                ii = function(e) {
                    return N({
                        includeBodyOnError: !0
                    }, e.withCredentials ? {
                        credentials: "include"
                    } : {})
                },
                ia = function(e) {
                    function t(e, n, r) {
                        var i;
                        return D(this, t), C(i = U(this, t, ["Request failed with status ".concat(e), r]), "status", void 0), C(i, "data", void 0), i.status = e, i.data = n, i
                    }
                    return _(t, e), t
                }(z(Error)),
                io = function(e) {
                    if (j(e, ie.HttpError)) {
                        var t = e.response,
                            n = t.status,
                            r = t.body,
                            i = r;
                        if ("string" == typeof r) try {
                            i = JSON.parse(r)
                        } catch (e) {
                            i = r
                        }
                        return new ia(n, i, {
                            cause: e
                        })
                    }
                    return j(e, Error) ? e : Error(String(e), {
                        cause: e
                    })
                },
                is = function(e) {
                    return e.then(function(e) {
                        return {
                            data: e
                        }
                    }).catch(function(e) {
                        throw io(e)
                    })
                },
                il = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e, t) {
                        return is(Promise.resolve().then(function() {
                            return ie.getUntyped(ir(e, t), ii(e)).getOrThrow()
                        }))
                    },
                    post: function(e, t) {
                        var n = null != t ? t : {};
                        return is(Promise.resolve().then(function() {
                            return ie.postUntyped(ir(e), n, ii(e)).getOrThrow()
                        }))
                    }
                } : {
                    get: function(e, t) {
                        return r6.get(e, t)
                    },
                    post: function(e, t) {
                        return r6.post(e, t)
                    }
                },
                ic = window.Roblox["core-scripts"].environmentUrls,
                iu = n.n(ic),
                ih = ic.EnvironmentUrls.apiGatewayUrl,
                id = ic.EnvironmentUrls.accountSettingsApi,
                ip = ic.EnvironmentUrls.voiceApi,
                im = function() {
                    return {
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(id, "/v1/email")
                    }
                },
                iv = function() {
                    return il.get({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(ih, "/age-verification-service/v1/age-verification/verified-age")
                    }).then(function(e) {
                        return e.data
                    })
                },
                ig = function(e) {
                    return il.get({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(ih, "/age-verification-service/v1/persona-id-verification/verified-status")
                    }, {
                        token: e
                    }).then(function(e) {
                        return e.data
                    })
                },
                iy = function(e, t) {
                    rO.sendEventWithTarget(e.type, e.context, M(N({}, e.params), {
                        origin: t.origin
                    }))
                },
                ib = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = e.verificationLink,
                        i = e.useQRCode,
                        a = e.checklistStep,
                        o = e.origin,
                        s = B((0, L.useState)(), 2),
                        l = s[0],
                        c = s[1],
                        u = B((0, L.useState)(!1), 2),
                        h = u[0],
                        f = u[1];
                    return (0, L.useEffect)(function() {
                        tl(function() {
                            var e;
                            return tc(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return t.trys.push([0, 2, 3, 4]), [4, ry.toDataURL(r, {
                                            errorCorrectionLevel: "H"
                                        })];
                                    case 1:
                                        return c(e = t.sent()), [3, 4];
                                    case 2:
                                        throw Error(t.sent());
                                    case 3:
                                        return f(i && e), [7];
                                    case 4:
                                        return [2]
                                }
                            })
                        })()
                    }, [i, r]), (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsxs)("div", {
                                className: "email-upsell-title-container",
                                children: [(0, E.jsx)("button", {
                                    type: "button",
                                    className: "email-upsell-title-button",
                                    onClick: n,
                                    children: (0, E.jsx)(tp, {
                                        name: "icon-regular-x",
                                        size: "Large",
                                        className: "idv-close-icon"
                                    })
                                }), (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: t("Heading.IdentityVerification")
                                })]
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body verification-checklist-page-content",
                            children: [(0, E.jsx)("div", {
                                className: "cta",
                                children: t(0 === a || 1 === a ? "Label.VerifyInBrowser" : "Label.VerificationDataSubmitted")
                            }), (0, E.jsx)("ul", {
                                className: "checklist-wrapper",
                                children: ["Label.ConnectingToMobile", "Label.VerifyingYou", "Label.VerificationWaitingForResults", "Label.UpdatingRoblox"].map(function(e, n) {
                                    return n <= a ? (0, E.jsxs)("li", {
                                        className: "checklist-item",
                                        children: [(0, E.jsx)("span", {
                                            className: "check-wrapper",
                                            children: n === a ? (0, E.jsx)("span", {
                                                className: "spinner spinner-sm"
                                            }) : (0, E.jsx)(tp, {
                                                name: "icon-regular-check",
                                                size: "Large",
                                                className: "idv-check-icon"
                                            })
                                        }), (0, E.jsx)("span", {
                                            className: "checklist-text",
                                            children: t(e)
                                        })]
                                    }) : null
                                })
                            }), h && (0, E.jsxs)("div", {
                                className: "verification-link-page-content",
                                children: [(0, E.jsx)("div", {
                                    className: "qr-code-wrapper",
                                    children: (0, E.jsx)("img", {
                                        className: "qr-code-img",
                                        src: l,
                                        alt: "qr"
                                    })
                                }), (0, E.jsx)("div", {
                                    className: "footer-text",
                                    children: t("Label.HavingTroubleScanCode")
                                })]
                            }), !h && (0, E.jsx)("a", {
                                href: r,
                                onClick: function() {
                                    iy(rF.verificationLinkClicked, {
                                        origin: o
                                    })
                                },
                                target: "_blank",
                                rel: "noreferrer",
                                children: (0, E.jsx)(rH, {
                                    className: "primary-link",
                                    variant: rb,
                                    children: t("Action.RestartSession")
                                })
                            }), (0, E.jsx)("div", {
                                className: "footer-text",
                                children: t("Label.PleaseDoNotClose")
                            })]
                        })]
                    })
                },
                iE = window.Roblox["core-scripts"].meta.user,
                iA = {
                    AgeVerification: "ageVerification",
                    Enter: "Enter",
                    InvalidEmailCode: 9,
                    InvalidPasswordCode: 8,
                    ActionChangeEmail: "Action.ChangeEmail",
                    ActionSent: "Action.Sent",
                    ActionContinue: "Action.Continue",
                    ActionGenericSkip: "Action.GenericSkip",
                    DescriptionAddEmailTextOver13: "Description.IDVerificationAddEmailText",
                    DescriptionAddEmailTextUnder13: "Description.IDVerificationAddEmailText",
                    HeadingAddEmail: "Heading.AddEmail",
                    LabelEmailInputPlaceholderOver13: "Label.EmailInputPlaceholderOver13",
                    LabelEmailInputPlaceholderUnder13: "Label.EmailInputPlaceholderUnder13",
                    MessageInvalidEmailAddress: "Message.InvalidEmailAddress"
                },
                iw = function(e) {
                    return il.post({
                        retryable: !0,
                        withCredentials: !0,
                        url: "".concat(ip, "/v1/settings/verify/show-overlay")
                    }, {
                        showOverlay: e
                    }).then(function(e) {
                        return e.data
                    })
                },
                ix = function(e, t) {
                    return il.post({
                        withCredentials: !0,
                        url: "".concat(ip, "/v1/settings/user-opt-in")
                    }, {
                        isUserOptIn: e,
                        isOptedInThroughUpsell: t
                    }).then(function(e) {
                        return e.data
                    })
                },
                iC = function(e) {
                    rO.sendEventWithTarget(e.type, e.context, N({}, e.params))
                },
                iN = ic.EnvironmentUrls.websiteUrl,
                iS = iA.ActionGenericSkip,
                iT = iA.ActionChangeEmail,
                ik = iA.ActionContinue,
                iI = iA.DescriptionAddEmailTextOver13,
                iB = iA.DescriptionAddEmailTextUnder13,
                iL = iA.HeadingAddEmail,
                iR = iA.LabelEmailInputPlaceholderOver13,
                iM = iA.LabelEmailInputPlaceholderUnder13,
                iP = {
                    pageName: rZ,
                    isEmailVerified: !1,
                    isEmailSent: !1,
                    isEmailUpdating: !1,
                    origin: "",
                    userEmail: "",
                    userEmailInput: "",
                    userEmailInputPlaceholder: iR,
                    errorMsg: "",
                    titleText: iL,
                    bodyText: iI,
                    primaryButtonText: ik,
                    secondaryButtonText: iT,
                    daysUntilNextVerification: 0,
                    skipCallback: null,
                    pageState: null,
                    closeCallback: null,
                    callbackReady: !1
                },
                iH = (0, L.createContext)(iP),
                iO = function(e, t) {
                    var n = null;
                    switch (t.type) {
                        case rp:
                            return M(N({}, e), {
                                userEmailInput: ""
                            });
                        case rd:
                            return M(N({}, e), {
                                origin: t.origin,
                                skipCallback: t.skipCallback
                            });
                        case rs:
                            return M(N({}, e), {
                                isEmailVerified: t.isEmailVerified,
                                userEmail: t.userEmail
                            });
                        case rc:
                            if (t.pageName === rK) n = {
                                heading: "Heading.ThankYou",
                                icon: "success-icon",
                                bodyText: ["Label.OverageVerification", "Label.VoiceChat"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.OK",
                                    callback: function() {
                                        t.close()
                                    }
                                }],
                                canClose: !1
                            };
                            else if (t.pageName === rz) n = {
                                heading: "Heading.ThankYou",
                                icon: "success-icon",
                                bodyText: ["Label.UnderageVerification", "Label.VoiceChat"],
                                footerText: "Label.ToggleFeatures",
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.Close",
                                    callback: function() {
                                        t.close()
                                    }
                                }],
                                canClose: !1
                            };
                            else if (t.pageName === rQ) {
                                iy(rF.successPage, {
                                    origin: e.origin
                                });
                                var r = ["Label.DateOfBirthUpdated"];
                                t.isSeventeenPlus && r.push("Label.AccessWiderVariety"), n = {
                                    heading: "Heading.VerificationSuccessful",
                                    bodyText: r,
                                    buttonStack: [{
                                        variant: rb,
                                        text: "Action.Close",
                                        callback: function() {
                                            iy(rF.successPageClose, {
                                                origin: e.origin
                                            }), t.close()
                                        }
                                    }],
                                    canClose: !1
                                }
                            } else "EXTERNAL_EMAIL" === t.pageName ? n = {
                                heading: "Heading.VerifyEmail",
                                icon: "shield-icon",
                                bodyText: ["Label.EmailSent"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.Continue",
                                    callback: function() {
                                        t.dispatch({
                                            type: rc,
                                            pageName: rW
                                        }), t.poll()
                                    }
                                }],
                                userEmail: e.userEmail
                            } : "EMAIL_CONTINUE" === t.pageName ? n = {
                                heading: "Heading.VerificationPending",
                                icon: "shield-icon",
                                bodyText: ["Label.EmailSent"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.Continue",
                                    callback: function() {
                                        t.dispatch({
                                            type: rc,
                                            pageName: rW
                                        }), t.poll()
                                    }
                                }],
                                userEmail: e.userEmail
                            } : t.pageName === rW ? n = N({}, t) : t.pageName === rZ ? n = {
                                heading: "Heading.VerificationPending",
                                icon: "failure-icon",
                                bodyText: ["Label.PendingVerification"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.Close",
                                    callback: function() {
                                        t.close()
                                    }
                                }],
                                canClose: !1
                            } : t.pageName === rY ? (iy(rF.failurePage, {
                                origin: e.origin
                            }), n = {
                                heading: "Heading.VerificationFailed",
                                icon: "failure-icon",
                                bodyText: [t.textKey || "Label.FailedVerification"],
                                errorState: !0,
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.Close",
                                    callback: function() {
                                        iy(rF.failurePageClose, {
                                            origin: e.origin
                                        }), t.close()
                                    }
                                }],
                                canClose: !1
                            }) : t.pageName === r_ ? n = {
                                heading: "Heading.VerifyAge",
                                icon: "shield-icon",
                                bodyText: ["Label.VoiceChatUpsell"],
                                buttonStack: [{
                                    text: "Action.SkipVoiceChat",
                                    callback: function() {
                                        t.dispatch({
                                            type: rg
                                        })
                                    }
                                }, {
                                    variant: rb,
                                    text: "Action.Continue",
                                    callback: function() {
                                        t.continue()
                                    }
                                }],
                                userEmail: e.userEmail,
                                displayCheckbox: !0
                            } : t.pageName === rX ? n = {
                                heading: "Heading.Error",
                                icon: "failure-icon",
                                bodyText: ["Label.GenericError"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.OK",
                                    callback: function() {
                                        t.close()
                                    }
                                }],
                                canClose: !1
                            } : t.pageName === rq ? (iy(rF.tempBanPage, {
                                origin: e.origin
                            }), n = {
                                heading: "Heading.Error",
                                icon: "failure-icon",
                                bodyText: ["Label.VerificationDeclined"],
                                buttonStack: [{
                                    variant: rb,
                                    text: "Action.OK",
                                    callback: function() {
                                        iy(rF.tempBanPageClose, {
                                            origin: e.origin
                                        }), t.close()
                                    }
                                }],
                                daysUntilNextVerification: t.daysUntilNextVerification,
                                canClose: !1
                            }) : t.pageName === rJ ? (t.useQRCode && iy(rF.showQRCode, {
                                origin: e.origin
                            }), n = {
                                verificationLink: t.verificationLink,
                                useQRCode: t.useQRCode,
                                origin: e.origin,
                                redirectUrl: t.redirectUrl
                            }) : t.pageName === r$ ? n = {
                                communityStandardsUrl: new URL("/info/community-guidelines", iN).href,
                                voiceFAQUrl: new URL("/info/voice-faq", iN).href,
                                requireExplicitVoiceConsent: t.requireExplicitVoiceConsent,
                                useVoiceUpsellV2Design: t.useVoiceUpsellV2Design,
                                voiceUpsellV1Keys: {
                                    heading: "Heading.LetsChat",
                                    enableVoiceChat: "Label.EnableVoiceChat1",
                                    followCommunityStandards: "Label.FollowCommunityStandards",
                                    implicitConsent: "Label.ImplicitConsentVoiceCollectionWithML",
                                    explicitConsent: "Label.ExplicitConsentVoiceCollectionWithML",
                                    learnMoreAboutVoiceRecording: "Label.LearnMoreAboutVoiceRecording",
                                    buttonStack: [{
                                        explicitDisable: !1,
                                        variant: rE,
                                        text: "Action.SkipVoiceChat",
                                        callback: function() {
                                            iC(rF.joinWithoutVoiceChat), t.close()
                                        }
                                    }, {
                                        explicitDisable: !0,
                                        variant: rb,
                                        text: "Label.EnableVoiceChat",
                                        callback: function() {
                                            ix(!0, !0), t.close()
                                        }
                                    }]
                                },
                                voiceUpsellV2Keys: {
                                    heading: "Heading.V2LetsChat",
                                    enableVoiceChat: "Label.V2EnableVoiceChat1",
                                    followCommunityStandards: "Label.FollowCommunityStandards",
                                    implicitConsent: "Label.V2ClickToConsent",
                                    explicitConsent: "Label.V2ClickToConsent",
                                    learnMoreAboutVoiceRecording: "Label.LearnMoreAboutVoiceRecording",
                                    buttonStack: [{
                                        explicitDisable: !0,
                                        variant: rb,
                                        text: "Label.V2EnableVoiceChat",
                                        callback: function() {
                                            iC(rF.enableVoiceChatUpsell), ix(!0, !0), t.close()
                                        }
                                    }, {
                                        explicitDisable: !1,
                                        variant: rE,
                                        text: "Label.V2JoinWithout",
                                        callback: function() {
                                            iC(rF.joinWithoutVoiceChat), t.close()
                                        }
                                    }]
                                }
                            } : t.pageName === r0 && (n = {
                                title: "Title.CameraUpsell",
                                animateYourAvatar: "Description.CameraUpsell",
                                communityStandards: "Description.CommunityStandardsUpsell",
                                cameraPrivacy: "Description.CameraPrivacy",
                                implicitConsent: "Description.DefaultConsentCameraUpsell",
                                explicitConsent: "Description.ExplicitConsentCameraUpsell",
                                learnMore: "Label.CameraLearnMoreUpsell",
                                facialPrivacyUrl: new URL("/info/facial-animation-privacy", iN).href,
                                requireExplicitCameraConsent: t.requireExplicitCameraConsent,
                                useCameraU13Design: t.useCameraU13Design,
                                buttons: [{
                                    text: "Label.EnableCameraUpsell",
                                    explicitDisable: !0,
                                    callback: function() {
                                        il.post({
                                            withCredentials: !0,
                                            url: "".concat(ip, "/v1/settings/user-opt-in/avatarvideo")
                                        }, {
                                            isUserOptIn: !0,
                                            isOptedInThroughUpsell: !0
                                        }).then(function(e) {
                                            return e.data
                                        }), iC(rF.enableAvatarVideo), t.close()
                                    }
                                }, {
                                    text: "Label.JoinWithoutCameraUpsell",
                                    explicitDisable: !1,
                                    callback: function() {
                                        iC(rF.joinWithoutAvatarVideo), t.close()
                                    }
                                }]
                            });
                            return M(N({}, e), {
                                pageName: t.pageName,
                                pageState: n
                            });
                        case rh:
                            return M(N({}, e), {
                                errorMsg: t.errorMsg
                            });
                        case rf:
                            return M(N({}, e), {
                                isEmailUpdating: t.isEmailUpdating
                            });
                        case ru:
                            if (e.pageName === rG) return M(N({}, e), {
                                userEmailInput: t.value,
                                errorMsg: ""
                            });
                            return e;
                        case rl:
                            if (e.pageName === rG) {
                                var i = (0, iE.isAuthenticated)() && !(0, iE.isUnder13)(),
                                    a = "";
                                return e.skipCallback && (a = iS), M(N({}, e), {
                                    titleText: iL,
                                    bodyText: i ? iI : iB,
                                    primaryButtonText: ik,
                                    secondaryButtonText: a,
                                    errorMsg: "",
                                    userEmailInputPlaceholder: i ? iR : iM
                                })
                            }
                            return e;
                        case rm:
                            return M(N({}, e), {
                                closeCallback: t.callback,
                                callbackReady: !0
                            });
                        case rv:
                            return M(N({}, e), {
                                callbackReady: !0
                            });
                        case rg:
                            if (e.callbackReady) {
                                var o, s, l = e.pageName === rQ || e.pageName === rK,
                                    c = l || e.pageName === rz;
                                (s = null == r9 || null == (o = r9.Roblox) ? void 0 : o.Hybrid) && s.Navigation && s.Navigation.navigateToFeature({
                                    feature: "close-veratad-modal-event",
                                    overage: l,
                                    verified: c
                                }), e.closeCallback && e.closeCallback(l, c)
                            }
                            return N({}, iP);
                        default:
                            return e
                    }
                },
                iU = function(e) {
                    var t = e.children,
                        n = B((0, L.useReducer)(iO, iP), 2),
                        r = n[0],
                        i = n[1];
                    return (0, E.jsx)(iH.Provider, {
                        value: {
                            idVerificationState: r,
                            dispatch: i
                        },
                        children: t
                    })
                };

            function ij() {
                return (0, L.useContext)(iH)
            }
            var iD = "__FN_nvfToKPAOuiV__",
                iV = "__FN_END_nvfToKPAOuiV__",
                iF = new RegExp("".concat(iD, "(\\d+)\\|")),
                i_ = new RegExp("".concat(iV, "(\\d+)\\|")),
                iG = function(e, t, n) {
                    var r = N({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            a = "".concat(iD).concat(n, "|"),
                            o = "".concat(iV).concat(n, "|");
                        r[e.opening] = a, r[e.closing] = o, i[n] = {
                            start: a,
                            end: o,
                            render: e.render
                        }
                    });
                    var a = function(e) {
                            var t = [],
                                n = iF.exec(e),
                                r = i_.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var o = null == n[1] ? void 0 : i[n[1]];
                            if (null == o) return null;
                            var s = e.indexOf(o.end);
                            if (s < n.index + n[0].length) return null;
                            var l = a(e.slice(n.index + n[0].length, s));
                            if (null == l) return null;
                            t.push(o.render(l));
                            var c = e.slice(s + o.end.length);
                            if (c.length > 0) {
                                var u = a(c);
                                if (null == u) return null;
                                t.push.apply(t, K(u))
                            }
                            return t
                        },
                        o = a(e(r));
                    return null == o ? null : o.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, E.jsx)(L.Fragment, {
                            children: e
                        }, t)
                    })
                };

            function iK(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function iz() {
                return null != y || (y = "".concat(iu().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), y
            }
            var iQ = function() {},
                iY = function(e, t) {
                    return e << 3 | t
                },
                iZ = iY(1, 2),
                iW = iY(2, 2),
                iX = iY(5, 2),
                iq = iY(6, 2),
                iJ = iY(8, 2),
                i$ = iY(1, 2),
                i0 = iY(2, 1),
                i1 = iY(3, 0),
                i2 = iY(5, 2);
            iY(1, 2), iY(2, 1), iY(3, 0), iY(4, 2), iY(5, 2), iY(6, 0), iY(8, 2);
            var i3 = iY(4, 0),
                i5 = iY(6, 2),
                i4 = iY(7, 2);
            iY(1, 0), iY(2, 2);
            var i8 = iY(1, 2),
                i6 = iY(2, 2),
                i7 = iY(1, 2);
            iY(1, 2), iY(2, 2), iY(1, 2);
            var i9 = new TextEncoder,
                ae = function() {
                    function e() {
                        D(this, e), C(this, "buf", [])
                    }
                    return Y(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, O._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = i9.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var a, o = t[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                    var s = a.value;
                                    this.buf.push(s)
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
                                } finally {
                                    if (r) throw i
                                }
                            }
                        }
                    }, {
                        key: "writeBytes",
                        value: function(e) {
                            this.writeVarint(e.length);
                            var t = !0,
                                n = !1,
                                r = void 0;
                            try {
                                for (var i, a = e[Symbol.iterator](); !(t = (i = a.next()).done); t = !0) {
                                    var o = i.value;
                                    this.buf.push(o)
                                }
                            } catch (e) {
                                n = !0, r = e
                            } finally {
                                try {
                                    t || null == a.return || a.return()
                                } finally {
                                    if (n) throw r
                                }
                            }
                        }
                    }, {
                        key: "writeDouble",
                        value: function(e) {
                            var t = new DataView(new ArrayBuffer(8));
                            t.setFloat64(0, e, !0);
                            for (var n = 0; n < 8; n += 1) this.buf.push(t.getUint8(n))
                        }
                    }, {
                        key: "toBytes",
                        value: function() {
                            return new Uint8Array(this.buf)
                        }
                    }]), e
                }();

            function at(e, t, n) {
                var r = new ae;
                return r.writeVarint(iY(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function an(e) {
                var t = new ae;
                if (t.writeVarint(i$), t.writeString(e.name), t.writeVarint(i0), t.writeDouble(e.value), t.writeVarint(i1), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new ae,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var a, o = Object.entries(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) ! function() {
                                var e = B(a.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = at(n, iY(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(iX), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var o = at(n, iY(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(iq), t.writeBytes(o)
                                } else if ((void 0 === r ? "undefined" : (0, O._)(r)) === "bigint") {
                                    var s = at(n, iY(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(iW), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var l = at(n, iY(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(iZ), t.writeBytes(l)
                                        } else if (Number.isInteger(r)) {
                                    var c = at(n, iY(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(iW), t.writeBytes(c)
                                } else {
                                    var u = at(n, iY(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(iJ), t.writeBytes(u)
                                } else {
                                    var h = at(n, iY(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(iX), t.writeBytes(h)
                                }
                            }()
                        } catch (e) {
                            r = !0, i = e
                        } finally {
                            try {
                                n || null == o.return || o.return()
                            } finally {
                                if (r) throw i
                            }
                        }
                        return t.toBytes()
                    }(e.attributes);
                    t.writeVarint(i2), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function ar(e, t, n) {
                var r = new ae;
                r.writeVarint(i3), r.writeVarint(n);
                var i = !0,
                    a = !1,
                    o = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var c = s.value;
                        r.writeVarint(i5), r.writeBytes(c)
                    }
                } catch (e) {
                    a = !0, o = e
                } finally {
                    try {
                        i || null == l.return || l.return()
                    } finally {
                        if (a) throw o
                    }
                }
                var u = !0,
                    h = !1,
                    f = void 0;
                try {
                    for (var d, p = t[Symbol.iterator](); !(u = (d = p.next()).done); u = !0) {
                        var m = d.value;
                        r.writeVarint(i4), r.writeBytes(m)
                    }
                } catch (e) {
                    h = !0, f = e
                } finally {
                    try {
                        u || null == p.return || p.return()
                    } finally {
                        if (h) throw f
                    }
                }
                return r.toBytes()
            }

            function ai(e) {
                var t = new ae;
                t.writeVarint(i8), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(i6), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new ae;
                return r.writeVarint(i7), r.writeBytes(n), r.toBytes()
            }
            var aa = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function ao(e) {
                return aa.test(e)
            }
            var as = [],
                al = !1,
                ac = !1;

            function au(e, t, n) {
                try {
                    ! function(e, t) {
                        var n, r, i = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            a = BigInt(Date.now());
                        !0 === t || ac || "u" > typeof document && "hidden" === document.visibilityState ? (n = ai(ar(i.map(an), [], a)).buffer, fetch("".concat(iz()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(iQ)) : (r = ai(ar(i.map(an), [], a)), tl(function() {
                            var e, t, n, i, a, o, s, l, c, u, h, f, d;
                            return tc(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(iQ), t.close().catch(iQ), n = [], [4, (i = e.readable.getReader()).read()];
                                    case 1:
                                        a = p.sent(), p.label = 2;
                                    case 2:
                                        if (a.done) return [3, 4];
                                        return n.push(a.value), [4, i.read()];
                                    case 3:
                                        return a = p.sent(), [3, 2];
                                    case 4:
                                        o = new Uint8Array(n.reduce(function(e, t) {
                                            return e + t.length
                                        }, 0)), s = 0, l = !0, c = !1, u = void 0;
                                        try {
                                            for (h = n[Symbol.iterator](); !(l = (f = h.next()).done); l = !0) d = f.value, o.set(d, s), s += d.length
                                        } catch (e) {
                                            c = !0, u = e
                                        } finally {
                                            try {
                                                l || null == h.return || h.return()
                                            } finally {
                                                if (c) throw u
                                            }
                                        }
                                        return [2, {
                                            body: o.buffer,
                                            compressed: !0
                                        }]
                                }
                            })
                        })()).then(function(e) {
                            var t = e.body,
                                n = e.compressed,
                                r = {
                                    "Content-Type": "application/x-protobuf"
                                };
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(iz()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(iQ)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function ah() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = as[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var a = r.value,
                            o = a.items,
                            s = a.onFlushError,
                            l = o.splice(0);
                        0 !== l.length && au(l, s, !0)
                    }
                } catch (e) {
                    t = !0, n = e
                } finally {
                    try {
                        e || null == i.return || i.return()
                    } finally {
                        if (t) throw n
                    }
                }
            }
            var af = "WwwCommon",
                ad = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = j(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return iK("captureException", function() {
                                null == n || n(i, {
                                    error_counter: o
                                })
                            }), M(N({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = B(n, 2),
                                a = i[0],
                                o = i[1];
                            iK("publish", function() {
                                t(a, o)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = B(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                c = i(o, M(N({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            iK("publish", function() {
                                t(o, c)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = B(n, 3),
                                o = a[0],
                                s = a[1],
                                l = a[2],
                                c = i(o, M(N({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            iK("publish", function() {
                                t(o, c)
                            })
                        }
                    }
                }({
                    publish: function(e) {
                        var t, n = Math.max(1, 10),
                            r = 250;

                        function i(e, t) {
                            console.error(e, t)
                        }
                        if (!ao(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                                name: e
                            }),
                            function() {};
                        if ("function" != typeof BigInt) return function() {};

                        function a(t) {
                            i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                                name: e
                            })
                        }
                        var o = [];
                        return as.push({
                                items: o,
                                onFlushError: a
                            }), al || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                                "hidden" === document.visibilityState && ah()
                            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                                ac = !0, ah()
                            }), al = !0),
                            function(s, l, c) {
                                var u = "".concat(e, "_").concat(s);
                                if (! function(e, t) {
                                        if (!ao(e)) return !1;
                                        if (t) {
                                            var n = !0,
                                                r = !1,
                                                i = void 0;
                                            try {
                                                for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                                    var s = a.value;
                                                    if (!ao(s)) return !1
                                                }
                                            } catch (e) {
                                                r = !0, i = e
                                            } finally {
                                                try {
                                                    n || null == o.return || o.return()
                                                } finally {
                                                    if (r) throw i
                                                }
                                            }
                                        }
                                        return !0
                                    }(u, l)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                    name: s,
                                    attributes: l
                                });
                                var h = null != c ? c : 1;
                                if (!Number.isFinite(h)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                    name: s,
                                    attributes: l
                                });
                                var f = l && Object.keys(l).length > 0 ? l : void 0;
                                o.push({
                                    name: u,
                                    attributes: f,
                                    value: h,
                                    timestampMs: BigInt(Date.now())
                                }), o.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), au(o.splice(0, n), a)) : void 0 === t && (t = setTimeout(function() {
                                    for (t = void 0; o.length > 0;) au(o.splice(0, n), a)
                                }, r))
                            }
                    }(af)
                });
            ad.trackCounter;
            var ap = ad.trackError;
            ad.trackCriticalError;
            var am = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                av = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                ag = function(e, t, n) {
                    var r;
                    "u" > typeof window && ap(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = am()) ? r : "unknown"
                    })
                },
                ay = function(e) {
                    var t, n, r, i, a, o, s, l, c, u, h, f, d, p = (t = te(e), n = {
                        "!": eY().messages
                    }, r = t ? "!.".concat(t) : "!", a = (i = eY()).cache, o = i.formats, s = i.formatters, l = i.getMessageFallback, c = i.locale, u = i.onError, h = i.timeZone, f = n["!"], d = "!" === r ? void 0 : r.slice(2), h || eZ || !eW || (eZ = !0, u(new et(en.ENVIRONMENT_FALLBACK, void 0))), (0, L.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? eK(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new et(en.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: a,
                                formatters: s,
                                getMessageFallback: l,
                                messages: f,
                                namespace: d,
                                onError: u,
                                formats: o,
                                locale: c,
                                timeZone: h
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    a = void 0 === i ? e_ : i,
                                    o = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    c = e.onError,
                                    u = e.timeZone,
                                    h = j(s, et);

                                function f(e, t, n, r) {
                                    var i = new et(t, n);
                                    return c(i), null != r ? r : a({
                                        error: i,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function d(e, i, d, p) {
                                    var m, v, g;
                                    if (h) {
                                        if (!p) return c(s), a({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        m = p
                                    } else try {
                                        m = eK(o, s, e, l)
                                    } catch (t) {
                                        if (!p) return f(e, en.MISSING_MESSAGE, t.message, p);
                                        m = p
                                    }
                                    try {
                                        var y, b = eF(l, e);
                                        return eV(b, m, i ? (y = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, L.isValidElement)(i) ? (0, L.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, y[e] = t
                                        }), y) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: d,
                                            locale: o,
                                            timeZone: u
                                        })
                                    } catch (t) {
                                        return j(t, et) ? (v = t.code, g = t.originalMessage) : (v = en.FORMATTING_ERROR, g = t.message), f(e, v, g, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = d(e, t, n, r);
                                    return "string" != typeof i ? f(e, en.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = d, p.markup = function(e, t, n, r) {
                                    return d(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (h) return c(s), a({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return eK(o, s, e, l)
                                    } catch (t) {
                                        return f(e, en.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (h) return !1;
                                    try {
                                        return eK(o, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(M(N({}, e), {
                                messagesOrError: t
                            }))
                    }, [a, s, l, f, d, u, o, c, h]));
                    return (0, L.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = te(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (ag("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(te(e), t)
                            },
                            has: function(e) {
                                return av(e) && p.has(te(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!av(t)) return ag("TranslationKeyNotFound", e, String(t)), r;
                                var i = te(t),
                                    a = p.has(i);
                                return a || ag("TranslationKeyNotFound", e, i), a ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!av(t)) return ag("TranslationKeyNotFound", e, String(t)), null;
                                var i = te(t);
                                if (!p.has(i)) return ag("TranslationKeyNotFound", e, i), null;
                                var a = iG(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == a && ag("TranslationMalformed", e, i), a
                            }
                        })
                    }, [p, e])
                },
                ab = function(e) {
                    return function(t, n, r) {
                        var i = e.find(function(e) {
                            return e.has(t)
                        });
                        return i ? i.dynamic(t, n && Object.fromEntries(Object.entries(n).filter(function(e) {
                            return "string" == typeof e[1] || "number" == typeof e[1] || j(e[1], Date)
                        }))) : null != r ? r : ""
                    }
                },
                aE = function() {
                    var e = ay("CommonUI.Controls"),
                        t = ay("Verification.Identity");
                    return (0, L.useMemo)(function() {
                        return ab([t, e])
                    }, [t, e])
                },
                aA = function() {
                    var e = ay("Feature.VerificationUpsell");
                    return (0, L.useMemo)(function() {
                        return ab([e])
                    }, [e])
                },
                aw = function(e) {
                    var t = e.onHide,
                        n = e.onPrimaryAction,
                        r = e.onSecondaryAction,
                        i = e.onInputChange,
                        a = e.onInputFocus,
                        o = e.onKeyDown,
                        s = aA(),
                        l = ij().idVerificationState,
                        c = l.pageName,
                        u = l.titleText,
                        h = l.bodyText,
                        f = l.primaryButtonText,
                        d = l.secondaryButtonText,
                        p = l.userEmailInput,
                        m = l.userEmailInputPlaceholder,
                        v = l.userEmail,
                        g = l.errorMsg,
                        y = l.isEmailUpdating;
                    return (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsxs)("div", {
                                className: "email-upsell-title-container",
                                children: [(0, E.jsx)("button", {
                                    type: "button",
                                    className: "email-upsell-title-button",
                                    onClick: t,
                                    children: (0, E.jsx)(tp, {
                                        name: "icon-regular-x",
                                        size: "Large",
                                        className: "idv-close-icon"
                                    })
                                }), (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: s(u)
                                })]
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body",
                            children: [(0, E.jsx)("div", {
                                className: "email-upsell-image"
                            }), (0, E.jsx)("p", {
                                className: "email-upsell-text-body",
                                children: s(h, {
                                    emailAddress: v
                                })
                            }), c === rG && (0, E.jsx)("input", {
                                type: "email",
                                autoFocus: !0,
                                className: "".concat(g ? "input-field-error" : "", " form-control input-field email-upsell-modal-input"),
                                placeholder: s(m),
                                value: p,
                                onFocus: function() {
                                    return a()
                                },
                                onChange: function(e) {
                                    return i(e.target.value)
                                },
                                onKeyDown: function(e) {
                                    return o(e.key)
                                }
                            }), g && (0, E.jsx)("p", {
                                className: "text-error modal-error-message",
                                children: s(g)
                            })]
                        }), (0, E.jsx)(ra, {
                            className: "modal-footer",
                            children: (0, E.jsxs)("div", {
                                className: "email-upsell-footer-container",
                                children: [c === rG && (0, E.jsx)(rH, {
                                    className: "modal-button email-upsell-btn",
                                    variant: "cta",
                                    isDisabled: y,
                                    onClick: n,
                                    children: s(f)
                                }), d && (0, E.jsx)("button", {
                                    type: "button",
                                    className: "change-email-button",
                                    onClick: r,
                                    children: s(d)
                                })]
                            })
                        })]
                    })
                },
                ax = function(e) {
                    return "string" == typeof e ? e : e.src
                },
                aC = "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJAAAACQCAYAAADnRuK4AAAACXBIWXMAACE4AAAhOAFFljFgAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAA86SURBVHgB7Z3dUhzHFcdPz8wS5A8JruLKTVZ+AbO+iI0s5MUSsl25CLgq1wJfpXID8gNEix/Awi9g4ScQvrMlJNZGkZRUEqGq3GtT5ZtUqgz6MoKd6c45s4DQemF6pntmetH5VUnLR8MsM/855/Q53WcAGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhmH5CgCOs1+tDEIQjHkBdCPFbBWIEhBoSCqp7gxRsKCFaAtQGfv++FKoJXntt+Nu7LSiQ9fq7VahU6h6+RyEUvlcYERKG8GwO7b1VAS38bwO/31JS3ZcATQiDteFmcwOOEKUKiEQTVMILKIZJ/LQO2Wnh7/hG+tsLeYlp/dzpeuB570tQ0y+IOj1NT4jF9rb3zVEQUykCioUzIGfxzpzbf9daohkpNT+8fKsJFiDh+EJcAjOB/xK0pvi3L0V+e75oC2qTwgX0+PyZSzkJp5smXpyZrBcnN+H0ZrFfhVSYgNYnTo0EEFxRoEagSIRYiLa9eV13QdbRH5CXQKHIi6WFrq3x2rUfvoY+ohABPZ44M4vCWYDyaOEdPp50h69/VK/6UbSCH1ahLFDwx6/9cBH6hFwFFN/Nv4oug4RpKJ+NSMDM8LXVpV7ffHR+bBLf55UCXGsiOCFYwwnBVD+4tNwE1JlhyZXCXVYSQkwf73ITT86fuSCVWgS30LKaZZOLgJxwBYexT0SOimcX50VkXUDGlkepJibmvpdKrEGEScLm85MXJ/CCoOoJeAtzMXU09Zh0zOZyIohq9OqDfw8yoHAajsdewr9zTYL8Htpy44X3ipMGUN5QJzEK7+OprkMGYnfW9sZdzRlZF9Cj82cup53B0MXA/7+UYbCQ9kStT4xNe0rNYvY6rWBbO69VSAMKPAKYT5tVJqvsheE0Wr8LIr1lXjx+fXUGHMSqgDLOthajtn/R9A6LhQRwSeTkNtEqttDVzZgmKMlCe0E4Jzo5Jv3je3DxxHerZc5ke2JNQGnjHrI60jt4VpTpPdDF8cOG8MQsWESRdWwHDZtuJLZIeL5SCH4Db7STrrkyDyzhhVEDdMVDd3PQrtkUD0En98SNW3MKSxlgCfpdJ67fmrN94Ya/bbZk269RjKP5I0N+BVMijmHFAu1Ynwc6Y4sKCh+eO91I6ya6UUpePLH819zdxqOJMbLcdZ2xWOcbt1Xns4EVC7RjfRKJLU9BM4oTy7caJpYotjwFiIdA1zSlngf1h+Jbds+mGFsgXesTxzzktgrOaaS5u/dQsHR8eXUKCiQ+j2F0TycTjoIbdiUWMrZA8dRUC1lKtTnN3U3Q2ChoF16LopiIgnWdsTSLA0cwFxDAH5LG0EUpyh10Q3eqhEjbmtDYsjK/sdvVEDvGdu+DIxgJiMyu0kjg4R/cgBIZvn57LcKAOGkcxT00FspESR0rVI+XADuAkYAw9qlrDNs47sAal2G0gBiHHfY+FskCQMnIsLIYr1ZMwK9sT4IDGAlIyeR6lxTwPTiCDP25Xi5CdYqW1nJHJsTBsYBEK6jAc2KVg5GAMOP7VtIYD8RVcIS9eKjrDpeOVbwx//RN4hghquAAZgJSKnnKKeV/wCHieAhnhLufU7LQteUS8XalBDwFiTdvEQRgAGaVq4mDsGoNjkHx0MOzp6t0+5Q1OzwUf2ADoihpVP8H0TpJL1fXscgoaFCBFByEckIaw5wQkJEF6meO2g7RsrBWjWdeTkxdWCtpSLwMlUkFJWg1hh2NWlgiFc8JX91XhGE1aQhOYFrgAGYCkskJLx/ArW09fYCvROJNJ5TsfwuEGdyHyWPcyJj2E1iVryeOEXAfHMDQhclECyRAOJHw6id0MvyYAW2BAxgJSOqt53WmctwP7JyretI4qb+WOlfMLBBlmfuoctwP+L7WCgdwZV20kYB0K8d4Wi4AowXGNsk3m0qulRWF8TRep3KMjLAbS4byP0JA4s2GQbbOOS8EYwHJoLKkMWzIpXW8rqK5QE+rWl8UxgLaKfw1k8YJIdiNJZO4j40Wv5W+7HYfVjLRSimdVYdVaqUCTE8eTYxNg8bO3rLXl3djRUDUVUNnNiaVagBzEFq7aCNv25klwoQVAdFsDE2rTmBXffjhGMdCXehaH2TRtdWT9rpzdNrirmgMdbLLRBrUvfrQkyfBiO+rSXQpmDUWVfxq9fkIKnSqFrr2+wr85qunrh040Yj7SFYianJVPfCAg5jPfwOD7N9XlsSvqU528PGiSCy9PrbchIKw2h9Iextxn3Ui3WXzzkdVpdpoQcWFNJ3ROt3MFIqoMn9s9NvW/u/FfbMPcu1DAvxRH0TNAzGY5lKRoGSz1/FsY1VAKayQc10mDoMsztZWgBcaLLhf6sfYubAH9hVAsfjjPngoHpvHgxyw3+JOv5lBC11ZzXVX9nj1XD0IxJUXXYYpohWGakZ9voW/90XXJaoonqkKiGGbl6ZzvDxcm/UFZZHv6/byq8Yd4R3m2d2zs0EAK3bFQ6gq/V60MtX9XyWLE3w6YFk8z4+3eeec9fNtXUBxlwndvjxKzZHbAwfZ+ts5dFki1y0/3ngQu6q9jz/OfY9Dw7aI8ukTTb0KcWah2f9vI/KL7xt0GE9vn5/0hCxsR628F4FXsxHvaB5PeVOHzQzTkF+n+hQBtUu9kGmmhY44B7flDnjRMW8X1GwE1rktqqcZlpJ6DZMEqBFX4iGp2o2jLB5CxZsSwytggVx3ZdDuT+3uYBgPUU4ESuTJrYlpL0XRt9MgHSjeGx8cDIePjS4LeqXPMQ78kpJ7YBHLx6vTDBMMyc2F7ZLGlcX0eBhKUWCAqd1PkS7YsWNRQ9QOd7v4OxugWedKYB7FsmD5eE0U4TgYkLuAiPVz7835wtPucVxGkrET+4QP9EbLmWOjNxdBk807H0yjsTdwGfkdjyxYkigPo5CtzdQNgzqf6o5Hi3U1flhJgSilt25bSphPczEJGi+EzFS6yft4m5vBNBhQ2N74KPRnUnRLHfLBXylSRJ6n07hStV59b7kBGRh89+aCPLzF3i+Phm7S5HigtdBPGW27KkxAcXcw3x/XWTe0Q6EiklJUk8b4HjTAgO2tcA4DYc3VhKpFMRYYoLde3auDAYV256AsdQQqTQPvwkSE1fXEY1QGIqPF7MPjTazKh1Mq4SbqfD8aN4lNCHRjiWEDplCMNjsU3t6FguMIIM2zrzoicqDkYXpBiWOjcUPxQ//+wFdzNA4sHCtpjDJsVFVKf6Dh66uLKZ9jMUSpgEdHZE31q6dukGXo+fdT0Dzwzo3S2yLrUlqDqUwPQ1FqMa9ko9KIzTbvaPXt0QLzLw34ZZDbzBo090Ln/QrDPkOldijLIiJavZeHiIQQiSfSE4HVRhHPnoVTz7PH9Bqmce0aBCeTRuDMsAUGlN7iLquIHp0fu2pztysGnImzo0gqo6xtNxRUR1HnOR70aiPu2UXd/lDgeUp8jgli1IbZiR6J2dwZTNJi9PWP7LTQU0po9Nux/5CT104316IorNErWOTnQQk671c/rdAbZ5psZnxAXNWPKivr58dsdP9oJg2gqb6NAmQ3tsWj/v1HqIQwopOawKC9CQY41aU1s4gUXDWNizAeWdMJpCsVcOqJgT15tinaoUx8nxRAm66Tdq7NL4lI59FM3ezFRRldGsUjOpsjUWST23+fKLROlwbaIfSsHVZ1lqVgPsp4VaKTfaKp+BpJmEpR9uhAcRG5tIyZa0/Aos64KFLOPT15j3/+Q0jV1rHGCkVmLKBClnNkJcOz1fegJgSvX/shrTvE3MnZB52dn4djc12xLSj2efpwY8b31Fcaox8cG73xJhjidKf6+NnqWIBNUcXfI3ZpE2MP0rq0zsq+ZHwhr3TWELlB7LoePz6JBd+/6AzHcalvrl44/6iDWERtv6a7vroLmqXdS9PQIVoIT6h1lTjO5rpiK9y+jXmf9hd667lVy1a5xGkX1s3Dc6cb6JqyzrYW6amEB20f2tlmTIKoeyNYvv1Ee49WA8sSVu7mrKh7k7C9/aSBU3Kt2Add3MxLKSCCqvIY/F3JEhcBbWdB033iu9WF/V98PHFmNm5wsK9hgj9TAe+knoHGCzJdVgFU3f0YtmB7DhOhmoG9ndhnl74TENEJruVV2g4E2aBnpI5DGFT9jkWrdw8QbwgI/jwAuvi+qA387rrVhGASFDT//HCj5nnqX7o/gm73TZslk74U0C6GLi0Rb5S2G+vtGKWknOeL8aJEtDPjqnlC3dRtNUNLRWxW+4m+FhCxfnZs0vPgckaXlkgaV1aUiLKIB9/bvcHR5bfBMn3/wLnhG6tL8VQ/5YJ1XeTVEHRmZQTNzGSkVvLMVGcRD8U9CsJPIAf63gLtJ95/Bt4lEGbLNLsRvxEbwZ8GtH8nWaJIeTO2E40knvbTn6bDSFxO0SFNRTJ8+7X3mrlYxb63QPuJSyCBXwMwqzC/gFLN8L/btTT7usgSUXcPm61U4tnWk5/mIokz0BTiQcv8WV7iIY6UBdqPqTXqVObl/P7HgmfcpmycJ6LFYVte9EXaFnt5BM3dHFkBEfF0P4waOs+feAEFS1HQvtgr6ZhRRE2AYCZtO5W4PHH37kmcelNtq57mZ4sQD3GkBbTL+sTYNPrqS0kzNaq5SaVmkvblZxMRdU71x3VFpB5Mw5MffxwPAvEVpGw3U5R4iJdCQETcNS0I53rljTruSn1JHfd1m1wZdN1IdGnps8vPKVI8xEsjoF123Rp+GC84x2z2WhSEM1la7BmIqNnLpZm4LKJo8RAvnYBsk11E5NIEWqNrcf5qx+rMSikaIn3gH8+2Xjm1vAAFwwKywNPbZycFpJpe70MthqH4OgigZ00u8acVrPu++vRX79woZXEbC8gSnV2g/orOakZ7qAcA0Qc2i6NpOVKJxDLpXMRo3HSfVQpWBgejt8sUD8EWKAcs9kXsCQY8C6+cuuHEw2pYQDnR6VNIKQNRBUtQvINx1ieYBmiCI7CAcqQTFwXxMlkwB+Or8NOyXVY3LKACMHFpZHXw5fMypug6sIAKQKk6JggBE4T+zZQuzUmrsx8WUIF0koVbVKKYPUxIrlud/bCACmbHGlWl8hu996+rKzg9/8xGP8YiYAGVRLy68Of/1aIo+AI6QXYT/827NMNiGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhGIZhjh7/Bz0AaFoqKxS1AAAAAElFTkSuQmCC",
                aN = function(e, t, n, r, i) {
                    var a = B((0, L.useState)(!i), 2),
                        o = a[0],
                        s = a[1];
                    return [(0, E.jsx)("div", {
                        className: "checkbox checkbox-container",
                        children: i ? (0, E.jsxs)(R().Fragment, {
                            children: [(0, E.jsx)("input", {
                                type: "checkbox",
                                checked: o,
                                onClick: function() {
                                    s(!o), iw(o)
                                },
                                id: "isShowOverlayChecked"
                            }), (0, E.jsx)("label", {
                                htmlFor: "isShowOverlayChecked",
                                className: "voice-modal-checkbox-label",
                                children: e(r, {
                                    linkStart: "",
                                    linkEnd: ""
                                })
                            })]
                        }) : (0, E.jsx)("span", {
                            children: e(n, {
                                linkStart: "",
                                linkEnd: ""
                            })
                        })
                    }), t.map(function(t) {
                        var n = t.variant === rb;
                        return (0, E.jsx)("span", {
                            children: (0, E.jsx)(rH, {
                                className: rw()("button-stack-button", {
                                    "primary-link": n,
                                    "secondary-link": !n
                                }),
                                variant: t.variant,
                                isDisabled: i && t.explicitDisable && !o,
                                onClick: t.callback,
                                children: e(t.text)
                            })
                        }, t.text)
                    })]
                },
                aS = function(e) {
                    var t = e.translate,
                        n = e.communityStandardsUrl,
                        r = e.voiceFAQUrl,
                        i = e.requireExplicitVoiceConsent,
                        a = e.heading,
                        o = e.enableVoiceChat,
                        s = e.followCommunityStandards,
                        l = e.implicitConsent,
                        c = e.explicitConsent,
                        u = e.learnMoreAboutVoiceRecording,
                        h = e.buttonStack,
                        f = e.useVoiceUpsellV2Design,
                        d = B(aN(t, h, l, c, i), 2),
                        p = d[0],
                        m = d[1];
                    return (0, L.useEffect)(function() {
                        iC(rF.showEnableVoiceChatModal), il.post({
                            withCredentials: !0,
                            url: "".concat(ip, "/v1/settings/record-user-seen-upsell-modal")
                        }, {}).then(function(e) {
                            return e.data
                        })
                    }, []), (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsx)("div", {
                                className: "email-upsell-title-container",
                                children: (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: t(a)
                                })
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body",
                            children: [(0, E.jsxs)("div", {
                                children: [(0, E.jsxs)("div", {
                                    className: "legal-enable-page-row",
                                    children: [(0, E.jsx)("img", {
                                        width: 60,
                                        height: 60,
                                        src: ax("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAJAAAACQCAYAAADnRuK4AAAACXBIWXMAACE4AAAhOAFFljFgAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAfQSURBVHgB7d1NU1NXGAfw51xbQdtRP0LYuFW6bp0w06o4XdC9MyUVBcaF2C8A9AMUWahhBBJn3Oui4/sMsbqWfgPyERDQEiT39Dw32Fq4Se7lnPtyTv6/GcYxYEbNP+c57yECAAAAAAAAAAAAAAAAAAAAAMjAw6lT9GxsjsAoj3rB86tn6djmKkmaIjDK/QA9v3qDfLlKJAoExn1BruKSdWzroQpPkSAxbgboyViRxGYlN60Oh7l/Y0Q1+AXyvDXyvVc0XK6TA9wrYc/GpknQSm7C8+zaz3R8c42EV1F/r2mSfpXEx5XgcQcIcsWTiQKJXdXqULHjz11cTO/fzJ33oP/VhqQhGl6skcXcaIEeXxsh7yO/UEXKE192njbgFslydveBuG9xfIvLwhTJXDamxY7fFXSWLGdvgIKSpUZZ0uIXQdIpspydJYzndloly/p3sO3saoE+lSxfTrnU/7eZPQEKRjSbqmSJAkFu2FHCsByRW/lugbAckXvmAxQsIwg1y+oX9VuMLYJ8Mxeg/80ES3Kik+vwGpYpZvpA3MHNeiZYyHUyyfE1LFP0A8Qtj/RX1Ogow0kxWSe/OUim8BuCA3Pg3yQKweNcpiGgHyB+V2YZHl/O098qPMPVOpnSA2tYpuj1gR5fGclsaM0lq0klurT0iMwrdvyuA2tYpugFSNAIZaOmSpYKj8FWJw4H1rBM0QyQOENp45J1aQmb43NCdxifYlOuOspScMmqEeRG8jPRae4AhNT1xrkwSAwCBFoQINCCAIEWBAi0IECgBQECLQgQaEGAQAsCBFoQINCCAIEWBAi0IECgBQECLQgQaEGAQEvyOxKfjkkyYm9Lq+V3CrpGswVSL2pqRCG4fZVvYYXc0AuQFK8obZJm6OmVteBELGROtw9UpUyIQqLn1AWZPWfvML0AtfojNcqEaJ1TT+ITeCT91eUnagQB/VGY3C1l+o7lT+AxXdIkzXb8viduEgT0A8SXGggxlG2zLwrk7a6SKdyySr90YJDA5/F5JHj+XrcWqmeYmQfi/1B/dzDdUdk+ps+rDy9XSTaHgiBxi8S/fmgO0PC9KsG/zJ8a5Rs7+NKF1rn5/N1ikeZJ2ShzYJaf3DU/kdi6bsXMlStPRgtER2Zady5CHuV7KYP7V8NLo107tZAZO9bChhdn1GhvINM+FoSyZzGVWyO+yk7K+wS5Yddq/E/V9aCk+f5NzBbng53bOS4t38p82gAC9u4H4pJ2cWkg1x3sHmgl7d9QFnSwQ2aN86AH1tTc2JH4adaYKF9LDD2wpubOltagpC0O5qqk9cCampsXYAafGCQroZegZ7F0EMyoe8XgQ1vIr9O2/ygYUTrA3RtU2y2D4NZYo9w9lYFlkFS4f6wHyyCJ6o1zYVgGAQAAAAAAAAAzKpXKqYWFBfMnbFOA+4Eydvfu3UKj0ViVUlr5MZ4IUIbK5fIN9QufqC2QpZK/YAoO4JK1s7Mzza2OEHav7SJAKdsrWStkcavzOZSwFLlQsvZDC5QCl0rWfghQwlwrWfuhhCXIxZK1H1qgiFRLUhSt7bFFihEIUyVr8/y5aenvzRV5onLi+Z+/UkxypEhbH/zPn6eqnkfrZAj2B3fBJUiFoEKt4CRqYmIi9PXYOH9ujg5ONFZOvHj9C0W08WNR0MfmMvk0+vnjql82e/Llmxk6JJSwDm7fvs0XZHEJKlKWfDka8mhp44fvlimCduFh6s1xgzQgQG1wy+N53or6DzZ2dZ56t6+r5zN5mLBriDqFxwQEqA31QhsNj1JXX4Pj4+O34vwh7rdIkvMdfqRtiKKERz231j5xBCjEnTt3RsjsyGm+r69vcHJysk4xiUc1Ev1fzEqiTi/0gRBFCo+k+ydfvNFaxMUoLIRqeUbafY87nf39/bdKpVJqJ0tP/FGTKhAl2WjyqKfdfZEcIuKOdbSWh6onX74ukSYEKNyZsAe5/6JGSrFKkCkxQsThoa7heaEfHoYSFkIFJfR64qNHj1YpQxwi0Xek1KWcjaYVHoYAxZBm2WonYohCmQ4PQ4DyI/IH8x0mREmEhyFAlooToqTCwxAgywmve8slYrRucSFAloo5wxx52SMuBMhCh1yeSCRECJBlNNe2jIcIAUqZWqQ99BaaqMsTcZc9dCBAloixPDEaYXRmLEQIUAy8OZ4yEDk8e0P1iEN8DlGFNCFA4ephD25vb6d+/PjdhQtC7Pi/x12eiLrs8e77b2dIAwIUQq24vwp7XK2RTS8sLEyl2RJ92WySDN+RGOg0SRglRLo7ErEaH65KbVa8VbjmGo3GXLlcphjm+vr6fjO9lhZlhjniKv6hoQUKMTk5WSOzH4RyU4XuLW+TpZiOfb0rw3Ykxlme6NQSYUdiQlRLU+I9zGTOgOd5b9VXrH4U70ikI1/NqjI2r5K03vqSs3HXtjhE5B0vHXwevR2JONbTAZ/KML2xvgM5MTFh3RsaLVAH169f50/TGaQ2ozJACxQZb7Tf2yt9pt2ORU1WtkAIUEIePHhA79+/n1L9jGn12yglECUM/nP58mU6ffo0b8D/hhwugQhQgoaGhmh8fHxNzWBzP2qeHISJxITt3c6xrkralCpp9RglzQpogVLiaklDgFLkYklDCUuZayUNLVBGXClpCFCGemGUBgAAAAAAAAAAAAAAAGCrfwBoU3kSiC+JuAAAAABJRU5ErkJggg=="),
                                        alt: ""
                                    }), (0, E.jsx)("p", {
                                        className: "legal-enable-page-row-label",
                                        children: t(o)
                                    })]
                                }), (0, E.jsxs)("div", {
                                    className: "legal-enable-page-row",
                                    children: [(0, E.jsx)("img", {
                                        width: 60,
                                        height: 60,
                                        src: ax(aC),
                                        alt: ""
                                    }), (0, E.jsx)("p", {
                                        className: "legal-enable-page-row-label",
                                        dangerouslySetInnerHTML: {
                                            __html: t(s, {
                                                linkStart: '<a class="text-name" target="_blank" rel="noreferrer" href='.concat(n, ">"),
                                                linkEnd: "</a>"
                                            })
                                        }
                                    })]
                                })]
                            }), p]
                        }), (0, E.jsx)(ra, {
                            className: "modal-footer",
                            children: m
                        }), (0, E.jsx)("div", {
                            className: "text-footer legal-enable-page-text-footer border-top",
                            children: (0, E.jsxs)("span", {
                                children: [(0, E.jsx)(tp, {
                                    name: "icon-regular-circle-question",
                                    size: "Large",
                                    className: "idv-footer-icon"
                                }), (0, E.jsx)("a", {
                                    className: "text-link legal-enable-page-text-footer-link",
                                    target: "_blank",
                                    rel: "noreferrer",
                                    href: r,
                                    onClick: function() {
                                        return f && iC(rF.learnMoreAboutVoiceRecordingUpsell)
                                    },
                                    children: t(u)
                                })]
                            })
                        })]
                    })
                },
                aT = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = e.verificationLink,
                        i = e.useQRCode,
                        a = e.origin,
                        o = e.entry,
                        s = e.redirectUrl,
                        l = B((0, L.useState)(), 2),
                        c = l[0],
                        u = l[1],
                        h = B((0, L.useState)(!1), 2),
                        f = h[0],
                        d = h[1];
                    (0, L.useEffect)(function() {
                        tl(function() {
                            var e;
                            return tc(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return t.trys.push([0, 2, 3, 4]), [4, ry.toDataURL(r, {
                                            errorCorrectionLevel: "H"
                                        })];
                                    case 1:
                                        return u(e = t.sent()), [3, 4];
                                    case 2:
                                        throw Error(t.sent());
                                    case 3:
                                        return d(i && e), [7];
                                    case 4:
                                        return [2]
                                }
                            })
                        })()
                    }, [i, r]);
                    var p = o === r3 ? "".concat(r, "&redirect-uri=").concat(encodeURIComponent(void 0 === s ? "" : s)) : r;
                    return (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsxs)("div", {
                                className: "email-upsell-title-container",
                                children: [(0, E.jsx)("button", {
                                    type: "button",
                                    className: "email-upsell-title-button",
                                    onClick: n,
                                    children: (0, E.jsx)(tp, {
                                        name: "icon-regular-x",
                                        size: "Large",
                                        className: "idv-close-icon"
                                    })
                                }), (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: t("Heading.IdentityVerification")
                                })]
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body verification-link-page-content",
                            children: [(0, E.jsx)("div", {
                                className: "verification-link-upsell",
                                children: t("Label.AgeVerifyPrompt")
                            }), (0, E.jsxs)("div", {
                                className: "preparation-list-wrapper",
                                children: [(0, E.jsxs)("div", {
                                    className: "preparation-list-item",
                                    children: [(0, E.jsx)(tp, {
                                        name: "icon-regular-page",
                                        size: "Large",
                                        className: "idv-prep-icon"
                                    }), (0, E.jsxs)("div", {
                                        className: "preparation-list-text",
                                        children: [(0, E.jsx)("div", {
                                            className: "preparation-title",
                                            children: t("Label.PrepareId")
                                        }), (0, E.jsx)("div", {
                                            className: "preparation-text",
                                            children: t("Label.ValidIdList")
                                        })]
                                    })]
                                }), f && (0, E.jsxs)("div", {
                                    className: "preparation-list-item",
                                    children: [(0, E.jsx)(tp, {
                                        name: "icon-regular-smartphone-portrait",
                                        size: "Large",
                                        className: "idv-prep-icon"
                                    }), (0, E.jsxs)("div", {
                                        className: "preparation-list-text",
                                        children: [(0, E.jsx)("div", {
                                            className: "preparation-title",
                                            children: t("Label.UseSmartphone")
                                        }), (0, E.jsx)("div", {
                                            className: "preparation-text",
                                            children: t("Label.SmartphoneRequired")
                                        })]
                                    })]
                                })]
                            }), f && (0, E.jsxs)("div", {
                                children: [(0, E.jsx)("div", {
                                    className: "verification-link-upsell",
                                    children: t("Label.ScanQRCode")
                                }), (0, E.jsx)("div", {
                                    className: "qr-code-wrapper",
                                    children: (0, E.jsx)("img", {
                                        className: "qr-code-img",
                                        src: c,
                                        alt: "qr"
                                    })
                                })]
                            }), (0, E.jsx)("p", {
                                className: "verification-link-legal",
                                dangerouslySetInnerHTML: {
                                    __html: t("Label.PrivacyNoticeAndLink", {
                                        spanStart: "<a class='text-link' href='https://en.help.roblox.com/hc/en-us/articles/4412863575316'>",
                                        spanEnd: "</a>"
                                    })
                                }
                            }), !f && (0, E.jsx)("a", {
                                href: p,
                                onClick: function() {
                                    iy(rF.verificationLinkClicked, {
                                        origin: a
                                    })
                                },
                                target: o === r3 ? "_self" : "_blank",
                                rel: "noreferrer",
                                children: (0, E.jsx)(rH, {
                                    className: "primary-link",
                                    variant: rb,
                                    children: t("Action.StartSession")
                                })
                            })]
                        })]
                    })
                },
                ak = function(e) {
                    var t = e.translate,
                        n = e.onHide,
                        r = e.heading,
                        i = e.icon,
                        a = e.bodyText,
                        o = e.errorState,
                        s = e.footerText,
                        l = void 0 === s ? null : s,
                        c = e.userEmail,
                        u = void 0 === c ? null : c,
                        h = e.daysUntilNextVerification,
                        f = void 0 === h ? 0 : h,
                        d = e.canClose,
                        p = e.buttonStack,
                        m = e.includeLink,
                        v = e.displayCheckbox,
                        g = B((0, L.useState)(!1), 2),
                        y = g[0],
                        b = g[1];
                    return (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsxs)("div", {
                                className: "email-upsell-title-container",
                                children: [(void 0 === d || d) && (0, E.jsx)("button", {
                                    type: "button",
                                    className: "email-upsell-title-button",
                                    onClick: n,
                                    children: (0, E.jsx)(tp, {
                                        name: "icon-regular-x",
                                        size: "Large",
                                        className: "idv-close-icon"
                                    })
                                }), (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: t(r)
                                })]
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body",
                            children: [i && (0, E.jsx)("div", {
                                className: i
                            }), (0, E.jsx)("ul", {
                                className: void 0 !== o && o ? "content-list error-text" : "content-list",
                                children: void 0 !== m && m ? a.map(function(e) {
                                    return (0, E.jsx)("li", {
                                        dangerouslySetInnerHTML: {
                                            __html: t(e, {
                                                spanStart: "<a class='text-link' href='/info/privacy'>",
                                                spanEnd: "</a>",
                                                boldStart: "<b>",
                                                boldEnd: "</b>"
                                            })
                                        }
                                    })
                                }) : a.map(function(e) {
                                    return (0, E.jsx)("li", {
                                        children: t(e, {
                                            age: 18,
                                            email: u,
                                            days: f
                                        })
                                    })
                                })
                            }), void 0 !== v && v && (0, E.jsxs)("div", {
                                className: "checkbox checkbox-container",
                                children: [(0, E.jsx)("input", {
                                    id: "isShowOverlayChecked",
                                    type: "checkbox",
                                    checked: y,
                                    onClick: function() {
                                        b(!y), iw(y)
                                    }
                                }), (0, E.jsx)("label", {
                                    htmlFor: "isShowOverlayChecked",
                                    children: t("Label.DontShowAgain")
                                })]
                            })]
                        }), (0, E.jsxs)(ra, {
                            className: "modal-footer",
                            children: [l && (0, E.jsx)("p", {
                                className: "small",
                                children: (0, E.jsx)("b", {
                                    children: t(l)
                                })
                            }), p.map(function(e) {
                                var n = e.variant === rb;
                                return (0, E.jsx)("span", {
                                    children: (0, E.jsx)(rH, {
                                        className: rw()("button-stack-button", {
                                            "primary-link": n,
                                            "secondary-link": !n
                                        }),
                                        variant: e.variant,
                                        onClick: e.callback,
                                        children: t(e.text)
                                    })
                                }, e.text)
                            })]
                        })]
                    })
                },
                aI = function(e) {
                    var t = im();
                    return il.post(t, e).then(function() {
                        return !0
                    }, function(e) {
                        return e.data.errors && e.data.errors[0].code
                    })
                },
                aB = function() {
                    var e = im();
                    return il.get(e).then(function(e) {
                        var t = e.data;
                        return null == t ? void 0 : t.emailAddress
                    }, function() {
                        return !1
                    })
                },
                aL = function() {
                    var e = im();
                    return il.get(e).then(function(e) {
                        return e.data
                    }, function() {
                        return !1
                    })
                },
                aR = function(e, t, n, r, i) {
                    var a = B((0, L.useState)(!r), 2),
                        o = a[0],
                        s = a[1];
                    return [(0, E.jsx)("div", {
                        className: "checkbox checkbox-container",
                        children: r ? (0, E.jsxs)(R().Fragment, {
                            children: [(0, E.jsx)("input", {
                                type: "checkbox",
                                checked: o,
                                onClick: function() {
                                    s(!o)
                                },
                                id: "isShowOverlayChecked"
                            }), (0, E.jsx)("label", {
                                htmlFor: "isShowOverlayChecked",
                                className: "voice-modal-checkbox-label",
                                children: e(n)
                            })]
                        }) : (0, E.jsx)("span", {
                            children: e(t)
                        })
                    }), i.map(function(t) {
                        return (0, E.jsx)("div", {
                            className: "half-flex",
                            children: (0, E.jsx)(rH, {
                                className: "button-stack-button secondary-link",
                                variant: rE,
                                isDisabled: r && t.explicitDisable && !o,
                                onClick: t.callback,
                                children: e(t.text)
                            })
                        }, t.text)
                    })]
                },
                aM = function(e) {
                    var t = e.translate,
                        n = e.title,
                        r = e.animateYourAvatar,
                        i = e.communityStandards,
                        a = e.implicitConsent,
                        o = e.explicitConsent,
                        s = e.requireExplicitCameraConsent,
                        l = e.learnMore,
                        c = e.facialPrivacyUrl,
                        u = e.buttons,
                        h = e.cameraPrivacy,
                        f = e.useCameraU13Design,
                        d = B(aR(t, a, o, s, u), 2),
                        p = d[0],
                        m = d[1];
                    return (0, L.useEffect)(function() {
                        iC(rF.showUnifiedChatUpsellModal), il.post({
                            withCredentials: !0,
                            url: "".concat(ip, "/v1/settings/record-user-seen-avatar-video-upsell-modal")
                        }, {}).then(function(e) {
                            return e.data
                        })
                    }, []), (0, E.jsxs)(R().Fragment, {
                        children: [(0, E.jsx)("div", {
                            className: "modal-header",
                            children: (0, E.jsx)("div", {
                                className: "email-upsell-title-container",
                                children: (0, E.jsx)(ri, {
                                    className: "modal-title",
                                    children: t(n)
                                })
                            })
                        }), (0, E.jsxs)(rr, {
                            className: "modal-body",
                            children: [(0, E.jsxs)("div", {
                                children: [(0, E.jsxs)("div", {
                                    className: "legal-enable-page-row",
                                    children: [(0, E.jsx)("img", {
                                        width: 60,
                                        height: 60,
                                        src: ax("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAHUAAAB1CAMAAABH2l6OAAAAAXNSR0IB2cksfwAAAAlwSFlzAAAhOAAAITgBRZYxYAAAAO1QTFRFAAAAAK9gALplALpjALlkALhkALhnALhkALljALhkALhjALhjAL1jALljALhlALdgALlkALljALplALdkALljALhlALhlALdoALlkALhlALhkAL9gALlkAL1rALhkALllAK9wALhnALlmALhkALdiALpl9kxQ90pS9ktS9klQ70BQ90pQ90tS90pS90tR9kpTn5+fm5ubmZmZnJycmJiYl5eXmJiYmJiYmJiYym9xx3F1mZmZl5eXmJiYmZmZl5eXmZmZmpqa5FpfmJiYx3F0mJiY7VJZ3V9lmZmZl5eX90hT+EtR9kxS71BQ+EtSN94hsgAAAE90Uk5TABA/b39PL7/v/9+fH69vII9fb0BQn98gz6+PEO8f768QT1/PYDBv3++PEH//f99vEE9/H2/v/4+f7/+PIL9QQF8/n6//34+vz2Bfz+8Qj+KRS3EAAAMjSURBVHic7Zh9d9IwFMYDY+sK07oioKNuOF82lSkU0M6uDrbh6/T7fxybNmnTUmiCye05njz/bST55UlucnOLkJaWlpaWlpaWlhavavWdxmbt7slm1o19s1zN1oFEZu0BBzLmPpQGtZq80FCPqoCaZksOVQxqmrlFru3VtwizhiDUNNmQsqIwbB4KQi06lmG3N+pxp0tbpr1tGvpGTYh6SLo1ypv2npC2lGAZ6QI8FaKSjkc8bfvELVlPO3PG6yJUJ+7zjKuxzUyRNZpb9/LpC3Xpp6tp5y+zYwFqL+7S4WxO58gadcjRU05ljZ4MDBgqI+d5EpBw1JMBAqdio+DUyCgwlRiFpVKjkNTUKCCVMQpGzRgFo+ZzONQKZ1+oYNGUsQt4chi7kLdEahf2RqR2gW9/Yhc800V24bM6tgtENdh6oXUARUW9boptbv1a43yZWmnrlfJI5GVKXuHHfGUKKU+iVzhrF0uo5CCbwlUM00r3NP4za/dUhEqKCJ7qynpB2tLyhLXLGxmx+g4Nip36Ru0e7a8CErvGQIi6RdXMVmK9TjRj4Y8k/W4ZJafcXgza7Z4oE60GY4kkfQ0Rw8qC0s3hkSPvK1eoNhfXaQxkQhEOCrvk6+XLV9yDvT47f/NW8gRL9W4Y6qIK6PC8CujwfRXQ4YcqoKDbqhI6GrsrGk8UQ6ezj0X6pBTqFTJDXSqEuuugnxPo2HcncqFXGBB8uc7LS6BXAW7iSqXOwxG9gv8ne0p3fSGT6ocDXq+H3gR0wacyqTiWVjeNQi8jo7Nb2UtcSKXQu8hlMFlAUDPQWbi0ENQMNMA/AlBZ6CyOIfXU5MhQoxDU9O7FBxmIylz4eFeXcwgqm2Xiy8FTH02Z1EbuJGxXKTWbT5Pk4ym9JXJJHMdwnAaXvgrqogiKU2CArpbUsVTqNBzwtgAaZXsfpVlfal4f4azijRdfCfTbItLYS0ixXblZnXihL4c79g1Ds/3c9wtS8L/JWwf9PpKNYuUui6AzVykUIbqnN8wr/Idi5v9Xy6zVzyqg6FcVUHRfBRRdVAFFv//cn4GW/1paWlpK9BcRsutogYHJewAAAABJRU5ErkJggg=="),
                                        alt: ""
                                    }), (0, E.jsx)("p", {
                                        className: "legal-enable-page-row-label",
                                        children: t(r)
                                    })]
                                }), (0, E.jsxs)("div", {
                                    className: "legal-enable-page-row",
                                    children: [(0, E.jsx)("img", {
                                        width: 60,
                                        height: 60,
                                        src: ax(f ? "https://images.rbxcdn.com/427e9996acdd586c.png" : aC),
                                        alt: ""
                                    }), (0, E.jsx)("p", {
                                        className: "legal-enable-page-row-label",
                                        children: t(f ? h : i)
                                    })]
                                })]
                            }), p]
                        }), (0, E.jsx)(ra, {
                            className: "modal-footer",
                            children: (0, E.jsx)("div", {
                                className: "half-flex-container",
                                children: m
                            })
                        }), (0, E.jsx)("div", {
                            className: "text-footer legal-enable-page-text-footer border-top",
                            children: (0, E.jsxs)("span", {
                                children: [(0, E.jsx)(tp, {
                                    name: "icon-regular-circle-question",
                                    size: "Large",
                                    className: "idv-footer-icon"
                                }), (0, E.jsx)("a", {
                                    className: "text-link legal-enable-page-text-footer-link",
                                    target: "_blank",
                                    rel: "noreferrer",
                                    href: c,
                                    onClick: function() {
                                        return iC(rF.learnMoreAvatarVideo)
                                    },
                                    children: t(l)
                                })]
                            })
                        })]
                    })
                },
                aP = null != (b = (0, ro.getDeviceMeta)()) ? b : {},
                aH = aP.isAndroidApp,
                aO = aP.isDesktop,
                aU = iA.MessageConfirmationEmailNotSent,
                aj = iA.MessageInvalidEmailAddress,
                aD = function(e) {
                    var t = e.translate,
                        n = e.entry,
                        r = ij(),
                        i = r.idVerificationState,
                        a = r.dispatch,
                        o = i.pageName,
                        s = i.pageState,
                        l = B((0, L.useState)(!1), 2),
                        c = l[0],
                        u = l[1],
                        h = B((0, L.useState)(!1), 2),
                        f = h[0],
                        d = h[1],
                        p = (0, L.useRef)("");

                    function m() {
                        a({
                            type: rg
                        }), d(!1), p.current = "", n === r1 && o === rQ && document.location.reload()
                    }

                    function v() {
                        iy(rF.exitIdentityVerification, {
                            origin: n
                        }), m()
                    }
                    var g = function(e) {
                            if ((null == e ? void 0 : e.isVerified) && (null == e ? void 0 : e.verifiedAge)) {
                                try {
                                    iw(!0)
                                } catch (e) {
                                    console.log(e)
                                }
                                n === r1 ? a({
                                    type: rc,
                                    pageName: rQ,
                                    dispatch: a,
                                    close: function() {
                                        m()
                                    }
                                }) : e.verifiedAge >= 18 ? a({
                                    type: rc,
                                    pageName: rK,
                                    dispatch: a,
                                    close: function() {
                                        a({
                                            type: rc,
                                            pageName: r$,
                                            dispatch: a,
                                            close: function() {
                                                m()
                                            }
                                        })
                                    }
                                }) : a({
                                    type: rc,
                                    pageName: rz,
                                    dispatch: a,
                                    close: function() {
                                        m()
                                    }
                                })
                            } else a({
                                type: rc,
                                pageName: rY,
                                dispatch: a,
                                close: function() {
                                    m()
                                }
                            })
                        },
                        y = function(e, t) {
                            var r = Number(new Date) + 18e5,
                                i = 0;
                            return p.current = e, new Promise(function o(s, l) {
                                return tl(function() {
                                    var c, u, h, f, d;
                                    return tc(this, function(v) {
                                        switch (v.label) {
                                            case 0:
                                                return [4, ig(e).catch(function() {
                                                    return {
                                                        sessionStatus: i
                                                    }
                                                })];
                                            case 1:
                                                if (u = (c = v.sent()).sessionStatus, h = null, f = null, u && u !== i) {
                                                    switch (i = u, d = 0, u) {
                                                        case 4:
                                                        case 2:
                                                            switch (h = rY, c.sessionErrorCode) {
                                                                case 2:
                                                                case 4:
                                                                    f = "Label.FailedVerificationInvalidDocument";
                                                                    break;
                                                                case 5:
                                                                case 3:
                                                                    f = "Label.FailedVerificationLowQuality";
                                                                    break;
                                                                case 6:
                                                                    f = "Label.FailedVerificationUnsupportedDocument";
                                                                    break;
                                                                case 7:
                                                                    f = "Label.FailedVerificationMaxAccountsLinked";
                                                                    break;
                                                                default:
                                                                    f = "Label.FailedVerification"
                                                            }
                                                            break;
                                                        case 3:
                                                            h = rZ;
                                                            break;
                                                        case 7:
                                                            h = rQ;
                                                            break;
                                                        case 5:
                                                            iy(rF.verificationInProgress, {
                                                                origin: n
                                                            }), d = 1;
                                                            break;
                                                        case 6:
                                                            iy(rF.verificationPending, {
                                                                origin: n
                                                            }), d = 2;
                                                            break;
                                                        case 1:
                                                            d = 3
                                                    }
                                                    0 !== i && a({
                                                        type: rc,
                                                        pageName: rW,
                                                        origin: n,
                                                        verificationLink: t,
                                                        useQRCode: aO,
                                                        checklistStep: d,
                                                        dispatch: a
                                                    })
                                                }
                                                return p.current !== e ? s(!1) : h ? (a({
                                                    type: rc,
                                                    pageName: h,
                                                    textKey: f,
                                                    isSeventeenPlus: c.isSeventeenPlus,
                                                    dispatch: a,
                                                    close: function() {
                                                        m()
                                                    }
                                                }), s(i)) : Number(new Date) < r ? setTimeout(o, 15e3, s, l) : (a({
                                                    type: rc,
                                                    pageName: rY,
                                                    textKey: "Label.SessionTimeout",
                                                    dispatch: a,
                                                    close: function() {
                                                        m()
                                                    }
                                                }), s(!1)), [2]
                                        }
                                    })
                                })()
                            })
                        };

                    function b() {
                        if (i.pageName === rG) {
                            var e;
                            (e = i.userEmailInput, /\S+@\S+\.\S+/.test(e)) ? (iy(rF.addEmailConfirm, {
                                origin: n
                            }), a({
                                type: rf,
                                isEmailUpdating: !0
                            }), aI({
                                emailAddress: i.userEmailInput
                            }).then(function(e) {
                                e === iA.InvalidEmailCode ? (a({
                                    type: rh,
                                    errorMsg: aj
                                }), a({
                                    type: rf,
                                    isEmailUpdating: !1
                                })) : aB().then(function(e) {
                                    e ? (a({
                                        type: rs,
                                        isEmailVerified: !1,
                                        userEmail: e
                                    }), il.post({
                                        retryable: !0,
                                        withCredentials: !0,
                                        url: "".concat(id, "/v1/email/verify")
                                    }).then(function() {
                                        return !0
                                    }, function() {
                                        return !1
                                    }), a({
                                        type: rp
                                    }), a({
                                        type: rf,
                                        isEmailUpdating: !1
                                    }), u(!0)) : a({
                                        type: rh,
                                        errorMsg: aU
                                    })
                                })
                            }), a({
                                type: rl
                            })) : a({
                                type: rh,
                                errorMsg: aj
                            })
                        } else m()
                    }

                    function A() {
                        aL().then(function(e) {
                            e && (a({
                                type: rd,
                                origin: n,
                                skipCallback: !1
                            }), a({
                                type: rs,
                                isEmailVerified: e.isEmailVerified,
                                userEmail: e.emailAddress
                            }), e.emailAddress ? u(!0) : (iy(rF.showAddEmailModal, {
                                origin: n
                            }), a({
                                type: rc,
                                pageName: rG,
                                dispatch: a
                            }), a({
                                type: rl
                            }), d(!0)))
                        }, function() {
                            a({
                                type: rc,
                                pageName: rX,
                                dispatch: a,
                                close: function() {
                                    m()
                                }
                            }), a({
                                type: rl
                            }), d(!0)
                        })
                    }(0, L.useEffect)(function() {
                        c && tl(function() {
                            var e, t, r, i;
                            return tc(this, function(o) {
                                switch (o.label) {
                                    case 0:
                                        return [4, il.post({
                                            retryable: !0,
                                            withCredentials: !0,
                                            url: "".concat(ih, "/age-verification-service/v1/persona-id-verification/start-verification")
                                        }, {
                                            generateLink: !0
                                        }).then(function(e) {
                                            return e.data
                                        }, function() {
                                            return !1
                                        })];
                                    case 1:
                                        return e = o.sent(), t = "", u(!1), e && e.verificationLink && e.sessionIdentifier ? (iy(rF.showModal, {
                                            origin: n
                                        }), r = e.verificationLink, n === r3 && (i = window.location.href, t = "".concat(i, "&action=IdVerifyPending")), a({
                                            type: rc,
                                            pageName: rJ,
                                            verificationLink: r,
                                            useQRCode: aO,
                                            redirectUrl: t,
                                            dispatch: a
                                        }), y(e.sessionIdentifier, e.verificationLink)) : e && e.daysUntilNextVerification > 0 ? a({
                                            type: rc,
                                            pageName: rq,
                                            daysUntilNextVerification: e.daysUntilNextVerification,
                                            dispatch: a,
                                            close: function() {
                                                m()
                                            }
                                        }) : a({
                                            type: rc,
                                            pageName: rX,
                                            dispatch: a,
                                            close: function() {
                                                m()
                                            }
                                        }), d(!0), [2]
                                }
                            })
                        })()
                    }, [c]), (0, L.useEffect)(function() {
                        a({
                            type: rd,
                            origin: n,
                            skipCallback: !1
                        }), window.addEventListener(r8, function(e) {
                            e.preventDefault(), a({
                                type: rm,
                                callback: e.detail.successCallback
                            }), iv().then(function(e) {
                                (null == e ? void 0 : e.isVerified) ? (d(!0), g(e)) : n === r2 ? (d(!0), a({
                                    type: rc,
                                    pageName: r_,
                                    dispatch: a,
                                    continue: function() {
                                        A()
                                    }
                                })) : A()
                            })
                        }, !1), window.addEventListener(r5, function(e) {
                            e.preventDefault();
                            var t = e.detail,
                                n = t.requireExplicitVoiceConsent,
                                r = t.useVoiceUpsellV2Design;
                            d(!0), a({
                                type: rc,
                                pageName: r$,
                                requireExplicitVoiceConsent: n,
                                useVoiceUpsellV2Design: r,
                                dispatch: a,
                                close: function() {
                                    e.detail.closeCallback(!0), m()
                                }
                            })
                        }), window.addEventListener(r4, function(e) {
                            e.preventDefault();
                            var t = e.detail,
                                n = t.requireExplicitCameraConsent,
                                r = t.useCameraU13Design;
                            d(!0), a({
                                type: rc,
                                pageName: r0,
                                requireExplicitCameraConsent: n,
                                useCameraU13Design: r,
                                dispatch: a,
                                close: function() {
                                    e.detail.closeCallback(!0), m()
                                }
                            })
                        }), "LuaApp" === n && (a({
                            type: rv
                        }), iv().then(function(e) {
                            (null == e ? void 0 : e.isVerified) ? (d(!0), g(e)) : A()
                        }, function() {
                            a({
                                type: rc,
                                pageName: rX,
                                dispatch: a,
                                close: function() {
                                    m()
                                }
                            }), d(!0)
                        }))
                    }, []);
                    var w = null,
                        x = "lg",
                        C = "static",
                        S = function() {
                            return v()
                        };
                    if (s)
                        if (o === rJ) w = (0, E.jsx)(aT, M(N({}, s), {
                            onHide: S,
                            translate: t,
                            entry: n
                        }));
                        else if (o === rW) w = (0, E.jsx)(ib, M(N({}, s), {
                        onHide: S,
                        translate: t
                    }));
                    else if (o === r$) {
                        var T = N({
                            communityStandardsUrl: s.communityStandardsUrl,
                            voiceFAQUrl: s.voiceFAQUrl,
                            requireExplicitVoiceConsent: s.requireExplicitVoiceConsent,
                            useVoiceUpsellV2Design: s.useVoiceUpsellV2Design
                        }, s.useVoiceUpsellV2Design ? s.voiceUpsellV2Keys : s.voiceUpsellV1Keys);
                        S = function() {
                            iC(rF.closeEnableVoiceChatModal), v()
                        }, s.useVoiceUpsellV2Design && (x = "md", C = !0), w = (0, E.jsx)(aS, M(N({}, T), {
                            translate: t
                        }))
                    } else o === r0 ? (x = "md", w = (0, E.jsx)(aM, M(N({}, s), {
                        translate: t
                    }))) : w = (0, E.jsx)(ak, M(N({}, s), {
                        onHide: S,
                        translate: t
                    }));
                    var k = {
                        onPointerDownOutside: "static" === C ? function(e) {
                            return e.preventDefault()
                        } : void 0,
                        onInteractOutside: "static" === C ? function(e) {
                            return e.preventDefault()
                        } : void 0
                    };
                    return (0, E.jsx)("div", {
                        children: (0, E.jsx)(rt, {
                            open: f,
                            onOpenChange: function(e) {
                                e || S()
                            },
                            size: "lg" === x && o !== rQ ? "Large" : "Medium",
                            isModal: !0,
                            hasCloseAffordance: !1,
                            experimentalDisablePointerEventsStylingOnBody: !0,
                            children: (0, E.jsx)(rn, M(N({
                                overlayClassName: "".concat(aH ? "email-upsell-android-modal" : "", " email-upsell-modal"),
                                style: {
                                    background: "none",
                                    border: "none"
                                },
                                className: "modal-dialog idv-modal"
                            }, k), {
                                children: (0, E.jsx)("div", {
                                    className: "modal-content",
                                    children: o === rG ? (0, E.jsx)(aw, {
                                        onHide: function() {
                                            v()
                                        },
                                        onPrimaryAction: function() {
                                            return b()
                                        },
                                        onSecondaryAction: function() {
                                            i.pageName === rG && (i.skipCallback && i.skipCallback(), a({
                                                type: rp
                                            }), d(!1))
                                        },
                                        onInputFocus: function() {
                                            iy(rF.useAddEmailField, {
                                                origin: n
                                            })
                                        },
                                        onInputChange: function(e) {
                                            a({
                                                type: ru,
                                                pageName: rG,
                                                value: e
                                            })
                                        },
                                        onKeyDown: function(e) {
                                            return e === iA.Enter && b()
                                        }
                                    }) : w
                                })
                            }))
                        })
                    })
                },
                aV = function(e) {
                    var t = e.entry,
                        n = aE();
                    return (0, E.jsx)(iU, {
                        children: (0, E.jsx)(aD, {
                            translate: n,
                            entry: void 0 === t ? r2 : t
                        })
                    })
                },
                aF = "id-verification-container",
                a_ = JSON.parse('{"P":["CommonUI.Controls","Feature.VerificationUpsell","Verification.Identity"]}');
            to().IdentityVerificationService = {
                getPersonaVerificationStatus: ig,
                getVerifiedAge: iv,
                startVerificationFlow: function() {
                    return new Promise(function(e) {
                        var t = new CustomEvent(r8, {
                            detail: {
                                successCallback: function(t, n) {
                                    e([t, n])
                                }
                            }
                        });
                        window.dispatchEvent(t)
                    })
                },
                sendIdVerificationEvent: iy,
                showVoiceOptInOverlay: function(e, t) {
                    return new Promise(function(n) {
                        var r = new CustomEvent(r5, {
                            detail: {
                                closeCallback: function(e) {
                                    n(e)
                                },
                                requireExplicitVoiceConsent: e,
                                useVoiceUpsellV2Design: t
                            }
                        });
                        window.dispatchEvent(r)
                    })
                },
                showAvatarVideoOptInOverlay: function(e, t) {
                    return new Promise(function(n) {
                        var r = new CustomEvent(r4, {
                            detail: {
                                closeCallback: function(e) {
                                    n(e)
                                },
                                requireExplicitCameraConsent: e,
                                useCameraU13Design: t
                            }
                        });
                        window.dispatchEvent(r)
                    })
                }
            }, w()(function() {
                aF && function e() {
                    var t = document.getElementById(aF);
                    if (t) {
                        var n = t.getAttribute("entry");
                        (0, x.renderWithErrorBoundary)((0, E.jsx)(ti, {
                            namespaces: a_.P,
                            children: (0, E.jsx)(aV, {
                                entry: n || void 0
                            })
                        }), t)
                    } else window.requestAnimationFrame(e)
                }()
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "IdVerification");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/idVerification-4fa6b1e91a8f3c88.js.map