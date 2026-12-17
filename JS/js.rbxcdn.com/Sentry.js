! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "9d71478d88db0d10a106da28e5c8676e7688b0bd"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "9bac6399-b0fc-4506-8ab6-53b2ec83ca2d", e._sentryDebugIdIdentifier = "sentry-dbid-9bac6399-b0fc-4506-8ab6-53b2ec83ca2d")
    } catch (e) {}
}(),
function() {
    var e = {
            913: function(e, t, n) {
                "use strict";

                function r() {
                    return "u" > typeof __SENTRY_BROWSER_BUNDLE__ && !!__SENTRY_BROWSER_BUNDLE__
                }

                function a() {
                    return "npm"
                }
                n.d(t, {
                    Z: function() {
                        return r
                    },
                    e: function() {
                        return a
                    }
                })
            },
            432: function(e, t, n) {
                "use strict";
                n.d(t, {
                    w: function() {
                        return i
                    }
                });
                var r = n(913);
                e = n.hmd(e);
                var a = n(773);

                function i() {
                    return !(0, r.Z)() && "[object process]" === Object.prototype.toString.call(void 0 !== a ? a : 0)
                }
            },
            784: function(e, t, n) {
                "use strict";

                function r(e, t) {
                    return null != t && "u" > typeof Symbol && t[Symbol.hasInstance] ? !!t[Symbol.hasInstance](e) : e instanceof t
                }
                n.r(t), n.d(t, {
                    _: function() {
                        return r
                    }
                })
            },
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
            742: function(e, t) {
                "use strict";
                t.byteLength = function(e) {
                    var t = s(e),
                        n = t[0],
                        r = t[1];
                    return (n + r) * 3 / 4 - r
                }, t.toByteArray = function(e) {
                    var t, n, i = s(e),
                        o = i[0],
                        u = i[1],
                        l = new a((o + u) * 3 / 4 - u),
                        c = 0,
                        f = u > 0 ? o - 4 : o;
                    for (n = 0; n < f; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], l[c++] = t >> 16 & 255, l[c++] = t >> 8 & 255, l[c++] = 255 & t;
                    return 2 === u && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, l[c++] = 255 & t), 1 === u && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, l[c++] = t >> 8 & 255, l[c++] = 255 & t), l
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, a = r % 3, i = [], o = 0, u = r - a; o < u; o += 16383) i.push(function(e, t, r) {
                        for (var a, i = [], o = t; o < r; o += 3) a = (e[o] << 16 & 0xff0000) + (e[o + 1] << 8 & 65280) + (255 & e[o + 2]), i.push(n[a >> 18 & 63] + n[a >> 12 & 63] + n[a >> 6 & 63] + n[63 & a]);
                        return i.join("")
                    }(e, o, o + 16383 > u ? u : o + 16383));
                    return 1 === a ? i.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === a && i.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), i.join("")
                };
                for (var n = [], r = [], a = "u" > typeof Uint8Array ? Uint8Array : Array, i = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", o = 0, u = i.length; o < u; ++o) n[o] = i[o], r[i.charCodeAt(o)] = o;

                function s(e) {
                    var t = e.length;
                    if (t % 4 > 0) throw Error("Invalid string. Length must be a multiple of 4");
                    var n = e.indexOf("="); - 1 === n && (n = t);
                    var r = n === t ? 0 : 4 - n % 4;
                    return [n, r]
                }
                r[45] = 62, r[95] = 63
            },
            564: function(e, t, n) {
                "use strict";
                /*!
                 * The buffer module from node.js, for the browser.
                 *
                 * @author   Feross Aboukhadijeh <https://feross.org>
                 * @license  MIT
                 */
                var r = n(784),
                    a = n(844),
                    i = n(742),
                    o = n(619),
                    u = "function" == typeof Symbol && "function" == typeof Symbol.for ? Symbol.for("nodejs.util.inspect.custom") : null;

                function s(e) {
                    if (e > 0x7fffffff) throw RangeError('The value "' + e + '" is invalid for option "size"');
                    var t = new Uint8Array(e);
                    return Object.setPrototypeOf(t, l.prototype), t
                }

                function l(e, t, n) {
                    if ("number" == typeof e) {
                        if ("string" == typeof t) throw TypeError('The "string" argument must be of type string. Received type number');
                        return d(e)
                    }
                    return c(e, t, n)
                }

                function c(e, t, n) {
                    if ("string" == typeof e) {
                        var r = e,
                            i = t;
                        if (("string" != typeof i || "" === i) && (i = "utf8"), !l.isEncoding(i)) throw TypeError("Unknown encoding: " + i);
                        var o = 0 | h(r, i),
                            u = s(o),
                            c = u.write(r, i);
                        return c !== o && (u = u.slice(0, c)), u
                    }
                    if (ArrayBuffer.isView(e)) {
                        var f = e;
                        if (O(f, Uint8Array)) {
                            var d = new Uint8Array(f);
                            return v(d.buffer, d.byteOffset, d.byteLength)
                        }
                        return p(f)
                    }
                    if (null == e) throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : a._(e)));
                    if (O(e, ArrayBuffer) || e && O(e.buffer, ArrayBuffer) || "u" > typeof SharedArrayBuffer && (O(e, SharedArrayBuffer) || e && O(e.buffer, SharedArrayBuffer))) return v(e, t, n);
                    if ("number" == typeof e) throw TypeError('The "value" argument must not be of type number. Received type number');
                    var y = e.valueOf && e.valueOf();
                    if (null != y && y !== e) return l.from(y, t, n);
                    var g = function(e) {
                        if (l.isBuffer(e)) {
                            var t = 0 | m(e.length),
                                n = s(t);
                            return 0 === n.length || e.copy(n, 0, 0, t), n
                        }
                        return void 0 !== e.length ? "number" != typeof e.length || function(e) {
                            return e != e
                        }(e.length) ? s(0) : p(e) : "Buffer" === e.type && Array.isArray(e.data) ? p(e.data) : void 0
                    }(e);
                    if (g) return g;
                    if ("u" > typeof Symbol && null != Symbol.toPrimitive && "function" == typeof e[Symbol.toPrimitive]) return l.from(e[Symbol.toPrimitive]("string"), t, n);
                    throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : a._(e)))
                }

                function f(e) {
                    if ("number" != typeof e) throw TypeError('"size" argument must be of type number');
                    if (e < 0) throw RangeError('The value "' + e + '" is invalid for option "size"')
                }

                function d(e) {
                    return f(e), s(e < 0 ? 0 : 0 | m(e))
                }

                function p(e) {
                    for (var t = e.length < 0 ? 0 : 0 | m(e.length), n = s(t), r = 0; r < t; r += 1) n[r] = 255 & e[r];
                    return n
                }

                function v(e, t, n) {
                    var r;
                    if (t < 0 || e.byteLength < t) throw RangeError('"offset" is outside of buffer bounds');
                    if (e.byteLength < t + (n || 0)) throw RangeError('"length" is outside of buffer bounds');
                    return Object.setPrototypeOf(r = void 0 === t && void 0 === n ? new Uint8Array(e) : void 0 === n ? new Uint8Array(e, t) : new Uint8Array(e, t, n), l.prototype), r
                }

                function m(e) {
                    if (e >= 0x7fffffff) throw RangeError("Attempt to allocate Buffer larger than maximum size: 0x7fffffff bytes");
                    return 0 | e
                }

                function h(e, t) {
                    if (l.isBuffer(e)) return e.length;
                    if (ArrayBuffer.isView(e) || O(e, ArrayBuffer)) return e.byteLength;
                    if ("string" != typeof e) throw TypeError('The "string" argument must be one of type string, Buffer, or ArrayBuffer. Received type ' + (void 0 === e ? "undefined" : a._(e)));
                    var n = e.length,
                        r = arguments.length > 2 && !0 === arguments[2];
                    if (!r && 0 === n) return 0;
                    for (var i = !1;;) switch (t) {
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return n;
                        case "utf8":
                        case "utf-8":
                            return k(e).length;
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return 2 * n;
                        case "hex":
                            return n >>> 1;
                        case "base64":
                            return x(e).length;
                        default:
                            if (i) return r ? -1 : k(e).length;
                            t = ("" + t).toLowerCase(), i = !0
                    }
                }

                function y(e, t, n) {
                    var r, a, o, u = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var a = "", i = t; i < n; ++i) a += V[e[i]];
                                return a
                            }(this, t, n);
                        case "utf8":
                        case "utf-8":
                            return E(this, t, n);
                        case "ascii":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var a = t; a < n; ++a) r += String.fromCharCode(127 & e[a]);
                                return r
                            }(this, t, n);
                        case "latin1":
                        case "binary":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var a = t; a < n; ++a) r += String.fromCharCode(e[a]);
                                return r
                            }(this, t, n);
                        case "base64":
                            return r = this, a = t, o = n, 0 === a && o === r.length ? i.fromByteArray(r) : i.fromByteArray(r.slice(a, o));
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return function(e, t, n) {
                                for (var r = e.slice(t, n), a = "", i = 0; i < r.length - 1; i += 2) a += String.fromCharCode(r[i] + 256 * r[i + 1]);
                                return a
                            }(this, t, n);
                        default:
                            if (u) throw TypeError("Unknown encoding: " + e);
                            e = (e + "").toLowerCase(), u = !0
                    }
                }

                function g(e, t, n) {
                    var r = e[t];
                    e[t] = e[n], e[n] = r
                }

                function b(e, t, n, r, a) {
                    var i;
                    if (0 === e.length) return -1;
                    if ("string" == typeof n ? (r = n, n = 0) : n > 0x7fffffff ? n = 0x7fffffff : n < -0x80000000 && (n = -0x80000000), (i = n *= 1) != i && (n = a ? 0 : e.length - 1), n < 0 && (n = e.length + n), n >= e.length)
                        if (a) return -1;
                        else n = e.length - 1;
                    else if (n < 0)
                        if (!a) return -1;
                        else n = 0;
                    if ("string" == typeof t && (t = l.from(t, r)), l.isBuffer(t)) return 0 === t.length ? -1 : _(e, t, n, r, a);
                    if ("number" == typeof t) {
                        if (t &= 255, "function" == typeof Uint8Array.prototype.indexOf)
                            if (a) return Uint8Array.prototype.indexOf.call(e, t, n);
                            else return Uint8Array.prototype.lastIndexOf.call(e, t, n);
                        return _(e, [t], n, r, a)
                    }
                    throw TypeError("val must be string, number or Buffer")
                }

                function _(e, t, n, r, a) {
                    var i, o = 1,
                        u = e.length,
                        s = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        o = 2, u /= 2, s /= 2, n /= 2
                    }

                    function l(e, t) {
                        return 1 === o ? e[t] : e.readUInt16BE(t * o)
                    }
                    if (a) {
                        var c = -1;
                        for (i = n; i < u; i++)
                            if (l(e, i) === l(t, -1 === c ? 0 : i - c)) {
                                if (-1 === c && (c = i), i - c + 1 === s) return c * o
                            } else - 1 !== c && (i -= i - c), c = -1
                    } else
                        for (n + s > u && (n = u - s), i = n; i >= 0; i--) {
                            for (var f = !0, d = 0; d < s; d++)
                                if (l(e, i + d) !== l(t, d)) {
                                    f = !1;
                                    break
                                } if (f) return i
                        }
                    return -1
                }

                function E(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], a = t; a < n;) {
                        var i, o, u, s, l = e[a],
                            c = null,
                            f = l > 239 ? 4 : l > 223 ? 3 : l > 191 ? 2 : 1;
                        if (a + f <= n) switch (f) {
                            case 1:
                                l < 128 && (c = l);
                                break;
                            case 2:
                                (192 & (i = e[a + 1])) == 128 && (s = (31 & l) << 6 | 63 & i) > 127 && (c = s);
                                break;
                            case 3:
                                i = e[a + 1], o = e[a + 2], (192 & i) == 128 && (192 & o) == 128 && (s = (15 & l) << 12 | (63 & i) << 6 | 63 & o) > 2047 && (s < 55296 || s > 57343) && (c = s);
                                break;
                            case 4:
                                i = e[a + 1], o = e[a + 2], u = e[a + 3], (192 & i) == 128 && (192 & o) == 128 && (192 & u) == 128 && (s = (15 & l) << 18 | (63 & i) << 12 | (63 & o) << 6 | 63 & u) > 65535 && s < 1114112 && (c = s)
                        }
                        null === c ? (c = 65533, f = 1) : c > 65535 && (c -= 65536, r.push(c >>> 10 & 1023 | 55296), c = 56320 | 1023 & c), r.push(c), a += f
                    }
                    var d = r,
                        p = d.length;
                    if (p <= 4096) return String.fromCharCode.apply(String, d);
                    for (var v = "", m = 0; m < p;) v += String.fromCharCode.apply(String, d.slice(m, m += 4096));
                    return v
                }

                function S(e, t, n) {
                    if (e % 1 != 0 || e < 0) throw RangeError("offset is not uint");
                    if (e + t > n) throw RangeError("Trying to access beyond buffer length")
                }

                function w(e, t, n, r, a, i) {
                    if (!l.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > a || t < i) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function T(e, t, n, r, a, i) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function I(e, t, n, r, a) {
                    return t *= 1, n >>>= 0, a || T(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), o.write(e, t, n, r, 23, 4), n + 4
                }

                function N(e, t, n, r, a) {
                    return t *= 1, n >>>= 0, a || T(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), o.write(e, t, n, r, 52, 8), n + 8
                }
                t.Buffer = l, t.SlowBuffer = function(e) {
                    return +e != e && (e = 0), l.alloc(+e)
                }, t.INSPECT_MAX_BYTES = 50, t.kMaxLength = 0x7fffffff, l.TYPED_ARRAY_SUPPORT = function() {
                    try {
                        var e = new Uint8Array(1),
                            t = {
                                foo: function() {
                                    return 42
                                }
                            };
                        return Object.setPrototypeOf(t, Uint8Array.prototype), Object.setPrototypeOf(e, t), 42 === e.foo()
                    } catch (e) {
                        return !1
                    }
                }(), !l.TYPED_ARRAY_SUPPORT && "u" > typeof console && "function" == typeof console.error && console.error("This browser lacks typed array (Uint8Array) support which is required by `buffer` v5.x. Use `buffer` v4.x if you require old browser support."), Object.defineProperty(l.prototype, "parent", {
                    enumerable: !0,
                    get: function() {
                        if (l.isBuffer(this)) return this.buffer
                    }
                }), Object.defineProperty(l.prototype, "offset", {
                    enumerable: !0,
                    get: function() {
                        if (l.isBuffer(this)) return this.byteOffset
                    }
                }), l.poolSize = 8192, l.from = function(e, t, n) {
                    return c(e, t, n)
                }, Object.setPrototypeOf(l.prototype, Uint8Array.prototype), Object.setPrototypeOf(l, Uint8Array), l.alloc = function(e, t, n) {
                    return (f(e), e <= 0) ? s(e) : void 0 !== t ? "string" == typeof n ? s(e).fill(t, n) : s(e).fill(t) : s(e)
                }, l.allocUnsafe = function(e) {
                    return d(e)
                }, l.allocUnsafeSlow = function(e) {
                    return d(e)
                }, l.isBuffer = function(e) {
                    return null != e && !0 === e._isBuffer && e !== l.prototype
                }, l.compare = function(e, t) {
                    if (O(e, Uint8Array) && (e = l.from(e, e.offset, e.byteLength)), O(t, Uint8Array) && (t = l.from(t, t.offset, t.byteLength)), !l.isBuffer(e) || !l.isBuffer(t)) throw TypeError('The "buf1", "buf2" arguments must be one of type Buffer or Uint8Array');
                    if (e === t) return 0;
                    for (var n = e.length, r = t.length, a = 0, i = Math.min(n, r); a < i; ++a)
                        if (e[a] !== t[a]) {
                            n = e[a], r = t[a];
                            break
                        } return n < r ? -1 : +(r < n)
                }, l.isEncoding = function(e) {
                    switch (String(e).toLowerCase()) {
                        case "hex":
                        case "utf8":
                        case "utf-8":
                        case "ascii":
                        case "latin1":
                        case "binary":
                        case "base64":
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return !0;
                        default:
                            return !1
                    }
                }, l.concat = function(e, t) {
                    if (!Array.isArray(e)) throw TypeError('"list" argument must be an Array of Buffers');
                    if (0 === e.length) return l.alloc(0);
                    if (void 0 === t)
                        for (n = 0, t = 0; n < e.length; ++n) t += e[n].length;
                    var n, r = l.allocUnsafe(t),
                        a = 0;
                    for (n = 0; n < e.length; ++n) {
                        var i = e[n];
                        if (O(i, Uint8Array)) a + i.length > r.length ? l.from(i).copy(r, a) : Uint8Array.prototype.set.call(r, i, a);
                        else if (l.isBuffer(i)) i.copy(r, a);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        a += i.length
                    }
                    return r
                }, l.byteLength = h, l.prototype._isBuffer = !0, l.prototype.swap16 = function() {
                    var e = this.length;
                    if (e % 2 != 0) throw RangeError("Buffer size must be a multiple of 16-bits");
                    for (var t = 0; t < e; t += 2) g(this, t, t + 1);
                    return this
                }, l.prototype.swap32 = function() {
                    var e = this.length;
                    if (e % 4 != 0) throw RangeError("Buffer size must be a multiple of 32-bits");
                    for (var t = 0; t < e; t += 4) g(this, t, t + 3), g(this, t + 1, t + 2);
                    return this
                }, l.prototype.swap64 = function() {
                    var e = this.length;
                    if (e % 8 != 0) throw RangeError("Buffer size must be a multiple of 64-bits");
                    for (var t = 0; t < e; t += 8) g(this, t, t + 7), g(this, t + 1, t + 6), g(this, t + 2, t + 5), g(this, t + 3, t + 4);
                    return this
                }, l.prototype.toString = function() {
                    var e = this.length;
                    return 0 === e ? "" : 0 == arguments.length ? E(this, 0, e) : y.apply(this, arguments)
                }, l.prototype.toLocaleString = l.prototype.toString, l.prototype.equals = function(e) {
                    if (!l.isBuffer(e)) throw TypeError("Argument must be a Buffer");
                    return this === e || 0 === l.compare(this, e)
                }, l.prototype.inspect = function() {
                    var e = "",
                        n = t.INSPECT_MAX_BYTES;
                    return e = this.toString("hex", 0, n).replace(/(.{2})/g, "$1 ").trim(), this.length > n && (e += " ... "), "<Buffer " + e + ">"
                }, u && (l.prototype[u] = l.prototype.inspect), l.prototype.compare = function(e, t, n, r, i) {
                    if (O(e, Uint8Array) && (e = l.from(e, e.offset, e.byteLength)), !l.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : a._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === i && (i = this.length), t < 0 || n > e.length || r < 0 || i > this.length) throw RangeError("out of range index");
                    if (r >= i && t >= n) return 0;
                    if (r >= i) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, i >>>= 0, this === e) return 0;
                    for (var o = i - r, u = n - t, s = Math.min(o, u), c = this.slice(r, i), f = e.slice(t, n), d = 0; d < s; ++d)
                        if (c[d] !== f[d]) {
                            o = c[d], u = f[d];
                            break
                        } return o < u ? -1 : +(u < o)
                }, l.prototype.includes = function(e, t, n) {
                    return -1 !== this.indexOf(e, t, n)
                }, l.prototype.indexOf = function(e, t, n) {
                    return b(this, e, t, n, !0)
                }, l.prototype.lastIndexOf = function(e, t, n) {
                    return b(this, e, t, n, !1)
                }, l.prototype.write = function(e, t, n, r) {
                    if (void 0 === t) r = "utf8", n = this.length, t = 0;
                    else if (void 0 === n && "string" == typeof t) r = t, n = this.length, t = 0;
                    else if (isFinite(t)) t >>>= 0, isFinite(n) ? (n >>>= 0, void 0 === r && (r = "utf8")) : (r = n, n = void 0);
                    else throw Error("Buffer.write(string, encoding, offset[, length]) is no longer supported");
                    var a, i, o, u, s, l, c, f, d = this.length - t;
                    if ((void 0 === n || n > d) && (n = d), e.length > 0 && (n < 0 || t < 0) || t > this.length) throw RangeError("Attempt to write outside buffer bounds");
                    r || (r = "utf8");
                    for (var p = !1;;) switch (r) {
                        case "hex":
                            return function(e, t, n, r) {
                                n = Number(n) || 0;
                                var a = e.length - n;
                                r ? (r = Number(r)) > a && (r = a) : r = a;
                                var i = t.length;
                                r > i / 2 && (r = i / 2);
                                for (var o = 0; o < r; ++o) {
                                    var u, s = parseInt(t.substr(2 * o, 2), 16);
                                    if ((u = s) != u) break;
                                    e[n + o] = s
                                }
                                return o
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return a = t, i = n, R(k(e, this.length - a), this, a, i);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return o = t, u = n, R(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, o, u);
                        case "base64":
                            return s = t, l = n, R(x(e), this, s, l);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return c = t, f = n, R(function(e, t) {
                                for (var n, r, a = [], i = 0; i < e.length && !((t -= 2) < 0); ++i) r = (n = e.charCodeAt(i)) >> 8, a.push(n % 256), a.push(r);
                                return a
                            }(e, this.length - c), this, c, f);
                        default:
                            if (p) throw TypeError("Unknown encoding: " + r);
                            r = ("" + r).toLowerCase(), p = !0
                    }
                }, l.prototype.toJSON = function() {
                    return {
                        type: "Buffer",
                        data: Array.prototype.slice.call(this._arr || this, 0)
                    }
                }, l.prototype.slice = function(e, t) {
                    var n = this.length;
                    e = ~~e, t = void 0 === t ? n : ~~t, e < 0 ? (e += n) < 0 && (e = 0) : e > n && (e = n), t < 0 ? (t += n) < 0 && (t = 0) : t > n && (t = n), t < e && (t = e);
                    var r = this.subarray(e, t);
                    return Object.setPrototypeOf(r, l.prototype), r
                }, l.prototype.readUintLE = l.prototype.readUIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e], a = 1, i = 0; ++i < t && (a *= 256);) r += this[e + i] * a;
                    return r
                }, l.prototype.readUintBE = l.prototype.readUIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e + --t], a = 1; t > 0 && (a *= 256);) r += this[e + --t] * a;
                    return r
                }, l.prototype.readUint8 = l.prototype.readUInt8 = function(e, t) {
                    return e >>>= 0, t || S(e, 1, this.length), this[e]
                }, l.prototype.readUint16LE = l.prototype.readUInt16LE = function(e, t) {
                    return e >>>= 0, t || S(e, 2, this.length), this[e] | this[e + 1] << 8
                }, l.prototype.readUint16BE = l.prototype.readUInt16BE = function(e, t) {
                    return e >>>= 0, t || S(e, 2, this.length), this[e] << 8 | this[e + 1]
                }, l.prototype.readUint32LE = l.prototype.readUInt32LE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), (this[e] | this[e + 1] << 8 | this[e + 2] << 16) + 0x1000000 * this[e + 3]
                }, l.prototype.readUint32BE = l.prototype.readUInt32BE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), 0x1000000 * this[e] + (this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3])
                }, l.prototype.readIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e], a = 1, i = 0; ++i < t && (a *= 256);) r += this[e + i] * a;
                    return r >= (a *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, l.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = t, a = 1, i = this[e + --r]; r > 0 && (a *= 256);) i += this[e + --r] * a;
                    return i >= (a *= 128) && (i -= Math.pow(2, 8 * t)), i
                }, l.prototype.readInt8 = function(e, t) {
                    return (e >>>= 0, t || S(e, 1, this.length), 128 & this[e]) ? -((255 - this[e] + 1) * 1) : this[e]
                }, l.prototype.readInt16LE = function(e, t) {
                    e >>>= 0, t || S(e, 2, this.length);
                    var n = this[e] | this[e + 1] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, l.prototype.readInt16BE = function(e, t) {
                    e >>>= 0, t || S(e, 2, this.length);
                    var n = this[e + 1] | this[e] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, l.prototype.readInt32LE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), this[e] | this[e + 1] << 8 | this[e + 2] << 16 | this[e + 3] << 24
                }, l.prototype.readInt32BE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), this[e] << 24 | this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3]
                }, l.prototype.readFloatLE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), o.read(this, e, !0, 23, 4)
                }, l.prototype.readFloatBE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), o.read(this, e, !1, 23, 4)
                }, l.prototype.readDoubleLE = function(e, t) {
                    return e >>>= 0, t || S(e, 8, this.length), o.read(this, e, !0, 52, 8)
                }, l.prototype.readDoubleBE = function(e, t) {
                    return e >>>= 0, t || S(e, 8, this.length), o.read(this, e, !1, 52, 8)
                }, l.prototype.writeUintLE = l.prototype.writeUIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var a = Math.pow(2, 8 * n) - 1;
                        w(this, e, t, n, a, 0)
                    }
                    var i = 1,
                        o = 0;
                    for (this[t] = 255 & e; ++o < n && (i *= 256);) this[t + o] = e / i & 255;
                    return t + n
                }, l.prototype.writeUintBE = l.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var a = Math.pow(2, 8 * n) - 1;
                        w(this, e, t, n, a, 0)
                    }
                    var i = n - 1,
                        o = 1;
                    for (this[t + i] = 255 & e; --i >= 0 && (o *= 256);) this[t + i] = e / o & 255;
                    return t + n
                }, l.prototype.writeUint8 = l.prototype.writeUInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 1, 255, 0), this[t] = 255 & e, t + 1
                }, l.prototype.writeUint16LE = l.prototype.writeUInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 2, 65535, 0), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, l.prototype.writeUint16BE = l.prototype.writeUInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 2, 65535, 0), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, l.prototype.writeUint32LE = l.prototype.writeUInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 4, 0xffffffff, 0), this[t + 3] = e >>> 24, this[t + 2] = e >>> 16, this[t + 1] = e >>> 8, this[t] = 255 & e, t + 4
                }, l.prototype.writeUint32BE = l.prototype.writeUInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 4, 0xffffffff, 0), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, l.prototype.writeIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var a = Math.pow(2, 8 * n - 1);
                        w(this, e, t, n, a - 1, -a)
                    }
                    var i = 0,
                        o = 1,
                        u = 0;
                    for (this[t] = 255 & e; ++i < n && (o *= 256);) e < 0 && 0 === u && 0 !== this[t + i - 1] && (u = 1), this[t + i] = (e / o | 0) - u & 255;
                    return t + n
                }, l.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var a = Math.pow(2, 8 * n - 1);
                        w(this, e, t, n, a - 1, -a)
                    }
                    var i = n - 1,
                        o = 1,
                        u = 0;
                    for (this[t + i] = 255 & e; --i >= 0 && (o *= 256);) e < 0 && 0 === u && 0 !== this[t + i + 1] && (u = 1), this[t + i] = (e / o | 0) - u & 255;
                    return t + n
                }, l.prototype.writeInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 1, 127, -128), e < 0 && (e = 255 + e + 1), this[t] = 255 & e, t + 1
                }, l.prototype.writeInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 2, 32767, -32768), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, l.prototype.writeInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 2, 32767, -32768), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, l.prototype.writeInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 4, 0x7fffffff, -0x80000000), this[t] = 255 & e, this[t + 1] = e >>> 8, this[t + 2] = e >>> 16, this[t + 3] = e >>> 24, t + 4
                }, l.prototype.writeInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || w(this, e, t, 4, 0x7fffffff, -0x80000000), e < 0 && (e = 0xffffffff + e + 1), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, l.prototype.writeFloatLE = function(e, t, n) {
                    return I(this, e, t, !0, n)
                }, l.prototype.writeFloatBE = function(e, t, n) {
                    return I(this, e, t, !1, n)
                }, l.prototype.writeDoubleLE = function(e, t, n) {
                    return N(this, e, t, !0, n)
                }, l.prototype.writeDoubleBE = function(e, t, n) {
                    return N(this, e, t, !1, n)
                }, l.prototype.copy = function(e, t, n, r) {
                    if (!l.isBuffer(e)) throw TypeError("argument should be a Buffer");
                    if (n || (n = 0), r || 0 === r || (r = this.length), t >= e.length && (t = e.length), t || (t = 0), r > 0 && r < n && (r = n), r === n || 0 === e.length || 0 === this.length) return 0;
                    if (t < 0) throw RangeError("targetStart out of bounds");
                    if (n < 0 || n >= this.length) throw RangeError("Index out of range");
                    if (r < 0) throw RangeError("sourceEnd out of bounds");
                    r > this.length && (r = this.length), e.length - t < r - n && (r = e.length - t + n);
                    var a = r - n;
                    return this === e && "function" == typeof Uint8Array.prototype.copyWithin ? this.copyWithin(t, n, r) : Uint8Array.prototype.set.call(e, this.subarray(n, r), t), a
                }, l.prototype.fill = function(e, t, n, r) {
                    if ("string" == typeof e) {
                        if ("string" == typeof t ? (r = t, t = 0, n = this.length) : "string" == typeof n && (r = n, n = this.length), void 0 !== r && "string" != typeof r) throw TypeError("encoding must be a string");
                        if ("string" == typeof r && !l.isEncoding(r)) throw TypeError("Unknown encoding: " + r);
                        if (1 === e.length) {
                            var a, i = e.charCodeAt(0);
                            ("utf8" === r && i < 128 || "latin1" === r) && (e = i)
                        }
                    } else "number" == typeof e ? e &= 255 : "boolean" == typeof e && (e = Number(e));
                    if (t < 0 || this.length < t || this.length < n) throw RangeError("Out of range index");
                    if (n <= t) return this;
                    if (t >>>= 0, n = void 0 === n ? this.length : n >>> 0, e || (e = 0), "number" == typeof e)
                        for (a = t; a < n; ++a) this[a] = e;
                    else {
                        var o = l.isBuffer(e) ? e : l.from(e, r),
                            u = o.length;
                        if (0 === u) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (a = 0; a < n - t; ++a) this[a + t] = o[a % u]
                    }
                    return this
                };
                var A = /[^+/0-9A-Za-z-_]/g;

                function k(e, t) {
                    t = t || 1 / 0;
                    for (var n, r = e.length, a = null, i = [], o = 0; o < r; ++o) {
                        if ((n = e.charCodeAt(o)) > 55295 && n < 57344) {
                            if (!a) {
                                if (n > 56319 || o + 1 === r) {
                                    (t -= 3) > -1 && i.push(239, 191, 189);
                                    continue
                                }
                                a = n;
                                continue
                            }
                            if (n < 56320) {
                                (t -= 3) > -1 && i.push(239, 191, 189), a = n;
                                continue
                            }
                            n = (a - 55296 << 10 | n - 56320) + 65536
                        } else a && (t -= 3) > -1 && i.push(239, 191, 189);
                        if (a = null, n < 128) {
                            if ((t -= 1) < 0) break;
                            i.push(n)
                        } else if (n < 2048) {
                            if ((t -= 2) < 0) break;
                            i.push(n >> 6 | 192, 63 & n | 128)
                        } else if (n < 65536) {
                            if ((t -= 3) < 0) break;
                            i.push(n >> 12 | 224, n >> 6 & 63 | 128, 63 & n | 128)
                        } else if (n < 1114112) {
                            if ((t -= 4) < 0) break;
                            i.push(n >> 18 | 240, n >> 12 & 63 | 128, n >> 6 & 63 | 128, 63 & n | 128)
                        } else throw Error("Invalid code point")
                    }
                    return i
                }

                function x(e) {
                    return i.toByteArray(function(e) {
                        if ((e = (e = e.split("=")[0]).trim().replace(A, "")).length < 2) return "";
                        for (; e.length % 4 != 0;) e += "=";
                        return e
                    }(e))
                }

                function R(e, t, n, r) {
                    for (var a = 0; a < r && !(a + n >= t.length) && !(a >= e.length); ++a) t[a + n] = e[a];
                    return a
                }

                function O(e, t) {
                    return r._(e, t) || null != e && null != e.constructor && null != e.constructor.name && e.constructor.name === t.name
                }
                var V = function() {
                    for (var e = "0123456789abcdef", t = Array(256), n = 0; n < 16; ++n)
                        for (var r = 16 * n, a = 0; a < 16; ++a) t[r + a] = e[n] + e[a];
                    return t
                }()
            },
            619: function(e, t) {
                /*! ieee754. BSD-3-Clause License. Feross Aboukhadijeh <https://feross.org/opensource> */
                t.read = function(e, t, n, r, a) {
                    var i, o, u = 8 * a - r - 1,
                        s = (1 << u) - 1,
                        l = s >> 1,
                        c = -7,
                        f = n ? a - 1 : 0,
                        d = n ? -1 : 1,
                        p = e[t + f];
                    for (f += d, i = p & (1 << -c) - 1, p >>= -c, c += u; c > 0; i = 256 * i + e[t + f], f += d, c -= 8);
                    for (o = i & (1 << -c) - 1, i >>= -c, c += r; c > 0; o = 256 * o + e[t + f], f += d, c -= 8);
                    if (0 === i) i = 1 - l;
                    else {
                        if (i === s) return o ? NaN : 1 / 0 * (p ? -1 : 1);
                        o += Math.pow(2, r), i -= l
                    }
                    return (p ? -1 : 1) * o * Math.pow(2, i - r)
                }, t.write = function(e, t, n, r, a, i) {
                    var o, u, s, l = 8 * i - a - 1,
                        c = (1 << l) - 1,
                        f = c >> 1,
                        d = 5960464477539062e-23 * (23 === a),
                        p = r ? 0 : i - 1,
                        v = r ? 1 : -1,
                        m = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (u = +!!isNaN(t), o = c) : (o = Math.floor(Math.log(t) / Math.LN2), t * (s = Math.pow(2, -o)) < 1 && (o--, s *= 2), o + f >= 1 ? t += d / s : t += d * Math.pow(2, 1 - f), t * s >= 2 && (o++, s /= 2), o + f >= c ? (u = 0, o = c) : o + f >= 1 ? (u = (t * s - 1) * Math.pow(2, a), o += f) : (u = t * Math.pow(2, f - 1) * Math.pow(2, a), o = 0)); a >= 8; e[n + p] = 255 & u, p += v, u /= 256, a -= 8);
                    for (o = o << a | u, l += a; l > 0; e[n + p] = 255 & o, p += v, o /= 256, l -= 8);
                    e[n + p - v] |= 128 * m
                }
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, a, i = {
                        exports: {}
                    },
                    o = i.exports = {};

                function u() {
                    throw Error("setTimeout has not been defined")
                }

                function s() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    n = "function" == typeof setTimeout ? setTimeout : u
                } catch (e) {
                    n = u
                }
                try {
                    r = "function" == typeof clearTimeout ? clearTimeout : s
                } catch (e) {
                    r = s
                }

                function l(e) {
                    if (n === setTimeout) return setTimeout(e, 0);
                    if ((n === u || !n) && setTimeout) return n = setTimeout, setTimeout(e, 0);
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
                var c = [],
                    f = !1,
                    d = -1;

                function p() {
                    f && a && (f = !1, a.length ? c = a.concat(c) : d = -1, c.length && v())
                }

                function v() {
                    if (!f) {
                        var e = l(p);
                        f = !0;
                        for (var t = c.length; t;) {
                            for (a = c, c = []; ++d < t;) a && a[d].run();
                            d = -1, t = c.length
                        }
                        a = null, f = !1,
                            function(e) {
                                if (r === clearTimeout) return clearTimeout(e);
                                if ((r === s || !r) && clearTimeout) return r = clearTimeout, clearTimeout(e);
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

                function h() {}

                function y() {}
                o.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    c.push(new m(e, t)), 1 !== c.length || f || l(v)
                }, m.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, o.title = "browser", o.browser = !0, o.env = {}, o.argv = [], o.version = "", o.versions = {}, o.on = h, o.addListener = h, o.once = h, o.off = h, o.removeListener = h, o.removeAllListeners = h, o.emit = h, o.prependListener = h, o.prependOnceListener = h, o.listeners = function(e) {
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
                var g = i.exports.browser,
                    b = i.exports.binding,
                    _ = {},
                    E = "browser",
                    S = "browser",
                    w = "browser",
                    T = [],
                    I = {
                        nextTick: i.exports.nextTick,
                        title: i.exports.title,
                        browser: g,
                        env: i.exports.env,
                        argv: i.exports.argv,
                        version: i.exports.version,
                        versions: i.exports.versions,
                        on: i.exports.on,
                        addListener: i.exports.addListener,
                        once: i.exports.once,
                        off: i.exports.off,
                        removeListener: i.exports.removeListener,
                        removeAllListeners: i.exports.removeAllListeners,
                        emit: i.exports.emit,
                        emitWarning: y,
                        prependListener: i.exports.prependListener,
                        prependOnceListener: i.exports.prependOnceListener,
                        listeners: i.exports.listeners,
                        binding: b,
                        cwd: i.exports.cwd,
                        chdir: i.exports.chdir,
                        umask: i.exports.umask,
                        exit: y,
                        pid: 1,
                        features: _,
                        kill: y,
                        dlopen: y,
                        uptime: y,
                        memoryUsage: y,
                        uvCounters: y,
                        platform: E,
                        arch: S,
                        execPath: w,
                        execArgv: T
                    };
                t.addListener = i.exports.addListener, t.arch = S, t.argv = i.exports.argv, t.binding = b, t.browser = g, t.chdir = i.exports.chdir, t.cwd = i.exports.cwd, t.default = I, t.dlopen = y, t.emit = i.exports.emit, t.emitWarning = y, t.env = i.exports.env, t.execArgv = T, t.execPath = w, t.exit = y, t.features = _, t.kill = y, t.listeners = i.exports.listeners, t.memoryUsage = y, t.nextTick = i.exports.nextTick, t.off = i.exports.off, t.on = i.exports.on, t.once = i.exports.once, t.pid = 1, t.platform = E, t.prependListener = i.exports.prependListener, t.prependOnceListener = i.exports.prependOnceListener, t.removeAllListeners = i.exports.removeAllListeners, t.removeListener = i.exports.removeListener, t.title = i.exports.title, t.umask = i.exports.umask, t.uptime = y, t.uvCounters = y, t.version = i.exports.version, t.versions = i.exports.versions, e.exports = I
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    a = n(844),
                    i = void 0 !== r,
                    o = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    u = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function s(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : a._(t)) === "object" && (n = t, t = void 0), i && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var s = JSON.parse(e, t);
                    if (null === s || (void 0 === s ? "undefined" : a._(s)) !== "object") return s;
                    var c = n && n.protoAction || "error",
                        f = n && n.constructorAction || "error";
                    if ("ignore" === c && "ignore" === f) return s;
                    if ("ignore" !== c && "ignore" !== f) {
                        if (!1 === o.test(e) && !1 === u.test(e)) return s
                    } else if ("ignore" !== c && "ignore" === f) {
                        if (!1 === o.test(e)) return s
                    } else if (!1 === u.test(e)) return s;
                    return l(s, {
                        protoAction: c,
                        constructorAction: f,
                        safe: n && n.safe
                    })
                }

                function l(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, i = t.constructorAction, o = void 0 === i ? "error" : i, u = t.safe, s = [e]; s.length;) {
                        var l = s;
                        s = [];
                        var c = !0,
                            f = !1,
                            d = void 0;
                        try {
                            for (var p, v = l[Symbol.iterator](); !(c = (p = v.next()).done); c = !0) {
                                var m = p.value;
                                if ("ignore" !== r && Object.prototype.hasOwnProperty.call(m, "__proto__")) {
                                    if (!0 === u) return null;
                                    if ("error" === r) throw SyntaxError("Object contains forbidden prototype property");
                                    delete m.__proto__
                                }
                                if ("ignore" !== o && Object.prototype.hasOwnProperty.call(m, "constructor") && null !== m.constructor && "object" === a._(m.constructor) && Object.prototype.hasOwnProperty.call(m.constructor, "prototype")) {
                                    if (!0 === u) return null;
                                    if ("error" === o) throw SyntaxError("Object contains forbidden prototype property");
                                    delete m.constructor
                                }
                                for (var h in m) {
                                    var y = m[h];
                                    y && (void 0 === y ? "undefined" : a._(y)) === "object" && s.push(y)
                                }
                            }
                        } catch (e) {
                            f = !0, d = e
                        } finally {
                            try {
                                c || null == v.return || v.return()
                            } finally {
                                if (f) throw d
                            }
                        }
                    }
                    return e
                }

                function c(e, t, n) {
                    var r = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return s(e, t, n)
                    } finally {
                        Error.stackTraceLimit = r
                    }
                }
                e.exports = c, e.exports.default = c, e.exports.parse = c, e.exports.safeParse = function(e, t) {
                    var n = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return s(e, t, {
                            safe: !0
                        })
                    } catch (e) {
                        return
                    } finally {
                        Error.stackTraceLimit = n
                    }
                }, e.exports.scan = l
            }
        },
        t = {};

    function n(r) {
        var a = t[r];
        if (void 0 !== a) return a.exports;
        var i = t[r] = {
            id: r,
            loaded: !1,
            exports: {}
        };
        return e[r](i, i.exports, n), i.loaded = !0, i.exports
    }
    n.n = function(e) {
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
        }, n.hmd = function(e) {
            return (e = Object.create(e)).children || (e.children = []), Object.defineProperty(e, "exports", {
                enumerable: !0,
                set: function() {
                    throw Error("ES Modules may not assign module.exports or exports.*, Use ESM export syntax, instead: " + e.id)
                }
            }), e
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
        }, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";
            var e, t, r, a, i, o, u, s, l, c, f, d, p, v, m, h, y, g, b, _, E, S, w, T, I, N, A, k, x, R, O, V, C, Z, L, B, F, P, U, X, W, D, Y, G, j, M, z, J, K, H, Q, q, $, ee, et, en, er, ea, ei, eo, eu, es, el, ec, ef, ed, ep, ev, em, eh, ey, eg, eb, e_, eE, eS, ew, eT, eI, eN, eA, ek, ex, eR, eO, eV, eC, eZ, eL, eB, eF, eP, eU, eX, eW, eD, eY, eG, ej, eM, ez, eJ, eK, eH, eQ, eq, e$, e0, e1, e2, e3, e5, e9, e4, e8, e6, e7 = n(784);

            function te(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function tt(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function tn(e, t) {
                if (e) {
                    if ("string" == typeof e) return te(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return te(e, t)
                }
            }

            function tr(e) {
                return function(e) {
                    if (Array.isArray(e)) return te(e)
                }(e) || tt(e) || tn(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            var ta = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
                ti = "10.50.0",
                to = globalThis;

            function tu() {
                return ts(to), to
            }

            function ts(e) {
                var t = e.__SENTRY__ = e.__SENTRY__ || {};
                return t.version = t.version || ti, t[ti] = t[ti] || {}
            }

            function tl(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : to,
                    r = n.__SENTRY__ = n.__SENTRY__ || {},
                    a = r[ti] = r[ti] || {};
                return a[e] || (a[e] = t())
            }
            var tc = ["debug", "info", "warn", "error", "log", "assert", "trace"],
                tf = {};

            function td(e) {
                if (!("console" in to)) return e();
                var t = to.console,
                    n = {},
                    r = Object.keys(tf);
                r.forEach(function(e) {
                    var r = tf[e];
                    n[e] = t[e], t[e] = r
                });
                try {
                    return e()
                } finally {
                    r.forEach(function(e) {
                        t[e] = n[e]
                    })
                }
            }

            function tp() {
                return tm().enabled
            }

            function tv(e) {
                for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; r < t; r++) n[r - 1] = arguments[r];
                ta && tp() && td(function() {
                    var t;
                    (t = to.console)[e].apply(t, ["".concat("Sentry Logger ", "[").concat(e, "]:")].concat(tr(n)))
                })
            }

            function tm() {
                return ta ? tl("loggerSettings", function() {
                    return {
                        enabled: !1
                    }
                }) : {
                    enabled: !1
                }
            }
            var th = {
                    enable: function() {
                        tm().enabled = !0
                    },
                    disable: function() {
                        tm().enabled = !1
                    },
                    isEnabled: tp,
                    log: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        tv.apply(void 0, ["log"].concat(tr(t)))
                    },
                    warn: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        tv.apply(void 0, ["warn"].concat(tr(t)))
                    },
                    error: function() {
                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                        tv.apply(void 0, ["error"].concat(tr(t)))
                    }
                },
                ty = [];

            function tg(e, t) {
                var n = !0,
                    r = !1,
                    a = void 0;
                try {
                    for (var i, o = t[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                        var u = i.value;
                        (null == u ? void 0 : u.afterAllSetup) && u.afterAllSetup(e)
                    }
                } catch (e) {
                    r = !0, a = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw a
                    }
                }
            }

            function tb(e, t, n) {
                if (n[t.name]) {
                    ta && th.log("Integration skipped because it was already installed: ".concat(t.name));
                    return
                }
                if (n[t.name] = t, ty.includes(t.name) || "function" != typeof t.setupOnce || (t.setupOnce(), ty.push(t.name)), t.setup && "function" == typeof t.setup && t.setup(e), "function" == typeof t.preprocessEvent) {
                    var r = t.preprocessEvent.bind(t);
                    e.on("preprocessEvent", function(t, n) {
                        return r(t, n, e)
                    })
                }
                if ("function" == typeof t.processEvent) {
                    var a = t.processEvent.bind(t),
                        i = Object.assign(function(t, n) {
                            return a(t, n, e)
                        }, {
                            id: t.name
                        });
                    e.addEventProcessor(i)
                } ["processSpan", "processSegmentSpan"].forEach(function(n) {
                    var r = t[n];
                    "function" == typeof r && e.on(n, function(n) {
                        return r.call(t, n, e)
                    })
                }), ta && th.log("Integration installed: ".concat(t.name))
            }

            function t_(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function tE(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        t_(e, t, n[t])
                    })
                }
                return e
            }

            function tS(e, t) {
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
            var tw = /\(error: (.*)\)/,
                tT = /captureMessage|captureException/;

            function tI() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t.sort(function(e, t) {
                    return e[0] - t[0]
                }).map(function(e) {
                    return e[1]
                });
                return function(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0, n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 0, a = [], i = e.split("\n"), o = t; o < i.length; o++) {
                        var u = i[o];
                        u.length > 1024 && (u = u.slice(0, 1024));
                        var s = tw.test(u) ? u.replace(tw, "$1") : u;
                        if (!s.includes("Error: ")) {
                            var l = !0,
                                c = !1,
                                f = void 0;
                            try {
                                for (var d, p = r[Symbol.iterator](); !(l = (d = p.next()).done); l = !0) {
                                    var v = (0, d.value)(s);
                                    if (v) {
                                        a.push(v);
                                        break
                                    }
                                }
                            } catch (e) {
                                c = !0, f = e
                            } finally {
                                try {
                                    l || null == p.return || p.return()
                                } finally {
                                    if (c) throw f
                                }
                            }
                            if (a.length >= 50 + n) break
                        }
                    }
                    var m = a.slice(n);
                    if (!m.length) return [];
                    var h = Array.from(m);
                    return /sentryWrapped/.test(tN(h).function || "") && h.pop(), h.reverse(), tT.test(tN(h).function || "") && (h.pop(), tT.test(tN(h).function || "") && h.pop()), h.slice(0, 50).map(function(e) {
                        return tS(tE({}, e), {
                            filename: e.filename || tN(h).filename,
                            function: e.function || "?"
                        })
                    })
                }
            }

            function tN(e) {
                return e[e.length - 1] || {}
            }
            var tA = "<anonymous>";

            function tk(e) {
                try {
                    if (!e || "function" != typeof e) return tA;
                    return e.name || tA
                } catch (e) {
                    return tA
                }
            }

            function tx(e) {
                var t = e.exception;
                if (t) {
                    var n = [];
                    try {
                        return t.values.forEach(function(e) {
                            e.stacktrace.frames && n.push.apply(n, tr(e.stacktrace.frames))
                        }), n
                    } catch (e) {}
                }
            }

            function tR(e) {
                return "__v_isVNode" in e && e.__v_isVNode ? "[VueVNode]" : "[VueViewModel]"
            }
            var tO = function() {
                var e;
                return {
                    name: "Dedupe",
                    processEvent: function(t) {
                        if (t.type) return t;
                        try {
                            var n, r, a, i, o, u, s, l, c, f;
                            if (n = t, (r = e) && (a = n, i = r, o = a.message, u = i.message, (o || u) && (!o || u) && (o || !u) && o === u && tC(a, i) && tV(a, i) && 1 || (s = n, l = r, c = tZ(l), f = tZ(s), c && f && c.type === f.type && c.value === f.value && tC(s, l) && tV(s, l)))) return ta && th.warn("Event dropped due to being a duplicate of previously captured event."), null
                        } catch (e) {}
                        return e = t
                    }
                }
            };

            function tV(e, t) {
                var n = tx(e),
                    r = tx(t);
                if (!n && !r) return !0;
                if (n && !r || !n && r || r.length !== n.length) return !1;
                for (var a = 0; a < r.length; a++) {
                    var i = r[a],
                        o = n[a];
                    if (i.filename !== o.filename || i.lineno !== o.lineno || i.colno !== o.colno || i.function !== o.function) return !1
                }
                return !0
            }

            function tC(e, t) {
                var n = e.fingerprint,
                    r = t.fingerprint;
                if (!n && !r) return !0;
                if (n && !r || !n && r) return !1;
                try {
                    return n.join("") === r.join("")
                } catch (e) {
                    return !1
                }
            }

            function tZ(e) {
                var t, n;
                return null == (n = e.exception) || null == (t = n.values) ? void 0 : t[0]
            }

            function tL(e) {
                if (Array.isArray(e)) return e
            }

            function tB() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function tF(e, t) {
                return tL(e) || function(e, t) {
                    var n, r, a = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != a) {
                        var i = [],
                            o = !0,
                            u = !1;
                        try {
                            for (a = a.call(e); !(o = (n = a.next()).done) && (i.push(n.value), !t || i.length !== t); o = !0);
                        } catch (e) {
                            u = !0, r = e
                        } finally {
                            try {
                                o || null == a.return || a.return()
                            } finally {
                                if (u) throw r
                            }
                        }
                        return i
                    }
                }(e, t) || tn(e, t) || tB()
            }

            function tP(e, t) {
                if (!(0, e7._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function tU(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function tX(e, t, n) {
                return t && tU(e.prototype, t), n && tU(e, n), e
            }
            var tW = n(844),
                tD = Object.prototype.toString;

            function tY(e) {
                switch (tD.call(e)) {
                    case "[object Error]":
                    case "[object Exception]":
                    case "[object DOMException]":
                    case "[object WebAssembly.Exception]":
                        return !0;
                    default:
                        return t$(e, Error)
                }
            }

            function tG(e, t) {
                return tD.call(e) === "[object ".concat(t, "]")
            }

            function tj(e) {
                return tG(e, "ErrorEvent")
            }

            function tM(e) {
                return tG(e, "DOMError")
            }

            function tz(e) {
                return tG(e, "String")
            }

            function tJ(e) {
                return (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && null !== e && "__sentry_template_string__" in e && "__sentry_template_values__" in e
            }

            function tK(e) {
                return null === e || tJ(e) || (void 0 === e ? "undefined" : (0, tW._)(e)) !== "object" && "function" != typeof e
            }

            function tH(e) {
                return tG(e, "Object")
            }

            function tQ(e) {
                return "u" > typeof Event && t$(e, Event)
            }

            function tq(e) {
                return !!((null == e ? void 0 : e.then) && "function" == typeof e.then)
            }

            function t$(e, t) {
                try {
                    return (0, e7._)(e, t)
                } catch (e) {
                    return !1
                }
            }

            function t0(e) {
                return !!((void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && null !== e && (e.__isVue || e._isVue || e.__v_isVNode))
            }

            function t1(e) {
                return "u" > typeof Request && t$(e, Request)
            }

            function t2(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                if (!e) return "<unknown>";
                try {
                    for (var n, r = e, a = [], i = 0, o = 0, u = Array.isArray(t) ? t : t.keyAttrs, s = !Array.isArray(t) && t.maxStringLength || 80; r && i++ < 5 && (n = function(e, t) {
                            var n = [];
                            if (!(null == e ? void 0 : e.tagName)) return "";
                            if (to.HTMLElement && (0, e7._)(e, HTMLElement) && e.dataset) {
                                if (e.dataset.sentryComponent) return e.dataset.sentryComponent;
                                if (e.dataset.sentryElement) return e.dataset.sentryElement
                            }
                            n.push(e.tagName.toLowerCase());
                            var r = (null == t ? void 0 : t.length) ? t.filter(function(t) {
                                return e.getAttribute(t)
                            }).map(function(t) {
                                return [t, e.getAttribute(t)]
                            }) : null;
                            if (null == r ? void 0 : r.length) r.forEach(function(e) {
                                n.push("[".concat(e[0], '="').concat(e[1], '"]'))
                            });
                            else {
                                e.id && n.push("#".concat(e.id));
                                var a = e.className;
                                if (a && tz(a)) {
                                    var i = a.split(/\s+/),
                                        o = !0,
                                        u = !1,
                                        s = void 0;
                                    try {
                                        for (var l, c = i[Symbol.iterator](); !(o = (l = c.next()).done); o = !0) {
                                            var f = l.value;
                                            n.push(".".concat(f))
                                        }
                                    } catch (e) {
                                        u = !0, s = e
                                    } finally {
                                        try {
                                            o || null == c.return || c.return()
                                        } finally {
                                            if (u) throw s
                                        }
                                    }
                                }
                            }
                            for (var d = 0, p = ["aria-label", "type", "name", "title", "alt"]; d < p.length; d++) {
                                var v = p[d],
                                    m = e.getAttribute(v);
                                m && n.push("[".concat(v, '="').concat(m, '"]'))
                            }
                            return n.join("")
                        }(r, u), "html" !== n && (!(i > 1) || !(o + 3 * a.length + n.length >= s)));) a.push(n), o += n.length, r = r.parentNode;
                    return a.reverse().join(" > ")
                } catch (e) {
                    return "<unknown>"
                }
            }

            function t3() {
                try {
                    return to.document.location.href
                } catch (e) {
                    return ""
                }
            }

            function t5(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 5;
                if (!to.HTMLElement) return null;
                for (var n = e, r = 0; r < t && n; r++) {
                    if ((0, e7._)(n, HTMLElement)) {
                        if (n.dataset.sentryComponent) return n.dataset.sentryComponent;
                        if (n.dataset.sentryElement) return n.dataset.sentryElement
                    }
                    n = n.parentNode
                }
                return null
            }

            function t9(e, t, n) {
                if (t in e) {
                    var r = e[t];
                    if ("function" == typeof r) {
                        var a = n(r);
                        "function" == typeof a && t8(a, r);
                        try {
                            e[t] = a
                        } catch (n) {
                            ta && th.log('Failed to replace method "'.concat(t, '" in object'), e)
                        }
                    }
                }
            }

            function t4(e, t, n) {
                try {
                    Object.defineProperty(e, t, {
                        value: n,
                        writable: !0,
                        configurable: !0
                    })
                } catch (n) {
                    ta && th.log('Failed to add non-enumerable property "'.concat(t, '" to object'), e)
                }
            }

            function t8(e, t) {
                try {
                    var n = t.prototype || {};
                    e.prototype = t.prototype = n, t4(e, "__sentry_original__", t)
                } catch (e) {}
            }

            function t6(e) {
                return e.__sentry_original__
            }

            function t7(e) {
                if (tY(e)) return tE({
                    message: e.message,
                    name: e.name,
                    stack: e.stack
                }, nt(e));
                if (!tQ(e)) return e;
                var t = tE({
                    type: e.type,
                    target: ne(e.target),
                    currentTarget: ne(e.currentTarget)
                }, nt(e));
                return "u" > typeof CustomEvent && t$(e, CustomEvent) && (t.detail = e.detail), t
            }

            function ne(e) {
                try {
                    return "u" > typeof Element && t$(e, Element) ? t2(e) : Object.prototype.toString.call(e)
                } catch (e) {
                    return "<unknown>"
                }
            }

            function nt(e) {
                return (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && null !== e ? Object.fromEntries(Object.entries(e)) : {}
            }

            function nn(e) {
                if (void 0 !== ec) return ec ? ec(e) : e();
                var t = Symbol.for("__SENTRY_SAFE_RANDOM_ID_WRAPPER__");
                return t in to && "function" == typeof to[t] ? (ec = to[t])(e) : (ec = null, e())
            }

            function nr() {
                return nn(function() {
                    return Math.random()
                })
            }

            function na() {
                return nn(function() {
                    return Date.now()
                })
            }

            function ni() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : to.crypto || to.msCrypto;
                try {
                    if (null == e ? void 0 : e.randomUUID) return nn(function() {
                        return e.randomUUID()
                    }).replace(/-/g, "")
                } catch (e) {}
                return ef || (ef = "10000000100040008000100000000000"), ef.replace(/[018]/g, function(e) {
                    return (e ^ (15 & 16 * nr()) >> e / 4).toString(16)
                })
            }

            function no(e) {
                var t, n;
                return null == (n = e.exception) || null == (t = n.values) ? void 0 : t[0]
            }

            function nu(e) {
                var t = e.message,
                    n = e.event_id;
                if (t) return t;
                var r = no(e);
                return r ? r.type && r.value ? "".concat(r.type, ": ").concat(r.value) : r.type || r.value || n || "<unknown>" : n || "<unknown>"
            }

            function ns(e, t, n) {
                var r = e.exception = e.exception || {},
                    a = r.values = r.values || [],
                    i = a[0] = a[0] || {};
                i.value || (i.value = t || ""), i.type || (i.type = n || "Error")
            }

            function nl(e, t) {
                var n = no(e);
                if (n) {
                    var r = n.mechanism;
                    if (n.mechanism = tE({}, {
                            type: "generic",
                            handled: !0
                        }, r, t), t && "data" in t) {
                        var a = tE({}, null == r ? void 0 : r.data, t.data);
                        n.mechanism.data = a
                    }
                }
            }

            function nc(e) {
                if (function(e) {
                        try {
                            return e.__sentry_captured__
                        } catch (e) {}
                    }(e)) return !0;
                try {
                    t4(e, "__sentry_captured__", !0)
                } catch (e) {}
                return !1
            }

            function nf() {
                return na() / 1e3
            }

            function nd() {
                return (null != ed ? ed : ed = function() {
                    var e = to.performance;
                    if (!(null == e ? void 0 : e.now) || !e.timeOrigin) return nf;
                    var t = e.timeOrigin;
                    return function() {
                        return (t + nn(function() {
                            return e.now()
                        })) / 1e3
                    }
                }())()
            }
            var np = null;

            function nv() {
                return null === np && (np = function() {
                    var e, t = to.performance;
                    if (null == t ? void 0 : t.now) {
                        var n = nn(function() {
                                return t.now()
                            }),
                            r = na(),
                            a = t.timeOrigin;
                        if ("number" == typeof a && 3e5 > Math.abs(a + n - r)) return a;
                        var i = null == (e = t.timing) ? void 0 : e.navigationStart;
                        return "number" == typeof i && 3e5 > Math.abs(i + n - r) ? i : r - n
                    }
                }()), np
            }

            function nm(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                if (t.user && (!e.ipAddress && t.user.ip_address && (e.ipAddress = t.user.ip_address), e.did || t.did || (e.did = t.user.id || t.user.email || t.user.username)), e.timestamp = t.timestamp || nd(), t.abnormal_mechanism && (e.abnormal_mechanism = t.abnormal_mechanism), t.ignoreDuration && (e.ignoreDuration = t.ignoreDuration), t.sid && (e.sid = 32 === t.sid.length ? t.sid : ni()), void 0 !== t.init && (e.init = t.init), !e.did && t.did && (e.did = "".concat(t.did)), "number" == typeof t.started && (e.started = t.started), e.ignoreDuration) e.duration = void 0;
                else if ("number" == typeof t.duration) e.duration = t.duration;
                else {
                    var n = e.timestamp - e.started;
                    e.duration = n >= 0 ? n : 0
                }
                t.release && (e.release = t.release), t.environment && (e.environment = t.environment), !e.ipAddress && t.ipAddress && (e.ipAddress = t.ipAddress), !e.userAgent && t.userAgent && (e.userAgent = t.userAgent), "number" == typeof t.errors && (e.errors = t.errors), t.status && (e.status = t.status)
            }

            function nh(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 2;
                if (!t || (void 0 === t ? "undefined" : (0, tW._)(t)) !== "object" || n <= 0) return t;
                if (e && 0 === Object.keys(t).length) return e;
                var r = tE({}, e);
                for (var a in t) Object.prototype.hasOwnProperty.call(t, a) && (r[a] = nh(r[a], t[a], n - 1));
                return r
            }

            function ny() {
                return ni().substring(16)
            }
            var ng = "_sentrySpan";

            function nb(e, t) {
                t ? t4(e, ng, t) : delete e[ng]
            }

            function n_(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                return "string" != typeof e || 0 === t || e.length <= t ? e : "".concat(e.slice(0, t), "...")
            }

            function nE(e, t) {
                if (!Array.isArray(e)) return "";
                for (var n = [], r = 0; r < e.length; r++) {
                    var a = e[r];
                    try {
                        t0(a) ? n.push(tR(a)) : n.push(String(a))
                    } catch (e) {
                        n.push("[value cannot be serialized]")
                    }
                }
                return n.join(t)
            }

            function nS(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
                return !!tz(e) && (tG(t, "RegExp") ? t.test(e) : tz(t) ? n ? e === t : e.includes(t) : "function" == typeof t && t(e))
            }

            function nw(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
                return t.some(function(t) {
                    return nS(e, t, n)
                })
            }
            var nT = function() {
                    function e() {
                        tP(this, e), this._notifyingListeners = !1, this._scopeListeners = [], this._eventProcessors = [], this._breadcrumbs = [], this._attachments = [], this._user = {}, this._tags = {}, this._attributes = {}, this._extra = {}, this._contexts = {}, this._sdkProcessingMetadata = {}, this._propagationContext = {
                            traceId: ni(),
                            sampleRand: nr()
                        }
                    }
                    return tX(e, [{
                        key: "clone",
                        value: function() {
                            var t = new e;
                            return t._breadcrumbs = tr(this._breadcrumbs), t._tags = tE({}, this._tags), t._attributes = tE({}, this._attributes), t._extra = tE({}, this._extra), t._contexts = tE({}, this._contexts), this._contexts.flags && (t._contexts.flags = {
                                values: tr(this._contexts.flags.values)
                            }), t._user = this._user, t._level = this._level, t._session = this._session, t._transactionName = this._transactionName, t._fingerprint = this._fingerprint, t._eventProcessors = tr(this._eventProcessors), t._attachments = tr(this._attachments), t._sdkProcessingMetadata = tE({}, this._sdkProcessingMetadata), t._propagationContext = tE({}, this._propagationContext), t._client = this._client, t._lastEventId = this._lastEventId, t._conversationId = this._conversationId, nb(t, this[ng]), t
                        }
                    }, {
                        key: "setClient",
                        value: function(e) {
                            this._client = e
                        }
                    }, {
                        key: "setLastEventId",
                        value: function(e) {
                            this._lastEventId = e
                        }
                    }, {
                        key: "getClient",
                        value: function() {
                            return this._client
                        }
                    }, {
                        key: "lastEventId",
                        value: function() {
                            return this._lastEventId
                        }
                    }, {
                        key: "addScopeListener",
                        value: function(e) {
                            this._scopeListeners.push(e)
                        }
                    }, {
                        key: "addEventProcessor",
                        value: function(e) {
                            return this._eventProcessors.push(e), this
                        }
                    }, {
                        key: "setUser",
                        value: function(e) {
                            return this._user = e || {
                                email: void 0,
                                id: void 0,
                                ip_address: void 0,
                                username: void 0
                            }, this._session && nm(this._session, {
                                user: e
                            }), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getUser",
                        value: function() {
                            return this._user
                        }
                    }, {
                        key: "setConversationId",
                        value: function(e) {
                            return this._conversationId = e || void 0, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTags",
                        value: function(e) {
                            return this._tags = tE({}, this._tags, e), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTag",
                        value: function(e, t) {
                            return this.setTags(t_({}, e, t))
                        }
                    }, {
                        key: "setAttributes",
                        value: function(e) {
                            return this._attributes = tE({}, this._attributes, e), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setAttribute",
                        value: function(e, t) {
                            return this.setAttributes(t_({}, e, t))
                        }
                    }, {
                        key: "removeAttribute",
                        value: function(e) {
                            return e in this._attributes && (delete this._attributes[e], this._notifyScopeListeners()), this
                        }
                    }, {
                        key: "setExtras",
                        value: function(e) {
                            return this._extra = tE({}, this._extra, e), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setExtra",
                        value: function(e, t) {
                            return this._extra = tS(tE({}, this._extra), t_({}, e, t)), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setFingerprint",
                        value: function(e) {
                            return this._fingerprint = e, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setLevel",
                        value: function(e) {
                            return this._level = e, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setTransactionName",
                        value: function(e) {
                            return this._transactionName = e, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setContext",
                        value: function(e, t) {
                            return null === t ? delete this._contexts[e] : this._contexts[e] = t, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "setSession",
                        value: function(e) {
                            return e ? this._session = e : delete this._session, this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getSession",
                        value: function() {
                            return this._session
                        }
                    }, {
                        key: "update",
                        value: function(t) {
                            if (!t) return this;
                            var n = "function" == typeof t ? t(this) : t,
                                r = ((0, e7._)(n, e) ? n.getScopeData() : tH(n) ? t : void 0) || {},
                                a = r.tags,
                                i = r.attributes,
                                o = r.extra,
                                u = r.user,
                                s = r.contexts,
                                l = r.level,
                                c = r.fingerprint,
                                f = void 0 === c ? [] : c,
                                d = r.propagationContext,
                                p = r.conversationId;
                            return this._tags = tE({}, this._tags, a), this._attributes = tE({}, this._attributes, i), this._extra = tE({}, this._extra, o), this._contexts = tE({}, this._contexts, s), u && Object.keys(u).length && (this._user = u), l && (this._level = l), f.length && (this._fingerprint = f), d && (this._propagationContext = d), p && (this._conversationId = p), this
                        }
                    }, {
                        key: "clear",
                        value: function() {
                            return this._breadcrumbs = [], this._tags = {}, this._attributes = {}, this._extra = {}, this._user = {}, this._contexts = {}, this._level = void 0, this._transactionName = void 0, this._fingerprint = void 0, this._session = void 0, this._conversationId = void 0, nb(this, void 0), this._attachments = [], this.setPropagationContext({
                                traceId: ni(),
                                sampleRand: nr()
                            }), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "addBreadcrumb",
                        value: function(e, t) {
                            var n, r = "number" == typeof t ? t : 100;
                            if (r <= 0) return this;
                            var a = tS(tE({
                                timestamp: nf()
                            }, e), {
                                message: e.message ? n_(e.message, 2048) : e.message
                            });
                            return this._breadcrumbs.push(a), this._breadcrumbs.length > r && (this._breadcrumbs = this._breadcrumbs.slice(-r), null == (n = this._client) || n.recordDroppedEvent("buffer_overflow", "log_item")), this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "getLastBreadcrumb",
                        value: function() {
                            return this._breadcrumbs[this._breadcrumbs.length - 1]
                        }
                    }, {
                        key: "clearBreadcrumbs",
                        value: function() {
                            return this._breadcrumbs = [], this._notifyScopeListeners(), this
                        }
                    }, {
                        key: "addAttachment",
                        value: function(e) {
                            return this._attachments.push(e), this
                        }
                    }, {
                        key: "clearAttachments",
                        value: function() {
                            return this._attachments = [], this
                        }
                    }, {
                        key: "getScopeData",
                        value: function() {
                            return {
                                breadcrumbs: this._breadcrumbs,
                                attachments: this._attachments,
                                contexts: this._contexts,
                                tags: this._tags,
                                attributes: this._attributes,
                                extra: this._extra,
                                user: this._user,
                                level: this._level,
                                fingerprint: this._fingerprint || [],
                                eventProcessors: this._eventProcessors,
                                propagationContext: this._propagationContext,
                                sdkProcessingMetadata: this._sdkProcessingMetadata,
                                transactionName: this._transactionName,
                                span: this[ng],
                                conversationId: this._conversationId
                            }
                        }
                    }, {
                        key: "setSDKProcessingMetadata",
                        value: function(e) {
                            return this._sdkProcessingMetadata = nh(this._sdkProcessingMetadata, e, 2), this
                        }
                    }, {
                        key: "setPropagationContext",
                        value: function(e) {
                            return this._propagationContext = e, this
                        }
                    }, {
                        key: "getPropagationContext",
                        value: function() {
                            return this._propagationContext
                        }
                    }, {
                        key: "captureException",
                        value: function(e, t) {
                            var n = (null == t ? void 0 : t.event_id) || ni();
                            if (!this._client) return ta && th.warn("No client configured on scope - will not capture exception!"), n;
                            var r = Error("Sentry syntheticException");
                            return this._client.captureException(e, tS(tE({
                                originalException: e,
                                syntheticException: r
                            }, t), {
                                event_id: n
                            }), this), n
                        }
                    }, {
                        key: "captureMessage",
                        value: function(e, t, n) {
                            var r, a = (null == n ? void 0 : n.event_id) || ni();
                            if (!this._client) return ta && th.warn("No client configured on scope - will not capture message!"), a;
                            var i = null != (r = null == n ? void 0 : n.syntheticException) ? r : Error(e);
                            return this._client.captureMessage(e, t, tS(tE({
                                originalException: e,
                                syntheticException: i
                            }, n), {
                                event_id: a
                            }), this), a
                        }
                    }, {
                        key: "captureEvent",
                        value: function(e, t) {
                            var n = e.event_id || (null == t ? void 0 : t.event_id) || ni();
                            return this._client ? this._client.captureEvent(e, tS(tE({}, t), {
                                event_id: n
                            }), this) : ta && th.warn("No client configured on scope - will not capture event!"), n
                        }
                    }, {
                        key: "_notifyScopeListeners",
                        value: function() {
                            var e = this;
                            this._notifyingListeners || (this._notifyingListeners = !0, this._scopeListeners.forEach(function(t) {
                                t(e)
                            }), this._notifyingListeners = !1)
                        }
                    }]), e
                }(),
                nI = function(e) {
                    return (0, e7._)(e, Promise) && !e[nN]
                },
                nN = Symbol("chained PromiseLike"),
                nA = function(e, t, n) {
                    var r = e.then(function(e) {
                        return t(e), e
                    }, function(e) {
                        throw n(e), e
                    });
                    return nI(r) && nI(e) ? r : nk(e, r)
                },
                nk = function(e, t) {
                    var n = !1;
                    for (var r in e) ! function(r) {
                        if (!(r in t)) {
                            n = !0;
                            var a = e[r];
                            "function" == typeof a ? Object.defineProperty(t, r, {
                                value: function() {
                                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                                    return a.apply(e, n)
                                },
                                enumerable: !0,
                                configurable: !0,
                                writable: !0
                            }) : t[r] = a
                        }
                    }(r);
                    return n && Object.assign(t, t_({}, nN, !0)), t
                },
                nx = function() {
                    function e(t, n) {
                        var r, a;
                        tP(this, e), r = t || new nT, a = n || new nT, this._stack = [{
                            scope: r
                        }], this._isolationScope = a
                    }
                    return tX(e, [{
                        key: "withScope",
                        value: function(e) {
                            var t, n = this,
                                r = this._pushScope();
                            try {
                                t = e(r)
                            } catch (e) {
                                throw this._popScope(), e
                            }
                            return tq(t) ? nA(t, function() {
                                return n._popScope()
                            }, function() {
                                return n._popScope()
                            }) : (this._popScope(), t)
                        }
                    }, {
                        key: "getClient",
                        value: function() {
                            return this.getStackTop().client
                        }
                    }, {
                        key: "getScope",
                        value: function() {
                            return this.getStackTop().scope
                        }
                    }, {
                        key: "getIsolationScope",
                        value: function() {
                            return this._isolationScope
                        }
                    }, {
                        key: "getStackTop",
                        value: function() {
                            return this._stack[this._stack.length - 1]
                        }
                    }, {
                        key: "_pushScope",
                        value: function() {
                            var e = this.getScope().clone();
                            return this._stack.push({
                                client: this.getClient(),
                                scope: e
                            }), e
                        }
                    }, {
                        key: "_popScope",
                        value: function() {
                            return !(this._stack.length <= 1) && !!this._stack.pop()
                        }
                    }]), e
                }();

            function nR() {
                var e = ts(tu());
                return e.stack = e.stack || new nx(tl("defaultCurrentScope", function() {
                    return new nT
                }), tl("defaultIsolationScope", function() {
                    return new nT
                }))
            }

            function nO(e) {
                return nR().withScope(e)
            }

            function nV(e, t) {
                var n = nR();
                return n.withScope(function() {
                    return n.getStackTop().scope = e, t(e)
                })
            }

            function nC(e) {
                return nR().withScope(function() {
                    return e(nR().getIsolationScope())
                })
            }

            function nZ(e) {
                var t = ts(e);
                return t.acs ? t.acs : {
                    withIsolationScope: nC,
                    withScope: nO,
                    withSetScope: nV,
                    withSetIsolationScope: function(e, t) {
                        return nC(t)
                    },
                    getCurrentScope: function() {
                        return nR().getScope()
                    },
                    getIsolationScope: function() {
                        return nR().getIsolationScope()
                    }
                }
            }

            function nL() {
                return nZ(tu()).getCurrentScope()
            }

            function nB() {
                return nZ(tu()).getIsolationScope()
            }

            function nF() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = nZ(tu());
                if (2 === t.length) {
                    var a = tF(t, 2),
                        i = a[0],
                        o = a[1];
                    return i ? r.withSetScope(i, o) : r.withScope(o)
                }
                return r.withScope(t[0])
            }

            function nP() {
                return nL().getClient()
            }

            function nU(e) {
                var t = [];
                e.message && t.push(e.message);
                try {
                    var n = e.exception.values[e.exception.values.length - 1];
                    (null == n ? void 0 : n.value) && (t.push(n.value), n.type && t.push("".concat(n.type, ": ").concat(n.value)))
                } catch (e) {}
                return t
            }
            var nX = [/^Script error\.?$/, /^Javascript error: Script error\.? on line 0$/, /^ResizeObserver loop completed with undelivered notifications.$/, /^Cannot redefine property: googletag$/, /^Can't find variable: gmo$/, /^undefined is not an object \(evaluating 'a\.[A-Z]'\)$/, /can't redefine non-configurable property "solana"/, /vv\(\)\.getRestrictions is not a function/, /Can't find variable: _AutofillCallbackHandler/, /Object Not Found Matching Id:\d+, MethodName:simulateEvent/, /^Java exception was raised during method invocation$/],
                nW = function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return {
                        name: "EventFilters",
                        setup: function(n) {
                            e = nY(t, n.getOptions())
                        },
                        processEvent: function(n, r, a) {
                            return e || (e = nY(t, a.getOptions())), ! function(e, t) {
                                if (e.type) {
                                    if ("transaction" === e.type && function(e, t) {
                                            if (!(null == t ? void 0 : t.length)) return !1;
                                            var n = e.transaction;
                                            return !!n && nw(n, t)
                                        }(e, t.ignoreTransactions)) return ta && th.warn("Event dropped due to being matched by `ignoreTransactions` option.\nEvent: ".concat(nu(e))), !0
                                } else {
                                    var n, r, a, i, o;
                                    if (n = e, (null == (r = t.ignoreErrors) ? void 0 : r.length) && nU(n).some(function(e) {
                                            return nw(e, r)
                                        })) return ta && th.warn("Event dropped due to being matched by `ignoreErrors` option.\nEvent: ".concat(nu(e))), !0;
                                    if ((null == (o = (a = e).exception) || null == (i = o.values) ? void 0 : i.length) && !a.message && !a.exception.values.some(function(e) {
                                            return e.stacktrace || e.type && "Error" !== e.type || e.value
                                        })) return ta && th.warn("Event dropped due to not having an error message, error type or stacktrace.\nEvent: ".concat(nu(e))), !0;
                                    if (function(e, t) {
                                            if (!(null == t ? void 0 : t.length)) return !1;
                                            var n = nG(e);
                                            return !!n && nw(n, t)
                                        }(e, t.denyUrls)) return ta && th.warn("Event dropped due to being matched by `denyUrls` option.\nEvent: ".concat(nu(e), ".\nUrl: ").concat(nG(e))), !0;
                                    if (! function(e, t) {
                                            if (!(null == t ? void 0 : t.length)) return !0;
                                            var n = nG(e);
                                            return !n || nw(n, t)
                                        }(e, t.allowUrls)) return ta && th.warn("Event dropped due to not being matched by `allowUrls` option.\nEvent: ".concat(nu(e), ".\nUrl: ").concat(nG(e))), !0
                                }
                                return !1
                            }(n, e) ? n : null
                        }
                    }
                },
                nD = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return tS(tE({}, nW(e)), {
                        name: "InboundFilters"
                    })
                };

            function nY() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                return {
                    allowUrls: tr(e.allowUrls || []).concat(tr(t.allowUrls || [])),
                    denyUrls: tr(e.denyUrls || []).concat(tr(t.denyUrls || [])),
                    ignoreErrors: tr(e.ignoreErrors || []).concat(tr(t.ignoreErrors || []), tr(e.disableErrorDefaults ? [] : nX)),
                    ignoreTransactions: tr(e.ignoreTransactions || []).concat(tr(t.ignoreTransactions || []))
                }
            }

            function nG(e) {
                try {
                    var t, n, r, a = tr(null != (t = null == (n = e.exception) ? void 0 : n.values) ? t : []).reverse().find(function(e) {
                            var t, n, r;
                            return (null == (t = e.mechanism) ? void 0 : t.parent_id) === void 0 && (null == (r = e.stacktrace) || null == (n = r.frames) ? void 0 : n.length)
                        }),
                        i = null == a || null == (r = a.stacktrace) ? void 0 : r.frames;
                    return i ? function() {
                        for (var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : [], t = e.length - 1; t >= 0; t--) {
                            var n = e[t];
                            if (n && "<anonymous>" !== n.filename && "[native code]" !== n.filename) return n.filename || null
                        }
                        return null
                    }(i) : null
                } catch (t) {
                    return ta && th.error("Cannot extract url for event ".concat(nu(e))), null
                }
            }
            var nj = new WeakMap,
                nM = "sentry.source",
                nz = "sentry.sample_rate",
                nJ = "sentry.previous_trace_sample_rate",
                nK = "sentry.op",
                nH = "sentry.origin",
                nQ = "sentry.idle_span_finish_reason",
                nq = "sentry.measurement_unit",
                n$ = "sentry.measurement_value",
                n0 = "sentry.custom_span_name",
                n1 = "sentry.profile_id",
                n2 = "sentry.exclusive_time";

            function n3(e, t) {
                e.setAttribute("http.response.status_code", t);
                var n = function(e) {
                    if (e < 400 && e >= 100) return {
                        code: 1
                    };
                    if (e >= 400 && e < 500) switch (e) {
                        case 401:
                            return {
                                code: 2, message: "unauthenticated"
                            };
                        case 403:
                            return {
                                code: 2, message: "permission_denied"
                            };
                        case 404:
                            return {
                                code: 2, message: "not_found"
                            };
                        case 409:
                            return {
                                code: 2, message: "already_exists"
                            };
                        case 413:
                            return {
                                code: 2, message: "failed_precondition"
                            };
                        case 429:
                            return {
                                code: 2, message: "resource_exhausted"
                            };
                        case 499:
                            return {
                                code: 2, message: "cancelled"
                            };
                        default:
                            return {
                                code: 2, message: "invalid_argument"
                            }
                    }
                    if (e >= 500 && e < 600) switch (e) {
                        case 501:
                            return {
                                code: 2, message: "unimplemented"
                            };
                        case 503:
                            return {
                                code: 2, message: "unavailable"
                            };
                        case 504:
                            return {
                                code: 2, message: "deadline_exceeded"
                            }
                    }
                    return {
                        code: 2,
                        message: "internal_error"
                    }
                }(t);
                "unknown_error" !== n.message && e.setStatus(n)
            }
            var n5 = "_sentryScope",
                n9 = "_sentryIsolationScope";

            function n4(e) {
                return {
                    scope: e[n5],
                    isolationScope: function(e) {
                        if (e) {
                            if ((void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && "deref" in e && "function" == typeof e.deref) try {
                                return e.deref()
                            } catch (e) {
                                return
                            }
                            return e
                        }
                    }(e[n9])
                }
            }
            var n8 = "sentry-";

            function n6(e) {
                var t = function(e) {
                    if (e && (tz(e) || Array.isArray(e))) return Array.isArray(e) ? e.reduce(function(e, t) {
                        return Object.entries(n7(t)).forEach(function(t) {
                            var n = tF(t, 2),
                                r = n[0],
                                a = n[1];
                            e[r] = a
                        }), e
                    }, {}) : n7(e)
                }(e);
                if (t) {
                    var n = Object.entries(t).reduce(function(e, t) {
                        var n = tF(t, 2),
                            r = n[0],
                            a = n[1];
                        return r.startsWith(n8) && (e[r.slice(n8.length)] = a), e
                    }, {});
                    return Object.keys(n).length > 0 ? n : void 0
                }
            }

            function n7(e) {
                return e.split(",").map(function(e) {
                    var t = e.indexOf("=");
                    return -1 === t ? [] : [e.slice(0, t), e.slice(t + 1)].map(function(e) {
                        try {
                            return decodeURIComponent(e.trim())
                        } catch (e) {
                            return
                        }
                    })
                }).reduce(function(e, t) {
                    var n = tF(t, 2),
                        r = n[0],
                        a = n[1];
                    return r && a && (e[r] = a), e
                }, {})
            }

            function re(e) {
                if ("boolean" == typeof e) return Number(e);
                var t = "string" == typeof e ? parseFloat(e) : e;
                if (!("number" != typeof t || isNaN(t)) && !(t < 0) && !(t > 1)) return t
            }
            var rt = RegExp("^[ \\t]*([0-9a-f]{32})?-?([0-9a-f]{16})?-?([01])?[ \\t]*$");

            function rn() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : ni(),
                    t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : ny(),
                    n = arguments.length > 2 ? arguments[2] : void 0,
                    r = "";
                return void 0 !== n && (r = n ? "-1" : "-0"), "".concat(e, "-").concat(t).concat(r)
            }

            function rr() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : ni(),
                    t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : ny(),
                    n = arguments.length > 2 ? arguments[2] : void 0;
                return "00-".concat(e, "-").concat(t, "-").concat(n ? "01" : "00")
            }
            var ra = !1;

            function ri(e) {
                return e && e.length > 0 ? e.map(function(e) {
                    var t = e.context,
                        n = t.spanId,
                        r = t.traceId,
                        a = t.traceFlags,
                        i = function(e, t) {
                            if (null == e) return {};
                            var n, r, a, i = {};
                            if ("u" > typeof Reflect && Reflect.ownKeys) {
                                for (a = 0, n = Reflect.ownKeys(Object(e)); a < n.length; a++) r = n[a], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                                return i
                            }
                            if (i = function(e, t) {
                                    if (null == e) return {};
                                    var n, r, a = {},
                                        i = Object.getOwnPropertyNames(e);
                                    for (r = 0; r < i.length; r++) n = i[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (a[n] = e[n]);
                                    return a
                                }(e, t), Object.getOwnPropertySymbols)
                                for (a = 0, n = Object.getOwnPropertySymbols(e); a < n.length; a++) r = n[a], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                            return i
                        }(t, ["spanId", "traceId", "traceFlags"]);
                    return tE({
                        span_id: n,
                        trace_id: r,
                        sampled: 1 === a,
                        attributes: e.attributes
                    }, i)
                }) : void 0
            }

            function ro(e) {
                return (null == e ? void 0 : e.length) ? e.map(function(e) {
                    var t = e.context;
                    return {
                        span_id: t.spanId,
                        trace_id: t.traceId,
                        sampled: 1 === t.traceFlags,
                        attributes: e.attributes
                    }
                }) : void 0
            }

            function ru(e) {
                return "number" == typeof e ? rs(e) : Array.isArray(e) ? e[0] + e[1] / 1e9 : (0, e7._)(e, Date) ? rs(e.getTime()) : nd()
            }

            function rs(e) {
                return e > 0x2540be3ff ? e / 1e3 : e
            }

            function rl(e) {
                if (rp(e)) return e.getSpanJSON();
                var t = e.spanContext(),
                    n = t.spanId,
                    r = t.traceId;
                if (rd(e)) {
                    var a = e.attributes,
                        i = e.startTime,
                        o = e.name,
                        u = e.endTime,
                        s = e.status,
                        l = e.links;
                    return {
                        span_id: n,
                        trace_id: r,
                        data: a,
                        description: o,
                        parent_span_id: rf(e),
                        start_timestamp: ru(i),
                        timestamp: ru(u) || void 0,
                        status: rm(s),
                        op: a[nK],
                        origin: a[nH],
                        links: ri(l)
                    }
                }
                return {
                    span_id: n,
                    trace_id: r,
                    start_timestamp: 0,
                    data: {}
                }
            }

            function rc(e) {
                if (rp(e)) return e.getStreamedSpanJSON();
                var t = e.spanContext(),
                    n = t.spanId,
                    r = t.traceId;
                if (rd(e)) {
                    var a = e.attributes,
                        i = e.startTime,
                        o = e.name,
                        u = e.endTime,
                        s = e.status,
                        l = e.links;
                    return {
                        name: o,
                        span_id: n,
                        trace_id: r,
                        parent_span_id: rf(e),
                        start_timestamp: ru(i),
                        end_timestamp: ru(u),
                        is_segment: e === rS(e),
                        status: rh(s),
                        attributes: a,
                        links: ro(l)
                    }
                }
                return {
                    span_id: n,
                    trace_id: r,
                    start_timestamp: 0,
                    name: "",
                    end_timestamp: 0,
                    status: "ok",
                    is_segment: e === rS(e)
                }
            }

            function rf(e) {
                var t;
                return "parentSpanId" in e ? e.parentSpanId : "parentSpanContext" in e ? null == (t = e.parentSpanContext) ? void 0 : t.spanId : void 0
            }

            function rd(e) {
                return !!e.attributes && !!e.startTime && !!e.name && !!e.endTime && !!e.status
            }

            function rp(e) {
                return "function" == typeof e.getSpanJSON
            }

            function rv(e) {
                return 1 === e.spanContext().traceFlags
            }

            function rm(e) {
                if (e && 0 !== e.code) return 1 === e.code ? "ok" : e.message || "internal_error"
            }

            function rh(e) {
                return e && 1 !== e.code && 0 !== e.code && "cancelled" !== e.message ? "error" : "ok"
            }
            var ry = "_sentryChildSpans",
                rg = "_sentryRootSpan";

            function rb(e, t) {
                var n = e[rg] || e;
                t4(t, rg, n), e[ry] ? e[ry].add(t) : t4(e, ry, new Set([t]))
            }

            function r_(e) {
                var t = new Set;
                return ! function e(n) {
                    if (!t.has(n) && rv(n)) {
                        t.add(n);
                        var r = n[ry] ? Array.from(n[ry]) : [],
                            a = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var u, s = r[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                                var l = u.value;
                                e(l)
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                a || null == s.return || s.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                    }
                }(e), Array.from(t)
            }
            var rE = rS;

            function rS(e) {
                return e[rg] || e
            }

            function rw() {
                var e = nZ(tu());
                return e.getActiveSpan ? e.getActiveSpan() : nL()[ng]
            }

            function rT() {
                ra || (td(function() {
                    console.warn("[Sentry] Returning null from `beforeSendSpan` is disallowed. To drop certain spans, configure the respective integrations directly or use `ignoreSpans`.")
                }), ra = !0)
            }

            function rI(e) {
                return (rI = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function rN() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (rN = function() {
                    return !!e
                })()
            }

            function rA(e, t, n) {
                t = rI(t);
                var r = rN() ? Reflect.construct(t, n || [], rI(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, tW._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function rk(e, t, n) {
                return (rk = "u" > typeof Reflect && Reflect.get ? Reflect.get : function(e, t, n) {
                    var r = function(e, t) {
                        for (; !Object.prototype.hasOwnProperty.call(e, t) && null !== (e = rI(e)););
                        return e
                    }(e, t);
                    if (r) {
                        var a = Object.getOwnPropertyDescriptor(r, t);
                        return a.get ? a.get.call(n || e) : a.value
                    }
                })(e, t, n || e)
            }

            function rx(e, t) {
                return (rx = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function rR(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && rx(e, t)
            }
            var rO = n(913),
                rV = /^o(\d+)\./,
                rC = /^(?:(\w+):)\/\/(?:(\w+)(?::(\w+)?)?@)((?:\[[:.%\w]+\]|[\w.-]+))(?::(\d+))?\/(.+)/;

            function rZ(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = e.host,
                    r = e.path,
                    a = e.pass,
                    i = e.port,
                    o = e.projectId,
                    u = e.protocol,
                    s = e.publicKey;
                return "".concat(u, "://").concat(s).concat(t && a ? ":".concat(a) : "") + "@".concat(n).concat(i ? ":".concat(i) : "", "/").concat(r ? "".concat(r, "/") : r).concat(o)
            }

            function rL(e) {
                var t = rC.exec(e);
                if (!t) return void td(function() {
                    console.error("Invalid Sentry Dsn: ".concat(e))
                });
                var n = tF(t.slice(1), 6),
                    r = n[0],
                    a = n[1],
                    i = n[2],
                    o = n[3],
                    u = n[4],
                    s = n[5],
                    l = "",
                    c = void 0 === s ? "" : s,
                    f = c.split("/");
                if (f.length > 1 && (l = f.slice(0, -1).join("/"), c = f.pop()), c) {
                    var d = c.match(/^\d+/);
                    d && (c = d[0])
                }
                return rB({
                    host: void 0 === o ? "" : o,
                    pass: void 0 === i ? "" : i,
                    path: l,
                    projectId: c,
                    port: void 0 === u ? "" : u,
                    protocol: r,
                    publicKey: a
                })
            }

            function rB(e) {
                return {
                    protocol: e.protocol,
                    publicKey: e.publicKey || "",
                    pass: e.pass || "",
                    host: e.host,
                    port: e.port || "",
                    path: e.path || "",
                    projectId: e.projectId
                }
            }

            function rF(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 100,
                    r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : Infinity;
                try {
                    return function e(t, r) {
                        var a, i = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : Infinity,
                            o = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : Infinity,
                            u = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : (a = new WeakSet, [function(e) {
                                return !!a.has(e) || (a.add(e), !1)
                            }, function(e) {
                                a.delete(e)
                            }]),
                            s = tF(u, 2),
                            l = s[0],
                            c = s[1];
                        if (null == r || ["boolean", "string"].includes(void 0 === r ? "undefined" : (0, tW._)(r)) || "number" == typeof r && Number.isFinite(r)) return r;
                        var f = function(e, t) {
                            try {
                                if ("domain" === e && t && (void 0 === t ? "undefined" : (0, tW._)(t)) === "object" && t._events) return "[Domain]";
                                if ("domainEmitter" === e) return "[DomainEmitter]";
                                if (void 0 !== n.g && t === n.g) return "[Global]";
                                if ("u" > typeof window && t === window) return "[Window]";
                                if ("u" > typeof document && t === document) return "[Document]";
                                if (t0(t)) return tR(t);
                                if (tH(t) && "nativeEvent" in t && "preventDefault" in t && "stopPropagation" in t) return "[SyntheticEvent]";
                                if ("number" == typeof t && !Number.isFinite(t)) return "[".concat(t, "]");
                                if ("function" == typeof t) return "[Function: ".concat(tk(t), "]");
                                if ((void 0 === t ? "undefined" : (0, tW._)(t)) === "symbol") return "[".concat(String(t), "]");
                                if ((void 0 === t ? "undefined" : (0, tW._)(t)) === "bigint") return "[BigInt: ".concat(String(t), "]");
                                var r, a, i = (r = t, a = Object.getPrototypeOf(r), (null == a ? void 0 : a.constructor) ? a.constructor.name : "null prototype");
                                if (/^HTML(\w*)Element$/.test(i)) return "[HTMLElement: ".concat(i, "]");
                                return "[object ".concat(i, "]")
                            } catch (e) {
                                return "**non-serializable** (".concat(e, ")")
                            }
                        }(t, r);
                        if (!f.startsWith("[object ")) return f;
                        if (r.__sentry_skip_normalization__) return r;
                        var d = "number" == typeof r.__sentry_override_normalization_depth__ ? r.__sentry_override_normalization_depth__ : i;
                        if (0 === d) return f.replace("object ", "");
                        if (l(r)) return "[Circular ~]";
                        if (r && "function" == typeof r.toJSON) try {
                            var p = r.toJSON();
                            return e("", p, d - 1, o, u)
                        } catch (e) {}
                        var v = Array.isArray(r) ? [] : {},
                            m = 0,
                            h = t7(r);
                        for (var y in h)
                            if (Object.prototype.hasOwnProperty.call(h, y)) {
                                if (m >= o) {
                                    v[y] = "[MaxProperties ~]";
                                    break
                                }
                                var g = h[y];
                                v[y] = e(y, g, d - 1, o, u), m++
                            } return c(r), v
                    }("", e, t, r)
                } catch (e) {
                    return {
                        ERROR: "**non-serializable** (".concat(e, ")")
                    }
                }
            }

            function rP(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [];
                return [e, t]
            }

            function rU(e, t) {
                var n = e[1],
                    r = !0,
                    a = !1,
                    i = void 0;
                try {
                    for (var o, u = n[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                        var s = o.value,
                            l = s[0].type;
                        if (t(s, l)) return !0
                    }
                } catch (e) {
                    a = !0, i = e
                } finally {
                    try {
                        r || null == u.return || u.return()
                    } finally {
                        if (a) throw i
                    }
                }
                return !1
            }

            function rX(e, t) {
                return rU(e, function(e, n) {
                    return t.includes(n)
                })
            }

            function rW(e) {
                var t = ts(to);
                return t.encodePolyfill ? t.encodePolyfill(e) : new TextEncoder().encode(e)
            }

            function rD(e) {
                var t = tF(e, 2),
                    n = t[0],
                    r = t[1],
                    a = JSON.stringify(n);

                function i(e) {
                    "string" == typeof a ? a = "string" == typeof e ? a + e : [rW(a), e] : a.push("string" == typeof e ? rW(e) : e)
                }
                var o = !0,
                    u = !1,
                    s = void 0;
                try {
                    for (var l, c = r[Symbol.iterator](); !(o = (l = c.next()).done); o = !0) {
                        var f = l.value,
                            d = tF(f, 2),
                            p = d[0],
                            v = d[1];
                        if (i("\n".concat(JSON.stringify(p), "\n")), "string" == typeof v || (0, e7._)(v, Uint8Array)) i(v);
                        else {
                            var m = void 0;
                            try {
                                m = JSON.stringify(v)
                            } catch (e) {
                                m = JSON.stringify(rF(v))
                            }
                            i(m)
                        }
                    }
                } catch (e) {
                    u = !0, s = e
                } finally {
                    try {
                        o || null == c.return || c.return()
                    } finally {
                        if (u) throw s
                    }
                }
                return "string" == typeof a ? a : function(e) {
                    var t = new Uint8Array(e.reduce(function(e, t) {
                            return e + t.length
                        }, 0)),
                        n = 0,
                        r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = e[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = o.value;
                            t.set(s, n), n += s.length
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                    return t
                }(a)
            }
            var rY = {
                sessions: "session",
                event: "error",
                client_report: "internal",
                user_report: "default",
                profile_chunk: "profile",
                replay_event: "replay",
                replay_recording: "replay",
                check_in: "monitor",
                raw_security: "security",
                log: "log_item",
                trace_metric: "metric"
            };

            function rG(e) {
                return e in rY ? rY[e] : e
            }

            function rj(e) {
                if (null == e ? void 0 : e.sdk) {
                    var t = e.sdk;
                    return {
                        name: t.name,
                        version: t.version
                    }
                }
            }

            function rM(e, t) {
                var n, r, a = null != (r = null != t ? t : (n = e, rz().get(n))) ? r : [];
                if (0 !== a.length) {
                    var i, o, u, s, l = e.getOptions(),
                        c = (i = l._metadata, o = l.tunnel, u = e.getDsn(), s = {}, (null == i ? void 0 : i.sdk) && (s.sdk = {
                            name: i.sdk.name,
                            version: i.sdk.version
                        }), o && u && (s.dsn = rZ(u)), rP(s, [
                            [{
                                type: "log",
                                item_count: a.length,
                                content_type: "application/vnd.sentry.items.log+json"
                            }, {
                                items: a
                            }]
                        ]));
                    rz().set(e, []), e.emit("flushLogs"), e.sendEnvelope(c)
                }
            }

            function rz() {
                return tl("clientToLogBufferMap", function() {
                    return new WeakMap
                })
            }

            function rJ(e, t) {
                var n, r, a = null != (r = null != t ? t : (n = e, rK().get(n))) ? r : [];
                if (0 !== a.length) {
                    var i, o, u, s, l = e.getOptions(),
                        c = (i = l._metadata, o = l.tunnel, u = e.getDsn(), s = {}, (null == i ? void 0 : i.sdk) && (s.sdk = {
                            name: i.sdk.name,
                            version: i.sdk.version
                        }), o && u && (s.dsn = rZ(u)), rP(s, [
                            [{
                                type: "trace_metric",
                                item_count: a.length,
                                content_type: "application/vnd.sentry.items.trace-metric+json"
                            }, {
                                items: a
                            }]
                        ]));
                    rK().set(e, []), e.emit("flushMetrics"), e.sendEnvelope(c)
                }
            }

            function rK() {
                return tl("clientToMetricBufferMap", function() {
                    return new WeakMap
                })
            }

            function rH(e) {
                if ("aggregates" in e) {
                    var t;
                    (null == (t = e.attrs) ? void 0 : t.ip_address) === void 0 && (e.attrs = tS(tE({}, e.attrs), {
                        ip_address: "{{auto}}"
                    }))
                } else void 0 === e.ipAddress && (e.ipAddress = "{{auto}}")
            }

            function rQ(e, t, n, r, a, i, o) {
                try {
                    var u = e[i](o),
                        s = u.value
                } catch (e) {
                    n(e);
                    return
                }
                u.done ? t(s) : Promise.resolve(s).then(r, a)
            }

            function rq(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, a) {
                        var i = e.apply(t, n);

                        function o(e) {
                            rQ(i, r, a, o, u, "next", e)
                        }

                        function u(e) {
                            rQ(i, r, a, o, u, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function r$(e, t) {
                var n, r, a, i = {
                        label: 0,
                        sent: function() {
                            if (1 & a[0]) throw a[1];
                            return a[1]
                        },
                        trys: [],
                        ops: []
                    },
                    o = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    u = Object.defineProperty;
                return u(o, "next", {
                    value: s(0)
                }), u(o, "throw", {
                    value: s(1)
                }), u(o, "return", {
                    value: s(2)
                }), "function" == typeof Symbol && u(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function s(u) {
                    return function(s) {
                        var l = [u, s];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, l[0] && (i = 0)), i;) try {
                            if (n = 1, r && (a = 2 & l[0] ? r.return : l[0] ? r.throw || ((a = r.return) && a.call(r), 0) : r.next) && !(a = a.call(r, l[1])).done) return a;
                            switch (r = 0, a && (l = [2 & l[0], a.value]), l[0]) {
                                case 0:
                                case 1:
                                    a = l;
                                    break;
                                case 4:
                                    return i.label++, {
                                        value: l[1],
                                        done: !1
                                    };
                                case 5:
                                    i.label++, r = l[1], l = [0];
                                    continue;
                                case 7:
                                    l = i.ops.pop(), i.trys.pop();
                                    continue;
                                default:
                                    if (!(a = (a = i.trys).length > 0 && a[a.length - 1]) && (6 === l[0] || 2 === l[0])) {
                                        i = 0;
                                        continue
                                    }
                                    if (3 === l[0] && (!a || l[1] > a[0] && l[1] < a[3])) {
                                        i.label = l[1];
                                        break
                                    }
                                    if (6 === l[0] && i.label < a[1]) {
                                        i.label = a[1], a = l;
                                        break
                                    }
                                    if (a && i.label < a[2]) {
                                        i.label = a[2], i.ops.push(l);
                                        break
                                    }
                                    a[2] && i.ops.pop(), i.trys.pop();
                                    continue
                            }
                            l = t.call(e, i)
                        } catch (e) {
                            l = [6, e], r = 0
                        } finally {
                            n = a = 0
                        }
                        if (5 & l[0]) throw l[1];
                        return {
                            value: l[0] ? l[1] : void 0,
                            done: !0
                        }
                    }
                }
            }

            function r0(e, t, n) {
                var r, a, i;
                return t || "".concat("".concat((r = e.protocol ? "".concat(e.protocol, ":") : "", a = e.port ? ":".concat(e.port) : "", "".concat(r, "//").concat(e.host).concat(a).concat(e.path ? "/".concat(e.path) : "", "/api/"))).concat(e.projectId, "/envelope/"), "?").concat((i = {
                    sentry_version: "7"
                }, e.publicKey && (i.sentry_key = e.publicKey), n && (i.sentry_client = "".concat(n.name, "/").concat(n.version)), new URLSearchParams(i).toString()))
            }
            var r1 = "production";

            function r2(e) {
                if ("boolean" == typeof __SENTRY_TRACING__ && !__SENTRY_TRACING__) return !1;
                var t, n = e || (null == (t = nP()) ? void 0 : t.getOptions());
                return !!n && (null != n.tracesSampleRate || !!n.tracesSampler)
            }
            var r3 = "_frozenDsc";

            function r5(e, t) {
                var n, r, a, i, o, u = t.getOptions(),
                    s = (t.getDsn() || {}).publicKey,
                    l = {
                        environment: u.environment || r1,
                        release: u.release,
                        public_key: s,
                        trace_id: e,
                        org_id: (i = (n = t).getOptions(), o = (n.getDsn() || {}).host, i.orgId ? a = String(i.orgId) : o && (a = null == (r = o.match(rV)) ? void 0 : r[1]), a)
                    };
                return t.emit("createDsc", l), l
            }

            function r9(e, t) {
                var n = t.getPropagationContext();
                return n.dsc || r5(n.traceId, e)
            }

            function r4(e) {
                var t, n, r, a, i, o = nP();
                if (!o) return {};
                var u = rE(e),
                    s = rl(u),
                    l = s.data,
                    c = u.spanContext().traceState,
                    f = null != (t = null != (n = null == c ? void 0 : c.get("sentry.sample_rate")) ? n : l[nz]) ? t : l[nJ];

                function d(e) {
                    return ("number" == typeof f || "string" == typeof f) && (e.sample_rate = "".concat(f)), e
                }
                var p = u[r3];
                if (p) return d(p);
                var v = null == c ? void 0 : c.get("sentry.dsc"),
                    m = v && n6(v);
                if (m) return d(m);
                var h = r5(e.spanContext().traceId, o),
                    y = null != (r = l[nM]) ? r : l["sentry.span.source"],
                    g = s.description;
                return "url" !== y && g && (h.transaction = g), r2() && (h.sampled = String(rv(u)), h.sample_rand = null != (a = null == c ? void 0 : c.get("sentry.sample_rand")) ? a : null == (i = n4(u).scope) ? void 0 : i.getPropagationContext().sampleRand.toString()), d(h), o.emit("createDsc", h, u), h
            }

            function r8(e) {
                return !!e && "function" == typeof e && "_streamed" in e && !!e._streamed
            }

            function r6(e) {
                th.log("Ignoring span ".concat(e.op, " - ").concat(e.description, " because it matches `ignoreSpans`."))
            }

            function r7(e, t) {
                if (!(null == t ? void 0 : t.length) || !e.description) return !1;
                var n = !0,
                    r = !1,
                    a = void 0;
                try {
                    for (var i, o = t[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                        var u, s = i.value;
                        if (u = s, "string" == typeof u || (0, e7._)(u, RegExp)) {
                            if (nS(e.description, s)) return ta && r6(e), !0;
                            continue
                        }
                        if (s.name || s.op) {
                            var l = !s.name || nS(e.description, s.name),
                                c = !s.op || e.op && nS(e.op, s.op);
                            if (l && c) return ta && r6(e), !0
                        }
                    }
                } catch (e) {
                    r = !0, a = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw a
                    }
                }
                return !1
            }

            function ae(e) {
                return new an(function(t) {
                    t(e)
                })
            }

            function at(e) {
                return new an(function(t, n) {
                    n(e)
                })
            }
            var an = function() {
                function e(t) {
                    tP(this, e), this._state = 0, this._handlers = [], this._runExecutor(t)
                }
                return tX(e, [{
                    key: "then",
                    value: function(t, n) {
                        var r = this;
                        return new e(function(e, a) {
                            r._handlers.push([!1, function(n) {
                                if (t) try {
                                    e(t(n))
                                } catch (e) {
                                    a(e)
                                } else e(n)
                            }, function(t) {
                                if (n) try {
                                    e(n(t))
                                } catch (e) {
                                    a(e)
                                } else a(t)
                            }]), r._executeHandlers()
                        })
                    }
                }, {
                    key: "catch",
                    value: function(e) {
                        return this.then(function(e) {
                            return e
                        }, e)
                    }
                }, {
                    key: "finally",
                    value: function(t) {
                        var n = this;
                        return new e(function(e, r) {
                            var a, i;
                            return n.then(function(e) {
                                i = !1, a = e, t && t()
                            }, function(e) {
                                i = !0, a = e, t && t()
                            }).then(function() {
                                i ? r(a) : e(a)
                            })
                        })
                    }
                }, {
                    key: "_executeHandlers",
                    value: function() {
                        var e = this;
                        if (0 !== this._state) {
                            var t = this._handlers.slice();
                            this._handlers = [], t.forEach(function(t) {
                                t[0] || (1 === e._state && t[1](e._value), 2 === e._state && t[2](e._value), t[0] = !0)
                            })
                        }
                    }
                }, {
                    key: "_runExecutor",
                    value: function(e) {
                        var t = this,
                            n = function(e, n) {
                                if (0 === t._state) {
                                    if (tq(n)) return void n.then(r, a);
                                    t._state = e, t._value = n, t._executeHandlers()
                                }
                            },
                            r = function(e) {
                                n(1, e)
                            },
                            a = function(e) {
                                n(2, e)
                            };
                        try {
                            e(r, a)
                        } catch (e) {
                            a(e)
                        }
                    }
                }]), e
            }();

            function ar(e) {
                return (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && "function" == typeof e.unref && e.unref(), e
            }
            var aa = Symbol.for("SentryBufferFullError");

            function ai() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : 100,
                    t = new Set;
                return {
                    get $() {
                        return Array.from(t)
                    },
                    add: function(n) {
                        if (!(t.size < e)) return at(aa);
                        var r = n();
                        return t.add(r), r.then(function() {
                            t.delete(r)
                        }, function() {
                            t.delete(r)
                        }), r
                    },
                    drain: function(e) {
                        if (!t.size) return ae(!0);
                        var n = Promise.allSettled(Array.from(t)).then(function() {
                            return !0
                        });
                        return e ? Promise.race([n, new Promise(function(t) {
                            return ar(setTimeout(function() {
                                return t(!1)
                            }, e))
                        })]) : n
                    }
                }
            }

            function ao(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : na(),
                    n = parseInt("".concat(e), 10);
                if (!isNaN(n)) return 1e3 * n;
                var r = Date.parse("".concat(e));
                return isNaN(r) ? 6e4 : r - t
            }

            function au(e, t) {
                var n = t.extra,
                    r = t.tags,
                    a = t.attributes,
                    i = t.user,
                    o = t.contexts,
                    u = t.level,
                    s = t.sdkProcessingMetadata,
                    l = t.breadcrumbs,
                    c = t.fingerprint,
                    f = t.eventProcessors,
                    d = t.attachments,
                    p = t.propagationContext,
                    v = t.transactionName,
                    m = t.span;
                as(e, "extra", n), as(e, "tags", r), as(e, "attributes", a), as(e, "user", i), as(e, "contexts", o), e.sdkProcessingMetadata = nh(e.sdkProcessingMetadata, s, 2), u && (e.level = u), v && (e.transactionName = v), m && (e.span = m), l.length && (e.breadcrumbs = tr(e.breadcrumbs).concat(tr(l))), c.length && (e.fingerprint = tr(e.fingerprint).concat(tr(c))), f.length && (e.eventProcessors = tr(e.eventProcessors).concat(tr(f))), d.length && (e.attachments = tr(e.attachments).concat(tr(d))), e.propagationContext = tE({}, e.propagationContext, p)
            }

            function as(e, t, n) {
                e[t] = nh(e[t], n, 1)
            }

            function al(e, t) {
                var n = tl("globalScope", function() {
                    return new nT
                }).getScopeData();
                return e && au(n, e.getScopeData()), t && au(n, t.getScopeData()), n
            }
            var ac = ["user", "level", "extra", "contexts", "tags", "fingerprint", "propagationContext"],
                af = "Not capturing exception because it's already been captured.",
                ad = "Discarded session because of missing or non-string release",
                ap = Symbol.for("SentryInternalError"),
                av = Symbol.for("SentryDoNotSendEventError");

            function am(e) {
                return t_({
                    message: e
                }, ap, !0)
            }

            function ah(e) {
                return t_({
                    message: e
                }, av, !0)
            }

            function ay(e) {
                return !!e && (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && ap in e
            }

            function ag(e) {
                return !!e && (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && av in e
            }

            function ab(e, t, n, r, a) {
                var i, o = 0,
                    u = !1;
                e.on(n, function() {
                    o = 0, clearTimeout(i), u = !1
                }), e.on(t, function(t) {
                    (o += r(t)) >= 8e5 ? a(e) : u || (u = !0, i = ar(setTimeout(function() {
                        a(e)
                    }, 5e3)))
                }), e.on("flush", function() {
                    a(e)
                })
            }
            var a_ = function() {
                function e(t) {
                    if (tP(this, e), this._options = t, this._integrations = {}, this._numProcessing = 0, this._outcomes = {}, this._hooks = {}, this._eventProcessors = [], this._promiseBuffer = ai(null != (n = null == (o = t.transportOptions) ? void 0 : o.bufferSize) ? n : 64), t.dsn ? this._dsn = function(e) {
                            var t = "string" == typeof e ? rL(e) : rB(e);
                            if (t && function(e) {
                                    if (!ta) return !0;
                                    var t = e.port,
                                        n = e.projectId,
                                        r = e.protocol;
                                    return !["protocol", "publicKey", "host", "projectId"].find(function(t) {
                                        return !e[t] && (th.error("Invalid Sentry Dsn: ".concat(t, " missing")), !0)
                                    }) && (n.match(/^\d+$/) ? "http" !== r && "https" !== r ? (th.error("Invalid Sentry Dsn: Invalid protocol ".concat(r)), !1) : !(t && isNaN(parseInt(t, 10))) || (th.error("Invalid Sentry Dsn: Invalid port ".concat(t)), !1) : (th.error("Invalid Sentry Dsn: Invalid projectId ".concat(n)), !1))
                                }(t)) return t
                        }(t.dsn) : ta && th.warn("No DSN provided, client will not send events."), this._dsn) {
                        var n, r, a, i, o, u, s, l = r0(this._dsn, t.tunnel, t._metadata ? t._metadata.sdk : void 0);
                        this._transport = t.transport(tS(tE({
                            tunnel: this._options.tunnel,
                            recordDroppedEvent: this.recordDroppedEvent.bind(this)
                        }, t.transportOptions), {
                            url: l
                        }))
                    }
                    this._options.enableLogs = null != (r = this._options.enableLogs) ? r : null == (u = this._options._experiments) ? void 0 : u.enableLogs, this._options.enableLogs && ab(this, "afterCaptureLog", "flushLogs", aI, rM), (null == (a = null != (i = this._options.enableMetrics) ? i : null == (s = this._options._experiments) ? void 0 : s.enableMetrics) || a) && ab(this, "afterCaptureMetric", "flushMetrics", aT, rJ)
                }
                return tX(e, [{
                    key: "captureException",
                    value: function(e, t, n) {
                        var r = this,
                            a = ni();
                        if (nc(e)) return ta && th.log(af), a;
                        var i = tE({
                            event_id: a
                        }, t);
                        return this._process(function() {
                            return r.eventFromException(e, i).then(function(e) {
                                return r._captureEvent(e, i, n)
                            }).then(function(e) {
                                return e
                            })
                        }, "error"), i.event_id
                    }
                }, {
                    key: "captureMessage",
                    value: function(e, t, n, r) {
                        var a = this,
                            i = tE({
                                event_id: ni()
                            }, n),
                            o = tJ(e) ? e : String(e),
                            u = tK(e),
                            s = u ? this.eventFromMessage(o, t, i) : this.eventFromException(e, i);
                        return this._process(function() {
                            return s.then(function(e) {
                                return a._captureEvent(e, i, r)
                            })
                        }, u ? "unknown" : "error"), i.event_id
                    }
                }, {
                    key: "captureEvent",
                    value: function(e, t, n) {
                        var r = this,
                            a = ni();
                        if ((null == t ? void 0 : t.originalException) && nc(t.originalException)) return ta && th.log(af), a;
                        var i = tE({
                                event_id: a
                            }, t),
                            o = e.sdkProcessingMetadata || {},
                            u = o.capturedSpanScope,
                            s = o.capturedSpanIsolationScope,
                            l = aE(e.type);
                        return this._process(function() {
                            return r._captureEvent(e, i, u || n, s)
                        }, l), i.event_id
                    }
                }, {
                    key: "captureSession",
                    value: function(e) {
                        this.sendSession(e), nm(e, {
                            init: !1
                        })
                    }
                }, {
                    key: "getDsn",
                    value: function() {
                        return this._dsn
                    }
                }, {
                    key: "getOptions",
                    value: function() {
                        return this._options
                    }
                }, {
                    key: "getSdkMetadata",
                    value: function() {
                        return this._options._metadata
                    }
                }, {
                    key: "getTransport",
                    value: function() {
                        return this._transport
                    }
                }, {
                    key: "flush",
                    value: function(e) {
                        return rq(function() {
                            var t, n, r;
                            return r$(this, function(a) {
                                switch (a.label) {
                                    case 0:
                                        if (!(t = this._transport)) return [2, !0];
                                        return this.emit("flush"), [4, this._isClientDoneProcessing(e)];
                                    case 1:
                                        return n = a.sent(), [4, t.flush(e)];
                                    case 2:
                                        return r = a.sent(), [2, n && r]
                                }
                            })
                        }).call(this)
                    }
                }, {
                    key: "close",
                    value: function(e) {
                        return rq(function() {
                            var t;
                            return r$(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return rM(this), [4, this.flush(e)];
                                    case 1:
                                        return t = n.sent(), this.getOptions().enabled = !1, this.emit("close"), [2, t]
                                }
                            })
                        }).call(this)
                    }
                }, {
                    key: "getEventProcessors",
                    value: function() {
                        return this._eventProcessors
                    }
                }, {
                    key: "addEventProcessor",
                    value: function(e) {
                        this._eventProcessors.push(e)
                    }
                }, {
                    key: "init",
                    value: function() {
                        (this._isEnabled() || this._options.integrations.some(function(e) {
                            return e.name.startsWith("Spotlight")
                        })) && this._setupIntegrations()
                    }
                }, {
                    key: "getIntegrationByName",
                    value: function(e) {
                        return this._integrations[e]
                    }
                }, {
                    key: "addIntegration",
                    value: function(e) {
                        var t = this._integrations[e.name];
                        !t && e.beforeSetup && e.beforeSetup(this), tb(this, e, this._integrations), t || tg(this, [e])
                    }
                }, {
                    key: "sendEvent",
                    value: function(e) {
                        var t = this,
                            n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        this.emit("beforeSendEvent", e, n);
                        var r = (u = this._dsn, s = this._options._metadata, l = this._options.tunnel, c = rj(s), f = e.type && "replay_event" !== e.type ? e.type : "event", ! function(e, t) {
                                if (t) {
                                    var n, r, a, i, o = e.sdk || {};
                                    e.sdk = tS(tE({}, o), {
                                        name: o.name || t.name,
                                        version: o.version || t.version,
                                        integrations: tr((null == (n = e.sdk) ? void 0 : n.integrations) || []).concat(tr(t.integrations || [])),
                                        packages: tr((null == (r = e.sdk) ? void 0 : r.packages) || []).concat(tr(t.packages || [])),
                                        settings: (null == (a = e.sdk) ? void 0 : a.settings) || t.settings ? tE({}, null == (i = e.sdk) ? void 0 : i.settings, t.settings) : void 0
                                    })
                                }
                            }(e, null == s ? void 0 : s.sdk), p = null == (d = e.sdkProcessingMetadata) ? void 0 : d.dynamicSamplingContext, v = tE({
                                event_id: e.event_id,
                                sent_at: new Date().toISOString()
                            }, c && {
                                sdk: c
                            }, !!l && u && {
                                dsn: rZ(u)
                            }, p && {
                                trace: p
                            }), delete e.sdkProcessingMetadata, rP(v, [
                                [{
                                    type: f
                                }, e]
                            ])),
                            a = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var u, s, l, c, f, d, p, v, m, h = (n.attachments || [])[Symbol.iterator](); !(a = (m = h.next()).done); a = !0) {
                                var y = m.value;
                                r = function(e, t) {
                                    var n = tF(e, 2);
                                    return [n[0], tr(n[1]).concat([t])]
                                }(r, function(e) {
                                    var t = "string" == typeof e.data ? rW(e.data) : e.data;
                                    return [{
                                        type: "attachment",
                                        length: t.length,
                                        filename: e.filename,
                                        content_type: e.contentType,
                                        attachment_type: e.attachmentType
                                    }, t]
                                }(y))
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                a || null == h.return || h.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                        this.sendEnvelope(r).then(function(n) {
                            return t.emit("afterSendEvent", e, n)
                        })
                    }
                }, {
                    key: "sendSession",
                    value: function(e) {
                        var t, n, r, a, i = this._options,
                            o = i.release,
                            u = i.environment,
                            s = void 0 === u ? r1 : u;
                        if ("aggregates" in e) {
                            var l = e.attrs || {};
                            if (!l.release && !o) {
                                ta && th.warn(ad);
                                return
                            }
                            l.release = l.release || o, l.environment = l.environment || s, e.attrs = l
                        } else {
                            if (!e.release && !o) {
                                ta && th.warn(ad);
                                return
                            }
                            e.release = e.release || o, e.environment = e.environment || s
                        }
                        this.emit("beforeSendSession", e);
                        var c = (t = this._dsn, n = this._options._metadata, r = this._options.tunnel, a = rj(n), rP(tE({
                            sent_at: new Date().toISOString()
                        }, a && {
                            sdk: a
                        }, !!r && t && {
                            dsn: rZ(t)
                        }), ["aggregates" in e ? [{
                            type: "sessions"
                        }, e] : [{
                            type: "session"
                        }, e.toJSON()]]));
                        this.sendEnvelope(c)
                    }
                }, {
                    key: "recordDroppedEvent",
                    value: function(e, t) {
                        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 1;
                        if (this._options.sendClientReports) {
                            var r = "".concat(e, ":").concat(t);
                            ta && th.log('Recording outcome: "'.concat(r, '"').concat(n > 1 ? " (".concat(n, " times)") : "")), this._outcomes[r] = (this._outcomes[r] || 0) + n
                        }
                    }
                }, {
                    key: "on",
                    value: function(e, t) {
                        var n = this._hooks[e] = this._hooks[e] || new Set,
                            r = function() {
                                for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                                return t.apply(void 0, tr(n))
                            };
                        return n.add(r),
                            function() {
                                n.delete(r)
                            }
                    }
                }, {
                    key: "emit",
                    value: function(e) {
                        for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; r < t; r++) n[r - 1] = arguments[r];
                        var a = this._hooks[e];
                        a && a.forEach(function(e) {
                            return e.apply(void 0, tr(n))
                        })
                    }
                }, {
                    key: "sendEnvelope",
                    value: function(e) {
                        return rq(function() {
                            var t;
                            return r$(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        if (this.emit("beforeEnvelope", e), !(this._isEnabled() && this._transport)) return [3, 4];
                                        n.label = 1;
                                    case 1:
                                        return n.trys.push([1, 3, , 4]), [4, this._transport.send(e)];
                                    case 2:
                                        return [2, n.sent()];
                                    case 3:
                                        return t = n.sent(), ta && th.error("Error while sending envelope:", t), [2, {}];
                                    case 4:
                                        return ta && th.error("Transport disabled"), [2, {}]
                                }
                            })
                        }).call(this)
                    }
                }, {
                    key: "dispose",
                    value: function() {}
                }, {
                    key: "_setupIntegrations",
                    value: function() {
                        var e, t, n = this._options.integrations;
                        this._integrations = (e = this, t = {}, n.forEach(function(t) {
                            (null == t ? void 0 : t.beforeSetup) && t.beforeSetup(e)
                        }), n.forEach(function(n) {
                            n && tb(e, n, t)
                        }), t), tg(this, n)
                    }
                }, {
                    key: "_updateSessionFromEvent",
                    value: function(e, t) {
                        var n = "fatal" === t.level,
                            r = !1,
                            a = null == (l = t.exception) ? void 0 : l.values;
                        if (a) {
                            r = !0, n = !1;
                            var i = !0,
                                o = !1,
                                u = void 0;
                            try {
                                for (var s, l, c, f = a[Symbol.iterator](); !(i = (c = f.next()).done); i = !0)
                                    if ((null == (s = c.value.mechanism) ? void 0 : s.handled) === !1) {
                                        n = !0;
                                        break
                                    }
                            } catch (e) {
                                o = !0, u = e
                            } finally {
                                try {
                                    i || null == f.return || f.return()
                                } finally {
                                    if (o) throw u
                                }
                            }
                        }
                        var d = "ok" === e.status;
                        (d && 0 === e.errors || d && n) && (nm(e, tS(tE({}, n && {
                            status: "crashed"
                        }), {
                            errors: e.errors || Number(r || n)
                        })), this.captureSession(e))
                    }
                }, {
                    key: "_isClientDoneProcessing",
                    value: function(e) {
                        return rq(function() {
                            var t;
                            return r$(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        t = 0, n.label = 1;
                                    case 1:
                                        if (!(!e || t < e)) return [3, 3];
                                        return [4, new Promise(function(e) {
                                            return setTimeout(e, 1)
                                        })];
                                    case 2:
                                        if (n.sent(), !this._numProcessing) return [2, !0];
                                        return t++, [3, 1];
                                    case 3:
                                        return [2, !1]
                                }
                            })
                        }).call(this)
                    }
                }, {
                    key: "_isEnabled",
                    value: function() {
                        return !1 !== this.getOptions().enabled && void 0 !== this._transport
                    }
                }, {
                    key: "_prepareEvent",
                    value: function(e, t, n, r) {
                        var a, i, o, u, s, l, c, f, d, p, v, m, h, y, g, b, _, E, S, w, T, I, N, A, k, x, R, O, V, C, Z, L, B, F, P, U, X, W, D, Y, G, j, M, z, J, K = this,
                            H = this.getOptions(),
                            Q = Object.keys(this._integrations);
                        return !t.integrations && (null == Q ? void 0 : Q.length) && (t.integrations = Q), this.emit("preprocessEvent", e, t), e.type || r.setLastEventId(e.event_id || t.event_id), (L = void 0 === (Z = H.normalizeDepth) ? 3 : Z, F = void 0 === (B = H.normalizeMaxBreadth) ? 1e3 : B, P = tS(tE({}, e), {
                            event_id: e.event_id || t.event_id || ni(),
                            timestamp: e.timestamp || nf()
                        }), U = t.integrations || H.integrations.map(function(e) {
                            return e.name
                        }), a = P, s = (i = H).environment, l = i.release, c = i.dist, f = i.maxValueLength, a.environment = a.environment || s || r1, !a.release && l && (a.release = l), !a.dist && c && (a.dist = c), (null == (d = a.request) ? void 0 : d.url) && f && (d.url = n_(d.url, f)), f && (null == (u = a.exception) || null == (o = u.values) || o.forEach(function(e) {
                            e.value && (e.value = n_(e.value, f))
                        })), p = P, (v = U).length > 0 && (p.sdk = p.sdk || {}, p.sdk.integrations = tr(p.sdk.integrations || []).concat(tr(v))), this && this.emit("applyFrameMetadata", e), void 0 === e.type && (m = P, g = function(e) {
                            var t = to._sentryDebugIds,
                                n = to._debugIds;
                            if (!t && !n) return {};
                            var r = t ? Object.keys(t) : [],
                                a = n ? Object.keys(n) : [];
                            if (eg && r.length === eh && a.length === ey) return eg;
                            eh = r.length, ey = a.length, eg = {}, em || (em = {});
                            var i = function(t, n) {
                                var r = !0,
                                    a = !1,
                                    i = void 0;
                                try {
                                    for (var o, u = t[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                        var s = o.value,
                                            l = n[s],
                                            c = null == em ? void 0 : em[s];
                                        if (c && eg && l) eg[c[0]] = l, em && (em[s] = [c[0], l]);
                                        else if (l)
                                            for (var f = e(s), d = f.length - 1; d >= 0; d--) {
                                                var p = f[d],
                                                    v = null == p ? void 0 : p.filename;
                                                if (v && eg && em) {
                                                    eg[v] = l, em[s] = [v, l];
                                                    break
                                                }
                                            }
                                    }
                                } catch (e) {
                                    a = !0, i = e
                                } finally {
                                    try {
                                        r || null == u.return || u.return()
                                    } finally {
                                        if (a) throw i
                                    }
                                }
                            };
                            return t && i(r, t), n && i(a, n), eg
                        }(H.stackParser), null == (y = m.exception) || null == (h = y.values) || h.forEach(function(e) {
                            var t, n;
                            null == (n = e.stacktrace) || null == (t = n.frames) || t.forEach(function(e) {
                                e.filename && (e.debug_id = g[e.filename])
                            })
                        })), X = function(e, t) {
                            if (!t) return e;
                            var n = e ? e.clone() : new nT;
                            return n.update(t), n
                        }(n, t.captureContext), t.mechanism && nl(P, t.mechanism), W = this ? this.getEventProcessors() : [], D = al(r, X), (Y = tr(t.attachments || []).concat(tr(D.attachments))).length && (t.attachments = Y), G = D.fingerprint, j = D.span, M = D.breadcrumbs, z = D.sdkProcessingMetadata, b = P, E = (_ = D).extra, S = _.tags, w = _.user, T = _.contexts, I = _.level, N = _.transactionName, Object.keys(E).length && (b.extra = tE({}, E, b.extra)), Object.keys(S).length && (b.tags = tE({}, S, b.tags)), Object.keys(w).length && (b.user = tE({}, w, b.user)), Object.keys(T).length && (b.contexts = tE({}, T, b.contexts)), I && (b.level = I), N && "transaction" !== b.type && (b.transaction = N), j && function(e, t) {
                            e.contexts = tE({
                                trace: (r = (n = t.spanContext()).spanId, a = n.traceId, o = (i = n.isRemote) ? r : rl(t).parent_span_id, u = n4(t).scope, {
                                    parent_span_id: o,
                                    span_id: i ? (null == u ? void 0 : u.getPropagationContext().propagationSpanId) || ny() : r,
                                    trace_id: a
                                })
                            }, e.contexts), e.sdkProcessingMetadata = tE({
                                dynamicSamplingContext: r4(t)
                            }, e.sdkProcessingMetadata);
                            var n, r, a, i, o, u, s = rl(rE(t)).description;
                            s && !e.transaction && "transaction" === e.type && (e.transaction = s)
                        }(P, j), A = P, k = G, A.fingerprint = A.fingerprint ? Array.isArray(A.fingerprint) ? A.fingerprint : [A.fingerprint] : [], k && (A.fingerprint = A.fingerprint.concat(k)), A.fingerprint.length || delete A.fingerprint, x = P, R = M, O = tr(x.breadcrumbs || []).concat(tr(R)), x.breadcrumbs = O.length ? O : void 0, V = P, C = z, V.sdkProcessingMetadata = tE({}, V.sdkProcessingMetadata, C), J = tr(W).concat(tr(D.eventProcessors)), (t.data && !0 === t.data.__sentry__ ? ae(P) : function(e, t, n) {
                            var r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0;
                            try {
                                var a = function e(t, n, r, a) {
                                    var i = r[a];
                                    if (!t || !i) return t;
                                    var o = i(tE({}, t), n);
                                    return (ta && null === o && th.log('Event processor "'.concat(i.id || "?", '" dropped event')), tq(o)) ? o.then(function(t) {
                                        return e(t, n, r, a + 1)
                                    }) : e(o, n, r, a + 1)
                                }(t, n, e, r);
                                return tq(a) ? a : ae(a)
                            } catch (e) {
                                return at(e)
                            }
                        }(J, P, t)).then(function(e) {
                            return (e && function(e) {
                                var t, n, r = {};
                                if (null == (n = e.exception) || null == (t = n.values) || t.forEach(function(e) {
                                        var t, n;
                                        null == (n = e.stacktrace) || null == (t = n.frames) || t.forEach(function(e) {
                                            e.debug_id && (e.abs_path ? r[e.abs_path] = e.debug_id : e.filename && (r[e.filename] = e.debug_id), delete e.debug_id)
                                        })
                                    }), 0 !== Object.keys(r).length) {
                                    e.debug_meta = e.debug_meta || {}, e.debug_meta.images = e.debug_meta.images || [];
                                    var a = e.debug_meta.images;
                                    Object.entries(r).forEach(function(e) {
                                        var t = tF(e, 2),
                                            n = t[0],
                                            r = t[1];
                                        a.push({
                                            type: "sourcemap",
                                            code_file: n,
                                            debug_id: r
                                        })
                                    })
                                }
                            }(e), "number" == typeof L && L > 0) ? function(e, t, n) {
                                if (!e) return null;
                                var r, a, i = tE({}, e, e.breadcrumbs && {
                                    breadcrumbs: e.breadcrumbs.map(function(e) {
                                        return tE({}, e, e.data && {
                                            data: rF(e.data, t, n)
                                        })
                                    })
                                }, e.user && {
                                    user: rF(e.user, t, n)
                                }, e.contexts && {
                                    contexts: rF(e.contexts, t, n)
                                }, e.extra && {
                                    extra: rF(e.extra, t, n)
                                });
                                return (null == (r = e.contexts) ? void 0 : r.trace) && i.contexts && (i.contexts.trace = e.contexts.trace, e.contexts.trace.data && (i.contexts.trace.data = rF(e.contexts.trace.data, t, n))), e.spans && (i.spans = e.spans.map(function(e) {
                                    return tE({}, e, e.data && {
                                        data: rF(e.data, t, n)
                                    })
                                })), (null == (a = e.contexts) ? void 0 : a.flags) && i.contexts && (i.contexts.flags = rF(e.contexts.flags, 3, n)), i
                            }(e, L, F) : e
                        })).then(function(e) {
                            var r;
                            return null === e ? e : (K.emit("postprocessEvent", e, t), e.contexts = tE({
                                trace: tE({}, null == (r = e.contexts) ? void 0 : r.trace, function(e) {
                                    var t = null == ep ? void 0 : ep();
                                    if (t) return {
                                        trace_id: t.traceId,
                                        span_id: t.spanId
                                    };
                                    var n = e.getPropagationContext(),
                                        r = n.traceId,
                                        a = n.parentSpanId,
                                        i = {
                                            trace_id: r,
                                            span_id: n.propagationSpanId || ny()
                                        };
                                    return a && (i.parent_span_id = a), i
                                }(n))
                            }, e.contexts), e.sdkProcessingMetadata = tE({
                                dynamicSamplingContext: r9(K, n)
                            }, e.sdkProcessingMetadata), e)
                        })
                    }
                }, {
                    key: "_captureEvent",
                    value: function(e) {
                        var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                            n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : nL(),
                            r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : nB();
                        return ta && aS(e) && th.log("Captured error event `".concat(nU(e)[0] || "<unknown>", "`")), this._processEvent(e, t, n, r).then(function(e) {
                            return e.event_id
                        }, function(e) {
                            ta && (ag(e) ? th.log(e.message) : ay(e) ? th.warn(e.message) : th.warn(e))
                        })
                    }
                }, {
                    key: "_processEvent",
                    value: function(e, t, n, r) {
                        var a = this,
                            i = this.getOptions(),
                            o = i.sampleRate,
                            u = aw(e),
                            s = aS(e),
                            l = e.type || "error",
                            c = "before send for type `".concat(l, "`"),
                            f = void 0 === o ? void 0 : re(o);
                        if (s && "number" == typeof f && nr() > f) return this.recordDroppedEvent("sample_rate", "error"), at(ah("Discarding event because it's not included in the random sample (sampling rate = ".concat(o, ")")));
                        var d = aE(e.type);
                        return this._prepareEvent(e, t, n, r).then(function(e) {
                            var n;
                            if (null === e) throw a.recordDroppedEvent("event_processor", d), ah("An event processor returned `null`, will not send event.");
                            return (null == (n = t.data) ? void 0 : n.__sentry__) === !0 ? e : function(e, t) {
                                var n = "".concat(t, " must return `null` or a valid event.");
                                if (tq(e)) return e.then(function(e) {
                                    if (!tH(e) && null !== e) throw am(n);
                                    return e
                                }, function(e) {
                                    throw am("".concat(t, " rejected with ").concat(e))
                                });
                                if (!tH(e) && null !== e) throw am(n);
                                return e
                            }(function(e, t, n, r) {
                                var a = t.beforeSend,
                                    i = t.beforeSendTransaction,
                                    o = t.ignoreSpans,
                                    u = !r8(t.beforeSendSpan) && t.beforeSendSpan,
                                    s = n;
                                if (aS(s) && a) return a(s, r);
                                if (aw(s)) {
                                    if (u || o) {
                                        var l = (m = (v = null != (f = null == (p = (c = s).contexts) ? void 0 : p.trace) ? f : {}).trace_id, h = v.parent_span_id, y = v.span_id, g = v.status, b = v.origin, _ = v.data, E = v.op, {
                                            data: null != _ ? _ : {},
                                            description: c.transaction,
                                            op: E,
                                            parent_span_id: h,
                                            span_id: null != y ? y : "",
                                            start_timestamp: null != (d = c.start_timestamp) ? d : 0,
                                            status: g,
                                            timestamp: c.timestamp,
                                            trace_id: null != m ? m : "",
                                            origin: b,
                                            profile_id: null == _ ? void 0 : _[n1],
                                            exclusive_time: null == _ ? void 0 : _[n2],
                                            measurements: c.measurements,
                                            is_segment: !0
                                        });
                                        if ((null == o ? void 0 : o.length) && r7(l, o)) return null;
                                        if (u) {
                                            var c, f, d, p, v, m, h, y, g, b, _, E, S = u(l);
                                            S ? s = nh(n, {
                                                type: "transaction",
                                                timestamp: S.timestamp,
                                                start_timestamp: S.start_timestamp,
                                                transaction: S.description,
                                                contexts: {
                                                    trace: {
                                                        trace_id: S.trace_id,
                                                        span_id: S.span_id,
                                                        parent_span_id: S.parent_span_id,
                                                        op: S.op,
                                                        status: S.status,
                                                        origin: S.origin,
                                                        data: tE({}, S.data, S.profile_id && t_({}, n1, S.profile_id), S.exclusive_time && t_({}, n2, S.exclusive_time))
                                                    }
                                                },
                                                measurements: S.measurements
                                            }) : rT()
                                        }
                                        if (s.spans) {
                                            var w = [],
                                                T = s.spans,
                                                I = !0,
                                                N = !1,
                                                A = void 0;
                                            try {
                                                for (var k, x = T[Symbol.iterator](); !(I = (k = x.next()).done); I = !0) {
                                                    var R = k.value;
                                                    if ((null == o ? void 0 : o.length) && r7(R, o)) {
                                                        ! function(e, t) {
                                                            var n = t.parent_span_id,
                                                                r = t.span_id;
                                                            if (n) {
                                                                var a = !0,
                                                                    i = !1,
                                                                    o = void 0;
                                                                try {
                                                                    for (var u, s = e[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                                                                        var l = u.value;
                                                                        l.parent_span_id === r && (l.parent_span_id = n)
                                                                    }
                                                                } catch (e) {
                                                                    i = !0, o = e
                                                                } finally {
                                                                    try {
                                                                        a || null == s.return || s.return()
                                                                    } finally {
                                                                        if (i) throw o
                                                                    }
                                                                }
                                                            }
                                                        }(T, R);
                                                        continue
                                                    }
                                                    if (u) {
                                                        var O = u(R);
                                                        O ? w.push(O) : (rT(), w.push(R))
                                                    } else w.push(R)
                                                }
                                            } catch (e) {
                                                N = !0, A = e
                                            } finally {
                                                try {
                                                    I || null == x.return || x.return()
                                                } finally {
                                                    if (N) throw A
                                                }
                                            }
                                            var V = s.spans.length - w.length;
                                            V && e.recordDroppedEvent("before_send", "span", V), s.spans = w
                                        }
                                    }
                                    if (i) {
                                        if (s.spans) {
                                            var C = s.spans.length;
                                            s.sdkProcessingMetadata = tS(tE({}, n.sdkProcessingMetadata), {
                                                spanCountBeforeProcessing: C
                                            })
                                        }
                                        return i(s, r)
                                    }
                                }
                                return s
                            }(a, i, e, t), c)
                        }).then(function(i) {
                            if (null === i) {
                                if (a.recordDroppedEvent("before_send", d), u) {
                                    var o = 1 + (e.spans || []).length;
                                    a.recordDroppedEvent("before_send", "span", o)
                                }
                                throw ah("".concat(c, " returned `null`, will not send event."))
                            }
                            var l = n.getSession() || r.getSession();
                            if (s && l && a._updateSessionFromEvent(l, i), u) {
                                var f, p = ((null == (f = i.sdkProcessingMetadata) ? void 0 : f.spanCountBeforeProcessing) || 0) - (i.spans ? i.spans.length : 0);
                                p > 0 && a.recordDroppedEvent("before_send", "span", p)
                            }
                            var v = i.transaction_info;
                            return u && v && i.transaction !== e.transaction && (i.transaction_info = tS(tE({}, v), {
                                source: "custom"
                            })), a.sendEvent(i, t), i
                        }).then(null, function(e) {
                            if (ag(e) || ay(e)) throw e;
                            throw a.captureException(e, {
                                mechanism: {
                                    handled: !1,
                                    type: "internal"
                                },
                                data: {
                                    __sentry__: !0
                                },
                                originalException: e
                            }), am("Event processing pipeline threw an error, original event will not be sent. Details have been sent as a new event.\nReason: ".concat(e))
                        })
                    }
                }, {
                    key: "_process",
                    value: function(e, t) {
                        var n = this;
                        this._numProcessing++, this._promiseBuffer.add(e).then(function(e) {
                            return n._numProcessing--, e
                        }, function(e) {
                            return n._numProcessing--, e === aa && n.recordDroppedEvent("queue_overflow", t), e
                        })
                    }
                }, {
                    key: "_clearOutcomes",
                    value: function() {
                        var e = this._outcomes;
                        return this._outcomes = {}, Object.entries(e).map(function(e) {
                            var t = tF(e, 2),
                                n = t[0],
                                r = t[1],
                                a = tF(n.split(":"), 2);
                            return {
                                reason: a[0],
                                category: a[1],
                                quantity: r
                            }
                        })
                    }
                }, {
                    key: "_flushOutcomes",
                    value: function() {
                        ta && th.log("Flushing outcomes...");
                        var e, t = this._clearOutcomes();
                        if (0 === t.length) {
                            ta && th.log("No outcomes to send");
                            return
                        }
                        if (!this._dsn) {
                            ta && th.log("No dsn provided, will not send outcomes");
                            return
                        }
                        ta && th.log("Sending outcomes:", t);
                        var n = rP((e = this._options.tunnel && rZ(this._dsn)) ? {
                            dsn: e
                        } : {}, [
                            [{
                                type: "client_report"
                            }, {
                                timestamp: nf(),
                                discarded_events: t
                            }]
                        ]);
                        this.sendEnvelope(n)
                    }
                }]), e
            }();

            function aE(e) {
                return "replay_event" === e ? "replay" : e || "error"
            }

            function aS(e) {
                return void 0 === e.type
            }

            function aw(e) {
                return "transaction" === e.type
            }

            function aT(e) {
                var t = 0;
                return e.name && (t += 2 * e.name.length), (t += 8) + aN(e.attributes)
            }

            function aI(e) {
                var t = 0;
                return e.message && (t += 2 * e.message.length), t + aN(e.attributes)
            }

            function aN(e) {
                if (!e) return 0;
                var t = 0;
                return Object.values(e).forEach(function(e) {
                    Array.isArray(e) ? t += e.length * aA(e[0]) : tK(e) ? t += aA(e) : t += 100
                }), t
            }

            function aA(e) {
                return "string" == typeof e ? 2 * e.length : "number" == typeof e ? 8 : 4 * ("boolean" == typeof e)
            }

            function ak(e) {
                return tY(e) && "__sentry_fetch_url_host__" in e && "string" == typeof e.__sentry_fetch_url_host__ ? "".concat(e.message, " (").concat(e.__sentry_fetch_url_host__, ")") : e.message
            }

            function ax(e, t) {
                var n, r, a, i, o = aO(e, t),
                    u = {
                        type: !(r = null == (n = t) ? void 0 : n.name) && aC(n) ? n.message && Array.isArray(n.message) && 2 == n.message.length ? n.message[0] : "WebAssembly.Exception" : r,
                        value: (i = null == (a = t) ? void 0 : a.message, aC(a) ? Array.isArray(a.message) && 2 == a.message.length ? a.message[1] : "wasm exception" : i ? i.error && "string" == typeof i.error.message ? ak(i.error) : ak(a) : "No error message")
                    };
                return o.length && (u.stacktrace = {
                    frames: o
                }), void 0 === u.type && "" === u.value && (u.value = "Unrecoverable error caught"), u
            }

            function aR(e, t) {
                return {
                    exception: {
                        values: [ax(e, t)]
                    }
                }
            }

            function aO(e, t) {
                var n, r, a = t.stacktrace || t.stack || "",
                    i = (n = t) && aV.test(n.message) ? 1 : 0,
                    o = "number" == typeof(r = t).framesToPop ? r.framesToPop : 0;
                try {
                    return e(a, i, o)
                } catch (e) {}
                return []
            }
            var aV = /Minified React error #\d+;/i;

            function aC(e) {
                return "u" > typeof WebAssembly && void 0 !== WebAssembly.Exception && (0, e7._)(e, WebAssembly.Exception)
            }

            function aZ(e, t, n, r, a) {
                var i;
                if (tj(t) && t.error) return aR(e, t.error);
                if (tM(t) || tG(t, "DOMException")) {
                    if ("stack" in t) i = aR(e, t);
                    else {
                        var o = t.name || (tM(t) ? "DOMError" : "DOMException"),
                            u = t.message ? "".concat(o, ": ").concat(t.message) : o;
                        ns(i = aL(e, u, n, r), u)
                    }
                    return "code" in t && (i.tags = tS(tE({}, i.tags), {
                        "DOMException.code": "".concat(t.code)
                    })), i
                }
                return tY(t) ? aR(e, t) : (tH(t) || tQ(t) ? nl(i = function(e, t, n, r) {
                    var a = nP(),
                        i = null == a ? void 0 : a.getOptions().normalizeDepth,
                        o = Object.values(t).find(function(e) {
                            return (0, e7._)(e, Error)
                        }),
                        u = {
                            __serialized__: function e(t) {
                                var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 3,
                                    r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 102400,
                                    a = rF(t, n);
                                return ~-encodeURI(JSON.stringify(a)).split(/%..|./).length > r ? e(t, n - 1, r) : a
                            }(t, i)
                        };
                    if (o) return {
                        exception: {
                            values: [ax(e, o)]
                        },
                        extra: u
                    };
                    var s = {
                        exception: {
                            values: [{
                                type: tQ(t) ? t.constructor.name : r ? "UnhandledRejection" : "Error",
                                value: function(e, t) {
                                    var n, r = t.isUnhandledRejection,
                                        a = ((n = Object.keys(t7(e))).sort(), n[0] ? n.join(", ") : "[object has no keys]"),
                                        i = r ? "promise rejection" : "exception";
                                    if (tj(e)) return "Event `ErrorEvent` captured as ".concat(i, " with message `").concat(e.message, "`");
                                    if (tQ(e)) {
                                        var o = function(e) {
                                            try {
                                                var t = Object.getPrototypeOf(e);
                                                return t ? t.constructor.name : void 0
                                            } catch (e) {}
                                        }(e);
                                        return "Event `".concat(o, "` (type=").concat(e.type, ") captured as ").concat(i)
                                    }
                                    return "Object captured as ".concat(i, " with keys: ").concat(a)
                                }(t, {
                                    isUnhandledRejection: r
                                })
                            }]
                        },
                        extra: u
                    };
                    if (n) {
                        var l = aO(e, n);
                        l.length && (s.exception.values[0].stacktrace = {
                            frames: l
                        })
                    }
                    return s
                }(e, t, n, a), {
                    synthetic: !0
                }) : (ns(i = aL(e, t, n, r), "".concat(t), void 0), nl(i, {
                    synthetic: !0
                })), i)
            }

            function aL(e, t, n, r) {
                var a = {};
                if (r && n) {
                    var i = aO(e, n);
                    i.length && (a.exception = {
                        values: [{
                            value: t,
                            stacktrace: {
                                frames: i
                            }
                        }]
                    }), nl(a, {
                        synthetic: !0
                    })
                }
                return tJ(t) ? a.logentry = {
                    message: t.__sentry_template_string__,
                    params: t.__sentry_template_values__
                } : a.message = t, a
            }

            function aB(e, t) {
                return nL().captureException(e, function(e) {
                    if (e) {
                        var t;
                        return (t = e, (0, e7._)(t, nT) || "function" == typeof t || Object.keys(e).some(function(e) {
                            return ac.includes(e)
                        })) ? {
                            captureContext: e
                        } : e
                    }
                }(t))
            }

            function aF(e, t) {
                return nL().captureEvent(e, t)
            }

            function aP(e, t) {
                nB().setTag(e, t)
            }

            function aU(e) {
                var t, n, r, a = nB(),
                    i = al(a, nL()).user,
                    o = (to.navigator || {}).userAgent,
                    u = (t = tE({
                        user: i
                    }, o && {
                        userAgent: o
                    }, e), n = nd(), r = {
                        sid: ni(),
                        init: !0,
                        timestamp: n,
                        started: n,
                        duration: 0,
                        status: "ok",
                        errors: 0,
                        ignoreDuration: !1,
                        toJSON: function() {
                            var e;
                            return e = r, {
                                sid: "".concat(e.sid),
                                init: e.init,
                                started: new Date(1e3 * e.started).toISOString(),
                                timestamp: new Date(1e3 * e.timestamp).toISOString(),
                                status: e.status,
                                errors: e.errors,
                                did: "number" == typeof e.did || "string" == typeof e.did ? "".concat(e.did) : void 0,
                                duration: e.duration,
                                abnormal_mechanism: e.abnormal_mechanism,
                                attrs: {
                                    release: e.release,
                                    environment: e.environment,
                                    ip_address: e.ipAddress,
                                    user_agent: e.userAgent
                                }
                            }
                        }
                    }, t && nm(r, t), r),
                    s = a.getSession();
                return (null == s ? void 0 : s.status) === "ok" && nm(s, {
                    status: "exited"
                }), aX(), a.setSession(u), u
            }

            function aX() {
                var e, t = nB(),
                    n = nL().getSession() || t.getSession();
                n && (e = {}, "ok" === n.status && (e = {
                    status: "exited"
                }), nm(n, e)), aW(), t.setSession()
            }

            function aW() {
                var e = nB(),
                    t = nP(),
                    n = e.getSession();
                n && t && t.captureSession(n)
            }

            function aD() {
                var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                e ? aX() : aW()
            }
            var aY = 0;

            function aG(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                if ("function" != typeof e) return e;
                try {
                    var n = e.__sentry_wrapped__;
                    if (n)
                        if ("function" == typeof n) return n;
                        else return e;
                    if (t6(e)) return e
                } catch (t) {
                    return e
                }
                var r = function() {
                    for (var n = arguments.length, r = Array(n), a = 0; a < n; a++) r[a] = arguments[a];
                    try {
                        var i = r.map(function(e) {
                            return aG(e, t)
                        });
                        return e.apply(this, i)
                    } catch (e) {
                        throw aY++, setTimeout(function() {
                            aY--
                        }), nF(function(n) {
                            n.addEventProcessor(function(e) {
                                return t.mechanism && (ns(e, void 0, void 0), nl(e, t.mechanism)), e.extra = tS(tE({}, e.extra), {
                                    arguments: r
                                }), e
                            }), aB(e)
                        }), e
                    }
                };
                try {
                    for (var a in e) Object.prototype.hasOwnProperty.call(e, a) && (r[a] = e[a])
                } catch (e) {}
                t8(r, e), t4(e, "__sentry_wrapped__", r);
                try {
                    Object.getOwnPropertyDescriptor(r, "name").configurable && Object.defineProperty(r, "name", {
                        get: function() {
                            return e.name
                        }
                    })
                } catch (e) {}
                return r
            }

            function aj() {
                var e = t3(),
                    t = (to.document || {}).referrer,
                    n = (to.navigator || {}).userAgent;
                return {
                    url: e,
                    headers: tE({}, t && {
                        Referer: t
                    }, n && {
                        "User-Agent": n
                    })
                }
            }
            var aM = function(e) {
                    function t(e) {
                        tP(this, t);
                        var n, r, a, i, o, u = (n = e, tE({
                            release: "string" == typeof __SENTRY_RELEASE__ ? __SENTRY_RELEASE__ : null == (r = to.SENTRY_RELEASE) ? void 0 : r.id,
                            sendClientReports: !0,
                            parentSpanIsAlwaysRootSpan: !0
                        }, n));
                        ! function(e, t) {
                            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : [t],
                                r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : "npm",
                                a = (e._metadata = e._metadata || {}).sdk = e._metadata.sdk || {};
                            a.name || (a.name = "sentry.javascript.".concat(t), a.packages = n.map(function(e) {
                                return {
                                    name: "".concat(r, ":@sentry/").concat(e),
                                    version: ti
                                }
                            }), a.version = ti)
                        }(u, "browser", ["browser"], to.SENTRY_SDK_SOURCE || (0, rO.e)()), (null == (o = u._metadata) ? void 0 : o.sdk) && (u._metadata.sdk.settings = tE({
                            infer_ip: u.sendDefaultPii ? "auto" : "never"
                        }, u._metadata.sdk.settings));
                        var s = (a = rA(this, t, [u]))._options,
                            l = s.sendDefaultPii,
                            c = s.sendClientReports,
                            f = s.enableLogs,
                            d = s._experiments,
                            p = s.enableMetrics,
                            v = null == (i = null != p ? p : null == d ? void 0 : d.enableMetrics) || i;
                        return to.document && (c || f || v) && to.document.addEventListener("visibilitychange", function() {
                            "hidden" === to.document.visibilityState && (c && a._flushOutcomes(), f && rM(a), v && rJ(a))
                        }), l && a.on("beforeSendSession", rH), a
                    }
                    return rR(t, e), tX(t, [{
                        key: "eventFromException",
                        value: function(e, t) {
                            var n, r, a;
                            return n = this._options.stackParser, r = this._options.attachStacktrace, nl(a = aZ(n, e, (null == t ? void 0 : t.syntheticException) || void 0, r)), a.level = "error", (null == t ? void 0 : t.event_id) && (a.event_id = t.event_id), ae(a)
                        }
                    }, {
                        key: "eventFromMessage",
                        value: function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "info",
                                n = arguments.length > 2 ? arguments[2] : void 0;
                            return function(e, t) {
                                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "info",
                                    r = arguments.length > 3 ? arguments[3] : void 0,
                                    a = arguments.length > 4 ? arguments[4] : void 0,
                                    i = aL(e, t, (null == r ? void 0 : r.syntheticException) || void 0, a);
                                return i.level = n, (null == r ? void 0 : r.event_id) && (i.event_id = r.event_id), ae(i)
                            }(this._options.stackParser, e, t, n, this._options.attachStacktrace)
                        }
                    }, {
                        key: "_prepareEvent",
                        value: function(e, n, r, a) {
                            return e.platform = e.platform || "javascript", rk(rI(t.prototype), "_prepareEvent", this).call(this, e, n, r, a)
                        }
                    }]), t
                }(a_),
                az = {},
                aJ = {};

            function aK(e, t) {
                az[e] = az[e] || [], az[e].push(t)
            }

            function aH(e, t) {
                if (!aJ[e]) {
                    aJ[e] = !0;
                    try {
                        t()
                    } catch (t) {
                        ta && th.error("Error while instrumenting ".concat(e), t)
                    }
                }
            }

            function aQ(e, t) {
                var n = e && az[e];
                if (n) {
                    var r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = n[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = o.value;
                            try {
                                s(t)
                            } catch (t) {
                                ta && th.error("Error while triggering instrumentation handler.\nType: ".concat(e, "\nName: ").concat(tk(s), "\nError:"), t)
                            }
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                }
            }

            function aq() {
                "console" in to && tc.forEach(function(e) {
                    e in to.console && t9(to.console, e, function(t) {
                        return tf[e] = t,
                            function() {
                                for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                                aQ("console", {
                                    args: n,
                                    level: e
                                });
                                var a = tf[e];
                                null == a || a.apply(to.console, n)
                            }
                    })
                })
            }

            function a$(e) {
                return e && /^function\s+\w+\(\)\s+\{\s+\[native code\]\s+\}$/.test(e.toString())
            }

            function a0(e, t) {
                var n = "fetch";
                aK(n, e), aH(n, function() {
                    return a1(void 0, t)
                })
            }

            function a1(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                (!t || function() {
                    if ("string" == typeof EdgeRuntime) return !0;
                    if (! function() {
                            if (!("fetch" in to)) return !1;
                            try {
                                return new Headers, new Request("data:,"), new Response, !0
                            } catch (e) {
                                return !1
                            }
                        }()) return !1;
                    if (a$(to.fetch)) return !0;
                    var e = !1,
                        t = to.document;
                    if (t && "function" == typeof t.createElement) try {
                        var n, r = t.createElement("iframe");
                        r.hidden = !0, t.head.appendChild(r), (null == (n = r.contentWindow) ? void 0 : n.fetch) && (e = a$(r.contentWindow.fetch)), t.head.removeChild(r)
                    } catch (e) {
                        ta && th.warn("Could not create sandbox iframe for pure fetch check, bailing to window.fetch: ", e)
                    }
                    return e
                }()) && t9(to, "fetch", function(t) {
                    return function() {
                        for (var n = arguments.length, r = Array(n), a = 0; a < n; a++) r[a] = arguments[a];
                        var i = Error(),
                            o = function(e) {
                                if (0 === e.length) return {
                                    method: "GET",
                                    url: ""
                                };
                                if (2 === e.length) {
                                    var t = tF(e, 2),
                                        n = t[0],
                                        r = t[1];
                                    return {
                                        url: a5(n),
                                        method: a3(r, "method") ? String(r.method).toUpperCase() : t1(n) && a3(n, "method") ? String(n.method).toUpperCase() : "GET"
                                    }
                                }
                                var a = e[0];
                                return {
                                    url: a5(a),
                                    method: a3(a, "method") ? String(a.method).toUpperCase() : "GET"
                                }
                            }(r),
                            u = {
                                args: r,
                                fetchData: {
                                    method: o.method,
                                    url: o.url
                                },
                                startTimestamp: 1e3 * nd(),
                                virtualError: i,
                                headers: function(e) {
                                    var t = tF(e, 2),
                                        n = t[0],
                                        r = t[1];
                                    try {
                                        if ((void 0 === r ? "undefined" : (0, tW._)(r)) === "object" && null !== r && "headers" in r && r.headers) return new Headers(r.headers);
                                        if (t1(n)) return new Headers(n.headers)
                                    } catch (e) {}
                                }(r)
                            };
                        return e || aQ("fetch", tE({}, u)), t.apply(to, r).then(function(t) {
                            return rq(function() {
                                return r$(this, function(n) {
                                    return e ? e(t) : aQ("fetch", tS(tE({}, u), {
                                        endTimestamp: 1e3 * nd(),
                                        response: t
                                    })), [2, t]
                                })
                            })()
                        }, function(e) {
                            aQ("fetch", tS(tE({}, u), {
                                endTimestamp: 1e3 * nd(),
                                error: e
                            })), tY(e) && void 0 === e.stack && (e.stack = i.stack, t4(e, "framesToPop", 1));
                            var t, n = nP(),
                                r = null != (t = null == n ? void 0 : n.getOptions().enhanceFetchErrorMessages) ? t : "always";
                            if (!1 !== r && (0, e7._)(e, TypeError) && ("Failed to fetch" === e.message || "Load failed" === e.message || "NetworkError when attempting to fetch resource." === e.message)) try {
                                var a = new URL(u.fetchData.url).host;
                                "always" === r ? e.message = "".concat(e.message, " (").concat(a, ")") : t4(e, "__sentry_fetch_url_host__", a)
                            } catch (e) {}
                            throw e
                        })
                    }
                })
            }

            function a2(e) {
                var t, n, r;
                try {
                    t = e.clone()
                } catch (e) {
                    return
                }
                n = t, r = function() {
                    aQ("fetch-body-resolved", {
                        endTimestamp: 1e3 * nd(),
                        response: e
                    })
                }, rq(function() {
                    var e, t, a, i, o, u;
                    return r$(this, function(s) {
                        switch (s.label) {
                            case 0:
                                if (!(null == n ? void 0 : n.body)) return [3, 8];
                                t = (e = n.body).getReader(), a = setTimeout(function() {
                                    e.cancel().then(null, function() {})
                                }, 9e4), i = !0, s.label = 1;
                            case 1:
                                if (!i) return [3, 7];
                                o = void 0, s.label = 2;
                            case 2:
                                return s.trys.push([2, 4, 5, 6]), o = setTimeout(function() {
                                    e.cancel().then(null, function() {})
                                }, 5e3), [4, t.read()];
                            case 3:
                                return u = s.sent().done, clearTimeout(o), u && (r(), i = !1), [3, 6];
                            case 4:
                                return s.sent(), i = !1, [3, 6];
                            case 5:
                                return clearTimeout(o), [7];
                            case 6:
                                return [3, 1];
                            case 7:
                                clearTimeout(a), t.releaseLock(), e.cancel().then(null, function() {}), s.label = 8;
                            case 8:
                                return [2]
                        }
                    })
                })()
            }

            function a3(e, t) {
                return !!e && (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && !!e[t]
            }

            function a5(e) {
                return "string" == typeof e ? e : e ? a3(e, "url") ? e.url : e.toString ? e.toString() : "" : ""
            }

            function a9(e, t) {
                var n = nP(),
                    r = nB();
                if (n) {
                    var a = n.getOptions(),
                        i = a.beforeBreadcrumb,
                        o = void 0 === i ? null : i,
                        u = a.maxBreadcrumbs,
                        s = void 0 === u ? 100 : u;
                    if (!(s <= 0)) {
                        var l = tE({
                                timestamp: nf()
                            }, e),
                            c = o ? td(function() {
                                return o(l, t)
                            }) : l;
                        null !== c && (n.emit && n.emit("beforeAddBreadcrumb", c, t), r.addBreadcrumb(c, s))
                    }
                }
            }

            function a4(e) {
                if (void 0 !== e) return e >= 400 && e < 500 ? "warning" : e >= 500 ? "error" : void 0
            }

            function a8(e) {
                return "isRelative" in e
            }

            function a6(e, t) {
                var n = 0 >= e.indexOf("://") && 0 !== e.indexOf("//"),
                    r = null != t ? t : n ? "thismessage:/" : void 0;
                try {
                    if ("canParse" in URL && !URL.canParse(e, r)) return;
                    var a = new URL(e, r);
                    if (n) return {
                        isRelative: n,
                        pathname: a.pathname,
                        search: a.search,
                        hash: a.hash
                    };
                    return a
                } catch (e) {}
            }

            function a7(e) {
                if (!e) return {};
                var t = e.match(/^(([^:/?#]+):)?(\/\/([^/?#]*))?([^?#]*)(\?([^#]*))?(#(.*))?$/);
                if (!t) return {};
                var n = t[6] || "",
                    r = t[8] || "";
                return {
                    host: t[4],
                    path: t[5],
                    protocol: t[2],
                    search: n,
                    hash: r,
                    relative: t[5] + n + r
                }
            }

            function ie(e) {
                var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1];
                if (e.startsWith("data:")) {
                    var n = e.match(/^data:([^;,]+)/),
                        r = n ? n[1] : "text/plain",
                        a = e.includes(";base64,"),
                        i = e.indexOf(","),
                        o = "";
                    if (t && -1 !== i) {
                        var u = e.slice(i + 1);
                        o = u.length > 10 ? "".concat(u.slice(0, 10), "... [truncated]") : u
                    }
                    return "data:".concat(r).concat(a ? ",base64" : "").concat(o ? ",".concat(o) : "")
                }
                return e
            }

            function it() {
                if (to.document) {
                    var e = aQ.bind(null, "dom"),
                        t = ir(e, !0);
                    to.document.addEventListener("click", t, !1), to.document.addEventListener("keypress", t, !1), ["EventTarget", "Node"].forEach(function(t) {
                        var n, r, a = null == (n = to[t]) ? void 0 : n.prototype;
                        (null == a || null == (r = a.hasOwnProperty) ? void 0 : r.call(a, "addEventListener")) && (t9(a, "addEventListener", function(t) {
                            return function(n, r, a) {
                                if ("click" === n || "keypress" == n) try {
                                    var i = this.__sentry_instrumentation_handlers__ = this.__sentry_instrumentation_handlers__ || {},
                                        o = i[n] = i[n] || {
                                            refCount: 0
                                        };
                                    if (!o.handler) {
                                        var u = ir(e);
                                        o.handler = u, t.call(this, n, u, a)
                                    }
                                    o.refCount++
                                } catch (e) {}
                                return t.call(this, n, r, a)
                            }
                        }), t9(a, "removeEventListener", function(e) {
                            return function(t, n, r) {
                                if ("click" === t || "keypress" == t) try {
                                    var a = this.__sentry_instrumentation_handlers__ || {},
                                        i = a[t];
                                    i && (i.refCount--, i.refCount <= 0 && (e.call(this, t, i.handler, r), i.handler = void 0, delete a[t]), 0 === Object.keys(a).length && delete this.__sentry_instrumentation_handlers__)
                                } catch (e) {}
                                return e.call(this, t, n, r)
                            }
                        }))
                    })
                }
            }

            function ir(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return function(n) {
                    if (n && !n._sentryCaptured) {
                        var r, a = function(e) {
                            try {
                                return e.target
                            } catch (e) {
                                return null
                            }
                        }(n);
                        if (r = n.type, "keypress" !== r || null != a && a.tagName && ("INPUT" === a.tagName || "TEXTAREA" === a.tagName || a.isContentEditable || 0)) {
                            t4(n, "_sentryCaptured", !0), a && !a._sentryId && t4(a, "_sentryId", ni());
                            var i = "keypress" === n.type ? "input" : n.type;
                            ! function(e) {
                                if (e.type !== e_) return !1;
                                try {
                                    if (!e.target || e.target._sentryId !== eE) return !1
                                } catch (e) {}
                                return !0
                            }(n) && (e({
                                event: n,
                                name: i,
                                global: t
                            }), e_ = n.type, eE = a ? a._sentryId : void 0), clearTimeout(eb), eb = to.setTimeout(function() {
                                eE = void 0, e_ = void 0
                            }, 1e3)
                        }
                    }
                }
            }
            var ia = "__sentry_xhr_v3__";

            function ii(e) {
                aK("xhr", e), aH("xhr", io)
            }

            function io() {
                if (to.XMLHttpRequest) {
                    var e = XMLHttpRequest.prototype;
                    e.open = new Proxy(e.open, {
                        apply: function(e, t, n) {
                            var r = Error(),
                                a = 1e3 * nd(),
                                i = tz(n[0]) ? n[0].toUpperCase() : void 0,
                                o = function(e) {
                                    if (tz(e)) return e;
                                    try {
                                        return e.toString()
                                    } catch (e) {}
                                }(n[1]);
                            if (!i || !o) return e.apply(t, n);
                            t[ia] = {
                                method: i,
                                url: o,
                                request_headers: {}
                            }, "POST" === i && o.match(/sentry_key/) && (t.__sentry_own_request__ = !0);
                            var u = function() {
                                var e = t[ia];
                                if (e && 4 === t.readyState) {
                                    try {
                                        e.status_code = t.status
                                    } catch (e) {}
                                    aQ("xhr", {
                                        endTimestamp: 1e3 * nd(),
                                        startTimestamp: a,
                                        xhr: t,
                                        virtualError: r
                                    })
                                }
                            };
                            return "onreadystatechange" in t && "function" == typeof t.onreadystatechange ? t.onreadystatechange = new Proxy(t.onreadystatechange, {
                                apply: function(e, t, n) {
                                    return u(), e.apply(t, n)
                                }
                            }) : t.addEventListener("readystatechange", u), t.setRequestHeader = new Proxy(t.setRequestHeader, {
                                apply: function(e, t, n) {
                                    var r = tF(n, 2),
                                        a = r[0],
                                        i = r[1],
                                        o = t[ia];
                                    return o && tz(a) && tz(i) && (o.request_headers[a.toLowerCase()] = i), e.apply(t, n)
                                }
                            }), e.apply(t, n)
                        }
                    }), e.send = new Proxy(e.send, {
                        apply: function(e, t, n) {
                            var r = t[ia];
                            return r && (void 0 !== n[0] && (r.body = n[0]), aQ("xhr", {
                                startTimestamp: 1e3 * nd(),
                                xhr: t
                            })), e.apply(t, n)
                        }
                    })
                }
            }

            function iu(e) {
                var t = "history";
                aK(t, e), aH(t, is)
            }

            function is() {
                function e(e) {
                    return function() {
                        for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                        var a = n.length > 2 ? n[2] : void 0;
                        if (a) {
                            var i = eS,
                                o = function(e) {
                                    try {
                                        return new URL(e, to.location.origin).toString()
                                    } catch (t) {
                                        return e
                                    }
                                }(String(a));
                            if (eS = o, i === o) return e.apply(this, n);
                            aQ("history", {
                                from: i,
                                to: o
                            })
                        }
                        return e.apply(this, n)
                    }
                }
                to.addEventListener("popstate", function() {
                    var e = to.location.href,
                        t = eS;
                    eS = e, t !== e && aQ("history", {
                        from: t,
                        to: e
                    })
                }), "history" in to && to.history && (t9(to.history, "pushState", e), t9(to.history, "replaceState", e))
            }
            var il = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
                ic = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = tE({
                            console: !0,
                            dom: !0,
                            fetch: !0,
                            history: !0,
                            sentry: !0,
                            xhr: !0
                        }, e);
                    return {
                        name: "Breadcrumbs",
                        setup: function(e) {
                            var n, r, a, i, o, u, s;
                            t.console && (n = e, aK("console", function(e) {
                                if (nP() === n) {
                                    var t, r = {
                                        category: "console",
                                        data: {
                                            arguments: e.args,
                                            logger: "console"
                                        },
                                        level: "warn" === (t = e.level) ? "warning" : ["fatal", "error", "warning", "log", "info", "debug"].includes(t) ? t : "log",
                                        message: nE(e.args, " ")
                                    };
                                    if ("assert" === e.level)
                                        if (!1 !== e.args[0]) return;
                                        else r.message = "Assertion failed: ".concat(nE(e.args.slice(1), " ") || "console.assert"), r.data.arguments = e.args.slice(1);
                                    a9(r, {
                                        input: e.args,
                                        level: e.level
                                    })
                                }
                            }), aH("console", aq)), t.dom && (aK("dom", (r = e, a = t.dom, function(e) {
                                if (nP() === r) {
                                    var t, n, i = (void 0 === a ? "undefined" : (0, tW._)(a)) === "object" ? a.serializeAttribute : void 0,
                                        o = (void 0 === a ? "undefined" : (0, tW._)(a)) === "object" && "number" == typeof a.maxStringLength ? a.maxStringLength : void 0;
                                    o && o > 1024 && (il && th.warn("`dom.maxStringLength` cannot exceed ".concat(1024, ", but a value of ").concat(o, " was configured. Sentry will use ").concat(1024, " instead.")), o = 1024), "string" == typeof i && (i = [i]);
                                    try {
                                        var u, s = e.event,
                                            l = (u = s) && u.target ? s.target : s;
                                        t = t2(l, {
                                            keyAttrs: i,
                                            maxStringLength: o
                                        }), n = t5(l)
                                    } catch (e) {
                                        t = "<unknown>"
                                    }
                                    if (0 !== t.length) {
                                        var c = {
                                            category: "ui.".concat(e.name),
                                            message: t
                                        };
                                        n && (c.data = {
                                            "ui.component_name": n
                                        }), a9(c, {
                                            event: e.event,
                                            name: e.name,
                                            global: e.global
                                        })
                                    }
                                }
                            })), aH("dom", it)), t.xhr && ii((i = e, function(e) {
                                if (nP() === i) {
                                    var t = e.startTimestamp,
                                        n = e.endTimestamp,
                                        r = e.xhr[ia];
                                    if (t && n && r) {
                                        var a = r.method,
                                            o = r.url,
                                            u = r.status_code,
                                            s = r.body,
                                            l = {
                                                xhr: e.xhr,
                                                input: s,
                                                startTimestamp: t,
                                                endTimestamp: n
                                            },
                                            c = {
                                                category: "xhr",
                                                data: {
                                                    method: a,
                                                    url: o,
                                                    status_code: u
                                                },
                                                type: "http",
                                                level: a4(u)
                                            };
                                        i.emit("beforeOutgoingRequestBreadcrumb", c, l), a9(c, l)
                                    }
                                }
                            })), t.fetch && a0((o = e, function(e) {
                                if (nP() === o) {
                                    var t = e.startTimestamp,
                                        n = e.endTimestamp;
                                    if (n && (!e.fetchData.url.match(/sentry_key/) || "POST" !== e.fetchData.method))
                                        if (e.error) {
                                            var r = {
                                                    data: e.error,
                                                    input: e.args,
                                                    startTimestamp: t,
                                                    endTimestamp: n
                                                },
                                                a = {
                                                    category: "fetch",
                                                    data: e.fetchData,
                                                    level: "error",
                                                    type: "http"
                                                };
                                            o.emit("beforeOutgoingRequestBreadcrumb", a, r), a9(a, r)
                                        } else {
                                            var i = e.response,
                                                u = tS(tE({}, e.fetchData), {
                                                    status_code: null == i ? void 0 : i.status
                                                }),
                                                s = {
                                                    input: e.args,
                                                    response: i,
                                                    startTimestamp: t,
                                                    endTimestamp: n
                                                },
                                                l = {
                                                    category: "fetch",
                                                    data: u,
                                                    type: "http",
                                                    level: a4(u.status_code)
                                                };
                                            o.emit("beforeOutgoingRequestBreadcrumb", l, s), a9(l, s)
                                        }
                                }
                            })), t.history && iu((u = e, function(e) {
                                if (nP() === u) {
                                    var t = e.from,
                                        n = e.to,
                                        r = a7(to.location.href),
                                        a = t ? a7(t) : void 0,
                                        i = a7(n);
                                    (null == a ? void 0 : a.path) || (a = r), r.protocol === i.protocol && r.host === i.host && (n = i.relative), r.protocol === a.protocol && r.host === a.host && (t = a.relative), a9({
                                        category: "navigation",
                                        data: {
                                            from: t,
                                            to: n
                                        }
                                    })
                                }
                            })), t.sentry && e.on("beforeSendEvent", (s = e, function(e) {
                                nP() === s && a9({
                                    category: "sentry.".concat("transaction" === e.type ? "transaction" : "event"),
                                    event_id: e.event_id,
                                    level: e.level,
                                    message: nu(e)
                                }, {
                                    event: e
                                })
                            }))
                        }
                    }
                },
                id = "EventTarget,Window,Node,ApplicationCache,AudioTrackList,BroadcastChannel,ChannelMergerNode,CryptoOperation,EventSource,FileReader,HTMLUnknownElement,IDBDatabase,IDBRequest,IDBTransaction,KeyOperation,MediaController,MessagePort,ModalWindow,Notification,SVGElementInstance,Screen,SharedWorker,TextTrack,TextTrackCue,TextTrackList,WebSocket,WebSocketWorker,Worker,XMLHttpRequest,XMLHttpRequestEventTarget,XMLHttpRequestUpload".split(","),
                ip = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        t = tE({
                            XMLHttpRequest: !0,
                            eventTarget: !0,
                            requestAnimationFrame: !0,
                            setInterval: !0,
                            setTimeout: !0,
                            unregisterOriginalCallbacks: !1
                        }, e);
                    return {
                        name: "BrowserApiErrors",
                        setupOnce: function() {
                            t.setTimeout && t9(to, "setTimeout", iv), t.setInterval && t9(to, "setInterval", iv), t.requestAnimationFrame && t9(to, "requestAnimationFrame", im), t.XMLHttpRequest && "XMLHttpRequest" in to && t9(XMLHttpRequest.prototype, "send", ih);
                            var e = t.eventTarget;
                            e && (Array.isArray(e) ? e : id).forEach(function(e) {
                                var n, r, a, i, o;
                                return n = e, r = t, void((null == (o = null == (a = to[n]) ? void 0 : a.prototype) || null == (i = o.hasOwnProperty) ? void 0 : i.call(o, "addEventListener")) && (t9(o, "addEventListener", function(e) {
                                    return function(t, a, i) {
                                        var o, u, s, l;
                                        try {
                                            o = a, "function" == typeof o.handleEvent && (a.handleEvent = aG(a.handleEvent, {
                                                mechanism: {
                                                    data: {
                                                        handler: tk(a),
                                                        target: n
                                                    },
                                                    handled: !1,
                                                    type: "auto.browser.browserapierrors.handleEvent"
                                                }
                                            }))
                                        } catch (e) {}
                                        return r.unregisterOriginalCallbacks && (u = this, s = t, l = a, u && (void 0 === u ? "undefined" : (0, tW._)(u)) === "object" && "removeEventListener" in u && "function" == typeof u.removeEventListener && u.removeEventListener(s, l)), e.apply(this, [t, aG(a, {
                                            mechanism: {
                                                data: {
                                                    handler: tk(a),
                                                    target: n
                                                },
                                                handled: !1,
                                                type: "auto.browser.browserapierrors.addEventListener"
                                            }
                                        }), i])
                                    }
                                }), t9(o, "removeEventListener", function(e) {
                                    return function(t, n, r) {
                                        try {
                                            var a = n.__sentry_wrapped__;
                                            a && e.call(this, t, a, r)
                                        } catch (e) {}
                                        return e.call(this, t, n, r)
                                    }
                                })))
                            })
                        }
                    }
                };

            function iv(e) {
                return function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    var a = n[0];
                    return n[0] = aG(a, {
                        mechanism: {
                            handled: !1,
                            type: "auto.browser.browserapierrors.".concat(tk(e))
                        }
                    }), e.apply(this, n)
                }
            }

            function im(e) {
                return function(t) {
                    return e.apply(this, [aG(t, {
                        mechanism: {
                            data: {
                                handler: tk(e)
                            },
                            handled: !1,
                            type: "auto.browser.browserapierrors.requestAnimationFrame"
                        }
                    })])
                }
            }

            function ih(e) {
                return function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    var a = this;
                    return ["onload", "onerror", "onprogress", "onreadystatechange"].forEach(function(e) {
                        e in a && "function" == typeof a[e] && t9(a, e, function(t) {
                            var n = {
                                    mechanism: {
                                        data: {
                                            handler: tk(t)
                                        },
                                        handled: !1,
                                        type: "auto.browser.browserapierrors.xhr.".concat(e)
                                    }
                                },
                                r = t6(t);
                            return r && (n.mechanism.data.handler = tk(r)), aG(t, n)
                        })
                    }), e.apply(this, n)
                }
            }
            var iy = function() {
                var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    n = null != (e = t.lifecycle) ? e : "route";
                return {
                    name: "BrowserSession",
                    setupOnce: function() {
                        if (void 0 === to.document) {
                            il && th.warn("Using the `browserSessionIntegration` in non-browser environments is not supported.");
                            return
                        }
                        aU({
                            ignoreDuration: !0
                        }), aD();
                        var e = nB(),
                            t = e.getUser();
                        e.addScopeListener(function(e) {
                            var n = e.getUser();
                            ((null == t ? void 0 : t.id) !== (null == n ? void 0 : n.id) || (null == t ? void 0 : t.ip_address) !== (null == n ? void 0 : n.ip_address)) && (aD(), t = n)
                        }), "route" === n && iu(function(e) {
                            e.from !== e.to && (aU({
                                ignoreDuration: !0
                            }), aD())
                        })
                    }
                }
            };

            function ig() {
                try {
                    var e = to.Intl;
                    if (!e) return;
                    var t = e.DateTimeFormat().resolvedOptions();
                    return {
                        locale: t.locale,
                        timezone: t.timeZone,
                        calendar: t.calendar
                    }
                } catch (e) {
                    return
                }
            }
            var ib = null;

            function i_(e) {
                var t = "error";
                aK(t, e), aH(t, iE)
            }

            function iE() {
                ib = to.onerror, to.onerror = function(e, t, n, r, a) {
                    return aQ("error", {
                        column: r,
                        error: a,
                        line: n,
                        msg: e,
                        url: t
                    }), !!ib && ib.apply(this, arguments)
                }, to.onerror.__SENTRY_INSTRUMENTED__ = !0
            }
            var iS = null;

            function iw(e) {
                var t = "unhandledrejection";
                aK(t, e), aH(t, iT)
            }

            function iT() {
                iS = to.onunhandledrejection, to.onunhandledrejection = function(e) {
                    return aQ("unhandledrejection", e), !iS || iS.apply(this, arguments)
                }, to.onunhandledrejection.__SENTRY_INSTRUMENTED__ = !0
            }
            var iI = function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    t = tE({
                        onerror: !0,
                        onunhandledrejection: !0
                    }, e);
                return {
                    name: "GlobalHandlers",
                    setupOnce: function() {
                        Error.stackTraceLimit = 50
                    },
                    setup: function(e) {
                        var n, r;
                        t.onerror && (n = e, i_(function(e) {
                            var t = iA(),
                                r = t.stackParser,
                                a = t.attachStacktrace;
                            if (!(nP() !== n || aY > 0)) {
                                var i, o, u, s, l, c, f, d, p, v, m = e.msg,
                                    h = e.url,
                                    y = e.line,
                                    g = e.column,
                                    b = e.error,
                                    _ = (i = aZ(r, b || m, void 0, a, !1), o = h, u = y, s = g, 0 === (v = (p = (d = (f = (c = i.exception = i.exception || {}).values = c.values || [])[0] = f[0] || {}).stacktrace = d.stacktrace || {}).frames = p.frames || []).length && v.push({
                                        colno: s,
                                        lineno: u,
                                        filename: null != (l = function(e) {
                                            if (tz(e) && 0 !== e.length) return e.startsWith("data:") ? "<".concat(ie(e, !1), ">") : e
                                        }(o)) ? l : t3(),
                                        function: "?",
                                        in_app: !0
                                    }), i);
                                _.level = "error", aF(_, {
                                    originalException: b,
                                    mechanism: {
                                        handled: !1,
                                        type: "auto.browser.global_handlers.onerror"
                                    }
                                })
                            }
                        }), iN("onerror")), t.onunhandledrejection && (r = e, iw(function(e) {
                            var t = iA(),
                                n = t.stackParser,
                                a = t.attachStacktrace;
                            if (!(nP() !== r || aY > 0)) {
                                var i, o = function(e) {
                                        if (tK(e)) return e;
                                        try {
                                            if ("reason" in e) return e.reason;
                                            if ("detail" in e && "reason" in e.detail) return e.detail.reason
                                        } catch (e) {}
                                        return e
                                    }(e),
                                    u = tK(o) ? (i = o, {
                                        exception: {
                                            values: [{
                                                type: "UnhandledRejection",
                                                value: "Non-Error promise rejection captured with value: ".concat(String(i))
                                            }]
                                        }
                                    }) : aZ(n, o, void 0, a, !0);
                                u.level = "error", aF(u, {
                                    originalException: o,
                                    mechanism: {
                                        handled: !1,
                                        type: "auto.browser.global_handlers.onunhandledrejection"
                                    }
                                })
                            }
                        }), iN("onunhandledrejection"))
                    }
                }
            };

            function iN(e) {
                il && th.log("Global Handler attached: ".concat(e))
            }

            function iA() {
                var e = nP();
                return (null == e ? void 0 : e.getOptions()) || {
                    stackParser: function() {
                        return []
                    },
                    attachStacktrace: !1
                }
            }

            function ik(e) {
                return Array.isArray(e.errors)
            }

            function ix(e, t, n) {
                e.mechanism = tS(tE({
                    handled: !0,
                    type: "auto.core.linked_errors"
                }, ik(n) && {
                    is_exception_group: !0
                }, e.mechanism), {
                    exception_id: t
                })
            }

            function iR(e, t, n, r) {
                e.mechanism = tS(tE({
                    handled: !0
                }, e.mechanism), {
                    type: "chained",
                    source: t,
                    exception_id: n,
                    parent_id: r
                })
            }
            var iO = function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    t = e.limit || 5,
                    n = e.key || "cause";
                return {
                    name: "LinkedErrors",
                    preprocessEvent: function(e, r, a) {
                        var i = a.getOptions().stackParser;
                        if ((null == (o = e.exception) ? void 0 : o.values) && r && t$(r.originalException, Error)) {
                            var o, u = e.exception.values.length > 0 ? e.exception.values[e.exception.values.length - 1] : void 0;
                            u && (e.exception.values = function e(t, n, r, a, i, o, u, s) {
                                if (o.length >= r + 1) return o;
                                var l = tr(o);
                                if (t$(a[i], Error)) {
                                    ix(u, s, a);
                                    var c = t(n, a[i]),
                                        f = l.length;
                                    iR(c, i, f, s), l = e(t, n, r, a[i], i, [c].concat(tr(l)), c, f)
                                }
                                return ik(a) && a.errors.forEach(function(o, c) {
                                    if (t$(o, Error)) {
                                        ix(u, s, a);
                                        var f = t(n, o),
                                            d = l.length;
                                        iR(f, "errors[".concat(c, "]"), d, s), l = e(t, n, r, o, i, [f].concat(tr(l)), f, d)
                                    }
                                }), l
                            }(ax, i, t, r.originalException, n, e.exception.values, u, 0))
                        }
                    }
                }
            };

            function iV(e, t, n, r) {
                var a = {
                    filename: e,
                    function: "<anonymous>" === t ? "?" : t,
                    in_app: !0
                };
                return void 0 !== n && (a.lineno = n), void 0 !== r && (a.colno = r), a
            }
            var iC = /^\s*at (\S+?)(?::(\d+))(?::(\d+))\s*$/i,
                iZ = /^\s*at (?:(.+?\)(?: \[.+\])?|.*?) ?\((?:address at )?)?(?:async )?((?:<anonymous>|[-a-z]+:|.*bundle|\/)?.*?)(?::(\d+))?(?::(\d+))?\)?\s*$/i,
                iL = /\((\S*)(?::(\d+))(?::(\d+))\)/,
                iB = /at (.+?) ?\(data:(.+?),/,
                iF = [30, function(e) {
                    var t = e.match(iB);
                    if (t) return {
                        filename: "<data:".concat(t[2], ">"),
                        function: t[1]
                    };
                    var n = iC.exec(e);
                    if (n) {
                        var r = tF(n, 4);
                        return iV(r[1], "?", +r[2], +r[3])
                    }
                    var a = iZ.exec(e);
                    if (a) {
                        if ((null == (i = a[2]) ? void 0 : i.indexOf("eval")) === 0) {
                            var i, o = iL.exec(a[2]);
                            o && (a[2] = o[1], a[3] = o[2], a[4] = o[3])
                        }
                        var u = tF(iD(a[1] || "?", a[2]), 2),
                            s = u[0];
                        return iV(u[1], s, a[3] ? +a[3] : void 0, a[4] ? +a[4] : void 0)
                    }
                }],
                iP = /^\s*(.*?)(?:\((.*?)\))?(?:^|@)?((?:[-a-z]+)?:\/.*?|\[native code\]|[^@]*(?:bundle|\d+\.js)|\/[\w\-. /=]+)(?::(\d+))?(?::(\d+))?\s*$/i,
                iU = /(\S+) line (\d+)(?: > eval line \d+)* > eval/i,
                iX = [50, function(e) {
                    var t = iP.exec(e);
                    if (t) {
                        if (t[3] && t[3].indexOf(" > eval") > -1) {
                            var n, r = iU.exec(t[3]);
                            r && (t[1] = t[1] || "eval", t[3] = r[1], t[4] = r[2], t[5] = "")
                        }
                        var a = t[3],
                            i = t[1] || "?";
                        return i = (n = tF(iD(i, a), 2))[0], iV(a = n[1], i, t[4] ? +t[4] : void 0, t[5] ? +t[5] : void 0)
                    }
                }],
                iW = tI.apply(void 0, tr([iF, iX])),
                iD = function(e, t) {
                    var n = -1 !== e.indexOf("safari-extension"),
                        r = -1 !== e.indexOf("safari-web-extension");
                    return n || r ? [-1 !== e.indexOf("@") ? e.split("@")[0] : "?", n ? "safari-extension:".concat(t) : "safari-web-extension:".concat(t)] : [e, t]
                },
                iY = "u" < typeof __SENTRY_DEBUG__ || __SENTRY_DEBUG__,
                iG = {};

            function ij(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : function(e) {
                        var t = iG[e];
                        if (t) return t;
                        var n = to[e];
                        if (a$(n)) return iG[e] = n.bind(to);
                        var r = to.document;
                        if (r && "function" == typeof r.createElement) try {
                            var a = r.createElement("iframe");
                            a.hidden = !0, r.head.appendChild(a);
                            var i = a.contentWindow;
                            (null == i ? void 0 : i[e]) && (n = i[e]), r.head.removeChild(a)
                        } catch (t) {
                            iY && th.warn("Could not create sandbox iframe for ".concat(e, " check, bailing to window.").concat(e, ": "), t)
                        }
                        return n ? iG[e] = n.bind(to) : n
                    }("fetch"),
                    n = 0,
                    r = 0;
                return function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : ai(e.bufferSize || 64),
                        r = {};
                    return {
                        send: function(a) {
                            var i = [];
                            if (rU(a, function(t, n) {
                                    var a = rG(n);
                                    ! function(e, t) {
                                        var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : na();
                                        return (e[t] || e.all || 0) > n
                                    }(r, a) ? i.push(t): e.recordDroppedEvent("ratelimit_backoff", a)
                                }), 0 === i.length) return Promise.resolve({});
                            var o = rP(a[0], i),
                                u = function(t) {
                                    if (rX(o, ["client_report"])) {
                                        ta && th.warn("Dropping client report. Will not send outcomes (reason: ".concat(t, ")."));
                                        return
                                    }
                                    rU(o, function(n, r) {
                                        e.recordDroppedEvent(t, rG(r))
                                    })
                                };
                            return n.add(function() {
                                return t({
                                    body: rD(o)
                                }).then(function(e) {
                                    return 413 === e.statusCode ? (ta && th.error("Sentry responded with status code 413. Envelope was discarded due to exceeding size limits."), u("send_error")) : (ta && void 0 !== e.statusCode && (e.statusCode < 200 || e.statusCode >= 300) && th.warn("Sentry responded with status code ".concat(e.statusCode, " to sent event.")), r = function(e, t) {
                                        var n = t.statusCode,
                                            r = t.headers,
                                            a = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : na(),
                                            i = tE({}, e),
                                            o = null == r ? void 0 : r["x-sentry-rate-limits"],
                                            u = null == r ? void 0 : r["retry-after"];
                                        if (o) {
                                            var s = !0,
                                                l = !1,
                                                c = void 0;
                                            try {
                                                for (var f, d = o.trim().split(",")[Symbol.iterator](); !(s = (f = d.next()).done); s = !0) {
                                                    var p = f.value,
                                                        v = tF(p.split(":", 5), 5),
                                                        m = v[0],
                                                        h = v[1],
                                                        y = v[4],
                                                        g = parseInt(m, 10),
                                                        b = (isNaN(g) ? 60 : g) * 1e3;
                                                    if (h) {
                                                        var _ = !0,
                                                            E = !1,
                                                            S = void 0;
                                                        try {
                                                            for (var w, T = h.split(";")[Symbol.iterator](); !(_ = (w = T.next()).done); _ = !0) {
                                                                var I = w.value;
                                                                "metric_bucket" === I ? (!y || y.split(";").includes("custom")) && (i[I] = a + b) : i[I] = a + b
                                                            }
                                                        } catch (e) {
                                                            E = !0, S = e
                                                        } finally {
                                                            try {
                                                                _ || null == T.return || T.return()
                                                            } finally {
                                                                if (E) throw S
                                                            }
                                                        }
                                                    } else i.all = a + b
                                                }
                                            } catch (e) {
                                                l = !0, c = e
                                            } finally {
                                                try {
                                                    s || null == d.return || d.return()
                                                } finally {
                                                    if (l) throw c
                                                }
                                            }
                                        } else u ? i.all = a + ao(u, a) : 429 === n && (i.all = a + 6e4);
                                        return i
                                    }(r, e)), e
                                }, function(e) {
                                    throw u("network_error"), ta && th.error("Encountered error running transport request:", e), e
                                })
                            }).then(function(e) {
                                return e
                            }, function(e) {
                                if (e === aa) return ta && th.error("Skipped sending event because buffer is full."), u("queue_overflow"), Promise.resolve({});
                                throw e
                            })
                        },
                        flush: function(e) {
                            return n.drain(e)
                        }
                    }
                }(e, function(a) {
                    return rq(function() {
                        var i, o, u, s;
                        return r$(this, function(l) {
                            switch (l.label) {
                                case 0:
                                    i = a.body.length, n += i, r++, o = tE({
                                        body: a.body,
                                        method: "POST",
                                        referrerPolicy: "strict-origin",
                                        headers: e.headers,
                                        keepalive: n <= 6e4 && r < 15
                                    }, e.fetchOptions), l.label = 1;
                                case 1:
                                    return l.trys.push([1, 3, 4, 5]), [4, t(e.url, o)];
                                case 2:
                                    return [2, {
                                        statusCode: (u = l.sent()).status,
                                        headers: {
                                            "x-sentry-rate-limits": u.headers.get("X-Sentry-Rate-Limits"),
                                            "retry-after": u.headers.get("Retry-After")
                                        }
                                    }];
                                case 3:
                                    throw s = l.sent(), iG.fetch = void 0, s;
                                case 4:
                                    return n -= i, r--, [7];
                                case 5:
                                    return [2]
                            }
                        })
                    })()
                }, ai(e.bufferSize || 40))
            }
            var iM = function() {
                function e() {
                    var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    tP(this, e), this._traceId = t.traceId || ni(), this._spanId = t.spanId || ny(), this.dropReason = t.dropReason
                }
                return tX(e, [{
                    key: "spanContext",
                    value: function() {
                        return {
                            spanId: this._spanId,
                            traceId: this._traceId,
                            traceFlags: 0
                        }
                    }
                }, {
                    key: "end",
                    value: function(e) {}
                }, {
                    key: "setAttribute",
                    value: function(e, t) {
                        return this
                    }
                }, {
                    key: "setAttributes",
                    value: function(e) {
                        return this
                    }
                }, {
                    key: "setStatus",
                    value: function(e) {
                        return this
                    }
                }, {
                    key: "updateName",
                    value: function(e) {
                        return this
                    }
                }, {
                    key: "isRecording",
                    value: function() {
                        return !1
                    }
                }, {
                    key: "addEvent",
                    value: function(e, t, n) {
                        return this
                    }
                }, {
                    key: "addLink",
                    value: function(e) {
                        return this
                    }
                }, {
                    key: "addLinks",
                    value: function(e) {
                        return this
                    }
                }, {
                    key: "recordException",
                    value: function(e, t) {}
                }]), e
            }();

            function iz(e) {
                if (e && 0 !== e.length) {
                    var t = {};
                    return e.forEach(function(e) {
                        var n = e.attributes || {},
                            r = n[nq],
                            a = n[n$];
                        "string" == typeof r && "number" == typeof a && (t[e.name] = {
                            value: a,
                            unit: r
                        })
                    }), t
                }
            }

            function iJ(e) {
                return "stream" === e.getOptions().traceLifecycle
            }
            var iK = function() {
                function e() {
                    var t, n = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    tP(this, e), this._traceId = n.traceId || ni(), this._spanId = n.spanId || ny(), this._startTime = n.startTimestamp || nd(), this._links = n.links, this._attributes = {}, this.setAttributes(tE((t_(t = {}, nH, "manual"), t_(t, nK, n.op), t), n.attributes)), this._name = n.name, n.parentSpanId && (this._parentSpanId = n.parentSpanId), "sampled" in n && (this._sampled = n.sampled), n.endTimestamp && (this._endTime = n.endTimestamp), this._events = [], this._isStandaloneSpan = n.isStandalone, this._endTime && this._onSpanEnded()
                }
                return tX(e, [{
                    key: "addLink",
                    value: function(e) {
                        return this._links ? this._links.push(e) : this._links = [e], this
                    }
                }, {
                    key: "addLinks",
                    value: function(e) {
                        if (this._links) {
                            var t;
                            (t = this._links).push.apply(t, tr(e))
                        } else this._links = e;
                        return this
                    }
                }, {
                    key: "recordException",
                    value: function(e, t) {}
                }, {
                    key: "spanContext",
                    value: function() {
                        return {
                            spanId: this._spanId,
                            traceId: this._traceId,
                            traceFlags: +!!this._sampled
                        }
                    }
                }, {
                    key: "setAttribute",
                    value: function(e, t) {
                        return void 0 === t ? delete this._attributes[e] : this._attributes[e] = t, this
                    }
                }, {
                    key: "setAttributes",
                    value: function(e) {
                        var t = this;
                        return Object.keys(e).forEach(function(n) {
                            return t.setAttribute(n, e[n])
                        }), this
                    }
                }, {
                    key: "updateStartTime",
                    value: function(e) {
                        this._startTime = ru(e)
                    }
                }, {
                    key: "setStatus",
                    value: function(e) {
                        return this._status = e, this
                    }
                }, {
                    key: "updateName",
                    value: function(e) {
                        return this._name = e, this.setAttribute(nM, "custom"), this
                    }
                }, {
                    key: "end",
                    value: function(e) {
                        this._endTime || (this._endTime = ru(e), function(e) {
                            if (ta) {
                                var t = rl(e),
                                    n = t.description,
                                    r = t.op,
                                    a = e.spanContext().spanId,
                                    i = rE(e) === e,
                                    o = '[Tracing] Finishing "'.concat(void 0 === r ? "< unknown op >" : r, '" ').concat(i ? "root " : "", 'span "').concat(void 0 === n ? "< unknown name >" : n, '" with ID ').concat(a);
                                th.log(o)
                            }
                        }(this), this._onSpanEnded())
                    }
                }, {
                    key: "getSpanJSON",
                    value: function() {
                        return {
                            data: this._attributes,
                            description: this._name,
                            op: this._attributes[nK],
                            parent_span_id: this._parentSpanId,
                            span_id: this._spanId,
                            start_timestamp: this._startTime,
                            status: rm(this._status),
                            timestamp: this._endTime,
                            trace_id: this._traceId,
                            origin: this._attributes[nH],
                            profile_id: this._attributes[n1],
                            exclusive_time: this._attributes[n2],
                            measurements: iz(this._events),
                            is_segment: this._isStandaloneSpan && rE(this) === this || void 0,
                            segment_id: this._isStandaloneSpan ? rE(this).spanContext().spanId : void 0,
                            links: ri(this._links)
                        }
                    }
                }, {
                    key: "getStreamedSpanJSON",
                    value: function() {
                        var e, t;
                        return {
                            name: null != (e = this._name) ? e : "",
                            span_id: this._spanId,
                            trace_id: this._traceId,
                            parent_span_id: this._parentSpanId,
                            start_timestamp: this._startTime,
                            end_timestamp: null != (t = this._endTime) ? t : this._startTime,
                            is_segment: this._isStandaloneSpan || this === rE(this),
                            status: rh(this._status),
                            attributes: this._attributes,
                            links: ro(this._links)
                        }
                    }
                }, {
                    key: "isRecording",
                    value: function() {
                        return !this._endTime && !!this._sampled
                    }
                }, {
                    key: "addEvent",
                    value: function(e, t, n) {
                        ta && th.log("[Tracing] Adding an event to span:", e);
                        var r = iH(t) ? t : n || nd(),
                            a = iH(t) ? {} : t || {},
                            i = {
                                name: e,
                                time: ru(r),
                                attributes: a
                            };
                        return this._events.push(i), this
                    }
                }, {
                    key: "isStandaloneSpan",
                    value: function() {
                        return !!this._isStandaloneSpan
                    }
                }, {
                    key: "_onSpanEnded",
                    value: function() {
                        var e = nP();
                        if (e && (e.emit("spanEnd", this), this._isStandaloneSpan || e.emit("afterSpanEnd", this)), this._isStandaloneSpan || this === rE(this)) {
                            if (this._isStandaloneSpan) return void(this._sampled ? function(e) {
                                var t = nP();
                                if (t) {
                                    var n = e[1];
                                    if (!n || 0 === n.length) return t.recordDroppedEvent("before_send", "span");
                                    t.sendEnvelope(e)
                                }
                            }(function(e, t) {
                                var n = r4(e[0]),
                                    r = null == t ? void 0 : t.getDsn(),
                                    a = null == t ? void 0 : t.getOptions().tunnel,
                                    i = tE({
                                        sent_at: new Date().toISOString()
                                    }, !!n.trace_id && !!n.public_key && {
                                        trace: n
                                    }, !!a && r && {
                                        dsn: rZ(r)
                                    }),
                                    o = (null == t ? void 0 : t.getOptions()) || {},
                                    u = o.beforeSendSpan,
                                    s = o.ignoreSpans,
                                    l = (null == s ? void 0 : s.length) ? e.filter(function(e) {
                                        return !r7(rl(e), s)
                                    }) : e,
                                    c = e.length - l.length;
                                c && (null == t || t.recordDroppedEvent("before_send", "span", c));
                                var f = u ? function(e) {
                                        var t = rl(e),
                                            n = r8(u) ? t : u(t);
                                        return n || (rT(), t)
                                    } : rl,
                                    d = [],
                                    p = !0,
                                    v = !1,
                                    m = void 0;
                                try {
                                    for (var h, y = l[Symbol.iterator](); !(p = (h = y.next()).done); p = !0) {
                                        var g = h.value,
                                            b = f(g);
                                        b && d.push([{
                                            type: "span"
                                        }, b])
                                    }
                                } catch (e) {
                                    v = !0, m = e
                                } finally {
                                    try {
                                        p || null == y.return || y.return()
                                    } finally {
                                        if (v) throw m
                                    }
                                }
                                return rP(i, d)
                            }([this], e)) : (ta && th.log("[Tracing] Discarding standalone span because its trace was not chosen to be sampled."), e && e.recordDroppedEvent("sample_rate", "span")));
                            if (e && iJ(e)) return void e.emit("afterSegmentSpanEnd", this);
                            var t = this._convertSpanToTransaction();
                            t && (n4(this).scope || nL()).captureEvent(t)
                        }
                    }
                }, {
                    key: "_convertSpanToTransaction",
                    value: function() {
                        var e, t = this;
                        if (iQ(rl(this))) {
                            this._name || (ta && th.warn("Transaction has no name, falling back to `<unlabeled transaction>`."), this._name = "<unlabeled transaction>");
                            var n = n4(this),
                                r = n.scope,
                                a = n.isolationScope,
                                i = null == r || null == (e = r.getScopeData().sdkProcessingMetadata) ? void 0 : e.normalizedRequest;
                            if (!0 === this._sampled) {
                                var o, u, s, l, c, f, d = r_(this).filter(function(e) {
                                        var n;
                                        return e !== t && (n = e, !((0, e7._)(n, iK) && n.isStandaloneSpan()))
                                    }).map(function(e) {
                                        return rl(e)
                                    }).filter(iQ),
                                    p = this._attributes[nM];
                                delete this._attributes[n0], d.forEach(function(e) {
                                    delete e.data[n0]
                                });
                                var v = tE({
                                        contexts: {
                                            trace: (u = (o = this.spanContext()).spanId, s = o.traceId, c = (l = rl(this)).data, f = l.op, {
                                                parent_span_id: l.parent_span_id,
                                                span_id: u,
                                                trace_id: s,
                                                data: c,
                                                op: f,
                                                status: l.status,
                                                origin: l.origin,
                                                links: l.links
                                            })
                                        },
                                        spans: d.length > 1e3 ? d.sort(function(e, t) {
                                            return e.start_timestamp - t.start_timestamp
                                        }).slice(0, 1e3) : d,
                                        start_timestamp: this._startTime,
                                        timestamp: this._endTime,
                                        transaction: this._name,
                                        type: "transaction",
                                        sdkProcessingMetadata: {
                                            capturedSpanScope: r,
                                            capturedSpanIsolationScope: a,
                                            dynamicSamplingContext: r4(this)
                                        },
                                        request: i
                                    }, p && {
                                        transaction_info: {
                                            source: p
                                        }
                                    }),
                                    m = iz(this._events);
                                return m && Object.keys(m).length && (ta && th.log("[Measurements] Adding measurements to transaction event", JSON.stringify(m, void 0, 2)), v.measurements = m), v
                            }
                        }
                    }
                }]), e
            }();

            function iH(e) {
                return e && "number" == typeof e || (0, e7._)(e, Date) || Array.isArray(e)
            }

            function iQ(e) {
                return !!e.start_timestamp && !!e.timestamp && !!e.span_id && !!e.trace_id
            }

            function iq(e) {
                var t = nZ(tu());
                if (t.startInactiveSpan) return t.startInactiveSpan(e);
                var n = i1(e),
                    r = e.forceTransaction,
                    a = e.parentSpan;
                return (e.scope ? function(t) {
                    return nF(e.scope, t)
                } : void 0 !== a ? function(e) {
                    return i$(a, e)
                } : function(e) {
                    return e()
                })(function() {
                    var t = nL(),
                        i = i3(t, a),
                        o = nP();
                    return e.onlyIfParent && !i ? (null == o || o.recordDroppedEvent("no_parent_span", "span"), new iM) : i0({
                        parentSpan: i,
                        spanArguments: n,
                        forceTransaction: r,
                        scope: t
                    })
                })
            }

            function i$(e, t) {
                var n = nZ(tu());
                return n.withActiveSpan ? n.withActiveSpan(e, t) : nF(function(n) {
                    return nb(n, e || void 0), t(n)
                })
            }

            function i0(e) {
                var t, n, r, a, i, o, u, s, l, c, f, d, p, v, m, h, y, g = e.parentSpan,
                    b = e.spanArguments,
                    _ = e.forceTransaction,
                    E = e.scope;
                if (!r2()) {
                    var S = new iM;
                    if (_ || !g) {
                        var w = tE({
                            sampled: "false",
                            sample_rate: "0",
                            transaction: b.name
                        }, r4(S));
                        t4(S, r3, w)
                    }
                    return S
                }
                var T = nP();
                if (t = T, n = b, a = null == t ? void 0 : t.getOptions().ignoreSpans, t && iJ(t) && (null == a ? void 0 : a.length) && r7({
                        description: n.name || "",
                        op: (null == (r = n.attributes) ? void 0 : r[nK]) || n.op
                    }, a)) return i5(E) || null == T || T.recordDroppedEvent("ignored", "span"), new iM({
                    dropReason: "ignored",
                    traceId: null != (h = null == g ? void 0 : g.spanContext().traceId) ? h : E.getPropagationContext().traceId
                });
                var I = nB();
                if (g && !_) {
                    i = g, o = E, u = b, l = (s = i.spanContext()).spanId, c = s.traceId, p = (d = !(f = i5(o)) && rv(i)) ? new iK(tS(tE({}, u), {
                        parentSpanId: l,
                        traceId: c,
                        sampled: d
                    })) : new iM({
                        traceId: c
                    }), rb(i, p), (v = nP()) && (iJ(v) && (0, e7._)(p, iM) && ((0, e7._)(i, iM) && i.dropReason ? (p.dropReason = i.dropReason, v.recordDroppedEvent(i.dropReason, "span")) : f || (p.dropReason = "sample_rate", v.recordDroppedEvent("sample_rate", "span"))), v.emit("spanStart", p), u.endTimestamp && (v.emit("spanEnd", p), v.emit("afterSpanEnd", p))), rb(g, y = p)
                } else if (g) {
                    var N = r4(g),
                        A = g.spanContext(),
                        k = A.traceId,
                        x = A.spanId,
                        R = rv(g);
                    t4(y = i2(tE({
                        traceId: k,
                        parentSpanId: x
                    }, b), E, R), r3, N)
                } else {
                    var O = tE({}, I.getPropagationContext(), E.getPropagationContext()),
                        V = O.traceId,
                        C = O.dsc,
                        Z = O.parentSpanId,
                        L = O.sampled;
                    y = i2(tE({
                        traceId: V,
                        parentSpanId: Z
                    }, b), E, L), C && t4(y, r3, C)
                }
                return ! function(e) {
                    if (ta) {
                        var t = rl(e),
                            n = t.description,
                            r = t.op,
                            a = t.parent_span_id,
                            i = e.spanContext().spanId,
                            o = rv(e),
                            u = rE(e),
                            s = u === e,
                            l = "[Tracing] Starting ".concat(o ? "sampled" : "unsampled", " ").concat(s ? "root " : "", "span"),
                            c = ["op: ".concat(void 0 === r ? "< unknown op >" : r), "name: ".concat(void 0 === n ? "< unknown name >" : n), "ID: ".concat(i)];
                        if (a && c.push("parent ID: ".concat(a)), !s) {
                            var f = rl(u),
                                d = f.op,
                                p = f.description;
                            c.push("root ID: ".concat(u.spanContext().spanId)), d && c.push("root op: ".concat(d)), p && c.push("root description: ".concat(p))
                        }
                        th.log("".concat(l, "\n  ").concat(c.join("\n  ")))
                    }
                }(y), (m = y) && (t4(m, n9, function(e) {
                    try {
                        var t = to.WeakRef;
                        if ("function" == typeof t) return new t(e)
                    } catch (e) {}
                    return e
                }(I)), t4(m, n5, E)), y
            }

            function i1(e) {
                var t = tE({
                    isStandalone: (e.experimental || {}).standalone
                }, e);
                if (e.startTime) {
                    var n = tE({}, t);
                    return n.startTimestamp = ru(e.startTime), delete n.startTime, n
                }
                return t
            }

            function i2(e, t, n) {
                var r, a, i, o = nP(),
                    u = (null == o ? void 0 : o.getOptions()) || {},
                    s = e.name,
                    l = void 0 === s ? "" : s,
                    c = {
                        spanAttributes: tE({}, e.attributes),
                        spanName: l,
                        parentSampled: n
                    };
                null == o || o.emit("beforeSampling", c, {
                    decision: !1
                });
                var f = null != (r = c.parentSampled) ? r : n,
                    d = c.spanAttributes,
                    p = t.getPropagationContext(),
                    v = i5(t),
                    m = tF(v ? [!1] : function(e, t, n) {
                        if (!r2(e)) return [!1];
                        var r, a = void 0;
                        "function" == typeof e.tracesSampler ? (r = e.tracesSampler(tS(tE({}, t), {
                            inheritOrSampleWith: function(e) {
                                return "number" == typeof t.parentSampleRate ? t.parentSampleRate : "boolean" == typeof t.parentSampled ? Number(t.parentSampled) : e
                            }
                        })), a = !0) : void 0 !== t.parentSampled ? r = t.parentSampled : void 0 !== e.tracesSampleRate && (r = e.tracesSampleRate, a = !0);
                        var i = re(r);
                        if (void 0 === i) return ta && th.warn("[Tracing] Discarding root span because of invalid sample rate. Sample rate must be a boolean or a number between 0 and 1. Got ".concat(JSON.stringify(r), " of type ").concat(JSON.stringify(void 0 === r ? "undefined" : (0, tW._)(r)), ".")), [!1];
                        if (!i) return ta && th.log("[Tracing] Discarding transaction because ".concat("function" == typeof e.tracesSampler ? "tracesSampler returned 0 or false" : "a negative sampling decision was inherited or tracesSampleRate is set to 0")), [!1, i, a];
                        var o = n < i;
                        return !o && ta && th.log("[Tracing] Discarding transaction because it's not included in the random sample (sampling rate = ".concat(Number(r), ")")), [o, i, a]
                    }(u, {
                        name: l,
                        parentSampled: f,
                        attributes: d,
                        parentSampleRate: re(null == (a = p.dsc) ? void 0 : a.sample_rate)
                    }, p.sampleRand), 3),
                    h = m[0],
                    y = m[1],
                    g = m[2],
                    b = new iK(tS(tE({}, e), {
                        attributes: tE((t_(i = {}, nM, "custom"), t_(i, nz, void 0 !== y && g ? y : void 0), i), d),
                        sampled: h
                    }));
                return h || !o || v || (ta && th.log("[Tracing] Discarding root span because its trace was not chosen to be sampled."), o.recordDroppedEvent("sample_rate", iJ(o) ? "span" : "transaction")), o && o.emit("spanStart", b), b
            }

            function i3(e, t) {
                if (t) return t;
                if (null !== t) {
                    var n = e[ng];
                    if (n) {
                        var r = nP();
                        return (r ? r.getOptions() : {}).parentSpanIsAlwaysRootSpan ? rE(n) : n
                    }
                }
            }

            function i5(e) {
                return !0 === e.getScopeData().sdkProcessingMetadata.__SENTRY_SUPPRESS_TRACING__
            }
            var i9 = {
                idleTimeout: 1e3,
                finalTimeout: 3e4,
                childSpanTimeout: 15e3
            };

            function i4(e) {
                var t, n, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    a = new Map,
                    i = !1,
                    o = "externalFinish",
                    u = !r.disableAutoFinish,
                    s = [],
                    l = r.idleTimeout,
                    c = void 0 === l ? i9.idleTimeout : l,
                    f = r.finalTimeout,
                    d = void 0 === f ? i9.finalTimeout : f,
                    p = r.childSpanTimeout,
                    v = void 0 === p ? i9.childSpanTimeout : p,
                    m = r.beforeSpanEnd,
                    h = r.trimIdleSpanEndTimestamp,
                    y = void 0 === h || h,
                    g = nP();
                if (!g || !r2()) {
                    var b = new iM,
                        _ = tE({
                            sample_rate: "0",
                            sampled: "false"
                        }, r4(b));
                    return t4(b, r3, _), b
                }
                var E = nL(),
                    S = rw(),
                    w = (t = iq(e), nb(nL(), t), ta && th.log("[Tracing] Started span is an idle span"), t);

                function T() {
                    n && (clearTimeout(n), n = void 0)
                }

                function I(e) {
                    T(), n = setTimeout(function() {
                        !i && 0 === a.size && u && (o = "idleTimeout", w.end(e))
                    }, c)
                }

                function N(e) {
                    n = setTimeout(function() {
                        !i && u && (o = "heartbeatFailed", w.end(e))
                    }, v)
                }

                function A(e) {
                    i = !0, a.clear(), s.forEach(function(e) {
                        return e()
                    }), nb(E, S);
                    var t = rl(w);
                    if (t.start_timestamp) {
                        t.data[nQ] || w.setAttribute(nQ, o);
                        var n = t.status;
                        n && "unknown" !== n || w.setStatus({
                            code: 1
                        }), th.log('[Tracing] Idle span "'.concat(t.op, '" finished'));
                        var r = r_(w).filter(function(e) {
                                return e !== w
                            }),
                            u = 0;
                        r.forEach(function(t) {
                            t.isRecording() && (t.setStatus({
                                code: 2,
                                message: "cancelled"
                            }), t.end(e), ta && th.log("[Tracing] Cancelling span since span ended early", JSON.stringify(t, void 0, 2)));
                            var n = rl(t),
                                r = n.timestamp,
                                a = n.start_timestamp,
                                i = void 0 === a ? 0 : a,
                                o = i <= e,
                                s = (void 0 === r ? 0 : r) - i <= (d + c) / 1e3;
                            if (ta) {
                                var l = JSON.stringify(t, void 0, 2);
                                o ? s || th.log("[Tracing] Discarding span since it finished after idle span final timeout", l) : th.log("[Tracing] Discarding span since it happened after idle span was finished", l)
                            }(!s || !o) && (w[ry] && w[ry].delete(t), u++)
                        }), u > 0 && w.setAttribute("sentry.idle_span_discarded_spans", u)
                    }
                }
                return w.end = new Proxy(w.end, {
                    apply: function(e, t, n) {
                        if (m && m(w), !(0, e7._)(t, iM)) {
                            var r = tL(n) || tt(n) || tn(n) || tB(),
                                a = r[0],
                                i = r.slice(1),
                                o = ru(a || nd()),
                                u = r_(w).filter(function(e) {
                                    return e !== w
                                }),
                                s = rl(w);
                            if (!u.length || !y) return A(o), Reflect.apply(e, t, [o].concat(tr(i)));
                            var l = g.getOptions().ignoreSpans,
                                c = null == u ? void 0 : u.reduce(function(e, t) {
                                    var n = rl(t);
                                    return !n.timestamp || l && r7(n, l) ? e : e ? Math.max(e, n.timestamp) : n.timestamp
                                }, void 0),
                                f = s.start_timestamp,
                                p = Math.min(f ? f + d / 1e3 : 1 / 0, Math.max(f || -1 / 0, Math.min(o, c || 1 / 0)));
                            return A(p), Reflect.apply(e, t, [p].concat(tr(i)))
                        }
                    }
                }), s.push(g.on("spanStart", function(e) {
                    if (!(i || e === w || rl(e).timestamp || (0, e7._)(e, iK) && e.isStandaloneSpan())) {
                        var t;
                        r_(w).includes(e) && (t = e.spanContext().spanId, T(), a.set(t, !0), N(nd() + v / 1e3))
                    }
                })), s.push(g.on("spanEnd", function(e) {
                    if (!i) {
                        var t;
                        t = e.spanContext().spanId, a.has(t) && a.delete(t), 0 === a.size && I(nd() + c / 1e3)
                    }
                })), s.push(g.on("idleSpanEnableAutoFinish", function(e) {
                    e === w && (u = !0, I(), a.size && N())
                })), r.disableAutoFinish || I(), setTimeout(function() {
                    i || (w.setStatus({
                        code: 2,
                        message: "deadline_exceeded"
                    }), o = "finalTimeout", w.end())
                }, d), w
            }
            var i8 = !1,
                i6 = function(e, t, n, r) {
                    var a, i;
                    return function(o) {
                        if (t.value >= 0 && (o || r) && ((i = t.value - (null != a ? a : 0)) || void 0 === a)) {
                            var u;
                            a = t.value, t.delta = i, u = t.value, t.rating = u > n[1] ? "poor" : u > n[0] ? "needs-improvement" : "good", e(t)
                        }
                    }
                },
                i7 = function() {
                    var e, t, n = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0],
                        r = null == (t = to.performance) || null == (e = t.getEntriesByType) ? void 0 : e.call(t, "navigation")[0];
                    if (!n || r && r.responseStart > 0 && r.responseStart < performance.now()) return r
                },
                oe = function() {
                    var e, t = i7();
                    return null != (e = null == t ? void 0 : t.activationStart) ? e : 0
                };

            function ot(e, t, n) {
                to.document && to.addEventListener(e, t, n)
            }

            function on(e, t, n) {
                to.document && to.removeEventListener(e, t, n)
            }
            var or = -1,
                oa = new Set,
                oi = function() {
                    var e, t;
                    return (null == (e = to.document) ? void 0 : e.visibilityState) !== "hidden" || (null == (t = to.document) ? void 0 : t.prerendering) ? 1 / 0 : 0
                },
                oo = function(e) {
                    var t;
                    if (("pagehide" === e.type || (null == (t = to.document) ? void 0 : t.visibilityState) === "hidden") && or > -1) {
                        if ("visibilitychange" === e.type || "pagehide" === e.type) {
                            var n = !0,
                                r = !1,
                                a = void 0;
                            try {
                                for (var i, o = oa[Symbol.iterator](); !(n = (i = o.next()).done); n = !0)(0, i.value)()
                            } catch (e) {
                                r = !0, a = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
                                } finally {
                                    if (r) throw a
                                }
                            }
                        }
                        isFinite(or) || (or = "visibilitychange" === e.type ? e.timeStamp : 0, on("prerenderingchange", oo, !0))
                    }
                },
                ou = function() {
                    if (to.document && or < 0) {
                        var e, t = oe(),
                            n = to.document.prerendering || null == (e = globalThis.performance.getEntriesByType("visibility-state").filter(function(e) {
                                return "hidden" === e.name && e.startTime > t
                            })[0]) ? void 0 : e.startTime;
                        or = null != n ? n : oi(), ot("visibilitychange", oo, !0), ot("pagehide", oo, !0), ot("prerenderingchange", oo, !0)
                    }
                    return {
                        get firstHiddenTime() {
                            return or
                        },
                        onHidden: function(e) {
                            oa.add(e)
                        }
                    }
                },
                os = function(e) {
                    var t, n, r = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : -1,
                        a = i7(),
                        i = "navigate";
                    return a && ((null == (t = to.document) ? void 0 : t.prerendering) || oe() > 0 ? i = "prerender" : (null == (n = to.document) ? void 0 : n.wasDiscarded) ? i = "restore" : a.type && (i = a.type.replace(/_/g, "-"))), {
                        name: e,
                        value: r,
                        rating: "good",
                        delta: 0,
                        entries: [],
                        id: "v5-".concat(Date.now(), "-").concat(Math.floor(Math.random() * (9e12 - 1)) + 1e12),
                        navigationType: i
                    }
                },
                ol = new WeakMap;

            function oc(e, t) {
                try {
                    return ol.get(e) || ol.set(e, new t), ol.get(e)
                } catch (e) {
                    return new t
                }
            }
            var of = function() {
                function e() {
                    tP(this, e), e.prototype.__init.call(this), e.prototype.__init2.call(this)
                }
                return tX(e, [{
                    key: "__init",
                    value: function() {
                        this._sessionValue = 0
                    }
                }, {
                    key: "__init2",
                    value: function() {
                        this._sessionEntries = []
                    }
                }, {
                    key: "_processEntry",
                    value: function(e) {
                        if (!e.hadRecentInput) {
                            var t, n = this._sessionEntries[0],
                                r = this._sessionEntries[this._sessionEntries.length - 1];
                            this._sessionValue && n && r && e.startTime - r.startTime < 1e3 && e.startTime - n.startTime < 5e3 ? (this._sessionValue += e.value, this._sessionEntries.push(e)) : (this._sessionValue = e.value, this._sessionEntries = [e]), null == (t = this._onAfterProcessingUnexpectedShift) || t.call(this, e)
                        }
                    }
                }]), e
            }(), od = function(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                try {
                    if (PerformanceObserver.supportedEntryTypes.includes(e)) {
                        var r = new PerformanceObserver(function(e) {
                            Promise.resolve().then(function() {
                                t(e.getEntries())
                            })
                        });
                        return r.observe(tE({
                            type: e,
                            buffered: !0
                        }, n)), r
                    }
                } catch (e) {}
            }, op = function(e) {
                var t = !1;
                return function() {
                    t || (e(), t = !0)
                }
            }, ov = function(e) {
                var t;
                (null == (t = to.document) ? void 0 : t.prerendering) ? addEventListener("prerenderingchange", function() {
                    return e()
                }, !0): e()
            }, om = [1800, 3e3], oh = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ov(function() {
                    var n, r = ou(),
                        a = os("FCP"),
                        i = od("paint", function(e) {
                            var t = !0,
                                o = !1,
                                u = void 0;
                            try {
                                for (var s, l = e[Symbol.iterator](); !(t = (s = l.next()).done); t = !0) {
                                    var c = s.value;
                                    "first-contentful-paint" === c.name && (i.disconnect(), c.startTime < r.firstHiddenTime && (a.value = Math.max(c.startTime - oe(), 0), a.entries.push(c), n(!0)))
                                }
                            } catch (e) {
                                o = !0, u = e
                            } finally {
                                try {
                                    t || null == l.return || l.return()
                                } finally {
                                    if (o) throw u
                                }
                            }
                        });
                    i && (n = i6(e, a, om, t.reportAllChanges))
                })
            }, oy = [.1, .25], og = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                oh(op(function() {
                    var n, r, a = os("CLS", 0),
                        i = ou(),
                        o = oc(t, of),
                        u = function(e) {
                            var t = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var u, s = e[Symbol.iterator](); !(t = (u = s.next()).done); t = !0) {
                                    var l = u.value;
                                    o._processEntry(l)
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    t || null == s.return || s.return()
                                } finally {
                                    if (r) throw i
                                }
                            }
                            o._sessionValue > a.value && (a.value = o._sessionValue, a.entries = o._sessionEntries, n())
                        },
                        s = od("layout-shift", u);
                    s && (n = i6(e, a, oy, t.reportAllChanges), i.onHidden(function() {
                        u(s.takeRecords()), n(!0)
                    }), null == to || null == (r = to.setTimeout) || r.call(to, n))
                }))
            }, ob = 0, o_ = 1 / 0, oE = 0, oS = function(e) {
                e.forEach(function(e) {
                    e.interactionId && (o_ = Math.min(o_, e.interactionId), ob = (oE = Math.max(oE, e.interactionId)) ? (oE - o_) / 7 + 1 : 0)
                })
            }, ow = function() {
                return ew ? ob : performance.interactionCount || 0
            }, oT = function() {
                "interactionCount" in performance || ew || (ew = od("event", oS, {
                    type: "event",
                    buffered: !0,
                    durationThreshold: 0
                }))
            }, oI = 0, oN = function() {
                function e() {
                    tP(this, e), e.prototype.__init.call(this), e.prototype.__init2.call(this)
                }
                return tX(e, [{
                    key: "__init",
                    value: function() {
                        this._longestInteractionList = []
                    }
                }, {
                    key: "__init2",
                    value: function() {
                        this._longestInteractionMap = new Map
                    }
                }, {
                    key: "_resetInteractions",
                    value: function() {
                        oI = ow(), this._longestInteractionList.length = 0, this._longestInteractionMap.clear()
                    }
                }, {
                    key: "_estimateP98LongestInteraction",
                    value: function() {
                        var e = Math.min(this._longestInteractionList.length - 1, Math.floor((ow() - oI) / 50));
                        return this._longestInteractionList[e]
                    }
                }, {
                    key: "_processEntry",
                    value: function(e) {
                        if (null == (u = this._onBeforeProcessingEntry) || u.call(this, e), e.interactionId || "first-input" === e.entryType) {
                            var t = this._longestInteractionList.at(-1),
                                n = this._longestInteractionMap.get(e.interactionId);
                            if (n || this._longestInteractionList.length < 10 || e.duration > t._latency) {
                                if (n ? e.duration > n._latency ? (n.entries = [e], n._latency = e.duration) : e.duration === n._latency && e.startTime === n.entries[0].startTime && n.entries.push(e) : (n = {
                                        id: e.interactionId,
                                        entries: [e],
                                        _latency: e.duration
                                    }, this._longestInteractionMap.set(n.id, n), this._longestInteractionList.push(n)), this._longestInteractionList.sort(function(e, t) {
                                        return t._latency - e._latency
                                    }), this._longestInteractionList.length > 10) {
                                    var r = this._longestInteractionList.splice(10),
                                        a = !0,
                                        i = !1,
                                        o = void 0;
                                    try {
                                        for (var u, s, l, c = r[Symbol.iterator](); !(a = (l = c.next()).done); a = !0) {
                                            var f = l.value;
                                            this._longestInteractionMap.delete(f.id)
                                        }
                                    } catch (e) {
                                        i = !0, o = e
                                    } finally {
                                        try {
                                            a || null == c.return || c.return()
                                        } finally {
                                            if (i) throw o
                                        }
                                    }
                                }
                                null == (s = this._onAfterProcessingINPCandidate) || s.call(this, n)
                            }
                        }
                    }
                }]), e
            }(), oA = function(e) {
                var t, n = to.requestIdleCallback || to.setTimeout;
                (null == (t = to.document) ? void 0 : t.visibilityState) === "hidden" ? e(): (ot("visibilitychange", e = op(e), {
                    once: !0,
                    capture: !0
                }), ot("pagehide", e, {
                    once: !0,
                    capture: !0
                }), n(function() {
                    e(), on("visibilitychange", e, {
                        capture: !0
                    }), on("pagehide", e, {
                        capture: !0
                    })
                }))
            }, ok = [200, 500], ox = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                if (globalThis.PerformanceEventTiming && "interactionId" in PerformanceEventTiming.prototype) {
                    var n = ou();
                    ov(function() {
                        oT();
                        var r, a, i = os("INP"),
                            o = oc(t, oN),
                            u = function(e) {
                                oA(function() {
                                    var t = !0,
                                        n = !1,
                                        r = void 0;
                                    try {
                                        for (var u, s = e[Symbol.iterator](); !(t = (u = s.next()).done); t = !0) {
                                            var l = u.value;
                                            o._processEntry(l)
                                        }
                                    } catch (e) {
                                        n = !0, r = e
                                    } finally {
                                        try {
                                            t || null == s.return || s.return()
                                        } finally {
                                            if (n) throw r
                                        }
                                    }
                                    var c = o._estimateP98LongestInteraction();
                                    c && c._latency !== i.value && (i.value = c._latency, i.entries = c.entries, a())
                                })
                            },
                            s = od("event", u, {
                                durationThreshold: null != (r = t.durationThreshold) ? r : 40
                            });
                        a = i6(e, i, ok, t.reportAllChanges), s && (s.observe({
                            type: "first-input",
                            buffered: !0
                        }), n.onHidden(function() {
                            u(s.takeRecords()), a(!0)
                        }))
                    })
                }
            }, oR = function() {
                function e() {
                    tP(this, e)
                }
                return tX(e, [{
                    key: "_processEntry",
                    value: function(e) {
                        var t;
                        null == (t = this._onBeforeProcessingEntry) || t.call(this, e)
                    }
                }]), e
            }(), oO = [2500, 4e3], oV = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                ov(function() {
                    var n, r = ou(),
                        a = os("LCP"),
                        i = oc(t, oR),
                        o = function(e) {
                            t.reportAllChanges || (e = e.slice(-1));
                            var o = !0,
                                u = !1,
                                s = void 0;
                            try {
                                for (var l, c = e[Symbol.iterator](); !(o = (l = c.next()).done); o = !0) {
                                    var f = l.value;
                                    i._processEntry(f), f.startTime < r.firstHiddenTime && (a.value = Math.max(f.startTime - oe(), 0), a.entries = [f], n())
                                }
                            } catch (e) {
                                u = !0, s = e
                            } finally {
                                try {
                                    o || null == c.return || c.return()
                                } finally {
                                    if (u) throw s
                                }
                            }
                        },
                        u = od("largest-contentful-paint", o);
                    if (u) {
                        n = i6(e, a, oO, t.reportAllChanges);
                        for (var s = op(function() {
                                o(u.takeRecords()), u.disconnect(), n(!0)
                            }), l = function(e) {
                                e.isTrusted && (oA(s), on(e.type, l, {
                                    capture: !0
                                }))
                            }, c = 0, f = ["keydown", "click", "visibilitychange"]; c < f.length; c++) ot(f[c], l, {
                            capture: !0
                        })
                    }
                })
            }, oC = [800, 1800], oZ = function(e) {
                var t, n;
                (null == (t = to.document) ? void 0 : t.prerendering) ? ov(function() {
                    return oZ(e)
                }): (null == (n = to.document) ? void 0 : n.readyState) !== "complete" ? addEventListener("load", function() {
                    return oZ(e)
                }, !0) : setTimeout(e)
            }, oL = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = os("TTFB"),
                    r = i6(e, n, oC, t.reportAllChanges);
                oZ(function() {
                    var e = i7();
                    e && (n.value = Math.max(e.responseStart - oe(), 0), n.entries = [e], r(!0))
                })
            }, oB = {}, oF = {};

            function oP(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return oz("cls", e, oY, eT, t)
            }

            function oU(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                return oz("lcp", e, oG, eI, t)
            }

            function oX(e) {
                return oz("inp", e, oM, eA)
            }

            function oW(e, t) {
                var n, r;
                return oJ(e, t), oF[e] || (r = {}, "event" === (n = e) && (r.durationThreshold = 0), od(n, function(e) {
                    oD(n, {
                        entries: e
                    })
                }, r), oF[e] = !0), oK(e, t)
            }

            function oD(e, t) {
                var n = oB[e];
                if (null == n ? void 0 : n.length) {
                    var r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = n[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = o.value;
                            try {
                                s(t)
                            } catch (t) {
                                iY && th.error("Error while triggering instrumentation handler.\nType: ".concat(e, "\nName: ").concat(tk(s), "\nError:"), t)
                            }
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                }
            }

            function oY() {
                return og(function(e) {
                    oD("cls", {
                        metric: e
                    }), eT = e
                }, {
                    reportAllChanges: !0
                })
            }

            function oG() {
                return oV(function(e) {
                    oD("lcp", {
                        metric: e
                    }), eI = e
                }, {
                    reportAllChanges: !0
                })
            }

            function oj() {
                return oL(function(e) {
                    oD("ttfb", {
                        metric: e
                    }), eN = e
                })
            }

            function oM() {
                return ox(function(e) {
                    oD("inp", {
                        metric: e
                    }), eA = e
                })
            }

            function oz(e, t, n, r) {
                var a, i = arguments.length > 4 && void 0 !== arguments[4] && arguments[4];
                return oJ(e, t), oF[e] || (a = n(), oF[e] = !0), r && t({
                    metric: r
                }), oK(e, t, i ? a : void 0)
            }

            function oJ(e, t) {
                oB[e] = oB[e] || [], oB[e].push(t)
            }

            function oK(e, t, n) {
                return function() {
                    n && n();
                    var r = oB[e];
                    if (r) {
                        var a = r.indexOf(t); - 1 !== a && r.splice(a, 1)
                    }
                }
            }

            function oH() {
                return (oH = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }
            var oQ = function(e) {
                var t = function(t) {
                    var n;
                    ("pagehide" === t.type || (null == (n = to.document) ? void 0 : n.visibilityState) === "hidden") && e(t)
                };
                ot("visibilitychange", t, {
                    capture: !0,
                    once: !0
                }), ot("pagehide", t, {
                    capture: !0,
                    once: !0
                })
            };

            function oq(e) {
                return "number" == typeof e && isFinite(e)
            }

            function o$(e, t, n, r) {
                var a = r;
                if (null == a) throw TypeError("Cannot destructure " + a);
                var i = oH({}, r),
                    o = rl(e).start_timestamp;
                return o && o > t && "function" == typeof e.updateStartTime && e.updateStartTime(t), i$(e, function() {
                    var e = iq(tE({
                        startTime: t
                    }, i));
                    return e && e.end(n), e
                })
            }

            function o0(e) {
                var t, n, r = nP();
                if (r) {
                    var a = e.name,
                        i = e.transaction,
                        o = e.attributes,
                        u = e.startTime,
                        s = r.getOptions(),
                        l = s.release,
                        c = s.environment,
                        f = s.sendDefaultPii,
                        d = r.getIntegrationByName("Replay"),
                        p = null == d ? void 0 : d.getReplayId(),
                        v = nL(),
                        m = v.getUser(),
                        h = void 0 !== m ? m.email || m.id || m.ip_address : void 0;
                    try {
                        n = v.getScopeData().contexts.profile.profile_id
                    } catch (e) {}
                    return iq({
                        name: a,
                        attributes: tE({
                            release: l,
                            environment: c,
                            user: h || void 0,
                            profile_id: n || void 0,
                            replay_id: p || void 0,
                            transaction: i,
                            "user_agent.original": null == (t = to.navigator) ? void 0 : t.userAgent,
                            "client.address": f ? "{{auto}}" : void 0
                        }, o),
                        startTime: u,
                        experimental: {
                            standalone: !0
                        }
                    })
                }
            }

            function o1() {
                return to.addEventListener && to.performance
            }

            function o2(e) {
                return e / 1e3
            }

            function o3(e) {
                try {
                    return PerformanceObserver.supportedEntryTypes.includes(e)
                } catch (e) {
                    return !1
                }
            }

            function o5(e, t) {
                var n, r = !1;

                function a(e) {
                    !r && n && t(e, n.spanContext().spanId, n), r = !0
                }
                oQ(function() {
                    a("pagehide")
                });
                var i = e.on("beforeStartNavigationSpan", function(e, t) {
                        (null == t ? void 0 : t.isRedirect) || (a("navigation"), i(), o())
                    }),
                    o = e.on("afterStartPageLoadSpan", function(e) {
                        n = e, o()
                    })
            }

            function o9(e) {
                return null != e && e > 0 && e <= 6e4
            }

            function o4(e) {
                return e ? ((nv() || performance.timeOrigin) + e) / 1e3 : e
            }

            function o8(e) {
                var t, n = {};
                if (void 0 != e.nextHopProtocol) {
                    var r = function(e) {
                            var t = "unknown",
                                n = "unknown",
                                r = "",
                                a = !0,
                                i = !1,
                                o = void 0;
                            try {
                                for (var u, s = e[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                                    var l, c = u.value;
                                    if ("/" === c) {
                                        t = (l = tF(e.split("/"), 2))[0], n = l[1];
                                        break
                                    }
                                    if (!isNaN(Number(c))) {
                                        t = "h" === r ? "http" : r, n = e.split(r)[1];
                                        break
                                    }
                                    r += c
                                }
                            } catch (e) {
                                i = !0, o = e
                            } finally {
                                try {
                                    a || null == s.return || s.return()
                                } finally {
                                    if (i) throw o
                                }
                            }
                            return r === e && (t = r), {
                                name: t,
                                version: n
                            }
                        }(e.nextHopProtocol),
                        a = r.name,
                        i = r.version;
                    n["network.protocol.version"] = i, n["network.protocol.name"] = a
                }
                return nv() || (null == (t = o1()) ? void 0 : t.timeOrigin) ? Object.fromEntries(Object.entries(tS(tE({}, n), {
                    "http.request.redirect_start": o4(e.redirectStart),
                    "http.request.redirect_end": o4(e.redirectEnd),
                    "http.request.worker_start": o4(e.workerStart),
                    "http.request.fetch_start": o4(e.fetchStart),
                    "http.request.domain_lookup_start": o4(e.domainLookupStart),
                    "http.request.domain_lookup_end": o4(e.domainLookupEnd),
                    "http.request.connect_start": o4(e.connectStart),
                    "http.request.secure_connection_start": o4(e.secureConnectionStart),
                    "http.request.connection_end": o4(e.connectEnd),
                    "http.request.request_start": o4(e.requestStart),
                    "http.request.response_start": o4(e.responseStart),
                    "http.request.response_end": o4(e.responseEnd),
                    "http.request.time_to_first_byte": null != e.responseStart ? e.responseStart / 1e3 : void 0
                })).filter(function(e) {
                    return null != tF(e, 2)[1]
                })) : n
            }
            var o6 = 0,
                o7 = {};

            function ue(e, t, n, r) {
                var a, i = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : n,
                    o = t["secureConnection" === (a = n) ? "connectEnd" : "fetch" === a ? "domainLookupStart" : "".concat(a, "End")],
                    u = t["".concat(n, "Start")];
                u && o && o$(e, r + o2(u), r + o2(o), {
                    op: "browser.".concat(i),
                    name: t.name,
                    attributes: tE(t_({}, nH, "auto.ui.browser.metrics"), "redirect" === n && null != t.redirectCount ? {
                        "http.redirect_count": t.redirectCount
                    } : {})
                })
            }
            var ut = n(432),
                un = [],
                ur = new Map,
                ua = new Map,
                ui = {
                    click: "click",
                    pointerdown: "click",
                    pointerup: "click",
                    mousedown: "click",
                    mouseup: "click",
                    touchstart: "click",
                    touchend: "click",
                    mouseover: "hover",
                    mouseout: "hover",
                    mouseenter: "hover",
                    mouseleave: "hover",
                    pointerover: "hover",
                    pointerout: "hover",
                    pointerenter: "hover",
                    pointerleave: "hover",
                    dragstart: "drag",
                    dragend: "drag",
                    drag: "drag",
                    dragenter: "drag",
                    dragleave: "drag",
                    dragover: "drag",
                    drop: "drag",
                    keydown: "press",
                    keyup: "press",
                    keypress: "press",
                    input: "press"
                },
                uo = function(e) {
                    var t, n, r = e.metric;
                    if (void 0 != r.value) {
                        var a = o2(r.value);
                        if (!(a > 60)) {
                            var i = r.entries.find(function(e) {
                                return e.duration === r.value && ui[e.name]
                            });
                            if (i) {
                                var o = i.interactionId,
                                    u = ui[i.name],
                                    s = o2(nv() + i.startTime),
                                    l = rw(),
                                    c = l ? rE(l) : void 0,
                                    f = null != o ? ur.get(o) : void 0,
                                    d = (null == f ? void 0 : f.span) || c,
                                    p = d ? rl(d).description : nL().getScopeData().transactionName,
                                    v = o0({
                                        name: (null == f ? void 0 : f.elementName) || t2(i.target),
                                        transaction: p,
                                        attributes: (t_(t = {}, nH, "auto.http.browser.inp"), t_(t, nK, "ui.interaction.".concat(u)), t_(t, n2, i.duration), t),
                                        startTime: s
                                    });
                                v && (v.addEvent("inp", (t_(n = {}, nq, "millisecond"), t_(n, n$, r.value), n)), v.end(s + a))
                            }
                        }
                    }
                };

            function uu(e) {
                var t, n, r, a = e.name,
                    i = e.op,
                    o = e.origin,
                    u = e.metricName,
                    s = e.value,
                    l = e.attributes,
                    c = e.parentSpan,
                    f = e.reportEvent,
                    d = e.startTime,
                    p = e.endTime,
                    v = nL().getScopeData().transactionName,
                    m = tE((t_(r = {}, nH, o), t_(r, nK, i), t_(r, n2, 0), t_(r, "browser.web_vital.".concat(u, ".value"), s), t_(r, "sentry.transaction", v), t_(r, "user_agent.original", null == (t = to.navigator) ? void 0 : t.userAgent), r), l);
                c && (null == (n = rc(c).attributes) ? void 0 : n[nK]) === "pageload" && (m["sentry.pageload.span_id"] = c.spanContext().spanId), f && (m["browser.web_vital.".concat(u, ".report_event")] = f);
                var h = iq({
                    name: a,
                    attributes: m,
                    startTime: d,
                    parentSpan: c
                });
                h && h.end(null != p ? p : d)
            }
            var us = "sentry_previous_trace";

            function ul(e) {
                return 1 === e.traceFlags
            }

            function uc() {
                var e, t, n, r, a, i, o, u, s, l = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    c = l.client || nP();
                if (!((null == (o = nP()) ? void 0 : o.getOptions().enabled) !== !1 && (null == o ? void 0 : o.getTransport())) || !c) return {};
                var f = nZ(tu());
                if (f.getTraceData) return f.getTraceData(l);
                var d = l.scope || nL(),
                    p = l.span || rw();
                if (!p && void 0 !== ep) return {};
                var v = p ? rn((u = p.spanContext()).traceId, u.spanId, rv(p)) : (t = (e = d.getPropagationContext()).traceId, n = e.sampled, rn(t, e.propagationSpanId, n)),
                    m = function(e) {
                        if (e) {
                            var t = Object.entries(e).reduce(function(e, t) {
                                var n = tF(t, 2),
                                    r = n[0],
                                    a = n[1];
                                return a && (e["".concat(n8).concat(r)] = a), e
                            }, {});
                            return 0 !== Object.keys(t).length ? Object.entries(t).reduce(function(e, t, n) {
                                var r = tF(t, 2),
                                    a = r[0],
                                    i = r[1],
                                    o = "".concat(encodeURIComponent(a), "=").concat(encodeURIComponent(i)),
                                    u = 0 === n ? o : "".concat(e, ",").concat(o);
                                return u.length > 8192 ? (ta && th.warn("Not adding key: ".concat(a, " with val: ").concat(i, " to baggage header due to exceeding baggage size limits.")), e) : u
                            }, "") : void 0
                        }
                    }(p ? r4(p) : r9(c, d));
                if (!rt.test(v)) return th.warn("Invalid sentry-trace data. Cannot generate trace data"), {};
                var h = {
                    "sentry-trace": v,
                    baggage: m
                };
                return l.propagateTraceparent && (h.traceparent = p ? rr((s = p.spanContext()).traceId, s.spanId, rv(p)) : (a = (r = d.getPropagationContext()).traceId, i = r.sampled, rr(a, r.propagationSpanId, i))), h
            }

            function uf(e) {
                return "string" == typeof e && e.split(",").some(function(e) {
                    return e.trim().startsWith(n8)
                })
            }

            function ud(e, t, n, r) {
                var a, i = (t_(a = {
                    url: ie(e),
                    type: "fetch",
                    "http.method": n
                }, nH, r), t_(a, nK, "http.client"), a);
                return t && (a8(t) || (i["http.url"] = ie(t.href), i["server.address"] = t.host), t.search && (i["http.query"] = t.search), t.hash && (i["http.fragment"] = t.hash)), i
            }

            function up(e) {
                try {
                    return new URL(e, to.location.origin).href
                } catch (e) {
                    return
                }
            }

            function uv(e) {
                try {
                    return new Headers(e)
                } catch (e) {
                    return
                }
            }
            Symbol.for("sentry__originalRequestBody");
            var um = new WeakMap,
                uh = new Map,
                uy = {
                    traceFetch: !0,
                    traceXHR: !0,
                    enableHTTPTimings: !0,
                    trackFetchStreamPerformance: !1
                };

            function ug(e, t) {
                var n = rl(e).data.url;
                if (n && "string" == typeof n) {
                    var r = function() {
                        setTimeout(i)
                    };
                    if (iJ(t)) {
                        var a = e.end.bind(e);
                        e.end = function(e) {
                            var t = null != e ? e : nd(),
                                n = !1,
                                o = function() {
                                    n || (n = !0, setTimeout(i), a(t), clearTimeout(u))
                                };
                            r = o;
                            var u = setTimeout(o, 300)
                        }
                    }
                    var i = oW("resource", function(t) {
                        t.entries.forEach(function(t) {
                            "resource" === t.entryType && "initiatorType" in t && "string" == typeof t.nextHopProtocol && ("fetch" === t.initiatorType || "xmlhttprequest" === t.initiatorType) && t.name.endsWith(n) && (e.setAttributes(o8(t)), r())
                        })
                    })
                }
            }
            var ub = /Googlebot|Google-InspectionTool|Storebot-Google|Bingbot|Slurp|DuckDuckBot|Baiduspider|YandexBot|Facebot|facebookexternalhit|LinkedInBot|Twitterbot|Applebot/i,
                u_ = tE(tS(tE({}, i9), {
                    instrumentNavigation: !0,
                    instrumentPageLoad: !0,
                    markBackgroundSpan: !0,
                    enableLongTask: !0,
                    enableLongAnimationFrame: !0,
                    enableInp: !0,
                    ignoreResourceSpans: [],
                    ignorePerformanceApiSpans: [],
                    detectRedirects: !0,
                    linkPreviousTrace: "in-memory",
                    consistentTraceSampling: !1,
                    enableReportPageLoaded: !1,
                    _experiments: {}
                }), uy),
                uE = function() {
                    var e, t, n, r, a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        i = function(e, n) {
                            var a = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2],
                                i = "pageload" === n.op,
                                s = n.name,
                                l = h ? h(n) : n,
                                c = l.attributes || {};
                            if (s !== l.name && (c[nM] = "custom", l.attributes = c), !a) {
                                var f = nf();
                                iq(tS(tE({}, l), {
                                    startTime: f
                                })).end(f);
                                return
                            }
                            o.name = l.name, o.source = c[nM];
                            var d = i4(l, {
                                idleTimeout: y,
                                finalTimeout: g,
                                childSpanTimeout: b,
                                disableAutoFinish: i,
                                beforeSpanEnd: function(n) {
                                    null == t || t();
                                    var a = iJ(e);
                                    ! function(e, t) {
                                        var n = o1(),
                                            r = nv();
                                        if ((null == n ? void 0 : n.getEntries) && r) {
                                            var a = t.spanStreamingEnabled,
                                                i = t.ignorePerformanceApiSpans,
                                                o = t.ignoreResourceSpans,
                                                u = t.recordClsOnPageloadSpan,
                                                s = t.recordLcpOnPageloadSpan,
                                                l = o2(r),
                                                c = n.getEntries(),
                                                f = rl(e),
                                                d = f.op,
                                                p = f.start_timestamp;
                                            if (c.slice(o6).forEach(function(t) {
                                                    var n, r, a, u, s, c, f, v, m, h = o2(t.startTime),
                                                        y = o2(Math.max(0, t.duration));
                                                    if ("navigation" !== d || !p || !(l + h < p)) switch (t.entryType) {
                                                        case "navigation":
                                                            n = e, r = t, a = l, ["unloadEvent", "redirect", "domContentLoadedEvent", "loadEvent", "connect"].forEach(function(e) {
                                                                ue(n, r, e, a)
                                                            }), ue(n, r, "secureConnection", a, "TLS/SSL"), ue(n, r, "fetch", a, "cache"), ue(n, r, "domainLookup", a, "DNS"), u = n, s = r, f = (c = a) + o2(s.requestStart), v = c + o2(s.responseEnd), m = c + o2(s.responseStart), s.responseEnd && (o$(u, f, v, {
                                                                op: "browser.request",
                                                                name: s.name,
                                                                attributes: t_({}, nH, "auto.ui.browser.metrics")
                                                            }), o$(u, m, v, {
                                                                op: "browser.response",
                                                                name: s.name,
                                                                attributes: t_({}, nH, "auto.ui.browser.metrics")
                                                            }));
                                                            break;
                                                        case "mark":
                                                        case "paint":
                                                        case "measure":
                                                            ! function(e, t, n, r, a, i) {
                                                                if (! function(e) {
                                                                        if ((null == e ? void 0 : e.entryType) === "measure") try {
                                                                            return "Components ⚛" === e.detail.devtools.track
                                                                        } catch (e) {
                                                                            return
                                                                        }
                                                                    }(t) && !(["mark", "measure"].includes(t.entryType) && nw(t.name, i))) {
                                                                    var o = i7(!1),
                                                                        u = a + Math.max(n, o2(o ? o.requestStart : 0)),
                                                                        s = a + n,
                                                                        l = s + r,
                                                                        c = t_({}, nH, "auto.resource.browser.metrics");
                                                                    u !== s && (c["sentry.browser.measure_happened_before_request"] = !0, c["sentry.browser.measure_start_time"] = u),
                                                                        function(e, t) {
                                                                            try {
                                                                                var n = t.detail;
                                                                                if (!n) return;
                                                                                if ((void 0 === n ? "undefined" : (0, tW._)(n)) === "object") {
                                                                                    var r = !0,
                                                                                        a = !1,
                                                                                        i = void 0;
                                                                                    try {
                                                                                        for (var o, u = Object.entries(n)[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                                                                            var s = tF(o.value, 2),
                                                                                                l = s[0],
                                                                                                c = s[1];
                                                                                            if (c && tK(c)) e["sentry.browser.measure.detail.".concat(l)] = c;
                                                                                            else if (void 0 !== c) try {
                                                                                                e["sentry.browser.measure.detail.".concat(l)] = JSON.stringify(c)
                                                                                            } catch (e) {}
                                                                                        }
                                                                                    } catch (e) {
                                                                                        a = !0, i = e
                                                                                    } finally {
                                                                                        try {
                                                                                            r || null == u.return || u.return()
                                                                                        } finally {
                                                                                            if (a) throw i
                                                                                        }
                                                                                    }
                                                                                    return
                                                                                }
                                                                                if (tK(n)) {
                                                                                    e["sentry.browser.measure.detail"] = n;
                                                                                    return
                                                                                }
                                                                                try {
                                                                                    e["sentry.browser.measure.detail"] = JSON.stringify(n)
                                                                                } catch (e) {}
                                                                            } catch (e) {}
                                                                        }(c, t), u <= l && o$(e, u, l, {
                                                                            name: t.name,
                                                                            op: t.entryType,
                                                                            attributes: c
                                                                        })
                                                                }
                                                            }(e, t, h, y, l, i);
                                                            var g = ou(),
                                                                b = t.startTime < g.firstHiddenTime;
                                                            "first-paint" === t.name && b && (o7.fp = {
                                                                value: t.startTime,
                                                                unit: "millisecond"
                                                            }), "first-contentful-paint" === t.name && b && (o7.fcp = {
                                                                value: t.startTime,
                                                                unit: "millisecond"
                                                            });
                                                            break;
                                                        case "resource":
                                                            ! function(e, t, n, r, a, i, o) {
                                                                if ("xmlhttprequest" !== t.initiatorType && "fetch" !== t.initiatorType) {
                                                                    var u = t.initiatorType ? "resource.".concat(t.initiatorType) : "resource.other";
                                                                    if (null == o || !o.includes(u)) {
                                                                        var s, l, c = t_({}, nH, "auto.resource.browser.metrics"),
                                                                            f = a7(n);
                                                                        f.protocol && (c["url.scheme"] = f.protocol.split(":").pop()), f.host && (c["server.address"] = f.host), c["url.same_origin"] = n.includes(to.location.origin), s = t, l = c, [
                                                                            ["responseStatus", "http.response.status_code"],
                                                                            ["transferSize", "http.response_transfer_size"],
                                                                            ["encodedBodySize", "http.response_content_length"],
                                                                            ["decodedBodySize", "http.decoded_response_content_length"],
                                                                            ["renderBlockingStatus", "resource.render_blocking_status"],
                                                                            ["deliveryType", "http.response_delivery_type"]
                                                                        ].forEach(function(e) {
                                                                            var t = tF(e, 2),
                                                                                n = t[0],
                                                                                r = t[1],
                                                                                a = s[n];
                                                                            null != a && ("number" == typeof a && a < 0x7fffffff || "string" == typeof a) && (l[r] = a)
                                                                        });
                                                                        var d = tE({}, c, o8(t)),
                                                                            p = i + r;
                                                                        o$(e, p, p + a, {
                                                                            name: n.replace(to.location.origin, ""),
                                                                            op: u,
                                                                            attributes: d
                                                                        })
                                                                    }
                                                                }
                                                            }(e, t, t.name, h, y, l, o)
                                                    }
                                                }), o6 = Math.max(c.length - 1, 0), function(e, t) {
                                                    var n = to.navigator;
                                                    if (n) {
                                                        var r = n.connection;
                                                        r && (r.effectiveType && e.setAttribute(t ? "network.connection.effective_type" : "effectiveConnectionType", r.effectiveType), r.type && e.setAttribute(t ? "network.connection.type" : "connectionType", r.type), oq(r.rtt) && (o7["connection.rtt"] = {
                                                            value: r.rtt,
                                                            unit: "millisecond"
                                                        }, t && e.setAttribute("network.connection.rtt", r.rtt))), oq(n.deviceMemory) && (t ? e.setAttribute("device.memory.estimated_capacity", n.deviceMemory) : e.setAttribute("deviceMemory", "".concat(n.deviceMemory, " GB"))), oq(n.hardwareConcurrency) && (t ? e.setAttribute("device.processor_count", n.hardwareConcurrency) : e.setAttribute("hardwareConcurrency", String(n.hardwareConcurrency)))
                                                    }
                                                }(e, a), "pageload" === d) {
                                                if (function(e) {
                                                        var t = i7(!1);
                                                        if (t) {
                                                            var n = t.responseStart,
                                                                r = t.requestStart;
                                                            r <= n && (e["ttfb.requestTime"] = {
                                                                value: n - r,
                                                                unit: "millisecond"
                                                            })
                                                        }
                                                    }(o7), a) {
                                                    var v, m, h = function(t, n, r) {
                                                        var a = null != r ? r : "browser.web_vital.".concat(t, ".value");
                                                        e.setAttribute(a, n), iY && th.log("Setting web vital attribute", t_({}, a, n), "on pageload span")
                                                    };
                                                    ["ttfb", "fp", "fcp"].forEach(function(e) {
                                                        o7[e] && h(e, o7[e].value)
                                                    }), o7["ttfb.requestTime"] && h("ttfb.requestTime", o7["ttfb.requestTime"].value, "browser.web_vital.ttfb.request_time")
                                                } else {
                                                    u || delete o7.cls, s || delete o7.lcp, Object.entries(o7).forEach(function(e) {
                                                        var t = tF(e, 2),
                                                            n = t[0],
                                                            r = t[1];
                                                        ! function(e, t, n) {
                                                            var r, a = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : rw(),
                                                                i = a && rE(a);
                                                            i && (ta && th.log("[Measurement] Setting measurement on root span: ".concat(e, " = ").concat(t, " ").concat(n)), i.addEvent(e, (t_(r = {}, n$, t), t_(r, nq, n), r)))
                                                        }(n, r.value, r.unit)
                                                    }), v = e, m = t, ek && m.recordLcpOnPageloadSpan && (ek.element && v.setAttribute("lcp.element", t2(ek.element)), ek.id && v.setAttribute("lcp.id", ek.id), ek.url && v.setAttribute("lcp.url", ek.url.trim().slice(0, 200)), null != ek.loadTime && v.setAttribute("lcp.loadTime", ek.loadTime), null != ek.renderTime && v.setAttribute("lcp.renderTime", ek.renderTime), v.setAttribute("lcp.size", ek.size)), (null == ex ? void 0 : ex.sources) && m.recordClsOnPageloadSpan && ex.sources.forEach(function(e, t) {
                                                        return v.setAttribute("cls.source.".concat(t + 1), t2(e.node))
                                                    })
                                                }
                                                e.setAttribute(a ? "browser.performance.time_origin" : "performance.timeOrigin", l), e.setAttribute(a ? "browser.performance.navigation.activation_start" : "performance.activationStart", oe())
                                            }
                                            ek = void 0, ex = void 0, o7 = {}
                                        }
                                    }(n, {
                                        recordClsOnPageloadSpan: !a && !v,
                                        recordLcpOnPageloadSpan: !a && !m,
                                        ignoreResourceSpans: N,
                                        ignorePerformanceApiSpans: A,
                                        spanStreamingEnabled: a
                                    }), t4(e, uT, void 0);
                                    var o = nL(),
                                        u = o.getPropagationContext();
                                    o.setPropagationContext(tS(tE({}, u), {
                                        traceId: d.spanContext().traceId,
                                        sampled: rv(d),
                                        dsc: r4(n)
                                    })), i && (r = void 0)
                                },
                                trimIdleSpanEndTimestamp: !C
                            });

                            function p() {
                                u && ["interactive", "complete"].includes(u.readyState) && e.emit("idleSpanEnableAutoFinish", d)
                            }
                            i && C && (r = d), t4(e, uT, d), i && !C && u && (u.addEventListener("readystatechange", function() {
                                p()
                            }), p())
                        };
                    "enableElementTiming" in a && td(function() {
                        console.warn("[Sentry] `enableElementTiming` is deprecated and no longer has any effect. Use the standalone `elementTimingIntegration` instead.")
                    });
                    var o = {
                            name: void 0,
                            source: void 0
                        },
                        u = to.document,
                        s = tE({}, u_, a),
                        l = s.enableInp,
                        c = s.enableLongTask,
                        f = s.enableLongAnimationFrame,
                        d = s._experiments,
                        p = d.enableInteractions,
                        v = d.enableStandaloneClsSpans,
                        m = d.enableStandaloneLcpSpans,
                        h = s.beforeStartSpan,
                        y = s.idleTimeout,
                        g = s.finalTimeout,
                        b = s.childSpanTimeout,
                        _ = s.markBackgroundSpan,
                        E = s.traceFetch,
                        S = s.traceXHR,
                        w = s.trackFetchStreamPerformance,
                        T = s.shouldCreateSpanForRequest,
                        I = s.enableHTTPTimings,
                        N = s.ignoreResourceSpans,
                        A = s.ignorePerformanceApiSpans,
                        k = s.instrumentPageLoad,
                        x = s.instrumentNavigation,
                        R = s.detectRedirects,
                        O = s.linkPreviousTrace,
                        V = s.consistentTraceSampling,
                        C = s.enableReportPageLoaded,
                        Z = s.onRequestSpanStart,
                        L = s.onRequestSpanEnd,
                        B = !!(null == (e = to.navigator) ? void 0 : e.userAgent) && ub.test(e.userAgent);
                    return {
                        name: "BrowserTracing",
                        setup: function(e) {
                            if (B) {
                                il && th.log("[Tracing] Skipping browserTracingIntegration setup for bot user agent.");
                                return
                            }

                            function a() {
                                var e = rw(),
                                    t = e && rE(e);
                                if (t) {
                                    var n = "internal_error";
                                    ta && th.log("[Tracing] Root span: ".concat(n, " -> Global error occurred")), t.setStatus({
                                        code: 2,
                                        message: n
                                    })
                                }
                            }
                            i8 || (a.tag = "sentry_tracingErrorCallback", i8 = !0, i_(a), iw(a));
                            var o, s = iJ(e);
                            if (t = function(e) {
                                    var t = e.recordClsStandaloneSpans,
                                        n = e.recordLcpStandaloneSpans,
                                        r = e.client,
                                        a = o1();
                                    if (a && nv()) {
                                        a.mark && to.performance.mark("sentry-tracing-init");
                                        var i = n ? function(e) {
                                                var t, n = 0;
                                                if (o3("largest-contentful-paint")) {
                                                    var r = oU(function(e) {
                                                        var r = e.metric,
                                                            a = r.entries[r.entries.length - 1];
                                                        a && o9(r.value) && (n = r.value, t = a)
                                                    }, !0);
                                                    o5(e, function(e, a) {
                                                        (function(e, t, n, r) {
                                                            if (o9(e)) {
                                                                iY && th.log("Sending LCP span (".concat(e, ")"));
                                                                var a, i, o = o2((nv() || 0) + ((null == t ? void 0 : t.startTime) || 0)),
                                                                    u = nL().getScopeData().transactionName,
                                                                    s = t ? t2(t.element) : "Largest contentful paint",
                                                                    l = (t_(a = {}, nH, "auto.http.browser.lcp"), t_(a, nK, "ui.webvital.lcp"), t_(a, n2, 0), t_(a, "sentry.pageload.span_id", n), t_(a, "sentry.report_event", r), a);
                                                                t && (t.element && (l["lcp.element"] = t2(t.element)), t.id && (l["lcp.id"] = t.id), t.url && (l["lcp.url"] = t.url), null != t.loadTime && (l["lcp.loadTime"] = t.loadTime), null != t.renderTime && (l["lcp.renderTime"] = t.renderTime), null != t.size && (l["lcp.size"] = t.size));
                                                                var c = o0({
                                                                    name: s,
                                                                    transaction: u,
                                                                    attributes: l,
                                                                    startTime: o
                                                                });
                                                                c && (c.addEvent("lcp", (t_(i = {}, nq, "millisecond"), t_(i, n$, e), i)), c.end(o))
                                                            }
                                                        })(n, t, a, e), r()
                                                    })
                                                }
                                            }(r) : !1 === n ? oU(function(e) {
                                                var t = e.metric,
                                                    n = t.entries[t.entries.length - 1];
                                                n && o9(t.value) && (o7.lcp = {
                                                    value: t.value,
                                                    unit: "millisecond"
                                                }, ek = n)
                                            }, !0) : void 0,
                                            o = t ? function(e) {
                                                var t, n = 0;
                                                if (o3("layout-shift")) {
                                                    var r = oP(function(e) {
                                                        var r = e.metric,
                                                            a = r.entries[r.entries.length - 1];
                                                        a && (n = r.value, t = a)
                                                    }, !0);
                                                    o5(e, function(e, a) {
                                                        var i, o, u, s, l, c, f, d, p, v, m, h;
                                                        i = n, o = t, u = a, s = e, iY && th.log("Sending CLS span (".concat(i, ")")), d = o ? o2((nv() || 0) + o.startTime) : nd(), p = nL().getScopeData().transactionName, v = o ? t2(null == (l = o.sources[0]) ? void 0 : l.node) : "Layout shift", m = (t_(c = {}, nH, "auto.http.browser.cls"), t_(c, nK, "ui.webvital.cls"), t_(c, n2, 0), t_(c, "sentry.pageload.span_id", u), t_(c, "sentry.report_event", s), c), (null == o ? void 0 : o.sources) && o.sources.forEach(function(e, t) {
                                                            m["cls.source.".concat(t + 1)] = t2(e.node)
                                                        }), (h = o0({
                                                            name: v,
                                                            transaction: p,
                                                            attributes: m,
                                                            startTime: d
                                                        })) && (h.addEvent("cls", (t_(f = {}, nq, ""), t_(f, n$, i), f)), h.end(d)), r()
                                                    })
                                                }
                                            }(r) : !1 === t ? oP(function(e) {
                                                var t = e.metric,
                                                    n = t.entries[t.entries.length - 1];
                                                n && (o7.cls = {
                                                    value: t.value,
                                                    unit: ""
                                                }, ex = n)
                                            }, !0) : void 0,
                                            u = oz("ttfb", function(e) {
                                                var t = e.metric;
                                                t.entries[t.entries.length - 1] && (o7.ttfb = {
                                                    value: t.value,
                                                    unit: "millisecond"
                                                })
                                            }, oj, eN);
                                        return function() {
                                            u(), null == i || i(), null == o || o()
                                        }
                                    }
                                    return function() {}
                                }({
                                    recordClsStandaloneSpans: s ? void 0 : v || !1,
                                    recordLcpStandaloneSpans: s ? void 0 : m || !1,
                                    client: e
                                }), s) {
                                var d, h = 0;
                                if (o3("largest-contentful-paint")) {
                                    var y = oU(function(e) {
                                        var t = e.metric,
                                            n = t.entries[t.entries.length - 1];
                                        n && o9(t.value) && (h = t.value, d = n)
                                    }, !0);
                                    o5(e, function(e, t, n) {
                                        (function(e, t, n, r) {
                                            if (o9(e)) {
                                                iY && th.log("Sending LCP span (".concat(e, ")"));
                                                var a = nv() || 0,
                                                    i = o2(a),
                                                    o = o2(a + ((null == t ? void 0 : t.startTime) || 0)),
                                                    u = t ? t2(t.element) : "Largest contentful paint",
                                                    s = {};
                                                (null == t ? void 0 : t.element) && (s["browser.web_vital.lcp.element"] = t2(t.element)), (null == t ? void 0 : t.id) && (s["browser.web_vital.lcp.id"] = t.id), (null == t ? void 0 : t.url) && (s["browser.web_vital.lcp.url"] = t.url), (null == t ? void 0 : t.loadTime) != null && (s["browser.web_vital.lcp.load_time"] = t.loadTime), (null == t ? void 0 : t.renderTime) != null && (s["browser.web_vital.lcp.render_time"] = t.renderTime), (null == t ? void 0 : t.size) != null && (s["browser.web_vital.lcp.size"] = t.size), uu({
                                                    name: u,
                                                    op: "ui.webvital.lcp",
                                                    origin: "auto.http.browser.lcp",
                                                    metricName: "lcp",
                                                    value: e,
                                                    attributes: s,
                                                    parentSpan: n,
                                                    reportEvent: r,
                                                    startTime: i,
                                                    endTime: o
                                                })
                                            }
                                        })(h, d, n, e), y()
                                    })
                                }
                                var g, b = 0;
                                if (o3("layout-shift")) {
                                    var _ = oP(function(e) {
                                        var t = e.metric,
                                            n = t.entries[t.entries.length - 1];
                                        n && (b = t.value, g = n)
                                    }, !0);
                                    o5(e, function(e, t, n) {
                                        var r, a, i, o, u, s, l, c;
                                        r = b, a = g, i = n, o = e, iY && th.log("Sending CLS span (".concat(r, ")")), s = a ? o2((nv() || 0) + a.startTime) : nd(), l = a ? t2(null == (u = a.sources[0]) ? void 0 : u.node) : "Layout shift", c = {}, (null == a ? void 0 : a.sources) && a.sources.forEach(function(e, t) {
                                            c["browser.web_vital.cls.source.".concat(t + 1)] = t2(e.node)
                                        }), uu({
                                            name: l,
                                            op: "ui.webvital.cls",
                                            origin: "auto.http.browser.cls",
                                            metricName: "cls",
                                            value: r,
                                            attributes: c,
                                            parentSpan: i,
                                            reportEvent: o,
                                            startTime: s
                                        }), _()
                                    })
                                }
                                l && o1() && nv() && oX(function(e) {
                                    var t = e.metric;
                                    if (!(null == t.value || o2(t.value) > 60)) {
                                        var n, r, a, i, o, u, s, l, c, f, d, p, v = t.entries.find(function(e) {
                                            return e.duration === t.value && ui[e.name]
                                        });
                                        v && (n = t.value, r = v, iY && th.log("Sending INP span (".concat(n, ")")), o = o2(nv() + r.startTime), u = o2(n), s = ui[r.name], l = null != (a = r.interactionId) ? ur.get(a) : void 0, f = (c = rw()) ? rE(c) : void 0, p = (d = (null == l ? void 0 : l.span) || f) ? rc(d).name : nL().getScopeData().transactionName, uu({
                                            name: (null == l ? void 0 : l.elementName) || t2(r.target),
                                            op: "ui.interaction.".concat(s),
                                            origin: "auto.http.browser.inp",
                                            metricName: "inp",
                                            value: n,
                                            attributes: (t_(i = {}, n2, r.duration), t_(i, "sentry.transaction", p), i),
                                            startTime: o,
                                            endTime: o + u,
                                            parentSpan: d
                                        }))
                                    }
                                })
                            } else l && function() {
                                if (o1() && nv()) void oX(uo)
                            }();
                            if (f && to.PerformanceObserver && (null == (o = PerformanceObserver.supportedEntryTypes) ? void 0 : o.includes("long-animation-frame")) ? new PerformanceObserver(function(e) {
                                    var t = rw();
                                    if (t) {
                                        var n = !0,
                                            r = !1,
                                            a = void 0;
                                        try {
                                            for (var i, o = e.getEntries()[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                                var u = i.value;
                                                if (u.scripts[0]) {
                                                    var s = o2(nv() + u.startTime),
                                                        l = rl(t),
                                                        c = l.start_timestamp,
                                                        f = l.op;
                                                    if ("navigation" !== f || !c || !(s < c)) {
                                                        var d = o2(u.duration),
                                                            p = t_({}, nH, "auto.ui.browser.metrics"),
                                                            v = u.scripts[0],
                                                            m = v.invoker,
                                                            h = v.invokerType,
                                                            y = v.sourceURL,
                                                            g = v.sourceFunctionName,
                                                            b = v.sourceCharPosition;
                                                        p["browser.script.invoker"] = m, p["browser.script.invoker_type"] = h, y && (p["code.filepath"] = y), g && (p["code.function"] = g), -1 !== b && (p["browser.script.source_char_position"] = b), o$(t, s, s + d, {
                                                            name: "Main UI thread blocked",
                                                            op: "ui.long-animation-frame",
                                                            attributes: p
                                                        })
                                                    }
                                                }
                                            }
                                        } catch (e) {
                                            r = !0, a = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
                                            } finally {
                                                if (r) throw a
                                            }
                                        }
                                    }
                                }).observe({
                                    type: "long-animation-frame",
                                    buffered: !0
                                }) : c && oW("longtask", function(e) {
                                    var t = e.entries,
                                        n = rw();
                                    if (n) {
                                        var r = rl(n),
                                            a = r.op,
                                            i = r.start_timestamp,
                                            o = !0,
                                            u = !1,
                                            s = void 0;
                                        try {
                                            for (var l, c = t[Symbol.iterator](); !(o = (l = c.next()).done); o = !0) {
                                                var f = l.value,
                                                    d = o2(nv() + f.startTime),
                                                    p = o2(f.duration);
                                                "navigation" === a && i && d < i || o$(n, d, d + p, {
                                                    name: "Main UI thread blocked",
                                                    op: "ui.long-task",
                                                    attributes: t_({}, nH, "auto.ui.browser.metrics")
                                                })
                                            }
                                        } catch (e) {
                                            u = !0, s = e
                                        } finally {
                                            try {
                                                o || null == c.return || c.return()
                                            } finally {
                                                if (u) throw s
                                            }
                                        }
                                    }
                                }), p && oW("event", function(e) {
                                    var t = e.entries,
                                        n = rw();
                                    if (n) {
                                        var r = !0,
                                            a = !1,
                                            i = void 0;
                                        try {
                                            for (var o, u = t[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                                var s = o.value;
                                                if ("click" === s.name) {
                                                    var l = o2(nv() + s.startTime),
                                                        c = o2(s.duration),
                                                        f = {
                                                            name: t2(s.target),
                                                            op: "ui.interaction.".concat(s.name),
                                                            startTime: l,
                                                            attributes: t_({}, nH, "auto.ui.browser.metrics")
                                                        },
                                                        d = t5(s.target);
                                                    d && (f.attributes["ui.component_name"] = d), o$(n, l, l + c, f)
                                                }
                                            }
                                        } catch (e) {
                                            a = !0, i = e
                                        } finally {
                                            try {
                                                r || null == u.return || u.return()
                                            } finally {
                                                if (a) throw i
                                            }
                                        }
                                    }
                                }), R && u) {
                                var E = function() {
                                    n = nd()
                                };
                                addEventListener("click", E, {
                                    capture: !0
                                }), addEventListener("keydown", E, {
                                    capture: !0,
                                    passive: !0
                                })
                            }

                            function S() {
                                var t = e[uT];
                                t && !rl(t).timestamp && (il && th.log("[Tracing] Finishing current active span with op: ".concat(rl(t).op)), t.setAttribute(nQ, "cancelled"), t.end())
                            }
                            e.on("startNavigationSpan", function(t, r) {
                                if (nP() === e) {
                                    if (null == r ? void 0 : r.isRedirect) {
                                        il && th.warn("[Tracing] Detected redirect, navigation span will not be the root span, but a child span."), i(e, tE({
                                            op: "navigation.redirect"
                                        }, t), !1);
                                        return
                                    }
                                    n = void 0, S(), nB().setPropagationContext({
                                        traceId: ni(),
                                        sampleRand: Math.random(),
                                        propagationSpanId: r2() ? void 0 : ny()
                                    });
                                    var a = nL();
                                    a.setPropagationContext({
                                        traceId: ni(),
                                        sampleRand: Math.random(),
                                        propagationSpanId: r2() ? void 0 : ny()
                                    }), a.setSDKProcessingMetadata({
                                        normalizedRequest: void 0
                                    }), i(e, tS(tE({
                                        op: "navigation"
                                    }, t), {
                                        parentSpan: null,
                                        forceTransaction: !0
                                    }))
                                }
                            }), e.on("startPageLoadSpan", function(t) {
                                var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                                if (nP() === e) {
                                    S();
                                    var r = function(e, t) {
                                            var n = function(e) {
                                                    if (e) {
                                                        var t, n = e.match(rt);
                                                        if (n) return "1" === n[3] ? t = !0 : "0" === n[3] && (t = !1), {
                                                            traceId: n[1],
                                                            parentSampled: t,
                                                            parentSpanId: n[2]
                                                        }
                                                    }
                                                }(e),
                                                r = n6(t);
                                            if (!(null == n ? void 0 : n.traceId)) return {
                                                traceId: ni(),
                                                sampleRand: nr()
                                            };
                                            var a = function(e, t) {
                                                var n = re(null == t ? void 0 : t.sample_rand);
                                                if (void 0 !== n) return n;
                                                var r = re(null == t ? void 0 : t.sample_rate);
                                                return r && (null == e ? void 0 : e.parentSampled) !== void 0 ? e.parentSampled ? nr() * r : r + nr() * (1 - r) : nr()
                                            }(n, r);
                                            return r && (r.sample_rand = a.toString()), {
                                                traceId: n.traceId,
                                                parentSpanId: n.parentSpanId,
                                                sampled: n.parentSampled,
                                                dsc: r || {},
                                                sampleRand: a
                                            }
                                        }(n.sentryTrace || uS("sentry-trace") || uw("sentry-trace"), n.baggage || uS("baggage") || uw("baggage")),
                                        a = nL();
                                    a.setPropagationContext(r), r2() || (a.getPropagationContext().propagationSpanId = ny()), a.setSDKProcessingMetadata({
                                        normalizedRequest: aj()
                                    }), i(e, tE({
                                        op: "pageload"
                                    }, t))
                                }
                            }), e.on("endPageloadSpan", function() {
                                C && r && (r.setAttribute(nQ, "reportPageLoaded"), r.end())
                            })
                        },
                        afterAllSetup: function(e) {
                            if (!B) {
                                var t, r, a, i, u, s, c = t3();
                                if ("off" !== O && (h = (m = {
                                        linkPreviousTrace: O,
                                        consistentTraceSampling: V
                                    }).linkPreviousTrace, N = m.consistentTraceSampling, C = (A = "session-storage" === h) ? function() {
                                        try {
                                            var e, t = null == (e = to.sessionStorage) ? void 0 : e.getItem(us);
                                            return JSON.parse(t)
                                        } catch (e) {
                                            return
                                        }
                                    }() : void 0, e.on("spanStart", function(e) {
                                        if (rE(e) === e) {
                                            var t = nL().getPropagationContext();
                                            C = function(e, t, n) {
                                                var r = rl(t),
                                                    a = {
                                                        spanContext: t.spanContext(),
                                                        startTimestamp: r.start_timestamp,
                                                        sampleRate: function() {
                                                            try {
                                                                var e, t, a;
                                                                return null != (e = Number(null == (t = n.dsc) ? void 0 : t.sample_rate)) ? e : Number(null == (a = r.data) ? void 0 : a[nz])
                                                            } catch (e) {
                                                                return 0
                                                            }
                                                        }(),
                                                        sampleRand: n.sampleRand
                                                    };
                                                if (!e) return a;
                                                var i = e.spanContext;
                                                return i.traceId === r.trace_id ? e : (Date.now() / 1e3 - e.startTimestamp <= 3600 && (il && th.log("Adding previous_trace `".concat(JSON.stringify(i), "` link to span `").concat(JSON.stringify(tE({
                                                    op: r.op
                                                }, t.spanContext())), "`")), t.addLink({
                                                    context: i,
                                                    attributes: t_({}, "sentry.link.type", "previous_trace")
                                                }), t.setAttribute("sentry.previous_trace", "".concat(i.traceId, "-").concat(i.spanId, "-").concat(+!!ul(i)))), a)
                                            }(C, e, t), A && function(e) {
                                                try {
                                                    to.sessionStorage.setItem(us, JSON.stringify(e))
                                                } catch (e) {
                                                    il && th.warn("Could not store previous trace in sessionStorage", e)
                                                }
                                            }(C)
                                        }
                                    }), F = !0, N && e.on("beforeSampling", function(e) {
                                        if (C) {
                                            var t = nL(),
                                                n = t.getPropagationContext();
                                            if (F && n.parentSpanId) {
                                                F = !1;
                                                return
                                            }
                                            t.setPropagationContext(tS(tE({}, n), {
                                                dsc: tS(tE({}, n.dsc), {
                                                    sample_rate: String(C.sampleRate),
                                                    sampled: String(ul(C.spanContext))
                                                }),
                                                sampleRand: C.sampleRand
                                            })), e.parentSampled = ul(C.spanContext), e.parentSampleRate = C.sampleRate, e.spanAttributes = tS(tE({}, e.spanAttributes), t_({}, nJ, C.sampleRate))
                                        }
                                    })), to.location) {
                                    if (k) {
                                        var f, d, v, m, h, N, A, C, F, P, U = nv();
                                        f = e, d = {
                                            name: to.location.pathname,
                                            startTime: U ? U / 1e3 : void 0,
                                            attributes: (t_(P = {}, nM, "url"), t_(P, nH, "auto.pageload.browser"), P)
                                        }, f.emit("startPageLoadSpan", d, void 0), nL().setTransactionName(d.name), (v = function(e) {
                                            return e[uT]
                                        }(f)) && f.emit("afterStartPageLoadSpan", v)
                                    }
                                    x && iu(function(t) {
                                        var r, a, i, o, u, s, l, f, d, p, v, m = t.to;
                                        if (void 0 === t.from && (null == c ? void 0 : c.indexOf(m)) !== -1) {
                                            c = void 0;
                                            return
                                        }
                                        c = void 0;
                                        var h = a6(m),
                                            y = e[uT],
                                            g = y && R && (r = y, a = n, i = rl(r), !((o = nf()) - i.start_timestamp > 1.5) && (!a || !(o - a <= 1.5)));
                                        u = e, s = {
                                                name: (null == h ? void 0 : h.pathname) || to.location.pathname,
                                                attributes: (t_(v = {}, nM, "url"), t_(v, nH, "auto.navigation.browser"), v)
                                            }, f = (l = {
                                                url: m,
                                                isRedirect: g
                                            }).url, d = l.isRedirect, u.emit("beforeStartNavigationSpan", s, {
                                                isRedirect: d
                                            }), u.emit("startNavigationSpan", s, {
                                                isRedirect: d
                                            }), (p = nL()).setTransactionName(s.name), f && !d && p.setSDKProcessingMetadata({
                                                normalizedRequest: tS(tE({}, aj()), {
                                                    url: f
                                                })
                                            }),
                                            function(e) {
                                                e[uT]
                                            }(u)
                                    })
                                }
                                _ && (to.document ? to.document.addEventListener("visibilitychange", function() {
                                        var e = rw();
                                        if (e) {
                                            var t = rE(e);
                                            if (to.document.hidden && t) {
                                                var n = "cancelled",
                                                    r = rl(t),
                                                    a = r.op,
                                                    i = r.status;
                                                il && th.log("[Tracing] Transaction: ".concat(n, " -> since tab moved to the background, op: ").concat(a)), i || t.setStatus({
                                                    code: 2,
                                                    message: n
                                                }), t.setAttribute("sentry.cancellation_reason", "document.hidden"), t.end()
                                            }
                                        }
                                    }) : il && th.warn("[Tracing] Could not set up background tab detection due to lack of global document")), p && (t = e, r = y, a = g, i = b, u = o, to.document && addEventListener("click", function() {
                                        var e = "ui.action.click",
                                            n = function(e) {
                                                return e[uT]
                                            }(t);
                                        if (n && ["navigation", "pageload"].includes(rl(n).op)) {
                                            il && th.warn("[Tracing] Did not create ".concat(e, " span because a pageload or navigation span is in progress."));
                                            return
                                        }
                                        if (s && (s.setAttribute(nQ, "interactionInterrupted"), s.end(), s = void 0), !u.name) {
                                            il && th.warn("[Tracing] Did not create ".concat(e, " transaction because _latestRouteName is missing."));
                                            return
                                        }
                                        s = i4({
                                            name: u.name,
                                            op: e,
                                            attributes: t_({}, nM, u.source || "url")
                                        }, {
                                            idleTimeout: r,
                                            finalTimeout: a,
                                            childSpanTimeout: i
                                        })
                                    }, {
                                        capture: !0
                                    })), l && function() {
                                        var e, t = Object.keys(ui);

                                        function n(e) {
                                            var t = e.target;
                                            if (t) {
                                                var n = t2(t),
                                                    r = Math.round(e.timeStamp);
                                                if (ua.set(r, n), ua.size > 50) {
                                                    var a = ua.keys().next().value;
                                                    void 0 !== a && ua.delete(a)
                                                }
                                            }
                                        }
                                        "u" > typeof window && (!(0, ut.w)() || (null == (e = to.process) ? void 0 : e.type) === "renderer") && t.forEach(function(e) {
                                            to.addEventListener(e, n, {
                                                capture: !0,
                                                passive: !0
                                            })
                                        });
                                        var r = function(e) {
                                            var t = e.entries,
                                                n = rw(),
                                                r = n && rE(n);
                                            t.forEach(function(e) {
                                                if ("duration" in e) {
                                                    var t = e.interactionId;
                                                    if (null != t && !ur.has(t)) {
                                                        var n = e.target ? t2(e.target) : function(e) {
                                                            var t = Math.round(e.startTime),
                                                                n = ua.get(t);
                                                            if (!n)
                                                                for (var r = -5; r <= 5; r++) {
                                                                    var a = ua.get(t + r);
                                                                    if (a) {
                                                                        n = a;
                                                                        break
                                                                    }
                                                                }
                                                            return n || "<unknown>"
                                                        }(e);
                                                        if (un.length > 10) {
                                                            var a = un.shift();
                                                            ur.delete(a)
                                                        }
                                                        un.push(t), ur.set(t, {
                                                            span: r,
                                                            elementName: n
                                                        })
                                                    }
                                                }
                                            })
                                        };
                                        oW("event", r), oW("first-input", r)
                                    }(),
                                    function(e, t) {
                                        var n = tE({}, uy, t),
                                            r = n.traceFetch,
                                            a = n.traceXHR,
                                            i = n.trackFetchStreamPerformance,
                                            o = n.shouldCreateSpanForRequest,
                                            u = n.enableHTTPTimings,
                                            s = n.tracePropagationTargets,
                                            l = n.onRequestSpanStart,
                                            c = n.onRequestSpanEnd,
                                            f = "function" == typeof o ? o : function(e) {
                                                return !0
                                            },
                                            d = function(e) {
                                                return function(e, t) {
                                                    var n = t3();
                                                    if (n) {
                                                        try {
                                                            r = new URL(e, n), a = new URL(n).origin
                                                        } catch (e) {
                                                            return !1
                                                        }
                                                        var r, a, i = r.origin === a;
                                                        return t ? nw(r.toString(), t) || i && nw(r.pathname, t) : i
                                                    }
                                                    var o = !!e.match(/^\/(?!\/)/);
                                                    return t ? nw(e, t) : o
                                                }(e, s)
                                            },
                                            p = {},
                                            v = e.getOptions().propagateTraceparent;
                                        r && (e.addEventProcessor(function(e) {
                                            return "transaction" === e.type && e.spans && e.spans.forEach(function(e) {
                                                if ("http.client" === e.op) {
                                                    var t = uh.get(e.span_id);
                                                    t && (e.timestamp = t / 1e3, uh.delete(e.span_id))
                                                }
                                            }), e
                                        }), i && (aK("fetch-body-resolved", function(e) {
                                            if (e.response) {
                                                var t = um.get(e.response);
                                                t && e.endTimestamp && uh.set(t, e.endTimestamp)
                                            }
                                        }), aH("fetch-body-resolved", function() {
                                            return a1(a2)
                                        })), a0(function(t) {
                                            var n = function(e, t, n, r, a) {
                                                if (e.fetchData) {
                                                    var i = e.fetchData,
                                                        o = i.method,
                                                        u = i.url,
                                                        s = r2() && t(u);
                                                    if (e.endTimestamp) {
                                                        var l, c, f, d, p, v = e.fetchData.__span;
                                                        if (!v) return;
                                                        var m = r[v];
                                                        m && (s && (function(e, t) {
                                                            if (t.response) {
                                                                n3(e, t.response.status);
                                                                var n, r, a = null == (r = t.response) || null == (n = r.headers) ? void 0 : n.get("content-length");
                                                                if (a) {
                                                                    var i = parseInt(a);
                                                                    i > 0 && e.setAttribute("http.response_content_length", i)
                                                                }
                                                            } else t.error && e.setStatus({
                                                                code: 2,
                                                                message: "internal_error"
                                                            });
                                                            e.end()
                                                        }(m, e), l = m, c = e, null == (p = (void 0 === (f = a) ? "undefined" : (0, tW._)(f)) === "object" && null !== f ? f.onRequestSpanEnd : void 0) || p(l, {
                                                            headers: null == (d = c.response) ? void 0 : d.headers,
                                                            error: c.error
                                                        })), delete r[v]);
                                                        return
                                                    }
                                                    var h = (void 0 === a ? "undefined" : (0, tW._)(a)) === "object" ? a : {
                                                            spanOrigin: a
                                                        },
                                                        y = h.spanOrigin,
                                                        g = h.propagateTraceparent,
                                                        b = nP(),
                                                        _ = !!rw(),
                                                        E = s && _ ? iq(function(e, t, n) {
                                                            if (e.startsWith("data:")) {
                                                                var r = ie(e);
                                                                return {
                                                                    name: "".concat(t, " ").concat(r),
                                                                    attributes: ud(e, void 0, t, n)
                                                                }
                                                            }
                                                            var a = a6(e),
                                                                i = a ? function(e) {
                                                                    if (a8(e)) return e.pathname;
                                                                    var t = new URL(e);
                                                                    return t.search = "", t.hash = "", ["80", "443"].includes(t.port) && (t.port = ""), t.password && (t.password = "%filtered%"), t.username && (t.username = "%filtered%"), t.toString()
                                                                }(a) : e;
                                                            return {
                                                                name: "".concat(t, " ").concat(i),
                                                                attributes: ud(e, a, t, n)
                                                            }
                                                        }(u, o, void 0 === y ? "auto.http.browser" : y)) : new iM;
                                                    if (s && !_ && (null == b || b.recordDroppedEvent("no_parent_span", "span")), e.fetchData.__span = E.spanContext().spanId, r[E.spanContext().spanId] = E, n(e.fetchData.url)) {
                                                        var S = e.args[0],
                                                            w = tE({}, e.args[1] || {}),
                                                            T = function(e, t, n, r) {
                                                                var a = uc({
                                                                        span: n,
                                                                        propagateTraceparent: r
                                                                    }),
                                                                    i = a["sentry-trace"],
                                                                    o = a.baggage,
                                                                    u = a.traceparent;
                                                                if (i) {
                                                                    var s, l, c = t.headers || (t1(e) ? e.headers : void 0);
                                                                    if (!c) return tE({}, a);
                                                                    if (s = c, "u" > typeof Headers && t$(s, Headers)) {
                                                                        var f = new Headers(c);
                                                                        if (f.get("sentry-trace") || f.set("sentry-trace", i), r && u && !f.get("traceparent") && f.set("traceparent", u), o) {
                                                                            var d = f.get("baggage");
                                                                            d ? uf(d) || f.set("baggage", "".concat(d, ",").concat(o)) : f.set("baggage", o)
                                                                        }
                                                                        return f
                                                                    }
                                                                    if (Array.isArray(l = c) && l.every(function(e) {
                                                                            return Array.isArray(e) && 2 === e.length && "string" == typeof e[0]
                                                                        })) {
                                                                        var p = tr(c);
                                                                        p.find(function(e) {
                                                                            return "sentry-trace" === e[0]
                                                                        }) || p.push(["sentry-trace", i]), r && u && !p.find(function(e) {
                                                                            return "traceparent" === e[0]
                                                                        }) && p.push(["traceparent", u]);
                                                                        var v = c.find(function(e) {
                                                                            return "baggage" === e[0] && "string" == typeof e[1] && uf(e[1])
                                                                        });
                                                                        return o && !v && p.push(["baggage", o]), p
                                                                    } else {
                                                                        var m = "sentry-trace" in c ? c["sentry-trace"] : void 0,
                                                                            h = "traceparent" in c ? c.traceparent : void 0,
                                                                            y = "baggage" in c ? c.baggage : void 0,
                                                                            g = y ? Array.isArray(y) ? tr(y) : [y] : [],
                                                                            b = y && (Array.isArray(y) ? y.find(function(e) {
                                                                                return uf(e)
                                                                            }) : uf(y));
                                                                        o && !b && g.push(o);
                                                                        var _ = Object.assign({}, c, {
                                                                            "sentry-trace": null != m ? m : i,
                                                                            baggage: g.length > 0 ? g.join(",") : void 0
                                                                        });
                                                                        return r && u && !h && (_.traceparent = u), _
                                                                    }
                                                                }
                                                            }(S, w, r2() && _ ? E : void 0, void 0 !== g && g);
                                                        T && (e.args[1] = w, w.headers = T)
                                                    }
                                                    if (b) {
                                                        var I = {
                                                            input: e.args,
                                                            response: e.response,
                                                            startTimestamp: e.startTimestamp,
                                                            endTimestamp: e.endTimestamp
                                                        };
                                                        b.emit("beforeOutgoingRequestSpan", E, I)
                                                    }
                                                    return E
                                                }
                                            }(t, f, d, p, {
                                                propagateTraceparent: v,
                                                onRequestSpanEnd: c
                                            });
                                            if (t.response && t.fetchData.__span && um.set(t.response, t.fetchData.__span), n) {
                                                var r = up(t.fetchData.url),
                                                    a = r ? a7(r).host : void 0;
                                                n.setAttributes({
                                                    "http.url": r ? ie(r) : void 0,
                                                    "server.address": a
                                                }), u && ug(n, e), null == l || l(n, {
                                                    headers: t.headers
                                                })
                                            }
                                        })), a && ii(function(t) {
                                            var n, r = function(e, t, n, r, a, i) {
                                                var o, u = e.xhr,
                                                    s = null == u ? void 0 : u[ia];
                                                if (u && !u.__sentry_own_request__ && s) {
                                                    var l, c, f, d, p, v, m = s.url,
                                                        h = s.method,
                                                        y = r2() && t(m);
                                                    if (e.endTimestamp) {
                                                        var g = u.__sentry_xhr_span_id__;
                                                        if (!g) return;
                                                        var b = r[g];
                                                        b && (y && void 0 !== s.status_code && (n3(b, s.status_code), b.end(), null == i || i(b, {
                                                            headers: uv(function(e) {
                                                                var t;
                                                                try {
                                                                    t = e.getAllResponseHeaders()
                                                                } catch (t) {
                                                                    return iY && th.error(t, "Failed to get xhr response headers", e), {}
                                                                }
                                                                return t ? t.split("\r\n").reduce(function(e, t) {
                                                                    var n = tF(t.split(": "), 2),
                                                                        r = n[0],
                                                                        a = n[1];
                                                                    return a && (e[r.toLowerCase()] = a), e
                                                                }, {}) : {}
                                                            }(u)),
                                                            error: e.error
                                                        })), delete r[g]);
                                                        return
                                                    }
                                                    var _ = up(m),
                                                        E = _ ? a7(_) : a7(m),
                                                        S = ie(m.split(/[?#]/, 1)[0]),
                                                        w = nP(),
                                                        T = !!rw(),
                                                        I = y && T ? iq({
                                                            name: "".concat(h, " ").concat(S),
                                                            attributes: tE((t_(o = {
                                                                url: ie(m),
                                                                type: "xhr",
                                                                "http.method": h,
                                                                "http.url": _ ? ie(_) : void 0,
                                                                "server.address": null == E ? void 0 : E.host
                                                            }, nH, "auto.http.browser"), t_(o, nK, "http.client"), o), (null == E ? void 0 : E.search) && {
                                                                "http.query": null == E ? void 0 : E.search
                                                            }, (null == E ? void 0 : E.hash) && {
                                                                "http.fragment": null == E ? void 0 : E.hash
                                                            })
                                                        }) : new iM;
                                                    return y && !T && (null == w || w.recordDroppedEvent("no_parent_span", "span")), u.__sentry_xhr_span_id__ = I.spanContext().spanId, r[u.__sentry_xhr_span_id__] = I, n(m) && (l = u, c = r2() && T ? I : void 0, d = (f = uc({
                                                        span: c,
                                                        propagateTraceparent: a
                                                    }))["sentry-trace"], p = f.baggage, v = f.traceparent, d && function(e, t, n, r) {
                                                        var a, i = null == (a = e.__sentry_xhr_v3__) ? void 0 : a.request_headers;
                                                        if ((null == i || !i["sentry-trace"]) && e.setRequestHeader) try {
                                                            if (e.setRequestHeader("sentry-trace", t), !r || (null == i ? void 0 : i.traceparent) || e.setRequestHeader("traceparent", r), n) {
                                                                var o = null == i ? void 0 : i.baggage;
                                                                o && o.split(",").some(function(e) {
                                                                    return e.trim().startsWith("sentry-")
                                                                }) || e.setRequestHeader("baggage", n)
                                                            }
                                                        } catch (e) {}
                                                    }(l, d, p, v)), w && w.emit("beforeOutgoingRequestSpan", I, e), I
                                                }
                                            }(t, f, d, p, v, c);
                                            r && (u && ug(r, e), null == l || l(r, {
                                                headers: uv(null == (n = t.xhr.__sentry_xhr_v3__) ? void 0 : n.request_headers)
                                            }))
                                        })
                                    }(e, {
                                        traceFetch: E,
                                        traceXHR: S,
                                        trackFetchStreamPerformance: w,
                                        tracePropagationTargets: e.getOptions().tracePropagationTargets,
                                        shouldCreateSpanForRequest: T,
                                        enableHTTPTimings: I,
                                        onRequestSpanStart: Z,
                                        onRequestSpanEnd: L
                                    })
                            }
                        }
                    }
                };

            function uS(e) {
                var t = to.document,
                    n = null == t ? void 0 : t.querySelector("meta[name=".concat(e, "]"));
                return (null == n ? void 0 : n.getAttribute("content")) || void 0
            }

            function uw(e) {
                var t, n, r, a = null == (n = to.performance) || null == (t = n.getEntriesByType) ? void 0 : t.call(n, "navigation")[0],
                    i = null == a || null == (r = a.serverTiming) ? void 0 : r.find(function(t) {
                        return t.name === e
                    });
                return null == i ? void 0 : i.description
            }
            var uT = "_sentry_idleSpan",
                uI = window.HeaderScripts,
                uN = window.Roblox["core-scripts"].meta.device,
                uA = window.Roblox["core-scripts"].meta.environment;

            function uk(e, t, n) {
                return (uk = rN() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var a = new(Function.bind.apply(e, r));
                    return n && rx(a, n.prototype), a
                }).apply(null, arguments)
            }

            function ux(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (ux = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return uk(e, arguments, rI(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), rx(n, e)
                })(e)
            }
            n(848);
            var uR = function() {
                    function e(t) {
                        tP(this, e), t_(this, "value", void 0), this.value = t
                    }
                    return tX(e, [{
                        key: "cast",
                        value: function() {
                            return this
                        }
                    }, {
                        key: "isOk",
                        value: function() {
                            return !0
                        }
                    }, {
                        key: "isErr",
                        value: function() {
                            return !1
                        }
                    }, {
                        key: "map",
                        value: function(t) {
                            return new e(t(this.value))
                        }
                    }, {
                        key: "mapErr",
                        value: function(e) {
                            return this.cast()
                        }
                    }, {
                        key: "andThen",
                        value: function(e) {
                            return e(this.value)
                        }
                    }, {
                        key: "andThenAsync",
                        value: function(e) {
                            return e(this.value)
                        }
                    }, {
                        key: "orElse",
                        value: function(e) {
                            return this.cast()
                        }
                    }, {
                        key: "orElseAsync",
                        value: function(e) {
                            return uV.fromResult(this.cast())
                        }
                    }, {
                        key: "inspect",
                        value: function(e) {
                            return e(this.value), this
                        }
                    }, {
                        key: "inspectErr",
                        value: function(e) {
                            return this
                        }
                    }, {
                        key: "match",
                        value: function(e, t) {
                            return e(this.value)
                        }
                    }, {
                        key: "getOrDefault",
                        value: function(e) {
                            return this.value
                        }
                    }, {
                        key: "getOrNull",
                        value: function() {
                            return this.value
                        }
                    }, {
                        key: "getOrElse",
                        value: function(e) {
                            return this.value
                        }
                    }, {
                        key: "getOrThrow",
                        value: function() {
                            return this.value
                        }
                    }, {
                        key: "getErrOrNull",
                        value: function() {
                            return null
                        }
                    }]), e
                }(),
                uO = function() {
                    function e(t) {
                        tP(this, e), t_(this, "error", void 0), this.error = t
                    }
                    return tX(e, [{
                        key: "cast",
                        value: function() {
                            return this
                        }
                    }, {
                        key: "isOk",
                        value: function() {
                            return !1
                        }
                    }, {
                        key: "isErr",
                        value: function() {
                            return !0
                        }
                    }, {
                        key: "map",
                        value: function(e) {
                            return this.cast()
                        }
                    }, {
                        key: "mapErr",
                        value: function(t) {
                            return new e(t(this.error))
                        }
                    }, {
                        key: "andThen",
                        value: function(e) {
                            return this.cast()
                        }
                    }, {
                        key: "andThenAsync",
                        value: function(e) {
                            return uV.fromResult(this.cast())
                        }
                    }, {
                        key: "orElse",
                        value: function(e) {
                            return e(this.error)
                        }
                    }, {
                        key: "orElseAsync",
                        value: function(e) {
                            return e(this.error)
                        }
                    }, {
                        key: "inspect",
                        value: function(e) {
                            return this
                        }
                    }, {
                        key: "inspectErr",
                        value: function(e) {
                            return e(this.error), this
                        }
                    }, {
                        key: "match",
                        value: function(e, t) {
                            return t(this.error)
                        }
                    }, {
                        key: "getOrDefault",
                        value: function(e) {
                            return e
                        }
                    }, {
                        key: "getOrNull",
                        value: function() {
                            return null
                        }
                    }, {
                        key: "getOrElse",
                        value: function(e) {
                            return e()
                        }
                    }, {
                        key: "getOrThrow",
                        value: function() {
                            throw this.error
                        }
                    }, {
                        key: "getErrOrNull",
                        value: function() {
                            return this.error
                        }
                    }]), e
                }();
            (eR || (eR = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new uR(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var uV = function() {
                function e(t) {
                    tP(this, e), t_(this, "promise", void 0), this.promise = t
                }
                return tX(e, [{
                    key: "map",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return rq(function() {
                                var n, r;
                                return r$(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            if (!e.isOk()) return [3, 2];
                                            return r = uR.bind, [4, t(e.value)];
                                        case 1:
                                            return n = new(r.apply(uR, [void 0, a.sent()])), [3, 3];
                                        case 2:
                                            n = e.cast(), a.label = 3;
                                        case 3:
                                            return [2, n]
                                    }
                                })
                            })()
                        }))
                    }
                }, {
                    key: "mapErr",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return rq(function() {
                                var n, r;
                                return r$(this, function(a) {
                                    switch (a.label) {
                                        case 0:
                                            if (!e.isErr()) return [3, 2];
                                            return r = uO.bind, [4, t(e.error)];
                                        case 1:
                                            return n = new(r.apply(uO, [void 0, a.sent()])), [3, 3];
                                        case 2:
                                            n = e.cast(), a.label = 3;
                                        case 3:
                                            return [2, n]
                                    }
                                })
                            })()
                        }))
                    }
                }, {
                    key: "andThen",
                    value: function(t) {
                        return new e(this.promise.then(function(n) {
                            if (n.isErr()) return n.cast();
                            var r = t(n.value);
                            return (0, e7._)(r, e) ? r.promise : r
                        }))
                    }
                }, {
                    key: "orElse",
                    value: function(t) {
                        return new e(this.promise.then(function(n) {
                            if (n.isOk()) return n.cast();
                            var r = t(n.error);
                            return (0, e7._)(r, e) ? r.promise : r
                        }))
                    }
                }, {
                    key: "then",
                    value: function(e, t) {
                        return this.promise.then(e, t)
                    }
                }, {
                    key: "inspect",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return e.isOk() && t(e.value), e
                        }))
                    }
                }, {
                    key: "inspectErr",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return e.isErr() && t(e.error), e
                        }))
                    }
                }, {
                    key: "match",
                    value: function(e, t) {
                        return this.promise.then(function(n) {
                            return n.match(e, t)
                        })
                    }
                }, {
                    key: "getOrDefault",
                    value: function(e) {
                        return this.promise.then(function(t) {
                            return t.getOrDefault(e)
                        })
                    }
                }, {
                    key: "getOrNull",
                    value: function() {
                        return this.promise.then(function(e) {
                            return e.getOrNull()
                        })
                    }
                }, {
                    key: "getOrElse",
                    value: function(e) {
                        return this.promise.then(function(t) {
                            return t.getOrElse(e)
                        })
                    }
                }, {
                    key: "getOrThrow",
                    value: function() {
                        return this.promise.then(function(e) {
                            return e.getOrThrow()
                        })
                    }
                }, {
                    key: "getErrOrNull",
                    value: function() {
                        return this.promise.then(function(e) {
                            return e.getErrOrNull()
                        })
                    }
                }], [{
                    key: "fromResult",
                    value: function(t) {
                        return new e(Promise.resolve(t))
                    }
                }, {
                    key: "fromPromise",
                    value: function(t, n) {
                        return new e(t.then(function(e) {
                            return new uR(e)
                        }).catch(function(e) {
                            return new uO(n(e))
                        }))
                    }
                }, {
                    key: "fromPromiseResult",
                    value: function(t) {
                        return new e(t)
                    }
                }, {
                    key: "fromExecutor",
                    value: function(t) {
                        return new e(new Promise(function(e) {
                            t(e)
                        }))
                    }
                }, {
                    key: "from",
                    value: function(t) {
                        return (0, e7._)(t, e) ? t : (0, e7._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                    }
                }, {
                    key: "fn",
                    value: function(t) {
                        return function() {
                            for (var n = arguments.length, r = Array(n), a = 0; a < n; a++) r[a] = arguments[a];
                            return e.fromPromiseResult(t.apply(void 0, tr(r)))
                        }
                    }
                }, {
                    key: "all",
                    value: function(t) {
                        return new e(Promise.all(t).then(eR.all))
                    }
                }]), e
            }();
            ux(Error);
            var uC = function(e) {
                    function t(e) {
                        var n;
                        return tP(this, t), t_(n = rA(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return rR(t, e), t
                }(ux(Error)),
                uZ = function(e, t) {
                    try {
                        var n;
                        return n = JSON.stringify(e, void 0, t), new uR(n)
                    } catch (e) {
                        return new uO(new uC(e))
                    }
                };

            function uL(e) {
                return null == e || Number.isNaN(e) ? String(Math.trunc(1e6 * performance.timeOrigin + 1e6 * performance.now())) : String(Math.trunc(1e9 * e))
            }

            function uB(e) {
                var t = [],
                    n = !0,
                    r = !1,
                    a = void 0;
                try {
                    for (var i, o = e[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                        var u = i.value,
                            s = !0,
                            l = !1,
                            c = void 0;
                        try {
                            for (var f, d = (null == u || (void 0 === u ? "undefined" : (0, tW._)(u)) !== "object" ? [] : Object.entries(u))[Symbol.iterator](); !(s = (f = d.next()).done); s = !0) {
                                var p = tF(f.value, 2),
                                    v = p[0],
                                    m = p[1];
                                null != m && t.push({
                                    key: v,
                                    value: function e(t) {
                                        switch (void 0 === t ? "undefined" : (0, tW._)(t)) {
                                            case "string":
                                                return {
                                                    stringValue: t
                                                };
                                            case "boolean":
                                                return {
                                                    boolValue: t
                                                };
                                            case "number":
                                                return Number.isInteger(t) ? {
                                                    intValue: String(t)
                                                } : {
                                                    doubleValue: t
                                                };
                                            case "object":
                                                if (null === t) return {
                                                    stringValue: "null"
                                                };
                                                if (Array.isArray(t)) return {
                                                    arrayValue: {
                                                        values: t.map(e)
                                                    }
                                                };
                                                return {
                                                    kvlistValue: {
                                                        values: Object.entries(t).map(function(t) {
                                                            var n = tF(t, 2);
                                                            return {
                                                                key: n[0],
                                                                value: e(n[1])
                                                            }
                                                        })
                                                    }
                                                };
                                            case "bigint":
                                                return {
                                                    intValue: String(t)
                                                };
                                            case "symbol":
                                            default:
                                                return {
                                                    stringValue: String(t)
                                                };
                                            case "undefined":
                                                return {
                                                    stringValue: "undefined"
                                                };
                                            case "function":
                                                return {
                                                    stringValue: "[Function]"
                                                }
                                        }
                                    }(m)
                                })
                            }
                        } catch (e) {
                            l = !0, c = e
                        } finally {
                            try {
                                s || null == d.return || d.return()
                            } finally {
                                if (l) throw c
                            }
                        }
                    }
                } catch (e) {
                    r = !0, a = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw a
                    }
                }
                return t
            }
            var uF = function(e) {
                return null == e || "" === e ? void 0 : e
            };

            function uP(e) {
                if (!e) return {
                    code: 0
                };
                var t = e.toLowerCase();
                return "ok" === t ? {
                    code: 1
                } : ["cancelled", "unknown_error", "invalid_argument", "deadline_exceeded", "not_found", "already_exists", "permission_denied", "resource_exhausted", "failed_precondition", "aborted", "out_of_range", "unimplemented", "internal_error", "unavailable", "data_loss", "unauthenticated"].includes(t) ? {
                    code: 2,
                    message: e
                } : {
                    code: 0
                }
            }

            function uU(e) {
                if (!e) return 1;
                var t = e.toLowerCase();
                return t.includes("http") || t.includes("fetch") || t.includes("xhr") || t.includes("db") || t.includes("query") || t.includes("sql") ? 3 : t.includes("server") || t.includes("request") ? 2 : t.includes("publish") || t.includes("send") || t.includes("produce") ? 4 : t.includes("consume") || t.includes("receive") || t.includes("process") ? 5 : 1
            }
            var uX = new Set(["ttfb", "lcp", "fcp", "cls"]);

            function uW(e, t, n) {
                function r(n, r) {
                    var a, i;
                    for (var u in Object.defineProperty(n, "_zod", {
                            value: null != (a = n._zod) ? a : {},
                            enumerable: !1
                        }), null != (i = n._zod).traits || (i.traits = new Set), n._zod.traits.add(e), t(n, r), o.prototype) u in n || Object.defineProperty(n, u, {
                        value: o.prototype[u].bind(n)
                    });
                    n._zod.constr = o, n._zod.def = r
                }
                var a, i = function(e) {
                    function t() {
                        return tP(this, t), rA(this, t, arguments)
                    }
                    return rR(t, e), t
                }(null != (a = null == n ? void 0 : n.Parent) ? a : Object);

                function o(e) {
                    var t = (null == n ? void 0 : n.Parent) ? new i : this;
                    r(t, e), null != (l = t._zod).deferred || (l.deferred = []);
                    var a = !0,
                        o = !1,
                        u = void 0;
                    try {
                        for (var s, l, c, f = t._zod.deferred[Symbol.iterator](); !(a = (c = f.next()).done); a = !0)(0, c.value)()
                    } catch (e) {
                        o = !0, u = e
                    } finally {
                        try {
                            a || null == f.return || f.return()
                        } finally {
                            if (o) throw u
                        }
                    }
                    return t
                }
                return Object.defineProperty(i, "name", {
                    value: e
                }), Object.defineProperty(o, "init", {
                    value: r
                }), Object.defineProperty(o, Symbol.hasInstance, {
                    value: function(t) {
                        var r, a;
                        return !!((null == n ? void 0 : n.Parent) && (0, e7._)(t, n.Parent)) || (null == t || null == (a = t._zod) || null == (r = a.traits) ? void 0 : r.has(e))
                    }
                }), Object.defineProperty(o, "name", {
                    value: e
                }), o
            }
            Object.freeze({
                status: "aborted"
            }), Symbol("zod_brand");
            var uD = function(e) {
                    function t() {
                        return tP(this, t), rA(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
                    }
                    return rR(t, e), t
                }(ux(Error)),
                uY = function(e) {
                    function t(e) {
                        var n;
                        return tP(this, t), (n = rA(this, t, ["Encountered unidirectional transform during encode: ".concat(e)])).name = "ZodEncodeError", n
                    }
                    return rR(t, e), t
                }(ux(Error)),
                uG = {};

            function uj(e) {
                return e && Object.assign(uG, e), uG
            }

            function uM(e, t) {
                return (void 0 === t ? "undefined" : (0, tW._)(t)) === "bigint" ? t.toString() : t
            }

            function uz(e) {
                return {
                    get value() {
                        var t = e();
                        return Object.defineProperty(this, "value", {
                            value: t
                        }), t
                    }
                }
            }
            var uJ = Symbol("evaluating");

            function uK(e, t, n) {
                var r = void 0;
                Object.defineProperty(e, t, {
                    get: function() {
                        if (r !== uJ) return void 0 === r && (r = uJ, r = n()), r
                    },
                    set: function(n) {
                        Object.defineProperty(e, t, {
                            value: n
                        })
                    },
                    configurable: !0
                })
            }
            var uH = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
            };

            function uQ(e) {
                if (!e) return {};
                if ("string" == typeof e) return {
                    error: function() {
                        return e
                    }
                };
                if ((null == e ? void 0 : e.message) !== void 0) {
                    if ((null == e ? void 0 : e.error) !== void 0) throw Error("Cannot specify both `message` and `error` params");
                    e.error = e.message
                }
                return (delete e.message, "string" == typeof e.error) ? tS(tE({}, e), {
                    error: function() {
                        return e.error
                    }
                }) : e
            }

            function uq(e) {
                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (!0 === e.aborted) return !0;
                for (var r = n; r < e.issues.length; r++)
                    if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
                return !1
            }

            function u$(e) {
                return "string" == typeof e ? e : null == e ? void 0 : e.message
            }

            function u0(e, t, n) {
                var r, a, i, o, u, s, l, c, f, d, p, v = tS(tE({}, e), {
                    path: null != (r = e.path) ? r : []
                });
                return e.message || (v.message = null != (a = null != (i = null != (o = null != (u = u$(null == (c = e.inst) || null == (l = c._zod.def) || null == (s = l.error) ? void 0 : s.call(l, e))) ? u : u$(null == t || null == (f = t.error) ? void 0 : f.call(t, e))) ? o : u$(null == (d = n.customError) ? void 0 : d.call(n, e))) ? i : u$(null == (p = n.localeError) ? void 0 : p.call(n, e))) ? a : "Invalid input"), delete v.inst, delete v.continue, (null == t ? void 0 : t.reportInput) || delete v.input, v
            }
            uz(function() {
                var e, t;
                if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
                try {
                    return Function(""), !0
                } catch (e) {
                    return !1
                }
            });
            var u1 = function(e, t) {
                    e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                        value: e._zod,
                        enumerable: !1
                    }), Object.defineProperty(e, "issues", {
                        value: t,
                        enumerable: !1
                    }), e.message = JSON.stringify(t, uM, 2), Object.defineProperty(e, "toString", {
                        value: function() {
                            return e.message
                        },
                        enumerable: !1
                    })
                },
                u2 = uW("$ZodError", u1),
                u3 = uW("$ZodError", u1, {
                    Parent: Error
                }),
                u5 = (e = u3, function(t, n, r, a) {
                    var i = r ? Object.assign(r, {
                            async: !1
                        }) : {
                            async: !1
                        },
                        o = t._zod.run({
                            value: n,
                            issues: []
                        }, i);
                    if ((0, e7._)(o, Promise)) throw new uD;
                    if (o.issues.length) {
                        var u, s = new(null != (u = null == a ? void 0 : a.Err) ? u : e)(o.issues.map(function(e) {
                            return u0(e, i, uj())
                        }));
                        throw uH(s, null == a ? void 0 : a.callee), s
                    }
                    return o.value
                }),
                u9 = (t = u3, function(e, n, r, a) {
                    return rq(function() {
                        var i, o, u, s;
                        return r$(this, function(l) {
                            switch (l.label) {
                                case 0:
                                    if (i = r ? Object.assign(r, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, o = e._zod.run({
                                            value: n,
                                            issues: []
                                        }, i), !(0, e7._)(o, Promise)) return [3, 2];
                                    return [4, o];
                                case 1:
                                    o = l.sent(), l.label = 2;
                                case 2:
                                    if (o.issues.length) throw uH(s = new(null != (u = null == a ? void 0 : a.Err) ? u : t)(o.issues.map(function(e) {
                                        return u0(e, i, uj())
                                    })), null == a ? void 0 : a.callee), s;
                                    return [2, o.value]
                            }
                        })
                    })()
                }),
                u4 = (r = u3, function(e, t, n) {
                    var a = n ? tS(tE({}, n), {
                            async: !1
                        }) : {
                            async: !1
                        },
                        i = e._zod.run({
                            value: t,
                            issues: []
                        }, a);
                    if ((0, e7._)(i, Promise)) throw new uD;
                    return i.issues.length ? {
                        success: !1,
                        error: new(null != r ? r : u2)(i.issues.map(function(e) {
                            return u0(e, a, uj())
                        }))
                    } : {
                        success: !0,
                        data: i.value
                    }
                }),
                u8 = (a = u3, function(e, t, n) {
                    return rq(function() {
                        var r, i;
                        return r$(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    if (r = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, i = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, r), !(0, e7._)(i, Promise)) return [3, 2];
                                    return [4, i];
                                case 1:
                                    i = o.sent(), o.label = 2;
                                case 2:
                                    return [2, i.issues.length ? {
                                        success: !1,
                                        error: new a(i.issues.map(function(e) {
                                            return u0(e, r, uj())
                                        }))
                                    } : {
                                        success: !0,
                                        data: i.value
                                    }]
                            }
                        })
                    })()
                });
            RegExp('^[^\\s@"]{1,64}@[^\\s@]{1,255}$', "u");
            var u6 = function(e) {
                    var t, n, r = e ? "[\\s\\S]{".concat(null != (t = null == e ? void 0 : e.minimum) ? t : 0, ",").concat(null != (n = null == e ? void 0 : e.maximum) ? n : "", "}") : "[\\s\\S]*";
                    return new RegExp("^".concat(r, "$"))
                },
                u7 = /^(?:true|false)$/i,
                se = uW("$ZodCheck", function(e, t) {
                    var n;
                    null != e._zod || (e._zod = {}), e._zod.def = t, null != (n = e._zod).onattach || (n.onattach = [])
                }),
                st = uW("$ZodCheckOverwrite", function(e, t) {
                    se.init(e, t), e._zod.check = function(e) {
                        e.value = t.tx(e.value)
                    }
                }),
                sn = {
                    major: 4,
                    minor: 1,
                    patch: 11
                },
                sr = uW("$ZodType", function(e, t) {
                    null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = sn;
                    var n, r = tr(null != (u = e._zod.def.checks) ? u : []);
                    e._zod.traits.has("$ZodCheck") && r.unshift(e);
                    var a = !0,
                        i = !1,
                        o = void 0;
                    try {
                        for (var u, s, l, c = r[Symbol.iterator](); !(a = (l = c.next()).done); a = !0) {
                            var f = l.value,
                                d = !0,
                                p = !1,
                                v = void 0;
                            try {
                                for (var m, h = f._zod.onattach[Symbol.iterator](); !(d = (m = h.next()).done); d = !0)(0, m.value)(e)
                            } catch (e) {
                                p = !0, v = e
                            } finally {
                                try {
                                    d || null == h.return || h.return()
                                } finally {
                                    if (p) throw v
                                }
                            }
                        }
                    } catch (e) {
                        i = !0, o = e
                    } finally {
                        try {
                            a || null == c.return || c.return()
                        } finally {
                            if (i) throw o
                        }
                    }
                    if (0 === r.length) null != (s = e._zod).deferred || (s.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                        e._zod.run = e._zod.parse
                    });
                    else {
                        var y = function(e, t, n) {
                                var r = uq(e),
                                    a = !0,
                                    i = !1,
                                    o = void 0;
                                try {
                                    for (var u, s, l = t[Symbol.iterator](); !(a = (s = l.next()).done); a = !0) ! function() {
                                        var t = s.value;
                                        if (t._zod.def.when) {
                                            if (!t._zod.def.when(e)) return
                                        } else if (r) return;
                                        var a = e.issues.length,
                                            i = t._zod.check(e);
                                        if ((0, e7._)(i, Promise) && (null == n ? void 0 : n.async) === !1) throw new uD;
                                        if (u || (0, e7._)(i, Promise)) u = (null != u ? u : Promise.resolve()).then(function() {
                                            return rq(function() {
                                                return r$(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, i];
                                                        case 1:
                                                            if (t.sent(), e.issues.length === a) return [2];
                                                            return r || (r = uq(e, a)), [2]
                                                    }
                                                })
                                            })()
                                        });
                                        else {
                                            if (e.issues.length === a) return;
                                            r || (r = uq(e, a))
                                        }
                                    }()
                                } catch (e) {
                                    i = !0, o = e
                                } finally {
                                    try {
                                        a || null == l.return || l.return()
                                    } finally {
                                        if (i) throw o
                                    }
                                }
                                return u ? u.then(function() {
                                    return e
                                }) : e
                            },
                            g = function(t, n, a) {
                                if (uq(t)) return t.aborted = !0, t;
                                var i = y(n, r, a);
                                if ((0, e7._)(i, Promise)) {
                                    if (!1 === a.async) throw new uD;
                                    return i.then(function(t) {
                                        return e._zod.parse(t, a)
                                    })
                                }
                                return e._zod.parse(i, a)
                            };
                        e._zod.run = function(t, n) {
                            if (n.skipChecks) return e._zod.parse(t, n);
                            if ("backward" === n.direction) {
                                var a = e._zod.parse({
                                    value: t.value,
                                    issues: []
                                }, tS(tE({}, n), {
                                    skipChecks: !0
                                }));
                                return (0, e7._)(a, Promise) ? a.then(function(e) {
                                    return g(e, t, n)
                                }) : g(a, t, n)
                            }
                            var i = e._zod.parse(t, n);
                            if ((0, e7._)(i, Promise)) {
                                if (!1 === n.async) throw new uD;
                                return i.then(function(e) {
                                    return y(e, r, n)
                                })
                            }
                            return y(i, r, n)
                        }
                    }
                    e["~standard"] = {
                        validate: function(t) {
                            try {
                                var n, r = u4(e, t);
                                return r.success ? {
                                    value: r.data
                                } : {
                                    issues: null == (n = r.error) ? void 0 : n.issues
                                }
                            } catch (n) {
                                return u8(e, t).then(function(e) {
                                    var t;
                                    return e.success ? {
                                        value: e.data
                                    } : {
                                        issues: null == (t = e.error) ? void 0 : t.issues
                                    }
                                })
                            }
                        },
                        vendor: "zod",
                        version: 1
                    }
                }),
                sa = uW("$ZodString", function(e, t) {
                    var n, r, a;
                    sr.init(e, t), e._zod.pattern = null != (n = tr(null != (r = null == e || null == (a = e._zod.bag) ? void 0 : a.patterns) ? r : []).pop()) ? n : u6(e._zod.bag), e._zod.parse = function(n, r) {
                        if (t.coerce) try {
                            n.value = String(n.value)
                        } catch (e) {}
                        return "string" == typeof n.value || n.issues.push({
                            expected: "string",
                            code: "invalid_type",
                            input: n.value,
                            inst: e
                        }), n
                    }
                }),
                si = uW("$ZodBoolean", function(e, t) {
                    sr.init(e, t), e._zod.pattern = u7, e._zod.parse = function(n, r) {
                        if (t.coerce) try {
                            n.value = !!n.value
                        } catch (e) {}
                        var a = n.value;
                        return "boolean" == typeof a || n.issues.push({
                            expected: "boolean",
                            code: "invalid_type",
                            input: a,
                            inst: e
                        }), n
                    }
                });

            function so(e, t, n, r) {
                if (e.issues.length) {
                    var a;
                    (a = t.issues).push.apply(a, tr(e.issues.map(function(e) {
                        return null != e.path || (e.path = []), e.path.unshift(n), e
                    })))
                }
                void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
            }
            var su = uW("$ZodObject", function(e, t) {
                sr.init(e, t);
                var n, r = Object.getOwnPropertyDescriptor(t, "shape");
                if (!(null == r ? void 0 : r.get)) {
                    var a = t.shape;
                    Object.defineProperty(t, "shape", {
                        get: function() {
                            var e = tE({}, a);
                            return Object.defineProperty(t, "shape", {
                                value: e
                            }), e
                        }
                    })
                }
                var i = uz(function() {
                    return function(e) {
                        var t, n = Object.keys(e.shape),
                            r = !0,
                            a = !1,
                            i = void 0;
                        try {
                            for (var o, u = n[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                var s, l, c, f, d = o.value;
                                if (!(null == (f = e.shape) || null == (c = f[d]) || null == (l = c._zod) || null == (s = l.traits) ? void 0 : s.has("$ZodType"))) throw Error('Invalid element at key "'.concat(d, '": expected a Zod schema'))
                            }
                        } catch (e) {
                            a = !0, i = e
                        } finally {
                            try {
                                r || null == u.return || u.return()
                            } finally {
                                if (a) throw i
                            }
                        }
                        var p = Object.keys(t = e.shape).filter(function(e) {
                            return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                        });
                        return tS(tE({}, e), {
                            keys: n,
                            keySet: new Set(n),
                            numKeys: n.length,
                            optionalKeys: new Set(p)
                        })
                    }(t)
                });
                uK(e._zod, "propValues", function() {
                    var e = t.shape,
                        n = {};
                    for (var r in e) {
                        var a = e[r]._zod;
                        if (a.values) {
                            null != n[r] || (n[r] = new Set);
                            var i = !0,
                                o = !1,
                                u = void 0;
                            try {
                                for (var s, l, c = a.values[Symbol.iterator](); !(i = (l = c.next()).done); i = !0) {
                                    var f = l.value;
                                    n[r].add(f)
                                }
                            } catch (e) {
                                o = !0, u = e
                            } finally {
                                try {
                                    i || null == c.return || c.return()
                                } finally {
                                    if (o) throw u
                                }
                            }
                        }
                    }
                    return n
                });
                var o = t.catchall;
                e._zod.parse = function(t, r) {
                    null != n || (n = i.value);
                    var a = t.value;
                    if (!((void 0 === (d = a) ? "undefined" : (0, tW._)(d)) === "object" && null !== d && !Array.isArray(d))) return t.issues.push({
                        expected: "object",
                        code: "invalid_type",
                        input: a,
                        inst: e
                    }), t;
                    t.value = {};
                    var u = [],
                        s = n.shape,
                        l = !0,
                        c = !1,
                        f = void 0;
                    try {
                        for (var d, p, v = n.keys[Symbol.iterator](); !(l = (p = v.next()).done); l = !0) ! function() {
                            var e = p.value,
                                n = s[e]._zod.run({
                                    value: a[e],
                                    issues: []
                                }, r);
                            (0, e7._)(n, Promise) ? u.push(n.then(function(n) {
                                return so(n, t, e, a)
                            })): so(n, t, e, a)
                        }()
                    } catch (e) {
                        c = !0, f = e
                    } finally {
                        try {
                            l || null == v.return || v.return()
                        } finally {
                            if (c) throw f
                        }
                    }
                    return o ? function(e, t, n, r, a, i) {
                        var o = [],
                            u = a.keySet,
                            s = a.catchall._zod,
                            l = s.def.type,
                            c = !0,
                            f = !1,
                            d = void 0;
                        try {
                            for (var p, v = Object.keys(t)[Symbol.iterator](); !(c = (p = v.next()).done); c = !0) ! function() {
                                var a = p.value;
                                if (!u.has(a)) {
                                    if ("never" === l) return o.push(a);
                                    var i = s.run({
                                        value: t[a],
                                        issues: []
                                    }, r);
                                    (0, e7._)(i, Promise) ? e.push(i.then(function(e) {
                                        return so(e, n, a, t)
                                    })): so(i, n, a, t)
                                }
                            }()
                        } catch (e) {
                            f = !0, d = e
                        } finally {
                            try {
                                c || null == v.return || v.return()
                            } finally {
                                if (f) throw d
                            }
                        }
                        return (o.length && n.issues.push({
                            code: "unrecognized_keys",
                            keys: o,
                            input: t,
                            inst: i
                        }), e.length) ? Promise.all(e).then(function() {
                            return n
                        }) : n
                    }(u, a, t, r, i.value, e) : u.length ? Promise.all(u).then(function() {
                        return t
                    }) : t
                }
            });

            function ss(e, t, n, r) {
                var a = !0,
                    i = !1,
                    o = void 0;
                try {
                    for (var u, s = e[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                        var l = u.value;
                        if (0 === l.issues.length) return t.value = l.value, t
                    }
                } catch (e) {
                    i = !0, o = e
                } finally {
                    try {
                        a || null == s.return || s.return()
                    } finally {
                        if (i) throw o
                    }
                }
                var c = e.filter(function(e) {
                    return !uq(e)
                });
                return 1 === c.length ? (t.value = c[0].value, c[0]) : (t.issues.push({
                    code: "invalid_union",
                    input: t.value,
                    inst: n,
                    errors: e.map(function(e) {
                        return e.issues.map(function(e) {
                            return u0(e, r, uj())
                        })
                    })
                }), t)
            }
            var sl = uW("$ZodUnion", function(e, t) {
                    sr.init(e, t), uK(e._zod, "optin", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optin
                        }) ? "optional" : void 0
                    }), uK(e._zod, "optout", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optout
                        }) ? "optional" : void 0
                    }), uK(e._zod, "values", function() {
                        if (t.options.every(function(e) {
                                return e._zod.values
                            })) return new Set(t.options.flatMap(function(e) {
                            return Array.from(e._zod.values)
                        }))
                    }), uK(e._zod, "pattern", function() {
                        if (t.options.every(function(e) {
                                return e._zod.pattern
                            })) {
                            var e = t.options.map(function(e) {
                                return e._zod.pattern
                            });
                            return new RegExp("^(".concat(e.map(function(e) {
                                var t, n, r;
                                return n = +!!(t = e.source).startsWith("^"), r = t.endsWith("$") ? t.length - 1 : t.length, t.slice(n, r)
                            }).join("|"), ")$"))
                        }
                    });
                    var n = 1 === t.options.length,
                        r = t.options[0]._zod.run;
                    e._zod.parse = function(a, i) {
                        if (n) return r(a, i);
                        var o = !1,
                            u = [],
                            s = !0,
                            l = !1,
                            c = void 0;
                        try {
                            for (var f, d = t.options[Symbol.iterator](); !(s = (f = d.next()).done); s = !0) {
                                var p = f.value._zod.run({
                                    value: a.value,
                                    issues: []
                                }, i);
                                if ((0, e7._)(p, Promise)) u.push(p), o = !0;
                                else {
                                    if (0 === p.issues.length) return p;
                                    u.push(p)
                                }
                            }
                        } catch (e) {
                            l = !0, c = e
                        } finally {
                            try {
                                s || null == d.return || d.return()
                            } finally {
                                if (l) throw c
                            }
                        }
                        return o ? Promise.all(u).then(function(t) {
                            return ss(t, a, e, i)
                        }) : ss(u, a, e, i)
                    }
                }),
                sc = uW("$ZodTransform", function(e, t) {
                    sr.init(e, t), e._zod.parse = function(n, r) {
                        if ("backward" === r.direction) throw new uY(e.constructor.name);
                        var a = t.transform(n.value, n);
                        if (r.async) return ((0, e7._)(a, Promise) ? a : Promise.resolve(a)).then(function(e) {
                            return n.value = e, n
                        });
                        if ((0, e7._)(a, Promise)) throw new uD;
                        return n.value = a, n
                    }
                }),
                sf = uW("$ZodCatch", function(e, t) {
                    sr.init(e, t), uK(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), uK(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), uK(e._zod, "values", function() {
                        return t.innerType._zod.values
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) return t.innerType._zod.run(e, n);
                        var r = t.innerType._zod.run(e, n);
                        return (0, e7._)(r, Promise) ? r.then(function(r) {
                            return e.value = r.value, r.issues.length && (e.value = t.catchValue(tS(tE({}, e), {
                                error: {
                                    issues: r.issues.map(function(e) {
                                        return u0(e, n, uj())
                                    })
                                },
                                input: e.value
                            })), e.issues = []), e
                        }) : (e.value = r.value, r.issues.length && (e.value = t.catchValue(tS(tE({}, e), {
                            error: {
                                issues: r.issues.map(function(e) {
                                    return u0(e, n, uj())
                                })
                            },
                            input: e.value
                        })), e.issues = []), e)
                    }
                }),
                sd = uW("$ZodPipe", function(e, t) {
                    sr.init(e, t), uK(e._zod, "values", function() {
                        return t.in._zod.values
                    }), uK(e._zod, "optin", function() {
                        return t.in._zod.optin
                    }), uK(e._zod, "optout", function() {
                        return t.out._zod.optout
                    }), uK(e._zod, "propValues", function() {
                        return t.in._zod.propValues
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) {
                            var r = t.out._zod.run(e, n);
                            return (0, e7._)(r, Promise) ? r.then(function(e) {
                                return sp(e, t.in, n)
                            }) : sp(r, t.in, n)
                        }
                        var a = t.in._zod.run(e, n);
                        return (0, e7._)(a, Promise) ? a.then(function(e) {
                            return sp(e, t.out, n)
                        }) : sp(a, t.out, n)
                    }
                });

            function sp(e, t, n) {
                return e.issues.length ? (e.aborted = !0, e) : t._zod.run({
                    value: e.value,
                    issues: e.issues
                }, n)
            }
            var sv = uW("$ZodCodec", function(e, t) {
                sr.init(e, t), uK(e._zod, "values", function() {
                    return t.in._zod.values
                }), uK(e._zod, "optin", function() {
                    return t.in._zod.optin
                }), uK(e._zod, "optout", function() {
                    return t.out._zod.optout
                }), uK(e._zod, "propValues", function() {
                    return t.in._zod.propValues
                }), e._zod.parse = function(e, n) {
                    if ("forward" === (n.direction || "forward")) {
                        var r = t.in._zod.run(e, n);
                        return (0, e7._)(r, Promise) ? r.then(function(e) {
                            return sm(e, t, n)
                        }) : sm(r, t, n)
                    }
                    var a = t.out._zod.run(e, n);
                    return (0, e7._)(a, Promise) ? a.then(function(e) {
                        return sm(e, t, n)
                    }) : sm(a, t, n)
                }
            });

            function sm(e, t, n) {
                if (e.issues.length) return e.aborted = !0, e;
                if ("forward" === (n.direction || "forward")) {
                    var r = t.transform(e.value, e);
                    return (0, e7._)(r, Promise) ? r.then(function(r) {
                        return sh(e, r, t.out, n)
                    }) : sh(e, r, t.out, n)
                }
                var a = t.reverseTransform(e.value, e);
                return (0, e7._)(a, Promise) ? a.then(function(r) {
                    return sh(e, r, t.in, n)
                }) : sh(e, a, t.in, n)
            }

            function sh(e, t, n, r) {
                return e.issues.length ? (e.aborted = !0, e) : n._zod.run({
                    value: t,
                    issues: e.issues
                }, r)
            }

            function sy(e, t) {
                var n, r, a, i, o, u = uQ(t),
                    s = null != (n = u.truthy) ? n : ["true", "1", "yes", "on", "y", "enabled"],
                    l = null != (r = u.falsy) ? r : ["false", "0", "no", "off", "n", "disabled"];
                "sensitive" !== u.case && (s = s.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }), l = l.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }));
                var c = new Set(s),
                    f = new Set(l),
                    d = null != (a = e.Codec) ? a : sv,
                    p = null != (i = e.Boolean) ? i : si,
                    v = new d({
                        type: "pipe",
                        in: new(null != (o = e.String) ? o : sa)({
                            type: "string",
                            error: u.error
                        }),
                        out: new p({
                            type: "boolean",
                            error: u.error
                        }),
                        transform: function(e, t) {
                            var n = e;
                            return "sensitive" !== u.case && (n = n.toLowerCase()), !!c.has(n) || !f.has(n) && (t.issues.push({
                                code: "invalid_value",
                                expected: "stringbool",
                                values: tr(c).concat(tr(f)),
                                input: t.value,
                                inst: v,
                                continue: !1
                            }), {})
                        },
                        reverseTransform: function(e, t) {
                            return !0 === e ? s[0] || "true" : l[0] || "false"
                        },
                        error: u.error
                    });
                return v
            }
            Symbol("ZodOutput"), Symbol("ZodInput");
            var sg = uW("ZodMiniType", function(e, t) {
                    if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
                    sr.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                        return u5(e, t, n, {
                            callee: e.parse
                        })
                    }, e.safeParse = function(t, n) {
                        return u4(e, t, n)
                    }, e.parseAsync = function(t, n) {
                        return rq(function() {
                            return r$(this, function(r) {
                                return [2, u9(e, t, n, {
                                    callee: e.parseAsync
                                })]
                            })
                        })()
                    }, e.safeParseAsync = function(t, n) {
                        return rq(function() {
                            return r$(this, function(r) {
                                return [2, u8(e, t, n)]
                            })
                        })()
                    }, e.check = function() {
                        for (var n, r = arguments.length, a = Array(r), i = 0; i < r; i++) a[i] = arguments[i];
                        return e.clone(tS(tE({}, t), {
                            checks: tr(null != (n = t.checks) ? n : []).concat(tr(a.map(function(e) {
                                return "function" == typeof e ? {
                                    _zod: {
                                        check: e,
                                        def: {
                                            check: "custom"
                                        },
                                        onattach: []
                                    }
                                } : e
                            })))
                        }))
                    }, e.clone = function(t, n) {
                        var r;
                        return r = new e._zod.constr(null != t ? t : e._zod.def), (!t || (null == n ? void 0 : n.parent)) && (r._zod.parent = e), r
                    }, e.brand = function() {
                        return e
                    }, e.register = function(t, n) {
                        return t.add(e, n), e
                    }
                }),
                sb = uW("ZodMiniString", function(e, t) {
                    sa.init(e, t), sg.init(e, t)
                }),
                s_ = uW("ZodMiniBoolean", function(e, t) {
                    si.init(e, t), sg.init(e, t)
                }),
                sE = uW("ZodMiniObject", function(e, t) {
                    su.init(e, t), sg.init(e, t), uK(e, "shape", function() {
                        return t.shape
                    })
                }),
                sS = uW("ZodMiniUnion", function(e, t) {
                    sl.init(e, t), sg.init(e, t)
                }),
                sw = uW("ZodMiniTransform", function(e, t) {
                    sc.init(e, t), sg.init(e, t)
                });

            function sT(e) {
                return new sw({
                    type: "transform",
                    transform: e
                })
            }
            var sI = uW("ZodMiniCatch", function(e, t) {
                sf.init(e, t), sg.init(e, t)
            });

            function sN(e, t) {
                return new sI({
                    type: "catch",
                    innerType: e,
                    catchValue: "function" == typeof t ? t : function() {
                        return t
                    }
                })
            }
            var sA = uW("ZodMiniPipe", function(e, t) {
                sd.init(e, t), sg.init(e, t)
            });

            function sk(e, t) {
                return new sA({
                    type: "pipe",
                    in: e,
                    out: t
                })
            }
            var sx = uW("ZodMiniCodec", function(e, t) {
                    sA.init(e, t), sv.init(e, t)
                }),
                sR = ["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"];
            sR.map(function(e) {
                return [e.toLowerCase(), e]
            });
            var sO = sN((l = [new s_(tE({
                    type: "boolean"
                }, uQ(void 0))), function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return sy.apply(void 0, [{
                        Codec: sx,
                        Boolean: s_,
                        String: sb
                    }].concat(tr(t)))
                }({
                    truthy: ["true"],
                    falsy: ["false"]
                })], new sS(tE({
                    type: "union",
                    options: l
                }, uQ(void 0)))), !1),
                sV = function(e, t) {
                    var n = new Map(e.map(function(e) {
                        return [e.toLowerCase(), e]
                    }));
                    return sk(sN(new sb(tE({
                        type: "string"
                    }, uQ(void 0))).check(new st({
                        check: "overwrite",
                        tx: function(e) {
                            return e.toLowerCase()
                        }
                    })), t.toLowerCase()), sT(function(e) {
                        var r;
                        return null != (r = n.get(e)) ? r : t
                    }))
                },
                sC = {
                    isUwpApp: "isUWPApp",
                    isPcgdkApp: "isPcGdkApp"
                },
                sZ = new sE(tE({
                    type: "object",
                    shape: {
                        browser: sV(["chrome", "edge", "firefox", "safari", "unknown"], "unknown"),
                        operatingSystem: sV(["ios", "android", "osx", "windows", "windowsPhone", "xboxOne", "xboxOneSTx", "playStation", "chromeOS", "unknown"], "unknown"),
                        deviceType: sV(["computer", "tablet", "phone", "console", "vr", "unknown"], "unknown"),
                        appType: sV(sR, "unknown"),
                        isInApp: sO,
                        isDesktop: sO,
                        isPhone: sO,
                        isTablet: sO,
                        isConsole: sO,
                        isAndroidApp: sO,
                        isIosApp: sO,
                        isUWPApp: sO,
                        isXboxApp: sO,
                        isAmazonApp: sO,
                        isWin32App: sO,
                        isStudio: sO,
                        isIosDevice: sO,
                        isAndroidDevice: sO,
                        isUniversalApp: sO,
                        isChromeOs: sO,
                        isSamsungGalaxyStoreApp: sO,
                        isPcGdkApp: sO,
                        isMac: sO,
                        isWindows: sO
                    }
                }, uQ(void 0))),
                sL = Object.assign(sk(sT(function(e) {
                    if (!((void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && null != e && !Array.isArray(e))) return e;
                    var t = tE({}, e),
                        n = !0,
                        r = !1,
                        a = void 0;
                    try {
                        for (var i, o = Object.entries(sC)[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                            var u = tF(i.value, 2),
                                s = u[0],
                                l = u[1];
                            void 0 === t[l] && void 0 !== t[s] && (t[l] = t[s])
                        }
                    } catch (e) {
                        r = !0, a = e
                    } finally {
                        try {
                            n || null == o.return || o.return()
                        } finally {
                            if (r) throw a
                        }
                    }
                    return t
                }), sZ), {
                    shape: sZ.shape
                }),
                sB = {
                    browser: "unknown",
                    deviceType: "unknown",
                    operatingSystem: "unknown",
                    appType: "unknown",
                    isInApp: !1,
                    isDesktop: !1,
                    isPhone: !1,
                    isTablet: !1,
                    isConsole: !1,
                    isAndroidApp: !1,
                    isIosApp: !1,
                    isUWPApp: !1,
                    isXboxApp: !1,
                    isAmazonApp: !1,
                    isWin32App: !1,
                    isStudio: !1,
                    isIosDevice: !1,
                    isAndroidDevice: !1,
                    isUniversalApp: !1,
                    isChromeOs: !1,
                    isPcGdkApp: !1,
                    isSamsungGalaxyStoreApp: !1,
                    isMac: !1,
                    isWindows: !1
                },
                sF = function(e) {
                    return /Firefox\/|FxiOS\//i.test(e) ? "firefox" : /Edg(?:e|A|iOS)?\//i.test(e) ? "edge" : /Chrome\/|CriOS\//i.test(e) ? "chrome" : /Safari\//i.test(e) ? "safari" : "unknown"
                },
                sP = "sitetest3",
                sU = "https://otel-collector-otlp-http-sitetest3.simulpong.com/v1/traces";

            function sX(e, t) {
                var n = null == t ? void 0 : t.domain;
                if (null != n) {
                    var r = tF(n.split("."), 1)[0],
                        a = null == r ? void 0 : r.trim().toLowerCase();
                    return {
                        production: (null == t ? void 0 : t.isTestingSite) === "false",
                        domainName: null != a && a.length > 0 ? a : sP
                    }
                }
                if ("localhost" === e) return {
                    production: !1,
                    domainName: sP
                };
                var i = e.toLowerCase().split("."),
                    o = i.slice(-2).join("."),
                    u = i.find(function(e) {
                        return e.startsWith("sitetest")
                    });
                return "roblox.com" === o || "simulprod.com" === o || "rblx.org" === o ? {
                    production: !0,
                    domainName: "roblox"
                } : null != u ? {
                    production: !1,
                    domainName: u
                } : {
                    production: !1,
                    domainName: sP
                }
            }
            var sW = window.Roblox["core-scripts"].environmentUrls,
                sD = n.n(sW),
                sY = -1,
                sG = function() {
                    return sY
                },
                sj = function(e) {
                    addEventListener("pageshow", function(t) {
                        t.persisted && (sY = t.timeStamp, e(t))
                    }, !0)
                },
                sM = function(e, t, n, r) {
                    var a, i;
                    return function(o) {
                        var u;
                        t.value >= 0 && (o || r) && ((i = t.value - (null != a ? a : 0)) || void 0 === a) && (a = t.value, t.delta = i, u = t.value, t.rating = u > n[1] ? "poor" : u > n[0] ? "needs-improvement" : "good", e(t))
                    }
                },
                sz = function(e) {
                    requestAnimationFrame(function() {
                        return requestAnimationFrame(e)
                    })
                },
                sJ = function() {
                    var e = performance.getEntriesByType("navigation")[0];
                    if (e && e.responseStart > 0 && e.responseStart < performance.now()) return e
                },
                sK = function() {
                    var e, t;
                    return null != (e = null == (t = sJ()) ? void 0 : t.activationStart) ? e : 0
                },
                sH = -1,
                sQ = new Set,
                sq = function() {
                    return "hidden" !== document.visibilityState || document.prerendering ? 1 / 0 : 0
                },
                s$ = function(e) {
                    if ("hidden" === document.visibilityState) {
                        var t = !0,
                            n = !1,
                            r = void 0;
                        if ("visibilitychange" === e.type) try {
                            for (var a, i = sQ[Symbol.iterator](); !(t = (a = i.next()).done); t = !0)(0, a.value)()
                        } catch (e) {
                            n = !0, r = e
                        } finally {
                            try {
                                t || null == i.return || i.return()
                            } finally {
                                if (n) throw r
                            }
                        }
                        isFinite(sH) || (sH = "visibilitychange" === e.type ? e.timeStamp : 0, removeEventListener("prerenderingchange", s$, !0))
                    }
                },
                s0 = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                    if (e && (sH = 1 / 0), sH < 0) {
                        var t, n = sK(),
                            r = document.prerendering || null == (t = globalThis.performance.getEntriesByType("visibility-state").find(function(e) {
                                return "hidden" === e.name && e.startTime >= n
                            })) ? void 0 : t.startTime;
                        sH = null != r ? r : sq(), addEventListener("visibilitychange", s$, !0), addEventListener("prerenderingchange", s$, !0), sj(function() {
                            setTimeout(function() {
                                sH = sq()
                            })
                        })
                    }
                    return {
                        get firstHiddenTime() {
                            return sH
                        },
                        onHidden: function(e) {
                            sQ.add(e)
                        }
                    }
                },
                s1 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : -1,
                        n = arguments.length > 2 ? arguments[2] : void 0,
                        r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0,
                        a = arguments.length > 4 ? arguments[4] : void 0,
                        i = arguments.length > 5 ? arguments[5] : void 0,
                        o = arguments.length > 6 ? arguments[6] : void 0,
                        u = sJ(),
                        s = (null == u ? void 0 : u.navigationId) || 0,
                        l = "navigate";
                    return n ? l = n : sG() >= 0 ? l = "back-forward-cache" : u && (document.prerendering || sK() > 0 ? l = "prerender" : document.wasDiscarded ? l = "restore" : u.type && (l = u.type.replace(/_/g, "-"))), {
                        name: e,
                        value: t,
                        rating: "good",
                        delta: 0,
                        entries: [],
                        id: "v6-".concat(Date.now(), "-").concat(Math.floor(0x82f79cd8fff * Math.random()) + 1e12),
                        navigationType: l,
                        navigationId: r || s,
                        navigationInteractionId: a,
                        navigationURL: i || (null == u ? void 0 : u.name),
                        navigationStartTime: o || 0
                    }
                },
                s2 = new WeakMap;

            function s3(e, t) {
                var n = s2.get(t);
                return n || (n = new WeakMap, s2.set(t, n)), n.get(e) || n.set(e, new t), n.get(e)
            }
            var s5 = function() {
                    function e() {
                        tP(this, e), t_(this, "t", void 0), t_(this, "i", 0), t_(this, "o", [])
                    }
                    return tX(e, [{
                        key: "h",
                        value: function(e) {
                            if (!e.hadRecentInput) {
                                var t, n = this.o[0],
                                    r = this.o.at(-1);
                                this.i && n && r && e.startTime - r.startTime < 1e3 && e.startTime - n.startTime < 5e3 ? (this.i += e.value, this.o.push(e)) : (this.i = e.value, this.o = [e]), null == (t = this.t) || t.call(this, e)
                            }
                        }
                    }]), e
                }(),
                s9 = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    try {
                        var r = e.filter(function(e) {
                            return PerformanceObserver.supportedEntryTypes.includes(e)
                        });
                        if (r.length > 0) {
                            var a = new PerformanceObserver(function(e) {
                                    queueMicrotask(function() {
                                        var n = e.getEntries();
                                        r.length > 1 && n.sort(function(e, t) {
                                            return e.startTime + e.duration - (t.startTime + t.duration)
                                        }), t(n)
                                    })
                                }),
                                i = !0,
                                o = !1,
                                u = void 0;
                            try {
                                for (var s, l = r[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                                    var c = s.value;
                                    a.observe(tE({
                                        type: c,
                                        buffered: !0
                                    }, n))
                                }
                            } catch (e) {
                                o = !0, u = e
                            } finally {
                                try {
                                    i || null == l.return || l.return()
                                } finally {
                                    if (o) throw u
                                }
                            }
                            return a
                        }
                    } catch (e) {}
                },
                s4 = function(e) {
                    var t, n, r;
                    return (null == (t = globalThis.PerformanceObserver) ? void 0 : t.supportedEntryTypes.includes("soft-navigation")) && "function" == typeof(null == (r = globalThis.PerformanceSoftNavigation) || null == (n = r.prototype) ? void 0 : n.getLargestInteractionContentfulPaint) && e && e.reportSoftNavs
                },
                s8 = function(e, t) {
                    if (e.set(t.navigationId, t), e.size > 2) {
                        var n = e.keys().next().value;
                        void 0 !== n && e.delete(n)
                    }
                },
                s6 = function(e) {
                    var t = !1;
                    return function() {
                        t || (e(), t = !0)
                    }
                },
                s7 = function e() {
                    tP(this, e), t_(this, "l", void 0)
                },
                le = function(e) {
                    document.prerendering ? addEventListener("prerenderingchange", e, !0) : e()
                },
                lt = [1800, 3e3],
                ln = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = s4(t);
                    le(function() {
                        var r, a = s3(t, s7),
                            i = s0(),
                            o = s1("FCP"),
                            u = s9(["paint"], function(e) {
                                var t = !0,
                                    n = !1,
                                    a = void 0;
                                try {
                                    for (var s, l = e[Symbol.iterator](); !(t = (s = l.next()).done); t = !0) {
                                        var c = s.value;
                                        "first-contentful-paint" === c.name && (u.disconnect(), c.startTime < i.firstHiddenTime && (o.value = Math.max(c.startTime - sK(), 0), o.entries.push(c), o.navigationId = c.navigationId || o.navigationId, r(!0)))
                                    }
                                } catch (e) {
                                    n = !0, a = e
                                } finally {
                                    try {
                                        t || null == l.return || l.return()
                                    } finally {
                                        if (n) throw a
                                    }
                                }
                            });
                        u && (r = sM(e, o, lt, t.reportAllChanges), sj(function(n) {
                            r = sM(e, o = s1("FCP", -1, "back-forward-cache", o.navigationId, o.navigationInteractionId, o.navigationURL, sG()), lt, t.reportAllChanges), sz(function() {
                                o.value = performance.now() - n.timeStamp, r(!0)
                            })
                        })), n && s9(["soft-navigation"], function(n) {
                            n.forEach(function(n) {
                                a.l && n.navigationId && s8(a.l, n), (r = sM(e, o = s1("FCP", Math.max((n.presentationTime || n.paintTime || 0) - n.startTime, 0), "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime), lt, t.reportAllChanges))(!0)
                            })
                        }, t)
                    })
                },
                lr = [.1, .25],
                la = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = s0();
                    ln(s6(function() {
                        var r, a = s1("CLS", 0),
                            i = s3(t, s5),
                            o = function(n, o, u, s, l) {
                                a = s1("CLS", 0, n, o, u, s, l), i.i = 0, r = sM(e, a, lr, t.reportAllChanges)
                            },
                            u = function() {
                                var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                                i.i > a.value && (a.value = i.i, a.entries = i.o), r(e)
                            },
                            s = function(e) {
                                u(!0), o("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime)
                            },
                            l = function(e) {
                                var t = !0,
                                    n = !1,
                                    r = void 0;
                                try {
                                    for (var a, o = e[Symbol.iterator](); !(t = (a = o.next()).done); t = !0) {
                                        var l = a.value;
                                        "soft-navigation" !== l.entryType ? i.h(l) : s(l)
                                    }
                                } catch (e) {
                                    n = !0, r = e
                                } finally {
                                    try {
                                        t || null == o.return || o.return()
                                    } finally {
                                        if (n) throw r
                                    }
                                }
                                u()
                            },
                            c = ["layout-shift"];
                        s4(t) && c.push("soft-navigation");
                        var f = s9(c, l);
                        f && (r = sM(e, a, lr, t.reportAllChanges), n.onHidden(function() {
                            l(f.takeRecords()), r(!0)
                        }), sj(function() {
                            o("back-forward-cache", a.navigationId, a.navigationInteractionId, a.navigationURL, sG()), sz(r)
                        }), setTimeout(r))
                    }))
                },
                li = 0,
                lo = 1 / 0,
                lu = 0,
                ls = function(e) {
                    var t = !0,
                        n = !1,
                        r = void 0;
                    try {
                        for (var a, i = e[Symbol.iterator](); !(t = (a = i.next()).done); t = !0) {
                            var o = a.value;
                            o.interactionId && (lo = Math.min(lo, o.interactionId), li = (lu = Math.max(lu, o.interactionId)) ? (lu - lo) / 7 + 1 : 0)
                        }
                    } catch (e) {
                        n = !0, r = e
                    } finally {
                        try {
                            t || null == i.return || i.return()
                        } finally {
                            if (n) throw r
                        }
                    }
                },
                ll = function() {
                    var e;
                    return eO ? li : null != (e = performance.interactionCount) ? e : 0
                },
                lc = function() {
                    "interactionCount" in performance || eO || (eO = s9(["event"], ls, {
                        durationThreshold: 0
                    }))
                },
                lf = 0,
                ld = function() {
                    function e() {
                        tP(this, e), t_(this, "u", []), t_(this, "v", new Map), t_(this, "m", void 0), t_(this, "p", void 0)
                    }
                    return tX(e, [{
                        key: "T",
                        value: function() {
                            lf = ll(), this.u.length = 0, this.v.clear()
                        }
                    }, {
                        key: "M",
                        value: function(e) {
                            var t = ll() - lf,
                                n = Math.min(this.u.length - 1, Math.floor(t / 50));
                            return t && -1 === n && ("soft-navigation" === e || "back-forward-cache" === e) ? {
                                _: 8,
                                id: -1,
                                entries: []
                            } : this.u[n]
                        }
                    }, {
                        key: "h",
                        value: function(e) {
                            if (null == (u = this.m) || u.call(this, e), e.interactionId || "first-input" === e.entryType) {
                                var t = this.u.at(-1),
                                    n = this.v.get(e.interactionId);
                                if (n || this.u.length < 10 || e.duration > t._) {
                                    if (n ? e.duration > n._ ? (n.entries = [e], n._ = e.duration) : e.duration === n._ && e.startTime === n.entries[0].startTime && n.entries.push(e) : (n = {
                                            id: e.interactionId,
                                            entries: [e],
                                            _: e.duration
                                        }, this.v.set(n.id, n), this.u.push(n)), this.u.sort(function(e, t) {
                                            return t._ - e._
                                        }), this.u.length > 10) {
                                        var r = this.u.splice(10),
                                            a = !0,
                                            i = !1,
                                            o = void 0;
                                        try {
                                            for (var u, s, l, c = r[Symbol.iterator](); !(a = (l = c.next()).done); a = !0) {
                                                var f = l.value;
                                                this.v.delete(f.id)
                                            }
                                        } catch (e) {
                                            i = !0, o = e
                                        } finally {
                                            try {
                                                a || null == c.return || c.return()
                                            } finally {
                                                if (i) throw o
                                            }
                                        }
                                    }
                                    null == (s = this.p) || s.call(this, n)
                                }
                            }
                        }
                    }]), e
                }(),
                lp = function(e) {
                    var t = 1e3 * ("requestIdleCallback" in globalThis),
                        n = globalThis.requestIdleCallback || setTimeout,
                        r = globalThis.cancelIdleCallback || clearTimeout;
                    if ("hidden" === document.visibilityState) e();
                    else {
                        var a = s6(e),
                            i = -1,
                            o = function() {
                                r(i), a()
                            };
                        addEventListener("visibilitychange", o, {
                            once: !0,
                            capture: !0
                        }), i = n(function() {
                            removeEventListener("visibilitychange", o, {
                                capture: !0
                            }), a()
                        }, {
                            timeout: t
                        })
                    }
                },
                lv = [200, 500],
                lm = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    if (globalThis.PerformanceEventTiming && "interactionId" in PerformanceEventTiming.prototype) {
                        var n = s0();
                        le(function() {
                            lc();
                            var r, a, i = s1("INP"),
                                o = s3(t, ld),
                                u = function(n, r, u, s, l) {
                                    o.T(), a = sM(e, i = s1("INP", -1, n, r, u, s, l), lv, t.reportAllChanges)
                                },
                                s = function() {
                                    var e = o.M(i.navigationType);
                                    e && e._ !== i.value && (i.value = e._, i.entries = e.entries, a())
                                },
                                l = function(e) {
                                    s(), a(!0), u("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime)
                                },
                                c = function(e) {
                                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                                    lp(function() {
                                        var n = !0,
                                            r = !1,
                                            i = void 0;
                                        try {
                                            for (var u, c = e[Symbol.iterator](); !(n = (u = c.next()).done); n = !0) {
                                                var f = u.value;
                                                "soft-navigation" !== f.entryType ? o.h(f) : l(f)
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == c.return || c.return()
                                            } finally {
                                                if (r) throw i
                                            }
                                        }
                                        s(), t && a(!0)
                                    })
                                },
                                f = ["event", "first-input"];
                            s4(t) && f.push("soft-navigation");
                            var d = s9(f, c, tS(tE({}, t), {
                                durationThreshold: null != (r = t.durationThreshold) ? r : 40
                            }));
                            a = sM(e, i, lv, t.reportAllChanges), d && (n.onHidden(function() {
                                c(d.takeRecords(), !0)
                            }), sj(function() {
                                u("back-forward-cache", i.navigationId, i.navigationInteractionId, i.navigationURL, sG())
                            }))
                        })
                    }
                },
                lh = function() {
                    function e() {
                        tP(this, e), t_(this, "m", void 0), t_(this, "l", void 0)
                    }
                    return tX(e, [{
                        key: "h",
                        value: function(e) {
                            var t;
                            null == (t = this.m) || t.call(this, e)
                        }
                    }]), e
                }(),
                ly = [2500, 4e3],
                lg = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = !1,
                        r = s4(t);
                    le(function() {
                        var a, i = s0(),
                            o = s1("LCP"),
                            u = s3(t, lh),
                            s = function(r, u, s, l, c) {
                                a = sM(e, o = s1("LCP", -1, r, u, s, l, c), ly, t.reportAllChanges), n = !1, "soft-navigation" === r && (i = s0(!0))
                            },
                            l = function(e) {
                                u.l && e.navigationId && s8(u.l, e), n || a(!0), s("soft-navigation", e.navigationId, e.interactionId, e.name, e.startTime);
                                var t, r = null == (t = e.getLargestInteractionContentfulPaint) ? void 0 : t.call(e);
                                r && c([r])
                            },
                            c = function(e) {
                                t.reportAllChanges || r || (e = e.slice(-1));
                                var n = !0,
                                    s = !1,
                                    c = void 0;
                                try {
                                    for (var f, d = e[Symbol.iterator](); !(n = (f = d.next()).done); n = !0) {
                                        var p = f.value;
                                        if (p) {
                                            if ("soft-navigation" === p.entryType) {
                                                l(p);
                                                continue
                                            }
                                            var v, m = 0,
                                                h = [],
                                                y = p.startTime;
                                            if ("largest-contentful-paint" === p.entryType) m = Math.max(p.startTime - sK(), 0), u.h(p), h = [p];
                                            else if ("interaction-contentful-paint" === p.entryType) {
                                                if (!o.navigationId || "interactionId" in p && p.interactionId != o.navigationInteractionId) continue;
                                                y = (null == (v = p.largestContentfulPaint) ? void 0 : v.renderTime) || 0, m = Math.max(y - p.startTime, 0), p.largestContentfulPaint && (u.h(p.largestContentfulPaint), h = [p.largestContentfulPaint])
                                            }
                                            y < i.firstHiddenTime && (o.value = m, o.entries = h, a())
                                        }
                                    }
                                } catch (e) {
                                    s = !0, c = e
                                } finally {
                                    try {
                                        n || null == d.return || d.return()
                                    } finally {
                                        if (s) throw c
                                    }
                                }
                            },
                            f = ["largest-contentful-paint"];
                        r && f.push("interaction-contentful-paint", "soft-navigation");
                        var d = s9(f, c);
                        if (d) {
                            a = sM(e, o, ly, t.reportAllChanges);
                            var p = ["keydown", "click", "visibilitychange"],
                                v = function(e) {
                                    if (e.isTrusted && !n) {
                                        var t = o.id;
                                        lp(function() {
                                            if (!n) {
                                                if (!r) {
                                                    d.disconnect();
                                                    var e = !0,
                                                        i = !1,
                                                        u = void 0;
                                                    try {
                                                        for (var s, l = p[Symbol.iterator](); !(e = (s = l.next()).done); e = !0) {
                                                            var c = s.value;
                                                            removeEventListener(c, v, {
                                                                capture: !0
                                                            })
                                                        }
                                                    } catch (e) {
                                                        i = !0, u = e
                                                    } finally {
                                                        try {
                                                            e || null == l.return || l.return()
                                                        } finally {
                                                            if (i) throw u
                                                        }
                                                    }
                                                }
                                                t === o.id && (n = !0, a(!0))
                                            }
                                        })
                                    }
                                },
                                m = !0,
                                h = !1,
                                y = void 0;
                            try {
                                for (var g, b = p[Symbol.iterator](); !(m = (g = b.next()).done); m = !0) {
                                    var _ = g.value;
                                    addEventListener(_, v, {
                                        capture: !0
                                    })
                                }
                            } catch (e) {
                                h = !0, y = e
                            } finally {
                                try {
                                    m || null == b.return || b.return()
                                } finally {
                                    if (h) throw y
                                }
                            }
                            sj(function(r) {
                                s("back-forward-cache", o.navigationId, o.navigationInteractionId, o.navigationURL, sG()), a = sM(e, o, ly, t.reportAllChanges), sz(function() {
                                    o.value = performance.now() - r.timeStamp, n = !0, a(!0)
                                })
                            })
                        }
                    })
                },
                lb = [800, 1800],
                l_ = function(e) {
                    document.prerendering ? le(function() {
                        return l_(e)
                    }) : "complete" !== document.readyState ? addEventListener("load", function() {
                        return l_(e)
                    }, !0) : setTimeout(e)
                },
                lE = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = s4(t),
                        r = s1("TTFB"),
                        a = sM(e, r, lb, t.reportAllChanges);
                    l_(function() {
                        var i = sJ();
                        if (i) {
                            var o = i.responseStart;
                            r.value = Math.max(o - sK(), 0), r.entries = [i], a(!0), sj(function() {
                                (a = sM(e, r = s1("TTFB", 0, "back-forward-cache", r.navigationId, r.navigationInteractionId, r.navigationURL, sG()), lb, t.reportAllChanges))(!0)
                            }), n && s9(["soft-navigation"], function(n) {
                                n.forEach(function(n) {
                                    n.navigationId && ((r = s1("TTFB", 0, "soft-navigation", n.navigationId, n.interactionId, n.name, n.startTime)).entries = [n], (a = sM(e, r, lb, t.reportAllChanges))(!0))
                                })
                            }, t)
                        }
                    })
                },
                lS = function(e) {
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                },
                lw = function(e) {
                    if (!e.trim()) return null;
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                };

            function lT(e) {
                for (var t = !1, n = [], r = 0; r < e.length; r++) {
                    var a = e.charAt(r);
                    switch (a) {
                        case "_":
                            t = !0;
                            break;
                        case "0":
                        case "1":
                        case "2":
                        case "3":
                        case "4":
                        case "5":
                        case "6":
                        case "7":
                        case "8":
                        case "9":
                            n.push(a), t = !1;
                            break;
                        default:
                            t && (t = !1, a = a.toUpperCase()), n.push(a)
                    }
                }
                return n.join("")
            }
            var lI = new Set(["constructor", "toString", "toJSON", "valueOf"]);

            function lN(e) {
                return lI.has(e) ? e + "$" : e
            }

            function lA() {
                for (var e = 0, t = 0, n = 0; n < 28; n += 7) {
                    var r = this.buf[this.pos++];
                    if (e |= (127 & r) << n, (128 & r) == 0) return this.assertBounds(), [e, t]
                }
                var a = this.buf[this.pos++];
                if (e |= (15 & a) << 28, t = (112 & a) >> 4, (128 & a) == 0) return this.assertBounds(), [e, t];
                for (var i = 3; i <= 31; i += 7) {
                    var o = this.buf[this.pos++];
                    if (t |= (127 & o) << i, (128 & o) == 0) return this.assertBounds(), [e, t]
                }
                throw Error("invalid varint")
            }

            function lk(e, t, n) {
                for (var r = 0; r < 28; r += 7) {
                    var a = e >>> r,
                        i = a >>> 7 != 0 || 0 != t,
                        o = (i ? 128 | a : a) & 255;
                    if (n.push(o), !i) return
                }
                var u = e >>> 28 & 15 | (7 & t) << 4,
                    s = t >> 3 != 0;
                if (n.push((s ? 128 | u : u) & 255), s) {
                    for (var l = 3; l < 31; l += 7) {
                        var c = t >>> l,
                            f = c >>> 7 != 0,
                            d = (f ? 128 | c : c) & 255;
                        if (n.push(d), !f) return
                    }
                    n.push(t >>> 31 & 1)
                }
            }

            function lx(e) {
                var t = "-" === e[0];
                t && (e = e.slice(1));
                var n = 0,
                    r = 0;

                function a(t, a) {
                    var i = Number(e.slice(t, a));
                    r *= 1e6, (n = 1e6 * n + i) >= 0x100000000 && (r += n / 0x100000000 | 0, n %= 0x100000000)
                }
                return a(-24, -18), a(-18, -12), a(-12, -6), a(-6), t ? lV(n, r) : lO(n, r)
            }

            function lR(e, t) {
                if (e = (n = {
                        lo: e >>> 0,
                        hi: t >>> 0
                    }).lo, (t = n.hi) <= 2097151) return String(0x100000000 * t + e);
                var n, r = 0xffffff & e,
                    a = (e >>> 24 | t << 8) & 0xffffff,
                    i = t >> 16 & 65535,
                    o = r + 6777216 * a + 6710656 * i,
                    u = a + 8147497 * i,
                    s = 2 * i;
                return o >= 1e7 && (u += Math.floor(o / 1e7), o %= 1e7), u >= 1e7 && (s += Math.floor(u / 1e7), u %= 1e7), s.toString() + lC(u) + lC(o)
            }

            function lO(e, t) {
                return {
                    lo: 0 | e,
                    hi: 0 | t
                }
            }

            function lV(e, t) {
                return t = ~t, e ? e = ~e + 1 : t += 1, lO(e, t)
            }
            var lC = function(e) {
                var t = String(e);
                return "0000000".slice(t.length) + t
            };

            function lZ(e, t) {
                if (e >= 0) {
                    for (; e > 127;) t.push(127 & e | 128), e >>>= 7;
                    t.push(e)
                } else {
                    for (var n = 0; n < 9; n++) t.push(127 & e | 128), e >>= 7;
                    t.push(1)
                }
            }

            function lL() {
                var e = this.buf[this.pos++],
                    t = 127 & e;
                if ((128 & e) == 0 || (t |= (127 & (e = this.buf[this.pos++])) << 7, (128 & e) == 0) || (t |= (127 & (e = this.buf[this.pos++])) << 14, (128 & e) == 0) || (t |= (127 & (e = this.buf[this.pos++])) << 21, (128 & e) == 0)) return this.assertBounds(), t;
                t |= (15 & (e = this.buf[this.pos++])) << 28;
                for (var n = 5;
                    (128 & e) != 0 && n < 10; n++) e = this.buf[this.pos++];
                if ((128 & e) != 0) throw Error("invalid varint");
                return this.assertBounds(), t >>> 0
            }
            var lB = n(773),
                lF = function() {
                    var e = new DataView(new ArrayBuffer(8));
                    if ("function" == typeof BigInt && "function" == typeof e.getBigInt64 && "function" == typeof e.getBigUint64 && "function" == typeof e.setBigInt64 && "function" == typeof e.setBigUint64 && (globalThis.Deno || globalThis.Bun || (void 0 === lB ? "undefined" : (0, tW._)(lB)) != "object" || "object" != (0, tW._)(lB.env) || "1" !== lB.env.BUF_BIGINT_DISABLE)) {
                        var t = BigInt("-9223372036854775808"),
                            n = BigInt("9223372036854775807"),
                            r = BigInt("0"),
                            a = BigInt("18446744073709551615");
                        return {
                            zero: BigInt(0),
                            supported: !0,
                            parse: function(e) {
                                var r = (void 0 === e ? "undefined" : (0, tW._)(e)) == "bigint" ? e : BigInt(e);
                                if (r > n || r < t) throw Error("invalid int64: ".concat(e));
                                return r
                            },
                            uParse: function(e) {
                                var t = (void 0 === e ? "undefined" : (0, tW._)(e)) == "bigint" ? e : BigInt(e);
                                if (t > a || t < r) throw Error("invalid uint64: ".concat(e));
                                return t
                            },
                            enc: function(t) {
                                return e.setBigInt64(0, this.parse(t), !0), {
                                    lo: e.getInt32(0, !0),
                                    hi: e.getInt32(4, !0)
                                }
                            },
                            uEnc: function(t) {
                                return e.setBigInt64(0, this.uParse(t), !0), {
                                    lo: e.getInt32(0, !0),
                                    hi: e.getInt32(4, !0)
                                }
                            },
                            dec: function(t, n) {
                                return e.setInt32(0, t, !0), e.setInt32(4, n, !0), e.getBigInt64(0, !0)
                            },
                            uDec: function(t, n) {
                                return e.setInt32(0, t, !0), e.setInt32(4, n, !0), e.getBigUint64(0, !0)
                            }
                        }
                    }
                    return {
                        zero: "0",
                        supported: !1,
                        parse: function(e) {
                            return "string" != typeof e && (e = e.toString()), lP(e), e
                        },
                        uParse: function(e) {
                            return "string" != typeof e && (e = e.toString()), lU(e), e
                        },
                        enc: function(e) {
                            return "string" != typeof e && (e = e.toString()), lP(e), lx(e)
                        },
                        uEnc: function(e) {
                            return "string" != typeof e && (e = e.toString()), lU(e), lx(e)
                        },
                        dec: function(e, t) {
                            var n, r, a;
                            return (r = 0x80000000 & (n = lO(e, t)).hi) && (n = lV(n.lo, n.hi)), a = lR(n.lo, n.hi), r ? "-" + a : a
                        },
                        uDec: function(e, t) {
                            return lR(e, t)
                        }
                    }
                }();

            function lP(e) {
                if (!/^-?[0-9]+$/.test(e)) throw Error("invalid int64: " + e)
            }

            function lU(e) {
                if (!/^[0-9]+$/.test(e)) throw Error("invalid uint64: " + e)
            }

            function lX(e, t) {
                switch (e) {
                    case eZ.STRING:
                        return "";
                    case eZ.BOOL:
                        return !1;
                    case eZ.DOUBLE:
                    case eZ.FLOAT:
                        return 0;
                    case eZ.INT64:
                    case eZ.UINT64:
                    case eZ.SFIXED64:
                    case eZ.FIXED64:
                    case eZ.SINT64:
                        return t ? "0" : lF.zero;
                    case eZ.BYTES:
                        return new Uint8Array(0);
                    default:
                        return 0
                }
            }(c = eZ || (eZ = {}))[c.DOUBLE = 1] = "DOUBLE", c[c.FLOAT = 2] = "FLOAT", c[c.INT64 = 3] = "INT64", c[c.UINT64 = 4] = "UINT64", c[c.INT32 = 5] = "INT32", c[c.FIXED64 = 6] = "FIXED64", c[c.FIXED32 = 7] = "FIXED32", c[c.BOOL = 8] = "BOOL", c[c.STRING = 9] = "STRING", c[c.BYTES = 12] = "BYTES", c[c.UINT32 = 13] = "UINT32", c[c.SFIXED32 = 15] = "SFIXED32", c[c.SFIXED64 = 16] = "SFIXED64", c[c.SINT32 = 17] = "SINT32", c[c.SINT64 = 18] = "SINT64";
            var lW = Symbol.for("reflect unsafe local");

            function lD(e, t) {
                var n = e[t.localName].case;
                return void 0 === n ? n : t.fields.find(function(e) {
                    return e.localName === n
                })
            }

            function lY(e, t) {
                return Object.prototype.hasOwnProperty.call(e, t) && void 0 !== e[t]
            }

            function lG(e, t) {
                if (t.oneof) {
                    var n = e[t.oneof.localName];
                    return n.case === t.localName ? n.value : void 0
                }
                return e[t.localName]
            }

            function lj(e, t, n) {
                t.oneof ? e[t.oneof.localName] = {
                    case: t.localName,
                    value: n
                } : e[t.localName] = n
            }

            function lM(e) {
                var t = !0,
                    n = !1,
                    r = void 0;
                try {
                    for (var a, i = e.field[Symbol.iterator](); !(t = (a = i.next()).done); t = !0) {
                        var o = a.value;
                        lY(o, "jsonName") || (o.jsonName = lT(o.name))
                    }
                } catch (e) {
                    n = !0, r = e
                } finally {
                    try {
                        t || null == i.return || i.return()
                    } finally {
                        if (n) throw r
                    }
                }
                e.nestedType.forEach(lM)
            }

            function lz(e) {
                var t = "function" == typeof Symbol && Symbol.iterator,
                    n = t && e[t],
                    r = 0;
                if (n) return n.call(e);
                if (e && "number" == typeof e.length) return {
                    next: function() {
                        return e && r >= e.length && (e = void 0), {
                            value: e && e[r++],
                            done: !e
                        }
                    }
                };
                throw TypeError(t ? "Object is not iterable." : "Symbol.iterator is not defined.")
            }

            function lJ() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = (u = new Map, s = new Map, l = new Map, f = {}, t_(c = {
                    kind: "registry",
                    types: u,
                    extendees: s
                }, Symbol.iterator, function() {
                    return u.values()
                }), f.files = f.files || {}, f.files.get = function() {
                    return l.values()
                }, t_(c, "addFile", function(e, t, n) {
                    if (l.set(e.proto.name, e), !t) {
                        var r = !0,
                            a = !1,
                            i = void 0;
                        try {
                            for (var o, u = (function e(t) {
                                    var n, r, a, i, o, u, s, l, c, f, d, p, v;
                                    return r$(this, function(m) {
                                        switch (m.label) {
                                            case 0:
                                                switch (t.kind) {
                                                    case "file":
                                                        return [3, 1];
                                                    case "message":
                                                        return [3, 14]
                                                }
                                                return [3, 26];
                                            case 1:
                                                n = !0, r = !1, a = void 0, m.label = 2;
                                            case 2:
                                                m.trys.push([2, 8, 9, 10]), i = t.messages[Symbol.iterator](), m.label = 3;
                                            case 3:
                                                if (n = (o = i.next()).done) return [3, 7];
                                                return [4, u = o.value];
                                            case 4:
                                                return m.sent(), [5, lz(e(u))];
                                            case 5:
                                                m.sent(), m.label = 6;
                                            case 6:
                                                return n = !0, [3, 3];
                                            case 7:
                                                return [3, 10];
                                            case 8:
                                                return s = m.sent(), r = !0, a = s, [3, 10];
                                            case 9:
                                                try {
                                                    n || null == i.return || i.return()
                                                } finally {
                                                    if (r) throw a
                                                }
                                                return [7];
                                            case 10:
                                                return [5, lz(t.enums)];
                                            case 11:
                                                return m.sent(), [5, lz(t.services)];
                                            case 12:
                                                return m.sent(), [5, lz(t.extensions)];
                                            case 13:
                                                return m.sent(), [3, 26];
                                            case 14:
                                                l = !0, c = !1, f = void 0, m.label = 15;
                                            case 15:
                                                m.trys.push([15, 21, 22, 23]), d = t.nestedMessages[Symbol.iterator](), m.label = 16;
                                            case 16:
                                                if (l = (p = d.next()).done) return [3, 20];
                                                return [4, v = p.value];
                                            case 17:
                                                return m.sent(), [5, lz(e(v))];
                                            case 18:
                                                m.sent(), m.label = 19;
                                            case 19:
                                                return l = !0, [3, 16];
                                            case 20:
                                                return [3, 23];
                                            case 21:
                                                return s = m.sent(), c = !0, f = s, [3, 23];
                                            case 22:
                                                try {
                                                    l || null == d.return || d.return()
                                                } finally {
                                                    if (c) throw f
                                                }
                                                return [7];
                                            case 23:
                                                return [5, lz(t.nestedEnums)];
                                            case 24:
                                                return m.sent(), [5, lz(t.nestedExtensions)];
                                            case 25:
                                                return m.sent(), [3, 26];
                                            case 26:
                                                return [2]
                                        }
                                    })
                                })(e)[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                var s = o.value;
                                this.add(s)
                            }
                        } catch (e) {
                            a = !0, i = e
                        } finally {
                            try {
                                r || null == u.return || u.return()
                            } finally {
                                if (a) throw i
                            }
                        }
                    }
                    if (n) {
                        var c = !0,
                            f = !1,
                            d = void 0;
                        try {
                            for (var p, v = e.dependencies[Symbol.iterator](); !(c = (p = v.next()).done); c = !0) {
                                var m = p.value;
                                this.addFile(m, t, n)
                            }
                        } catch (e) {
                            f = !0, d = e
                        } finally {
                            try {
                                c || null == v.return || v.return()
                            } finally {
                                if (f) throw d
                            }
                        }
                    }
                }), t_(c, "add", function(e) {
                    if ("extension" == e.kind) {
                        var t = s.get(e.extendee.typeName);
                        t || s.set(e.extendee.typeName, t = new Map), t.set(e.number, e)
                    }
                    u.set(e.typeName, e)
                }), t_(c, "get", function(e) {
                    return u.get(e)
                }), t_(c, "getFile", function(e) {
                    return l.get(e)
                }), t_(c, "getMessage", function(e) {
                    var t = u.get(e);
                    return (null == t ? void 0 : t.kind) == "message" ? t : void 0
                }), t_(c, "getEnum", function(e) {
                    var t = u.get(e);
                    return (null == t ? void 0 : t.kind) == "enum" ? t : void 0
                }), t_(c, "getExtension", function(e) {
                    var t = u.get(e);
                    return (null == t ? void 0 : t.kind) == "extension" ? t : void 0
                }), t_(c, "getExtensionFor", function(e, t) {
                    var n;
                    return null == (n = s.get(e.typeName)) ? void 0 : n.get(t)
                }), t_(c, "getService", function(e) {
                    var t = u.get(e);
                    return (null == t ? void 0 : t.kind) == "service" ? t : void 0
                }), function(e, t) {
                    for (var n in t) {
                        var r = t[n];
                        r.configurable = r.enumerable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, n, r)
                    }
                    if (Object.getOwnPropertySymbols)
                        for (var a = Object.getOwnPropertySymbols(t), i = 0; i < a.length; i++) {
                            var o = a[i],
                                r = t[o];
                            r.configurable = r.enumerable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, o, r)
                        }
                }(c, f), c);
                if (!t.length) return r;
                if ("$typeName" in t[0] && "google.protobuf.FileDescriptorSet" == t[0].$typeName) {
                    var a = !0,
                        i = !1,
                        o = void 0;
                    try {
                        for (var u, s, l, c, f, d, p = t[0].file[Symbol.iterator](); !(a = (d = p.next()).done); a = !0) {
                            var v = d.value;
                            lH(v, r)
                        }
                    } catch (e) {
                        i = !0, o = e
                    } finally {
                        try {
                            a || null == p.return || p.return()
                        } finally {
                            if (i) throw o
                        }
                    }
                    return r
                }
                if ("$typeName" in t[0]) {
                    var m = t[0],
                        h = t[1],
                        y = new Set,
                        g = !0,
                        b = !1,
                        _ = void 0;
                    try {
                        for (var E, S = [m].concat(tr(function e(t) {
                                var n = [],
                                    a = !0,
                                    i = !1,
                                    o = void 0;
                                try {
                                    for (var u, s = t.dependency[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                                        var l = u.value;
                                        if (void 0 == r.getFile(l) && !y.has(l)) {
                                            var c = h(l);
                                            if (!c) throw Error("Unable to resolve ".concat(l, ", imported by ").concat(t.name));
                                            "kind" in c ? r.addFile(c, !1, !0) : (y.add(c.name), n.push(c))
                                        }
                                    }
                                } catch (e) {
                                    i = !0, o = e
                                } finally {
                                    try {
                                        a || null == s.return || s.return()
                                    } finally {
                                        if (i) throw o
                                    }
                                }
                                return n.concat.apply(n, tr(n.map(e)))
                            }(m))).reverse()[Symbol.iterator](); !(g = (E = S.next()).done); g = !0) {
                            var w = E.value;
                            lH(w, r)
                        }
                    } catch (e) {
                        b = !0, _ = e
                    } finally {
                        try {
                            g || null == S.return || S.return()
                        } finally {
                            if (b) throw _
                        }
                    }
                } else {
                    var T = !0,
                        I = !1,
                        N = void 0;
                    try {
                        for (var A, k = t[Symbol.iterator](); !(T = (A = k.next()).done); T = !0) {
                            var x = A.value,
                                R = !0,
                                O = !1,
                                V = void 0;
                            try {
                                for (var C, Z = x.files[Symbol.iterator](); !(R = (C = Z.next()).done); R = !0) {
                                    var L = C.value;
                                    r.addFile(L)
                                }
                            } catch (e) {
                                O = !0, V = e
                            } finally {
                                try {
                                    R || null == Z.return || Z.return()
                                } finally {
                                    if (O) throw V
                                }
                            }
                        }
                    } catch (e) {
                        I = !0, N = e
                    } finally {
                        try {
                            T || null == k.return || k.return()
                        } finally {
                            if (I) throw N
                        }
                    }
                }
                return r
            }
            var lK = {
                998: {
                    fieldPresence: 1,
                    enumType: 2,
                    repeatedFieldEncoding: 2,
                    utf8Validation: 3,
                    messageEncoding: 1,
                    jsonFormat: 2,
                    enforceNamingStyle: 2,
                    defaultSymbolVisibility: 1
                },
                999: {
                    fieldPresence: 2,
                    enumType: 1,
                    repeatedFieldEncoding: 1,
                    utf8Validation: 2,
                    messageEncoding: 1,
                    jsonFormat: 1,
                    enforceNamingStyle: 2,
                    defaultSymbolVisibility: 1
                },
                1e3: {
                    fieldPresence: 1,
                    enumType: 1,
                    repeatedFieldEncoding: 1,
                    utf8Validation: 2,
                    messageEncoding: 1,
                    jsonFormat: 1,
                    enforceNamingStyle: 2,
                    defaultSymbolVisibility: 1
                },
                1001: {
                    fieldPresence: 1,
                    enumType: 1,
                    repeatedFieldEncoding: 1,
                    utf8Validation: 2,
                    messageEncoding: 1,
                    jsonFormat: 1,
                    enforceNamingStyle: 1,
                    defaultSymbolVisibility: 2
                }
            };

            function lH(e, t) {
                var n = {
                        kind: "file",
                        proto: e,
                        deprecated: null != (f = null == (c = e.options) ? void 0 : c.deprecated) && f,
                        edition: function(e) {
                            switch (e.syntax) {
                                case "":
                                case "proto2":
                                    return 998;
                                case "proto3":
                                    return 999;
                                case "editions":
                                    if (9999 === e.edition) return 1001;
                                    if (e.edition in lK) return e.edition;
                                    throw Error("".concat(e.name, ": unsupported edition"));
                                default:
                                    throw Error("".concat(e.name, ': unsupported syntax "').concat(e.syntax, '"'))
                            }
                        }(e),
                        name: e.name.replace(/\.proto$/, ""),
                        dependencies: (s = e, l = t, s.dependency.map(function(e) {
                            var t = l.getFile(e);
                            if (!t) throw Error("Cannot find ".concat(e, ", imported by ").concat(s.name));
                            return t
                        })),
                        enums: [],
                        messages: [],
                        extensions: [],
                        services: [],
                        toString: function() {
                            return "file ".concat(e.name)
                        }
                    },
                    r = new Map,
                    a = {
                        get: function(e) {
                            return r.get(e)
                        },
                        add: function(e) {
                            var t;
                            l9((null == (t = e.proto.options) ? void 0 : t.mapEntry) === !0), r.set(e.typeName, e)
                        }
                    },
                    i = !0,
                    o = !1,
                    u = void 0;
                try {
                    for (var s, l, c, f, d, p = e.enumType[Symbol.iterator](); !(i = (d = p.next()).done); i = !0) {
                        var v = d.value;
                        l$(v, n, void 0, t)
                    }
                } catch (e) {
                    o = !0, u = e
                } finally {
                    try {
                        i || null == p.return || p.return()
                    } finally {
                        if (o) throw u
                    }
                }
                var m = !0,
                    h = !1,
                    y = void 0;
                try {
                    for (var g, b = e.messageType[Symbol.iterator](); !(m = (g = b.next()).done); m = !0) {
                        var _ = g.value;
                        ! function e(t, n, r, a, i) {
                            var o = {
                                kind: "message",
                                proto: t,
                                deprecated: null != (f = null == (c = t.options) ? void 0 : c.deprecated) && f,
                                file: n,
                                parent: r,
                                name: t.name,
                                typeName: l1(t, r, n),
                                fields: [],
                                field: {},
                                oneofs: [],
                                members: [],
                                nestedEnums: [],
                                nestedMessages: [],
                                nestedExtensions: [],
                                toString: function() {
                                    return "message ".concat(this.typeName)
                                }
                            };
                            (null == (d = t.options) ? void 0 : d.mapEntry) === !0 ? i.add(o) : ((null != (p = null == r ? void 0 : r.nestedMessages) ? p : n.messages).push(o), a.add(o));
                            var u = !0,
                                s = !1,
                                l = void 0;
                            try {
                                for (var c, f, d, p, v, m = t.enumType[Symbol.iterator](); !(u = (v = m.next()).done); u = !0) {
                                    var h = v.value;
                                    l$(h, n, o, a)
                                }
                            } catch (e) {
                                s = !0, l = e
                            } finally {
                                try {
                                    u || null == m.return || m.return()
                                } finally {
                                    if (s) throw l
                                }
                            }
                            var y = !0,
                                g = !1,
                                b = void 0;
                            try {
                                for (var _, E = t.nestedType[Symbol.iterator](); !(y = (_ = E.next()).done); y = !0) {
                                    var S = _.value;
                                    e(S, n, o, a, i)
                                }
                            } catch (e) {
                                g = !0, b = e
                            } finally {
                                try {
                                    y || null == E.return || E.return()
                                } finally {
                                    if (g) throw b
                                }
                            }
                        }(_, n, void 0, t, a)
                    }
                } catch (e) {
                    h = !0, y = e
                } finally {
                    try {
                        m || null == b.return || b.return()
                    } finally {
                        if (h) throw y
                    }
                }
                var E = !0,
                    S = !1,
                    w = void 0;
                try {
                    for (var T, I = e.service[Symbol.iterator](); !(E = (T = I.next()).done); E = !0) {
                        var N = T.value;
                        ! function(e, t, n) {
                            var r = {
                                kind: "service",
                                proto: e,
                                deprecated: null != (s = null == (u = e.options) ? void 0 : u.deprecated) && s,
                                file: t,
                                name: e.name,
                                typeName: l1(e, void 0, t),
                                methods: [],
                                method: {},
                                toString: function() {
                                    return "service ".concat(this.typeName)
                                }
                            };
                            t.services.push(r), n.add(r);
                            var a = !0,
                                i = !1,
                                o = void 0;
                            try {
                                for (var u, s, l, c = e.method[Symbol.iterator](); !(a = (l = c.next()).done); a = !0) {
                                    var f = l.value,
                                        d = function(e, t, n) {
                                            var r, a, i, o, u = e.clientStreaming && e.serverStreaming ? "bidi_streaming" : e.clientStreaming ? "client_streaming" : e.serverStreaming ? "server_streaming" : "unary",
                                                s = n.getMessage(l2(e.inputType)),
                                                l = n.getMessage(l2(e.outputType));
                                            l9(s, "invalid MethodDescriptorProto: input_type ".concat(e.inputType, " not found")), l9(l, "invalid MethodDescriptorProto: output_type ".concat(e.inputType, " not found"));
                                            var c = e.name;
                                            return {
                                                kind: "rpc",
                                                proto: e,
                                                deprecated: null != (a = null == (r = e.options) ? void 0 : r.deprecated) && a,
                                                parent: t,
                                                name: c,
                                                localName: lN(c.length ? lN(c[0].toLowerCase() + c.substring(1)) : c),
                                                methodKind: u,
                                                input: s,
                                                output: l,
                                                idempotency: null != (o = null == (i = e.options) ? void 0 : i.idempotencyLevel) ? o : 0,
                                                toString: function() {
                                                    return "rpc ".concat(t.typeName, ".").concat(c)
                                                }
                                            }
                                        }(f, r, n);
                                    r.methods.push(d), r.method[d.localName] = d
                                }
                            } catch (e) {
                                i = !0, o = e
                            } finally {
                                try {
                                    a || null == c.return || c.return()
                                } finally {
                                    if (i) throw o
                                }
                            }
                        }(N, n, t)
                    }
                } catch (e) {
                    S = !0, w = e
                } finally {
                    try {
                        E || null == I.return || I.return()
                    } finally {
                        if (S) throw w
                    }
                }
                lQ(n, t);
                var A = !0,
                    k = !1,
                    x = void 0;
                try {
                    for (var R, O = r.values()[Symbol.iterator](); !(A = (R = O.next()).done); A = !0) {
                        var V = R.value;
                        lq(V, t, a)
                    }
                } catch (e) {
                    k = !0, x = e
                } finally {
                    try {
                        A || null == O.return || O.return()
                    } finally {
                        if (k) throw x
                    }
                }
                var C = !0,
                    Z = !1,
                    L = void 0;
                try {
                    for (var B, F = n.messages[Symbol.iterator](); !(C = (B = F.next()).done); C = !0) {
                        var P = B.value;
                        lq(P, t, a), lQ(P, t)
                    }
                } catch (e) {
                    Z = !0, L = e
                } finally {
                    try {
                        C || null == F.return || F.return()
                    } finally {
                        if (Z) throw L
                    }
                }
                t.addFile(n, !0)
            }

            function lQ(e, t) {
                switch (e.kind) {
                    case "file":
                        var n = !0,
                            r = !1,
                            a = void 0;
                        try {
                            for (var i, o = e.proto.extension[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                var u = i.value,
                                    s = l0(u, e, t);
                                e.extensions.push(s), t.add(s)
                            }
                        } catch (e) {
                            r = !0, a = e
                        } finally {
                            try {
                                n || null == o.return || o.return()
                            } finally {
                                if (r) throw a
                            }
                        }
                        break;
                    case "message":
                        var l = !0,
                            c = !1,
                            f = void 0;
                        try {
                            for (var d, p = e.proto.extension[Symbol.iterator](); !(l = (d = p.next()).done); l = !0) {
                                var v = d.value,
                                    m = l0(v, e, t);
                                e.nestedExtensions.push(m), t.add(m)
                            }
                        } catch (e) {
                            c = !0, f = e
                        } finally {
                            try {
                                l || null == p.return || p.return()
                            } finally {
                                if (c) throw f
                            }
                        }
                        var h = !0,
                            y = !1,
                            g = void 0;
                        try {
                            for (var b, _ = e.nestedMessages[Symbol.iterator](); !(h = (b = _.next()).done); h = !0) {
                                var E = b.value;
                                lQ(E, t)
                            }
                        } catch (e) {
                            y = !0, g = e
                        } finally {
                            try {
                                h || null == _.return || _.return()
                            } finally {
                                if (y) throw g
                            }
                        }
                }
            }

            function lq(e, t, n) {
                var r = e.proto.oneofDecl.map(function(t) {
                        var n, r;
                        return {
                            kind: "oneof",
                            proto: n = t,
                            deprecated: !1,
                            parent: r = e,
                            fields: [],
                            name: n.name,
                            localName: lN(lT(n.name)),
                            toString: function() {
                                return "oneof ".concat(r.typeName, ".").concat(this.name)
                            }
                        }
                    }),
                    a = new Set,
                    i = !0,
                    o = !1,
                    u = void 0;
                try {
                    for (var s, l = e.proto.field[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var c = s.value,
                            f = function(e, t) {
                                if (lY(e, "oneofIndex") && !e.proto3Optional) {
                                    var n = t[e.oneofIndex];
                                    return l9(n, "invalid FieldDescriptorProto: oneof #".concat(e.oneofIndex, " for field #").concat(e.number, " not found")), n
                                }
                            }(c, r),
                            d = l0(c, e, t, f, n);
                        e.fields.push(d), e.field[d.localName] = d, void 0 === f ? e.members.push(d) : (f.fields.push(d), a.has(f) || (a.add(f), e.members.push(f)))
                    }
                } catch (e) {
                    o = !0, u = e
                } finally {
                    try {
                        i || null == l.return || l.return()
                    } finally {
                        if (o) throw u
                    }
                }
                var p = !0,
                    v = !1,
                    m = void 0;
                try {
                    for (var h, y = r.filter(function(e) {
                            return a.has(e)
                        })[Symbol.iterator](); !(p = (h = y.next()).done); p = !0) {
                        var g = h.value;
                        e.oneofs.push(g)
                    }
                } catch (e) {
                    v = !0, m = e
                } finally {
                    try {
                        p || null == y.return || y.return()
                    } finally {
                        if (v) throw m
                    }
                }
                var b = !0,
                    _ = !1,
                    E = void 0;
                try {
                    for (var S, w = e.nestedMessages[Symbol.iterator](); !(b = (S = w.next()).done); b = !0) {
                        var T = S.value;
                        lq(T, t, n)
                    }
                } catch (e) {
                    _ = !0, E = e
                } finally {
                    try {
                        b || null == w.return || w.return()
                    } finally {
                        if (_) throw E
                    }
                }
            }

            function l$(e, t, n, r) {
                var a = function(e, t) {
                        var n = ((o = e).substring(0, 1) + o.substring(1).replace(/[A-Z]/g, function(e) {
                                return "_" + e
                            })).toLowerCase() + "_",
                            r = !0,
                            a = !1,
                            i = void 0;
                        try {
                            for (var o, u, s = t[Symbol.iterator](); !(r = (u = s.next()).done); r = !0) {
                                var l = u.value;
                                if (!l.name.toLowerCase().startsWith(n)) return;
                                var c = l.name.substring(n.length);
                                if (0 == c.length || /^\d/.test(c)) return
                            }
                        } catch (e) {
                            a = !0, i = e
                        } finally {
                            try {
                                r || null == s.return || s.return()
                            } finally {
                                if (a) throw i
                            }
                        }
                        return n
                    }(e.name, e.value),
                    i = {
                        kind: "enum",
                        proto: e,
                        deprecated: null != (d = null == (f = e.options) ? void 0 : f.deprecated) && d,
                        file: t,
                        parent: n,
                        open: !0,
                        name: e.name,
                        typeName: l1(e, n, t),
                        value: {},
                        values: [],
                        sharedPrefix: a,
                        toString: function() {
                            return "enum ".concat(this.typeName)
                        }
                    };
                i.open = 1 == l5("enumType", {
                    proto: (l = i).proto,
                    parent: null != (c = l.parent) ? c : l.file
                }), r.add(i);
                var o = !0,
                    u = !1,
                    s = void 0;
                try {
                    for (var l, c, f, d, p, v, m, h, y = e.value[Symbol.iterator](); !(o = (h = y.next()).done); o = !0) ! function() {
                        var e = h.value,
                            t = e.name;
                        i.values.push(i.value[e.number] = {
                            kind: "enum_value",
                            proto: e,
                            deprecated: null != (v = null == (p = e.options) ? void 0 : p.deprecated) && v,
                            parent: i,
                            name: t,
                            localName: lN(void 0 == a ? t : t.substring(a.length)),
                            number: e.number,
                            toString: function() {
                                return "enum value ".concat(i.typeName, ".").concat(t)
                            }
                        })
                    }()
                } catch (e) {
                    u = !0, s = e
                } finally {
                    try {
                        o || null == y.return || y.return()
                    } finally {
                        if (u) throw s
                    }
                }(null != (m = null == n ? void 0 : n.nestedEnums) ? m : t.enums).push(i)
            }

            function l0(e, t, n, r, a) {
                var i, o, u, s = void 0 === a,
                    l = {
                        kind: "field",
                        proto: e,
                        deprecated: null != (o = null == (i = e.options) ? void 0 : i.deprecated) && o,
                        name: e.name,
                        number: e.number,
                        scalar: void 0,
                        message: void 0,
                        enum: void 0,
                        presence: function(e, t, n, r) {
                            if (2 == e.label) return 3;
                            if (3 == e.label) return 2;
                            if (t || e.proto3Optional || n) return 1;
                            var a = l5("fieldPresence", {
                                proto: e,
                                parent: r
                            });
                            return 2 == a && (11 == e.type || 10 == e.type) ? 1 : a
                        }(e, r, s, t),
                        utf8Validation: 2 == l5("utf8Validation", {
                            proto: e,
                            parent: t
                        }),
                        listKind: void 0,
                        mapKind: void 0,
                        mapKey: void 0,
                        delimitedEncoding: void 0,
                        packed: void 0,
                        longAsString: !1,
                        getDefaultValue: void 0
                    };
                if (s) {
                    var c = "file" == t.kind ? t : t.file,
                        f = "file" == t.kind ? void 0 : t,
                        d = l1(e, f, c);
                    l.kind = "extension", l.file = c, l.parent = f, l.oneof = void 0, l.typeName = d, l.jsonName = "[".concat(d, "]"), l.toString = function() {
                        return "extension ".concat(d)
                    };
                    var p = n.getMessage(l2(e.extendee));
                    l9(p, "invalid FieldDescriptorProto: extendee ".concat(e.extendee, " not found")), l.extendee = p
                } else l9("message" == t.kind), l.parent = t, l.oneof = r, l.localName = r ? lT(e.name) : lN(lT(e.name)), l.jsonName = e.jsonName, l.toString = function() {
                    return "field ".concat(t.typeName, ".").concat(e.name)
                };
                var v = e.label,
                    m = e.type,
                    h = null == (u = e.options) ? void 0 : u.jstype;
                if (3 === v) {
                    var y = 11 == m ? null == a ? void 0 : a.get(l2(e.typeName)) : void 0;
                    if (y) {
                        l.fieldKind = "map";
                        var g, b, _, E = (b = (g = y).fields.find(function(e) {
                                return 1 === e.number
                            }), _ = g.fields.find(function(e) {
                                return 2 === e.number
                            }), l9(b && "scalar" == b.fieldKind && b.scalar != eZ.BYTES && b.scalar != eZ.FLOAT && b.scalar != eZ.DOUBLE && _ && "list" != _.fieldKind && "map" != _.fieldKind), {
                                key: b,
                                value: _
                            }),
                            S = E.key,
                            w = E.value;
                        return l.mapKey = S.scalar, l.mapKind = w.fieldKind, l.message = w.message, l.delimitedEncoding = !1, l.enum = w.enum, l.scalar = w.scalar, l
                    }
                    switch (l.fieldKind = "list", m) {
                        case 11:
                        case 10:
                            l.listKind = "message", l.message = n.getMessage(l2(e.typeName)), l9(l.message), l.delimitedEncoding = l3(e, t);
                            break;
                        case 14:
                            l.listKind = "enum", l.enum = n.getEnum(l2(e.typeName)), l9(l.enum);
                            break;
                        default:
                            l.listKind = "scalar", l.scalar = m, l.longAsString = 1 == h
                    }
                    return l.packed = function(e, t) {
                        if (3 != e.label) return !1;
                        switch (e.type) {
                            case 9:
                            case 12:
                            case 10:
                            case 11:
                                return !1
                        }
                        var n = e.options;
                        return n && lY(n, "packed") ? n.packed : 1 == l5("repeatedFieldEncoding", {
                            proto: e,
                            parent: t
                        })
                    }(e, t), l
                }
                switch (m) {
                    case 11:
                    case 10:
                        l.fieldKind = "message", l.message = n.getMessage(l2(e.typeName)), l9(l.message, "invalid FieldDescriptorProto: type_name ".concat(e.typeName, " not found")), l.delimitedEncoding = l3(e, t), l.getDefaultValue = function() {};
                        break;
                    case 14:
                        var T = n.getEnum(l2(e.typeName));
                        l9(void 0 !== T, "invalid FieldDescriptorProto: type_name ".concat(e.typeName, " not found")), l.fieldKind = "enum", l.enum = n.getEnum(l2(e.typeName)), l.getDefaultValue = function() {
                            return lY(e, "defaultValue") ? function(e, t) {
                                var n = e.values.find(function(e) {
                                    return e.name === t
                                });
                                if (!n) throw Error("cannot parse ".concat(e, " default value: ").concat(t));
                                return n.number
                            }(T, e.defaultValue) : void 0
                        };
                        break;
                    default:
                        l.fieldKind = "scalar", l.scalar = m, l.longAsString = 1 == h, l.getDefaultValue = function() {
                            return lY(e, "defaultValue") ? function(e, t) {
                                switch (e) {
                                    case eZ.STRING:
                                        return t;
                                    case eZ.BYTES:
                                        var n = function(e) {
                                            for (var t = [], n = {
                                                    tail: e,
                                                    c: "",
                                                    next: function() {
                                                        return 0 != this.tail.length && (this.c = this.tail[0], this.tail = this.tail.substring(1), !0)
                                                    },
                                                    take: function(e) {
                                                        if (this.tail.length >= e) {
                                                            var t = this.tail.substring(0, e);
                                                            return this.tail = this.tail.substring(e), t
                                                        }
                                                        return !1
                                                    }
                                                }; n.next();)
                                                if ("\\" === n.c) {
                                                    if (n.next()) switch (n.c) {
                                                        case "\\":
                                                            t.push(n.c.charCodeAt(0));
                                                            break;
                                                        case "b":
                                                            t.push(8);
                                                            break;
                                                        case "f":
                                                            t.push(12);
                                                            break;
                                                        case "n":
                                                            t.push(10);
                                                            break;
                                                        case "r":
                                                            t.push(13);
                                                            break;
                                                        case "t":
                                                            t.push(9);
                                                            break;
                                                        case "v":
                                                            t.push(11);
                                                            break;
                                                        case "0":
                                                        case "1":
                                                        case "2":
                                                        case "3":
                                                        case "4":
                                                        case "5":
                                                        case "6":
                                                        case "7":
                                                            var r = n.c,
                                                                a = n.take(2);
                                                            if (!1 === a) return !1;
                                                            var i = parseInt(r + a, 8);
                                                            if (Number.isNaN(i)) return !1;
                                                            t.push(i);
                                                            break;
                                                        case "x":
                                                            var o = n.c,
                                                                u = n.take(2);
                                                            if (!1 === u) return !1;
                                                            var s = parseInt(o + u, 16);
                                                            if (Number.isNaN(s)) return !1;
                                                            t.push(s);
                                                            break;
                                                        case "u":
                                                            var l = n.c,
                                                                c = n.take(4);
                                                            if (!1 === c) return !1;
                                                            var f = parseInt(l + c, 16);
                                                            if (Number.isNaN(f)) return !1;
                                                            var d = new Uint8Array(4);
                                                            new DataView(d.buffer).setInt32(0, f, !0), t.push(d[0], d[1], d[2], d[3]);
                                                            break;
                                                        case "U":
                                                            var p = n.c,
                                                                v = n.take(8);
                                                            if (!1 === v) return !1;
                                                            var m = lF.uEnc(p + v),
                                                                h = new Uint8Array(8),
                                                                y = new DataView(h.buffer);
                                                            y.setInt32(0, m.lo, !0), y.setInt32(4, m.hi, !0), t.push(h[0], h[1], h[2], h[3], h[4], h[5], h[6], h[7])
                                                    }
                                                } else t.push(n.c.charCodeAt(0));
                                            return new Uint8Array(t)
                                        }(t);
                                        if (!1 === n) throw Error("cannot parse ".concat(eZ[e], " default value: ").concat(t));
                                        return n;
                                    case eZ.INT64:
                                    case eZ.SFIXED64:
                                    case eZ.SINT64:
                                        return lF.parse(t);
                                    case eZ.UINT64:
                                    case eZ.FIXED64:
                                        return lF.uParse(t);
                                    case eZ.DOUBLE:
                                    case eZ.FLOAT:
                                        switch (t) {
                                            case "inf":
                                                return 1 / 0;
                                            case "-inf":
                                                return -1 / 0;
                                            case "nan":
                                                return NaN;
                                            default:
                                                return parseFloat(t)
                                        }
                                    case eZ.BOOL:
                                        return "true" === t;
                                    case eZ.INT32:
                                    case eZ.UINT32:
                                    case eZ.SINT32:
                                    case eZ.FIXED32:
                                    case eZ.SFIXED32:
                                        return parseInt(t, 10)
                                }
                            }(m, e.defaultValue) : void 0
                        }
                }
                return l
            }

            function l1(e, t, n) {
                return t ? "".concat(t.typeName, ".").concat(e.name) : n.proto.package.length > 0 ? "".concat(n.proto.package, ".").concat(e.name) : "".concat(e.name)
            }

            function l2(e) {
                return e.startsWith(".") ? e.substring(1) : e
            }

            function l3(e, t) {
                return 10 == e.type || 2 == l5("messageEncoding", {
                    proto: e,
                    parent: t
                })
            }

            function l5(e, t) {
                var n, r, a = null == (n = t.proto.options) ? void 0 : n.features;
                if (a) {
                    var i = a[e];
                    if (0 != i) return i
                }
                if ("kind" in t) {
                    if ("message" == t.kind) return l5(e, null != (r = t.parent) ? r : t.file);
                    var o = lK[t.edition];
                    if (!o) throw Error("feature default for edition ".concat(t.edition, " not found"));
                    return o[e]
                }
                return l5(e, t.parent)
            }

            function l9(e, t) {
                if (!e) throw Error(t)
            }

            function l4(e) {
                var t, n, r, a, i, o, u, s;
                return Object.assign(Object.create({
                    visibility: 0
                }), {
                    $typeName: "google.protobuf.DescriptorProto",
                    name: e.name,
                    field: null != (n = null == (t = e.field) ? void 0 : t.map(l8)) ? n : [],
                    extension: [],
                    nestedType: null != (a = null == (r = e.nestedType) ? void 0 : r.map(l4)) ? a : [],
                    enumType: null != (o = null == (i = e.enumType) ? void 0 : i.map(l6)) ? o : [],
                    extensionRange: null != (s = null == (u = e.extensionRange) ? void 0 : u.map(function(e) {
                        return Object.assign({
                            $typeName: "google.protobuf.DescriptorProto.ExtensionRange"
                        }, e)
                    })) ? s : [],
                    oneofDecl: [],
                    reservedRange: [],
                    reservedName: []
                })
            }

            function l8(e) {
                var t, n, r, a;
                return Object.assign(Object.create({
                    label: 1,
                    typeName: "",
                    extendee: "",
                    defaultValue: "",
                    oneofIndex: 0,
                    jsonName: "",
                    proto3Optional: !1
                }), Object.assign(Object.assign({
                    $typeName: "google.protobuf.FieldDescriptorProto"
                }, e), {
                    options: e.options ? (t = e.options, Object.assign(Object.create({
                        ctype: 0,
                        packed: !1,
                        jstype: 0,
                        lazy: !1,
                        unverifiedLazy: !1,
                        deprecated: !1,
                        weak: !1,
                        debugRedact: !1,
                        retention: 0
                    }), Object.assign(Object.assign({
                        $typeName: "google.protobuf.FieldOptions"
                    }, t), {
                        targets: null != (n = t.targets) ? n : [],
                        editionDefaults: null != (a = null == (r = t.editionDefaults) ? void 0 : r.map(function(e) {
                            return Object.assign({
                                $typeName: "google.protobuf.FieldOptions.EditionDefault"
                            }, e)
                        })) ? a : [],
                        uninterpretedOption: []
                    }))) : void 0
                }))
            }

            function l6(e) {
                return Object.assign(Object.create({
                    visibility: 0
                }), {
                    $typeName: "google.protobuf.EnumDescriptorProto",
                    name: e.name,
                    reservedName: [],
                    reservedRange: [],
                    value: e.value.map(function(e) {
                        return Object.assign({
                            $typeName: "google.protobuf.EnumValueDescriptorProto"
                        }, e)
                    })
                })
            }

            function l7(e, t) {
                for (var n = arguments.length, r = Array(n > 2 ? n - 2 : 0), a = 2; a < n; a++) r[a - 2] = arguments[a];
                return r.reduce(function(e, t) {
                    return e.nestedMessages[t]
                }, e.messages[t])
            }
            var ce = ((i = {
                    name: "google/protobuf/descriptor.proto",
                    package: "google.protobuf",
                    messageType: [{
                        name: "FileDescriptorSet",
                        field: [{
                            name: "file",
                            number: 1,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FileDescriptorProto"
                        }],
                        extensionRange: [{
                            start: 536e6,
                            end: 0x1ff2b601
                        }]
                    }, {
                        name: "FileDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "package",
                            number: 2,
                            type: 9,
                            label: 1
                        }, {
                            name: "dependency",
                            number: 3,
                            type: 9,
                            label: 3
                        }, {
                            name: "public_dependency",
                            number: 10,
                            type: 5,
                            label: 3
                        }, {
                            name: "weak_dependency",
                            number: 11,
                            type: 5,
                            label: 3
                        }, {
                            name: "option_dependency",
                            number: 15,
                            type: 9,
                            label: 3
                        }, {
                            name: "message_type",
                            number: 4,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.DescriptorProto"
                        }, {
                            name: "enum_type",
                            number: 5,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.EnumDescriptorProto"
                        }, {
                            name: "service",
                            number: 6,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.ServiceDescriptorProto"
                        }, {
                            name: "extension",
                            number: 7,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FieldDescriptorProto"
                        }, {
                            name: "options",
                            number: 8,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FileOptions"
                        }, {
                            name: "source_code_info",
                            number: 9,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.SourceCodeInfo"
                        }, {
                            name: "syntax",
                            number: 12,
                            type: 9,
                            label: 1
                        }, {
                            name: "edition",
                            number: 14,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.Edition"
                        }]
                    }, {
                        name: "DescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "field",
                            number: 2,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FieldDescriptorProto"
                        }, {
                            name: "extension",
                            number: 6,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FieldDescriptorProto"
                        }, {
                            name: "nested_type",
                            number: 3,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.DescriptorProto"
                        }, {
                            name: "enum_type",
                            number: 4,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.EnumDescriptorProto"
                        }, {
                            name: "extension_range",
                            number: 5,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.DescriptorProto.ExtensionRange"
                        }, {
                            name: "oneof_decl",
                            number: 8,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.OneofDescriptorProto"
                        }, {
                            name: "options",
                            number: 7,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.MessageOptions"
                        }, {
                            name: "reserved_range",
                            number: 9,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.DescriptorProto.ReservedRange"
                        }, {
                            name: "reserved_name",
                            number: 10,
                            type: 9,
                            label: 3
                        }, {
                            name: "visibility",
                            number: 11,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.SymbolVisibility"
                        }],
                        nestedType: [{
                            name: "ExtensionRange",
                            field: [{
                                name: "start",
                                number: 1,
                                type: 5,
                                label: 1
                            }, {
                                name: "end",
                                number: 2,
                                type: 5,
                                label: 1
                            }, {
                                name: "options",
                                number: 3,
                                type: 11,
                                label: 1,
                                typeName: ".google.protobuf.ExtensionRangeOptions"
                            }]
                        }, {
                            name: "ReservedRange",
                            field: [{
                                name: "start",
                                number: 1,
                                type: 5,
                                label: 1
                            }, {
                                name: "end",
                                number: 2,
                                type: 5,
                                label: 1
                            }]
                        }]
                    }, {
                        name: "ExtensionRangeOptions",
                        field: [{
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }, {
                            name: "declaration",
                            number: 2,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.ExtensionRangeOptions.Declaration",
                            options: {
                                retention: 2
                            }
                        }, {
                            name: "features",
                            number: 50,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "verification",
                            number: 3,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.ExtensionRangeOptions.VerificationState",
                            defaultValue: "UNVERIFIED",
                            options: {
                                retention: 2
                            }
                        }],
                        nestedType: [{
                            name: "Declaration",
                            field: [{
                                name: "number",
                                number: 1,
                                type: 5,
                                label: 1
                            }, {
                                name: "full_name",
                                number: 2,
                                type: 9,
                                label: 1
                            }, {
                                name: "type",
                                number: 3,
                                type: 9,
                                label: 1
                            }, {
                                name: "reserved",
                                number: 5,
                                type: 8,
                                label: 1
                            }, {
                                name: "repeated",
                                number: 6,
                                type: 8,
                                label: 1
                            }]
                        }],
                        enumType: [{
                            name: "VerificationState",
                            value: [{
                                name: "DECLARATION",
                                number: 0
                            }, {
                                name: "UNVERIFIED",
                                number: 1
                            }]
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "FieldDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "number",
                            number: 3,
                            type: 5,
                            label: 1
                        }, {
                            name: "label",
                            number: 4,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FieldDescriptorProto.Label"
                        }, {
                            name: "type",
                            number: 5,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FieldDescriptorProto.Type"
                        }, {
                            name: "type_name",
                            number: 6,
                            type: 9,
                            label: 1
                        }, {
                            name: "extendee",
                            number: 2,
                            type: 9,
                            label: 1
                        }, {
                            name: "default_value",
                            number: 7,
                            type: 9,
                            label: 1
                        }, {
                            name: "oneof_index",
                            number: 9,
                            type: 5,
                            label: 1
                        }, {
                            name: "json_name",
                            number: 10,
                            type: 9,
                            label: 1
                        }, {
                            name: "options",
                            number: 8,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions"
                        }, {
                            name: "proto3_optional",
                            number: 17,
                            type: 8,
                            label: 1
                        }],
                        enumType: [{
                            name: "Type",
                            value: [{
                                name: "TYPE_DOUBLE",
                                number: 1
                            }, {
                                name: "TYPE_FLOAT",
                                number: 2
                            }, {
                                name: "TYPE_INT64",
                                number: 3
                            }, {
                                name: "TYPE_UINT64",
                                number: 4
                            }, {
                                name: "TYPE_INT32",
                                number: 5
                            }, {
                                name: "TYPE_FIXED64",
                                number: 6
                            }, {
                                name: "TYPE_FIXED32",
                                number: 7
                            }, {
                                name: "TYPE_BOOL",
                                number: 8
                            }, {
                                name: "TYPE_STRING",
                                number: 9
                            }, {
                                name: "TYPE_GROUP",
                                number: 10
                            }, {
                                name: "TYPE_MESSAGE",
                                number: 11
                            }, {
                                name: "TYPE_BYTES",
                                number: 12
                            }, {
                                name: "TYPE_UINT32",
                                number: 13
                            }, {
                                name: "TYPE_ENUM",
                                number: 14
                            }, {
                                name: "TYPE_SFIXED32",
                                number: 15
                            }, {
                                name: "TYPE_SFIXED64",
                                number: 16
                            }, {
                                name: "TYPE_SINT32",
                                number: 17
                            }, {
                                name: "TYPE_SINT64",
                                number: 18
                            }]
                        }, {
                            name: "Label",
                            value: [{
                                name: "LABEL_OPTIONAL",
                                number: 1
                            }, {
                                name: "LABEL_REPEATED",
                                number: 3
                            }, {
                                name: "LABEL_REQUIRED",
                                number: 2
                            }]
                        }]
                    }, {
                        name: "OneofDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "options",
                            number: 2,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.OneofOptions"
                        }]
                    }, {
                        name: "EnumDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "value",
                            number: 2,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.EnumValueDescriptorProto"
                        }, {
                            name: "options",
                            number: 3,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.EnumOptions"
                        }, {
                            name: "reserved_range",
                            number: 4,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.EnumDescriptorProto.EnumReservedRange"
                        }, {
                            name: "reserved_name",
                            number: 5,
                            type: 9,
                            label: 3
                        }, {
                            name: "visibility",
                            number: 6,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.SymbolVisibility"
                        }],
                        nestedType: [{
                            name: "EnumReservedRange",
                            field: [{
                                name: "start",
                                number: 1,
                                type: 5,
                                label: 1
                            }, {
                                name: "end",
                                number: 2,
                                type: 5,
                                label: 1
                            }]
                        }]
                    }, {
                        name: "EnumValueDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "number",
                            number: 2,
                            type: 5,
                            label: 1
                        }, {
                            name: "options",
                            number: 3,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.EnumValueOptions"
                        }]
                    }, {
                        name: "ServiceDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "method",
                            number: 2,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.MethodDescriptorProto"
                        }, {
                            name: "options",
                            number: 3,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.ServiceOptions"
                        }]
                    }, {
                        name: "MethodDescriptorProto",
                        field: [{
                            name: "name",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "input_type",
                            number: 2,
                            type: 9,
                            label: 1
                        }, {
                            name: "output_type",
                            number: 3,
                            type: 9,
                            label: 1
                        }, {
                            name: "options",
                            number: 4,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.MethodOptions"
                        }, {
                            name: "client_streaming",
                            number: 5,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "server_streaming",
                            number: 6,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }]
                    }, {
                        name: "FileOptions",
                        field: [{
                            name: "java_package",
                            number: 1,
                            type: 9,
                            label: 1
                        }, {
                            name: "java_outer_classname",
                            number: 8,
                            type: 9,
                            label: 1
                        }, {
                            name: "java_multiple_files",
                            number: 10,
                            type: 8,
                            label: 1,
                            defaultValue: "false",
                            options: {}
                        }, {
                            name: "java_generate_equals_and_hash",
                            number: 20,
                            type: 8,
                            label: 1,
                            options: {
                                deprecated: !0
                            }
                        }, {
                            name: "java_string_check_utf8",
                            number: 27,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "optimize_for",
                            number: 9,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FileOptions.OptimizeMode",
                            defaultValue: "SPEED"
                        }, {
                            name: "go_package",
                            number: 11,
                            type: 9,
                            label: 1
                        }, {
                            name: "cc_generic_services",
                            number: 16,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "java_generic_services",
                            number: 17,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "py_generic_services",
                            number: 18,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "deprecated",
                            number: 23,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "cc_enable_arenas",
                            number: 31,
                            type: 8,
                            label: 1,
                            defaultValue: "true"
                        }, {
                            name: "objc_class_prefix",
                            number: 36,
                            type: 9,
                            label: 1
                        }, {
                            name: "csharp_namespace",
                            number: 37,
                            type: 9,
                            label: 1
                        }, {
                            name: "swift_prefix",
                            number: 39,
                            type: 9,
                            label: 1
                        }, {
                            name: "php_class_prefix",
                            number: 40,
                            type: 9,
                            label: 1
                        }, {
                            name: "php_namespace",
                            number: 41,
                            type: 9,
                            label: 1
                        }, {
                            name: "php_metadata_namespace",
                            number: 44,
                            type: 9,
                            label: 1
                        }, {
                            name: "ruby_package",
                            number: 45,
                            type: 9,
                            label: 1
                        }, {
                            name: "features",
                            number: 50,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        enumType: [{
                            name: "OptimizeMode",
                            value: [{
                                name: "SPEED",
                                number: 1
                            }, {
                                name: "CODE_SIZE",
                                number: 2
                            }, {
                                name: "LITE_RUNTIME",
                                number: 3
                            }]
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "MessageOptions",
                        field: [{
                            name: "message_set_wire_format",
                            number: 1,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "no_standard_descriptor_accessor",
                            number: 2,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "deprecated",
                            number: 3,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "map_entry",
                            number: 7,
                            type: 8,
                            label: 1
                        }, {
                            name: "deprecated_legacy_json_field_conflicts",
                            number: 11,
                            type: 8,
                            label: 1,
                            options: {
                                deprecated: !0
                            }
                        }, {
                            name: "features",
                            number: 12,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "FieldOptions",
                        field: [{
                            name: "ctype",
                            number: 1,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions.CType",
                            defaultValue: "STRING"
                        }, {
                            name: "packed",
                            number: 2,
                            type: 8,
                            label: 1
                        }, {
                            name: "jstype",
                            number: 6,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions.JSType",
                            defaultValue: "JS_NORMAL"
                        }, {
                            name: "lazy",
                            number: 5,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "unverified_lazy",
                            number: 15,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "deprecated",
                            number: 3,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "weak",
                            number: 10,
                            type: 8,
                            label: 1,
                            defaultValue: "false",
                            options: {
                                deprecated: !0
                            }
                        }, {
                            name: "debug_redact",
                            number: 16,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "retention",
                            number: 17,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions.OptionRetention"
                        }, {
                            name: "targets",
                            number: 19,
                            type: 14,
                            label: 3,
                            typeName: ".google.protobuf.FieldOptions.OptionTargetType"
                        }, {
                            name: "edition_defaults",
                            number: 20,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FieldOptions.EditionDefault"
                        }, {
                            name: "features",
                            number: 21,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "feature_support",
                            number: 22,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions.FeatureSupport"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        nestedType: [{
                            name: "EditionDefault",
                            field: [{
                                name: "edition",
                                number: 3,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.Edition"
                            }, {
                                name: "value",
                                number: 2,
                                type: 9,
                                label: 1
                            }]
                        }, {
                            name: "FeatureSupport",
                            field: [{
                                name: "edition_introduced",
                                number: 1,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.Edition"
                            }, {
                                name: "edition_deprecated",
                                number: 2,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.Edition"
                            }, {
                                name: "deprecation_warning",
                                number: 3,
                                type: 9,
                                label: 1
                            }, {
                                name: "edition_removed",
                                number: 4,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.Edition"
                            }, {
                                name: "removal_error",
                                number: 5,
                                type: 9,
                                label: 1
                            }]
                        }],
                        enumType: [{
                            name: "CType",
                            value: [{
                                name: "STRING",
                                number: 0
                            }, {
                                name: "CORD",
                                number: 1
                            }, {
                                name: "STRING_PIECE",
                                number: 2
                            }]
                        }, {
                            name: "JSType",
                            value: [{
                                name: "JS_NORMAL",
                                number: 0
                            }, {
                                name: "JS_STRING",
                                number: 1
                            }, {
                                name: "JS_NUMBER",
                                number: 2
                            }]
                        }, {
                            name: "OptionRetention",
                            value: [{
                                name: "RETENTION_UNKNOWN",
                                number: 0
                            }, {
                                name: "RETENTION_RUNTIME",
                                number: 1
                            }, {
                                name: "RETENTION_SOURCE",
                                number: 2
                            }]
                        }, {
                            name: "OptionTargetType",
                            value: [{
                                name: "TARGET_TYPE_UNKNOWN",
                                number: 0
                            }, {
                                name: "TARGET_TYPE_FILE",
                                number: 1
                            }, {
                                name: "TARGET_TYPE_EXTENSION_RANGE",
                                number: 2
                            }, {
                                name: "TARGET_TYPE_MESSAGE",
                                number: 3
                            }, {
                                name: "TARGET_TYPE_FIELD",
                                number: 4
                            }, {
                                name: "TARGET_TYPE_ONEOF",
                                number: 5
                            }, {
                                name: "TARGET_TYPE_ENUM",
                                number: 6
                            }, {
                                name: "TARGET_TYPE_ENUM_ENTRY",
                                number: 7
                            }, {
                                name: "TARGET_TYPE_SERVICE",
                                number: 8
                            }, {
                                name: "TARGET_TYPE_METHOD",
                                number: 9
                            }]
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "OneofOptions",
                        field: [{
                            name: "features",
                            number: 1,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "EnumOptions",
                        field: [{
                            name: "allow_alias",
                            number: 2,
                            type: 8,
                            label: 1
                        }, {
                            name: "deprecated",
                            number: 3,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "deprecated_legacy_json_field_conflicts",
                            number: 6,
                            type: 8,
                            label: 1,
                            options: {
                                deprecated: !0
                            }
                        }, {
                            name: "features",
                            number: 7,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "EnumValueOptions",
                        field: [{
                            name: "deprecated",
                            number: 1,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "features",
                            number: 2,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "debug_redact",
                            number: 3,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "feature_support",
                            number: 4,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FieldOptions.FeatureSupport"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "ServiceOptions",
                        field: [{
                            name: "features",
                            number: 34,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "deprecated",
                            number: 33,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "MethodOptions",
                        field: [{
                            name: "deprecated",
                            number: 33,
                            type: 8,
                            label: 1,
                            defaultValue: "false"
                        }, {
                            name: "idempotency_level",
                            number: 34,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.MethodOptions.IdempotencyLevel",
                            defaultValue: "IDEMPOTENCY_UNKNOWN"
                        }, {
                            name: "features",
                            number: 35,
                            type: 11,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet"
                        }, {
                            name: "uninterpreted_option",
                            number: 999,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption"
                        }],
                        enumType: [{
                            name: "IdempotencyLevel",
                            value: [{
                                name: "IDEMPOTENCY_UNKNOWN",
                                number: 0
                            }, {
                                name: "NO_SIDE_EFFECTS",
                                number: 1
                            }, {
                                name: "IDEMPOTENT",
                                number: 2
                            }]
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 0x20000000
                        }]
                    }, {
                        name: "UninterpretedOption",
                        field: [{
                            name: "name",
                            number: 2,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.UninterpretedOption.NamePart"
                        }, {
                            name: "identifier_value",
                            number: 3,
                            type: 9,
                            label: 1
                        }, {
                            name: "positive_int_value",
                            number: 4,
                            type: 4,
                            label: 1
                        }, {
                            name: "negative_int_value",
                            number: 5,
                            type: 3,
                            label: 1
                        }, {
                            name: "double_value",
                            number: 6,
                            type: 1,
                            label: 1
                        }, {
                            name: "string_value",
                            number: 7,
                            type: 12,
                            label: 1
                        }, {
                            name: "aggregate_value",
                            number: 8,
                            type: 9,
                            label: 1
                        }],
                        nestedType: [{
                            name: "NamePart",
                            field: [{
                                name: "name_part",
                                number: 1,
                                type: 9,
                                label: 2
                            }, {
                                name: "is_extension",
                                number: 2,
                                type: 8,
                                label: 2
                            }]
                        }]
                    }, {
                        name: "FeatureSet",
                        field: [{
                            name: "field_presence",
                            number: 1,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.FieldPresence",
                            options: {
                                retention: 1,
                                targets: [4, 1],
                                editionDefaults: [{
                                    value: "EXPLICIT",
                                    edition: 900
                                }, {
                                    value: "IMPLICIT",
                                    edition: 999
                                }, {
                                    value: "EXPLICIT",
                                    edition: 1e3
                                }]
                            }
                        }, {
                            name: "enum_type",
                            number: 2,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.EnumType",
                            options: {
                                retention: 1,
                                targets: [6, 1],
                                editionDefaults: [{
                                    value: "CLOSED",
                                    edition: 900
                                }, {
                                    value: "OPEN",
                                    edition: 999
                                }]
                            }
                        }, {
                            name: "repeated_field_encoding",
                            number: 3,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.RepeatedFieldEncoding",
                            options: {
                                retention: 1,
                                targets: [4, 1],
                                editionDefaults: [{
                                    value: "EXPANDED",
                                    edition: 900
                                }, {
                                    value: "PACKED",
                                    edition: 999
                                }]
                            }
                        }, {
                            name: "utf8_validation",
                            number: 4,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.Utf8Validation",
                            options: {
                                retention: 1,
                                targets: [4, 1],
                                editionDefaults: [{
                                    value: "NONE",
                                    edition: 900
                                }, {
                                    value: "VERIFY",
                                    edition: 999
                                }]
                            }
                        }, {
                            name: "message_encoding",
                            number: 5,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.MessageEncoding",
                            options: {
                                retention: 1,
                                targets: [4, 1],
                                editionDefaults: [{
                                    value: "LENGTH_PREFIXED",
                                    edition: 900
                                }]
                            }
                        }, {
                            name: "json_format",
                            number: 6,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.JsonFormat",
                            options: {
                                retention: 1,
                                targets: [3, 6, 1],
                                editionDefaults: [{
                                    value: "LEGACY_BEST_EFFORT",
                                    edition: 900
                                }, {
                                    value: "ALLOW",
                                    edition: 999
                                }]
                            }
                        }, {
                            name: "enforce_naming_style",
                            number: 7,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.EnforceNamingStyle",
                            options: {
                                retention: 2,
                                targets: [1, 2, 3, 4, 5, 6, 7, 8, 9],
                                editionDefaults: [{
                                    value: "STYLE_LEGACY",
                                    edition: 900
                                }, {
                                    value: "STYLE2024",
                                    edition: 1001
                                }]
                            }
                        }, {
                            name: "default_symbol_visibility",
                            number: 8,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.FeatureSet.VisibilityFeature.DefaultSymbolVisibility",
                            options: {
                                retention: 2,
                                targets: [1],
                                editionDefaults: [{
                                    value: "EXPORT_ALL",
                                    edition: 900
                                }, {
                                    value: "EXPORT_TOP_LEVEL",
                                    edition: 1001
                                }]
                            }
                        }],
                        nestedType: [{
                            name: "VisibilityFeature",
                            enumType: [{
                                name: "DefaultSymbolVisibility",
                                value: [{
                                    name: "DEFAULT_SYMBOL_VISIBILITY_UNKNOWN",
                                    number: 0
                                }, {
                                    name: "EXPORT_ALL",
                                    number: 1
                                }, {
                                    name: "EXPORT_TOP_LEVEL",
                                    number: 2
                                }, {
                                    name: "LOCAL_ALL",
                                    number: 3
                                }, {
                                    name: "STRICT",
                                    number: 4
                                }]
                            }]
                        }],
                        enumType: [{
                            name: "FieldPresence",
                            value: [{
                                name: "FIELD_PRESENCE_UNKNOWN",
                                number: 0
                            }, {
                                name: "EXPLICIT",
                                number: 1
                            }, {
                                name: "IMPLICIT",
                                number: 2
                            }, {
                                name: "LEGACY_REQUIRED",
                                number: 3
                            }]
                        }, {
                            name: "EnumType",
                            value: [{
                                name: "ENUM_TYPE_UNKNOWN",
                                number: 0
                            }, {
                                name: "OPEN",
                                number: 1
                            }, {
                                name: "CLOSED",
                                number: 2
                            }]
                        }, {
                            name: "RepeatedFieldEncoding",
                            value: [{
                                name: "REPEATED_FIELD_ENCODING_UNKNOWN",
                                number: 0
                            }, {
                                name: "PACKED",
                                number: 1
                            }, {
                                name: "EXPANDED",
                                number: 2
                            }]
                        }, {
                            name: "Utf8Validation",
                            value: [{
                                name: "UTF8_VALIDATION_UNKNOWN",
                                number: 0
                            }, {
                                name: "VERIFY",
                                number: 2
                            }, {
                                name: "NONE",
                                number: 3
                            }]
                        }, {
                            name: "MessageEncoding",
                            value: [{
                                name: "MESSAGE_ENCODING_UNKNOWN",
                                number: 0
                            }, {
                                name: "LENGTH_PREFIXED",
                                number: 1
                            }, {
                                name: "DELIMITED",
                                number: 2
                            }]
                        }, {
                            name: "JsonFormat",
                            value: [{
                                name: "JSON_FORMAT_UNKNOWN",
                                number: 0
                            }, {
                                name: "ALLOW",
                                number: 1
                            }, {
                                name: "LEGACY_BEST_EFFORT",
                                number: 2
                            }]
                        }, {
                            name: "EnforceNamingStyle",
                            value: [{
                                name: "ENFORCE_NAMING_STYLE_UNKNOWN",
                                number: 0
                            }, {
                                name: "STYLE2024",
                                number: 1
                            }, {
                                name: "STYLE_LEGACY",
                                number: 2
                            }]
                        }],
                        extensionRange: [{
                            start: 1e3,
                            end: 9995
                        }, {
                            start: 9995,
                            end: 1e4
                        }, {
                            start: 1e4,
                            end: 10001
                        }]
                    }, {
                        name: "FeatureSetDefaults",
                        field: [{
                            name: "defaults",
                            number: 1,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.FeatureSetDefaults.FeatureSetEditionDefault"
                        }, {
                            name: "minimum_edition",
                            number: 4,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.Edition"
                        }, {
                            name: "maximum_edition",
                            number: 5,
                            type: 14,
                            label: 1,
                            typeName: ".google.protobuf.Edition"
                        }],
                        nestedType: [{
                            name: "FeatureSetEditionDefault",
                            field: [{
                                name: "edition",
                                number: 3,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.Edition"
                            }, {
                                name: "overridable_features",
                                number: 4,
                                type: 11,
                                label: 1,
                                typeName: ".google.protobuf.FeatureSet"
                            }, {
                                name: "fixed_features",
                                number: 5,
                                type: 11,
                                label: 1,
                                typeName: ".google.protobuf.FeatureSet"
                            }]
                        }]
                    }, {
                        name: "SourceCodeInfo",
                        field: [{
                            name: "location",
                            number: 1,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.SourceCodeInfo.Location"
                        }],
                        nestedType: [{
                            name: "Location",
                            field: [{
                                name: "path",
                                number: 1,
                                type: 5,
                                label: 3,
                                options: {
                                    packed: !0
                                }
                            }, {
                                name: "span",
                                number: 2,
                                type: 5,
                                label: 3,
                                options: {
                                    packed: !0
                                }
                            }, {
                                name: "leading_comments",
                                number: 3,
                                type: 9,
                                label: 1
                            }, {
                                name: "trailing_comments",
                                number: 4,
                                type: 9,
                                label: 1
                            }, {
                                name: "leading_detached_comments",
                                number: 6,
                                type: 9,
                                label: 3
                            }]
                        }],
                        extensionRange: [{
                            start: 536e6,
                            end: 0x1ff2b601
                        }]
                    }, {
                        name: "GeneratedCodeInfo",
                        field: [{
                            name: "annotation",
                            number: 1,
                            type: 11,
                            label: 3,
                            typeName: ".google.protobuf.GeneratedCodeInfo.Annotation"
                        }],
                        nestedType: [{
                            name: "Annotation",
                            field: [{
                                name: "path",
                                number: 1,
                                type: 5,
                                label: 3,
                                options: {
                                    packed: !0
                                }
                            }, {
                                name: "source_file",
                                number: 2,
                                type: 9,
                                label: 1
                            }, {
                                name: "begin",
                                number: 3,
                                type: 5,
                                label: 1
                            }, {
                                name: "end",
                                number: 4,
                                type: 5,
                                label: 1
                            }, {
                                name: "semantic",
                                number: 5,
                                type: 14,
                                label: 1,
                                typeName: ".google.protobuf.GeneratedCodeInfo.Annotation.Semantic"
                            }],
                            enumType: [{
                                name: "Semantic",
                                value: [{
                                    name: "NONE",
                                    number: 0
                                }, {
                                    name: "SET",
                                    number: 1
                                }, {
                                    name: "ALIAS",
                                    number: 2
                                }]
                            }]
                        }]
                    }],
                    enumType: [{
                        name: "Edition",
                        value: [{
                            name: "EDITION_UNKNOWN",
                            number: 0
                        }, {
                            name: "EDITION_LEGACY",
                            number: 900
                        }, {
                            name: "EDITION_PROTO2",
                            number: 998
                        }, {
                            name: "EDITION_PROTO3",
                            number: 999
                        }, {
                            name: "EDITION_2023",
                            number: 1e3
                        }, {
                            name: "EDITION_2024",
                            number: 1001
                        }, {
                            name: "EDITION_UNSTABLE",
                            number: 9999
                        }, {
                            name: "EDITION_1_TEST_ONLY",
                            number: 1
                        }, {
                            name: "EDITION_2_TEST_ONLY",
                            number: 2
                        }, {
                            name: "EDITION_99997_TEST_ONLY",
                            number: 99997
                        }, {
                            name: "EDITION_99998_TEST_ONLY",
                            number: 99998
                        }, {
                            name: "EDITION_99999_TEST_ONLY",
                            number: 99999
                        }, {
                            name: "EDITION_MAX",
                            number: 0x7fffffff
                        }]
                    }, {
                        name: "SymbolVisibility",
                        value: [{
                            name: "VISIBILITY_UNSET",
                            number: 0
                        }, {
                            name: "VISIBILITY_LOCAL",
                            number: 1
                        }, {
                            name: "VISIBILITY_EXPORT",
                            number: 2
                        }]
                    }]
                }, f = Object.assign(Object.create({
                    syntax: "",
                    edition: 0
                }), Object.assign(Object.assign({
                    $typeName: "google.protobuf.FileDescriptorProto",
                    dependency: [],
                    publicDependency: [],
                    weakDependency: [],
                    optionDependency: [],
                    service: [],
                    extension: []
                }, i), {
                    messageType: i.messageType.map(l4),
                    enumType: i.enumType.map(l6)
                }))).messageType.forEach(lM), lJ(f, function() {}).getFile(f.name)),
                ct = l7(ce, 1);

            function cn(e, t) {
                return !!(null !== e && (void 0 === e ? "undefined" : (0, tW._)(e)) == "object" && "$typeName" in e && "string" == typeof e.$typeName) && (void 0 === t || t.typeName === e.$typeName)
            }(d = eL || (eL = {}))[d.DECLARATION = 0] = "DECLARATION", d[d.UNVERIFIED = 1] = "UNVERIFIED", (p = eB || (eB = {}))[p.DOUBLE = 1] = "DOUBLE", p[p.FLOAT = 2] = "FLOAT", p[p.INT64 = 3] = "INT64", p[p.UINT64 = 4] = "UINT64", p[p.INT32 = 5] = "INT32", p[p.FIXED64 = 6] = "FIXED64", p[p.FIXED32 = 7] = "FIXED32", p[p.BOOL = 8] = "BOOL", p[p.STRING = 9] = "STRING", p[p.GROUP = 10] = "GROUP", p[p.MESSAGE = 11] = "MESSAGE", p[p.BYTES = 12] = "BYTES", p[p.UINT32 = 13] = "UINT32", p[p.ENUM = 14] = "ENUM", p[p.SFIXED32 = 15] = "SFIXED32", p[p.SFIXED64 = 16] = "SFIXED64", p[p.SINT32 = 17] = "SINT32", p[p.SINT64 = 18] = "SINT64", (v = eF || (eF = {}))[v.OPTIONAL = 1] = "OPTIONAL", v[v.REPEATED = 3] = "REPEATED", v[v.REQUIRED = 2] = "REQUIRED", (m = eP || (eP = {}))[m.SPEED = 1] = "SPEED", m[m.CODE_SIZE = 2] = "CODE_SIZE", m[m.LITE_RUNTIME = 3] = "LITE_RUNTIME", (h = eU || (eU = {}))[h.STRING = 0] = "STRING", h[h.CORD = 1] = "CORD", h[h.STRING_PIECE = 2] = "STRING_PIECE", (y = eX || (eX = {}))[y.JS_NORMAL = 0] = "JS_NORMAL", y[y.JS_STRING = 1] = "JS_STRING", y[y.JS_NUMBER = 2] = "JS_NUMBER", (g = eW || (eW = {}))[g.RETENTION_UNKNOWN = 0] = "RETENTION_UNKNOWN", g[g.RETENTION_RUNTIME = 1] = "RETENTION_RUNTIME", g[g.RETENTION_SOURCE = 2] = "RETENTION_SOURCE", (b = eD || (eD = {}))[b.TARGET_TYPE_UNKNOWN = 0] = "TARGET_TYPE_UNKNOWN", b[b.TARGET_TYPE_FILE = 1] = "TARGET_TYPE_FILE", b[b.TARGET_TYPE_EXTENSION_RANGE = 2] = "TARGET_TYPE_EXTENSION_RANGE", b[b.TARGET_TYPE_MESSAGE = 3] = "TARGET_TYPE_MESSAGE", b[b.TARGET_TYPE_FIELD = 4] = "TARGET_TYPE_FIELD", b[b.TARGET_TYPE_ONEOF = 5] = "TARGET_TYPE_ONEOF", b[b.TARGET_TYPE_ENUM = 6] = "TARGET_TYPE_ENUM", b[b.TARGET_TYPE_ENUM_ENTRY = 7] = "TARGET_TYPE_ENUM_ENTRY", b[b.TARGET_TYPE_SERVICE = 8] = "TARGET_TYPE_SERVICE", b[b.TARGET_TYPE_METHOD = 9] = "TARGET_TYPE_METHOD", (_ = eY || (eY = {}))[_.IDEMPOTENCY_UNKNOWN = 0] = "IDEMPOTENCY_UNKNOWN", _[_.NO_SIDE_EFFECTS = 1] = "NO_SIDE_EFFECTS", _[_.IDEMPOTENT = 2] = "IDEMPOTENT", (E = eG || (eG = {}))[E.DEFAULT_SYMBOL_VISIBILITY_UNKNOWN = 0] = "DEFAULT_SYMBOL_VISIBILITY_UNKNOWN", E[E.EXPORT_ALL = 1] = "EXPORT_ALL", E[E.EXPORT_TOP_LEVEL = 2] = "EXPORT_TOP_LEVEL", E[E.LOCAL_ALL = 3] = "LOCAL_ALL", E[E.STRICT = 4] = "STRICT", (S = ej || (ej = {}))[S.FIELD_PRESENCE_UNKNOWN = 0] = "FIELD_PRESENCE_UNKNOWN", S[S.EXPLICIT = 1] = "EXPLICIT", S[S.IMPLICIT = 2] = "IMPLICIT", S[S.LEGACY_REQUIRED = 3] = "LEGACY_REQUIRED", (w = eM || (eM = {}))[w.ENUM_TYPE_UNKNOWN = 0] = "ENUM_TYPE_UNKNOWN", w[w.OPEN = 1] = "OPEN", w[w.CLOSED = 2] = "CLOSED", (T = ez || (ez = {}))[T.REPEATED_FIELD_ENCODING_UNKNOWN = 0] = "REPEATED_FIELD_ENCODING_UNKNOWN", T[T.PACKED = 1] = "PACKED", T[T.EXPANDED = 2] = "EXPANDED", (I = eJ || (eJ = {}))[I.UTF8_VALIDATION_UNKNOWN = 0] = "UTF8_VALIDATION_UNKNOWN", I[I.VERIFY = 2] = "VERIFY", I[I.NONE = 3] = "NONE", (N = eK || (eK = {}))[N.MESSAGE_ENCODING_UNKNOWN = 0] = "MESSAGE_ENCODING_UNKNOWN", N[N.LENGTH_PREFIXED = 1] = "LENGTH_PREFIXED", N[N.DELIMITED = 2] = "DELIMITED", (A = eH || (eH = {}))[A.JSON_FORMAT_UNKNOWN = 0] = "JSON_FORMAT_UNKNOWN", A[A.ALLOW = 1] = "ALLOW", A[A.LEGACY_BEST_EFFORT = 2] = "LEGACY_BEST_EFFORT", (k = eQ || (eQ = {}))[k.ENFORCE_NAMING_STYLE_UNKNOWN = 0] = "ENFORCE_NAMING_STYLE_UNKNOWN", k[k.STYLE2024 = 1] = "STYLE2024", k[k.STYLE_LEGACY = 2] = "STYLE_LEGACY", (x = eq || (eq = {}))[x.NONE = 0] = "NONE", x[x.SET = 1] = "SET", x[x.ALIAS = 2] = "ALIAS", (R = e$ || (e$ = {}))[R.EDITION_UNKNOWN = 0] = "EDITION_UNKNOWN", R[R.EDITION_LEGACY = 900] = "EDITION_LEGACY", R[R.EDITION_PROTO2 = 998] = "EDITION_PROTO2", R[R.EDITION_PROTO3 = 999] = "EDITION_PROTO3", R[R.EDITION_2023 = 1e3] = "EDITION_2023", R[R.EDITION_2024 = 1001] = "EDITION_2024", R[R.EDITION_UNSTABLE = 9999] = "EDITION_UNSTABLE", R[R.EDITION_1_TEST_ONLY = 1] = "EDITION_1_TEST_ONLY", R[R.EDITION_2_TEST_ONLY = 2] = "EDITION_2_TEST_ONLY", R[R.EDITION_99997_TEST_ONLY = 99997] = "EDITION_99997_TEST_ONLY", R[R.EDITION_99998_TEST_ONLY = 99998] = "EDITION_99998_TEST_ONLY", R[R.EDITION_99999_TEST_ONLY = 99999] = "EDITION_99999_TEST_ONLY", R[R.EDITION_MAX = 0x7fffffff] = "EDITION_MAX", (O = e0 || (e0 = {}))[O.VISIBILITY_UNSET = 0] = "VISIBILITY_UNSET", O[O.VISIBILITY_LOCAL = 1] = "VISIBILITY_LOCAL", O[O.VISIBILITY_EXPORT = 2] = "VISIBILITY_EXPORT";
            var cr = function(e) {
                function t(e, n) {
                    var r, a = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "FieldValueInvalidError";
                    return tP(this, t), (r = rA(this, t, [n])).name = a, r.field = function() {
                        return e
                    }, r
                }
                return rR(t, e), t
            }(ux(Error));

            function ca(e) {
                return null !== e && (void 0 === e ? "undefined" : (0, tW._)(e)) == "object" && !Array.isArray(e)
            }

            function ci(e, t) {
                var n, r, a, i;
                if (ca(e) && lW in e && "add" in e && "field" in e && "function" == typeof e.field) {
                    if (void 0 !== t) {
                        var o = e.field();
                        return t.listKind == o.listKind && t.scalar === o.scalar && (null == (n = t.message) ? void 0 : n.typeName) === (null == (r = o.message) ? void 0 : r.typeName) && (null == (a = t.enum) ? void 0 : a.typeName) === (null == (i = o.enum) ? void 0 : i.typeName)
                    }
                    return !0
                }
                return !1
            }

            function co(e, t) {
                var n, r, a, i;
                if (ca(e) && lW in e && "has" in e && "field" in e && "function" == typeof e.field) {
                    if (void 0 !== t) {
                        var o = e.field();
                        return t.mapKey === o.mapKey && t.mapKind == o.mapKind && t.scalar === o.scalar && (null == (n = t.message) ? void 0 : n.typeName) === (null == (r = o.message) ? void 0 : r.typeName) && (null == (a = t.enum) ? void 0 : a.typeName) === (null == (i = o.enum) ? void 0 : i.typeName)
                    }
                    return !0
                }
                return !1
            }

            function cu(e, t) {
                return ca(e) && lW in e && "desc" in e && ca(e.desc) && "message" === e.desc.kind && (void 0 === t || e.desc.typeName == t.typeName)
            }
            var cs = Symbol.for("@bufbuild/protobuf/text-encoding");

            function cl() {
                if (void 0 == globalThis[cs]) {
                    var e, t = new globalThis.TextEncoder,
                        n = new globalThis.TextDecoder;
                    globalThis[cs] = {
                        encodeUtf8: function(e) {
                            return t.encode(e)
                        },
                        decodeUtf8: function(t, r) {
                            return r ? (void 0 === e && (e = new globalThis.TextDecoder("utf-8", {
                                fatal: !0
                            })), e.decode(t)) : n.decode(t)
                        },
                        checkUtf8: function(e) {
                            try {
                                return encodeURIComponent(e), !0
                            } catch (e) {
                                return !1
                            }
                        }
                    }
                }
                return globalThis[cs]
            }(V = e1 || (e1 = {}))[V.Varint = 0] = "Varint", V[V.Bit64 = 1] = "Bit64", V[V.LengthDelimited = 2] = "LengthDelimited", V[V.StartGroup = 3] = "StartGroup", V[V.EndGroup = 4] = "EndGroup", V[V.Bit32 = 5] = "Bit32";
            var cc = function() {
                    function e() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : cl().encodeUtf8;
                        tP(this, e), this.encodeUtf8 = t, this.stack = [], this.chunks = [], this.buf = []
                    }
                    return tX(e, [{
                        key: "finish",
                        value: function() {
                            this.buf.length && (this.chunks.push(new Uint8Array(this.buf)), this.buf = []);
                            for (var e = 0, t = 0; t < this.chunks.length; t++) e += this.chunks[t].length;
                            for (var n = new Uint8Array(e), r = 0, a = 0; a < this.chunks.length; a++) n.set(this.chunks[a], r), r += this.chunks[a].length;
                            return this.chunks = [], n
                        }
                    }, {
                        key: "fork",
                        value: function() {
                            return this.stack.push({
                                chunks: this.chunks,
                                buf: this.buf
                            }), this.chunks = [], this.buf = [], this
                        }
                    }, {
                        key: "join",
                        value: function() {
                            var e = this.finish(),
                                t = this.stack.pop();
                            if (!t) throw Error("invalid state, fork stack empty");
                            return this.chunks = t.chunks, this.buf = t.buf, this.uint32(e.byteLength), this.raw(e)
                        }
                    }, {
                        key: "tag",
                        value: function(e, t) {
                            return this.uint32((e << 3 | t) >>> 0)
                        }
                    }, {
                        key: "raw",
                        value: function(e) {
                            return this.buf.length && (this.chunks.push(new Uint8Array(this.buf)), this.buf = []), this.chunks.push(e), this
                        }
                    }, {
                        key: "uint32",
                        value: function(e) {
                            for (cp(e); e > 127;) this.buf.push(127 & e | 128), e >>>= 7;
                            return this.buf.push(e), this
                        }
                    }, {
                        key: "int32",
                        value: function(e) {
                            return cd(e), lZ(e, this.buf), this
                        }
                    }, {
                        key: "bool",
                        value: function(e) {
                            return this.buf.push(+!!e), this
                        }
                    }, {
                        key: "bytes",
                        value: function(e) {
                            return this.uint32(e.byteLength), this.raw(e)
                        }
                    }, {
                        key: "string",
                        value: function(e) {
                            var t = this.encodeUtf8(e);
                            return this.uint32(t.byteLength), this.raw(t)
                        }
                    }, {
                        key: "float",
                        value: function(e) {
                            var t = e;
                            if ("string" == typeof t) {
                                var n = t;
                                if (Number.isNaN(t = Number(t)) && "NaN" !== n) throw Error("invalid float32: " + n)
                            } else if ("number" != typeof t) throw Error("invalid float32: " + (void 0 === t ? "undefined" : (0, tW._)(t)));
                            if (Number.isFinite(t) && (t > 34028234663852886e22 || t < -34028234663852886e22)) throw Error("invalid float32: " + t);
                            var r = new Uint8Array(4);
                            return new DataView(r.buffer).setFloat32(0, e, !0), this.raw(r)
                        }
                    }, {
                        key: "double",
                        value: function(e) {
                            var t = new Uint8Array(8);
                            return new DataView(t.buffer).setFloat64(0, e, !0), this.raw(t)
                        }
                    }, {
                        key: "fixed32",
                        value: function(e) {
                            cp(e);
                            var t = new Uint8Array(4);
                            return new DataView(t.buffer).setUint32(0, e, !0), this.raw(t)
                        }
                    }, {
                        key: "sfixed32",
                        value: function(e) {
                            cd(e);
                            var t = new Uint8Array(4);
                            return new DataView(t.buffer).setInt32(0, e, !0), this.raw(t)
                        }
                    }, {
                        key: "sint32",
                        value: function(e) {
                            return cd(e), lZ(e = (e << 1 ^ e >> 31) >>> 0, this.buf), this
                        }
                    }, {
                        key: "sfixed64",
                        value: function(e) {
                            var t = new Uint8Array(8),
                                n = new DataView(t.buffer),
                                r = lF.enc(e);
                            return n.setInt32(0, r.lo, !0), n.setInt32(4, r.hi, !0), this.raw(t)
                        }
                    }, {
                        key: "fixed64",
                        value: function(e) {
                            var t = new Uint8Array(8),
                                n = new DataView(t.buffer),
                                r = lF.uEnc(e);
                            return n.setInt32(0, r.lo, !0), n.setInt32(4, r.hi, !0), this.raw(t)
                        }
                    }, {
                        key: "int64",
                        value: function(e) {
                            var t = lF.enc(e);
                            return lk(t.lo, t.hi, this.buf), this
                        }
                    }, {
                        key: "sint64",
                        value: function(e) {
                            var t = lF.enc(e),
                                n = t.hi >> 31;
                            return lk(t.lo << 1 ^ n, (t.hi << 1 | t.lo >>> 31) ^ n, this.buf), this
                        }
                    }, {
                        key: "uint64",
                        value: function(e) {
                            var t = lF.uEnc(e);
                            return lk(t.lo, t.hi, this.buf), this
                        }
                    }]), e
                }(),
                cf = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : cl().decodeUtf8;
                        tP(this, e), this.decodeUtf8 = n, this.varint64 = lA, this.uint32 = lL, this.buf = t, this.len = t.length, this.pos = 0, this.view = new DataView(t.buffer, t.byteOffset, t.byteLength)
                    }
                    return tX(e, [{
                        key: "tag",
                        value: function() {
                            var e = this.pos,
                                t = this.uint32(),
                                n = this.pos - e;
                            if (n > 5 || 5 == n && this.buf[this.pos - 1] > 15) throw Error("illegal tag: varint overflows uint32");
                            var r = t >>> 3,
                                a = 7 & t;
                            if (r <= 0 || a > 5) throw Error("illegal tag: field no " + r + " wire type " + a);
                            return [r, a]
                        }
                    }, {
                        key: "skip",
                        value: function(e, t) {
                            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 100,
                                r = this.pos;
                            switch (e) {
                                case e1.Varint:
                                    for (; 128 & this.buf[this.pos++];);
                                    break;
                                case e1.Bit64:
                                    this.pos += 4;
                                case e1.Bit32:
                                    this.pos += 4;
                                    break;
                                case e1.LengthDelimited:
                                    var a = this.uint32();
                                    this.pos += a;
                                    break;
                                case e1.StartGroup:
                                    if (n <= 0) throw Error("maximum recursion depth reached");
                                    for (;;) {
                                        var i = tF(this.tag(), 2),
                                            o = i[0],
                                            u = i[1];
                                        if (u === e1.EndGroup) {
                                            if (void 0 !== t && o !== t) throw Error("invalid end group tag");
                                            break
                                        }
                                        this.skip(u, o, n - 1)
                                    }
                                    break;
                                default:
                                    throw Error("cant skip wire type " + e)
                            }
                            return this.assertBounds(), this.buf.subarray(r, this.pos)
                        }
                    }, {
                        key: "assertBounds",
                        value: function() {
                            if (this.pos > this.len) throw RangeError("premature EOF")
                        }
                    }, {
                        key: "int32",
                        value: function() {
                            return 0 | this.uint32()
                        }
                    }, {
                        key: "sint32",
                        value: function() {
                            var e = this.uint32();
                            return e >>> 1 ^ -(1 & e)
                        }
                    }, {
                        key: "int64",
                        value: function() {
                            return lF.dec.apply(lF, tr(this.varint64()))
                        }
                    }, {
                        key: "uint64",
                        value: function() {
                            return lF.uDec.apply(lF, tr(this.varint64()))
                        }
                    }, {
                        key: "sint64",
                        value: function() {
                            var e = tF(this.varint64(), 2),
                                t = e[0],
                                n = e[1],
                                r = -(1 & t);
                            return t = (t >>> 1 | (1 & n) << 31) ^ r, n = n >>> 1 ^ r, lF.dec(t, n)
                        }
                    }, {
                        key: "bool",
                        value: function() {
                            var e = tF(this.varint64(), 2),
                                t = e[0],
                                n = e[1];
                            return 0 !== t || 0 !== n
                        }
                    }, {
                        key: "fixed32",
                        value: function() {
                            return this.view.getUint32((this.pos += 4) - 4, !0)
                        }
                    }, {
                        key: "sfixed32",
                        value: function() {
                            return this.view.getInt32((this.pos += 4) - 4, !0)
                        }
                    }, {
                        key: "fixed64",
                        value: function() {
                            return lF.uDec(this.sfixed32(), this.sfixed32())
                        }
                    }, {
                        key: "sfixed64",
                        value: function() {
                            return lF.dec(this.sfixed32(), this.sfixed32())
                        }
                    }, {
                        key: "float",
                        value: function() {
                            return this.view.getFloat32((this.pos += 4) - 4, !0)
                        }
                    }, {
                        key: "double",
                        value: function() {
                            return this.view.getFloat64((this.pos += 8) - 8, !0)
                        }
                    }, {
                        key: "bytes",
                        value: function() {
                            var e = this.uint32(),
                                t = this.pos;
                            return this.pos += e, this.assertBounds(), this.buf.subarray(t, t + e)
                        }
                    }, {
                        key: "string",
                        value: function(e) {
                            return this.decodeUtf8(this.bytes(), e)
                        }
                    }]), e
                }();

            function cd(e) {
                if ("string" == typeof e) e = Number(e);
                else if ("number" != typeof e) throw Error("invalid int32: " + (void 0 === e ? "undefined" : (0, tW._)(e)));
                if (!Number.isInteger(e) || e > 0x7fffffff || e < -0x80000000) throw Error("invalid int32: " + e)
            }

            function cp(e) {
                if ("string" == typeof e) e = Number(e);
                else if ("number" != typeof e) throw Error("invalid uint32: " + (void 0 === e ? "undefined" : (0, tW._)(e)));
                if (!Number.isInteger(e) || e > 0xffffffff || e < 0) throw Error("invalid uint32: " + e)
            }

            function cv(e, t, n) {
                var r = cm(e, n);
                if (!0 !== r) return new cr(e, "list item #".concat(t + 1, ": ").concat(cy(e, n, r)))
            }

            function cm(e, t) {
                return void 0 !== e.scalar ? ch(t, e.scalar) : void 0 !== e.enum ? e.enum.open ? ch(t, eZ.INT32) : e.enum.values.some(function(e) {
                    return e.number === t
                }) : cu(t, e.message)
            }

            function ch(e, t) {
                switch (t) {
                    case eZ.DOUBLE:
                        return "number" == typeof e;
                    case eZ.FLOAT:
                        if ("number" != typeof e) return !1;
                        if (Number.isNaN(e) || !Number.isFinite(e)) return !0;
                        if (e > 34028234663852886e22 || e < -34028234663852886e22) return "".concat(e.toFixed(), " out of range");
                        return !0;
                    case eZ.INT32:
                    case eZ.SFIXED32:
                    case eZ.SINT32:
                        if ("number" != typeof e || !Number.isInteger(e)) return !1;
                        if (e > 0x7fffffff || e < -0x80000000) return "".concat(e.toFixed(), " out of range");
                        return !0;
                    case eZ.FIXED32:
                    case eZ.UINT32:
                        if ("number" != typeof e || !Number.isInteger(e)) return !1;
                        if (e > 0xffffffff || e < 0) return "".concat(e.toFixed(), " out of range");
                        return !0;
                    case eZ.BOOL:
                        return "boolean" == typeof e;
                    case eZ.STRING:
                        if ("string" != typeof e) return !1;
                        return cl().checkUtf8(e) || "invalid UTF8";
                    case eZ.BYTES:
                        return (0, e7._)(e, Uint8Array);
                    case eZ.INT64:
                    case eZ.SFIXED64:
                    case eZ.SINT64:
                        if ((void 0 === e ? "undefined" : (0, tW._)(e)) == "bigint" || "number" == typeof e || "string" == typeof e && e.length > 0) try {
                            return lF.parse(e), !0
                        } catch (t) {
                            return "".concat(e, " out of range")
                        }
                        return !1;
                    case eZ.FIXED64:
                    case eZ.UINT64:
                        if ((void 0 === e ? "undefined" : (0, tW._)(e)) == "bigint" || "number" == typeof e || "string" == typeof e && e.length > 0) try {
                            return lF.uParse(e), !0
                        } catch (t) {
                            return "".concat(e, " out of range")
                        }
                        return !1
                }
            }

            function cy(e, t, n) {
                return (n = "string" == typeof n ? ": ".concat(n) : ", got ".concat(cg(t)), void 0 !== e.scalar) ? "expected ".concat(function(e) {
                    switch (e) {
                        case eZ.STRING:
                            return "string";
                        case eZ.BOOL:
                            return "boolean";
                        case eZ.INT64:
                        case eZ.SINT64:
                        case eZ.SFIXED64:
                            return "bigint (int64)";
                        case eZ.UINT64:
                        case eZ.FIXED64:
                            return "bigint (uint64)";
                        case eZ.BYTES:
                            return "Uint8Array";
                        case eZ.DOUBLE:
                            return "number (float64)";
                        case eZ.FLOAT:
                            return "number (float32)";
                        case eZ.FIXED32:
                        case eZ.UINT32:
                            return "number (uint32)";
                        case eZ.INT32:
                        case eZ.SFIXED32:
                        case eZ.SINT32:
                            return "number (int32)"
                    }
                }(e.scalar)) + n : void 0 !== e.enum ? "expected ".concat(e.enum.toString()) + n : "expected ".concat(cb(e.message)) + n
            }

            function cg(e) {
                switch (void 0 === e ? "undefined" : (0, tW._)(e)) {
                    case "object":
                        if (null === e) return "null";
                        if ((0, e7._)(e, Uint8Array)) return "Uint8Array(".concat(e.length, ")");
                        if (Array.isArray(e)) return "Array(".concat(e.length, ")");
                        if (ci(e)) return c_(e.field());
                        if (co(e)) return cE(e.field());
                        if (cu(e)) return cb(e.desc);
                        if (cn(e)) return "message ".concat(e.$typeName);
                        return "object";
                    case "string":
                        return e.length > 30 ? "string" : '"'.concat(e.split('"').join('\\"'), '"');
                    case "boolean":
                    case "number":
                        return String(e);
                    case "bigint":
                        return String(e) + "n";
                    default:
                        return void 0 === e ? "undefined" : (0, tW._)(e)
                }
            }

            function cb(e) {
                return "ReflectMessage (".concat(e.typeName, ")")
            }

            function c_(e) {
                switch (e.listKind) {
                    case "message":
                        return "ReflectList (".concat(e.message.toString(), ")");
                    case "enum":
                        return "ReflectList (".concat(e.enum.toString(), ")");
                    case "scalar":
                        return "ReflectList (".concat(eZ[e.scalar], ")")
                }
            }

            function cE(e) {
                switch (e.mapKind) {
                    case "message":
                        return "ReflectMap (".concat(eZ[e.mapKey], ", ").concat(e.message.toString(), ")");
                    case "enum":
                        return "ReflectMap (".concat(eZ[e.mapKey], ", ").concat(e.enum.toString(), ")");
                    case "scalar":
                        return "ReflectMap (".concat(eZ[e.mapKey], ", ").concat(eZ[e.scalar], ")")
                }
            }

            function cS(e) {
                var t = e.fields[0];
                return cw(e.typeName) && void 0 !== t && "scalar" == t.fieldKind && "value" == t.name && 1 == t.number
            }

            function cw(e) {
                return e.startsWith("google.protobuf.") && ["DoubleValue", "FloatValue", "Int64Value", "UInt64Value", "Int32Value", "UInt32Value", "BoolValue", "StringValue", "BytesValue"].includes(e.substring(16))
            }

            function cT(e, t) {
                if (cn(t, e)) return t;
                var n = function(e) {
                    var t;
                    if (function(e) {
                            switch (e.file.edition) {
                                case 999:
                                    return !1;
                                case 998:
                                    return !0;
                                default:
                                    return e.fields.some(function(e) {
                                        return 2 != e.presence && "message" != e.fieldKind && !e.oneof
                                    })
                            }
                        }(e)) {
                        var n = cR.get(e);
                        if (n) o = n.prototype, u = n.members;
                        else {
                            o = {}, u = new Set;
                            var r = !0,
                                a = !1,
                                i = void 0;
                            try {
                                for (var o, u, s, l = e.members[Symbol.iterator](); !(r = (s = l.next()).done); r = !0) {
                                    var c = s.value;
                                    "oneof" != c.kind && ("scalar" == c.fieldKind || "enum" == c.fieldKind) && 2 != c.presence && (u.add(c), o[c.localName] = cO(c))
                                }
                            } catch (e) {
                                a = !0, i = e
                            } finally {
                                try {
                                    r || null == l.return || l.return()
                                } finally {
                                    if (a) throw i
                                }
                            }
                            cR.set(e, {
                                prototype: o,
                                members: u
                            })
                        }(t = Object.create(o)).$typeName = e.typeName;
                        var f = !0,
                            d = !1,
                            p = void 0;
                        try {
                            for (var v, m = e.members[Symbol.iterator](); !(f = (v = m.next()).done); f = !0) {
                                var h = v.value;
                                if (!u.has(h)) {
                                    if ("field" == h.kind && ("message" == h.fieldKind || ("scalar" == h.fieldKind || "enum" == h.fieldKind) && 2 != h.presence)) continue;
                                    t[h.localName] = cO(h)
                                }
                            }
                        } catch (e) {
                            d = !0, p = e
                        } finally {
                            try {
                                f || null == m.return || m.return()
                            } finally {
                                if (d) throw p
                            }
                        }
                    } else {
                        t = {
                            $typeName: e.typeName
                        };
                        var y = !0,
                            g = !1,
                            b = void 0;
                        try {
                            for (var _, E = e.members[Symbol.iterator](); !(y = (_ = E.next()).done); y = !0) {
                                var S = _.value;
                                ("oneof" == S.kind || 2 == S.presence) && (t[S.localName] = cO(S))
                            }
                        } catch (e) {
                            g = !0, b = e
                        } finally {
                            try {
                                y || null == E.return || E.return()
                            } finally {
                                if (g) throw b
                            }
                        }
                    }
                    return t
                }(e);
                return void 0 !== t && function(e, t, n) {
                    var r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = e.members[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = o.value,
                                l = n[s.localName];
                            if (null != l) {
                                var c = void 0;
                                if ("oneof" == s.kind) {
                                    var f = lD(n, s);
                                    if (!f) continue;
                                    c = f, l = lG(n, f)
                                } else c = s;
                                switch (c.fieldKind) {
                                    case "message":
                                        l = cN(c, l);
                                        break;
                                    case "scalar":
                                        l = cI(c, l);
                                        break;
                                    case "list":
                                        l = function(e, t) {
                                            if (Array.isArray(t)) {
                                                if (e.scalar == eZ.BYTES) return t.map(cA);
                                                if ("message" == e.listKind) return t.map(function(t) {
                                                    return cN(e, t)
                                                })
                                            }
                                            return t
                                        }(c, l);
                                        break;
                                    case "map":
                                        l = function(e, t) {
                                            if (ca(t)) {
                                                if (e.scalar == eZ.BYTES) return ck(t, cA);
                                                if ("message" == e.mapKind) return ck(t, function(t) {
                                                    return cN(e, t)
                                                })
                                            }
                                            return t
                                        }(c, l)
                                }
                                lj(t, c, l)
                            }
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                }(e, n, t), n
            }

            function cI(e, t) {
                return e.scalar == eZ.BYTES ? cA(t) : t
            }

            function cN(e, t) {
                if ("message" == e.fieldKind && !e.oneof && cS(e.message)) return cI(e.message.fields[0], t);
                if (ca(t)) {
                    if ("google.protobuf.Struct" == e.message.typeName && "google.protobuf.Value" !== e.parent.typeName) return t;
                    if (!cn(t, e.message)) return cT(e.message, t)
                }
                return t
            }

            function cA(e) {
                return Array.isArray(e) ? new Uint8Array(e) : e
            }

            function ck(e, t) {
                var n = {},
                    r = !0,
                    a = !1,
                    i = void 0;
                try {
                    for (var o, u = Object.entries(e)[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                        var s = o.value;
                        n[s[0]] = t(s[1])
                    }
                } catch (e) {
                    a = !0, i = e
                } finally {
                    try {
                        r || null == u.return || u.return()
                    } finally {
                        if (a) throw i
                    }
                }
                return n
            }
            var cx = Symbol(),
                cR = new WeakMap;

            function cO(e) {
                if ("oneof" == e.kind) return {
                    case: void 0
                };
                if ("list" == e.fieldKind) return [];
                if ("map" == e.fieldKind) return {};
                if ("message" == e.fieldKind) return cx;
                var t = e.getDefaultValue();
                return void 0 !== t ? "scalar" == e.fieldKind && e.longAsString ? t.toString() : t : "scalar" == e.fieldKind ? lX(e.scalar, e.longAsString) : e.enum.values[0].number
            }

            function cV(e, t) {
                var n = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2];
                return new cZ(e, t, n)
            }
            var cC = new WeakMap,
                cZ = function() {
                    function e(t, n) {
                        var r = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2];
                        tP(this, e), this.lists = new Map, this.maps = new Map, this.check = r, this.desc = t, this.message = this[lW] = null != n ? n : cT(t), this.fields = t.fields, this.oneofs = t.oneofs, this.members = t.members
                    }
                    return tX(e, [{
                        key: "sortedFields",
                        get: function() {
                            var e = cC.get(this.desc);
                            if (e) return e;
                            var t = this.desc.fields.concat().sort(function(e, t) {
                                return e.number - t.number
                            });
                            return cC.set(this.desc, t), t
                        }
                    }, {
                        key: "findNumber",
                        value: function(e) {
                            return this._fieldsByNumber || (this._fieldsByNumber = new Map(this.desc.fields.map(function(e) {
                                return [e.number, e]
                            }))), this._fieldsByNumber.get(e)
                        }
                    }, {
                        key: "oneofCase",
                        value: function(e) {
                            return cL(this.message, e), lD(this.message, e)
                        }
                    }, {
                        key: "isSet",
                        value: function(e) {
                            cL(this.message, e);
                            var t = this.message,
                                n = e.localName;
                            if (e.oneof) return t[e.oneof.localName].case === n;
                            if (2 != e.presence) return void 0 !== t[n] && Object.prototype.hasOwnProperty.call(t, n);
                            switch (e.fieldKind) {
                                case "list":
                                    return t[n].length > 0;
                                case "map":
                                    return Object.keys(t[n]).length > 0;
                                case "scalar":
                                    return ! function(e, t) {
                                        switch (e) {
                                            case eZ.BOOL:
                                                return !1 === t;
                                            case eZ.STRING:
                                                return "" === t;
                                            case eZ.BYTES:
                                                return (0, e7._)(t, Uint8Array) && !t.byteLength;
                                            case eZ.DOUBLE:
                                            case eZ.FLOAT:
                                                return Object.is(t, 0);
                                            default:
                                                return 0 == t
                                        }
                                    }(e.scalar, t[n]);
                                case "enum":
                                    return t[n] !== e.enum.values[0].number
                            }
                            throw Error("message field with implicit presence")
                        }
                    }, {
                        key: "clear",
                        value: function(e) {
                            cL(this.message, e);
                            var t = this.message,
                                n = e.localName;
                            if (e.oneof) {
                                var r = e.oneof.localName;
                                t[r].case === n && (t[r] = {
                                    case: void 0
                                })
                            } else if (2 != e.presence) delete t[n];
                            else switch (e.fieldKind) {
                                case "map":
                                    t[n] = {};
                                    break;
                                case "list":
                                    t[n] = [];
                                    break;
                                case "enum":
                                    t[n] = e.enum.values[0].number;
                                    break;
                                case "scalar":
                                    t[n] = lX(e.scalar, e.longAsString)
                            }
                        }
                    }, {
                        key: "get",
                        value: function(e) {
                            cL(this.message, e);
                            var t = lG(this.message, e);
                            switch (e.fieldKind) {
                                case "list":
                                    var n = this.lists.get(e);
                                    return n && n[lW] === t || this.lists.set(e, n = new cB(e, t, this.check)), n;
                                case "map":
                                    var r = this.maps.get(e);
                                    return r && r[lW] === t || this.maps.set(e, r = new cF(e, t, this.check)), r;
                                case "message":
                                    return cU(e, t, this.check);
                                case "scalar":
                                    return void 0 === t ? lX(e.scalar, !1) : cj(e, t);
                                case "enum":
                                    return null != t ? t : e.enum.values[0].number
                            }
                        }
                    }, {
                        key: "set",
                        value: function(e, t) {
                            if (cL(this.message, e), this.check) {
                                var n, r = function(e, t) {
                                    var n, r = "list" == e.fieldKind ? ci(t, e) : "map" == e.fieldKind ? co(t, e) : cm(e, t);
                                    if (!0 !== r) {
                                        switch (e.fieldKind) {
                                            case "list":
                                                n = "expected ".concat(c_(e), ", got ").concat(cg(t));
                                                break;
                                            case "map":
                                                n = "expected ".concat(cE(e), ", got ").concat(cg(t));
                                                break;
                                            default:
                                                n = cy(e, t, r)
                                        }
                                        return new cr(e, n)
                                    }
                                }(e, t);
                                if (r) throw r
                            }
                            n = "message" == e.fieldKind ? cP(e, t) : co(t) || ci(t) ? t[lW] : cM(e, t), lj(this.message, e, n)
                        }
                    }, {
                        key: "getUnknown",
                        value: function() {
                            return this.message.$unknown
                        }
                    }, {
                        key: "setUnknown",
                        value: function(e) {
                            this.message.$unknown = e
                        }
                    }]), e
                }();

            function cL(e, t) {
                if (t.parent.typeName !== e.$typeName) throw new cr(t, "cannot use ".concat(t.toString(), " with message ").concat(e.$typeName), "ForeignFieldError")
            }
            var cB = function() {
                    function e(t, n, r) {
                        tP(this, e), this._field = t, this._arr = this[lW] = n, this.check = r
                    }
                    return tX(e, [{
                        key: "field",
                        value: function() {
                            return this._field
                        }
                    }, {
                        key: "size",
                        get: function() {
                            return this._arr.length
                        }
                    }, {
                        key: "get",
                        value: function(e) {
                            var t = this._arr[e];
                            return void 0 === t ? void 0 : cW(this._field, t, this.check)
                        }
                    }, {
                        key: "set",
                        value: function(e, t) {
                            if (e < 0 || e >= this._arr.length) throw new cr(this._field, "list item #".concat(e + 1, ": out of range"));
                            if (this.check) {
                                var n = cv(this._field, e, t);
                                if (n) throw n
                            }
                            this._arr[e] = cX(this._field, t)
                        }
                    }, {
                        key: "add",
                        value: function(e) {
                            if (this.check) {
                                var t = cv(this._field, this._arr.length, e);
                                if (t) throw t
                            }
                            this._arr.push(cX(this._field, e))
                        }
                    }, {
                        key: "clear",
                        value: function() {
                            this._arr.splice(0, this._arr.length)
                        }
                    }, {
                        key: Symbol.iterator,
                        value: function() {
                            return this.values()
                        }
                    }, {
                        key: "keys",
                        value: function() {
                            return this._arr.keys()
                        }
                    }, {
                        key: "values",
                        value: function() {
                            var e, t, n, r, a, i, o;
                            return r$(this, function(u) {
                                switch (u.label) {
                                    case 0:
                                        e = !0, t = !1, n = void 0, u.label = 1;
                                    case 1:
                                        u.trys.push([1, 6, 7, 8]), r = this._arr[Symbol.iterator](), u.label = 2;
                                    case 2:
                                        if (e = (a = r.next()).done) return [3, 5];
                                        return i = a.value, [4, cW(this._field, i, this.check)];
                                    case 3:
                                        u.sent(), u.label = 4;
                                    case 4:
                                        return e = !0, [3, 2];
                                    case 5:
                                        return [3, 8];
                                    case 6:
                                        return o = u.sent(), t = !0, n = o, [3, 8];
                                    case 7:
                                        try {
                                            e || null == r.return || r.return()
                                        } finally {
                                            if (t) throw n
                                        }
                                        return [7];
                                    case 8:
                                        return [2]
                                }
                            })
                        }
                    }, {
                        key: "entries",
                        value: function() {
                            var e;
                            return r$(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        e = 0, t.label = 1;
                                    case 1:
                                        if (!(e < this._arr.length)) return [3, 4];
                                        return [4, [e, cW(this._field, this._arr[e], this.check)]];
                                    case 2:
                                        t.sent(), t.label = 3;
                                    case 3:
                                        return e++, [3, 1];
                                    case 4:
                                        return [2]
                                }
                            })
                        }
                    }]), e
                }(),
                cF = function() {
                    function e(t, n) {
                        var r = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2];
                        tP(this, e), this.obj = this[lW] = null != n ? n : {}, this.check = r, this._field = t
                    }
                    return tX(e, [{
                        key: "field",
                        value: function() {
                            return this._field
                        }
                    }, {
                        key: "set",
                        value: function(e, t) {
                            if (this.check) {
                                var n, r, a = function(e, t, n) {
                                    var r = ch(t, e.mapKey);
                                    if (!0 !== r) return new cr(e, "invalid map key: ".concat(cy({
                                        scalar: e.mapKey
                                    }, t, r)));
                                    var a = cm(e, n);
                                    if (!0 !== a) return new cr(e, "map entry ".concat(cg(t), ": ").concat(cy(e, n, a)))
                                }(this._field, e, t);
                                if (a) throw a
                            }
                            return this.obj[cY(e)] = (n = this._field, r = t, "message" == n.mapKind ? cP(n, r) : cM(n, r)), this
                        }
                    }, {
                        key: "delete",
                        value: function(e) {
                            var t = cY(e),
                                n = Object.prototype.hasOwnProperty.call(this.obj, t);
                            return n && delete this.obj[t], n
                        }
                    }, {
                        key: "clear",
                        value: function() {
                            var e = !0,
                                t = !1,
                                n = void 0;
                            try {
                                for (var r, a = Object.keys(this.obj)[Symbol.iterator](); !(e = (r = a.next()).done); e = !0) {
                                    var i = r.value;
                                    delete this.obj[i]
                                }
                            } catch (e) {
                                t = !0, n = e
                            } finally {
                                try {
                                    e || null == a.return || a.return()
                                } finally {
                                    if (t) throw n
                                }
                            }
                        }
                    }, {
                        key: "get",
                        value: function(e) {
                            var t = this.obj[cY(e)];
                            return void 0 !== t && (t = cD(this._field, t, this.check)), t
                        }
                    }, {
                        key: "has",
                        value: function(e) {
                            return Object.prototype.hasOwnProperty.call(this.obj, cY(e))
                        }
                    }, {
                        key: "keys",
                        value: function() {
                            var e, t, n, r, a, i;
                            return r$(this, function(o) {
                                switch (o.label) {
                                    case 0:
                                        e = !0, t = !1, n = void 0, o.label = 1;
                                    case 1:
                                        o.trys.push([1, 6, 7, 8]), r = Object.keys(this.obj)[Symbol.iterator](), o.label = 2;
                                    case 2:
                                        if (e = (a = r.next()).done) return [3, 5];
                                        return [4, cG(a.value, this._field.mapKey)];
                                    case 3:
                                        o.sent(), o.label = 4;
                                    case 4:
                                        return e = !0, [3, 2];
                                    case 5:
                                        return [3, 8];
                                    case 6:
                                        return i = o.sent(), t = !0, n = i, [3, 8];
                                    case 7:
                                        try {
                                            e || null == r.return || r.return()
                                        } finally {
                                            if (t) throw n
                                        }
                                        return [7];
                                    case 8:
                                        return [2]
                                }
                            })
                        }
                    }, {
                        key: "entries",
                        value: function() {
                            var e, t, n, r, a, i, o;
                            return r$(this, function(u) {
                                switch (u.label) {
                                    case 0:
                                        e = !0, t = !1, n = void 0, u.label = 1;
                                    case 1:
                                        u.trys.push([1, 6, 7, 8]), r = Object.entries(this.obj)[Symbol.iterator](), u.label = 2;
                                    case 2:
                                        if (e = (a = r.next()).done) return [3, 5];
                                        return [4, [cG((i = a.value)[0], this._field.mapKey), cD(this._field, i[1], this.check)]];
                                    case 3:
                                        u.sent(), u.label = 4;
                                    case 4:
                                        return e = !0, [3, 2];
                                    case 5:
                                        return [3, 8];
                                    case 6:
                                        return o = u.sent(), t = !0, n = o, [3, 8];
                                    case 7:
                                        try {
                                            e || null == r.return || r.return()
                                        } finally {
                                            if (t) throw n
                                        }
                                        return [7];
                                    case 8:
                                        return [2]
                                }
                            })
                        }
                    }, {
                        key: Symbol.iterator,
                        value: function() {
                            return this.entries()
                        }
                    }, {
                        key: "size",
                        get: function() {
                            return Object.keys(this.obj).length
                        }
                    }, {
                        key: "values",
                        value: function() {
                            var e, t, n, r, a, i, o;
                            return r$(this, function(u) {
                                switch (u.label) {
                                    case 0:
                                        e = !0, t = !1, n = void 0, u.label = 1;
                                    case 1:
                                        u.trys.push([1, 6, 7, 8]), r = Object.values(this.obj)[Symbol.iterator](), u.label = 2;
                                    case 2:
                                        if (e = (a = r.next()).done) return [3, 5];
                                        return i = a.value, [4, cD(this._field, i, this.check)];
                                    case 3:
                                        u.sent(), u.label = 4;
                                    case 4:
                                        return e = !0, [3, 2];
                                    case 5:
                                        return [3, 8];
                                    case 6:
                                        return o = u.sent(), t = !0, n = o, [3, 8];
                                    case 7:
                                        try {
                                            e || null == r.return || r.return()
                                        } finally {
                                            if (t) throw n
                                        }
                                        return [7];
                                    case 8:
                                        return [2]
                                }
                            })
                        }
                    }, {
                        key: "forEach",
                        value: function(e, t) {
                            var n = !0,
                                r = !1,
                                a = void 0;
                            try {
                                for (var i, o = this.entries()[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                    var u = i.value;
                                    e.call(t, u[1], u[0], this)
                                }
                            } catch (e) {
                                r = !0, a = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
                                } finally {
                                    if (r) throw a
                                }
                            }
                        }
                    }]), e
                }();

            function cP(e, t) {
                return cu(t) ? cw(t.message.$typeName) && !e.oneof && "message" == e.fieldKind ? t.message.value : "google.protobuf.Struct" == t.desc.typeName && "google.protobuf.Value" != e.parent.typeName ? function e(t) {
                    var n = {},
                        r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = Object.entries(t.fields)[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = tF(o.value, 2),
                                l = s[0],
                                c = s[1];
                            n[l] = function t(n) {
                                switch (n.kind.case) {
                                    case "structValue":
                                        return e(n.kind.value);
                                    case "listValue":
                                        return n.kind.value.values.map(t);
                                    case "nullValue":
                                    case void 0:
                                        return null;
                                    default:
                                        return n.kind.value
                                }
                            }(c)
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                    return n
                }(t.message) : t.message : t
            }

            function cU(e, t, n) {
                return void 0 !== t && (cS(e.message) && !e.oneof && "message" == e.fieldKind ? t = {
                    $typeName: e.message.typeName,
                    value: cj(e.message.fields[0], t)
                } : "google.protobuf.Struct" == e.message.typeName && "google.protobuf.Value" != e.parent.typeName && ca(t) && (t = function e(t) {
                    var n = {
                        $typeName: "google.protobuf.Struct",
                        fields: {}
                    };
                    if (ca(t)) {
                        var r = !0,
                            a = !1,
                            i = void 0;
                        try {
                            for (var o, u = Object.entries(t)[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                var s = tF(o.value, 2),
                                    l = s[0],
                                    c = s[1];
                                n.fields[l] = function t(n) {
                                    var r = {
                                        $typeName: "google.protobuf.Value",
                                        kind: {
                                            case: void 0
                                        }
                                    };
                                    switch (void 0 === n ? "undefined" : (0, tW._)(n)) {
                                        case "number":
                                            r.kind = {
                                                case: "numberValue",
                                                value: n
                                            };
                                            break;
                                        case "string":
                                            r.kind = {
                                                case: "stringValue",
                                                value: n
                                            };
                                            break;
                                        case "boolean":
                                            r.kind = {
                                                case: "boolValue",
                                                value: n
                                            };
                                            break;
                                        case "object":
                                            if (null === n) r.kind = {
                                                case: "nullValue",
                                                value: 0
                                            };
                                            else if (Array.isArray(n)) {
                                                var a = {
                                                    $typeName: "google.protobuf.ListValue",
                                                    values: []
                                                };
                                                if (Array.isArray(n)) {
                                                    var i = !0,
                                                        o = !1,
                                                        u = void 0;
                                                    try {
                                                        for (var s, l = n[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                                                            var c = s.value;
                                                            a.values.push(t(c))
                                                        }
                                                    } catch (e) {
                                                        o = !0, u = e
                                                    } finally {
                                                        try {
                                                            i || null == l.return || l.return()
                                                        } finally {
                                                            if (o) throw u
                                                        }
                                                    }
                                                }
                                                r.kind = {
                                                    case: "listValue",
                                                    value: a
                                                }
                                            } else r.kind = {
                                                case: "structValue",
                                                value: e(n)
                                            }
                                    }
                                    return r
                                }(c)
                            }
                        } catch (e) {
                            a = !0, i = e
                        } finally {
                            try {
                                r || null == u.return || u.return()
                            } finally {
                                if (a) throw i
                            }
                        }
                    }
                    return n
                }(t))), new cZ(e.message, t, n)
            }

            function cX(e, t) {
                return "message" == e.listKind ? cP(e, t) : cM(e, t)
            }

            function cW(e, t, n) {
                return "message" == e.listKind ? cU(e, t, n) : cj(e, t)
            }

            function cD(e, t, n) {
                return "message" == e.mapKind ? cU(e, t, n) : t
            }

            function cY(e) {
                return "string" == typeof e || "number" == typeof e ? e : String(e)
            }

            function cG(e, t) {
                switch (t) {
                    case eZ.STRING:
                        break;
                    case eZ.INT32:
                    case eZ.FIXED32:
                    case eZ.UINT32:
                    case eZ.SFIXED32:
                    case eZ.SINT32:
                        var n = Number.parseInt(e);
                        if (Number.isFinite(n)) return n;
                        break;
                    case eZ.BOOL:
                        switch (e) {
                            case "true":
                                return !0;
                            case "false":
                                return !1
                        }
                        break;
                    case eZ.UINT64:
                    case eZ.FIXED64:
                        try {
                            return lF.uParse(e)
                        } catch (e) {}
                        break;
                    default:
                        try {
                            return lF.parse(e)
                        } catch (e) {}
                }
                return e
            }

            function cj(e, t) {
                switch (e.scalar) {
                    case eZ.INT64:
                    case eZ.SFIXED64:
                    case eZ.SINT64:
                        "longAsString" in e && e.longAsString && "string" == typeof t && (t = lF.parse(t));
                        break;
                    case eZ.FIXED64:
                    case eZ.UINT64:
                        "longAsString" in e && e.longAsString && "string" == typeof t && (t = lF.uParse(t))
                }
                return t
            }

            function cM(e, t) {
                switch (e.scalar) {
                    case eZ.INT64:
                    case eZ.SFIXED64:
                    case eZ.SINT64:
                        "longAsString" in e && e.longAsString ? t = String(t) : ("string" == typeof t || "number" == typeof t) && (t = lF.parse(t));
                        break;
                    case eZ.FIXED64:
                    case eZ.UINT64:
                        "longAsString" in e && e.longAsString ? t = String(t) : ("string" == typeof t || "number" == typeof t) && (t = lF.uParse(t))
                }
                return t
            }

            function cz(e, t, n, r, a) {
                if (++n.depth > n.recursionLimit) throw Error("cannot decode ".concat(e.desc, " from binary: maximum recursion depth of ").concat(n.recursionLimit, " reached"));
                for (var i = r ? t.len : t.pos + a, o = null != (u = e.getUnknown()) ? u : []; t.pos < i && (s = (c = tF(t.tag(), 2))[0], l = c[1], !r || l != e1.EndGroup);) {
                    var u, s, l, c, f = e.findNumber(s);
                    if (!f) {
                        var d = n.recursionLimit - n.depth,
                            p = t.skip(l, s, d);
                        n.readUnknownFields && o.push({
                            no: s,
                            wireType: l,
                            data: p
                        });
                        continue
                    }! function(e, t, n, r, a) {
                        var i;
                        switch (n.fieldKind) {
                            case "scalar":
                                e.set(n, cK(t, n.scalar, n.utf8Validation));
                                break;
                            case "enum":
                                var o = cK(t, eZ.INT32);
                                if (n.enum.open) e.set(n, o);
                                else if (n.enum.values.some(function(e) {
                                        return e.number === o
                                    })) e.set(n, o);
                                else if (a.readUnknownFields) {
                                    var u = [];
                                    lZ(o, u);
                                    var s = null != (i = e.getUnknown()) ? i : [];
                                    s.push({
                                        no: n.number,
                                        wireType: r,
                                        data: new Uint8Array(u)
                                    }), e.setUnknown(s)
                                }
                                break;
                            case "message":
                                e.set(n, cJ(t, a, n, e.get(n)));
                                break;
                            case "list":
                                ! function(e, t, n, r) {
                                    var a, i = n.field();
                                    if ("message" === i.listKind) return n.add(cJ(e, r, i));
                                    var o = null != (a = i.scalar) ? a : eZ.INT32;
                                    if (t != e1.LengthDelimited || o == eZ.STRING || o == eZ.BYTES) return n.add(cK(e, o, i.utf8Validation));
                                    for (var u = e.uint32() + e.pos; e.pos < u;) n.add(cK(e, o, i.utf8Validation))
                                }(t, r, e.get(n), a);
                                break;
                            case "map":
                                ! function(e, t, n) {
                                    for (var r, a, i = t.field(), o = e.uint32(), u = e.pos + o; e.pos < u;) switch (tF(e.tag(), 1)[0]) {
                                        case 1:
                                            r = cK(e, i.mapKey, i.utf8Validation);
                                            break;
                                        case 2:
                                            switch (i.mapKind) {
                                                case "scalar":
                                                    a = cK(e, i.scalar, i.utf8Validation);
                                                    break;
                                                case "enum":
                                                    a = e.int32();
                                                    break;
                                                case "message":
                                                    a = cJ(e, n, i)
                                            }
                                    }
                                    if (void 0 === r && (r = lX(i.mapKey, !1)), void 0 === a) switch (i.mapKind) {
                                        case "scalar":
                                            a = lX(i.scalar, !1);
                                            break;
                                        case "enum":
                                            a = i.enum.values[0].number;
                                            break;
                                        case "message":
                                            a = cV(i.message, void 0, !1)
                                    }
                                    t.set(r, a)
                                }(t, e.get(n), a)
                        }
                    }(e, t, f, l, n)
                }
                if (r && (l != e1.EndGroup || s !== a)) throw Error("invalid end group tag");
                o.length > 0 && e.setUnknown(o), n.depth--
            }

            function cJ(e, t, n, r) {
                var a = n.delimitedEncoding,
                    i = null != r ? r : cV(n.message, void 0, !1);
                return cz(i, e, t, a, a ? n.number : e.uint32()), i
            }

            function cK(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2];
                switch (t) {
                    case eZ.STRING:
                        return e.string(n);
                    case eZ.BOOL:
                        return e.bool();
                    case eZ.DOUBLE:
                        return e.double();
                    case eZ.FLOAT:
                        return e.float();
                    case eZ.INT32:
                        return e.int32();
                    case eZ.INT64:
                        return e.int64();
                    case eZ.UINT64:
                        return e.uint64();
                    case eZ.FIXED64:
                        return e.fixed64();
                    case eZ.BYTES:
                        return e.bytes();
                    case eZ.FIXED32:
                        return e.fixed32();
                    case eZ.SFIXED32:
                        return e.sfixed32();
                    case eZ.SFIXED64:
                        return e.sfixed64();
                    case eZ.SINT64:
                        return e.sint64();
                    case eZ.UINT32:
                        return e.uint32();
                    case eZ.SINT32:
                        return e.sint32()
                }
            }

            function cH(e, t) {
                var n, r, a, i, o = (n = ct, r = function(e) {
                    var t = function() {
                            if (!eC) {
                                eC = [];
                                for (var e = (eV || (eV = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".split("")).slice(0, -2).concat("-", "_"), eV), t = 0; t < e.length; t++) eC[e[t].charCodeAt(0)] = t;
                                eC[45] = e.indexOf("+"), eC[95] = e.indexOf("/")
                            }
                            return eC
                        }(),
                        n = 3 * e.length / 4;
                    "=" == e[e.length - 2] ? n -= 2 : "=" == e[e.length - 1] && (n -= 1);
                    for (var r, a = new Uint8Array(n), i = 0, o = 0, u = 0, s = 0; s < e.length; s++) {
                        if (void 0 === (r = t[e.charCodeAt(s)])) switch (e[s]) {
                            case "=":
                                o = 0;
                            case "\n":
                            case "\r":
                            case "	":
                            case " ":
                                continue;
                            default:
                                throw Error("invalid base64 string")
                        }
                        switch (o) {
                            case 0:
                                u = r, o = 1;
                                break;
                            case 1:
                                a[i++] = u << 2 | (48 & r) >> 4, u = r, o = 2;
                                break;
                            case 2:
                                a[i++] = (15 & u) << 4 | (60 & r) >> 2, u = r, o = 3;
                                break;
                            case 3:
                                a[i++] = (3 & u) << 6 | r, o = 0
                        }
                    }
                    if (1 == o) throw Error("invalid base64 string");
                    return a.subarray(0, i)
                }(e), cz(a = cV(n, void 0, !1), new cf(r), Object.assign(Object.assign({
                    readUnknownFields: !0,
                    recursionLimit: 100
                }, void 0), {
                    depth: 0
                }), !1, r.byteLength), a.message);
                return o.messageType.forEach(lM), o.dependency = null != (i = null == t ? void 0 : t.map(function(e) {
                    return e.proto.name
                })) ? i : [], lJ(o, function(e) {
                    return null == t ? void 0 : t.find(function(t) {
                        return t.proto.name === e
                    })
                }).getFile(o.name)
            }
            var cQ = cH("Ch9ldmVudC9ldmVudF9maWVsZF9vcHRpb25zLnByb3RvEgVldmVudCIlCgtKc29uT3B0aW9ucxIWCg5wYXJhbWV0ZXJfbmFtZRgBIAEoCSI6CgxGcm9zdE9wdGlvbnMSFAoMaXNfdHRsX2ZpZWxkGAEgASgIEhQKDGlzX3RpbWVzdGFtcBgCIAEoCCIjCgtTaW5rT3B0aW9ucxIUCgxpc19rZXlfZmllbGQYASABKAgiKQoQRXZlbnRNZXRhT3B0aW9ucxIVCg1pc19ldmVudF90aW1lGAEgASgIIskFCg5BdWdtZW50T3B0aW9ucxIcChRkZXJpdmVfdXNlcl9rZXlfZnJvbRgBIAEoCRIhChhhZGRfYWNjb3VudF9jb3VudHJ5X2NvZGUY7wcgASgIEhgKD2FkZF9hZ2VfYnJhY2tldBjrByABKAgSIAoXYWRkX2FwcGxpY2FibGVfcG9saWNpZXMY8QcgASgIEh0KFGFkZF9hcHBsaWNhdGlvbl9uYW1lGPcHIAEoCBIcChNhZGRfYXV0aF9zZXNzaW9uX2lkGPgHIAEoCBIiChlhZGRfYXV0aGVudGljYXRlZF91c2VyX2lkGOwHIAEoCBIjChphZGRfYXV0aGVudGljYXRlZF91c2VyX2tleRj1ByABKAgSHwoWYWRkX2Jyb3dzZXJfdHJhY2tlcl9pZBjqByABKAgSJQocYWRkX2Vudmlyb25tZW50X2FiYnJldmlhdGlvbhjwByABKAgSGQoQYWRkX2V2ZW50X3RhcmdldBjRDyABKAgSFwoOYWRkX2V2ZW50X3R5cGUY0g8gASgIEh0KFGFkZF9odHRwX2ZpbmdlcnByaW50GPkHIAEoCBIaChFhZGRfcGxhdGZvcm1fdHlwZRjpByABKAgSHQoUYWRkX3BsYXRmb3JtX3R5cGVfaWQY/AcgASgIEhAKB2FkZF9yY2MY9gcgASgIEiEKGGFkZF9yZXF1ZXN0X2NvdW50cnlfY29kZRjuByABKAgSFwoOYWRkX3JlcXVlc3RfaXAY7QcgASgIEiEKGGFkZF90ZW5jZW50X2FjY2Vzc190b2tlbhjzByABKAgSHAoTYWRkX3RlbmNlbnRfb3Blbl9pZBjyByABKAgSHAoTYWRkX3Rsc19maW5nZXJwcmludBj6ByABKAgSFwoOYWRkX3VzZXJfYWdlbnQY9AcgASgIEhgKD2FkZF91c2VyX29yaWdpbhj7ByABKAgiSgoKUElJT3B0aW9ucxISCgppc191c2VyX2lkGAEgASgIEhMKC2lzX3VzZXJfa2V5GAMgASgIEhMKC3BvbGljeV90YWdzGAIgAygJIkYKFENvbXBhdGliaWxpdHlPcHRpb25zEhcKD2lzX2V2ZW50X3RhcmdldBgBIAEoCBIVCg1pc19ldmVudF90eXBlGAIgASgIIk4KGkZyb3N0RmVhdHVyZUxvZ2dpbmdPcHRpb25zEhcKD3JlZ2lzdGVyZWRfbmFtZRgBIAEoCRIXCg9mZWF0dXJlX3NlcnZpY2UYAiABKAkiSAoaRnJvc3RGZWF0dXJlU2VydmljZU9wdGlvbnMSFAoMZmVhdHVyZV92aWV3GAEgASgJEhQKDGZlYXR1cmVfbmFtZRgCIAEoCTpMCgRtZXRhEh0uZ29vZ2xlLnByb3RvYnVmLkZpZWxkT3B0aW9ucxjhpxIgASgLMhcuZXZlbnQuRXZlbnRNZXRhT3B0aW9uc1IEbWV0YTpQCgdhdWdtZW50Eh0uZ29vZ2xlLnByb3RvYnVmLkZpZWxkT3B0aW9ucxjipxIgASgLMhUuZXZlbnQuQXVnbWVudE9wdGlvbnNSB2F1Z21lbnQ6RAoDcGlpEh0uZ29vZ2xlLnByb3RvYnVmLkZpZWxkT3B0aW9ucxjjpxIgASgLMhEuZXZlbnQuUElJT3B0aW9uc1IDcGlpOkcKBGpzb24SHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGOSnEiABKAsyEi5ldmVudC5Kc29uT3B0aW9uc1IEanNvbjpHCgRzaW5rEh0uZ29vZ2xlLnByb3RvYnVmLkZpZWxkT3B0aW9ucxjlpxIgASgLMhIuZXZlbnQuU2lua09wdGlvbnNSBHNpbms6SgoFZnJvc3QSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGOanEiABKAsyEy5ldmVudC5Gcm9zdE9wdGlvbnNSBWZyb3N0OmIKDWNvbXBhdGliaWxpdHkSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGOenEiABKAsyGy5ldmVudC5Db21wYXRpYmlsaXR5T3B0aW9uc1INY29tcGF0aWJpbGl0eTp2ChVmcm9zdF9mZWF0dXJlX2xvZ2dpbmcSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGOinEiABKAsyIS5ldmVudC5Gcm9zdEZlYXR1cmVMb2dnaW5nT3B0aW9uc1ITZnJvc3RGZWF0dXJlTG9nZ2luZzp2ChVmcm9zdF9mZWF0dXJlX3NlcnZpY2USHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGOmnEiABKAsyIS5ldmVudC5Gcm9zdEZlYXR1cmVTZXJ2aWNlT3B0aW9uc1ITZnJvc3RGZWF0dXJlU2VydmljZUI9Wi5naXRodWIucmJ4LmNvbS9yb2Jsb3gvc2NoZW1hLXByb3RvZ2VuL2dvL2V2ZW50ogIKTk9UX0lOX1VTRWIGcHJvdG8z", [ce]),
                cq = cH("ChtldmVudC91c2VyX2V2ZW50X2Jhc2UucHJvdG8SBWV2ZW50It4HCg1Vc2VyRXZlbnRCYXNlEiUKB3VzZXJfaWQYASABKANCD5K+kgED4D4Bmr6SAQIIAUgAiAEBEiYKCHVzZXJfa2V5GAIgASgJQg+SvpIBA6g/AZq+kgECGAFIAYgBARIgCgljbGllbnRfaXAYAyABKAlCCJK+kgED6D4BSAKIAQESIQoKdXNlcl9hZ2VudBgEIAEoCUIIkr6SAQOgPwFIA4gBARInChBwbGF0Zm9ybV90eXBlX2lkGAUgASgDQgiSvpIBA+A/AUgEiAEBEikKEmJyb3dzZXJfdHJhY2tlcl9pZBgGIAEoA0IIkr6SAQPQPgFIBYgBARIoChFpc190cnVzdGVkX3NvdXJjZRgHIAEoCEIIkr6SAQOwPwFIBogBARIiCgt1c2VyX29yaWdpbhgIIAEoCUIIkr6SAQPYPwFIB4gBARIdCgZ0YXJnZXQYCSABKAlCCJK+kgEDiH0BSAiIAQESIQoKZXZlbnRfdHlwZRgKIAEoCUIIkr6SAQOQfQFICYgBARIfCghhcHBfbmFtZRgLIAEoCUIIkr6SAQO4PwFICogBARIxChtpbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHMYDCABKANCB4q+kgECCAFIC4gBARJEChFldmVudF9zdHJlYW1fdGFncxgNIAMoCzIpLmV2ZW50LlVzZXJFdmVudEJhc2UuRXZlbnRTdHJlYW1UYWdzRW50cnkSJgoPYXV0aF9zZXNzaW9uX2lkGA4gASgJQgiSvpIBA8A/AUgMiAEBEicKEGh0dHBfZmluZ2VycHJpbnQYDyABKAlCCJK+kgEDyD8BSA2IAQESJgoPdGxzX2ZpbmdlcnByaW50GBAgASgJQgiSvpIBA9A/AUgOiAEBGjYKFEV2ZW50U3RyZWFtVGFnc0VudHJ5EgsKA2tleRgBIAEoCRINCgV2YWx1ZRgCIAEoCToCOAFCCgoIX3VzZXJfaWRCCwoJX3VzZXJfa2V5QgwKCl9jbGllbnRfaXBCDQoLX3VzZXJfYWdlbnRCEwoRX3BsYXRmb3JtX3R5cGVfaWRCFQoTX2Jyb3dzZXJfdHJhY2tlcl9pZEIUChJfaXNfdHJ1c3RlZF9zb3VyY2VCDgoMX3VzZXJfb3JpZ2luQgkKB190YXJnZXRCDQoLX2V2ZW50X3R5cGVCCwoJX2FwcF9uYW1lQh4KHF9pbmdlc3Rpb25fdGltZV9taWxsaXNlY29uZHNCEgoQX2F1dGhfc2Vzc2lvbl9pZEITChFfaHR0cF9maW5nZXJwcmludEISChBfdGxzX2ZpbmdlcnByaW50QjBaLmdpdGh1Yi5yYnguY29tL3JvYmxveC9zY2hlbWEtcHJvdG9nZW4vZ28vZXZlbnRiBnByb3RvMw", [cQ]),
                c$ = cH("CjFldmVudHN0cmVhbS9jb3JlL2hpdmVfdGFibGVfbWVzc2FnZV9vcHRpb25zLnByb3RvEhBldmVudHN0cmVhbS5jb3JlIuoBChBIaXZlVGFibGVPcHRpb25zEg4KBnNjaGVtYRgBIAEoCRIMCgRuYW1lGAIgASgJEjEKBHR5cGUYAyABKA4yHy5ldmVudHN0cmVhbS5jb3JlLkhpdmVUYWJsZVR5cGVCAhgBEhcKD3BhcnRpdGlvbl9vcmRlchgEIAEoCRIpCiFyZXRlbnRpb25fb2Zfd2FybV9zdG9yYWdlX2luX2RheXMYBSABKAMSKQohcmV0ZW50aW9uX29mX2NvbGRfc3RvcmFnZV9pbl9kYXlzGAYgASgDEhYKDmRhdGFfbGFrZV9uYW1lGAcgASgJIo4CCgxLYWZrYU9wdGlvbnMSFgoObnVtX3BhcnRpdGlvbnMYASABKAUSHgoWbnVtX3BhcnRpdGlvbnNfc3RhZ2luZxgCIAEoBRIcChRwYXJ0aXRpb25fa2V5X2ZpZWxkcxgDIAMoCRIfChdvbWl0X3NjaGVtYV9yZWdpc3RyeV9pZBgEIAEoCBIyCgtjb21wcmVzc2lvbhgFIAEoDjIdLmV2ZW50c3RyZWFtLmNvcmUuQ29tcHJlc3Npb24SFgoOcWFhc19uYW1lc3BhY2UYBiABKAkSHQoVYWxsb3dfdW5zYWZlX2RlbGl2ZXJ5GAcgASgIEhwKFGFsbG93ZWRfaW5fdHJheV9tb2RlGAggASgIInsKEURhdGFWb2x1bWVPcHRpb25zEiQKHGV4cGVjdGVkX3BlYWtfZXZlbnRzX3Blcl9zZWMYASABKAMSKwojZXhwZWN0ZWRfbWF4X3NpemVfb2ZfZXZlbnRfaW5fYnl0ZXMYAiABKAMSEwoLc2FtcGxlX3JhdGUYAyABKAIizAIKEERhdGFNb2RlbE9wdGlvbnMSLQoJZGF0YV90aWVyGAEgASgOMhouZXZlbnRzdHJlYW0uY29yZS5EYXRhVGllchISCgZvd25lcnMYAiADKAlCAhgBEhgKDG9uY2FsbF90ZWFtcxgDIAMoCUICGAESGgoScHJvZHVjZXJfYXBwX25hbWVzGAQgAygJEhoKEmNvbnN1bWVyX2FwcF9uYW1lcxgFIAMoCRIcChRhZ2dyZWdhdGVfZGltZW5zaW9ucxgGIAMoCRImCgVvd25lchgHIAEoCzIXLmV2ZW50c3RyZWFtLmNvcmUuT3duZXISFgoOc2xhY2tfY2hhbm5lbHMYCCADKAkSGgoScGFnZXJkdXR5X3NlcnZpY2VzGAkgAygJEg4KBmVtYWlscxgKIAMoCRIZChFwb2ludHNfb2ZfY29udGFjdBgLIAMoCSKvBAoLRXZlbnRTY2hlbWESEwoLc2NoZW1hX25hbWUYASABKAkSMAoLZXZlbnRfdHlwZXMYAiADKAsyGy5ldmVudHN0cmVhbS5jb3JlLkV2ZW50VHlwZRIzCg1lYWFzX2VudGl0aWVzGAcgAygLMhwuZXZlbnRzdHJlYW0uY29yZS5FYWFzRW50aXR5EjgKD2RhdGFiYXNlX3RhYmxlcxgIIAMoCzIfLmV2ZW50c3RyZWFtLmNvcmUuRGF0YWJhc2VUYWJsZRJHChBzaW5rX2Rlc3RpbmF0aW9uGAMgASgOMi0uZXZlbnRzdHJlYW0uY29yZS5FdmVudFNjaGVtYS5TaW5rRGVzdGluYXRpb24SMQoJZGF0YV90aWVyGAQgASgOMhouZXZlbnRzdHJlYW0uY29yZS5EYXRhVGllckICGAESEQoFb3duZXIYBSABKAlCAhgBEhMKC2thZmthX3RvcGljGAYgASgJIsUBCg9TaW5rRGVzdGluYXRpb24SCAoETk9ORRAAEhUKDUZJUkVIT1NFX09OTFkQARoCCAESEgoKS0FGS0FfT05MWRACGgIIARIaChJGSVJFSE9TRV9BTkRfS0FGS0EQAxoCCAESIwobRklSRUhPU0VfQU5EX0tBRktBX0FORF9RQUFTEAQaAggBEhYKDktBRktBX0FORF9RQUFTEAUaAggBEg0KCVFBQVNfT05MWRAGEhUKEUZJUkVIT1NFX0FORF9RQUFTEAcisQIKCUV2ZW50VHlwZRIOCgZ0YXJnZXQYASABKAkSDAoEbmFtZRgCIAEoCRJLChBmaWVsZFJlZ2V4RmlsdGVyGAMgAygLMjEuZXZlbnRzdHJlYW0uY29yZS5FdmVudFR5cGUuRmllbGRSZWdleEZpbHRlckVudHJ5EkAKDWNvbXBhdGliaWxpdHkYBCABKA4yKS5ldmVudHN0cmVhbS5jb3JlLkV2ZW50VHlwZS5Db21wYXRpYmlsaXR5GjcKFUZpZWxkUmVnZXhGaWx0ZXJFbnRyeRILCgNrZXkYASABKAkSDQoFdmFsdWUYAiABKAk6AjgBIj4KDUNvbXBhdGliaWxpdHkSCwoHREVGQVVMVBAAEiAKHERVQUxfV1JJVEVfVE9fRVZFTlRTX1BBUlFVRVQQASI8CgpFYWFzRW50aXR5EhgKEGZ1bGxfZW50aXR5X25hbWUYASABKAkSFAoMZW50aXR5X2dyb3VwGAIgASgJIlEKDURhdGFiYXNlVGFibGUSFQoNZGF0YWJhc2VfbmFtZRgBIAEoCRISCgp0YWJsZV9uYW1lGAIgASgJEhUKDWRhdGFiYXNlX3R5cGUYAyABKAkijAEKBU93bmVyEgsKA29yZxgBIAEoCRIMCgR0ZWFtGAIgASgJEhAKA3BvZBgDIAEoCUgAiAEBEhMKBnJvc19pZBgEIAEoA0gBiAEBEhsKDmJ1c2luZXNzX2dyb3VwGAUgASgJSAKIAQFCBgoEX3BvZEIJCgdfcm9zX2lkQhEKD19idXNpbmVzc19ncm91cCKkAQoLQXV0aE9wdGlvbnMSPgoMYXV0aF9tZXRob2RzGAEgAygOMiguZXZlbnRzdHJlYW0uY29yZS5BdXRoT3B0aW9ucy5BdXRoTWV0aG9kIlUKCkF1dGhNZXRob2QSCwoHTk9fQVVUSBAAEgwKCElOVEVSTkFMEAESBwoDUkNDEAISFgoSQVVUSEVOVElDQVRFRF9VU0VSEAMSCwoHQVBJX0tFWRAEIpwCCgtHZHByT3B0aW9ucxI5CgNwaWkYASABKA4yJy5ldmVudHN0cmVhbS5jb3JlLkdkcHJPcHRpb25zLlBpaU1ldGhvZEgAiAEBEiEKFGNkY19hcmNoaXZlcl9lbmFibGVkGAIgASgISAGIAQEijQEKCVBpaU1ldGhvZBIRCg1TRVRfVVNFUl9LRVlTEAASEAoMU0VUX1VTRVJfSURTEAESOAo0QlJFQUtfR0RQUl9DT01QTElBTkNFX0FORF9TRVRfQk9USF9VU0VSX0lEU19BTkRfS0VZUxACEiEKHVNFVF9ORUlUSEVSX1VTRVJfS0VZU19OT1JfSURTEANCBgoEX3BpaUIXChVfY2RjX2FyY2hpdmVyX2VuYWJsZWQqQAoNSGl2ZVRhYmxlVHlwZRILCgdVTktOT1dOEAASDgoKV1dXX0xFR0FDWRABEhIKDkVWRU5UU1RSRUFNX1YxEAIqIwoLQ29tcHJlc3Npb24SCAoETk9ORRAAEgoKBlNOQVBQWRABKlcKCERhdGFUaWVyEhAKDFRJRVJfREVGQVVMVBAAEg0KCVRJRVJfWkVSTxABEgwKCFRJRVJfT05FEAISDAoIVElFUl9UV08QAxIOCgpUSUVSX1RIUkVFEAQ6WwoFdGFibGUSHy5nb29nbGUucHJvdG9idWYuTWVzc2FnZU9wdGlvbnMYya8SIAEoCzIiLmV2ZW50c3RyZWFtLmNvcmUuSGl2ZVRhYmxlT3B0aW9uc1IFdGFibGU6VwoFa2Fma2ESHy5nb29nbGUucHJvdG9idWYuTWVzc2FnZU9wdGlvbnMYyq8SIAEoCzIeLmV2ZW50c3RyZWFtLmNvcmUuS2Fma2FPcHRpb25zUgVrYWZrYTpnCgtkYXRhX3ZvbHVtZRIfLmdvb2dsZS5wcm90b2J1Zi5NZXNzYWdlT3B0aW9ucxjLrxIgASgLMiMuZXZlbnRzdHJlYW0uY29yZS5EYXRhVm9sdW1lT3B0aW9uc1IKZGF0YVZvbHVtZTpkCgpkYXRhX21vZGVsEh8uZ29vZ2xlLnByb3RvYnVmLk1lc3NhZ2VPcHRpb25zGMyvEiABKAsyIi5ldmVudHN0cmVhbS5jb3JlLkRhdGFNb2RlbE9wdGlvbnNSCWRhdGFNb2RlbDpnCg5zY2hlbWFfbWFwcGluZxIfLmdvb2dsZS5wcm90b2J1Zi5NZXNzYWdlT3B0aW9ucxjNrxIgASgLMh0uZXZlbnRzdHJlYW0uY29yZS5FdmVudFNjaGVtYVINc2NoZW1hTWFwcGluZzpUCgRhdXRoEh8uZ29vZ2xlLnByb3RvYnVmLk1lc3NhZ2VPcHRpb25zGM6vEiABKAsyHS5ldmVudHN0cmVhbS5jb3JlLkF1dGhPcHRpb25zUgRhdXRoOlQKBGdkcHISHy5nb29nbGUucHJvdG9idWYuTWVzc2FnZU9wdGlvbnMYz68SIAEoCzIdLmV2ZW50c3RyZWFtLmNvcmUuR2Rwck9wdGlvbnNSBGdkcHJCO1o5Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS9jb3JlYgZwcm90bzM", [ce]),
                c0 = l7(cH("CiBldmVudHN0cmVhbS93ZWIvd2ViX3ZpdGFscy5wcm90bxIXZXZlbnRzdHJlYW0uZXZlbnRpbmdlc3QitQUKCVdlYlZpdGFscxInCg9sb2NhbF90aW1lc3RhbXAYASABKAlCCaK+kgEECgJsdEgAiAEBEi0KD3VzZXJfZXZlbnRfYmFzZRgCIAEoCzIULmV2ZW50LlVzZXJFdmVudEJhc2USHgoEcGFnZRgDIAEoCUILor6SAQYKBHBhZ2VIAYgBARIcCgN1cmwYBCABKAlCCqK+kgEFCgN1cmxIAogBARIfCgZsY3BfbXMYBSABKAFCCqK+kgEFCgNsY3BIA4gBARIfCgZmY3BfbXMYBiABKAFCCqK+kgEFCgNmY3BIBIgBARIhCgd0dGZiX21zGAcgASgBQguivpIBBgoEdHRmYkgFiAEBEhwKA2NscxgIIAEoAUIKor6SAQUKA2Nsc0gGiAEBEh8KBmlucF9tcxgJIAEoAUIKor6SAQUKA2lucEgHiAEBEjMKD3JlbmRlcl9wbGF0Zm9ybRgKIAEoCUIVor6SARAKDnJlbmRlclBsYXRmb3JtSAiIAQE6ygHK/JIBIwoMaW5nZXN0X3Byb3RvEgp3ZWJfdml0YWxzIgdkcyxob3Vy2vySAQYIiCcQgATi/JIBUCIDd3d3OjMKBFVzZXISDUNvbnN1bWVyIEFwcHMaGVBsYXRmb3JtcyAtIFdlYiAmIEJhY2tlbmQguRNCCyNjcC1iYWNrZW5kSgdQSDNQS01Y6vySATYKIGV2ZW50c3RyZWFtL3dlYi93ZWJfdml0YWxzLnByb3RvEhAKA3d3dxIJd2ViVml0YWxzGAf6/JIBAggBQhIKEF9sb2NhbF90aW1lc3RhbXBCBwoFX3BhZ2VCBgoEX3VybEIJCgdfbGNwX21zQgkKB19mY3BfbXNCCgoIX3R0ZmJfbXNCBgoEX2Nsc0IJCgdfaW5wX21zQhIKEF9yZW5kZXJfcGxhdGZvcm1COlo4Z2l0aHViLnJieC5jb20vcm9ibG94L3NjaGVtYS1wcm90b2dlbi9nby9ldmVudHN0cmVhbS93ZWJiBnByb3RvMw", [cQ, cq, c$]), 0),
                c1 = {
                    writeUnknownFields: !0
                };

            function c2(e, t, n) {
                return c3(new cc, n ? Object.assign(Object.assign({}, c1), n) : c1, cV(e, t)).finish()
            }

            function c3(e, t, n) {
                var r = !0,
                    a = !1,
                    i = void 0;
                try {
                    for (var o, u, s = n.sortedFields[Symbol.iterator](); !(r = (u = s.next()).done); r = !0) {
                        var l = u.value;
                        if (!n.isSet(l)) {
                            if (3 == l.presence) throw Error("cannot encode ".concat(l, " to binary: required field not set"));
                            continue
                        }! function(e, t, n, r) {
                            var a;
                            switch (r.fieldKind) {
                                case "scalar":
                                case "enum":
                                    c5(e, n.desc.typeName, r.name, null != (a = r.scalar) ? a : eZ.INT32, r.number, n.get(r));
                                    break;
                                case "list":
                                    ! function(e, t, n, r) {
                                        if ("message" == n.listKind) {
                                            var a = !0,
                                                i = !1,
                                                o = void 0;
                                            try {
                                                for (var u, s, l = r[Symbol.iterator](); !(a = (s = l.next()).done); a = !0) {
                                                    var c = s.value;
                                                    c9(e, t, n, c)
                                                }
                                            } catch (e) {
                                                i = !0, o = e
                                            } finally {
                                                try {
                                                    a || null == l.return || l.return()
                                                } finally {
                                                    if (i) throw o
                                                }
                                            }
                                            return
                                        }
                                        var f = null != (u = n.scalar) ? u : eZ.INT32;
                                        if (n.packed) {
                                            if (!r.size) return;
                                            e.tag(n.number, e1.LengthDelimited).fork();
                                            var d = !0,
                                                p = !1,
                                                v = void 0;
                                            try {
                                                for (var m, h = r[Symbol.iterator](); !(d = (m = h.next()).done); d = !0) {
                                                    var y = m.value;
                                                    c4(e, n.parent.typeName, n.name, f, y)
                                                }
                                            } catch (e) {
                                                p = !0, v = e
                                            } finally {
                                                try {
                                                    d || null == h.return || h.return()
                                                } finally {
                                                    if (p) throw v
                                                }
                                            }
                                            e.join();
                                            return
                                        }
                                        var g = !0,
                                            b = !1,
                                            _ = void 0;
                                        try {
                                            for (var E, S = r[Symbol.iterator](); !(g = (E = S.next()).done); g = !0) {
                                                var w = E.value;
                                                c5(e, n.parent.typeName, n.name, f, n.number, w)
                                            }
                                        } catch (e) {
                                            b = !0, _ = e
                                        } finally {
                                            try {
                                                g || null == S.return || S.return()
                                            } finally {
                                                if (b) throw _
                                            }
                                        }
                                    }(e, t, r, n.get(r));
                                    break;
                                case "message":
                                    c9(e, t, r, n.get(r));
                                    break;
                                case "map":
                                    var i = !0,
                                        o = !1,
                                        u = void 0;
                                    try {
                                        for (var s, l = n.get(r)[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                                            var c = tF(s.value, 2),
                                                f = c[0],
                                                d = c[1];
                                            ! function(e, t, n, r, a) {
                                                var i;
                                                switch (e.tag(n.number, e1.LengthDelimited).fork(), c5(e, n.parent.typeName, n.name, n.mapKey, 1, r), n.mapKind) {
                                                    case "scalar":
                                                    case "enum":
                                                        c5(e, n.parent.typeName, n.name, null != (i = n.scalar) ? i : eZ.INT32, 2, a);
                                                        break;
                                                    case "message":
                                                        c3(e.tag(2, e1.LengthDelimited).fork(), t, a).join()
                                                }
                                                e.join()
                                            }(e, t, r, f, d)
                                        }
                                    } catch (e) {
                                        o = !0, u = e
                                    } finally {
                                        try {
                                            i || null == l.return || l.return()
                                        } finally {
                                            if (o) throw u
                                        }
                                    }
                            }
                        }(e, t, n, l)
                    }
                } catch (e) {
                    a = !0, i = e
                } finally {
                    try {
                        r || null == s.return || s.return()
                    } finally {
                        if (a) throw i
                    }
                }
                if (t.writeUnknownFields) {
                    var c = !0,
                        f = !1,
                        d = void 0;
                    try {
                        for (var p, v = (null != (o = n.getUnknown()) ? o : [])[Symbol.iterator](); !(c = (p = v.next()).done); c = !0) {
                            var m = p.value,
                                h = m.no,
                                y = m.wireType,
                                g = m.data;
                            e.tag(h, y).raw(g)
                        }
                    } catch (e) {
                        f = !0, d = e
                    } finally {
                        try {
                            c || null == v.return || v.return()
                        } finally {
                            if (f) throw d
                        }
                    }
                }
                return e
            }

            function c5(e, t, n, r, a, i) {
                c4(e.tag(a, function(e) {
                    switch (e) {
                        case eZ.BYTES:
                        case eZ.STRING:
                            return e1.LengthDelimited;
                        case eZ.DOUBLE:
                        case eZ.FIXED64:
                        case eZ.SFIXED64:
                            return e1.Bit64;
                        case eZ.FIXED32:
                        case eZ.SFIXED32:
                        case eZ.FLOAT:
                            return e1.Bit32;
                        default:
                            return e1.Varint
                    }
                }(r)), t, n, r, i)
            }

            function c9(e, t, n, r) {
                n.delimitedEncoding ? c3(e.tag(n.number, e1.StartGroup), t, r).tag(n.number, e1.EndGroup) : c3(e.tag(n.number, e1.LengthDelimited).fork(), t, r).join()
            }

            function c4(e, t, n, r, a) {
                try {
                    switch (r) {
                        case eZ.STRING:
                            e.string(a);
                            break;
                        case eZ.BOOL:
                            e.bool(a);
                            break;
                        case eZ.DOUBLE:
                            e.double(a);
                            break;
                        case eZ.FLOAT:
                            e.float(a);
                            break;
                        case eZ.INT32:
                            e.int32(a);
                            break;
                        case eZ.INT64:
                            e.int64(a);
                            break;
                        case eZ.UINT64:
                            e.uint64(a);
                            break;
                        case eZ.FIXED64:
                            e.fixed64(a);
                            break;
                        case eZ.BYTES:
                            e.bytes(a);
                            break;
                        case eZ.FIXED32:
                            e.fixed32(a);
                            break;
                        case eZ.SFIXED32:
                            e.sfixed32(a);
                            break;
                        case eZ.SFIXED64:
                            e.sfixed64(a);
                            break;
                        case eZ.SINT64:
                            e.sint64(a);
                            break;
                        case eZ.UINT32:
                            e.uint32(a);
                            break;
                        case eZ.SINT32:
                            e.sint32(a)
                    }
                } catch (e) {
                    if ((0, e7._)(e, Error)) throw Error("cannot encode field ".concat(t, ".").concat(n, " to binary: ").concat(e.message));
                    throw e
                }
            }
            var c8 = Uint8Array,
                c6 = Uint16Array,
                c7 = Int32Array,
                fe = new c8([0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0, 0, 0, 0]),
                ft = new c8([0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 0, 0]),
                fn = new c8([16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]),
                fr = function(e, t) {
                    for (var n = new c6(31), r = 0; r < 31; ++r) n[r] = t += 1 << e[r - 1];
                    for (var a = new c7(n[30]), r = 1; r < 30; ++r)
                        for (var i = n[r]; i < n[r + 1]; ++i) a[i] = i - n[r] << 5 | r;
                    return {
                        b: n,
                        r: a
                    }
                },
                fa = fr(fe, 2),
                fi = fa.b,
                fo = fa.r;
            fi[28] = 258, fo[258] = 28;
            for (var fu = fr(ft, 0), fs = (fu.b, fu.r), fl = new c6(32768), fc = 0; fc < 32768; ++fc) {
                var ff = (43690 & fc) >> 1 | (21845 & fc) << 1;
                ff = (61680 & (ff = (52428 & ff) >> 2 | (13107 & ff) << 2)) >> 4 | (3855 & ff) << 4, fl[fc] = ((65280 & ff) >> 8 | (255 & ff) << 8) >> 1
            }
            for (var fd = function(e, t, n) {
                    for (var r, a = e.length, i = 0, o = new c6(t); i < a; ++i) e[i] && ++o[e[i] - 1];
                    var u = new c6(t);
                    for (i = 1; i < t; ++i) u[i] = u[i - 1] + o[i - 1] << 1;
                    if (n) {
                        r = new c6(1 << t);
                        var s = 15 - t;
                        for (i = 0; i < a; ++i)
                            if (e[i])
                                for (var l = i << 4 | e[i], c = t - e[i], f = u[e[i] - 1]++ << c, d = f | (1 << c) - 1; f <= d; ++f) r[fl[f] >> s] = l
                    } else
                        for (i = 0, r = new c6(a); i < a; ++i) e[i] && (r[i] = fl[u[e[i] - 1]++] >> 15 - e[i]);
                    return r
                }, fp = new c8(288), fc = 0; fc < 144; ++fc) fp[fc] = 8;
            for (var fc = 144; fc < 256; ++fc) fp[fc] = 9;
            for (var fc = 256; fc < 280; ++fc) fp[fc] = 7;
            for (var fc = 280; fc < 288; ++fc) fp[fc] = 8;
            for (var fv = new c8(32), fc = 0; fc < 32; ++fc) fv[fc] = 5;
            var fm = fd(fp, 9, 0),
                fh = fd(fv, 5, 0),
                fy = function(e) {
                    return (e + 7) / 8 | 0
                },
                fg = function(e, t, n) {
                    n <<= 7 & t;
                    var r = t / 8 | 0;
                    e[r] |= n, e[r + 1] |= n >> 8
                },
                fb = function(e, t, n) {
                    n <<= 7 & t;
                    var r = t / 8 | 0;
                    e[r] |= n, e[r + 1] |= n >> 8, e[r + 2] |= n >> 16
                },
                f_ = function(e, t) {
                    for (var n = [], r = 0; r < e.length; ++r) e[r] && n.push({
                        s: r,
                        f: e[r]
                    });
                    var a = n.length,
                        i = n.slice();
                    if (!a) return {
                        t: fA,
                        l: 0
                    };
                    if (1 == a) {
                        var o = new c8(n[0].s + 1);
                        return o[n[0].s] = 1, {
                            t: o,
                            l: 1
                        }
                    }
                    n.sort(function(e, t) {
                        return e.f - t.f
                    }), n.push({
                        s: -1,
                        f: 25001
                    });
                    var u = n[0],
                        s = n[1],
                        l = 0,
                        c = 1,
                        f = 2;
                    for (n[0] = {
                            s: -1,
                            f: u.f + s.f,
                            l: u,
                            r: s
                        }; c != a - 1;) u = n[n[l].f < n[f].f ? l++ : f++], s = n[l != c && n[l].f < n[f].f ? l++ : f++], n[c++] = {
                        s: -1,
                        f: u.f + s.f,
                        l: u,
                        r: s
                    };
                    for (var d = i[0].s, r = 1; r < a; ++r) i[r].s > d && (d = i[r].s);
                    var p = new c6(d + 1),
                        v = fE(n[c - 1], p, 0);
                    if (v > t) {
                        var r = 0,
                            m = 0,
                            h = v - t,
                            y = 1 << h;
                        for (i.sort(function(e, t) {
                                return p[t.s] - p[e.s] || e.f - t.f
                            }); r < a; ++r) {
                            var g = i[r].s;
                            if (p[g] > t) m += y - (1 << v - p[g]), p[g] = t;
                            else break
                        }
                        for (m >>= h; m > 0;) {
                            var b = i[r].s;
                            p[b] < t ? m -= 1 << t - p[b]++ - 1 : ++r
                        }
                        for (; r >= 0 && m; --r) {
                            var _ = i[r].s;
                            p[_] == t && (--p[_], ++m)
                        }
                        v = t
                    }
                    return {
                        t: new c8(p),
                        l: v
                    }
                },
                fE = function(e, t, n) {
                    return -1 == e.s ? Math.max(fE(e.l, t, n + 1), fE(e.r, t, n + 1)) : t[e.s] = n
                },
                fS = function(e) {
                    for (var t = e.length; t && !e[--t];);
                    for (var n = new c6(++t), r = 0, a = e[0], i = 1, o = function(e) {
                            n[r++] = e
                        }, u = 1; u <= t; ++u)
                        if (e[u] == a && u != t) ++i;
                        else {
                            if (!a && i > 2) {
                                for (; i > 138; i -= 138) o(32754);
                                i > 2 && (o(i > 10 ? i - 11 << 5 | 28690 : i - 3 << 5 | 12305), i = 0)
                            } else if (i > 3) {
                                for (o(a), --i; i > 6; i -= 6) o(8304);
                                i > 2 && (o(i - 3 << 5 | 8208), i = 0)
                            }
                            for (; i--;) o(a);
                            i = 1, a = e[u]
                        } return {
                        c: n.subarray(0, r),
                        n: t
                    }
                },
                fw = function(e, t) {
                    for (var n = 0, r = 0; r < t.length; ++r) n += e[r] * t[r];
                    return n
                },
                fT = function(e, t, n) {
                    var r = n.length,
                        a = fy(t + 2);
                    e[a] = 255 & r, e[a + 1] = r >> 8, e[a + 2] = 255 ^ e[a], e[a + 3] = 255 ^ e[a + 1];
                    for (var i = 0; i < r; ++i) e[a + i + 4] = n[i];
                    return (a + 4 + r) * 8
                },
                fI = function(e, t, n, r, a, i, o, u, s, l, c) {
                    fg(t, c++, n), ++a[256];
                    for (var f, d, p, v, m = f_(a, 15), h = m.t, y = m.l, g = f_(i, 15), b = g.t, _ = g.l, E = fS(h), S = E.c, w = E.n, T = fS(b), I = T.c, N = T.n, A = new c6(19), k = 0; k < S.length; ++k) ++A[31 & S[k]];
                    for (var k = 0; k < I.length; ++k) ++A[31 & I[k]];
                    for (var x = f_(A, 7), R = x.t, O = x.l, V = 19; V > 4 && !R[fn[V - 1]]; --V);
                    var C = l + 5 << 3,
                        Z = fw(a, fp) + fw(i, fv) + o,
                        L = fw(a, h) + fw(i, b) + o + 14 + 3 * V + fw(A, R) + 2 * A[16] + 3 * A[17] + 7 * A[18];
                    if (s >= 0 && C <= Z && C <= L) return fT(t, c, e.subarray(s, s + l));
                    if (fg(t, c, 1 + (L < Z)), c += 2, L < Z) {
                        f = fd(h, y, 0), d = h, p = fd(b, _, 0), v = b;
                        var B = fd(R, O, 0);
                        fg(t, c, w - 257), fg(t, c + 5, N - 1), fg(t, c + 10, V - 4), c += 14;
                        for (var k = 0; k < V; ++k) fg(t, c + 3 * k, R[fn[k]]);
                        c += 3 * V;
                        for (var F = [S, I], P = 0; P < 2; ++P)
                            for (var U = F[P], k = 0; k < U.length; ++k) {
                                var X = 31 & U[k];
                                fg(t, c, B[X]), c += R[X], X > 15 && (fg(t, c, U[k] >> 5 & 127), c += U[k] >> 12)
                            }
                    } else f = fm, d = fp, p = fh, v = fv;
                    for (var k = 0; k < u; ++k) {
                        var W = r[k];
                        if (W > 255) {
                            var X = W >> 18 & 31;
                            fb(t, c, f[X + 257]), c += d[X + 257], X > 7 && (fg(t, c, W >> 23 & 31), c += fe[X]);
                            var D = 31 & W;
                            fb(t, c, p[D]), c += v[D], D > 3 && (fb(t, c, W >> 5 & 8191), c += ft[D])
                        } else fb(t, c, f[W]), c += d[W]
                    }
                    return fb(t, c, f[256]), c + d[256]
                },
                fN = new c7([65540, 131080, 131088, 131104, 262176, 1048704, 1048832, 2114560, 2117632]),
                fA = new c8(0),
                fk = function(e, t, n, r, a, i) {
                    var o, u, s = i.z || e.length,
                        l = new c8(r + s + 5 * (1 + Math.ceil(s / 7e3)) + a),
                        c = l.subarray(r, l.length - a),
                        f = i.l,
                        d = 7 & (i.r || 0);
                    if (t) {
                        d && (c[0] = i.r >> 3);
                        for (var p = fN[t - 1], v = p >> 13, m = 8191 & p, h = (1 << n) - 1, y = i.p || new c6(32768), g = i.h || new c6(h + 1), b = Math.ceil(n / 3), _ = 2 * b, E = function(t) {
                                return (e[t] ^ e[t + 1] << b ^ e[t + 2] << _) & h
                            }, S = new c7(25e3), w = new c6(288), T = new c6(32), I = 0, N = 0, A = i.i || 0, k = 0, x = i.w || 0, R = 0; A + 2 < s; ++A) {
                            var O = E(A),
                                V = 32767 & A,
                                C = g[O];
                            if (y[V] = C, g[O] = V, x <= A) {
                                var Z = s - A;
                                if ((I > 7e3 || k > 24576) && (Z > 423 || !f)) {
                                    d = fI(e, c, 0, S, w, T, N, k, R, A - R, d), k = I = N = 0, R = A;
                                    for (var L = 0; L < 286; ++L) w[L] = 0;
                                    for (var L = 0; L < 30; ++L) T[L] = 0
                                }
                                var B = 2,
                                    F = 0,
                                    P = m,
                                    U = V - C & 32767;
                                if (Z > 2 && O == E(A - U))
                                    for (var X = Math.min(v, Z) - 1, W = Math.min(32767, A), D = Math.min(258, Z); U <= W && --P && V != C;) {
                                        if (e[A + B] == e[A + B - U]) {
                                            for (var Y = 0; Y < D && e[A + Y] == e[A + Y - U]; ++Y);
                                            if (Y > B) {
                                                if (B = Y, F = U, Y > X) break;
                                                for (var G = Math.min(U, Y - 2), j = 0, L = 0; L < G; ++L) {
                                                    var M = A - U + L & 32767,
                                                        z = y[M],
                                                        J = M - z & 32767;
                                                    J > j && (j = J, C = M)
                                                }
                                            }
                                        }
                                        C = y[V = C], U += V - C & 32767
                                    }
                                if (F) {
                                    S[k++] = 0x10000000 | fo[B] << 18 | fs[F];
                                    var K = 31 & fo[B],
                                        H = 31 & fs[F];
                                    N += fe[K] + ft[H], ++w[257 + K], ++T[H], x = A + B, ++I
                                } else S[k++] = e[A], ++w[e[A]]
                            }
                        }
                        for (A = Math.max(A, x); A < s; ++A) S[k++] = e[A], ++w[e[A]];
                        d = fI(e, c, f, S, w, T, N, k, R, A - R, d), f || (i.r = 7 & d | c[d / 8 | 0] << 3, d -= 7, i.h = g, i.p = y, i.i = A, i.w = x)
                    } else {
                        for (var A = i.w || 0; A < s + f; A += 65535) {
                            var Q = A + 65535;
                            Q >= s && (c[d / 8 | 0] = f, Q = s), d = fT(c, d + 1, e.subarray(A, Q))
                        }
                        i.i = s
                    }
                    return o = 0, u = r + fy(d) + a, (null == o || o < 0) && (o = 0), (null == u || u > l.length) && (u = l.length), new c8(l.subarray(o, u))
                },
                fx = function() {
                    for (var e = new Int32Array(256), t = 0; t < 256; ++t) {
                        for (var n = t, r = 9; --r;) n = (1 & n && -0x12477ce0) ^ n >>> 1;
                        e[t] = n
                    }
                    return e
                }(),
                fR = function() {
                    var e = -1;
                    return {
                        p: function(t) {
                            for (var n = e, r = 0; r < t.length; ++r) n = fx[255 & n ^ t[r]] ^ n >>> 8;
                            e = n
                        },
                        d: function() {
                            return ~e
                        }
                    }
                },
                fO = function(e, t, n, r, a) {
                    if (!a && (a = {
                            l: 1
                        }, t.dictionary)) {
                        var i = t.dictionary.subarray(-32768),
                            o = new c8(i.length + e.length);
                        o.set(i), o.set(e, i.length), e = o, a.w = i.length
                    }
                    return fk(e, null == t.level ? 6 : t.level, null == t.mem ? a.l ? Math.ceil(1.5 * Math.max(8, Math.min(13, Math.log(e.length)))) : 20 : 12 + t.mem, n, r, a)
                },
                fV = function(e, t, n) {
                    for (; n; ++t) e[t] = n, n >>>= 8
                },
                fC = function(e, t) {
                    var n = t.filename;
                    if (e[0] = 31, e[1] = 139, e[2] = 8, e[8] = t.level < 2 ? 4 : 2 * (9 == t.level), e[9] = 3, 0 != t.mtime && fV(e, 4, Math.floor(new Date(t.mtime || Date.now()) / 1e3)), n) {
                        e[3] = 8;
                        for (var r = 0; r <= n.length; ++r) e[r + 10] = n.charCodeAt(r)
                    }
                };

            function fZ(e, t) {
                t || (t = {});
                var n, r = fR(),
                    a = e.length;
                r.p(e);
                var i = fO(e, t, 10 + ((n = t).filename ? n.filename.length + 1 : 0), 8),
                    o = i.length;
                return fC(i, t), fV(i, o - 8, r.d()), fV(i, o - 4, a), i
            }
            var fL = "u" > typeof TextDecoder && new TextDecoder;
            try {
                fL.decode(fA, {
                    stream: !0
                })
            } catch (e) {}
            "function" == typeof queueMicrotask && queueMicrotask;
            var fB = cH("ChVnb29nbGUvYXBpL2h0dHAucHJvdG8SCmdvb2dsZS5hcGkiVAoESHR0cBIjCgVydWxlcxgBIAMoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGUSJwofZnVsbHlfZGVjb2RlX3Jlc2VydmVkX2V4cGFuc2lvbhgCIAEoCCKBAgoISHR0cFJ1bGUSEAoIc2VsZWN0b3IYASABKAkSDQoDZ2V0GAIgASgJSAASDQoDcHV0GAMgASgJSAASDgoEcG9zdBgEIAEoCUgAEhAKBmRlbGV0ZRgFIAEoCUgAEg8KBXBhdGNoGAYgASgJSAASLwoGY3VzdG9tGAggASgLMh0uZ29vZ2xlLmFwaS5DdXN0b21IdHRwUGF0dGVybkgAEgwKBGJvZHkYByABKAkSFQoNcmVzcG9uc2VfYm9keRgMIAEoCRIxChNhZGRpdGlvbmFsX2JpbmRpbmdzGAsgAygLMhQuZ29vZ2xlLmFwaS5IdHRwUnVsZUIJCgdwYXR0ZXJuIi8KEUN1c3RvbUh0dHBQYXR0ZXJuEgwKBGtpbmQYASABKAkSDAoEcGF0aBgCIAEoCUJqCg5jb20uZ29vZ2xlLmFwaUIJSHR0cFByb3RvUAFaQWdvb2dsZS5nb2xhbmcub3JnL2dlbnByb3RvL2dvb2dsZWFwaXMvYXBpL2Fubm90YXRpb25zO2Fubm90YXRpb25z+AEBogIER0FQSWIGcHJvdG8z"),
                fF = cH("Chxnb29nbGUvYXBpL2Fubm90YXRpb25zLnByb3RvEgpnb29nbGUuYXBpOksKBGh0dHASHi5nb29nbGUucHJvdG9idWYuTWV0aG9kT3B0aW9ucxiwyrwiIAEoCzIULmdvb2dsZS5hcGkuSHR0cFJ1bGVSBGh0dHBCbgoOY29tLmdvb2dsZS5hcGlCEEFubm90YXRpb25zUHJvdG9QAVpBZ29vZ2xlLmdvbGFuZy5vcmcvZ2VucHJvdG8vZ29vZ2xlYXBpcy9hcGkvYW5ub3RhdGlvbnM7YW5ub3RhdGlvbnOiAgRHQVBJYgZwcm90bzM", [fB, ce]),
                fP = cH("Cllyb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdC5wcm90bxI5cm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxIoIBCgVFdmVudBIOCgZzb3VyY2UYASABKAkSDwoHcGF5bG9hZBgCIAEoDBJYCgpyb2Jsb3hfY3R4GAMgASgLMkQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlJvYmxveEN0eCKfAQoJUm9ibG94Q3R4EmIKB2hlYWRlcnMYASADKAsyUS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4LkhlYWRlcnNFbnRyeRouCgxIZWFkZXJzRW50cnkSCwoDa2V5GAEgASgJEg0KBXZhbHVlGAIgASgJOgI4ASJLCgZTb3VyY2USDAoEbmFtZRgBIAEoCRITCgtrYWZrYV90b3BpYxgCIAEoCRIPCgdibG9ja2VkGAMgASgIEg0KBW5vdGVzGAQgASgJIl0KB1NvdXJjZXMSUgoHc291cmNlcxgBIAMoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiGwoIUmVzcG9uc2USDwoHbWVzc2FnZRgCIAEoCULPAQo9Y29tLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MUIcRXhwZXJpZW5jZVNpZ25hbHNJbmdlc3RQcm90b1ABWjJleHBlcmllbmNlc2lnbmFsc2luZ2VzdC9leHBlcmllbmNlc2lnbmFsc2luZ2VzdC92MaoCOVJvYmxveC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5FeHBlcmllbmNlU2lnbmFsc0luZ2VzdC5WMWIGcHJvdG8z"),
                fU = cH("Ch1yb2Jsb3gvcHJvdG9idWYvb3B0aW9ucy5wcm90bxIPcm9ibG94LnByb3RvYnVmIoQBChZTZXJ2aWNlQ29udHJhY3RPcHRpb25zEg8KB3B1Ymxpc2gYASABKAgSIwobY3NoYXJwX2dlbmVyYXRlX3NlcnZlcl9zdHViGAIgASgIEjQKLGludDY0X2lkX3dyYXBwZXJfZW50aXR5X2lkX2NzaGFycF9jb252ZXJzaW9uGAMgASgJOnQKEXNlcnZpY2VfY29udHJhY3RzEhwuZ29vZ2xlLnByb3RvYnVmLkZpbGVPcHRpb25zGNCGAyABKAsyJy5yb2Jsb3gucHJvdG9idWYuU2VydmljZUNvbnRyYWN0T3B0aW9uc1IQc2VydmljZUNvbnRyYWN0czo9CglzZW5zaXRpdmUSHS5nb29nbGUucHJvdG9idWYuRmllbGRPcHRpb25zGNGGAyABKAhSCXNlbnNpdGl2ZTpACglzcWxfdmFsdWUSIS5nb29nbGUucHJvdG9idWYuRW51bVZhbHVlT3B0aW9ucxji1AMgASgJUghzcWxWYWx1ZUIRWg9yb2Jsb3gvcHJvdG9idWZiBnByb3RvMw", [ce]),
                fX = cH("Cl1yb2Jsb3gvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QvdjEvZXhwZXJpZW5jZV9zaWduYWxzX2luZ2VzdF9hcGkucHJvdG8SOXJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MSJkChBTZW5kQmF0Y2hSZXF1ZXN0ElAKBmV2ZW50cxgBIAMoCzJALnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5FdmVudCITChFTZW5kQmF0Y2hSZXNwb25zZSKZAgoZU2VuZE9wdGltaXplZEJhdGNoUmVxdWVzdBJyCgtzdWJfYmF0Y2hlcxgBIAMoCzJdLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5TZW5kT3B0aW1pemVkQmF0Y2hSZXF1ZXN0LlN1YkJhdGNoGocBCghTdWJCYXRjaBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhwKGlNlbmRPcHRpbWl6ZWRCYXRjaFJlc3BvbnNlIpYBChdTZW5kVW5pZm9ybUJhdGNoUmVxdWVzdBIOCgZzb3VyY2UYASABKAkSEAoIcGF5bG9hZHMYAiADKAwSWQoLcm9ibG94X2N0eHMYAyADKAsyRC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuUm9ibG94Q3R4IhoKGFNlbmRVbmlmb3JtQmF0Y2hSZXNwb25zZSJjChBTZW5kRXZlbnRSZXF1ZXN0Ek8KBWV2ZW50GAEgASgLMkAucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkV2ZW50IhMKEVNlbmRFdmVudFJlc3BvbnNlIhQKEkxpc3RTb3VyY2VzUmVxdWVzdCJpChNMaXN0U291cmNlc1Jlc3BvbnNlElIKB3NvdXJjZXMYASADKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIiAKEEdldFNvdXJjZVJlcXVlc3QSDAoEbmFtZRgBIAEoCSJmChFHZXRTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlImgKE0NyZWF0ZVNvdXJjZVJlcXVlc3QSUQoGc291cmNlGAEgASgLMkEucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNvdXJjZSJpChRDcmVhdGVTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlIo0BChNVcGRhdGVTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkSGAoLa2Fma2FfdG9waWMYAiABKAlIAIgBARIUCgdibG9ja2VkGAMgASgISAGIAQESEgoFbm90ZXMYBCABKAlIAogBAUIOCgxfa2Fma2FfdG9waWNCCgoIX2Jsb2NrZWRCCAoGX25vdGVzImkKFFVwZGF0ZVNvdXJjZVJlc3BvbnNlElEKBnNvdXJjZRgBIAEoCzJBLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5Tb3VyY2UiIwoTRGVsZXRlU291cmNlUmVxdWVzdBIMCgRuYW1lGAEgASgJIicKFERlbGV0ZVNvdXJjZVJlc3BvbnNlEg8KB2RlbGV0ZWQYASABKAgiIgoSVG91Y2hTb3VyY2VSZXF1ZXN0EgwKBG5hbWUYASABKAkiaAoTVG91Y2hTb3VyY2VSZXNwb25zZRJRCgZzb3VyY2UYASABKAsyQS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU291cmNlMqgQChpFeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFQSRK9AQoJU2VuZEJhdGNoEksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRCYXRjaFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEJhdGNoUmVzcG9uc2UiFYLT5JMCDyIKL3YxL2V2ZW50czoBKhLiAQoSU2VuZE9wdGltaXplZEJhdGNoElQucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRPcHRpbWl6ZWRCYXRjaFJlcXVlc3QaVS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZE9wdGltaXplZEJhdGNoUmVzcG9uc2UiH4LT5JMCGSIUL3YxL2V2ZW50cy9vcHRpbWl6ZWQ6ASoS2gEKEFNlbmRVbmlmb3JtQmF0Y2gSUi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlcXVlc3QaUy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZFVuaWZvcm1CYXRjaFJlc3BvbnNlIh2C0+STAhciEi92MS9ldmVudHMvdW5pZm9ybToBKhLEAQoJU2VuZEV2ZW50Eksucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlNlbmRFdmVudFJlcXVlc3QaTC5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuU2VuZEV2ZW50UmVzcG9uc2UiHILT5JMCFiIRL3YxL2V2ZW50cy9zaW5nbGU6ASoSwQEKC0xpc3RTb3VyY2VzEk0ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkxpc3RTb3VyY2VzUmVxdWVzdBpOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5MaXN0U291cmNlc1Jlc3BvbnNlIhOC0+STAg0SCy92MS9zb3VyY2VzEsIBCglHZXRTb3VyY2USSy5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuR2V0U291cmNlUmVxdWVzdBpMLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5HZXRTb3VyY2VSZXNwb25zZSIagtPkkwIUEhIvdjEvc291cmNlcy97bmFtZX0SxwEKDENyZWF0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5DcmVhdGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkNyZWF0ZVNvdXJjZVJlc3BvbnNlIhaC0+STAhAiCy92MS9zb3VyY2VzOgEqEs4BCgxVcGRhdGVTb3VyY2USTi5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVXBkYXRlU291cmNlUmVxdWVzdBpPLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5VcGRhdGVTb3VyY2VSZXNwb25zZSIdgtPkkwIXMhIvdjEvc291cmNlcy97bmFtZX06ASoSywEKDERlbGV0ZVNvdXJjZRJOLnJvYmxveC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC5leHBlcmllbmNlc2lnbmFsc2luZ2VzdC52MS5EZWxldGVTb3VyY2VSZXF1ZXN0Gk8ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLkRlbGV0ZVNvdXJjZVJlc3BvbnNlIhqC0+STAhQqEi92MS9zb3VyY2VzL3tuYW1lfRLOAQoLVG91Y2hTb3VyY2USTS5yb2Jsb3guZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QuZXhwZXJpZW5jZXNpZ25hbHNpbmdlc3QudjEuVG91Y2hTb3VyY2VSZXF1ZXN0Gk4ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxLlRvdWNoU291cmNlUmVzcG9uc2UiIILT5JMCGiIYL3YxL3NvdXJjZXMve25hbWV9L3RvdWNoQtgBCj1jb20ucm9ibG94LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0LnYxQh9FeHBlcmllbmNlU2lnbmFsc0luZ2VzdEFwaVByb3RvUAFaMmV4cGVyaWVuY2VzaWduYWxzaW5nZXN0L2V4cGVyaWVuY2VzaWduYWxzaW5nZXN0L3YxqgI5Um9ibG94LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LkV4cGVyaWVuY2VTaWduYWxzSW5nZXN0LlYxgrUYAggBYgZwcm90bzM", [fF, fP, fU]),
                fW = l7(fX, 2),
                fD = l7(fX, 2, 0),
                fY = l7(fX, 6),
                fG = function() {
                    function e() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                            n = t.baseUrl;
                        tP(this, e), t_(this, "baseUrl", void 0), this.baseUrl = (void 0 === n ? "https://apis.roblox.com" : n).replace(/\/$/, "") + "/experience-signals-ingest/public"
                    }
                    return tX(e, [{
                        key: "sendEvent",
                        value: function(e, t) {
                            return rq(function() {
                                var n, r, a;
                                return r$(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            return i.trys.push([0, 2, , 3]), n = c2(e, cT(e, t), {
                                                writeUnknownFields: !1
                                            }), r = cT(fY, {
                                                event: {
                                                    source: e.typeName,
                                                    payload: n
                                                }
                                            }), [4, fetch("".concat(this.baseUrl, "/v1/events/single"), {
                                                method: "POST",
                                                headers: {
                                                    "Content-Type": "application/x-protobuf",
                                                    "Content-Encoding": "gzip"
                                                },
                                                body: fZ(c2(fY, r, {
                                                    writeUnknownFields: !1
                                                })),
                                                credentials: "include",
                                                keepalive: !0
                                            })];
                                        case 1:
                                            if (!(a = i.sent()).ok) throw Error("status ".concat(a.status));
                                            return [3, 3];
                                        case 2:
                                            return console.error("EventStream failed to send event:", i.sent()), [3, 3];
                                        case 3:
                                            return [2]
                                    }
                                })
                            }).call(this)
                        }
                    }, {
                        key: "sendBatch",
                        value: function(e) {
                            return rq(function() {
                                var t, n, r, a, i, o, u, s, l, c, f;
                                return r$(this, function(d) {
                                    switch (d.label) {
                                        case 0:
                                            d.trys.push([0, 2, , 3]), t = new Map, n = !0, r = !1, a = void 0;
                                            try {
                                                for (i = e[Symbol.iterator](); !(n = (o = i.next()).done); n = !0) s = (u = o.value).schema.typeName, t.has(s) || t.set(s, []), t.get(s).push(u)
                                            } catch (e) {
                                                r = !0, a = e
                                            } finally {
                                                try {
                                                    n || null == i.return || i.return()
                                                } finally {
                                                    if (r) throw a
                                                }
                                            }
                                            return l = Array.from(t.entries()).map(function(e) {
                                                var t = tF(e, 2),
                                                    n = t[0],
                                                    r = t[1].map(function(e) {
                                                        var t = e.schema;
                                                        return c2(t, cT(t, e.msg), {
                                                            writeUnknownFields: !1
                                                        })
                                                    });
                                                return cT(fD, {
                                                    source: n,
                                                    payloads: r
                                                })
                                            }), c = cT(fW, {
                                                subBatches: l
                                            }), [4, fetch("".concat(this.baseUrl, "/v1/events/optimized"), {
                                                method: "POST",
                                                headers: {
                                                    "Content-Type": "application/x-protobuf",
                                                    "Content-Encoding": "gzip"
                                                },
                                                body: fZ(c2(fW, c, {
                                                    writeUnknownFields: !1
                                                })),
                                                credentials: "include",
                                                keepalive: !0
                                            })];
                                        case 1:
                                            if (!(f = d.sent()).ok) throw Error("status ".concat(f.status));
                                            return [3, 3];
                                        case 2:
                                            return console.error("EventStream failed to send batch events:", d.sent()), [3, 3];
                                        case 3:
                                            return [2]
                                    }
                                })
                            }).call(this)
                        }
                    }]), e
                }();

            function fj() {
                return null != e2 || (e2 = "".concat(sD().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), e2
            }
            var fM = function() {};

            function fz(e, t) {
                fetch("".concat(fj()).concat(e), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: t,
                    credentials: "include",
                    keepalive: !0
                }).catch(fM)
            }

            function fJ(e, t) {
                rq(function() {
                    var e, n, r, a, i, o, u, s, l, c, f, d, p;
                    return r$(this, function(v) {
                        switch (v.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: t.buffer,
                                    compressed: !1
                                }];
                                return (n = (e = new CompressionStream("gzip")).writable.getWriter()).write(t).catch(fM), n.close().catch(fM), r = [], [4, (a = e.readable.getReader()).read()];
                            case 1:
                                i = v.sent(), v.label = 2;
                            case 2:
                                if (i.done) return [3, 4];
                                return r.push(i.value), [4, a.read()];
                            case 3:
                                return i = v.sent(), [3, 2];
                            case 4:
                                o = new Uint8Array(r.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), u = 0, s = !0, l = !1, c = void 0;
                                try {
                                    for (f = r[Symbol.iterator](); !(s = (d = f.next()).done); s = !0) p = d.value, o.set(p, u), u += p.length
                                } catch (e) {
                                    l = !0, c = e
                                } finally {
                                    try {
                                        s || null == f.return || f.return()
                                    } finally {
                                        if (l) throw c
                                    }
                                }
                                return [2, {
                                    body: o.buffer,
                                    compressed: !0
                                }]
                        }
                    })
                })().then(function(t) {
                    var n = t.body,
                        r = t.compressed,
                        a = {
                            "Content-Type": "application/x-protobuf"
                        };
                    return r && (a["Content-Encoding"] = "gzip"), fetch("".concat(fj()).concat(e), {
                        method: "POST",
                        headers: a,
                        body: n,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(fM)
            }
            var fK = function(e, t) {
                    return e << 3 | t
                },
                fH = fK(1, 2),
                fQ = fK(2, 2),
                fq = fK(5, 2),
                f$ = fK(6, 2),
                f0 = fK(8, 2),
                f1 = fK(1, 2),
                f2 = fK(2, 1),
                f3 = fK(3, 0),
                f5 = fK(5, 2),
                f9 = fK(1, 2),
                f4 = fK(2, 1),
                f8 = fK(3, 0),
                f6 = fK(4, 2),
                f7 = fK(5, 2),
                de = fK(6, 0),
                dt = fK(8, 2),
                dn = fK(4, 0),
                dr = fK(6, 2),
                da = fK(7, 2),
                di = fK(1, 0),
                du = fK(2, 2),
                ds = fK(1, 2),
                dl = fK(2, 2),
                dc = fK(1, 2),
                df = fK(1, 2),
                dd = fK(2, 2),
                dp = fK(1, 2),
                dv = "eventstream.enginetelemetry.EngineTelemetryBatchEvent",
                dm = new TextEncoder,
                dh = function() {
                    function e() {
                        tP(this, e), t_(this, "buf", [])
                    }
                    return tX(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                            var t, n = (void 0 === e ? "undefined" : (0, tW._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (n < BigInt(0) && (n += BigInt(1) << BigInt(64)); n > BigInt(127);) this.buf.push(128 | Number(n & BigInt(127))), n >>= BigInt(7);
                            this.buf.push(Number(n))
                        }
                    }, {
                        key: "writeNumberVarint",
                        value: function(e) {
                            for (var t = (e % 0x100000000 + 0x100000000) % 0x100000000, n = (Math.floor(e / 0x100000000) + 0x100000000) % 0x100000000; n > 0 || t > 127;) this.buf.push(127 & t | 128), t = (t >>> 7 | n << 25) >>> 0, n >>>= 7;
                            this.buf.push(t)
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = dm.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                a = void 0;
                            try {
                                for (var i, o = t[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                    var u = i.value;
                                    this.buf.push(u)
                                }
                            } catch (e) {
                                r = !0, a = e
                            } finally {
                                try {
                                    n || null == o.return || o.return()
                                } finally {
                                    if (r) throw a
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
                                for (var a, i = e[Symbol.iterator](); !(t = (a = i.next()).done); t = !0) {
                                    var o = a.value;
                                    this.buf.push(o)
                                }
                            } catch (e) {
                                n = !0, r = e
                            } finally {
                                try {
                                    t || null == i.return || i.return()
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

            function dy(e, t, n) {
                var r = new dh;
                return r.writeVarint(fK(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function dg(e) {
                var t = new dh,
                    n = !0,
                    r = !1,
                    a = void 0;
                try {
                    for (var i, o = Object.entries(e)[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) ! function() {
                        var e = tF(i.value, 2),
                            n = e[0],
                            r = e[1];
                        if ("string" == typeof r) {
                            var a = dy(n, fK(2, 2), function(e) {
                                e.writeString(r)
                            });
                            t.writeVarint(fq), t.writeBytes(a)
                        } else if ("boolean" == typeof r) {
                            var o = dy(n, fK(2, 0), function(e) {
                                e.writeVarint(+!!r)
                            });
                            t.writeVarint(f$), t.writeBytes(o)
                        } else if ((void 0 === r ? "undefined" : (0, tW._)(r)) === "bigint") {
                            var u = dy(n, fK(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(fQ), t.writeBytes(u)
                        } else if ("number" == typeof r)
                            if (Number.isFinite(r))
                                if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                    var s = dy(n, fK(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(fH), t.writeBytes(s)
                                } else if (Number.isInteger(r) && r >= -0x8000000000000000 && r < 0x8000000000000000) {
                            var l = dy(n, fK(2, 0), function(e) {
                                e.writeVarint(r)
                            });
                            t.writeVarint(fQ), t.writeBytes(l)
                        } else {
                            var c = dy(n, fK(2, 1), function(e) {
                                e.writeDouble(r)
                            });
                            t.writeVarint(f0), t.writeBytes(c)
                        } else {
                            var f = dy(n, fK(2, 2), function(e) {
                                e.writeString(String(r))
                            });
                            t.writeVarint(fq), t.writeBytes(f)
                        }
                    }()
                } catch (e) {
                    r = !0, a = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw a
                    }
                }
                return t.toBytes()
            }

            function db(e) {
                var t = new dh;
                if (t.writeVarint(f1), t.writeString(e.name), t.writeVarint(f2), t.writeDouble(e.value), t.writeVarint(f3), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = dg(e.attributes);
                    t.writeVarint(f5), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function d_(e) {
                var t = new dh;
                if (t.writeVarint(f9), t.writeString(e.name), t.writeVarint(f4), t.writeDouble(e.sum), t.writeVarint(f8), t.writeVarint(e.count), e.countsInBuckets.length > 0) {
                    var n = new dh,
                        r = !0,
                        a = !1,
                        i = void 0;
                    try {
                        for (var o, u = e.countsInBuckets[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                            var s = o.value;
                            n.writeVarint(s)
                        }
                    } catch (e) {
                        a = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (a) throw i
                        }
                    }
                    var l = n.toBytes();
                    t.writeVarint(f6), t.writeBytes(l)
                }
                if (e.bucketIndices.length > 0) {
                    var c = new dh,
                        f = !0,
                        d = !1,
                        p = void 0;
                    try {
                        for (var v, m = e.bucketIndices[Symbol.iterator](); !(f = (v = m.next()).done); f = !0) {
                            var h = v.value;
                            c.writeVarint(h)
                        }
                    } catch (e) {
                        d = !0, p = e
                    } finally {
                        try {
                            f || null == m.return || m.return()
                        } finally {
                            if (d) throw p
                        }
                    }
                    var y = c.toBytes();
                    t.writeVarint(f7), t.writeBytes(y)
                }
                if (t.writeVarint(de), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var g = dg(e.attributes);
                    t.writeVarint(dt), t.writeBytes(g)
                }
                return t.toBytes()
            }

            function dE(e, t, n) {
                var r = new dh;
                r.writeVarint(dn), r.writeVarint(n);
                var a = !0,
                    i = !1,
                    o = void 0;
                try {
                    for (var u, s = e[Symbol.iterator](); !(a = (u = s.next()).done); a = !0) {
                        var l = u.value;
                        r.writeVarint(dr), r.writeBytes(l)
                    }
                } catch (e) {
                    i = !0, o = e
                } finally {
                    try {
                        a || null == s.return || s.return()
                    } finally {
                        if (i) throw o
                    }
                }
                var c = !0,
                    f = !1,
                    d = void 0;
                try {
                    for (var p, v = t[Symbol.iterator](); !(c = (p = v.next()).done); c = !0) {
                        var m = p.value;
                        r.writeVarint(da), r.writeBytes(m)
                    }
                } catch (e) {
                    f = !0, d = e
                } finally {
                    try {
                        c || null == v.return || v.return()
                    } finally {
                        if (f) throw d
                    }
                }
                return r.toBytes()
            }

            function dS(e, t, n, r, a) {
                var i = new dh;
                i.writeVarint(di), i.writeVarint(r), i.writeVarint(du), i.writeString(a), i.writeVarint(dn), i.writeVarint(n);
                var o = !0,
                    u = !1,
                    s = void 0;
                try {
                    for (var l, c = e[Symbol.iterator](); !(o = (l = c.next()).done); o = !0) {
                        var f = l.value;
                        i.writeVarint(dr), i.writeBytes(f)
                    }
                } catch (e) {
                    u = !0, s = e
                } finally {
                    try {
                        o || null == c.return || c.return()
                    } finally {
                        if (u) throw s
                    }
                }
                var d = !0,
                    p = !1,
                    v = void 0;
                try {
                    for (var m, h = t[Symbol.iterator](); !(d = (m = h.next()).done); d = !0) {
                        var y = m.value;
                        i.writeVarint(da), i.writeBytes(y)
                    }
                } catch (e) {
                    p = !0, v = e
                } finally {
                    try {
                        d || null == h.return || h.return()
                    } finally {
                        if (p) throw v
                    }
                }
                return i.toBytes()
            }

            function dw(e) {
                var t = new dh;
                t.writeVarint(ds), t.writeString(dv), t.writeVarint(dl), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new dh;
                return r.writeVarint(dc), r.writeBytes(n), r.toBytes()
            }

            function dT(e) {
                var t = new dh;
                t.writeVarint(df), t.writeString(dv);
                var n = !0,
                    r = !1,
                    a = void 0;
                try {
                    for (var i, o = e[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                        var u = i.value;
                        t.writeVarint(dd), t.writeBytes(u)
                    }
                } catch (e) {
                    r = !0, a = e
                } finally {
                    try {
                        n || null == o.return || o.return()
                    } finally {
                        if (r) throw a
                    }
                }
                var s = t.toBytes(),
                    l = new dh;
                return l.writeVarint(dp), l.writeBytes(s), l.toBytes()
            }
            var dI = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function dN(e) {
                return dI.test(e)
            }
            var dA = [],
                dk = !1,
                dx = !1;

            function dR() {
                var e = arguments.length > 0 && void 0 !== arguments[0] && arguments[0],
                    t = !0,
                    n = !1,
                    r = void 0;
                try {
                    for (var a, i = dA[Symbol.iterator](); !(t = (a = i.next()).done); t = !0)(0, a.value)(e)
                } catch (e) {
                    n = !0, r = e
                } finally {
                    try {
                        t || null == i.return || i.return()
                    } finally {
                        if (n) throw r
                    }
                }
            }
            var dO = globalThis.window,
                dV = globalThis.document,
                dC = globalThis.navigator,
                dZ = void 0 === dO ? void 0 : dO,
                dL = void 0 === dV ? void 0 : dV,
                dB = null == dZ || void 0 === dC ? void 0 : dC,
                dF = function() {
                    if (null == dL) return sB;
                    var e = dL.querySelector('meta[name="device-meta"]');
                    if (null != e) {
                        var t, n = sL.safeParse(e.dataset);
                        if (n.success) return tS(tE({}, n.data), {
                            browser: "unknown" === n.data.browser ? sF(null != (t = null == dB ? void 0 : dB.userAgent) ? t : "") : n.data.browser
                        })
                    }
                    return sB
                },
                dP = function(e, t) {
                    var n, r, a = null != (n = t.flushIntervalMs) ? n : 5e3;

                    function i(e, n) {
                        if (t.onError) try {
                            t.onError(e, n)
                        } catch (t) {
                            console.error(e, n, t)
                        } else console.error(e, n)
                    }
                    if (!dN(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                            name: e
                        }),
                        function() {};
                    var o = new Map;

                    function u() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] && arguments[0];
                        if (0 !== o.size) try {
                            ! function(e) {
                                var t = o;
                                o = new Map;
                                var n = Date.now(),
                                    r = Array.from(t.values(), function(e) {
                                        var t = function(e) {
                                                var t = [],
                                                    n = [],
                                                    r = !0,
                                                    a = !1,
                                                    i = void 0;
                                                try {
                                                    for (var o, u = e[Symbol.iterator](); !(r = (o = u.next()).done); r = !0) {
                                                        var s = tF(o.value, 2),
                                                            l = s[0],
                                                            c = s[1];
                                                        c > 0 && (t.push(l), n.push(c))
                                                    }
                                                } catch (e) {
                                                    a = !0, i = e
                                                } finally {
                                                    try {
                                                        r || null == u.return || u.return()
                                                    } finally {
                                                        if (a) throw i
                                                    }
                                                }
                                                return {
                                                    bucketIndices: t,
                                                    countsInBuckets: n
                                                }
                                            }(e.bucketCounts),
                                            r = t.bucketIndices,
                                            a = t.countsInBuckets;
                                        return {
                                            name: e.name,
                                            sum: e.sum,
                                            count: e.count,
                                            bucketIndices: r,
                                            countsInBuckets: a,
                                            timestampMs: n,
                                            attributes: e.attributes
                                        }
                                    }),
                                    a = "u" > typeof crypto && "function" == typeof crypto.randomUUID ? crypto.randomUUID() : "web-telemetry-".concat(Date.now(), "-").concat(Math.random().toString(16).slice(2));
                                e || dx || "u" > typeof document && "hidden" === document.visibilityState ? fz("/v1/events/optimized", dT([dS([], r.map(d_), n, 1, a)]).buffer) : fJ("/v1/events/optimized", dT([dS([], r.map(d_), n, 1, a)]))
                            }(t)
                        } catch (t) {
                            i("@rbx/web-telemetry: failed to send histograms: ".concat(String(t)), {
                                name: e
                            })
                        }
                    }
                    return dA.push(u), dk || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                            "hidden" === document.visibilityState && dR()
                        }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                            dx = !0, dR()
                        }), dk = !0),
                        function(t, n, s) {
                            var l, c = "".concat(e, "_").concat(t);
                            if (! function(e, t) {
                                    if (!dN(e)) return !1;
                                    if (t) {
                                        var n = !0,
                                            r = !1,
                                            a = void 0;
                                        try {
                                            for (var i, o = Object.keys(t)[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                                var u = i.value;
                                                if (!dN(u)) return !1
                                            }
                                        } catch (e) {
                                            r = !0, a = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
                                            } finally {
                                                if (r) throw a
                                            }
                                        }
                                    }
                                    return !0
                                }(c, n)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                name: t
                            });
                            var f = null != s ? s : 0;
                            if (!Number.isFinite(f)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                name: t
                            });
                            var d = n && Object.keys(n).length > 0 ? n : void 0,
                                p = function(e, t) {
                                    if (!t || 0 === Object.keys(t).length) return e;
                                    var n = Object.keys(t).sort().map(function(e) {
                                        return "".concat(e, "=").concat(t[e])
                                    }).join("&");
                                    return "".concat(e, "|").concat(n)
                                }(c, d),
                                v = o.get(p);
                            v || (v = {
                                name: c,
                                attributes: d,
                                sum: 0,
                                count: 0,
                                bucketCounts: new Map
                            }, o.set(p, v)), v.sum += f, v.count += 1;
                            var m = function(e) {
                                if (e <= 0) return -1;
                                if (e < 1e-4) return 1;
                                if (e > 1e11) return 272;
                                var t = Math.log10(e),
                                    n = Math.floor((t - -4) * 18);
                                return 1e-9 > Math.abs((t - -4) * 18 - n) && n > 0 && (n -= 1), n + 2
                            }(f);
                            v.bucketCounts.set(m, (null != (l = v.bucketCounts.get(m)) ? l : 0) + 1),
                                function e() {
                                    void 0 === r && (r = setTimeout(function() {
                                        r = void 0, u(), o.size > 0 && e()
                                    }, a))
                                }()
                        }
                }("WWW_PageTelemetry", {}),
                dU = {
                    ServerList: .001,
                    Home: .003,
                    Profile: .003,
                    GameDetail: .004,
                    Friends: .004,
                    Settings: .006,
                    Login: .015,
                    GroupDetails: .015,
                    LeanerRobuxRedesignModel: .02,
                    robuxRedesign: .025,
                    ConfigurePrivateServer: .025,
                    Avatar: .025,
                    Support: .1,
                    GroupSearch: .1,
                    VerifyEmail: .1,
                    NotApproved: .1,
                    PostPurchase: .1,
                    CrossDeviceLoginConfirmCode: .15,
                    PreAuthLanding_NonAPAC: .15,
                    RefundAgreementPage: .15,
                    MobileAppCreateAccount: .15,
                    PaymentMethods: .15,
                    ShopGiftCards: .2,
                    VirtualEventDetails: .2,
                    BundleDetail: .25,
                    SecurityFeedback: .25,
                    Redeem: .25,
                    GiftCardsLanding: .5,
                    PreAuthLanding_Three_Sorts: .5,
                    Create_Community: .5,
                    SafetySupportPage: .5,
                    CreditCardVerificationPage: .5,
                    ModerationPortalPage: 1,
                    Abuse_Report_Platform: 1,
                    AccountSwitcherIframe: 1,
                    AvatarUpsell: 1,
                    BraintreePayment: 1,
                    GiftingProducts: 1,
                    LoginRedirect: 1,
                    LookDetail: 1,
                    NativeAdsList: 1,
                    NuveiPayment: 1,
                    PreAuthLanding: 1,
                    PreAuthLanding_APAC: 1,
                    ResetPassword: 1,
                    SecurityNotification: 1,
                    Sitemap: 1,
                    SongDetails: 1,
                    SupportCenter: 1,
                    SupportedBrowsers: 1,
                    XsollaPayment: 1,
                    SduiLandingPage_action: 1,
                    SduiLandingPage_adventure: 1,
                    SduiLandingPage_education: 1,
                    SduiLandingPage_first_person_shooters: 1,
                    SduiLandingPage_horror: 1,
                    SduiLandingPage_party_casual: 1,
                    SduiLandingPage_puzzle: 1,
                    SduiLandingPage_roleplaying_games: 1,
                    SduiLandingPage_shooter: 1,
                    SduiLandingPage_simulation: 1,
                    SduiLandingPage_social: 1,
                    SduiLandingPage_sports: 1,
                    SduiLandingPage_strategy: 1,
                    SduiLandingPage_survival: 1,
                    SduiLandingPage_the_hunt_roblox_20: 1
                },
                dX = /[^A-Za-z0-9_]/g,
                dW = {
                    ttfb: "TTFB",
                    fcp: "FCP",
                    lcp: "LCP",
                    inp: "INP",
                    cls: "CLS",
                    interactive: "Interactive",
                    paintToInteractive: "PaintToInteractive"
                };

            function dD(e) {
                return new Promise(function(t, n) {
                    e.oncomplete = e.onsuccess = function() {
                        return t(e.result)
                    }, e.onabort = e.onerror = function() {
                        return n(e.error)
                    }
                })
            }

            function dY(e) {
                return dD(e.getAllKeys())
            }

            function dG(e) {
                var t;

                function n() {
                    var n, r, a, i;
                    return void 0 == t && (n = e.dbName || "sentry-offline", r = e.storeName || "queue", (a = indexedDB.open(n)).onupgradeneeded = function() {
                        return a.result.createObjectStore(r)
                    }, i = dD(a), t = function(e) {
                        return i.then(function(t) {
                            return e(t.transaction(r, "readwrite").objectStore(r))
                        })
                    }), t
                }
                return {
                    push: function(t) {
                        return rq(function() {
                            var r;
                            return r$(this, function(a) {
                                switch (a.label) {
                                    case 0:
                                        var i, o;
                                        return a.trys.push([0, 2, , 3]), r = rD(t), [4, (i = n(), o = e.maxQueueSize || 30, i(function(e) {
                                            return dY(e).then(function(t) {
                                                var n;
                                                if (!(t.length >= o)) return e.put(r, (n = Math).max.apply(n, tr(t).concat([0])) + 1), dD(e.transaction)
                                            })
                                        }))];
                                    case 1:
                                    case 2:
                                        return a.sent(), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        })()
                    },
                    unshift: function(t) {
                        return rq(function() {
                            var r;
                            return r$(this, function(a) {
                                switch (a.label) {
                                    case 0:
                                        var i, o;
                                        return a.trys.push([0, 2, , 3]), r = rD(t), [4, (i = n(), o = e.maxQueueSize || 30, i(function(e) {
                                            return dY(e).then(function(t) {
                                                var n;
                                                if (!(t.length >= o)) return e.put(r, (n = Math).min.apply(n, tr(t).concat([0])) - 1), dD(e.transaction)
                                            })
                                        }))];
                                    case 1:
                                    case 2:
                                        return a.sent(), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        })()
                    },
                    shift: function() {
                        return rq(function() {
                            var e;
                            return r$(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return t.trys.push([0, 2, , 3]), [4, n()(function(e) {
                                            return dY(e).then(function(t) {
                                                var n = t[0];
                                                if (null != n) return dD(e.get(n)).then(function(t) {
                                                    return e.delete(n), dD(e.transaction).then(function() {
                                                        return t
                                                    })
                                                })
                                            })
                                        })];
                                    case 1:
                                        if (e = t.sent()) return [2, function(e) {
                                            var t = "string" == typeof e ? rW(e) : e;

                                            function n(e) {
                                                var n = t.subarray(0, e);
                                                return t = t.subarray(e + 1), n
                                            }

                                            function r() {
                                                var e, r, a = t.indexOf(10);
                                                return a < 0 && (a = t.length), JSON.parse((e = n(a), (r = ts(to)).decodePolyfill ? r.decodePolyfill(e) : new TextDecoder().decode(e)))
                                            }
                                            for (var a = r(), i = []; t.length;) {
                                                var o = r(),
                                                    u = "number" == typeof o.length ? o.length : void 0;
                                                i.push([o, u ? n(u) : r()])
                                            }
                                            return [a, i]
                                        }(e)];
                                        return [3, 3];
                                    case 2:
                                        return t.sent(), [3, 3];
                                    case 3:
                                        return [2, void 0]
                                }
                            })
                        })()
                    }
                }
            }
            var dj = "MULTIPLEXED_TRANSPORT_EXTRA_KEY";

            function dM(e, t) {
                var n;
                return rU(e, function(e, r) {
                    return t.includes(r) && (n = Array.isArray(e) ? e[1] : void 0), !!n
                }), n
            }
            var dz = window.Roblox["core-lib"].url.index,
                dJ = [/get663\.com/i, /\bg663/i],
                dK = [/extensions\//i, /^chrome(-extensions?)?:\/\//i, /^moz-extension:\/\//i, /^safari(-web)?-extension:\/\//i, /^blob:/i, /^https?:\/\/arkoselabs\.(roblox\.com|sitetest\d\.robloxlabs\.com)\//i, /^https?:\/\/([a-z0-9-]+\.)*(arkoselabs|funcaptcha)\.com\//i].concat(tr(dJ)),
                dH = tr(dJ).concat([/Failed to fetch \(get663\.com\)/i, /WKWebView API client did not respond to this postMessage/i, /ResizeObserver loop limit exceeded/i, /ResizeObserver loop completed with undelivered notifications/i, /^Script error\.?$/i, /Non-Error promise rejection captured with value: (undefined|null)$/i]),
                dQ = /^(?:Failed to fetch|Load failed|NetworkError when attempting to fetch resource\.) \(([^)]+)\)$/i,
                dq = tr(dz.defaultUrlOptions.domainAllowlist).concat([".rbxcdn.com", ".simulpong.com"]);

            function d$(e) {
                var t = e.replace(/:\d+$/, "").toLowerCase();
                return dq.some(function(e) {
                    return e.startsWith(".") ? t === e.slice(1) || t.endsWith(e) : t === e
                })
            }
            var d0 = /\b(?:CriOS|GSA)\//,
                d1 = [],
                d2 = !1,
                d3 = !1;

            function d5(e, t, n) {
                try {
                    ! function(e, t) {
                        var n = e.map(function(e) {
                                return {
                                    name: e.name,
                                    value: e.value,
                                    timestampMs: e.timestampMs,
                                    attributes: e.attributes
                                }
                            }),
                            r = Date.now();
                        !0 === t || d3 || "u" > typeof document && "hidden" === document.visibilityState ? fz("/v1/events/single", dw(dE(n.map(db), [], r)).buffer) : fJ("/v1/events/single", dw(dE(n.map(db), [], r)))
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function d9() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, a = d1[Symbol.iterator](); !(e = (r = a.next()).done); e = !0) {
                        var i = r.value,
                            o = i.items,
                            u = i.onFlushError,
                            s = o.splice(0);
                        0 !== s.length && d5(s, u, !0)
                    }
                } catch (e) {
                    t = !0, n = e
                } finally {
                    try {
                        e || null == a.return || a.return()
                    } finally {
                        if (t) throw n
                    }
                }
            }

            function d4(e, t) {
                var n, r, a, i = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    o = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function u(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!dN(e)) return u('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};

                function s(t) {
                    u("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var l = [];
                return d1.push({
                        items: l,
                        onFlushError: s
                    }), d2 || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && d9()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        d3 = !0, d9()
                    }), d2 = !0),
                    function(t, n, r) {
                        var c = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!dN(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        a = void 0;
                                    try {
                                        for (var i, o = Object.keys(t)[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                            var u = i.value;
                                            if (!dN(u)) return !1
                                        }
                                    } catch (e) {
                                        r = !0, a = e
                                    } finally {
                                        try {
                                            n || null == o.return || o.return()
                                        } finally {
                                            if (r) throw a
                                        }
                                    }
                                }
                                return !0
                            }(c, n)) return void u("@rbx/web-telemetry: invalid event name or attribute key", {
                            name: t,
                            attributes: n
                        });
                        var f = null != r ? r : 1;
                        if (!Number.isFinite(f)) return void u("@rbx/web-telemetry: value must be a finite number", {
                            name: t,
                            attributes: n
                        });
                        var d = n && Object.keys(n).length > 0 ? n : void 0;
                        l.push({
                            name: c,
                            attributes: d,
                            value: f,
                            timestampMs: Date.now()
                        }), l.length >= i ? (void 0 !== a && (clearTimeout(a), a = void 0), d5(l.splice(0, i), s)) : void 0 === a && (a = setTimeout(function() {
                            for (a = void 0; l.length > 0;) d5(l.splice(0, i), s)
                        }, o))
                    }
            }
            var d8 = function() {
                    if (void 0 !== dZ) return null != dZ.__rbxSentryQueue || (dZ.__rbxSentryQueue = []), dZ.__rbxSentryQueue
                },
                d6 = function(e) {
                    return (void 0 === e ? "undefined" : (0, tW._)(e)) === "object" && null !== e && Object.getPrototypeOf(e) === Object.prototype
                },
                d7 = ["user", "level", "extra", "contexts", "tags", "fingerprint", "propagationContext"],
                pe = function(e, t) {
                    return tS(tE({}, e), {
                        extra: tS(tE({}, d6(e.extra) ? e.extra : {}), {
                            sentryQueuedAtMs: t
                        })
                    })
                },
                pt = function(e, t) {
                    if (void 0 === e) return {
                        extra: {
                            sentryQueuedAtMs: t
                        }
                    };
                    if (!d6(e)) return e;
                    if (Object.keys(e).some(function(e) {
                            return d7.includes(e)
                        })) return pe(e, t);
                    var n = e.captureContext;
                    return void 0 === n ? tS(tE({}, e), {
                        captureContext: {
                            extra: {
                                sentryQueuedAtMs: t
                            }
                        }
                    }) : d6(n) ? tS(tE({}, e), {
                        captureContext: pe(n, t)
                    }) : e
                },
                pn = function(e, t) {
                    var n = tF(e, 2);
                    return [n[0], pt(n[1], t)]
                },
                pr = /^\/[a-z]{2}(?:-[a-z]{2})\//i,
                pa = /^\/home\/?$/i,
                pi = /^\/users\/[^/]+\/profile/i,
                po = /^\/users\/[^/]+\/friends/i,
                pu = /^\/communities\/[^/]+\/[^/]+/i,
                ps = /^\/mobile-app-upgrades\/.*/i,
                pl = /^\/upgrades\/.*/i,
                pc = /^\/login-redirect(?:\/[^?]*)?(?:\?.*)?$/i,
                pf = /^\/(?:[^/]+\/)?download$/i,
                pd = /^\/spotlight\/.*/i,
                pp = function(e) {
                    return e < 0 ? 0 : e > 1 ? 1 : e
                };

            function pv(e) {
                return (e || "").toLowerCase().replace(pr, "/")
            }

            function pm(e, t) {
                var n;
                return pa.test(e) && (n = pp(.1 * t)), pi.test(e) && (n = pp(.2 * t)), po.test(e) && (n = pp(.2 * t)), pu.test(e) && (n = pp(.2 * t)), ps.test(e) && (n = .005), pl.test(e) && (n = .005), pc.test(e) && (n = 1), pf.test(e) && (n = 1), pd.test(e) && (n = .1), null != n ? n : t
            }
            var ph = [],
                py = ["css.rbxcdn.com", "static.rbxcdn.com", "js.rbxcdn.com", "tr.rbxcdn.com", "metrics.roblox.com", "images.rbxcdn.com"],
                pg = [".woff2", ".woff"],
                pb = new Set(["resource.link", "resource.script", "resource.css", "resource.img", "resource.iframe"]),
                p_ = new Set(["ReferenceError", "TypeError", "SyntaxError"]),
                pE = new Set(["DOMException", "NotAllowedError", "SecurityError", "QuotaExceededError", "NotFoundError", "NotReadableError", "NotSupportedError", "InvalidStateError", "OverconstrainedError"]),
                pS = new Set(["FetchError", "ResponseError", "NetworkError", "TimeoutError"]),
                pw = new Set(["AbortError"]),
                pT = [/^(?:Failed to fetch|Load failed|NetworkError when attempting to fetch)/i, /^\d{3} [A-Z]+ https?:\/\//, /^(?:signal timed out|The operation timed out)/i],
                pI = /^(?:signal is aborted without reason|The operation was aborted|The user aborted a request|This operation was aborted|Fetch is aborted)/i,
                pN = /Loading (?:CSS )?chunk [\w-]+ failed|Failed to fetch dynamically imported module|Importing a module script failed/i,
                pA = /^(?:Non-Error|Object captured as)/i,
                pk = new Set(["ReferenceError", "TypeError", "SyntaxError", "Error", "Other"]),
                px = function(e) {
                    var t, n = null == (t = e.exception) ? void 0 : t.values;
                    return n && n.length > 0 ? n[n.length - 1] : void 0
                },
                pR = function(e) {
                    var t, n, r, a = px(e);
                    if (!a) return "Other";
                    var i = null != (t = a.type) ? t : "",
                        o = null != (n = a.value) ? n : "";
                    return (null == (r = a.mechanism) ? void 0 : r.synthetic) || "UnhandledRejection" === i || pA.test(o) ? "Other" : "ChunkLoadError" === i || pN.test(o) ? "ChunkLoadError" : pS.has(i) || pT.some(function(e) {
                        return e.test(o)
                    }) ? "Network" : pw.has(i) || pI.test(o) ? "Aborted" : pE.has(i) ? "DOMException" : p_.has(i) ? i : "Error" === i ? "Error" : "Other"
                },
                pO = /^[a-z][a-z0-9+.-]*:\/\/([^/?#]+)/i,
                pV = function(e) {
                    var t, n, r;
                    return null != (t = null == (r = e.exception) || null == (n = r.values) ? void 0 : n.some(function(e) {
                        var t, n, r;
                        return (null != (t = null == (r = e.stacktrace) || null == (n = r.frames) ? void 0 : n.length) ? t : 0) > 0
                    })) && t
                },
                pC = function(e, t) {
                    var n, r, a;
                    return null != (n = null == (a = e.exception) || null == (r = a.values) ? void 0 : r.some(function(e) {
                        var n, r;
                        return null == (r = e.stacktrace) || null == (n = r.frames) ? void 0 : n.some(function(e) {
                            var n, r, a = null == (r = pO.exec(null != (n = e.filename) ? n : "")) ? void 0 : r[1];
                            return null != a && t(a)
                        })
                    })) && n
                },
                pZ = d4("WWW_PageTelemetry"),
                pL = new Set(["ServerList"]),
                pB = function() {
                    var e = document.querySelector('meta[name="page-meta"]');
                    return null == e ? void 0 : e.dataset.internalPageName
                },
                pF = function() {
                    try {
                        var e = pB();
                        e && !pL.has(e) && pZ("PageViewed", {
                            internalPageName: e
                        })
                    } catch (e) {}
                };
            "loading" === document.readyState ? document.addEventListener("DOMContentLoaded", pF) : pF();
            var pP = document.querySelector('meta[name="sentry-meta"]'),
                pU = document.querySelector('meta[name="environment-meta"]'),
                pX = null != (e9 = null == pP ? void 0 : pP.dataset) ? e9 : {},
                pW = pX.dsn,
                pD = pX.envName,
                pY = pX.sampleRate,
                pG = pX.tracesSampleRate,
                pj = null != pW ? pW : "https://24df60727c94bd0aa14ab1269d104a21@o293668.ingest.us.sentry.io/4509158985826304",
                pM = (L = (Z = sX(window.location.hostname, null == pU ? void 0 : pU.dataset)).production, B = Z.domainName, L ? "https://tracing.roblox.com/v1/traces" : null != (C = ({
                    sitetest1: "https://otel-collector-otlp-http-sitetest1-snc3.simulpong.com/v1/traces",
                    sitetest2: "https://otel-collector-otlp-http-sitetest2-snc2.simulpong.com/v1/traces",
                    sitetest3: sU
                })[B.toLowerCase()]) ? C : sU),
                pz = sX(window.location.hostname, null == pU ? void 0 : pU.dataset).production ? "https://bcafd66a36fdc3df18b1666ccfdbfaec@sentry-relay.rbxinfra.com/21" : "https://ee6f913759705f6d51358229e4278e56@sentry.stage.rbx.com/24",
                pJ = null == pY ? .001 : parseFloat(pY),
                pK = null == pG ? 0 : parseFloat(pG),
                pH = 0 === pK,
                pQ = !pH && (0, uA.isTestSite)(),
                pq = pQ ? 1 : Math.min(pK, .008),
                p$ = uI.authenticatedUser,
                p0 = function() {
                    return document.querySelector('meta[name="page-meta"]')
                },
                p1 = (P = (F = {
                    publish: d4("WWW_PageTelemetry"),
                    getInternalPageName: function() {
                        var e;
                        return null == (e = p0()) ? void 0 : e.dataset.internalPageName
                    },
                    isFirstPartyHost: d$
                }).publish, U = F.getInternalPageName, X = F.isFirstPartyHost, D = void 0 === (W = F.limits) ? {
                    perError: 5,
                    perPage: 25
                } : W, Y = new Map, G = 0, j = !1, M = !1, {
                    track: function(e) {
                        if (!M) {
                            var t, n, r, a, i, o = pR(e);
                            if (!(pk.has(o) && pV(e)) || pC(e, X)) {
                                var u, s = (void 0 === (u = U()) || "" === u ? "Unknown" : u).replace(/[^A-Za-z0-9_]/g, "_");
                                if (G >= D.perPage) {
                                    j || (j = !0, P("SentryErrorCapReached_".concat(s), {
                                        category: o,
                                        cap: "perPage"
                                    }));
                                    return
                                }
                                var l = px(e),
                                    c = (null != (t = null != (n = null == l ? void 0 : l.value) ? n : e.message) ? t : "").slice(0, 200),
                                    f = "".concat(o, ":").concat(c),
                                    d = null != (r = Y.get(f)) ? r : 0;
                                if (d >= D.perError) {
                                    d === D.perError && (Y.set(f, d + 1), P("SentryErrorCapReached_".concat(s), {
                                        category: o,
                                        cap: "perError"
                                    }));
                                    return
                                }
                                Y.set(f, d + 1), G += 1, P("SentryError_".concat(s), {
                                    category: o,
                                    handled: String(null == (a = null == l || null == (i = l.mechanism) ? void 0 : i.handled) || a)
                                })
                            }
                        }
                    },
                    stop: function() {
                        M = !0
                    },
                    resume: function() {
                        M = !1, Y = new Map, G = 0, j = !1
                    }
                }),
                p2 = tO(),
                p3 = (q = (Q = {
                    isNoiseEvent: function(e) {
                        var t, n, r, a, i = null != (t = null == (n = e.breadcrumbs) ? void 0 : n.map(function(e) {
                            var t = null != e.data ? uZ(e.data).getOrDefault("") : "";
                            return [e.message, t].filter(Boolean).join(" ")
                        }).join(" ")) ? t : "";
                        return !!(i.length > 0 && dJ.some(function(e) {
                            return e.test(i)
                        })) || null != (a = null == (r = e.exception) ? void 0 : r.values) && 0 !== a.length && a.every(function(e) {
                            if ("TypeError" !== e.type) return !1;
                            var t, n, r = null == (n = dQ.exec(null != (t = e.value) ? t : "")) ? void 0 : n[1];
                            return null != r && !d$(r)
                        }) || function(e) {
                            var t, n, r, a, i = null == (n = e.exception) ? void 0 : n.values;
                            if (null == i || 0 === i.length) return !1;
                            var o = null != (t = null == (a = e.request) || null == (r = a.headers) ? void 0 : r["User-Agent"]) ? t : "";
                            return d0.test(o) && i.every(function(e) {
                                return "Error" === e.type && "Na" === e.value
                            })
                        }(e)
                    },
                    track: p1.track,
                    sampleRate: (J = pJ < 0 ? 0 : pJ > 1 ? 1 : pJ, K = window.location.pathname.replace(/^\/[a-z]{2}(?:-[a-z]{2})\//i, "/"), void 0 !== (H = null == (z = Object.values({
                        PreAuthLandingPageRegex: {
                            pattern: /^\/$/i,
                            sampleRate: 1
                        },
                        PaymentTeamPagesRegex: {
                            pattern: /^\/(?:upgrades|redeem)(?:\/|$)/i,
                            sampleRate: 1
                        },
                        SpotlightPageRegex: {
                            pattern: /^\/spotlight\/.*/i,
                            sampleRate: 1
                        }
                    }).find(function(e) {
                        return e.pattern.test(K)
                    })) ? void 0 : z.sampleRate) ? H : J),
                    dedupe: {
                        processEvent: function(e) {
                            var t, n = nP();
                            return null === (n ? null == (t = p2.processEvent) ? void 0 : t.call(p2, e, {}, n) : e) ? null : e
                        }
                    }
                }).isNoiseEvent, $ = Q.track, ee = Q.sampleRate, et = Q.dedupe, er = void 0 === (en = Q.random) ? Math.random : en, ea = Number.isFinite(ee) ? ee : 1, function(e, t) {
                    if (q(e)) return null;
                    try {
                        $(e)
                    } catch (e) {}
                    return er() >= ea ? null : et.processEvent(e)
                });
            window.addEventListener("pagehide", p1.stop), window.addEventListener("pageshow", function(e) {
                e.persisted && p1.resume()
            });
            var p5 = (0, uN.getDeviceMeta)(),
                p9 = {
                    deviceInfo: {
                        deviceType: sL.shape.deviceType.parse(null == p5 ? void 0 : p5.deviceType),
                        browser: sF(navigator.userAgent)
                    },
                    requestCountryCode: (s = null != (ei = null == (eo = null != (o = null == (u = document.querySelector('meta[name="request-context-data"]')) ? void 0 : u.dataset) ? o : null) ? void 0 : eo.requestCountryCode) ? ei : "", /^[A-Za-z]{2}$/.test(s) ? s.toUpperCase() : "")
                };
            ! function() {
                var e, t, n, r = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                    a = !r.skipBrowserExtensionCheck && !! function() {
                        if (void 0 === to.window || to.nw) return !1;
                        var e, t = to.chrome || to.browser;
                        if (!(null == t || null == (e = t.runtime) ? void 0 : e.id)) return !1;
                        var n = t3();
                        return !(to === to.top && /^(?:chrome-extension|moz-extension|ms-browser-extension|safari-web-extension):\/\//.test(n))
                    }() && (il && td(function() {
                        console.error("[Sentry] You cannot use Sentry.init() in a browser extension, see: https://docs.sentry.io/platforms/javascript/best-practices/browser-extensions/")
                    }), !0),
                    i = null == r.defaultIntegrations ? [nD(), {
                        name: "FunctionToString",
                        setupOnce: function() {
                            ev = Function.prototype.toString;
                            try {
                                Function.prototype.toString = function() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    var r = t6(this),
                                        a = nj.has(nP()) && void 0 !== r ? r : this;
                                    return ev.apply(a, t)
                                }
                            } catch (e) {}
                        },
                        setup: function(e) {
                            nj.set(e, !0)
                        }
                    }, {
                        name: "ConversationId",
                        setup: function(e) {
                            e.on("spanStart", function(e) {
                                var t = nL().getScopeData(),
                                    n = nB().getScopeData(),
                                    r = t.conversationId || n.conversationId;
                                if (r) {
                                    var a = rl(e),
                                        i = a.op,
                                        o = a.data,
                                        u = a.description;
                                    if (!(null == i ? void 0 : i.startsWith("gen_ai.")) && !o["ai.operationId"] && !(null == u ? void 0 : u.startsWith("ai."))) return;
                                    e.setAttribute("gen_ai.conversation.id", r)
                                }
                            })
                        }
                    }, ip(), ic(), iI(), iO(), tO(), {
                        name: "HttpContext",
                        preprocessEvent: function(e) {
                            if (to.navigator || to.location || to.document) {
                                var t, n = aj(),
                                    r = tE({}, n.headers, null == (t = e.request) ? void 0 : t.headers);
                                e.request = tS(tE({}, n, e.request), {
                                    headers: r
                                })
                            }
                        }
                    }, {
                        name: "CultureContext",
                        preprocessEvent: function(e) {
                            var t, n = ig();
                            n && (e.contexts = tS(tE({}, e.contexts), {
                                culture: tE({}, n, null == (t = e.contexts) ? void 0 : t.culture)
                            }))
                        },
                        processSegmentSpan: function(e) {
                            var t = ig();
                            t && (e.attributes = tE({
                                "culture.locale": t.locale,
                                "culture.timezone": t.timezone,
                                "culture.calendar": t.calendar
                            }, e.attributes))
                        }
                    }, iy()] : r.defaultIntegrations,
                    o = tS(tE({}, r), {
                        enabled: !a && r.enabled,
                        stackParser: Array.isArray(t = r.stackParser || iW) ? tI.apply(void 0, tr(t)) : t,
                        integrations: function(e) {
                            var t, n, r = e.defaultIntegrations || [],
                                a = e.integrations;
                            if (r.forEach(function(e) {
                                    e.isDefaultInstance = !0
                                }), Array.isArray(a)) n = tr(r).concat(tr(a));
                            else if ("function" == typeof a) {
                                var i = a(r);
                                n = Array.isArray(i) ? i : [i]
                            } else n = r;
                            return t = {}, n.forEach(function(e) {
                                var n = e.name,
                                    r = t[n];
                                r && !r.isDefaultInstance && e.isDefaultInstance || (t[n] = e)
                            }), Object.values(t)
                        }({
                            integrations: r.integrations,
                            defaultIntegrations: i
                        }),
                        transport: r.transport || ij
                    });
                !0 === o.debug && (ta ? th.enable() : td(function() {
                    console.warn("[Sentry] Cannot initialize SDK with `debug` option using a non-debug bundle.")
                })), nL().update(o.initialScope), e = n = new aM(o), nL().setClient(e), n.init()
            }({
                dsn: pj,
                integrations: function(e) {
                    return tr(e.filter(function(e) {
                        return "Dedupe" !== e.name
                    })).concat([uE({
                        detectRedirects: !0
                    })])
                },
                environment: null != pD ? pD : "staging",
                tracesSampleRate: pq,
                tracesSampler: pH ? void 0 : function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                        n = pp(e);
                    return function(e) {
                        return void 0 !== e.parentSampled ? +!!e.parentSampled : t ? n : pm(pv(e.name || ("u" > typeof window ? window.location.pathname : "") || ""), n)
                    }
                }(pq, pQ),
                sampleRate: 1,
                replaysOnErrorSampleRate: pJ,
                denyUrls: dK,
                ignoreErrors: dH,
                beforeSend: p3,
                beforeSendTransaction: function(e) {
                    ! function(e, t, n) {
                        try {
                            var r, a = function(e, t) {
                                var n = null != (b = null == (E = e.contexts) ? void 0 : E.trace) ? b : {},
                                    r = null == (S = e.contexts) ? void 0 : S.otel,
                                    a = n.trace_id,
                                    i = n.span_id,
                                    o = n.parent_span_id;
                                if (!a) return null;
                                var u = tr((null == r ? void 0 : r.resource) ? uB([r.resource]) : uB([{
                                        "service.name": "web"
                                    }, e.environment ? {
                                        "deployment.environment": e.environment
                                    } : void 0, {
                                        "telemetry.sdk.name": "@sentry/browser"
                                    }, e.release ? {
                                        "telemetry.sdk.version": e.release
                                    } : void 0])).concat(tr(uB([{
                                        "device.type": uF(null == t || null == (y = t.deviceInfo) ? void 0 : y.deviceType),
                                        "browser.name": uF(null == t || null == (g = t.deviceInfo) ? void 0 : g.browser),
                                        "geo.country.iso_code": uF(null == t ? void 0 : t.requestCountryCode)
                                    }]))),
                                    s = [],
                                    l = null == (T = e.contexts) || null == (w = T.trace) ? void 0 : w.op,
                                    c = null == (N = e.contexts) || null == (I = N.trace) ? void 0 : I.status,
                                    f = function(e) {
                                        if (!e || (void 0 === e ? "undefined" : (0, tW._)(e)) !== "object") return [];
                                        var t = [],
                                            n = !0,
                                            r = !1,
                                            a = void 0;
                                        try {
                                            for (var i, o = Object.entries(e)[Symbol.iterator](); !(n = (i = o.next()).done); n = !0) {
                                                var u = tF(i.value, 2),
                                                    s = u[0],
                                                    l = u[1];
                                                if ("number" == typeof l.value && uX.has(s)) {
                                                    var c = "cls" === s ? 1e3 * l.value : l.value;
                                                    t.push({
                                                        key: "browser.web_vital.".concat(s),
                                                        value: {
                                                            intValue: String(Math.round(c))
                                                        }
                                                    })
                                                }
                                            }
                                        } catch (e) {
                                            r = !0, a = e
                                        } finally {
                                            try {
                                                n || null == o.return || o.return()
                                            } finally {
                                                if (r) throw a
                                            }
                                        }
                                        return t
                                    }(e.measurements),
                                    d = (null == r ? void 0 : r.attributes) ? tr(uB([r.attributes])).concat(tr(f)) : tr(uB([e.tags, {
                                        "sentry.transaction": e.transaction
                                    }, {
                                        "sentry.op": l
                                    }, l ? {
                                        op: l
                                    } : void 0, e.platform ? {
                                        platform: e.platform
                                    } : void 0, e.release ? {
                                        release: e.release
                                    } : void 0, "boolean" == typeof n.sampled ? {
                                        sampled: n.sampled
                                    } : void 0])).concat(tr(f));
                                s.push({
                                    traceId: a,
                                    spanId: null != i ? i : "0000000000000000",
                                    parentSpanId: o,
                                    name: null != (_ = e.transaction) ? _ : "unknown",
                                    kind: uU(l),
                                    startTimeUnixNano: uL(e.start_timestamp),
                                    endTimeUnixNano: uL(e.timestamp),
                                    attributes: d,
                                    status: uP(c)
                                });
                                var p = Array.isArray(e.spans) ? e.spans : [],
                                    v = !0,
                                    m = !1,
                                    h = void 0;
                                try {
                                    for (var y, g, b, _, E, S, w, T, I, N, A, k, x = p[Symbol.iterator](); !(v = (k = x.next()).done); v = !0) {
                                        var R, O, V, C, Z = k.value,
                                            L = null != (R = null != (O = Z.description) ? O : Z.op) ? R : "unknown",
                                            B = Z.op,
                                            F = Z.status,
                                            P = uB([Z.data, Z.tags, B ? {
                                                op: B
                                            } : void 0, {
                                                "sentry.op": B
                                            }]),
                                            U = {
                                                traceId: a,
                                                spanId: null != (V = Z.span_id) ? V : "0000000000000000",
                                                parentSpanId: null != (C = Z.parent_span_id) ? C : i,
                                                name: L,
                                                kind: uU(B),
                                                startTimeUnixNano: uL(Z.start_timestamp),
                                                endTimeUnixNano: uL(Z.timestamp),
                                                attributes: P,
                                                status: uP(F)
                                            };
                                        s.push(U)
                                    }
                                } catch (e) {
                                    m = !0, h = e
                                } finally {
                                    try {
                                        v || null == x.return || x.return()
                                    } finally {
                                        if (m) throw h
                                    }
                                }
                                return {
                                    resourceSpans: [{
                                        resource: {
                                            attributes: u
                                        },
                                        scopeSpans: [{
                                            scope: {
                                                name: "@sentry/browser",
                                                version: null == (A = e.sdk) ? void 0 : A.version
                                            },
                                            spans: s
                                        }]
                                    }]
                                }
                            }(t, n);
                            if (null == a) return;
                            (r = uZ(a)).isErr() || fetch(e, {
                                method: "POST",
                                body: r.value,
                                headers: {
                                    "content-type": "application/json"
                                }
                            }).then(function(e) {
                                e.ok || console.error("[OTEL DEBUG] Failed to send:", e.status, e.statusText)
                            }, function(e) {
                                console.error("[OTEL DEBUG] Fetch error:", e)
                            }).catch(function(e) {
                                console.error("[OTEL DEBUG] Catch error:", e)
                            })
                        } catch (e) {
                            console.error("[OTEL DEBUG] sendToOtel error:", e)
                        }
                    }(pM, e, p9);
                    var t, n, r, a, i, o, u = "u" > typeof window ? window.location.pathname : "",
                        s = pv(null != (t = e.transaction) ? t : u);
                    if (! function(e, t, n, r) {
                            if (r) return !0;
                            var a = pm(t, 5e-4),
                                i = pm(t, n);
                            return (e ? parseInt(e.slice(0, 8), 16) / 0x100000000 : Math.random()) < a / i
                        }(null != (n = null == (a = e.contexts) || null == (r = a.trace) ? void 0 : r.trace_id) ? n : "", s, pq, null == (o = e.sdkProcessingMetadata) || null == (i = o.capturedSpanScope) ? void 0 : i.getPropagationContext().sampled)) return null;
                    var l = function(e) {
                        if (!e.spans) return e;
                        var t = e.spans.filter(function(e) {
                            return null == e.op || !pb.has(e.op)
                        });
                        return tS(tE({}, e), {
                            spans: t
                        })
                    }(function(e) {
                        if (!e.spans) return e;
                        var t = e.spans.filter(function(e) {
                            if ("http.client" !== e.op) return !0;
                            var t, n, r = "string" == typeof(n = null != (t = e.description) ? t : e.data.url) ? n : void 0;
                            return null == r || ph.some(function(e) {
                                return e.test(r)
                            })
                        });
                        return tS(tE({}, e), {
                            spans: t
                        })
                    }(e));
                    if (!l.spans) return l;
                    var c = l.spans.filter(function(e) {
                        var t;
                        if ("http.client" === e.op || (null == (t = e.op) ? void 0 : t.startsWith("resource."))) {
                            var n, r = null != (n = e.description) ? n : e.data.url;
                            if ("string" == typeof r) return !(! function(e) {
                                if (!e.includes("css.rbxcdn.com")) return !1;
                                try {
                                    var t = new URL(e).pathname.toLowerCase();
                                    return pg.some(function(e) {
                                        return t.endsWith(e)
                                    })
                                } catch (t) {
                                    return /\.woff2?(?:[?#]|$)/i.test(e)
                                }
                            }(r) && py.some(function(e) {
                                return r.includes(e)
                            }))
                        }
                        return !0
                    });
                    return tS(tE({}, l), {
                        spans: c
                    })
                },
                transport: (eu = function(e) {
                    return (function() {
                        var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : ij;
                        return e = function(e) {
                                function t() {
                                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                    ta && th.log.apply(th, ["[Offline]:"].concat(tr(t)))
                                }
                                return function(n) {
                                    var r, a = function(e) {
                                            r && clearTimeout(r), r = ar(setTimeout(function() {
                                                return rq(function() {
                                                    var e;
                                                    return r$(this, function(n) {
                                                        switch (n.label) {
                                                            case 0:
                                                                return r = void 0, [4, s.shift()];
                                                            case 1:
                                                                return (e = n.sent()) && (t("Attempting to send previously queued event"), e[0].sent_at = new Date().toISOString(), o(e, !0).catch(function(e) {
                                                                    t("Failed to retry sending", e)
                                                                })), [2]
                                                        }
                                                    })
                                                })()
                                            }, e))
                                        },
                                        i = function() {
                                            r || (a(l), l = Math.min(2 * l, 36e5))
                                        },
                                        o = function(e) {
                                            var r = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                                            return rq(function() {
                                                var o, c, f, d, p, v;
                                                return r$(this, function(m) {
                                                    switch (m.label) {
                                                        case 0:
                                                            if (!(!r && rX(e, ["replay_event", "replay_recording"]))) return [3, 2];
                                                            return [4, s.push(e)];
                                                        case 1:
                                                            return m.sent(), a(100), [2, {}];
                                                        case 2:
                                                            if (m.trys.push([2, 6, , 14]), !(o = n.shouldSend)) return [3, 4];
                                                            return [4, n.shouldSend(e)];
                                                        case 3:
                                                            o = !1 === m.sent(), m.label = 4;
                                                        case 4:
                                                            if (o) throw Error("Envelope not sent because `shouldSend` callback returned false");
                                                            return [4, u.send(e)];
                                                        case 5:
                                                            if (c = m.sent(), f = 100, c) {
                                                                if (null == (d = c.headers) ? void 0 : d["retry-after"]) f = ao(c.headers["retry-after"]);
                                                                else if (null == (p = c.headers) ? void 0 : p["x-sentry-rate-limits"]) f = 6e4;
                                                                else if ((c.statusCode || 0) >= 400) return [2, c]
                                                            }
                                                            return a(f), l = 5e3, [2, c];
                                                        case 6:
                                                            var h, y;
                                                            return [4, (h = v = m.sent(), y = l, !rX(e, ["client_report"]) && (!n.shouldStore || n.shouldStore(e, h, y)))];
                                                        case 7:
                                                            if (!m.sent()) return [3, 12];
                                                            if (!r) return [3, 9];
                                                            return [4, s.unshift(e)];
                                                        case 8:
                                                            return m.sent(), [3, 11];
                                                        case 9:
                                                            return [4, s.push(e)];
                                                        case 10:
                                                            m.sent(), m.label = 11;
                                                        case 11:
                                                            return i(), t("Error sending. Event queued.", v), [2, {}];
                                                        case 12:
                                                            throw v;
                                                        case 13:
                                                            return [3, 14];
                                                        case 14:
                                                            return [2]
                                                    }
                                                })
                                            })()
                                        },
                                        u = e(n);
                                    if (!n.createStore) throw Error("No `createStore` function was provided");
                                    var s = n.createStore(n),
                                        l = 5e3;
                                    return n.flushAtStartup && i(), {
                                        send: o,
                                        flush: function(e) {
                                            return void 0 === e && (l = 5e3, a(100)), u.flush(e)
                                        }
                                    }
                                }
                            }(t),
                            function(t) {
                                var n = e(tS(tE({}, t), {
                                    createStore: dG
                                }));
                                return to.addEventListener("online", function(e) {
                                    return rq(function() {
                                        return r$(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return [4, n.flush()];
                                                case 1:
                                                    return e.sent(), [2]
                                            }
                                        })
                                    })()
                                }), n
                            }
                    })(ij)(tS(tE({}, e), {
                        dbName: "sentry-offline:".concat(e.url)
                    }))
                }, es = function(e) {
                    var t = [pj];
                    return e.getEvent(["event"]) && t.push(pz), t
                }, function(e) {
                    var t = function(t, n) {
                            var a = n ? "".concat(t, ":").concat(n) : t,
                                i = r.get(a);
                            if (!i) {
                                var o = rL(t);
                                if (!o) return;
                                var u = r0(o, e.tunnel);
                                i = n ? function(e) {
                                    var t = eu(e);
                                    return tS(tE({}, t), {
                                        send: function(e) {
                                            return rq(function() {
                                                var r;
                                                return r$(this, function(a) {
                                                    return (r = dM(e, ["event", "transaction", "profile", "replay_event"])) && (r.release = n), [2, t.send(e)]
                                                })
                                            })()
                                        }
                                    })
                                }(tS(tE({}, e), {
                                    url: u
                                })) : eu(tS(tE({}, e), {
                                    url: u
                                })), r.set(a, i)
                            }
                            return [t, i]
                        },
                        n = eu(e),
                        r = new Map,
                        a = es || function(e) {
                            var t, n = e.getEvent();
                            return (null == n || null == (t = n.extra) ? void 0 : t[dj]) && Array.isArray(n.extra[dj]) ? n.extra[dj] : []
                        };
                    return {
                        send: function(e) {
                            return rq(function() {
                                var r;

                                function i(t) {
                                    return dM(e, (null == t ? void 0 : t.length) ? t : ["event"])
                                }
                                return r$(this, function(o) {
                                    switch (o.label) {
                                        case 0:
                                            return [4, Promise.all(((r = a({
                                                envelope: e,
                                                getEvent: i
                                            }).map(function(e) {
                                                return "string" == typeof e ? t(e, void 0) : t(e.dsn, e.release)
                                            }).filter(function(e) {
                                                return !!e
                                            })).length ? r : [
                                                ["", n]
                                            ]).map(function(t) {
                                                var n = tF(t, 2),
                                                    r = n[0];
                                                return n[1].send(rP(r ? tS(tE({}, e[0]), {
                                                    dsn: r
                                                }) : e[0], e[1]))
                                            }))];
                                        case 1:
                                            return [2, o.sent()[0]]
                                    }
                                })
                            })()
                        },
                        flush: function(e) {
                            return rq(function() {
                                return r$(this, function(t) {
                                    switch (t.label) {
                                        case 0:
                                            return [4, Promise.all(tr(r.values()).concat([n]).map(function(t) {
                                                return t.flush(e)
                                            }))];
                                        case 1:
                                            return [2, t.sent().every(function(e) {
                                                return e
                                            })]
                                    }
                                })
                            })()
                        }
                    }
                })
            });
            var p4 = function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : p0(),
                    t = null == e ? void 0 : e.dataset.internalPageName;
                t && aP("internal-page-name", t)
            };
            el = {
                    id: null != (e4 = null == p$ || null == (e6 = p$.id) ? void 0 : e6.toString()) ? e4 : "-1",
                    username: null != (e8 = null == p$ ? void 0 : p$.name) ? e8 : "unknown"
                }, nB().setUser(el), p4(), "u" > typeof window && (! function(e) {
                    var t = null != (i = null == (o = d8()) ? void 0 : o.splice(0)) ? i : [],
                        n = !0,
                        r = !1,
                        a = void 0;
                    try {
                        for (var i, o, u, s = t[Symbol.iterator](); !(n = (u = s.next()).done); n = !0) {
                            var l = u.value,
                                c = l.args,
                                f = l.queuedAtMs;
                            e.apply(void 0, tr(pn(c, f)))
                        }
                    } catch (e) {
                        r = !0, a = e
                    } finally {
                        try {
                            n || null == s.return || s.return()
                        } finally {
                            if (r) throw a
                        }
                    }
                }(aB), window.Sentry = {
                    startSpan: function(e, t) {
                        var n = nZ(tu());
                        if (n.startSpan) return n.startSpan(e, t);
                        var r = i1(e),
                            a = e.forceTransaction,
                            i = e.parentSpan,
                            o = e.scope;
                        return nF(null == o ? void 0 : o.clone(), function() {
                            var n;
                            return (void 0 !== (n = i) ? function(e) {
                                return i$(n, e)
                            } : function(e) {
                                return e()
                            })(function() {
                                var n, o = nL(),
                                    u = i3(o, i),
                                    s = nP(),
                                    l = e.onlyIfParent && !u,
                                    c = l ? new iM : i0({
                                        parentSpan: u,
                                        spanArguments: r,
                                        forceTransaction: a,
                                        scope: o
                                    });
                                return l && (null == s || s.recordDroppedEvent("no_parent_span", "span")), n = c, (0, e7._)(n, iM) && "ignored" === n.dropReason && u || nb(o, c),
                                    function(e, t) {
                                        var n, r, a, i, o, u = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : function() {},
                                            s = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : function() {};
                                        try {
                                            o = e()
                                        } catch (e) {
                                            throw t(e), u(), e
                                        }
                                        return n = o, r = t, a = u, i = s, tq(n) ? nA(n, function(e) {
                                            a(), i(e)
                                        }, function(e) {
                                            r(e), a()
                                        }) : (a(), i(n), n)
                                    }(function() {
                                        return t(c)
                                    }, function() {
                                        var e = rl(c).status;
                                        c.isRecording() && (!e || "ok" === e) && c.setStatus({
                                            code: 2,
                                            message: "internal_error"
                                        })
                                    }, function() {
                                        c.end()
                                    })
                            })
                        })
                    },
                    getActiveSpan: rw,
                    flush: function(e) {
                        return rq(function() {
                            var t;
                            return r$(this, function(n) {
                                return (t = nP()) ? [2, t.flush(e)] : (ta && th.warn("Cannot flush events. No client defined."), [2, Promise.resolve(!1)])
                            })
                        })()
                    },
                    captureException: aB
                }),
                function(e, t, n, r) {
                    if (!("u" < typeof window) && "u" > typeof PerformanceObserver && Array.isArray(PerformanceObserver.supportedEntryTypes)) {
                        var a, i = {},
                            o = function(e) {
                                return function(t) {
                                    null != a || (a = n()), i[e] = {
                                        value: t.value
                                    }
                                }
                            };
                        lg(o("lcp")), ln(o("fcp")), lE(o("ttfb")), la(o("cls")), lm(o("inp"));
                        var u = !1,
                            s = function() {
                                if (!u) {
                                    u = !0;
                                    var o = function(e) {
                                        if (null == e.ttfb && 0 !== Object.keys(e).length && "u" > typeof performance) {
                                            var t = tF(performance.getEntriesByType("navigation"), 1)[0];
                                            if (t && t.responseStart > 0) {
                                                var n, r = null != (n = t.activationStart) ? n : 0;
                                                return {
                                                    value: Math.max(t.responseStart - r, 0)
                                                }
                                            }
                                        }
                                    }(i);
                                    o && (i.ttfb = o);
                                    var s = n();
                                    ! function(e, t, n, r, a, i) {
                                        if (t) {
                                            var o, u, s, l, c, f = null == (o = t.lcp) ? void 0 : o.value,
                                                d = null == (u = t.fcp) ? void 0 : u.value,
                                                p = null == (s = t.ttfb) ? void 0 : s.value,
                                                v = null == (l = t.cls) ? void 0 : l.value,
                                                m = null == (c = t.inp) ? void 0 : c.value;
                                            if ([f, d, p, v, m].some(function(e) {
                                                    return "number" == typeof e
                                                })) try {
                                                ((null == e3 || e5 !== e) && (e3 = new fG({
                                                    baseUrl: e
                                                }), e5 = e), e3).sendEvent(c0, {
                                                        localTimestamp: new Date().toISOString(),
                                                        userEventBase: {
                                                            userId: function(e) {
                                                                var t;
                                                                if (null != e) return (void 0 === e ? "undefined" : (0, tW._)(e)) === "bigint" ? e : null != (t = "number" == typeof e ? lS(e) : lw(e)) ? t : void 0
                                                            }(n)
                                                        },
                                                        page: r,
                                                        url: "u" < typeof window ? void 0 : window.location.href,
                                                        lcpMs: f,
                                                        fcpMs: d,
                                                        ttfbMs: p,
                                                        cls: v,
                                                        inpMs: m,
                                                        renderPlatform: i
                                                    }).catch(function() {}),
                                                    function(e, t, n) {
                                                        if (e) {
                                                            var r = (void 0 === t || "" === t ? "Unknown" : t).replace(dX, "_");
                                                            if (!(Math.random() >= (null != (c = dU[r]) ? c : .05))) {
                                                                var a = dF(),
                                                                    i = {
                                                                        appType: a.appType,
                                                                        browser: a.browser,
                                                                        host: n,
                                                                        deviceType: a.deviceType,
                                                                        os: a.operatingSystem
                                                                    },
                                                                    o = !1,
                                                                    u = !0,
                                                                    s = !1,
                                                                    l = void 0;
                                                                try {
                                                                    for (var c, f, d = Object.entries(dW)[Symbol.iterator](); !(u = (f = d.next()).done); u = !0) {
                                                                        var p, v = tF(f.value, 2),
                                                                            m = v[0],
                                                                            h = v[1],
                                                                            y = null == (p = e[m]) ? void 0 : p.value;
                                                                        "number" == typeof y && (dP("PagePerf_".concat(h, "_").concat(r), i, y), o = !0)
                                                                    }
                                                                } catch (e) {
                                                                    s = !0, l = e
                                                                } finally {
                                                                    try {
                                                                        u || null == d.return || d.return()
                                                                    } finally {
                                                                        if (s) throw l
                                                                    }
                                                                }
                                                                o && dR(!0)
                                                            }
                                                        }
                                                    }(t, a, i)
                                            } catch (e) {
                                                console.error("[PERF] Failed to send web vitals:", e)
                                            }
                                        }
                                    }(e, i, t(), s, null != a ? a : s, r)
                                }
                            };
                        document.addEventListener("visibilitychange", function() {
                            "hidden" === document.visibilityState && s()
                        })
                    }
                }(sD().apiGatewayUrl, function() {
                    return null == p$ ? void 0 : p$.id
                }, function() {
                    var e;
                    return null == (e = p0()) ? void 0 : e.dataset.internalPageName
                }, "dotnet");
            var p8 = function() {
                var e = p0();
                p4(e);
                var t = new MutationObserver(function(e) {
                    e.forEach(function(e) {
                        if ("attributes" === e.type && "data-internal-page-name" === e.attributeName && (0, e7._)(e.target, HTMLMetaElement)) {
                            var t = e.target.dataset.internalPageName;
                            t && aP("internal-page-name", t)
                        }
                    })
                });
                e && t.observe(e, {
                    attributes: !0,
                    attributeFilter: ["data-internal-page-name"]
                })
            };
            "loading" === document.readyState ? document.addEventListener("DOMContentLoaded", p8) : p8()
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "Sentry");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/sentry-e5a6a3733e60d29c.js.map