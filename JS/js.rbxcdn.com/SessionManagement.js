! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "845574244405ec17c7b026e810202cea3c5988c8"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "cc2bce86-0c74-4c0d-94b8-3811070a6c70", e._sentryDebugIdIdentifier = "sentry-dbid-cc2bce86-0c74-4c0d-94b8-3811070a6c70")
    } catch (e) {}
}(),
function() {
    var e = {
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
                        a = i[0],
                        u = i[1],
                        c = new o((a + u) * 3 / 4 - u),
                        l = 0,
                        f = u > 0 ? a - 4 : a;
                    for (n = 0; n < f; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], c[l++] = t >> 16 & 255, c[l++] = t >> 8 & 255, c[l++] = 255 & t;
                    return 2 === u && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, c[l++] = 255 & t), 1 === u && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, c[l++] = t >> 8 & 255, c[l++] = 255 & t), c
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, o = r % 3, i = [], a = 0, u = r - o; a < u; a += 16383) i.push(function(e, t, r) {
                        for (var o, i = [], a = t; a < r; a += 3) o = (e[a] << 16 & 0xff0000) + (e[a + 1] << 8 & 65280) + (255 & e[a + 2]), i.push(n[o >> 18 & 63] + n[o >> 12 & 63] + n[o >> 6 & 63] + n[63 & o]);
                        return i.join("")
                    }(e, a, a + 16383 > u ? u : a + 16383));
                    return 1 === o ? i.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === o && i.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), i.join("")
                };
                for (var n = [], r = [], o = "u" > typeof Uint8Array ? Uint8Array : Array, i = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", a = 0, u = i.length; a < u; ++a) n[a] = i[a], r[i.charCodeAt(a)] = a;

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
                    o = n(844),
                    i = n(742),
                    a = n(619),
                    u = "function" == typeof Symbol && "function" == typeof Symbol.for ? Symbol.for("nodejs.util.inspect.custom") : null;

                function s(e) {
                    if (e > 0x7fffffff) throw RangeError('The value "' + e + '" is invalid for option "size"');
                    var t = new Uint8Array(e);
                    return Object.setPrototypeOf(t, c.prototype), t
                }

                function c(e, t, n) {
                    if ("number" == typeof e) {
                        if ("string" == typeof t) throw TypeError('The "string" argument must be of type string. Received type number');
                        return d(e)
                    }
                    return l(e, t, n)
                }

                function l(e, t, n) {
                    if ("string" == typeof e) {
                        var r = e,
                            i = t;
                        if (("string" != typeof i || "" === i) && (i = "utf8"), !c.isEncoding(i)) throw TypeError("Unknown encoding: " + i);
                        var a = 0 | m(r, i),
                            u = s(a),
                            l = u.write(r, i);
                        return l !== a && (u = u.slice(0, l)), u
                    }
                    if (ArrayBuffer.isView(e)) {
                        var f = e;
                        if (R(f, Uint8Array)) {
                            var d = new Uint8Array(f);
                            return h(d.buffer, d.byteOffset, d.byteLength)
                        }
                        return p(f)
                    }
                    if (null == e) throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : o._(e)));
                    if (R(e, ArrayBuffer) || e && R(e.buffer, ArrayBuffer) || "u" > typeof SharedArrayBuffer && (R(e, SharedArrayBuffer) || e && R(e.buffer, SharedArrayBuffer))) return h(e, t, n);
                    if ("number" == typeof e) throw TypeError('The "value" argument must not be of type number. Received type number');
                    var y = e.valueOf && e.valueOf();
                    if (null != y && y !== e) return c.from(y, t, n);
                    var g = function(e) {
                        if (c.isBuffer(e)) {
                            var t = 0 | v(e.length),
                                n = s(t);
                            return 0 === n.length || e.copy(n, 0, 0, t), n
                        }
                        return void 0 !== e.length ? "number" != typeof e.length || function(e) {
                            return e != e
                        }(e.length) ? s(0) : p(e) : "Buffer" === e.type && Array.isArray(e.data) ? p(e.data) : void 0
                    }(e);
                    if (g) return g;
                    if ("u" > typeof Symbol && null != Symbol.toPrimitive && "function" == typeof e[Symbol.toPrimitive]) return c.from(e[Symbol.toPrimitive]("string"), t, n);
                    throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : o._(e)))
                }

                function f(e) {
                    if ("number" != typeof e) throw TypeError('"size" argument must be of type number');
                    if (e < 0) throw RangeError('The value "' + e + '" is invalid for option "size"')
                }

                function d(e) {
                    return f(e), s(e < 0 ? 0 : 0 | v(e))
                }

                function p(e) {
                    for (var t = e.length < 0 ? 0 : 0 | v(e.length), n = s(t), r = 0; r < t; r += 1) n[r] = 255 & e[r];
                    return n
                }

                function h(e, t, n) {
                    var r;
                    if (t < 0 || e.byteLength < t) throw RangeError('"offset" is outside of buffer bounds');
                    if (e.byteLength < t + (n || 0)) throw RangeError('"length" is outside of buffer bounds');
                    return Object.setPrototypeOf(r = void 0 === t && void 0 === n ? new Uint8Array(e) : void 0 === n ? new Uint8Array(e, t) : new Uint8Array(e, t, n), c.prototype), r
                }

                function v(e) {
                    if (e >= 0x7fffffff) throw RangeError("Attempt to allocate Buffer larger than maximum size: 0x7fffffff bytes");
                    return 0 | e
                }

                function m(e, t) {
                    if (c.isBuffer(e)) return e.length;
                    if (ArrayBuffer.isView(e) || R(e, ArrayBuffer)) return e.byteLength;
                    if ("string" != typeof e) throw TypeError('The "string" argument must be one of type string, Buffer, or ArrayBuffer. Received type ' + (void 0 === e ? "undefined" : o._(e)));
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
                            return T(e).length;
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return 2 * n;
                        case "hex":
                            return n >>> 1;
                        case "base64":
                            return I(e).length;
                        default:
                            if (i) return r ? -1 : T(e).length;
                            t = ("" + t).toLowerCase(), i = !0
                    }
                }

                function y(e, t, n) {
                    var r, o, a, u = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var o = "", i = t; i < n; ++i) o += L[e[i]];
                                return o
                            }(this, t, n);
                        case "utf8":
                        case "utf-8":
                            return S(this, t, n);
                        case "ascii":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var o = t; o < n; ++o) r += String.fromCharCode(127 & e[o]);
                                return r
                            }(this, t, n);
                        case "latin1":
                        case "binary":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var o = t; o < n; ++o) r += String.fromCharCode(e[o]);
                                return r
                            }(this, t, n);
                        case "base64":
                            return r = this, o = t, a = n, 0 === o && a === r.length ? i.fromByteArray(r) : i.fromByteArray(r.slice(o, a));
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return function(e, t, n) {
                                for (var r = e.slice(t, n), o = "", i = 0; i < r.length - 1; i += 2) o += String.fromCharCode(r[i] + 256 * r[i + 1]);
                                return o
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

                function b(e, t, n, r, o) {
                    var i;
                    if (0 === e.length) return -1;
                    if ("string" == typeof n ? (r = n, n = 0) : n > 0x7fffffff ? n = 0x7fffffff : n < -0x80000000 && (n = -0x80000000), (i = n *= 1) != i && (n = o ? 0 : e.length - 1), n < 0 && (n = e.length + n), n >= e.length)
                        if (o) return -1;
                        else n = e.length - 1;
                    else if (n < 0)
                        if (!o) return -1;
                        else n = 0;
                    if ("string" == typeof t && (t = c.from(t, r)), c.isBuffer(t)) return 0 === t.length ? -1 : w(e, t, n, r, o);
                    if ("number" == typeof t) {
                        if (t &= 255, "function" == typeof Uint8Array.prototype.indexOf)
                            if (o) return Uint8Array.prototype.indexOf.call(e, t, n);
                            else return Uint8Array.prototype.lastIndexOf.call(e, t, n);
                        return w(e, [t], n, r, o)
                    }
                    throw TypeError("val must be string, number or Buffer")
                }

                function w(e, t, n, r, o) {
                    var i, a = 1,
                        u = e.length,
                        s = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        a = 2, u /= 2, s /= 2, n /= 2
                    }

                    function c(e, t) {
                        return 1 === a ? e[t] : e.readUInt16BE(t * a)
                    }
                    if (o) {
                        var l = -1;
                        for (i = n; i < u; i++)
                            if (c(e, i) === c(t, -1 === l ? 0 : i - l)) {
                                if (-1 === l && (l = i), i - l + 1 === s) return l * a
                            } else - 1 !== l && (i -= i - l), l = -1
                    } else
                        for (n + s > u && (n = u - s), i = n; i >= 0; i--) {
                            for (var f = !0, d = 0; d < s; d++)
                                if (c(e, i + d) !== c(t, d)) {
                                    f = !1;
                                    break
                                } if (f) return i
                        }
                    return -1
                }

                function S(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], o = t; o < n;) {
                        var i, a, u, s, c = e[o],
                            l = null,
                            f = c > 239 ? 4 : c > 223 ? 3 : c > 191 ? 2 : 1;
                        if (o + f <= n) switch (f) {
                            case 1:
                                c < 128 && (l = c);
                                break;
                            case 2:
                                (192 & (i = e[o + 1])) == 128 && (s = (31 & c) << 6 | 63 & i) > 127 && (l = s);
                                break;
                            case 3:
                                i = e[o + 1], a = e[o + 2], (192 & i) == 128 && (192 & a) == 128 && (s = (15 & c) << 12 | (63 & i) << 6 | 63 & a) > 2047 && (s < 55296 || s > 57343) && (l = s);
                                break;
                            case 4:
                                i = e[o + 1], a = e[o + 2], u = e[o + 3], (192 & i) == 128 && (192 & a) == 128 && (192 & u) == 128 && (s = (15 & c) << 18 | (63 & i) << 12 | (63 & a) << 6 | 63 & u) > 65535 && s < 1114112 && (l = s)
                        }
                        null === l ? (l = 65533, f = 1) : l > 65535 && (l -= 65536, r.push(l >>> 10 & 1023 | 55296), l = 56320 | 1023 & l), r.push(l), o += f
                    }
                    var d = r,
                        p = d.length;
                    if (p <= 4096) return String.fromCharCode.apply(String, d);
                    for (var h = "", v = 0; v < p;) h += String.fromCharCode.apply(String, d.slice(v, v += 4096));
                    return h
                }

                function E(e, t, n) {
                    if (e % 1 != 0 || e < 0) throw RangeError("offset is not uint");
                    if (e + t > n) throw RangeError("Trying to access beyond buffer length")
                }

                function O(e, t, n, r, o, i) {
                    if (!c.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > o || t < i) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function _(e, t, n, r, o, i) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function N(e, t, n, r, o) {
                    return t *= 1, n >>>= 0, o || _(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), a.write(e, t, n, r, 23, 4), n + 4
                }

                function A(e, t, n, r, o) {
                    return t *= 1, n >>>= 0, o || _(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), a.write(e, t, n, r, 52, 8), n + 8
                }
                t.Buffer = c, t.SlowBuffer = function(e) {
                    return +e != e && (e = 0), c.alloc(+e)
                }, t.INSPECT_MAX_BYTES = 50, t.kMaxLength = 0x7fffffff, c.TYPED_ARRAY_SUPPORT = function() {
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
                }(), !c.TYPED_ARRAY_SUPPORT && "u" > typeof console && "function" == typeof console.error && console.error("This browser lacks typed array (Uint8Array) support which is required by `buffer` v5.x. Use `buffer` v4.x if you require old browser support."), Object.defineProperty(c.prototype, "parent", {
                    enumerable: !0,
                    get: function() {
                        if (c.isBuffer(this)) return this.buffer
                    }
                }), Object.defineProperty(c.prototype, "offset", {
                    enumerable: !0,
                    get: function() {
                        if (c.isBuffer(this)) return this.byteOffset
                    }
                }), c.poolSize = 8192, c.from = function(e, t, n) {
                    return l(e, t, n)
                }, Object.setPrototypeOf(c.prototype, Uint8Array.prototype), Object.setPrototypeOf(c, Uint8Array), c.alloc = function(e, t, n) {
                    return (f(e), e <= 0) ? s(e) : void 0 !== t ? "string" == typeof n ? s(e).fill(t, n) : s(e).fill(t) : s(e)
                }, c.allocUnsafe = function(e) {
                    return d(e)
                }, c.allocUnsafeSlow = function(e) {
                    return d(e)
                }, c.isBuffer = function(e) {
                    return null != e && !0 === e._isBuffer && e !== c.prototype
                }, c.compare = function(e, t) {
                    if (R(e, Uint8Array) && (e = c.from(e, e.offset, e.byteLength)), R(t, Uint8Array) && (t = c.from(t, t.offset, t.byteLength)), !c.isBuffer(e) || !c.isBuffer(t)) throw TypeError('The "buf1", "buf2" arguments must be one of type Buffer or Uint8Array');
                    if (e === t) return 0;
                    for (var n = e.length, r = t.length, o = 0, i = Math.min(n, r); o < i; ++o)
                        if (e[o] !== t[o]) {
                            n = e[o], r = t[o];
                            break
                        } return n < r ? -1 : +(r < n)
                }, c.isEncoding = function(e) {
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
                }, c.concat = function(e, t) {
                    if (!Array.isArray(e)) throw TypeError('"list" argument must be an Array of Buffers');
                    if (0 === e.length) return c.alloc(0);
                    if (void 0 === t)
                        for (n = 0, t = 0; n < e.length; ++n) t += e[n].length;
                    var n, r = c.allocUnsafe(t),
                        o = 0;
                    for (n = 0; n < e.length; ++n) {
                        var i = e[n];
                        if (R(i, Uint8Array)) o + i.length > r.length ? c.from(i).copy(r, o) : Uint8Array.prototype.set.call(r, i, o);
                        else if (c.isBuffer(i)) i.copy(r, o);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        o += i.length
                    }
                    return r
                }, c.byteLength = m, c.prototype._isBuffer = !0, c.prototype.swap16 = function() {
                    var e = this.length;
                    if (e % 2 != 0) throw RangeError("Buffer size must be a multiple of 16-bits");
                    for (var t = 0; t < e; t += 2) g(this, t, t + 1);
                    return this
                }, c.prototype.swap32 = function() {
                    var e = this.length;
                    if (e % 4 != 0) throw RangeError("Buffer size must be a multiple of 32-bits");
                    for (var t = 0; t < e; t += 4) g(this, t, t + 3), g(this, t + 1, t + 2);
                    return this
                }, c.prototype.swap64 = function() {
                    var e = this.length;
                    if (e % 8 != 0) throw RangeError("Buffer size must be a multiple of 64-bits");
                    for (var t = 0; t < e; t += 8) g(this, t, t + 7), g(this, t + 1, t + 6), g(this, t + 2, t + 5), g(this, t + 3, t + 4);
                    return this
                }, c.prototype.toString = function() {
                    var e = this.length;
                    return 0 === e ? "" : 0 == arguments.length ? S(this, 0, e) : y.apply(this, arguments)
                }, c.prototype.toLocaleString = c.prototype.toString, c.prototype.equals = function(e) {
                    if (!c.isBuffer(e)) throw TypeError("Argument must be a Buffer");
                    return this === e || 0 === c.compare(this, e)
                }, c.prototype.inspect = function() {
                    var e = "",
                        n = t.INSPECT_MAX_BYTES;
                    return e = this.toString("hex", 0, n).replace(/(.{2})/g, "$1 ").trim(), this.length > n && (e += " ... "), "<Buffer " + e + ">"
                }, u && (c.prototype[u] = c.prototype.inspect), c.prototype.compare = function(e, t, n, r, i) {
                    if (R(e, Uint8Array) && (e = c.from(e, e.offset, e.byteLength)), !c.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : o._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === i && (i = this.length), t < 0 || n > e.length || r < 0 || i > this.length) throw RangeError("out of range index");
                    if (r >= i && t >= n) return 0;
                    if (r >= i) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, i >>>= 0, this === e) return 0;
                    for (var a = i - r, u = n - t, s = Math.min(a, u), l = this.slice(r, i), f = e.slice(t, n), d = 0; d < s; ++d)
                        if (l[d] !== f[d]) {
                            a = l[d], u = f[d];
                            break
                        } return a < u ? -1 : +(u < a)
                }, c.prototype.includes = function(e, t, n) {
                    return -1 !== this.indexOf(e, t, n)
                }, c.prototype.indexOf = function(e, t, n) {
                    return b(this, e, t, n, !0)
                }, c.prototype.lastIndexOf = function(e, t, n) {
                    return b(this, e, t, n, !1)
                }, c.prototype.write = function(e, t, n, r) {
                    if (void 0 === t) r = "utf8", n = this.length, t = 0;
                    else if (void 0 === n && "string" == typeof t) r = t, n = this.length, t = 0;
                    else if (isFinite(t)) t >>>= 0, isFinite(n) ? (n >>>= 0, void 0 === r && (r = "utf8")) : (r = n, n = void 0);
                    else throw Error("Buffer.write(string, encoding, offset[, length]) is no longer supported");
                    var o, i, a, u, s, c, l, f, d = this.length - t;
                    if ((void 0 === n || n > d) && (n = d), e.length > 0 && (n < 0 || t < 0) || t > this.length) throw RangeError("Attempt to write outside buffer bounds");
                    r || (r = "utf8");
                    for (var p = !1;;) switch (r) {
                        case "hex":
                            return function(e, t, n, r) {
                                n = Number(n) || 0;
                                var o = e.length - n;
                                r ? (r = Number(r)) > o && (r = o) : r = o;
                                var i = t.length;
                                r > i / 2 && (r = i / 2);
                                for (var a = 0; a < r; ++a) {
                                    var u, s = parseInt(t.substr(2 * a, 2), 16);
                                    if ((u = s) != u) break;
                                    e[n + a] = s
                                }
                                return a
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return o = t, i = n, C(T(e, this.length - o), this, o, i);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return a = t, u = n, C(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, a, u);
                        case "base64":
                            return s = t, c = n, C(I(e), this, s, c);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return l = t, f = n, C(function(e, t) {
                                for (var n, r, o = [], i = 0; i < e.length && !((t -= 2) < 0); ++i) r = (n = e.charCodeAt(i)) >> 8, o.push(n % 256), o.push(r);
                                return o
                            }(e, this.length - l), this, l, f);
                        default:
                            if (p) throw TypeError("Unknown encoding: " + r);
                            r = ("" + r).toLowerCase(), p = !0
                    }
                }, c.prototype.toJSON = function() {
                    return {
                        type: "Buffer",
                        data: Array.prototype.slice.call(this._arr || this, 0)
                    }
                }, c.prototype.slice = function(e, t) {
                    var n = this.length;
                    e = ~~e, t = void 0 === t ? n : ~~t, e < 0 ? (e += n) < 0 && (e = 0) : e > n && (e = n), t < 0 ? (t += n) < 0 && (t = 0) : t > n && (t = n), t < e && (t = e);
                    var r = this.subarray(e, t);
                    return Object.setPrototypeOf(r, c.prototype), r
                }, c.prototype.readUintLE = c.prototype.readUIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = this[e], o = 1, i = 0; ++i < t && (o *= 256);) r += this[e + i] * o;
                    return r
                }, c.prototype.readUintBE = c.prototype.readUIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = this[e + --t], o = 1; t > 0 && (o *= 256);) r += this[e + --t] * o;
                    return r
                }, c.prototype.readUint8 = c.prototype.readUInt8 = function(e, t) {
                    return e >>>= 0, t || E(e, 1, this.length), this[e]
                }, c.prototype.readUint16LE = c.prototype.readUInt16LE = function(e, t) {
                    return e >>>= 0, t || E(e, 2, this.length), this[e] | this[e + 1] << 8
                }, c.prototype.readUint16BE = c.prototype.readUInt16BE = function(e, t) {
                    return e >>>= 0, t || E(e, 2, this.length), this[e] << 8 | this[e + 1]
                }, c.prototype.readUint32LE = c.prototype.readUInt32LE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), (this[e] | this[e + 1] << 8 | this[e + 2] << 16) + 0x1000000 * this[e + 3]
                }, c.prototype.readUint32BE = c.prototype.readUInt32BE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), 0x1000000 * this[e] + (this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3])
                }, c.prototype.readIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = this[e], o = 1, i = 0; ++i < t && (o *= 256);) r += this[e + i] * o;
                    return r >= (o *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, c.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = t, o = 1, i = this[e + --r]; r > 0 && (o *= 256);) i += this[e + --r] * o;
                    return i >= (o *= 128) && (i -= Math.pow(2, 8 * t)), i
                }, c.prototype.readInt8 = function(e, t) {
                    return (e >>>= 0, t || E(e, 1, this.length), 128 & this[e]) ? -((255 - this[e] + 1) * 1) : this[e]
                }, c.prototype.readInt16LE = function(e, t) {
                    e >>>= 0, t || E(e, 2, this.length);
                    var n = this[e] | this[e + 1] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, c.prototype.readInt16BE = function(e, t) {
                    e >>>= 0, t || E(e, 2, this.length);
                    var n = this[e + 1] | this[e] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, c.prototype.readInt32LE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), this[e] | this[e + 1] << 8 | this[e + 2] << 16 | this[e + 3] << 24
                }, c.prototype.readInt32BE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), this[e] << 24 | this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3]
                }, c.prototype.readFloatLE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), a.read(this, e, !0, 23, 4)
                }, c.prototype.readFloatBE = function(e, t) {
                    return e >>>= 0, t || E(e, 4, this.length), a.read(this, e, !1, 23, 4)
                }, c.prototype.readDoubleLE = function(e, t) {
                    return e >>>= 0, t || E(e, 8, this.length), a.read(this, e, !0, 52, 8)
                }, c.prototype.readDoubleBE = function(e, t) {
                    return e >>>= 0, t || E(e, 8, this.length), a.read(this, e, !1, 52, 8)
                }, c.prototype.writeUintLE = c.prototype.writeUIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var o = Math.pow(2, 8 * n) - 1;
                        O(this, e, t, n, o, 0)
                    }
                    var i = 1,
                        a = 0;
                    for (this[t] = 255 & e; ++a < n && (i *= 256);) this[t + a] = e / i & 255;
                    return t + n
                }, c.prototype.writeUintBE = c.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var o = Math.pow(2, 8 * n) - 1;
                        O(this, e, t, n, o, 0)
                    }
                    var i = n - 1,
                        a = 1;
                    for (this[t + i] = 255 & e; --i >= 0 && (a *= 256);) this[t + i] = e / a & 255;
                    return t + n
                }, c.prototype.writeUint8 = c.prototype.writeUInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 1, 255, 0), this[t] = 255 & e, t + 1
                }, c.prototype.writeUint16LE = c.prototype.writeUInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 2, 65535, 0), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, c.prototype.writeUint16BE = c.prototype.writeUInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 2, 65535, 0), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, c.prototype.writeUint32LE = c.prototype.writeUInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 4, 0xffffffff, 0), this[t + 3] = e >>> 24, this[t + 2] = e >>> 16, this[t + 1] = e >>> 8, this[t] = 255 & e, t + 4
                }, c.prototype.writeUint32BE = c.prototype.writeUInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 4, 0xffffffff, 0), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, c.prototype.writeIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var o = Math.pow(2, 8 * n - 1);
                        O(this, e, t, n, o - 1, -o)
                    }
                    var i = 0,
                        a = 1,
                        u = 0;
                    for (this[t] = 255 & e; ++i < n && (a *= 256);) e < 0 && 0 === u && 0 !== this[t + i - 1] && (u = 1), this[t + i] = (e / a | 0) - u & 255;
                    return t + n
                }, c.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var o = Math.pow(2, 8 * n - 1);
                        O(this, e, t, n, o - 1, -o)
                    }
                    var i = n - 1,
                        a = 1,
                        u = 0;
                    for (this[t + i] = 255 & e; --i >= 0 && (a *= 256);) e < 0 && 0 === u && 0 !== this[t + i + 1] && (u = 1), this[t + i] = (e / a | 0) - u & 255;
                    return t + n
                }, c.prototype.writeInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 1, 127, -128), e < 0 && (e = 255 + e + 1), this[t] = 255 & e, t + 1
                }, c.prototype.writeInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 2, 32767, -32768), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, c.prototype.writeInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 2, 32767, -32768), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, c.prototype.writeInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 4, 0x7fffffff, -0x80000000), this[t] = 255 & e, this[t + 1] = e >>> 8, this[t + 2] = e >>> 16, this[t + 3] = e >>> 24, t + 4
                }, c.prototype.writeInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || O(this, e, t, 4, 0x7fffffff, -0x80000000), e < 0 && (e = 0xffffffff + e + 1), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, c.prototype.writeFloatLE = function(e, t, n) {
                    return N(this, e, t, !0, n)
                }, c.prototype.writeFloatBE = function(e, t, n) {
                    return N(this, e, t, !1, n)
                }, c.prototype.writeDoubleLE = function(e, t, n) {
                    return A(this, e, t, !0, n)
                }, c.prototype.writeDoubleBE = function(e, t, n) {
                    return A(this, e, t, !1, n)
                }, c.prototype.copy = function(e, t, n, r) {
                    if (!c.isBuffer(e)) throw TypeError("argument should be a Buffer");
                    if (n || (n = 0), r || 0 === r || (r = this.length), t >= e.length && (t = e.length), t || (t = 0), r > 0 && r < n && (r = n), r === n || 0 === e.length || 0 === this.length) return 0;
                    if (t < 0) throw RangeError("targetStart out of bounds");
                    if (n < 0 || n >= this.length) throw RangeError("Index out of range");
                    if (r < 0) throw RangeError("sourceEnd out of bounds");
                    r > this.length && (r = this.length), e.length - t < r - n && (r = e.length - t + n);
                    var o = r - n;
                    return this === e && "function" == typeof Uint8Array.prototype.copyWithin ? this.copyWithin(t, n, r) : Uint8Array.prototype.set.call(e, this.subarray(n, r), t), o
                }, c.prototype.fill = function(e, t, n, r) {
                    if ("string" == typeof e) {
                        if ("string" == typeof t ? (r = t, t = 0, n = this.length) : "string" == typeof n && (r = n, n = this.length), void 0 !== r && "string" != typeof r) throw TypeError("encoding must be a string");
                        if ("string" == typeof r && !c.isEncoding(r)) throw TypeError("Unknown encoding: " + r);
                        if (1 === e.length) {
                            var o, i = e.charCodeAt(0);
                            ("utf8" === r && i < 128 || "latin1" === r) && (e = i)
                        }
                    } else "number" == typeof e ? e &= 255 : "boolean" == typeof e && (e = Number(e));
                    if (t < 0 || this.length < t || this.length < n) throw RangeError("Out of range index");
                    if (n <= t) return this;
                    if (t >>>= 0, n = void 0 === n ? this.length : n >>> 0, e || (e = 0), "number" == typeof e)
                        for (o = t; o < n; ++o) this[o] = e;
                    else {
                        var a = c.isBuffer(e) ? e : c.from(e, r),
                            u = a.length;
                        if (0 === u) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (o = 0; o < n - t; ++o) this[o + t] = a[o % u]
                    }
                    return this
                };
                var x = /[^+/0-9A-Za-z-_]/g;

                function T(e, t) {
                    t = t || 1 / 0;
                    for (var n, r = e.length, o = null, i = [], a = 0; a < r; ++a) {
                        if ((n = e.charCodeAt(a)) > 55295 && n < 57344) {
                            if (!o) {
                                if (n > 56319 || a + 1 === r) {
                                    (t -= 3) > -1 && i.push(239, 191, 189);
                                    continue
                                }
                                o = n;
                                continue
                            }
                            if (n < 56320) {
                                (t -= 3) > -1 && i.push(239, 191, 189), o = n;
                                continue
                            }
                            n = (o - 55296 << 10 | n - 56320) + 65536
                        } else o && (t -= 3) > -1 && i.push(239, 191, 189);
                        if (o = null, n < 128) {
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

                function I(e) {
                    return i.toByteArray(function(e) {
                        if ((e = (e = e.split("=")[0]).trim().replace(x, "")).length < 2) return "";
                        for (; e.length % 4 != 0;) e += "=";
                        return e
                    }(e))
                }

                function C(e, t, n, r) {
                    for (var o = 0; o < r && !(o + n >= t.length) && !(o >= e.length); ++o) t[o + n] = e[o];
                    return o
                }

                function R(e, t) {
                    return r._(e, t) || null != e && null != e.constructor && null != e.constructor.name && e.constructor.name === t.name
                }
                var L = function() {
                    for (var e = "0123456789abcdef", t = Array(256), n = 0; n < 16; ++n)
                        for (var r = 16 * n, o = 0; o < 16; ++o) t[r + o] = e[n] + e[o];
                    return t
                }()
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
                        for (var e = "", i = 0; i < arguments.length; i++) {
                            var a = arguments[i];
                            a && (e = o(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : r._(e)) !== "object") return "";
                                if (Array.isArray(e)) return n.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var i = "";
                                for (var a in e) t.call(e, a) && e[a] && (i = o(i, a));
                                return i
                            }(a)))
                        }
                        return e
                    }

                    function o(e, t) {
                        return t ? e ? e + " " + t : e + t : e
                    }
                    e.exports ? (n.default = n, e.exports = n) : "function" == typeof define && "object" === r._(define.amd) && define.amd ? define("classnames", [], function() {
                        return n
                    }) : window.classNames = n
                }()
            },
            619: function(e, t) {
                /*! ieee754. BSD-3-Clause License. Feross Aboukhadijeh <https://feross.org/opensource> */
                t.read = function(e, t, n, r, o) {
                    var i, a, u = 8 * o - r - 1,
                        s = (1 << u) - 1,
                        c = s >> 1,
                        l = -7,
                        f = n ? o - 1 : 0,
                        d = n ? -1 : 1,
                        p = e[t + f];
                    for (f += d, i = p & (1 << -l) - 1, p >>= -l, l += u; l > 0; i = 256 * i + e[t + f], f += d, l -= 8);
                    for (a = i & (1 << -l) - 1, i >>= -l, l += r; l > 0; a = 256 * a + e[t + f], f += d, l -= 8);
                    if (0 === i) i = 1 - c;
                    else {
                        if (i === s) return a ? NaN : 1 / 0 * (p ? -1 : 1);
                        a += Math.pow(2, r), i -= c
                    }
                    return (p ? -1 : 1) * a * Math.pow(2, i - r)
                }, t.write = function(e, t, n, r, o, i) {
                    var a, u, s, c = 8 * i - o - 1,
                        l = (1 << c) - 1,
                        f = l >> 1,
                        d = 5960464477539062e-23 * (23 === o),
                        p = r ? 0 : i - 1,
                        h = r ? 1 : -1,
                        v = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (u = +!!isNaN(t), a = l) : (a = Math.floor(Math.log(t) / Math.LN2), t * (s = Math.pow(2, -a)) < 1 && (a--, s *= 2), a + f >= 1 ? t += d / s : t += d * Math.pow(2, 1 - f), t * s >= 2 && (a++, s /= 2), a + f >= l ? (u = 0, a = l) : a + f >= 1 ? (u = (t * s - 1) * Math.pow(2, o), a += f) : (u = t * Math.pow(2, f - 1) * Math.pow(2, o), a = 0)); o >= 8; e[n + p] = 255 & u, p += h, u /= 256, o -= 8);
                    for (a = a << o | u, c += o; c > 0; e[n + p] = 255 & a, p += h, a /= 256, c -= 8);
                    e[n + p - h] |= 128 * v
                }
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, o, i = {
                        exports: {}
                    },
                    a = i.exports = {};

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

                function c(e) {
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
                var l = [],
                    f = !1,
                    d = -1;

                function p() {
                    f && o && (f = !1, o.length ? l = o.concat(l) : d = -1, l.length && h())
                }

                function h() {
                    if (!f) {
                        var e = c(p);
                        f = !0;
                        for (var t = l.length; t;) {
                            for (o = l, l = []; ++d < t;) o && o[d].run();
                            d = -1, t = l.length
                        }
                        o = null, f = !1,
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

                function v(e, t) {
                    this.fun = e, this.array = t
                }

                function m() {}

                function y() {}
                a.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    l.push(new v(e, t)), 1 !== l.length || f || c(h)
                }, v.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, a.title = "browser", a.browser = !0, a.env = {}, a.argv = [], a.version = "", a.versions = {}, a.on = m, a.addListener = m, a.once = m, a.off = m, a.removeListener = m, a.removeAllListeners = m, a.emit = m, a.prependListener = m, a.prependOnceListener = m, a.listeners = function(e) {
                    return []
                }, a.binding = function(e) {
                    throw Error("process.binding is not supported")
                }, a.cwd = function() {
                    return "/"
                }, a.chdir = function(e) {
                    throw Error("process.chdir is not supported")
                }, a.umask = function() {
                    return 0
                };
                var g = i.exports.browser,
                    b = i.exports.binding,
                    w = {},
                    S = "browser",
                    E = "browser",
                    O = "browser",
                    _ = [],
                    N = {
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
                        features: w,
                        kill: y,
                        dlopen: y,
                        uptime: y,
                        memoryUsage: y,
                        uvCounters: y,
                        platform: S,
                        arch: E,
                        execPath: O,
                        execArgv: _
                    };
                t.addListener = i.exports.addListener, t.arch = E, t.argv = i.exports.argv, t.binding = b, t.browser = g, t.chdir = i.exports.chdir, t.cwd = i.exports.cwd, t.default = N, t.dlopen = y, t.emit = i.exports.emit, t.emitWarning = y, t.env = i.exports.env, t.execArgv = _, t.execPath = O, t.exit = y, t.features = w, t.kill = y, t.listeners = i.exports.listeners, t.memoryUsage = y, t.nextTick = i.exports.nextTick, t.off = i.exports.off, t.on = i.exports.on, t.once = i.exports.once, t.pid = 1, t.platform = S, t.prependListener = i.exports.prependListener, t.prependOnceListener = i.exports.prependOnceListener, t.removeAllListeners = i.exports.removeAllListeners, t.removeListener = i.exports.removeListener, t.title = i.exports.title, t.umask = i.exports.umask, t.uptime = y, t.uvCounters = y, t.version = i.exports.version, t.versions = i.exports.versions, e.exports = N
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    o = n(844),
                    i = void 0 !== r,
                    a = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    u = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function s(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : o._(t)) === "object" && (n = t, t = void 0), i && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var s = JSON.parse(e, t);
                    if (null === s || (void 0 === s ? "undefined" : o._(s)) !== "object") return s;
                    var l = n && n.protoAction || "error",
                        f = n && n.constructorAction || "error";
                    if ("ignore" === l && "ignore" === f) return s;
                    if ("ignore" !== l && "ignore" !== f) {
                        if (!1 === a.test(e) && !1 === u.test(e)) return s
                    } else if ("ignore" !== l && "ignore" === f) {
                        if (!1 === a.test(e)) return s
                    } else if (!1 === u.test(e)) return s;
                    return c(s, {
                        protoAction: l,
                        constructorAction: f,
                        safe: n && n.safe
                    })
                }

                function c(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, i = t.constructorAction, a = void 0 === i ? "error" : i, u = t.safe, s = [e]; s.length;) {
                        var c = s;
                        s = [];
                        var l = !0,
                            f = !1,
                            d = void 0;
                        try {
                            for (var p, h = c[Symbol.iterator](); !(l = (p = h.next()).done); l = !0) {
                                var v = p.value;
                                if ("ignore" !== r && Object.prototype.hasOwnProperty.call(v, "__proto__")) {
                                    if (!0 === u) return null;
                                    if ("error" === r) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.__proto__
                                }
                                if ("ignore" !== a && Object.prototype.hasOwnProperty.call(v, "constructor") && null !== v.constructor && "object" === o._(v.constructor) && Object.prototype.hasOwnProperty.call(v.constructor, "prototype")) {
                                    if (!0 === u) return null;
                                    if ("error" === a) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.constructor
                                }
                                for (var m in v) {
                                    var y = v[m];
                                    y && (void 0 === y ? "undefined" : o._(y)) === "object" && s.push(y)
                                }
                            }
                        } catch (e) {
                            f = !0, d = e
                        } finally {
                            try {
                                l || null == h.return || h.return()
                            } finally {
                                if (f) throw d
                            }
                        }
                    }
                    return e
                }

                function l(e, t, n) {
                    var r = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return s(e, t, n)
                    } finally {
                        Error.stackTraceLimit = r
                    }
                }
                e.exports = l, e.exports.default = l, e.exports.parse = l, e.exports.safeParse = function(e, t) {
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
                }, e.exports.scan = c
            }
        },
        t = {};

    function n(r) {
        var o = t[r];
        if (void 0 !== o) return o.exports;
        var i = t[r] = {
            exports: {}
        };
        return e[r](i, i.exports, n), i.exports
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
            var e, t, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L, D, P, U, k, M, j, W, z, V, F, B, K, H, Y, G, q, X, Q, Z, $, J, ee, et, en, er = {};
            n.r(er), n.d(er, {
                getMetadata: function() {
                    return tg
                }
            });
            var eo = {};
            n.r(eo), n.d(eo, {
                getEmailConfiguration: function() {
                    return tN
                },
                updateForCurrentUser: function() {
                    return tO
                },
                updateForCurrentUserWithVerification: function() {
                    return t_
                }
            });
            var ei = {};
            n.r(ei), n.d(ei, {
                parseBlockResponse: function() {
                    return tC
                },
                submitCaptcha: function() {
                    return tI
                }
            });
            var ea = {};
            n.r(ea), n.d(ea, {
                getDetailsForUniverseIds: function() {
                    return tP
                }
            });
            var eu = {};
            n.r(eu), n.d(eu, {
                getMySettingsInfo: function() {
                    return tM
                }
            });
            var es = {};
            n.r(es), n.d(es, {
                getMetadata: function() {
                    return tQ
                },
                resendCode: function() {
                    return tq
                },
                sendCodeForUser: function() {
                    return tG
                },
                validateCode: function() {
                    return tX
                }
            });
            var ec = {};
            n.r(ec), n.d(ec, {
                changeForCurrentUser: function() {
                    return t3
                },
                resetSendPrompted: function() {
                    return t5
                },
                validate: function() {
                    return t6
                }
            });
            var el = {};
            n.r(el), n.d(el, {
                getPhoneConfiguration: function() {
                    return nc
                },
                getPhonePrefixList: function() {
                    return nf
                },
                prioritizeDefaultPrefix: function() {
                    return nl
                },
                resendCode: function() {
                    return nh
                },
                updatePhone: function() {
                    return nd
                },
                verifyCode: function() {
                    return np
                }
            });
            var ef = {};
            n.r(ef), n.d(ef, {
                disconnectPlaystation: function() {
                    return nS
                },
                getPlaystationConnection: function() {
                    return nw
                }
            });
            var ed = {};
            n.r(ed), n.d(ed, {
                getAllForCurrentUser: function() {
                    return nC
                },
                updateForCurrentUser: function() {
                    return nR
                }
            });
            var ep = {};
            n.r(ep), n.d(ep, {
                verifyPuzzle: function() {
                    return nU
                }
            });
            var eh = {};
            n.r(eh), n.d(eh, {
                getPuzzle: function() {
                    return nV
                },
                verifyPuzzle: function() {
                    return nF
                }
            });
            var ev = {};
            n.r(ev), n.d(ev, {
                verifyPuzzle: function() {
                    return nY
                }
            });
            var em = {};
            n.r(em), n.d(em, {
                answerQuestion: function() {
                    return nJ
                },
                getQuestion: function() {
                    return n$
                }
            });
            var ey = {};
            n.r(ey), n.d(ey, {
                getSessions: function() {
                    return re
                },
                logoutFromAllSessionsAndReauthenticate: function() {
                    return rn
                },
                logoutSession: function() {
                    return rt
                }
            });
            var eg = {};
            n.r(eg), n.d(eg, {
                getIconsForUniverseIds: function() {
                    return ra
                }
            });
            var eb = {};
            n.r(eb), n.d(eb, {
                getMetadata: function() {
                    return rl
                }
            });
            var ew = {};
            n.r(ew), n.d(ew, {
                clearRecoveryCodes: function() {
                    return cJ
                },
                deleteSecurityKey: function() {
                    return c9
                },
                disableAuthenticator: function() {
                    return cQ
                },
                disableEmailTwoStepVerification: function() {
                    return cY
                },
                disableSmsTwoStepVerification: function() {
                    return c3
                },
                enableAuthenticator: function() {
                    return cG
                },
                enableEmailTwoStepVerification: function() {
                    return cB
                },
                enableSecurityKey: function() {
                    return c5
                },
                enableSmsTwoStepVerification: function() {
                    return c1
                },
                enableVerifyAuthenticator: function() {
                    return cq
                },
                enableVerifySecurityKey: function() {
                    return c6
                },
                generateRecoveryCodes: function() {
                    return c0
                },
                generateResaleFrictionChallenge: function() {
                    return lc
                },
                generateSpendFrictionChallenge: function() {
                    return lu
                },
                generateTradeFrictionChallenge: function() {
                    return ls
                },
                getMetadata: function() {
                    return cV
                },
                getPasskeyOptions: function() {
                    return ln
                },
                getRecoveryCodesStatus: function() {
                    return c$
                },
                getResaleFrictionStatus: function() {
                    return la
                },
                getSecurityKeyOptions: function() {
                    return c8
                },
                getSpendFrictionStatus: function() {
                    return lo
                },
                getTradeFrictionStatus: function() {
                    return li
                },
                getUserConfiguration: function() {
                    return cF
                },
                listSecurityKey: function() {
                    return lt
                },
                redeemResaleFrictionChallenge: function() {
                    return ld
                },
                redeemSpendFrictionChallenge: function() {
                    return ll
                },
                redeemTradeFrictionChallenge: function() {
                    return lf
                },
                renameSecurityKey: function() {
                    return le
                },
                retractCrossDevice: function() {
                    return lv
                },
                retryCrossDevice: function() {
                    return lp
                },
                sendEmailCode: function() {
                    return cK
                },
                sendSmsCode: function() {
                    return c2
                },
                verifyAuthenticatorCode: function() {
                    return cX
                },
                verifyCrossDevice: function() {
                    return lh
                },
                verifyEmailCode: function() {
                    return cH
                },
                verifyPasskeyCredential: function() {
                    return lr
                },
                verifyPasswordCode: function() {
                    return lm
                },
                verifyRecoveryCode: function() {
                    return cZ
                },
                verifySecurityKeyCredential: function() {
                    return c7
                },
                verifySmsCode: function() {
                    return c4
                }
            });
            var eS = {};
            n.r(eS), n.d(eS, {
                getSettingsUiPolicy: function() {
                    return lb
                }
            });
            var eE = {};
            n.r(eE), n.d(eE, {
                disconnectXbox: function() {
                    return lN
                },
                getXboxConnection: function() {
                    return l_
                }
            });
            var eO = {};
            n.r(eO), n.d(eO, {
                recordMetric: function() {
                    return lI
                }
            });
            var e_ = {};
            n.r(e_), n.d(e_, {
                getPatToken: function() {
                    return lD
                }
            });
            var eN = {};
            n.r(eN), n.d(eN, {
                continueChallenge: function() {
                    return lM
                }
            });
            var eA = {};
            n.r(eA), n.d(eA, {
                PasswordDeletionSource: function() {
                    return l4
                },
                deletePasskeyBatch: function() {
                    return l7
                },
                finishARPreAuthPasskeyRegistration: function() {
                    return l8
                },
                finishPasskeyRegistration: function() {
                    return l6
                },
                invalidateTicketsForEppEnrollment: function() {
                    return fn
                },
                listAllCredentials: function() {
                    return fe
                },
                renamePasskey: function() {
                    return l9
                },
                resetPassword: function() {
                    return ft
                },
                startPasskeyRegistration: function() {
                    return l3
                },
                startPreAuthPasskeyRegistration: function() {
                    return l5
                }
            });
            var ex = {};
            n.r(ex), n.d(ex, {
                getNativeResponse: function() {
                    return fs
                },
                getNavigatorCredentials: function() {
                    return fc
                }
            });
            var eT = {};
            n.r(eT), n.d(eT, {
                approveRecoveryIntent: function() {
                    return fk
                },
                continueRecovery: function() {
                    return fz
                },
                denyRecoveryIntent: function() {
                    return fM
                },
                disableTwoStepMethod: function() {
                    return fK
                },
                getCredentialsToInvalidate: function() {
                    return fH
                },
                getCurrentTwoStepMethod: function() {
                    return fB
                },
                getRecoveryIntentStatus: function() {
                    return fP
                },
                getRecoveryIntents: function() {
                    return fU
                },
                invalidateCredentials: function() {
                    return fY
                },
                recoverySessionMetadata: function() {
                    return fV
                },
                requestRecovery: function() {
                    return fC
                },
                resendCode: function() {
                    return fL
                },
                sendCode: function() {
                    return fR
                },
                setEmail: function() {
                    return fF
                },
                verifyBackupCode: function() {
                    return fW
                },
                verifyCode: function() {
                    return fD
                },
                verifyRecoveryIntent: function() {
                    return fj
                }
            });
            var eI = {};
            n.r(eI), n.d(eI, {
                getAccountInfo: function() {
                    return fX
                }
            });
            var eC = {};
            n.r(eC), n.d(eC, {
                changeEppStatus: function() {
                    return fJ
                },
                userSettings: function() {
                    return f$
                }
            });
            var eR = {};
            n.r(eR), n.d(eR, {
                getUserById: function() {
                    return f3
                },
                getUserByUsername: function() {
                    return f5
                },
                getUsersByIds: function() {
                    return f6
                }
            });
            var eL = window.ReactJSX,
                eD = window.React,
                eP = n.n(eD),
                eU = window.ReactDOM,
                ek = n.n(eU),
                eM = window.Roblox,
                ej = n.n(eM),
                eW = n(784);

            function ez(e, t) {
                if (!(0, eW._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function eV(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }
            var eF = window.Roblox["core-scripts"].http.http;

            function eB(e) {
                return (eB = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function eK() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (eK = function() {
                    return !!e
                })()
            }
            var eH = n(844);

            function eY(e, t, n) {
                t = eB(t);
                var r = eK() ? Reflect.construct(t, n || [], eB(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, eH._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function eG(e, t) {
                return (eG = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function eq(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && eG(e, t)
            }

            function eX(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        eV(e, t, n[t])
                    })
                }
                return e
            }

            function eQ(e) {
                if (Array.isArray(e)) return e
            }

            function eZ() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function e$(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function eJ(e, t) {
                if (e) {
                    if ("string" == typeof e) return e$(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return e$(e, t)
                }
            }

            function e0(e, t) {
                return eQ(e) || function(e, t) {
                    var n, r, o = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != o) {
                        var i = [],
                            a = !0,
                            u = !1;
                        try {
                            for (o = o.call(e); !(a = (n = o.next()).done) && (i.push(n.value), !t || i.length !== t); a = !0);
                        } catch (e) {
                            u = !0, r = e
                        } finally {
                            try {
                                a || null == o.return || o.return()
                            } finally {
                                if (u) throw r
                            }
                        }
                        return i
                    }
                }(e, t) || eJ(e, t) || eZ()
            }

            function e1(e, t, n) {
                return (e1 = eK() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var o = new(Function.bind.apply(e, r));
                    return n && eG(o, n.prototype), o
                }).apply(null, arguments)
            }

            function e2(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (e2 = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return e1(e, arguments, eB(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), eG(n, e)
                })(e)
            }
            var e4 = window.Roblox["core-lib"].http.index,
                e3 = window.Roblox["core-lib"].url.index,
                e5 = function(e) {
                    return "string" == typeof e || "number" == typeof e || "boolean" == typeof e ? String(e) : JSON.stringify(e)
                },
                e6 = function(e, t) {
                    var n = e3.Url.parse(new URL(e.url, window.location.origin).href).getOrThrow();
                    return t ? n.withSearchParams(Object.entries(t).flatMap(function(e) {
                        var t = e0(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : Array.isArray(r) ? r.map(function(e) {
                            return ["".concat(n, "[]"), e5(e)]
                        }) : [
                            [n, e5(r)]
                        ]
                    })) : n
                },
                e8 = function(e) {
                    return eX({
                        includeBodyOnError: !0
                    }, e.withCredentials ? {
                        credentials: "include"
                    } : {}, e.headers ? {
                        headers: e.headers
                    } : {})
                },
                e7 = function(e) {
                    function t(e, n, r) {
                        var o;
                        return ez(this, t), eV(o = eY(this, t, ["Request failed with status ".concat(e), r]), "status", void 0), eV(o, "data", void 0), o.status = e, o.data = n, o
                    }
                    return eq(t, e), t
                }(e2(Error)),
                e9 = function(e) {
                    if ((0, eW._)(e, e4.HttpError)) {
                        var t = e.response,
                            n = t.status,
                            r = t.body,
                            o = r;
                        if ("string" == typeof r) try {
                            o = JSON.parse(r)
                        } catch (e) {
                            o = r
                        }
                        return new e7(n, o, {
                            cause: e
                        })
                    }
                    return (0, eW._)(e, Error) ? e : Error(String(e), {
                        cause: e
                    })
                },
                te = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS ? {
                    get: function(e, t) {
                        return Promise.resolve().then(function() {
                            return e4.getUntyped(e6(e, t), e8(e)).getOrThrow()
                        }).catch(function(e) {
                            throw e9(e)
                        })
                    },
                    post: function(e, t) {
                        var n = null != t ? t : {};
                        return Promise.resolve().then(function() {
                            return e4.postUntyped(e6(e), n, e8(e)).getOrThrow()
                        }).catch(function(e) {
                            throw e9(e)
                        })
                    }
                } : {
                    get: function(e, t) {
                        return eF.get(e, t).then(function(e) {
                            return e.data
                        })
                    },
                    post: function(e, t) {
                        return eF.post(e, t).then(function(e) {
                            return e.data
                        })
                    }
                };

            function tt(e, t, n, r, o, i, a) {
                try {
                    var u = e[i](a),
                        s = u.value
                } catch (e) {
                    n(e);
                    return
                }
                u.done ? t(s) : Promise.resolve(s).then(r, o)
            }

            function tn(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, o) {
                        var i = e.apply(t, n);

                        function a(e) {
                            tt(i, r, o, a, u, "next", e)
                        }

                        function u(e) {
                            tt(i, r, o, a, u, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function tr(e, t) {
                var n, r, o, i = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
                        },
                        trys: [],
                        ops: []
                    },
                    a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype),
                    u = Object.defineProperty;
                return u(a, "next", {
                    value: s(0)
                }), u(a, "throw", {
                    value: s(1)
                }), u(a, "return", {
                    value: s(2)
                }), "function" == typeof Symbol && u(a, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), a;

                function s(u) {
                    return function(s) {
                        var c = [u, s];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, c[0] && (i = 0)), i;) try {
                            if (n = 1, r && (o = 2 & c[0] ? r.return : c[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, c[1])).done) return o;
                            switch (r = 0, o && (c = [2 & c[0], o.value]), c[0]) {
                                case 0:
                                case 1:
                                    o = c;
                                    break;
                                case 4:
                                    return i.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    i.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = i.ops.pop(), i.trys.pop();
                                    continue;
                                default:
                                    if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        i = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!o || c[1] > o[0] && c[1] < o[3])) {
                                        i.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && i.label < o[1]) {
                                        i.label = o[1], o = c;
                                        break
                                    }
                                    if (o && i.label < o[2]) {
                                        i.label = o[2], i.ops.push(c);
                                        break
                                    }
                                    o[2] && i.ops.pop(), i.trys.pop();
                                    continue
                            }
                            c = t.call(e, i)
                        } catch (e) {
                            c = [6, e], r = 0
                        } finally {
                            n = o = 0
                        }
                        if (5 & c[0]) throw c[1];
                        return {
                            value: c[0] ? c[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var to = function(e) {
                    return {
                        isError: !1,
                        value: e
                    }
                },
                ti = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : null;
                    return {
                        isError: !0,
                        error: e,
                        errorRaw: t,
                        errorStatusCode: n
                    }
                },
                ta = function(e, t) {
                    return e.isError ? e : to(t(e.value))
                },
                tu = function(e) {
                    var t = [];
                    if (!e || (void 0 === e ? "undefined" : (0, eH._)(e)) !== "object") return [];
                    var n = e.errors;
                    return (0, eW._)(n, Array) ? (n.forEach(function(e) {
                        if (e && (void 0 === e ? "undefined" : (0, eH._)(e)) === "object") {
                            var n = e.code;
                            "number" == typeof n && t.push(n)
                        }
                    }), t) : []
                },
                ts = function(e) {
                    return (void 0 === e ? "undefined" : (0, eH._)(e)) !== "object" ? null : tu(e.data)[0] || null
                },
                tc = function(e, t) {
                    return null == e ? null : Object.values(e).includes(t) ? t : null
                },
                tl = function(e) {
                    if ((void 0 === e ? "undefined" : (0, eH._)(e)) !== "object" || null === e) return null;
                    var t = e.status || null;
                    return "number" != typeof t ? null : t
                },
                tf = function(e, t, n) {
                    return tn(function() {
                        var r, o, i, a;
                        return tr(this, function(u) {
                            switch (u.label) {
                                case 0:
                                    return u.trys.push([0, 2, , 3]), [4, e];
                                case 1:
                                    if (r = u.sent(), void 0 !== n) return [2, to(n(r))];
                                    return [2, to(r)];
                                case 2:
                                    return i = ts(o = u.sent()), a = tl(o), [2, ti(tc(t, i), o, a)];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                td = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : ts,
                        r = arguments.length > 3 ? arguments[3] : void 0;
                    return tn(function() {
                        var o, i;
                        return tr(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return a.trys.push([0, 2, , 3]), [4, e];
                                case 1:
                                    if (o = a.sent(), void 0 !== r) return [2, to(r(o))];
                                    return [2, to(o)];
                                case 2:
                                    return [2, ti(tc(t, n(i = a.sent())), i, 0)];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                tp = window.Roblox["core-scripts"].environmentUrls,
                th = n.n(tp),
                tv = null != (o3 = th().apiGatewayCdnUrl) ? o3 : "URL_NOT_FOUND",
                tm = ((oT = {})[oT.UNKNOWN = 0] = "UNKNOWN", oT),
                ty = {
                    url: "".concat("".concat(tv, "/captcha"), "/v1/metadata"),
                    timeout: 6e4
                },
                tg = function() {
                    return tf(te.get(ty, {}), tm)
                },
                tb = null != (o5 = th().accountSettingsApi) ? o5 : "URL_NOT_FOUND",
                tw = ((oI = {})[oI.UNKNOWN = 0] = "UNKNOWN", oI[oI.FEATURE_DISABLED = 2] = "FEATURE_DISABLED", oI[oI.TOO_MANY_ACCOUNTS_ON_EMAIL = 3] = "TOO_MANY_ACCOUNTS_ON_EMAIL", oI[oI.UPDATED_EMAIL_IS_EXISTING_EMAIL = 4] = "UPDATED_EMAIL_IS_EXISTING_EMAIL", oI[oI.TOO_MANY_ATTEMPTS_TO_UPDATE_EMAIL = 6] = "TOO_MANY_ATTEMPTS_TO_UPDATE_EMAIL", oI[oI.INVALID_EMAIL_ADDRESS = 9] = "INVALID_EMAIL_ADDRESS", oI),
                tS = {
                    withCredentials: !0,
                    url: "".concat(tb, "/v1/email"),
                    timeout: 1e4
                },
                tE = {
                    withCredentials: !0,
                    url: "".concat(tb, "/v1/email"),
                    timeout: 1e4
                },
                tO = function(e) {
                    return tf(te.post(tS, {
                        emailAddress: e,
                        skipVerificationEmail: !0
                    }), tw)
                },
                t_ = function(e) {
                    return tf(te.post(tS, {
                        emailAddress: e,
                        skipVerificationEmail: !1
                    }), tw)
                },
                tN = function() {
                    return tf(te.get(tE), tw)
                },
                tA = th().apiGatewayUrl,
                tx = ((oC = {})[oC.UNKNOWN = 0] = "UNKNOWN", oC[oC.INVALID_REQUEST = 1] = "INVALID_REQUEST", oC[oC.SESSION_NOT_FOUND = 2] = "SESSION_NOT_FOUND", oC[oC.INTERNAL_ERROR = 3] = "INTERNAL_ERROR", oC),
                tT = {
                    withCredentials: !0,
                    url: "".concat(tA, "/v2/captcha"),
                    timeout: 1e4,
                    headers: {
                        Accept: "application/json"
                    }
                },
                tI = function(e) {
                    return tf(te.post(tT, {
                        challenge_id: e
                    }), tx)
                },
                tC = function(e) {
                    if ((void 0 === e ? "undefined" : (0, eH._)(e)) !== "object" || null === e) return null;
                    var t = e.data;
                    if ((void 0 === t ? "undefined" : (0, eH._)(t)) !== "object" || null === t) return null;
                    var n = t.appId,
                        r = t.jsClientSrc,
                        o = t.firstPartyEnabled,
                        i = t.vid,
                        a = t.uuid,
                        u = t.hostUrl,
                        s = t.blockScript,
                        c = t.blockedUrl;
                    return "string" != typeof n || "string" != typeof r || "string" != typeof i || "string" != typeof a || "string" != typeof u || "string" != typeof s ? null : {
                        appId: n,
                        jsClientSrc: r,
                        firstPartyEnabled: !0 === o,
                        vid: i,
                        uuid: a,
                        hostUrl: u,
                        blockScript: s,
                        blockedUrl: "string" == typeof c ? c : void 0
                    }
                },
                tR = null != (o6 = th().gamesApi) ? o6 : "URL_NOT_FOUND",
                tL = ((oR = {})[oR.UNKNOWN = 0] = "UNKNOWN", oR),
                tD = {
                    url: "".concat(tR, "/v1/games"),
                    timeout: 1e4
                },
                tP = function(e) {
                    return tf(te.get(tD, {
                        universeIds: e
                    }), tL)
                },
                tU = ((oL = {})[oL.UNKNOWN = 0] = "UNKNOWN", oL),
                tk = {
                    withCredentials: !0,
                    url: "/my/settings/json",
                    timeout: 1e4
                },
                tM = function() {
                    return tf(te.get(tk, {}), tU)
                },
                tj = null != (o8 = th().apiGatewayUrl) ? o8 : "URL_NOT_FOUND",
                tW = "".concat(tj, "/otp-service"),
                tz = ((oD = {})[oD.NO_ERROR = 0] = "NO_ERROR", oD[oD.UNKNOWN = 1] = "UNKNOWN", oD[oD.INVALID_CODE = 2] = "INVALID_CODE", oD[oD.INVALID_SESSION_TOKEN = 3] = "INVALID_SESSION_TOKEN", oD[oD.CODE_EXPIRED = 4] = "CODE_EXPIRED", oD[oD.UNVALIDATED_SESSION_TOKEN = 5] = "UNVALIDATED_SESSION_TOKEN", oD[oD.TOO_MANY_REQUESTS = 6] = "TOO_MANY_REQUESTS", oD[oD.CONTACT_MALFORMED = 7] = "CONTACT_MALFORMED", oD[oD.VPN_REQUIRED = 8] = "VPN_REQUIRED", oD[oD.UNAUTHENTICATED = 9] = "UNAUTHENTICATED", oD[oD.METHOD_UNAVAILABLE = 10] = "METHOD_UNAVAILABLE", oD),
                tV = {
                    withCredentials: !0,
                    url: "".concat(tW, "/v1/sendCodeForUser"),
                    timeout: 1e4
                },
                tF = {
                    withCredentials: !0,
                    url: "".concat(tW, "/v1/resendCode"),
                    timeout: 1e4
                },
                tB = {
                    withCredentials: !0,
                    url: "".concat(tW, "/v1/validateCode"),
                    timeout: 1e4
                },
                tK = {
                    withCredentials: !0,
                    url: "".concat(tW, "/v1/metadata"),
                    timeout: 1e4
                },
                tH = ((oP = {}).Reauth = "Reauth", oP.Challenge = "Challenge", oP),
                tY = ((oU = {}).Default = "Default", oU),
                tG = function(e) {
                    return tf(te.post(tV, {
                        contactType: e,
                        origin: tH.Reauth,
                        messageVariant: tY.Default
                    }), tz)
                },
                tq = function(e, t) {
                    return tf(te.post(tF, {
                        contactType: e,
                        origin: tH.Reauth,
                        otpSessionToken: t
                    }), tz)
                },
                tX = function(e, t, n) {
                    return tf(te.post(tB, {
                        contactType: e,
                        origin: tH.Reauth,
                        passCode: n,
                        otpSessionToken: t
                    }), tz)
                },
                tQ = function(e) {
                    return tf(te.get(tK, {
                        Origin: e
                    }), tz)
                },
                tZ = null != (o7 = th().authApi) ? o7 : "URL_NOT_FOUND",
                t$ = ((ok = {})[ok.FLOODED = 2] = "FLOODED", ok[ok.INVALID_PASSWORD = 7] = "INVALID_PASSWORD", ok[ok.INVALID_CURRENT_PASSWORD = 8] = "INVALID_CURRENT_PASSWORD", ok[ok.PASSWORD_LOW_COMPLEXITY = 17] = "PASSWORD_LOW_COMPLEXITY", ok[ok.PASSWORD_TOO_SIMILAR_TO_USERNAME = 18] = "PASSWORD_TOO_SIMILAR_TO_USERNAME", ok),
                tJ = {
                    withCredentials: !0,
                    url: "".concat(tZ, "/v2/user/passwords/change"),
                    timeout: 1e4
                },
                t0 = ((oM = {})[oM.USER_DOES_NOT_HAVE_EMAIL = 22] = "USER_DOES_NOT_HAVE_EMAIL", oM),
                t1 = {
                    withCredentials: !0,
                    url: "".concat(tZ, "/v2/passwords/reset/send-prompted"),
                    timeout: 1e4
                },
                t2 = ((oj = {})[oj.VALID_PASSWORD = 0] = "VALID_PASSWORD", oj[oj.WEAK_PASSWORD = 1] = "WEAK_PASSWORD", oj[oj.SHORT_PASSWORD = 2] = "SHORT_PASSWORD", oj[oj.PASSWORD_SAME_AS_USERNAME = 3] = "PASSWORD_SAME_AS_USERNAME", oj[oj.FORBIDDEN_PASSWORD = 4] = "FORBIDDEN_PASSWORD", oj[oj.DUMB_STRINGS = 5] = "DUMB_STRINGS", oj[oj.PASSWORD_LOW_COMPLEXITY = 6] = "PASSWORD_LOW_COMPLEXITY", oj[oj.PASSWORD_TOO_SIMILAR_TO_USERNAME = 7] = "PASSWORD_TOO_SIMILAR_TO_USERNAME", oj),
                t4 = {
                    withCredentials: !0,
                    url: "".concat(tZ, "/v2/passwords/validate"),
                    timeout: 1e4
                },
                t3 = function(e, t) {
                    return tf(te.post(tJ, {
                        currentPassword: e,
                        newPassword: t
                    }), t$)
                },
                t5 = function() {
                    return tf(te.post(t1), t0)
                },
                t6 = function(e, t) {
                    return tn(function() {
                        return tr(this, function(n) {
                            return [2, tf(te.post(t4, {
                                username: e,
                                password: t
                            }), null).then(function(e) {
                                return ta(e, function(e) {
                                    return tc(t2, e.code)
                                })
                            })]
                        })
                    })()
                },
                t8 = "URL_NOT_FOUND",
                t7 = null != (o9 = th().accountInformationApi) ? o9 : t8,
                t9 = null != (ie = th().apiGatewayUrl) ? ie : t8,
                ne = ((oW = {})[oW.UNKNOWN = 0] = "UNKNOWN", oW),
                nt = {
                    withCredentials: !0,
                    url: "".concat(t7, "/v1/phone"),
                    timeout: 1e4
                },
                nn = {
                    withCredentials: !0,
                    url: "".concat(t7, "/v1/phone"),
                    timeout: 1e4
                },
                nr = {
                    withCredentials: !0,
                    url: "".concat(t7, "/v1/phone/verify"),
                    timeout: 1e4
                },
                no = {
                    withCredentials: !0,
                    url: "".concat(t7, "/v1/phone/resend"),
                    timeout: 1e4
                },
                ni = ((oz = {})[oz.UNKNOWN = 0] = "UNKNOWN", oz[oz.INVALID = 2] = "INVALID", oz),
                na = ((oV = {})[oV.UNKNOWN = 0] = "UNKNOWN", oV[oV.INVALID = 7] = "INVALID", oV),
                nu = ((oF = {})[oF.UNKNOWN = 0] = "UNKNOWN", oF),
                ns = {
                    withCredentials: !0,
                    url: "".concat(t9, "/phone-number-api/v1/phone-prefix-list"),
                    timeout: 1e4
                },
                nc = function() {
                    return tn(function() {
                        return tr(this, function(e) {
                            return [2, tf(te.get(nt, {}), ne)]
                        })
                    })()
                },
                nl = function(e) {
                    var t = e.find(function(e) {
                            return e.isDefault
                        }),
                        n = e;
                    return void 0 !== t && (n = e.filter(function(e) {
                        return e.code !== t.code
                    })).unshift(t), n
                },
                nf = function() {
                    return tn(function() {
                        return tr(this, function(e) {
                            return [2, tf(te.get(ns, {}), ne, nl)]
                        })
                    })()
                },
                nd = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(nn, e), ni)]
                        })
                    })()
                },
                np = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(nr, e), na)]
                        })
                    })()
                },
                nh = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(no, e), nu)]
                        })
                    })()
                },
                nv = null != (it = th().authApi) ? it : "URL_NOT_FOUND",
                nm = "palisades-live",
                ny = ((oB = {})[oB.UNKNOWN = 0] = "UNKNOWN", oB),
                ng = {
                    withCredentials: !0,
                    url: "".concat(nv, "/v1/").concat(nm, "/is-live"),
                    timeout: 1e4
                },
                nb = {
                    withCredentials: !0,
                    url: "".concat(nv, "/v1/").concat(nm, "/disconnect"),
                    timeout: 1e4
                },
                nw = function() {
                    return tf(te.get(ng, {}), ny)
                },
                nS = function() {
                    return tf(te.post(nb, {}), ny)
                };

            function nE(e, t) {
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
            var nO = null != (ir = th().apiGatewayUrl) ? ir : "URL_NOT_FOUND",
                n_ = "".concat(nO, "/account-security-service"),
                nN = ((oK = {})[oK.UNKNOWN = 1] = "UNKNOWN", oK[oK.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", oK[oK.PROMPT_ASSIGNMENT_WAS_NOT_UPDATED = 3] = "PROMPT_ASSIGNMENT_WAS_NOT_UPDATED", oK[oK.UNKNOWN_PROMPT_TYPE = 4] = "UNKNOWN_PROMPT_TYPE", oK),
                nA = ((oH = {}).TEXT_ONLY_BANNER = "DISPLAY_TYPE_TEXT_ONLY_BANNER", oH),
                nx = ((oY = {}).CHANGE_PASSWORD__SUSPECTED_COMPROMISE = "PROMPT_TYPE_CHANGE_PASSWORD__SUSPECTED_COMPROMISE", oY.CHANGE_PASSWORD__BREACHED_CREDENTIAL = "PROMPT_TYPE_CHANGE_PASSWORD__BREACHED_CREDENTIAL", oY.AUTHENTICATOR_UPSELL = "PROMPT_TYPE_AUTHENTICATOR_UPSELL", oY.ACCOUNT_RESTORES_POLICY_UPDATE = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE", oY.ACCOUNT_RESTORES_POLICY_UPDATE_V2 = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE_V2", oY.ACCOUNT_RESTORES_POLICY_UPDATE_V3 = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPDATE_V3", oY.ACCOUNT_RESTORES_POLICY_UPSELL = "PROMPT_TYPE_ACCOUNT_RESTORES_POLICY_UPSELL", oY.BROADER_AUTHENTICATOR_UPSELL = "PROMPT_TYPE_BROADER_AUTHENTICATOR_UPSELL", oY.EMAIL_2SV_UPSELL = "PROMPT_TYPE_EMAIL_2SV_UPSELL", oY),
                nT = {
                    withCredentials: !0,
                    url: "".concat(n_, "/v1/prompt-assignments"),
                    timeout: 1e4
                },
                nI = {
                    withCredentials: !0,
                    url: "".concat(n_, "/v1/prompt-assignments"),
                    timeout: 1e4
                },
                nC = function() {
                    return tn(function() {
                        var e;
                        return tr(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return [4, tf(te.get(nT, {
                                        shouldReturnMetadata: !0
                                    }), nN)];
                                case 1:
                                    if ((e = t.sent()).isError) return [2, e];
                                    return [2, e = nE(eX({}, e), {
                                        value: e.value.filter(function(e) {
                                            return e.isGeneric ? Object.values(nA).includes(e.metadata.displayType) : Object.values(nx).includes(e.promptType)
                                        })
                                    })]
                            }
                        })
                    })()
                },
                nR = function(e, t) {
                    return tf(te.post(nI, {
                        action: e,
                        promptType: t
                    }), nN)
                },
                nL = null != (io = th().apiGatewayUrl) ? io : "URL_NOT_FOUND",
                nD = ((oG = {})[oG.UNKNOWN = 0] = "UNKNOWN", oG[oG.INTERNAL_ERROR = 1] = "INTERNAL_ERROR", oG[oG.INVALID_REQUEST = 2] = "INVALID_REQUEST", oG[oG.INVALID_SESSION = 3] = "INVALID_SESSION", oG),
                nP = {
                    withCredentials: !0,
                    url: "".concat("".concat(nL, "/proof-of-space"), "/v1/verify"),
                    timeout: 1e4
                },
                nU = function(e, t) {
                    return tn(function() {
                        return tr(this, function(n) {
                            return [2, tf(te.post(nP, {
                                challengeId: e,
                                solution: t
                            }), nD)]
                        })
                    })()
                },
                nk = null != (ii = th().apiGatewayUrl) ? ii : "URL_NOT_FOUND",
                nM = "".concat(nk, "/proof-of-work-service"),
                nj = ((oq = {})[oq.UNKNOWN = 0] = "UNKNOWN", oq[oq.REQUEST_INVALID = 1] = "REQUEST_INVALID", oq[oq.SESSION_INACTIVE = 2] = "SESSION_INACTIVE", oq),
                nW = {
                    withCredentials: !0,
                    url: "".concat(nM, "/v1/pow-puzzle"),
                    timeout: 1e4
                },
                nz = {
                    withCredentials: !0,
                    url: "".concat(nM, "/v1/pow-puzzle"),
                    timeout: 1e4
                },
                nV = function(e) {
                    return tf(te.get(nW, {
                        sessionID: e
                    }), nj)
                },
                nF = function(e, t) {
                    return tn(function() {
                        return tr(this, function(n) {
                            return [2, tf(te.post(nz, {
                                sessionID: e,
                                solution: t
                            }), nj)]
                        })
                    })()
                },
                nB = null != (ia = th().apiGatewayUrl) ? ia : "URL_NOT_FOUND",
                nK = ((oX = {})[oX.UNKNOWN = 0] = "UNKNOWN", oX[oX.INTERNAL_ERROR = 1] = "INTERNAL_ERROR", oX[oX.INVALID_REQUEST = 2] = "INVALID_REQUEST", oX[oX.INVALID_SESSION = 3] = "INVALID_SESSION", oX),
                nH = {
                    withCredentials: !0,
                    url: "".concat("".concat(nB, "/rostile"), "/v1/verify"),
                    timeout: 1e4
                },
                nY = function(e, t) {
                    return tn(function() {
                        return tr(this, function(n) {
                            return [2, tf(te.post(nH, {
                                challengeId: e,
                                solution: t
                            }), nK)]
                        })
                    })()
                },
                nG = null != (iu = th().apiGatewayUrl) ? iu : "URL_NOT_FOUND",
                nq = "".concat(nG, "/account-security-service"),
                nX = ((oQ = {})[oQ.UNKNOWN = 1] = "UNKNOWN", oQ[oQ.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", oQ[oQ.SECURITY_QUESTIONS_DISABLED = 3] = "SECURITY_QUESTIONS_DISABLED", oQ[oQ.SESSION_INACTIVE = 4] = "SESSION_INACTIVE", oQ[oQ.QUESTION_NOT_FOUND = 5] = "QUESTION_NOT_FOUND", oQ[oQ.ANSWER_WRONG_FORMAT = 6] = "ANSWER_WRONG_FORMAT", oQ),
                nQ = {
                    withCredentials: !0,
                    url: "".concat(nq, "/v1/security-question"),
                    timeout: 1e4
                },
                nZ = {
                    withCredentials: !0,
                    url: "".concat(nq, "/v1/security-question"),
                    timeout: 1e4
                },
                n$ = function(e, t) {
                    return tf(te.get(nQ, {
                        userId: e,
                        sessionId: t
                    }), nX)
                },
                nJ = function(e, t, n) {
                    return tf(te.post(nZ, {
                        userId: e,
                        answer: t,
                        sessionId: n
                    }), nX)
                },
                n0 = "URL_NOT_FOUND",
                n1 = null != (is = th().apiGatewayUrl) ? is : n0,
                n2 = null != (ic = th().authApi) ? ic : n0,
                n4 = "".concat(n1, "/token-metadata-service"),
                n3 = ((oZ = {})[oZ.UNKNOWN = 1] = "UNKNOWN", oZ[oZ.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", oZ[oZ.ATTEMPT_TO_INVALIDATE_CURRENT_TOKEN = 3] = "ATTEMPT_TO_INVALIDATE_CURRENT_TOKEN", oZ),
                n5 = ((o$ = {})[o$.UNKNOWN = 1] = "UNKNOWN", o$),
                n6 = ((oJ = {}).UNKNOWN = "Unknown", oJ.APP = "App", oJ.BROWSER = "Browser", oJ.STUDIO = "Studio", oJ),
                n8 = {
                    withCredentials: !0,
                    url: "".concat(n4, "/v1/sessions"),
                    timeout: 1e4
                },
                n7 = {
                    withCredentials: !0,
                    url: "".concat(n4, "/v1/logout"),
                    timeout: 1e4
                },
                n9 = {
                    withCredentials: !0,
                    url: "".concat(n2, "/v1/logoutfromallsessionsandreauthenticate"),
                    timeout: 1e4
                },
                re = function(e, t) {
                    return tn(function() {
                        return tr(this, function(n) {
                            return [2, tf(te.get(n8, {
                                nextCursor: e,
                                desiredLimit: t
                            }), n3)]
                        })
                    })()
                },
                rt = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(n7, {
                                token: e
                            }), n3)]
                        })
                    })()
                },
                rn = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(n9, {
                                secureAuthenticationIntent: e
                            }), n5)]
                        })
                    })()
                },
                rr = null != (il = th().thumbnailsApi) ? il : "URL_NOT_FOUND",
                ro = ((o0 = {})[o0.UNKNOWN = 0] = "UNKNOWN", o0),
                ri = {
                    url: "".concat(rr, "/v1/games/icons"),
                    timeout: 1e4
                },
                ra = function(e, t, n, r) {
                    return tf(te.get(ri, {
                        universeIds: e,
                        size: t,
                        format: n,
                        isCircular: r
                    }), ro)
                },
                ru = th().apiGatewayUrl,
                rs = ((o1 = {})[o1.UNKNOWN = 0] = "UNKNOWN", o1),
                rc = {
                    url: "".concat(ru, "/turnstile-service/v1/metadata"),
                    timeout: 1e4
                },
                rl = function(e) {
                    return tf(te.get(rc, {
                        challenge_id: e
                    }), rs)
                };

            function rf(e) {
                return function(t, n) {
                    return e.chain(t, function(t) {
                        return e.map(n(t), function() {
                            return t
                        })
                    })
                }
            }
            var rd = function(e, t, n) {
                if (n || 2 == arguments.length)
                    for (var r, o = 0, i = t.length; o < i; o++) !r && o in t || (r || (r = Array.prototype.slice.call(t, 0, o)), r[o] = t[o]);
                return e.concat(r || Array.prototype.slice.call(t))
            };

            function rp(e) {
                return e
            }

            function rh(e, t, n, r, o, i, a, u, s) {
                switch (arguments.length) {
                    case 1:
                        return e;
                    case 2:
                        return function() {
                            return t(e.apply(this, arguments))
                        };
                    case 3:
                        return function() {
                            return n(t(e.apply(this, arguments)))
                        };
                    case 4:
                        return function() {
                            return r(n(t(e.apply(this, arguments))))
                        };
                    case 5:
                        return function() {
                            return o(r(n(t(e.apply(this, arguments)))))
                        };
                    case 6:
                        return function() {
                            return i(o(r(n(t(e.apply(this, arguments))))))
                        };
                    case 7:
                        return function() {
                            return a(i(o(r(n(t(e.apply(this, arguments)))))))
                        };
                    case 8:
                        return function() {
                            return u(a(i(o(r(n(t(e.apply(this, arguments))))))))
                        };
                    case 9:
                        return function() {
                            return s(u(a(i(o(r(n(t(e.apply(this, arguments)))))))))
                        }
                }
            }

            function rv(e, t, n, r, o, i, a, u, s) {
                switch (arguments.length) {
                    case 1:
                        return e;
                    case 2:
                        return t(e);
                    case 3:
                        return n(t(e));
                    case 4:
                        return r(n(t(e)));
                    case 5:
                        return o(r(n(t(e))));
                    case 6:
                        return i(o(r(n(t(e)))));
                    case 7:
                        return a(i(o(r(n(t(e))))));
                    case 8:
                        return u(a(i(o(r(n(t(e)))))));
                    case 9:
                        return s(u(a(i(o(r(n(t(e))))))));
                    default:
                        for (var c = arguments[0], l = 1; l < arguments.length; l++) c = arguments[l](c);
                        return c
                }
            }
            var rm = function(e, t) {
                    var n = "number" == typeof e ? function(t) {
                        return t.length >= e
                    } : e;
                    return function() {
                        var e = Array.from(arguments);
                        return n(arguments) ? t.apply(this, e) : function(n) {
                            return t.apply(void 0, rd([n], e, !1))
                        }
                    }
                },
                ry = function(e) {
                    return {
                        _tag: "Left",
                        left: e
                    }
                },
                rg = function(e) {
                    return {
                        _tag: "Right",
                        right: e
                    }
                };

            function rb(e, t) {
                var n = function(t) {
                        return rh(t, e.fromEither)
                    },
                    r = rf(t);
                return function(e, t) {
                    return r(e, n(t))
                }
            }

            function rw(e) {
                return function(t, n) {
                    return e.map(t, function() {
                        return n
                    })
                }
            }

            function rS(e) {
                var t = rw(e);
                return function(e) {
                    return t(e, void 0)
                }
            }
            Object.prototype.hasOwnProperty;
            var rE = rm(2, function(e, t) {
                    return rR(e) ? e : t(e.right)
                }),
                rO = function(e, t) {
                    return rv(e, rA(t))
                },
                r_ = function(e, t) {
                    return rv(e, rT(t))
                },
                rN = "Either",
                rA = function(e) {
                    return function(t) {
                        return rR(t) ? t : rg(e(t.right))
                    }
                },
                rx = {
                    URI: rN,
                    map: rO
                };
            rm(2, rw(rx)), rS(rx);
            var rT = function(e) {
                    return function(t) {
                        return rR(t) ? t : rR(e) ? e : rg(t.right(e.right))
                    }
                },
                rI = {
                    URI: rN,
                    fromEither: rp
                },
                rC = function(e) {
                    return function(t) {
                        return rI.fromEither("None" === t._tag ? ry(e()) : rg(t.value))
                    }
                },
                rR = function(e) {
                    return "Left" === e._tag
                };
            rf({
                URI: rN,
                map: rO,
                ap: r_,
                chain: rE
            }), rI.fromEither, oN = rp, oA = rp;

            function rL(e, t) {
                var n = rf(t);
                return function(t, r) {
                    return n(t, rh(r, e.fromIO))
                }
            }
            var rD = function(e) {
                    return function() {
                        return Promise.resolve().then(e)
                    }
                },
                rP = function(e, t) {
                    return rv(e, rk(t))
                },
                rU = function(e, t) {
                    return rv(e, rM(t))
                },
                rk = function(e) {
                    return function(t) {
                        return function() {
                            return Promise.resolve().then(t).then(e)
                        }
                    }
                },
                rM = function(e) {
                    return function(t) {
                        return function() {
                            return Promise.all([Promise.resolve().then(t), Promise.resolve().then(e)]).then(function(e) {
                                return (0, e[0])(e[1])
                            })
                        }
                    }
                },
                rj = function(e) {
                    return function() {
                        return Promise.resolve(e)
                    }
                },
                rW = rm(2, function(e, t) {
                    return function() {
                        return Promise.resolve().then(e).then(function(e) {
                            return t(e)()
                        })
                    }
                }),
                rz = "Task",
                rV = {
                    URI: rz,
                    map: rP
                };
            rm(2, rw(rV)), rS(rV);
            var rF = {
                    URI: rz,
                    map: rP,
                    ap: rU,
                    chain: rW
                },
                rB = {
                    URI: rz,
                    map: rP,
                    of: rj,
                    ap: rU,
                    chain: rW
                },
                rK = {
                    URI: rz,
                    fromIO: rD
                };
            rK.fromIO, rf(rF), rL(rK, rF);
            var rH = function(e, t) {
                    var n, r, o, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
                        },
                        trys: [],
                        ops: []
                    };
                    return i = {
                        next: u(0),
                        throw: u(1),
                        return: u(2)
                    }, "function" == typeof Symbol && (i[Symbol.iterator] = function() {
                        return this
                    }), i;

                    function u(u) {
                        return function(s) {
                            var c = [u, s];
                            if (n) throw TypeError("Generator is already executing.");
                            for (; i && (i = 0, c[0] && (a = 0)), a;) try {
                                if (n = 1, r && (o = 2 & c[0] ? r.return : c[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, c[1])).done) return o;
                                switch (r = 0, o && (c = [2 & c[0], o.value]), c[0]) {
                                    case 0:
                                    case 1:
                                        o = c;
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
                                        if (!(o = (o = a.trys).length > 0 && o[o.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                            a = 0;
                                            continue
                                        }
                                        if (3 === c[0] && (!o || c[1] > o[0] && c[1] < o[3])) {
                                            a.label = c[1];
                                            break
                                        }
                                        if (6 === c[0] && a.label < o[1]) {
                                            a.label = o[1], o = c;
                                            break
                                        }
                                        if (o && a.label < o[2]) {
                                            a.label = o[2], a.ops.push(c);
                                            break
                                        }
                                        o[2] && a.ops.pop(), a.trys.pop();
                                        continue
                                }
                                c = t.call(e, a)
                            } catch (e) {
                                c = [6, e], r = 0
                            } finally {
                                n = o = 0
                            }
                            if (5 & c[0]) throw c[1];
                            return {
                                value: c[0] ? c[1] : void 0,
                                done: !0
                            }
                        }
                    }
                },
                rY = (rh(rg, rj), function(e) {
                    return rV.map(e, rg)
                }),
                rG = rh(rD, rY),
                rq = function(e, t) {
                    return function() {
                        var n, r, o, i;
                        return n = void 0, r = void 0, o = void 0, i = function() {
                            return rH(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return n.trys.push([0, 2, , 3]), [4, e().then(rg)];
                                    case 1:
                                        return [2, n.sent()];
                                    case 2:
                                        return [2, ry(t(n.sent()))];
                                    case 3:
                                        return [2]
                                }
                            })
                        }, new(o || (o = Promise))(function(e, t) {
                            function a(e) {
                                try {
                                    s(i.next(e))
                                } catch (e) {
                                    t(e)
                                }
                            }

                            function u(e) {
                                try {
                                    s(i.throw(e))
                                } catch (e) {
                                    t(e)
                                }
                            }

                            function s(t) {
                                var n;
                                t.done ? e(t.value) : (n = t.value, (0, eW._)(n, o) ? n : new o(function(e) {
                                    e(n)
                                })).then(a, u)
                            }
                            s((i = i.apply(n, r || [])).next())
                        })
                    }
                },
                rX = function(e, t) {
                    return rv(e, rQ(t))
                },
                rQ = function(e) {
                    return function(t) {
                        return rV.map(t, function(t) {
                            return rx.map(t, e)
                        })
                    }
                },
                rZ = (o2 = {
                    URI: rz,
                    map: rP,
                    ap: rU
                }, o4 = {
                    URI: rN,
                    map: rO,
                    ap: r_
                }, function(e) {
                    return function(t) {
                        return o2.ap(o2.map(t, function(e) {
                            return function(t) {
                                return o4.ap(e, t)
                            }
                        }), e)
                    }
                }),
                r$ = rm(2, (ox = rB, function(e, t) {
                    return ox.chain(e, function(e) {
                        return rR(e) ? ox.of(e) : t(e.right)
                    })
                })),
                rJ = "TaskEither",
                r0 = {
                    URI: rJ,
                    map: rX
                };
            rm(2, rw(r0)), rS(r0);
            var r1 = {
                    URI: rJ,
                    map: rX,
                    ap: function(e, t) {
                        return rv(e, rZ(t))
                    },
                    chain: r$
                },
                r2 = {
                    URI: rJ,
                    fromEither: rj
                },
                r4 = {
                    URI: rJ,
                    fromIO: rG
                };
            rf(r1), rb(r2, r1), rL(r4, r1), rf(r1), r2.fromEither, r4.fromIO;
            var r3 = {
                    _tag: "None"
                },
                r5 = function(e) {
                    return {
                        _tag: "Some",
                        value: e
                    }
                },
                r6 = function(e, t) {
                    return rv(e, r7(t))
                },
                r8 = "Option",
                r7 = function(e) {
                    return function(t) {
                        return ot(t) ? r3 : r5(e(t.value))
                    }
                },
                r9 = {
                    URI: r8,
                    map: r6
                };
            rm(2, rw(r9)), rS(r9);
            var oe = {
                URI: r8,
                map: r6,
                ap: function(e, t) {
                    var n;
                    return rv(e, (n = t, function(e) {
                        return ot(e) || ot(n) ? r3 : r5(e.value(n.value))
                    }))
                },
                chain: rm(2, function(e, t) {
                    return ot(e) ? r3 : t(e.value)
                })
            };
            rm(2, function(e, t) {
                return ot(e) ? t() : e
            });
            var ot = function(e) {
                return "None" === e._tag
            };

            function on(e, t) {
                if (null == e) return {};
                var n, r, o, i = {};
                if ("u" > typeof Reflect && Reflect.ownKeys) {
                    for (o = 0, n = Reflect.ownKeys(Object(e)); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                    return i
                }
                if (i = function(e, t) {
                        if (null == e) return {};
                        var n, r, o = {},
                            i = Object.getOwnPropertyNames(e);
                        for (r = 0; r < i.length; r++) n = i[r], !(t.indexOf(n) >= 0) && Object.prototype.propertyIsEnumerable.call(e, n) && (o[n] = e[n]);
                        return o
                    }(e, t), Object.getOwnPropertySymbols)
                    for (o = 0, n = Object.getOwnPropertySymbols(e); o < n.length; o++) r = n[o], !(t.indexOf(r) >= 0) && Object.prototype.propertyIsEnumerable.call(e, r) && (i[r] = e[r]);
                return i
            }
            rf(oe), rb({
                URI: r8,
                fromEither: function(e) {
                    return "Left" === e._tag ? r3 : r5(e.right)
                }
            }, oe);
            var or = n(773),
                oo = function(e) {
                    return {
                        _tag: "Left",
                        left: e
                    }
                },
                oi = function(e) {
                    return {
                        _tag: "Right",
                        right: e
                    }
                },
                oa = {
                    _tag: "None"
                },
                ou = function(e) {
                    return {
                        _tag: "Some",
                        value: e
                    }
                },
                os = function(e) {
                    return "Left" === e._tag ? oa : ou(e.right)
                },
                oc = function(e) {
                    return "Some" === e._tag
                },
                ol = function(e) {
                    return "None" === e._tag
                };

            function of(e, t, n, r) {
                return new(n || (n = Promise))(function(o, i) {
                    function a(e) {
                        try {
                            s(r.next(e))
                        } catch (e) {
                            i(e)
                        }
                    }

                    function u(e) {
                        try {
                            s(r.throw(e))
                        } catch (e) {
                            i(e)
                        }
                    }

                    function s(e) {
                        var t;
                        e.done ? o(e.value) : (t = e.value, (0, eW._)(t, n) ? t : new n(function(e) {
                            e(t)
                        })).then(a, u)
                    }
                    s((r = r.apply(e, t || [])).next())
                })
            }

            function od(e, t) {
                var n, r, o, i = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
                        },
                        trys: [],
                        ops: []
                    },
                    a = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
                return a.next = u(0), a.throw = u(1), a.return = u(2), "function" == typeof Symbol && (a[Symbol.iterator] = function() {
                    return this
                }), a;

                function u(u) {
                    return function(s) {
                        var c = [u, s];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, c[0] && (i = 0)), i;) try {
                            if (n = 1, r && (o = 2 & c[0] ? r.return : c[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, c[1])).done) return o;
                            switch (r = 0, o && (c = [2 & c[0], o.value]), c[0]) {
                                case 0:
                                case 1:
                                    o = c;
                                    break;
                                case 4:
                                    return i.label++, {
                                        value: c[1],
                                        done: !1
                                    };
                                case 5:
                                    i.label++, r = c[1], c = [0];
                                    continue;
                                case 7:
                                    c = i.ops.pop(), i.trys.pop();
                                    continue;
                                default:
                                    if (!(o = (o = i.trys).length > 0 && o[o.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                        i = 0;
                                        continue
                                    }
                                    if (3 === c[0] && (!o || c[1] > o[0] && c[1] < o[3])) {
                                        i.label = c[1];
                                        break
                                    }
                                    if (6 === c[0] && i.label < o[1]) {
                                        i.label = o[1], o = c;
                                        break
                                    }
                                    if (o && i.label < o[2]) {
                                        i.label = o[2], i.ops.push(c);
                                        break
                                    }
                                    o[2] && i.ops.pop(), i.trys.pop();
                                    continue
                            }
                            c = t.call(e, i)
                        } catch (e) {
                            c = [6, e], r = 0
                        } finally {
                            n = o = 0
                        }
                        if (5 & c[0]) throw c[1];
                        return {
                            value: c[0] ? c[1] : void 0,
                            done: !0
                        }
                    }
                }
            }(function() {
                function e(e, t) {
                    if (this.bufferIndex = 0, e < 1) throw Error("EventPublishers must have size of at least 1!");
                    this.maxEventQueueLength = e, this.eventQueue = Array(this.maxEventQueueLength).fill(oa), this.delegatePublisher = t, this.appendEvent = this.appendEvent.bind(this), this.publish = this.publish.bind(this)
                }
                e.prototype.appendEvent = function(e) {
                    var t = this.bufferIndex % this.maxEventQueueLength,
                        n = this.eventQueue[t];
                    return this.eventQueue[t] = ou(e), this.bufferIndex %= this.maxEventQueueLength, this.bufferIndex += 1, oc(n)
                }, e.prototype.publish = function() {
                    this.delegatePublisher.publish(this.eventQueue.filter(oc))
                }
            })(), "function" == typeof SuppressedError && SuppressedError;
            var op = "u" > typeof globalThis ? globalThis : "u" > typeof window ? window : void 0 !== n.g ? n.g : "u" > typeof self ? self : {},
                oh = function(e) {
                    return e && e.Math === Math && e
                },
                ov = oh("object" == ("u" < typeof globalThis ? "undefined" : (0, eH._)(globalThis)) && globalThis) || oh("object" == ("u" < typeof window ? "undefined" : (0, eH._)(window)) && window) || oh("object" == ("u" < typeof self ? "undefined" : (0, eH._)(self)) && self) || oh("object" == (void 0 === op ? "undefined" : (0, eH._)(op)) && op) || oh("object" == (void 0 === op ? "undefined" : (0, eH._)(op)) && op) || function() {
                    return this
                }() || Function("return this")(),
                om = {},
                oy = function(e) {
                    try {
                        return !!e()
                    } catch (e) {
                        return !0
                    }
                },
                og = !oy(function() {
                    return 7 !== Object.defineProperty({}, 1, {
                        get: function() {
                            return 7
                        }
                    })[1]
                }),
                ob = !oy(function() {
                    var e = (function() {}).bind();
                    return "function" != typeof e || e.hasOwnProperty("prototype")
                }),
                ow = Function.prototype.call,
                oS = ob ? ow.bind(ow) : function() {
                    return ow.apply(ow, arguments)
                },
                oE = {},
                oO = {}.propertyIsEnumerable,
                o_ = Object.getOwnPropertyDescriptor;
            oE.f = o_ && !oO.call({
                1: 2
            }, 1) ? function(e) {
                var t = o_(this, e);
                return !!t && t.enumerable
            } : oO;
            var oN, oA, ox, oT, oI, oC, oR, oL, oD, oP, oU, ok, oM, oj, oW, oz, oV, oF, oB, oK, oH, oY, oG, oq, oX, oQ, oZ, o$, oJ, o0, o1, o2, o4, o3, o5, o6, o8, o7, o9, ie, it, ir, io, ii, ia, iu, is, ic, il, id, ip, ih = function(e, t) {
                    return {
                        enumerable: !(1 & e),
                        configurable: !(2 & e),
                        writable: !(4 & e),
                        value: t
                    }
                },
                iv = Function.prototype,
                im = iv.call,
                iy = ob && iv.bind.bind(im, im),
                ig = ob ? iy : function(e) {
                    return function() {
                        return im.apply(e, arguments)
                    }
                },
                ib = ig({}.toString),
                iw = ig("".slice),
                iS = Object,
                iE = ig("".split),
                iO = oy(function() {
                    return !iS("z").propertyIsEnumerable(0)
                }) ? function(e) {
                    return "String" === iw(ib(e), 8, -1) ? iE(e, "") : iS(e)
                } : iS,
                i_ = function(e) {
                    return null == e
                },
                iN = TypeError,
                iA = function(e) {
                    if (i_(e)) throw new iN("Can't call method on " + e);
                    return e
                },
                ix = function(e) {
                    return iO(iA(e))
                },
                iT = "object" == ("u" < typeof document ? "undefined" : (0, eH._)(document)) && document.all,
                iI = void 0 === iT && void 0 !== iT ? function(e) {
                    return "function" == typeof e || e === iT
                } : function(e) {
                    return "function" == typeof e
                },
                iC = function(e) {
                    return "object" == (void 0 === e ? "undefined" : (0, eH._)(e)) ? null !== e : iI(e)
                },
                iR = function(e, t) {
                    var n;
                    return arguments.length < 2 ? iI(n = ov[e]) ? n : void 0 : ov[e] && ov[e][t]
                },
                iL = ig({}.isPrototypeOf),
                iD = ov.navigator,
                iP = iD && iD.userAgent,
                iU = iP ? String(iP) : "",
                ik = ov.process,
                iM = ov.Deno,
                ij = ik && ik.versions || iM && iM.version,
                iW = ij && ij.v8;
            iW && (ip = (id = iW.split("."))[0] > 0 && id[0] < 4 ? 1 : +(id[0] + id[1])), !ip && iU && (!(id = iU.match(/Edge\/(\d+)/)) || id[1] >= 74) && (id = iU.match(/Chrome\/(\d+)/)) && (ip = +id[1]);
            var iz = ip,
                iV = ov.String,
                iF = !!Object.getOwnPropertySymbols && !oy(function() {
                    var e = Symbol("symbol detection");
                    return !iV(e) || !(0, eW._)(Object(e), Symbol) || !Symbol.sham && iz && iz < 41
                }),
                iB = iF && !Symbol.sham && "symbol" == (0, eH._)(Symbol.iterator),
                iK = Object,
                iH = iB ? function(e) {
                    return "symbol" == (void 0 === e ? "undefined" : (0, eH._)(e))
                } : function(e) {
                    var t = iR("Symbol");
                    return iI(t) && iL(t.prototype, iK(e))
                },
                iY = String,
                iG = function(e) {
                    try {
                        return iY(e)
                    } catch (e) {
                        return "Object"
                    }
                },
                iq = TypeError,
                iX = function(e) {
                    if (iI(e)) return e;
                    throw new iq(iG(e) + " is not a function")
                },
                iQ = TypeError,
                iZ = {
                    exports: {}
                },
                i$ = Object.defineProperty,
                iJ = function(e, t) {
                    try {
                        i$(ov, e, {
                            value: t,
                            configurable: !0,
                            writable: !0
                        })
                    } catch (n) {
                        ov[e] = t
                    }
                    return t
                },
                i0 = "__core-js_shared__",
                i1 = iZ.exports = ov[i0] || iJ(i0, {});
            (i1.versions || (i1.versions = [])).push({
                version: "3.43.0",
                mode: "global",
                copyright: "\xa9 2014-2025 Denis Pushkarev (zloirock.ru)",
                license: "https://github.com/zloirock/core-js/blob/v3.43.0/LICENSE",
                source: "https://github.com/zloirock/core-js"
            });
            var i2 = iZ.exports,
                i4 = function(e, t) {
                    return i2[e] || (i2[e] = t || {})
                },
                i3 = Object,
                i5 = ig({}.hasOwnProperty),
                i6 = Object.hasOwn || function(e, t) {
                    return i5(i3(iA(e)), t)
                },
                i8 = 0,
                i7 = Math.random(),
                i9 = ig(1.1.toString),
                ae = function(e) {
                    return "Symbol(" + (void 0 === e ? "" : e) + ")_" + i9(++i8 + i7, 36)
                },
                at = ov.Symbol,
                an = i4("wks"),
                ar = iB ? at.for || at : at && at.withoutSetter || ae,
                ao = function(e, t) {
                    var n = e[t];
                    return i_(n) ? void 0 : iX(n)
                },
                ai = function(e, t) {
                    var n, r;
                    if ("string" === t && iI(n = e.toString) && !iC(r = oS(n, e)) || iI(n = e.valueOf) && !iC(r = oS(n, e)) || "string" !== t && iI(n = e.toString) && !iC(r = oS(n, e))) return r;
                    throw new iQ("Can't convert object to primitive value")
                },
                aa = TypeError,
                au = (i6(an, aL = "toPrimitive") || (an[aL] = iF && i6(at, aL) ? at[aL] : ar("Symbol." + aL)), an[aL]),
                as = function(e, t) {
                    if (!iC(e) || iH(e)) return e;
                    var n, r = ao(e, au);
                    if (r) {
                        if (void 0 === t && (t = "default"), !iC(n = oS(r, e, t)) || iH(n)) return n;
                        throw new aa("Can't convert object to primitive value")
                    }
                    return void 0 === t && (t = "number"), ai(e, t)
                },
                ac = function(e) {
                    var t = as(e, "string");
                    return iH(t) ? t : t + ""
                },
                al = ov.document,
                af = iC(al) && iC(al.createElement),
                ad = !og && !oy(function() {
                    return 7 !== Object.defineProperty(af ? al.createElement("div") : {}, "a", {
                        get: function() {
                            return 7
                        }
                    }).a
                }),
                ap = Object.getOwnPropertyDescriptor;
            om.f = og ? ap : function(e, t) {
                if (e = ix(e), t = ac(t), ad) try {
                    return ap(e, t)
                } catch (e) {}
                if (i6(e, t)) return ih(!oS(oE.f, e, t), e[t])
            };
            var ah = {},
                av = og && oy(function() {
                    return 42 !== Object.defineProperty(function() {}, "prototype", {
                        value: 42,
                        writable: !1
                    }).prototype
                }),
                am = String,
                ay = TypeError,
                ag = function(e) {
                    if (iC(e)) return e;
                    throw new ay(am(e) + " is not an object")
                },
                ab = TypeError,
                aw = Object.defineProperty,
                aS = Object.getOwnPropertyDescriptor,
                aE = "enumerable",
                aO = "configurable",
                a_ = "writable";
            ah.f = og ? av ? function(e, t, n) {
                if (ag(e), t = ac(t), ag(n), "function" == typeof e && "prototype" === t && "value" in n && a_ in n && !n[a_]) {
                    var r = aS(e, t);
                    r && r[a_] && (e[t] = n.value, n = {
                        configurable: aO in n ? n[aO] : r[aO],
                        enumerable: aE in n ? n[aE] : r[aE],
                        writable: !1
                    })
                }
                return aw(e, t, n)
            } : aw : function(e, t, n) {
                if (ag(e), t = ac(t), ag(n), ad) try {
                    return aw(e, t, n)
                } catch (e) {}
                if ("get" in n || "set" in n) throw new ab("Accessors not supported");
                return "value" in n && (e[t] = n.value), e
            };
            var aN = og ? function(e, t, n) {
                    return ah.f(e, t, ih(1, n))
                } : function(e, t, n) {
                    return e[t] = n, e
                },
                aA = {
                    exports: {}
                },
                ax = Function.prototype,
                aT = og && Object.getOwnPropertyDescriptor,
                aI = i6(ax, "name"),
                aC = {
                    EXISTS: aI,
                    PROPER: aI && "something" === (function() {}).name,
                    CONFIGURABLE: aI && (!og || og && aT(ax, "name").configurable)
                },
                aR = ig(Function.toString);
            iI(i2.inspectSource) || (i2.inspectSource = function(e) {
                return aR(e)
            });
            var aL, aD, aP, aU, ak = i2.inspectSource,
                aM = ov.WeakMap,
                aj = iI(aM) && /native code/.test(String(aM)),
                aW = i4("keys"),
                az = {},
                aV = "Object already initialized",
                aF = ov.TypeError,
                aB = ov.WeakMap;
            if (aj || i2.state) {
                var aK = i2.state || (i2.state = new aB);
                aK.get = aK.get, aK.has = aK.has, aK.set = aK.set, aD = function(e, t) {
                    if (aK.has(e)) throw new aF(aV);
                    return t.facade = e, aK.set(e, t), t
                }, aP = function(e) {
                    return aK.get(e) || {}
                }, aU = function(e) {
                    return aK.has(e)
                }
            } else {
                var aH, aY = aW[aH = "state"] || (aW[aH] = ae(aH));
                az[aY] = !0, aD = function(e, t) {
                    if (i6(e, aY)) throw new aF(aV);
                    return t.facade = e, aN(e, aY, t), t
                }, aP = function(e) {
                    return i6(e, aY) ? e[aY] : {}
                }, aU = function(e) {
                    return i6(e, aY)
                }
            }
            var aG = aP,
                aq = aC.CONFIGURABLE,
                aX = String,
                aQ = Object.defineProperty,
                aZ = ig("".slice),
                a$ = ig("".replace),
                aJ = ig([].join),
                a0 = og && !oy(function() {
                    return 8 !== aQ(function() {}, "length", {
                        value: 8
                    }).length
                }),
                a1 = String(String).split("String"),
                a2 = aA.exports = function(e, t, n) {
                    "Symbol(" === aZ(aX(t), 0, 7) && (t = "[" + a$(aX(t), /^Symbol\(([^)]*)\).*$/, "$1") + "]"), n && n.getter && (t = "get " + t), n && n.setter && (t = "set " + t), (!i6(e, "name") || aq && e.name !== t) && (og ? aQ(e, "name", {
                        value: t,
                        configurable: !0
                    }) : e.name = t), a0 && n && i6(n, "arity") && e.length !== n.arity && aQ(e, "length", {
                        value: n.arity
                    });
                    try {
                        n && i6(n, "constructor") && n.constructor ? og && aQ(e, "prototype", {
                            writable: !1
                        }) : e.prototype && (e.prototype = void 0)
                    } catch (e) {}
                    var r, o = aU(r = e) ? aP(r) : aD(r, {});
                    return i6(o, "source") || (o.source = aJ(a1, "string" == typeof t ? t : "")), e
                };
            Function.prototype.toString = a2(function() {
                return iI(this) && aG(this).source || ak(this)
            }, "toString");
            var a4 = aA.exports,
                a3 = {},
                a5 = Math.ceil,
                a6 = Math.floor,
                a8 = Math.trunc || function(e) {
                    var t = +e;
                    return (t > 0 ? a6 : a5)(t)
                },
                a7 = function(e) {
                    var t = +e;
                    return t != t || 0 === t ? 0 : a8(t)
                },
                a9 = Math.max,
                ue = Math.min,
                ut = Math.min,
                un = function(e) {
                    var t = a7(e);
                    return t > 0 ? ut(t, 0x1fffffffffffff) : 0
                },
                ur = function(e, t) {
                    var n = a7(e);
                    return n < 0 ? a9(n + t, 0) : ue(n, t)
                },
                uo = function(e) {
                    return function(t, n, r) {
                        var o = ix(t),
                            i = un(o.length);
                        if (0 === i) return !e && -1;
                        var a, u = ur(r, i);
                        if (e && n != n) {
                            for (; i > u;)
                                if ((a = o[u++]) != a) return !0
                        } else
                            for (; i > u; u++)
                                if ((e || u in o) && o[u] === n) return e || u || 0;
                        return !e && -1
                    }
                },
                ui = {
                    includes: uo(!0),
                    indexOf: uo(!1)
                }.indexOf,
                ua = ig([].push),
                uu = function(e, t) {
                    var n, r = ix(e),
                        o = 0,
                        i = [];
                    for (n in r) !i6(az, n) && i6(r, n) && ua(i, n);
                    for (; t.length > o;) i6(r, n = t[o++]) && (~ui(i, n) || ua(i, n));
                    return i
                },
                us = ["constructor", "hasOwnProperty", "isPrototypeOf", "propertyIsEnumerable", "toLocaleString", "toString", "valueOf"].concat("length", "prototype");
            a3.f = Object.getOwnPropertyNames || function(e) {
                return uu(e, us)
            };
            var uc = {};
            uc.f = Object.getOwnPropertySymbols;
            var ul = ig([].concat),
                uf = iR("Reflect", "ownKeys") || function(e) {
                    var t = a3.f(ag(e)),
                        n = uc.f;
                    return n ? ul(t, n(e)) : t
                },
                ud = /#|\.prototype\./,
                up = function(e, t) {
                    var n = uv[uh(e)];
                    return n === uy || n !== um && (iI(t) ? oy(t) : !!t)
                },
                uh = up.normalize = function(e) {
                    return String(e).replace(ud, ".").toLowerCase()
                },
                uv = up.data = {},
                um = up.NATIVE = "N",
                uy = up.POLYFILL = "P",
                ug = om.f,
                ub = function(e, t, n, r) {
                    r || (r = {});
                    var o = r.enumerable,
                        i = void 0 !== r.name ? r.name : t;
                    if (iI(n) && a4(n, i, r), r.global) o ? e[t] = n : iJ(t, n);
                    else {
                        try {
                            r.unsafe ? e[t] && (o = !0) : delete e[t]
                        } catch (e) {}
                        o ? e[t] = n : ah.f(e, t, {
                            value: n,
                            enumerable: !1,
                            configurable: !r.nonConfigurable,
                            writable: !r.nonWritable
                        })
                    }
                    return e
                },
                uw = function(e, t, n) {
                    for (var r = uf(t), o = ah.f, i = om.f, a = 0; a < r.length; a++) {
                        var u = r[a];
                        i6(e, u) || n && i6(n, u) || o(e, u, i(t, u))
                    }
                },
                uS = {},
                uE = TypeError,
                uO = function(e) {
                    var t, n;
                    this.promise = new e(function(e, r) {
                        if (void 0 !== t || void 0 !== n) throw new uE("Bad Promise constructor");
                        t = e, n = r
                    }), this.resolve = iX(t), this.reject = iX(n)
                };
            uS.f = function(e) {
                return new uO(e)
            }, ! function(e, t) {
                var n, r, o, i, a, u = e.target,
                    s = e.global,
                    c = e.stat;
                if (n = s ? ov : c ? ov[u] || iJ(u, {}) : ov[u] && ov[u].prototype)
                    for (r in t) {
                        if (i = t[r], o = e.dontCallGetSet ? (a = ug(n, r)) && a.value : n[r], !up(s ? r : u + (c ? "." : "#") + r, e.forced) && void 0 !== o) {
                            if ((void 0 === i ? "undefined" : (0, eH._)(i)) == (void 0 === o ? "undefined" : (0, eH._)(o))) continue;
                            uw(i, o)
                        }(e.sham || o && o.sham) && aN(i, "sham", !0), ub(n, r, i, e)
                    }
            }({
                target: "Promise",
                stat: !0
            }, {
                withResolvers: function() {
                    var e = uS.f(this);
                    return {
                        promise: e.promise,
                        resolve: e.resolve,
                        reject: e.reject
                    }
                }
            });
            var u_ = function(e, t) {
                    try {
                        return oi(e())
                    } catch (e) {
                        return oo(t(e))
                    }
                },
                uN = {};
            ! function(e) {
                var t = op && op.__spreadArray || function(e, t, n) {
                    if (n || 2 == arguments.length)
                        for (var r, o = 0, i = t.length; o < i; o++) !r && o in t || (r || (r = Array.prototype.slice.call(t, 0, o)), r[o] = t[o]);
                    return e.concat(r || Array.prototype.slice.call(t))
                };

                function n(e) {
                    return e
                }

                function r(e) {
                    return function() {
                        return e
                    }
                }

                function o(e, t, n, r, o, i, a, u, s) {
                    switch (arguments.length) {
                        case 1:
                            return e;
                        case 2:
                            return function() {
                                return t(e.apply(this, arguments))
                            };
                        case 3:
                            return function() {
                                return n(t(e.apply(this, arguments)))
                            };
                        case 4:
                            return function() {
                                return r(n(t(e.apply(this, arguments))))
                            };
                        case 5:
                            return function() {
                                return o(r(n(t(e.apply(this, arguments)))))
                            };
                        case 6:
                            return function() {
                                return i(o(r(n(t(e.apply(this, arguments))))))
                            };
                        case 7:
                            return function() {
                                return a(i(o(r(n(t(e.apply(this, arguments)))))))
                            };
                        case 8:
                            return function() {
                                return u(a(i(o(r(n(t(e.apply(this, arguments))))))))
                            };
                        case 9:
                            return function() {
                                return s(u(a(i(o(r(n(t(e.apply(this, arguments)))))))))
                            }
                    }
                }

                function i(e) {
                    throw Error("Called `absurd` function which should be uncallable")
                }
                Object.defineProperty(e, "__esModule", {
                    value: !0
                }), e.dual = e.getEndomorphismMonoid = e.SK = e.hole = e.constVoid = e.constUndefined = e.constNull = e.constFalse = e.constTrue = e.unsafeCoerce = e.apply = e.getRing = e.getSemiring = e.getMonoid = e.getSemigroup = e.getBooleanAlgebra = void 0, e.identity = n, e.constant = r, e.flip = function(e) {
                    return function() {
                        for (var t = [], n = 0; n < arguments.length; n++) t[n] = arguments[n];
                        return t.length > 1 ? e(t[1], t[0]) : function(n) {
                            return e(n)(t[0])
                        }
                    }
                }, e.flow = o, e.tuple = function() {
                    for (var e = [], t = 0; t < arguments.length; t++) e[t] = arguments[t];
                    return e
                }, e.increment = function(e) {
                    return e + 1
                }, e.decrement = function(e) {
                    return e - 1
                }, e.absurd = i, e.tupled = function(e) {
                    return function(t) {
                        return e.apply(void 0, t)
                    }
                }, e.untupled = function(e) {
                    return function() {
                        for (var t = [], n = 0; n < arguments.length; n++) t[n] = arguments[n];
                        return e(t)
                    }
                }, e.pipe = function(e, t, n, r, o, i, a, u, s) {
                    switch (arguments.length) {
                        case 1:
                            return e;
                        case 2:
                            return t(e);
                        case 3:
                            return n(t(e));
                        case 4:
                            return r(n(t(e)));
                        case 5:
                            return o(r(n(t(e))));
                        case 6:
                            return i(o(r(n(t(e)))));
                        case 7:
                            return a(i(o(r(n(t(e))))));
                        case 8:
                            return u(a(i(o(r(n(t(e)))))));
                        case 9:
                            return s(u(a(i(o(r(n(t(e))))))));
                        default:
                            for (var c = arguments[0], l = 1; l < arguments.length; l++) c = arguments[l](c);
                            return c
                    }
                }, e.not = function(e) {
                    return function(t) {
                        return !e(t)
                    }
                }, e.getBooleanAlgebra = function(e) {
                    return function() {
                        return {
                            meet: function(t, n) {
                                return function(r) {
                                    return e.meet(t(r), n(r))
                                }
                            },
                            join: function(t, n) {
                                return function(r) {
                                    return e.join(t(r), n(r))
                                }
                            },
                            zero: function() {
                                return e.zero
                            },
                            one: function() {
                                return e.one
                            },
                            implies: function(t, n) {
                                return function(r) {
                                    return e.implies(t(r), n(r))
                                }
                            },
                            not: function(t) {
                                return function(n) {
                                    return e.not(t(n))
                                }
                            }
                        }
                    }
                }, e.getSemigroup = function(e) {
                    return function() {
                        return {
                            concat: function(t, n) {
                                return function(r) {
                                    return e.concat(t(r), n(r))
                                }
                            }
                        }
                    }
                }, e.getMonoid = function(t) {
                    var n = (0, e.getSemigroup)(t);
                    return function() {
                        return {
                            concat: n().concat,
                            empty: function() {
                                return t.empty
                            }
                        }
                    }
                }, e.getSemiring = function(e) {
                    return {
                        add: function(t, n) {
                            return function(r) {
                                return e.add(t(r), n(r))
                            }
                        },
                        zero: function() {
                            return e.zero
                        },
                        mul: function(t, n) {
                            return function(r) {
                                return e.mul(t(r), n(r))
                            }
                        },
                        one: function() {
                            return e.one
                        }
                    }
                }, e.getRing = function(t) {
                    var n = (0, e.getSemiring)(t);
                    return {
                        add: n.add,
                        mul: n.mul,
                        one: n.one,
                        zero: n.zero,
                        sub: function(e, n) {
                            return function(r) {
                                return t.sub(e(r), n(r))
                            }
                        }
                    }
                }, e.apply = function(e) {
                    return function(t) {
                        return t(e)
                    }
                }, e.unsafeCoerce = n, e.constTrue = r(!0), e.constFalse = r(!1), e.constNull = r(null), e.constUndefined = r(void 0), e.constVoid = e.constUndefined, e.hole = i, e.SK = function(e, t) {
                    return t
                }, e.getEndomorphismMonoid = function() {
                    return {
                        concat: function(e, t) {
                            return o(e, t)
                        },
                        empty: n
                    }
                }, e.dual = function(e, n) {
                    var r = "number" == typeof e ? function(t) {
                        return t.length >= e
                    } : e;
                    return function() {
                        var e = Array.from(arguments);
                        return r(arguments) ? n.apply(this, e) : function(r) {
                            return n.apply(void 0, t([r], e, !1))
                        }
                    }
                }
            }(uN);
            var uA = function(e, t) {
                    var n, r, o, i, a = {
                        label: 0,
                        sent: function() {
                            if (1 & o[0]) throw o[1];
                            return o[1]
                        },
                        trys: [],
                        ops: []
                    };
                    return i = {
                        next: u(0),
                        throw: u(1),
                        return: u(2)
                    }, "function" == typeof Symbol && (i[Symbol.iterator] = function() {
                        return this
                    }), i;

                    function u(u) {
                        return function(s) {
                            var c = [u, s];
                            if (n) throw TypeError("Generator is already executing.");
                            for (; i && (i = 0, c[0] && (a = 0)), a;) try {
                                if (n = 1, r && (o = 2 & c[0] ? r.return : c[0] ? r.throw || ((o = r.return) && o.call(r), 0) : r.next) && !(o = o.call(r, c[1])).done) return o;
                                switch (r = 0, o && (c = [2 & c[0], o.value]), c[0]) {
                                    case 0:
                                    case 1:
                                        o = c;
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
                                        if (!(o = (o = a.trys).length > 0 && o[o.length - 1]) && (6 === c[0] || 2 === c[0])) {
                                            a = 0;
                                            continue
                                        }
                                        if (3 === c[0] && (!o || c[1] > o[0] && c[1] < o[3])) {
                                            a.label = c[1];
                                            break
                                        }
                                        if (6 === c[0] && a.label < o[1]) {
                                            a.label = o[1], o = c;
                                            break
                                        }
                                        if (o && a.label < o[2]) {
                                            a.label = o[2], a.ops.push(c);
                                            break
                                        }
                                        o[2] && a.ops.pop(), a.trys.pop();
                                        continue
                                }
                                c = t.call(e, a)
                            } catch (e) {
                                c = [6, e], r = 0
                            } finally {
                                n = o = 0
                            }
                            if (5 & c[0]) throw c[1];
                            return {
                                value: c[0] ? c[1] : void 0,
                                done: !0
                            }
                        }
                    }
                },
                ux = /\{[^{}]+\}/g;

            function uT(e, t, n) {
                if (null == t) return "";
                if ("object" == (void 0 === t ? "undefined" : (0, eH._)(t))) throw Error("Deeply-nested arrays/objects aren’t supported. Provide your own `querySerializer()` to handle these.");
                return "".concat(e, "=").concat(!0 === (null == n ? void 0 : n.allowReserved) ? t : encodeURIComponent(t))
            }

            function uI(e, t, n) {
                if (!t || "object" != (void 0 === t ? "undefined" : (0, eH._)(t))) return "";
                var r = [],
                    o = {
                        simple: ",",
                        label: ".",
                        matrix: ";"
                    } [n.style] || "&";
                if ("deepObject" !== n.style && !1 === n.explode) {
                    for (var i in t) r.push(i, !0 === n.allowReserved ? t[i] : encodeURIComponent(t[i]));
                    var a = r.join(",");
                    switch (n.style) {
                        case "form":
                            return "".concat(e, "=").concat(a);
                        case "label":
                            return ".".concat(a);
                        case "matrix":
                            return ";".concat(e, "=").concat(a);
                        default:
                            return a
                    }
                }
                for (var u in t) {
                    var s = "deepObject" === n.style ? "".concat(e, "[").concat(u, "]") : u;
                    r.push(uT(s, t[u], n))
                }
                var c = r.join(o);
                return "label" === n.style || "matrix" === n.style ? "".concat(o).concat(c) : c
            }

            function uC(e, t, n) {
                if (!Array.isArray(t)) return "";
                if (!1 === n.explode) {
                    var r = {
                            form: ",",
                            spaceDelimited: "%20",
                            pipeDelimited: "|"
                        } [n.style] || ",",
                        o = (!0 === n.allowReserved ? t : t.map(function(e) {
                            return encodeURIComponent(e)
                        })).join(r);
                    switch (n.style) {
                        case "simple":
                            return o;
                        case "label":
                            return ".".concat(o);
                        case "matrix":
                            return ";".concat(e, "=").concat(o);
                        default:
                            return "".concat(e, "=").concat(o)
                    }
                }
                var i = {
                        simple: ",",
                        label: ".",
                        matrix: ";"
                    } [n.style] || "&",
                    a = [],
                    u = !0,
                    s = !1,
                    c = void 0;
                try {
                    for (var l, f = t[Symbol.iterator](); !(u = (l = f.next()).done); u = !0) {
                        var d = l.value;
                        "simple" === n.style || "label" === n.style ? a.push(!0 === n.allowReserved ? d : encodeURIComponent(d)) : a.push(uT(e, d, n))
                    }
                } catch (e) {
                    s = !0, c = e
                } finally {
                    try {
                        u || null == f.return || f.return()
                    } finally {
                        if (s) throw c
                    }
                }
                return "label" === n.style || "matrix" === n.style ? "".concat(i).concat(a.join(i)) : a.join(i)
            }

            function uR(e) {
                return function(t) {
                    var n = [];
                    if (t && "object" == (void 0 === t ? "undefined" : (0, eH._)(t)))
                        for (var r in t) {
                            var o = t[r];
                            if (null != o)
                                if (Array.isArray(o)) {
                                    if (0 === o.length) continue;
                                    n.push(uC(r, o, nE(eX({
                                        style: "form",
                                        explode: !0
                                    }, null == e ? void 0 : e.array), {
                                        allowReserved: (null == e ? void 0 : e.allowReserved) || !1
                                    })))
                                } else "object" != (void 0 === o ? "undefined" : (0, eH._)(o)) ? n.push(uT(r, o, e)) : n.push(uI(r, o, nE(eX({
                                    style: "deepObject",
                                    explode: !0
                                }, null == e ? void 0 : e.object), {
                                    allowReserved: (null == e ? void 0 : e.allowReserved) || !1
                                })))
                        }
                    return n.join("&")
                }
            }

            function uL(e, t) {
                if ((0, eW._)(e, FormData)) return e;
                if (t) {
                    var n, r;
                    if ("application/x-www-form-urlencoded" === ((0, eW._)(t.get, Function) ? null != (n = t.get("Content-Type")) ? n : t.get("content-type") : null != (r = t["Content-Type"]) ? r : t["content-type"])) return new URLSearchParams(e).toString()
                }
                return JSON.stringify(e)
            }

            function uD() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = new Headers,
                    o = !0,
                    i = !1,
                    a = void 0;
                try {
                    for (var u, s = t[Symbol.iterator](); !(o = (u = s.next()).done); o = !0) {
                        var c = u.value;
                        if (c && "object" == (void 0 === c ? "undefined" : (0, eH._)(c))) {
                            var l = (0, eW._)(c, Headers) ? c.entries() : Object.entries(c),
                                f = !0,
                                d = !1,
                                p = void 0,
                                h = !0,
                                v = !1,
                                m = void 0;
                            try {
                                for (var y, g = l[Symbol.iterator](); !(h = (y = g.next()).done); h = !0) {
                                    var b = e0(y.value, 2),
                                        w = b[0],
                                        S = b[1];
                                    if (null === S) r.delete(w);
                                    else if (Array.isArray(S)) try {
                                        for (var E, O = S[Symbol.iterator](); !(f = (E = O.next()).done); f = !0) {
                                            var _ = E.value;
                                            r.append(w, _)
                                        }
                                    } catch (e) {
                                        d = !0, p = e
                                    } finally {
                                        try {
                                            f || null == O.return || O.return()
                                        } finally {
                                            if (d) throw p
                                        }
                                    } else void 0 !== S && r.set(w, S)
                                }
                            } catch (e) {
                                v = !0, m = e
                            } finally {
                                try {
                                    h || null == g.return || g.return()
                                } finally {
                                    if (v) throw m
                                }
                            }
                        }
                    }
                } catch (e) {
                    i = !0, a = e
                } finally {
                    try {
                        o || null == s.return || s.return()
                    } finally {
                        if (i) throw a
                    }
                }
                return r
            }

            function uP(e) {
                return e.endsWith("/") ? e.substring(0, e.length - 1) : e
            }
            var uU, uk, uM, uj, uW, uz, uV = (null == (uz = null == (uW = window.Roblox) ? void 0 : uW.Cookies) ? void 0 : uz.getBrowserTrackerId) || function() {
                    return "unknown"
                },
                uF = function(e, t) {
                    var n = function(e) {
                        var t, n, r = eX({}, e),
                            o = r.baseUrl,
                            i = void 0 === o ? "" : o,
                            a = r.Request,
                            u = void 0 === a ? globalThis.Request : a,
                            s = r.fetch,
                            c = void 0 === s ? globalThis.fetch : s,
                            l = r.querySerializer,
                            f = r.bodySerializer,
                            d = r.headers,
                            p = r.requestInitExt,
                            h = on(r, ["baseUrl", "Request", "fetch", "querySerializer", "bodySerializer", "headers", "requestInitExt"]);
                        p = "object" == (void 0 === or ? "undefined" : (0, eH._)(or)) && Number.parseInt(null == or || null == (n = or.versions) || null == (t = n.node) ? void 0 : t.substring(0, 2)) >= 18 && or.versions.undici ? p : void 0, i = uP(i);
                        var v = [];

                        function m(e, t) {
                            return tn(function() {
                                var n, r, o, a, s, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L, D, P, U, k, M, j, W, z, V, F, B, K, H, Y, G, q, X, Q, Z, $;
                                return tr(this, function(J) {
                                    switch (J.label) {
                                        case 0:
                                            var ee, et, en, er, eo, ei;
                                            for (var ea in o = (r = t || {}).baseUrl, s = void 0 === (a = r.fetch) ? c : a, r.Request, m = r.headers, g = void 0 === (y = r.params) ? {} : y, w = void 0 === (b = r.parseAs) ? "json" : b, S = r.querySerializer, O = void 0 === (E = r.bodySerializer) ? null != f ? f : uL : E, _ = r.body, N = on(r, ["baseUrl", "fetch", "Request", "headers", "params", "parseAs", "querySerializer", "bodySerializer", "body"]), A = i, o && (A = null != (n = uP(o)) ? n : i), x = "function" == typeof l ? l : uR(l), S && (x = "function" == typeof S ? S : uR(eX({}, "object" == (void 0 === l ? "undefined" : (0, eH._)(l)) ? l : {}, S))), T = void 0 === _ ? void 0 : O(_, uD(d, m, g.header)), I = uD(void 0 === T || (0, eW._)(T, FormData) ? {} : {
                                                    "Content-Type": "application/json"
                                                }, d, m, g.header), C = nE(eX({
                                                    redirect: "follow"
                                                }, h, N), {
                                                    body: T,
                                                    headers: I
                                                }), P = new u((ee = e, et = {
                                                    baseUrl: A,
                                                    params: g,
                                                    querySerializer: x
                                                }, eo = "".concat(et.baseUrl).concat(ee), (null == (er = et.params) ? void 0 : er.path) && (eo = function(e, t) {
                                                    var n = e,
                                                        r = !0,
                                                        o = !1,
                                                        i = void 0;
                                                    try {
                                                        for (var a, u, s = (null != (a = e.match(ux)) ? a : [])[Symbol.iterator](); !(r = (u = s.next()).done); r = !0) {
                                                            var c = u.value,
                                                                l = c.substring(1, c.length - 1),
                                                                f = !1,
                                                                d = "simple";
                                                            if (l.endsWith("*") && (f = !0, l = l.substring(0, l.length - 1)), l.startsWith(".") ? (d = "label", l = l.substring(1)) : l.startsWith(";") && (d = "matrix", l = l.substring(1)), t && void 0 !== t[l] && null !== t[l]) {
                                                                var p = t[l];
                                                                n = Array.isArray(p) ? n.replace(c, uC(l, p, {
                                                                    style: d,
                                                                    explode: f
                                                                })) : "object" != (void 0 === p ? "undefined" : (0, eH._)(p)) ? "matrix" !== d ? n.replace(c, "label" === d ? ".".concat(encodeURIComponent(p)) : encodeURIComponent(p)) : n.replace(c, ";".concat(uT(l, p))) : n.replace(c, uI(l, p, {
                                                                    style: d,
                                                                    explode: f
                                                                }))
                                                            }
                                                        }
                                                    } catch (e) {
                                                        o = !0, i = e
                                                    } finally {
                                                        try {
                                                            r || null == s.return || s.return()
                                                        } finally {
                                                            if (o) throw i
                                                        }
                                                    }
                                                    return n
                                                }(eo, et.params.path)), (ei = et.querySerializer(null != (en = et.params.query) ? en : {})).startsWith("?") && (ei = ei.substring(1)), ei && (eo += "?".concat(ei)), eo), C), N) ea in P || (P[ea] = N[ea]);
                                            if (!v.length) return [3, 8];
                                            R = Math.random().toString(36).slice(2, 11), L = Object.freeze({
                                                baseUrl: A,
                                                fetch: s,
                                                parseAs: w,
                                                querySerializer: x,
                                                bodySerializer: O
                                            }), U = !0, k = !1, M = void 0, J.label = 1;
                                        case 1:
                                            J.trys.push([1, 6, 7, 8]), j = v[Symbol.iterator](), J.label = 2;
                                        case 2:
                                            if (U = (W = j.next()).done) return [3, 5];
                                            if (!((z = W.value) && "object" == (void 0 === z ? "undefined" : (0, eH._)(z)) && "function" == typeof z.onRequest)) return [3, 4];
                                            return [4, z.onRequest({
                                                request: P,
                                                schemaPath: e,
                                                params: g,
                                                options: L,
                                                id: R
                                            })];
                                        case 3:
                                            if (V = J.sent()) {
                                                if (!(0, eW._)(V, u)) {
                                                    if ((0, eW._)(V, Response)) return D = V, [3, 5];
                                                    throw Error("onRequest: must return new Request() or Response() when modifying the request")
                                                }
                                                P = V
                                            }
                                            J.label = 4;
                                        case 4:
                                            return U = !0, [3, 2];
                                        case 5:
                                            return [3, 8];
                                        case 6:
                                            return F = J.sent(), k = !0, M = F, [3, 8];
                                        case 7:
                                            try {
                                                U || null == j.return || j.return()
                                            } finally {
                                                if (k) throw M
                                            }
                                            return [7];
                                        case 8:
                                            if (D) return [3, 20];
                                            J.label = 9;
                                        case 9:
                                            return J.trys.push([9, 11, , 16]), [4, s(P, p)];
                                        case 10:
                                            return D = J.sent(), [3, 16];
                                        case 11:
                                            if (B = J.sent(), !v.length) return [3, 15];
                                            K = v.length - 1, J.label = 12;
                                        case 12:
                                            if (!(K >= 0)) return [3, 15];
                                            if (!((H = v[K]) && "object" == (void 0 === H ? "undefined" : (0, eH._)(H)) && "function" == typeof H.onError)) return [3, 14];
                                            return [4, H.onError({
                                                request: P,
                                                error: B,
                                                schemaPath: e,
                                                params: g,
                                                options: L,
                                                id: R
                                            })];
                                        case 13:
                                            if (Y = J.sent()) {
                                                if ((0, eW._)(Y, Response)) return B = void 0, D = Y, [3, 15];
                                                if ((0, eW._)(Y, Error)) return B = Y, [3, 14];
                                                throw Error("onError: must return new Response() or instance of Error")
                                            }
                                            J.label = 14;
                                        case 14:
                                            return K--, [3, 12];
                                        case 15:
                                            if (B) throw B;
                                            return [3, 16];
                                        case 16:
                                            if (!v.length) return [3, 20];
                                            G = v.length - 1, J.label = 17;
                                        case 17:
                                            if (!(G >= 0)) return [3, 20];
                                            if (!((q = v[G]) && "object" == (void 0 === q ? "undefined" : (0, eH._)(q)) && "function" == typeof q.onResponse)) return [3, 19];
                                            return [4, q.onResponse({
                                                request: P,
                                                response: D,
                                                schemaPath: e,
                                                params: g,
                                                options: L,
                                                id: R
                                            })];
                                        case 18:
                                            if (X = J.sent()) {
                                                if (!(0, eW._)(X, Response)) throw Error("onResponse: must return new Response() when modifying the response");
                                                D = X
                                            }
                                            J.label = 19;
                                        case 19:
                                            return G--, [3, 17];
                                        case 20:
                                            if (204 === D.status || "HEAD" === P.method || "0" === D.headers.get("Content-Length")) return [2, D.ok ? {
                                                data: void 0,
                                                response: D
                                            } : {
                                                error: void 0,
                                                response: D
                                            }];
                                            if (!D.ok) return [3, 24];
                                            if ("stream" !== w) return [3, 21];
                                            return Q = {
                                                data: D.body,
                                                response: D
                                            }, [3, 23];
                                        case 21:
                                            return Z = {}, [4, D[w]()];
                                        case 22:
                                            Z.data = J.sent(), Z.response = D, Q = Z, J.label = 23;
                                        case 23:
                                            return [2, Q];
                                        case 24:
                                            return [4, D.text()];
                                        case 25:
                                            $ = J.sent();
                                            try {
                                                $ = JSON.parse($)
                                            } catch (e) {}
                                            return [2, {
                                                error: $,
                                                response: D
                                            }]
                                    }
                                })
                            })()
                        }
                        return {
                            request: function(e, t, n) {
                                return m(t, nE(eX({}, n), {
                                    method: e.toUpperCase()
                                }))
                            },
                            GET: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "GET"
                                }))
                            },
                            PUT: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "PUT"
                                }))
                            },
                            POST: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "POST"
                                }))
                            },
                            DELETE: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "DELETE"
                                }))
                            },
                            OPTIONS: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "OPTIONS"
                                }))
                            },
                            HEAD: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "HEAD"
                                }))
                            },
                            PATCH: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "PATCH"
                                }))
                            },
                            TRACE: function(e, t) {
                                return m(e, nE(eX({}, t), {
                                    method: "TRACE"
                                }))
                            },
                            use: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                var r = !0,
                                    o = !1,
                                    i = void 0;
                                try {
                                    for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                                        var s = a.value;
                                        if (s) {
                                            if ("object" != (void 0 === s ? "undefined" : (0, eH._)(s)) || !("onRequest" in s || "onResponse" in s || "onError" in s)) throw Error("Middleware must be an object with one of `onRequest()`, `onResponse() or `onError()`");
                                            v.push(s)
                                        }
                                    }
                                } catch (e) {
                                    o = !0, i = e
                                } finally {
                                    try {
                                        r || null == u.return || u.return()
                                    } finally {
                                        if (o) throw i
                                    }
                                }
                            },
                            eject: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                var r = !0,
                                    o = !1,
                                    i = void 0;
                                try {
                                    for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                                        var s = a.value,
                                            c = v.indexOf(s); - 1 !== c && v.splice(c, 1)
                                    }
                                } catch (e) {
                                    o = !0, i = e
                                } finally {
                                    try {
                                        r || null == u.return || u.return()
                                    } finally {
                                        if (o) throw i
                                    }
                                }
                            }
                        }
                    }({
                        baseUrl: e()
                    });
                    return ol(t) || n.use.apply(n, t.value), n
                },
                uB = function() {
                    var e, t, n, r = null != (n = null == (t = null == (e = window.Roblox) ? void 0 : e.EnvironmentUrls) ? void 0 : t.apiGatewayUrl) ? n : "NOT_FOUND";
                    return "".concat(r, "/account-security-service")
                },
                uK = uB(),
                uH = uF(function() {
                    return uK
                }, oa),
                uY = function(e) {
                    return of(void 0, [e], void 0, function(e) {
                        var t = e.name,
                            n = e.labelValues,
                            r = e.identifier,
                            o = e.withTelemetry,
                            i = e.client;
                        return od(this, function(e) {
                            var a, u;
                            switch (e.label) {
                                case 0:
                                    return o ? [4, (a = function() {
                                        return of(void 0, void 0, void 0, function() {
                                            return od(this, function(e) {
                                                return [2, (i || uH).POST("/v1/metrics/record", {
                                                    baseUrl: uB(),
                                                    body: {
                                                        identifier: r || uV(),
                                                        name: t || "rbxIndexedDBSmokeTest",
                                                        labelValues: n,
                                                        value: 1
                                                    }
                                                })]
                                            })
                                        })
                                    }, u = function() {}, function() {
                                        var e, t, n, r;
                                        return e = void 0, t = void 0, n = void 0, r = function() {
                                            return uA(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        return e.trys.push([0, 2, , 3]), [4, a().then(oi)];
                                                    case 1:
                                                        return [2, e.sent()];
                                                    case 2:
                                                        return [2, oo(u(e.sent()))];
                                                    case 3:
                                                        return [2]
                                                }
                                            })
                                        }, new(n || (n = Promise))(function(o, i) {
                                            function a(e) {
                                                try {
                                                    s(r.next(e))
                                                } catch (e) {
                                                    i(e)
                                                }
                                            }

                                            function u(e) {
                                                try {
                                                    s(r.throw(e))
                                                } catch (e) {
                                                    i(e)
                                                }
                                            }

                                            function s(e) {
                                                var t;
                                                e.done ? o(e.value) : (t = e.value, (0, eW._)(t, n) ? t : new n(function(e) {
                                                    e(t)
                                                })).then(a, u)
                                            }
                                            s((r = r.apply(e, t || [])).next())
                                        })
                                    })()] : [2];
                                case 1:
                                    return e.sent(), [2]
                            }
                        })
                    })
                },
                uG = function(e) {
                    var t, n = e.database,
                        r = e.oldVersion,
                        o = e.objectStoreName,
                        i = e.instrumentationName,
                        a = e.withTelemetry,
                        u = Promise.withResolvers(),
                        s = u.promise,
                        c = u.resolve,
                        l = u.reject;
                    switch (r) {
                        default:
                            if (n.objectStoreNames.contains(o)) {
                                uY({
                                    name: i,
                                    labelValues: {
                                        success: "true",
                                        arm: "transaction-upgrade-objstore-exists"
                                    },
                                    withTelemetry: null == a || a
                                }), c(null);
                                break
                            }
                            uN.pipe(u_(function() {
                                return n.createObjectStore(o)
                            }, function(e) {
                                var t, n = "unknownerr-create-objstore";
                                return uY({
                                    name: i,
                                    labelValues: {
                                        success: "false",
                                        arm: "transaction-upgrade-objstore-creation",
                                        error: null != (t = (0, eW._)(e, Error) && (null == e ? void 0 : e.message) || n) ? t : n
                                    },
                                    withTelemetry: null == a || a
                                }), l(Error("Could not create object store.")), oo(e)
                            }), (t = function(e) {
                                return uY({
                                    name: i,
                                    labelValues: {
                                        success: "true",
                                        arm: "transaction-upgrade-objstore-creation"
                                    },
                                    withTelemetry: null == a || a
                                }), c(e)
                            }, function(e) {
                                return "Left" === e._tag ? e : oi(t(e.right))
                            }))
                    }
                    return s
                },
                uq = function(e) {
                    var t = e.request,
                        n = e.objectStoreName,
                        r = e.upgradesHandler,
                        o = e.withTelemetry,
                        i = e.instrumentationName,
                        a = Promise.withResolvers(),
                        u = a.promise,
                        s = a.resolve,
                        c = a.reject;
                    return t.onsuccess = function(e) {
                        var t = e.target.result;
                        uY({
                            name: i,
                            labelValues: {
                                success: "true",
                                arm: "connection"
                            },
                            withTelemetry: null == o || o
                        }), s(t)
                    }, t.onerror = function(e) {
                        var t, n = e.target.error;
                        uY({
                            name: i,
                            labelValues: {
                                success: "false",
                                arm: "connection",
                                error: null != (t = null == n ? void 0 : n.message) ? t : "unknown-onerror"
                            },
                            withTelemetry: null == o || o
                        }), c(n)
                    }, t.onupgradeneeded = function(e) {
                        return of(void 0, void 0, void 0, function() {
                            var t, a;
                            return od(this, function(c) {
                                switch (c.label) {
                                    case 0:
                                        return [4, r({
                                            database: t = e.target.result,
                                            oldVersion: e.oldVersion,
                                            objectStoreName: n,
                                            instrumentationName: i,
                                            withTelemetry: o
                                        })];
                                    case 1:
                                        var l;
                                        return a = c.sent(), oc(uN.pipe(null == a ? oa : ou(a), (l = function(e) {
                                            return e.transaction.oncomplete = function() {
                                                uY({
                                                    name: i,
                                                    labelValues: {
                                                        success: "true",
                                                        arm: "connection-initial-transaction"
                                                    },
                                                    withTelemetry: null == o || o
                                                }), s(t)
                                            }, u
                                        }, function(e) {
                                            return ol(e) ? oa : ou(l(e.value))
                                        }))) || (uY({
                                            name: i,
                                            labelValues: {
                                                success: "true",
                                                arm: "connection-initial-transaction-early"
                                            },
                                            withTelemetry: null == o || o
                                        }), s(t)), [2]
                                }
                            })
                        })
                    }, t.onblocked = function(e) {
                        var t = e.target.result;
                        uY({
                            name: i,
                            labelValues: {
                                success: "true",
                                arm: "connection-blocked"
                            },
                            withTelemetry: null == o || o
                        }), t.close()
                    }, u
                },
                uX = function(e) {
                    var t = e.databaseName,
                        n = e.objectStoreName,
                        r = e.version,
                        o = e.instrumentationName,
                        i = e.withTelemetry,
                        a = indexedDB || window.indexedDB || window.mozIndexedDB || window.webkitIndexedDB || window.msIndexedDB;
                    return uN.pipe(u_(function() {
                        return uY({
                            name: o,
                            labelValues: {
                                success: "true",
                                arm: "open-connection"
                            },
                            withTelemetry: null == i || i
                        }), uq({
                            request: a.open(t, r),
                            objectStoreName: n,
                            upgradesHandler: uG,
                            instrumentationName: o,
                            withTelemetry: null == i || i
                        })
                    }, function(e) {
                        var t, n = "unknownerr-open-connection";
                        return uY({
                            name: o,
                            labelValues: {
                                success: "false",
                                arm: "open-connection",
                                error: null != (t = (0, eW._)(e, Error) && (null == e ? void 0 : e.message) || n) ? t : n
                            },
                            withTelemetry: null == i || i
                        }), e
                    }), os)
                },
                uQ = function(e) {
                    var t = e.database,
                        n = e.objectStoreName,
                        r = e.key,
                        o = e.instrumentationName,
                        i = e.withTelemetry;
                    if (!t.objectStoreNames.contains(n)) return oa;
                    var a = Promise.withResolvers(),
                        u = a.promise,
                        s = a.resolve,
                        c = t.transaction(n, "readonly");
                    return c.oncomplete = function() {
                        uY({
                            name: o,
                            labelValues: {
                                success: "true",
                                arm: "transaction-get-complete"
                            },
                            withTelemetry: null == i || i
                        })
                    }, c.objectStore(n).get(r).onsuccess = function(e) {
                        var t = e.target.result;
                        uY({
                            name: o,
                            labelValues: {
                                success: "true",
                                arm: "transaction-get"
                            },
                            withTelemetry: null == i || i
                        }), s(t)
                    }, ou(u)
                },
                uZ = function(e) {
                    var t = e.database,
                        n = e.objectStoreName,
                        r = e.key,
                        o = e.value,
                        i = e.instrumentationName,
                        a = e.withTelemetry;
                    if (!t.objectStoreNames.contains(n)) return oa;
                    var u = Promise.withResolvers(),
                        s = u.promise,
                        c = u.resolve,
                        l = t.transaction(n, "readwrite");
                    return l.oncomplete = function() {
                        uY({
                            name: i,
                            labelValues: {
                                success: "true",
                                arm: "transaction-put-complete"
                            },
                            withTelemetry: null == a || a
                        })
                    }, l.objectStore(n).put(o, r).onsuccess = function(e) {
                        var t = e.target.result;
                        uY({
                            name: i,
                            labelValues: {
                                success: "true",
                                arm: "transaction-put"
                            },
                            withTelemetry: null == a || a
                        }), c(t)
                    }, ou(s)
                },
                u$ = (uj = null != (uM = null == (uk = null == (uU = window.Roblox) ? void 0 : uU.EnvironmentUrls) ? void 0 : uk.apiGatewayUrl) ? uM : "NOT_FOUND", "".concat(uj, "/rotating-client-service"));
            uF(function() {
                return u$
            }, oa);
            var uJ = globalThis.window,
                u0 = globalThis.document,
                u1 = globalThis.navigator,
                u2 = void 0 === u0 ? void 0 : u0,
                u4 = null == (void 0 === uJ ? void 0 : uJ) || void 0 === u1 ? void 0 : u1;

            function u3(e, t, n) {
                function r(n, r) {
                    var o, i;
                    for (var u in Object.defineProperty(n, "_zod", {
                            value: null != (o = n._zod) ? o : {},
                            enumerable: !1
                        }), null != (i = n._zod).traits || (i.traits = new Set), n._zod.traits.add(e), t(n, r), a.prototype) u in n || Object.defineProperty(n, u, {
                        value: a.prototype[u].bind(n)
                    });
                    n._zod.constr = a, n._zod.def = r
                }
                var o, i = function(e) {
                    function t() {
                        return ez(this, t), eY(this, t, arguments)
                    }
                    return eq(t, e), t
                }(null != (o = null == n ? void 0 : n.Parent) ? o : Object);

                function a(e) {
                    var t = (null == n ? void 0 : n.Parent) ? new i : this;
                    r(t, e), null != (c = t._zod).deferred || (c.deferred = []);
                    var o = !0,
                        a = !1,
                        u = void 0;
                    try {
                        for (var s, c, l, f = t._zod.deferred[Symbol.iterator](); !(o = (l = f.next()).done); o = !0)(0, l.value)()
                    } catch (e) {
                        a = !0, u = e
                    } finally {
                        try {
                            o || null == f.return || f.return()
                        } finally {
                            if (a) throw u
                        }
                    }
                    return t
                }
                return Object.defineProperty(i, "name", {
                    value: e
                }), Object.defineProperty(a, "init", {
                    value: r
                }), Object.defineProperty(a, Symbol.hasInstance, {
                    value: function(t) {
                        var r, o;
                        return !!((null == n ? void 0 : n.Parent) && (0, eW._)(t, n.Parent)) || (null == t || null == (o = t._zod) || null == (r = o.traits) ? void 0 : r.has(e))
                    }
                }), Object.defineProperty(a, "name", {
                    value: e
                }), a
            }
            Object.freeze({
                status: "aborted"
            }), Symbol("zod_brand");
            var u5 = function(e) {
                    function t() {
                        return ez(this, t), eY(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
                    }
                    return eq(t, e), t
                }(e2(Error)),
                u6 = function(e) {
                    function t(e) {
                        var n;
                        return ez(this, t), (n = eY(this, t, ["Encountered unidirectional transform during encode: ".concat(e)])).name = "ZodEncodeError", n
                    }
                    return eq(t, e), t
                }(e2(Error)),
                u8 = {};

            function u7(e) {
                return e && Object.assign(u8, e), u8
            }

            function u9(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function se(e) {
                return function(e) {
                    if (Array.isArray(e)) return e$(e)
                }(e) || u9(e) || eJ(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function st(e, t) {
                return (void 0 === t ? "undefined" : (0, eH._)(t)) === "bigint" ? t.toString() : t
            }

            function sn(e) {
                return {
                    get value() {
                        var t = e();
                        return Object.defineProperty(this, "value", {
                            value: t
                        }), t
                    }
                }
            }
            var sr = Symbol("evaluating");

            function so(e, t, n) {
                var r = void 0;
                Object.defineProperty(e, t, {
                    get: function() {
                        if (r !== sr) return void 0 === r && (r = sr, r = n()), r
                    },
                    set: function(n) {
                        Object.defineProperty(e, t, {
                            value: n
                        })
                    },
                    configurable: !0
                })
            }
            var si = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
            };

            function sa(e) {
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
                return (delete e.message, "string" == typeof e.error) ? nE(eX({}, e), {
                    error: function() {
                        return e.error
                    }
                }) : e
            }

            function su(e) {
                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (!0 === e.aborted) return !0;
                for (var r = n; r < e.issues.length; r++)
                    if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
                return !1
            }

            function ss(e) {
                return "string" == typeof e ? e : null == e ? void 0 : e.message
            }

            function sc(e, t, n) {
                var r, o, i, a, u, s, c, l, f, d, p, h = nE(eX({}, e), {
                    path: null != (r = e.path) ? r : []
                });
                return e.message || (h.message = null != (o = null != (i = null != (a = null != (u = ss(null == (l = e.inst) || null == (c = l._zod.def) || null == (s = c.error) ? void 0 : s.call(c, e))) ? u : ss(null == t || null == (f = t.error) ? void 0 : f.call(t, e))) ? a : ss(null == (d = n.customError) ? void 0 : d.call(n, e))) ? i : ss(null == (p = n.localeError) ? void 0 : p.call(n, e))) ? o : "Invalid input"), delete h.inst, delete h.continue, (null == t ? void 0 : t.reportInput) || delete h.input, h
            }
            sn(function() {
                var e, t;
                if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
                try {
                    return Function(""), !0
                } catch (e) {
                    return !1
                }
            });
            var sl = function(e, t) {
                    e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                        value: e._zod,
                        enumerable: !1
                    }), Object.defineProperty(e, "issues", {
                        value: t,
                        enumerable: !1
                    }), e.message = JSON.stringify(t, st, 2), Object.defineProperty(e, "toString", {
                        value: function() {
                            return e.message
                        },
                        enumerable: !1
                    })
                },
                sf = u3("$ZodError", sl),
                sd = u3("$ZodError", sl, {
                    Parent: Error
                }),
                sp = (e = sd, function(t, n, r, o) {
                    var i = r ? Object.assign(r, {
                            async: !1
                        }) : {
                            async: !1
                        },
                        a = t._zod.run({
                            value: n,
                            issues: []
                        }, i);
                    if ((0, eW._)(a, Promise)) throw new u5;
                    if (a.issues.length) {
                        var u, s = new(null != (u = null == o ? void 0 : o.Err) ? u : e)(a.issues.map(function(e) {
                            return sc(e, i, u7())
                        }));
                        throw si(s, null == o ? void 0 : o.callee), s
                    }
                    return a.value
                }),
                sh = (t = sd, function(e, n, r, o) {
                    return tn(function() {
                        var i, a, u, s;
                        return tr(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    if (i = r ? Object.assign(r, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, a = e._zod.run({
                                            value: n,
                                            issues: []
                                        }, i), !(0, eW._)(a, Promise)) return [3, 2];
                                    return [4, a];
                                case 1:
                                    a = c.sent(), c.label = 2;
                                case 2:
                                    if (a.issues.length) throw si(s = new(null != (u = null == o ? void 0 : o.Err) ? u : t)(a.issues.map(function(e) {
                                        return sc(e, i, u7())
                                    })), null == o ? void 0 : o.callee), s;
                                    return [2, a.value]
                            }
                        })
                    })()
                }),
                sv = (r = sd, function(e, t, n) {
                    var o = n ? nE(eX({}, n), {
                            async: !1
                        }) : {
                            async: !1
                        },
                        i = e._zod.run({
                            value: t,
                            issues: []
                        }, o);
                    if ((0, eW._)(i, Promise)) throw new u5;
                    return i.issues.length ? {
                        success: !1,
                        error: new(null != r ? r : sf)(i.issues.map(function(e) {
                            return sc(e, o, u7())
                        }))
                    } : {
                        success: !0,
                        data: i.value
                    }
                }),
                sm = (o = sd, function(e, t, n) {
                    return tn(function() {
                        var r, i;
                        return tr(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    if (r = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, i = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, r), !(0, eW._)(i, Promise)) return [3, 2];
                                    return [4, i];
                                case 1:
                                    i = a.sent(), a.label = 2;
                                case 2:
                                    return [2, i.issues.length ? {
                                        success: !1,
                                        error: new o(i.issues.map(function(e) {
                                            return sc(e, r, u7())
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
            var sy = function(e) {
                    var t, n, r = e ? "[\\s\\S]{".concat(null != (t = null == e ? void 0 : e.minimum) ? t : 0, ",").concat(null != (n = null == e ? void 0 : e.maximum) ? n : "", "}") : "[\\s\\S]*";
                    return new RegExp("^".concat(r, "$"))
                },
                sg = /^(?:true|false)$/i,
                sb = u3("$ZodCheck", function(e, t) {
                    var n;
                    null != e._zod || (e._zod = {}), e._zod.def = t, null != (n = e._zod).onattach || (n.onattach = [])
                }),
                sw = u3("$ZodCheckMinLength", function(e, t) {
                    var n;
                    sb.init(e, t), null != (n = e._zod.def).when || (n.when = function(e) {
                        var t = e.value;
                        return null != t && void 0 !== t.length
                    }), e._zod.onattach.push(function(e) {
                        var n, r = null != (n = e._zod.bag.minimum) ? n : -1 / 0;
                        t.minimum > r && (e._zod.bag.minimum = t.minimum)
                    }), e._zod.check = function(n) {
                        var r = n.value;
                        if (!(r.length >= t.minimum)) {
                            var o = Array.isArray(r) ? "array" : "string" == typeof r ? "string" : "unknown";
                            n.issues.push({
                                origin: o,
                                code: "too_small",
                                minimum: t.minimum,
                                inclusive: !0,
                                input: r,
                                inst: e,
                                continue: !t.abort
                            })
                        }
                    }
                }),
                sS = u3("$ZodCheckOverwrite", function(e, t) {
                    sb.init(e, t), e._zod.check = function(e) {
                        e.value = t.tx(e.value)
                    }
                }),
                sE = {
                    major: 4,
                    minor: 1,
                    patch: 11
                },
                sO = u3("$ZodType", function(e, t) {
                    null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = sE;
                    var n, r = se(null != (u = e._zod.def.checks) ? u : []);
                    e._zod.traits.has("$ZodCheck") && r.unshift(e);
                    var o = !0,
                        i = !1,
                        a = void 0;
                    try {
                        for (var u, s, c, l = r[Symbol.iterator](); !(o = (c = l.next()).done); o = !0) {
                            var f = c.value,
                                d = !0,
                                p = !1,
                                h = void 0;
                            try {
                                for (var v, m = f._zod.onattach[Symbol.iterator](); !(d = (v = m.next()).done); d = !0)(0, v.value)(e)
                            } catch (e) {
                                p = !0, h = e
                            } finally {
                                try {
                                    d || null == m.return || m.return()
                                } finally {
                                    if (p) throw h
                                }
                            }
                        }
                    } catch (e) {
                        i = !0, a = e
                    } finally {
                        try {
                            o || null == l.return || l.return()
                        } finally {
                            if (i) throw a
                        }
                    }
                    if (0 === r.length) null != (s = e._zod).deferred || (s.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                        e._zod.run = e._zod.parse
                    });
                    else {
                        var y = function(e, t, n) {
                                var r = su(e),
                                    o = !0,
                                    i = !1,
                                    a = void 0;
                                try {
                                    for (var u, s, c = t[Symbol.iterator](); !(o = (s = c.next()).done); o = !0) ! function() {
                                        var t = s.value;
                                        if (t._zod.def.when) {
                                            if (!t._zod.def.when(e)) return
                                        } else if (r) return;
                                        var o = e.issues.length,
                                            i = t._zod.check(e);
                                        if ((0, eW._)(i, Promise) && (null == n ? void 0 : n.async) === !1) throw new u5;
                                        if (u || (0, eW._)(i, Promise)) u = (null != u ? u : Promise.resolve()).then(function() {
                                            return tn(function() {
                                                return tr(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, i];
                                                        case 1:
                                                            if (t.sent(), e.issues.length === o) return [2];
                                                            return r || (r = su(e, o)), [2]
                                                    }
                                                })
                                            })()
                                        });
                                        else {
                                            if (e.issues.length === o) return;
                                            r || (r = su(e, o))
                                        }
                                    }()
                                } catch (e) {
                                    i = !0, a = e
                                } finally {
                                    try {
                                        o || null == c.return || c.return()
                                    } finally {
                                        if (i) throw a
                                    }
                                }
                                return u ? u.then(function() {
                                    return e
                                }) : e
                            },
                            g = function(t, n, o) {
                                if (su(t)) return t.aborted = !0, t;
                                var i = y(n, r, o);
                                if ((0, eW._)(i, Promise)) {
                                    if (!1 === o.async) throw new u5;
                                    return i.then(function(t) {
                                        return e._zod.parse(t, o)
                                    })
                                }
                                return e._zod.parse(i, o)
                            };
                        e._zod.run = function(t, n) {
                            if (n.skipChecks) return e._zod.parse(t, n);
                            if ("backward" === n.direction) {
                                var o = e._zod.parse({
                                    value: t.value,
                                    issues: []
                                }, nE(eX({}, n), {
                                    skipChecks: !0
                                }));
                                return (0, eW._)(o, Promise) ? o.then(function(e) {
                                    return g(e, t, n)
                                }) : g(o, t, n)
                            }
                            var i = e._zod.parse(t, n);
                            if ((0, eW._)(i, Promise)) {
                                if (!1 === n.async) throw new u5;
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
                                var n, r = sv(e, t);
                                return r.success ? {
                                    value: r.data
                                } : {
                                    issues: null == (n = r.error) ? void 0 : n.issues
                                }
                            } catch (n) {
                                return sm(e, t).then(function(e) {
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
                s_ = u3("$ZodString", function(e, t) {
                    var n, r, o;
                    sO.init(e, t), e._zod.pattern = null != (n = se(null != (r = null == e || null == (o = e._zod.bag) ? void 0 : o.patterns) ? r : []).pop()) ? n : sy(e._zod.bag), e._zod.parse = function(n, r) {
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
                sN = u3("$ZodBoolean", function(e, t) {
                    sO.init(e, t), e._zod.pattern = sg, e._zod.parse = function(n, r) {
                        if (t.coerce) try {
                            n.value = !!n.value
                        } catch (e) {}
                        var o = n.value;
                        return "boolean" == typeof o || n.issues.push({
                            expected: "boolean",
                            code: "invalid_type",
                            input: o,
                            inst: e
                        }), n
                    }
                });

            function sA(e, t, n, r) {
                if (e.issues.length) {
                    var o;
                    (o = t.issues).push.apply(o, se(e.issues.map(function(e) {
                        return null != e.path || (e.path = []), e.path.unshift(n), e
                    })))
                }
                void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
            }
            var sx = u3("$ZodObject", function(e, t) {
                sO.init(e, t);
                var n, r = Object.getOwnPropertyDescriptor(t, "shape");
                if (!(null == r ? void 0 : r.get)) {
                    var o = t.shape;
                    Object.defineProperty(t, "shape", {
                        get: function() {
                            var e = eX({}, o);
                            return Object.defineProperty(t, "shape", {
                                value: e
                            }), e
                        }
                    })
                }
                var i = sn(function() {
                    return function(e) {
                        var t, n = Object.keys(e.shape),
                            r = !0,
                            o = !1,
                            i = void 0;
                        try {
                            for (var a, u = n[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                                var s, c, l, f, d = a.value;
                                if (!(null == (f = e.shape) || null == (l = f[d]) || null == (c = l._zod) || null == (s = c.traits) ? void 0 : s.has("$ZodType"))) throw Error('Invalid element at key "'.concat(d, '": expected a Zod schema'))
                            }
                        } catch (e) {
                            o = !0, i = e
                        } finally {
                            try {
                                r || null == u.return || u.return()
                            } finally {
                                if (o) throw i
                            }
                        }
                        var p = Object.keys(t = e.shape).filter(function(e) {
                            return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                        });
                        return nE(eX({}, e), {
                            keys: n,
                            keySet: new Set(n),
                            numKeys: n.length,
                            optionalKeys: new Set(p)
                        })
                    }(t)
                });
                so(e._zod, "propValues", function() {
                    var e = t.shape,
                        n = {};
                    for (var r in e) {
                        var o = e[r]._zod;
                        if (o.values) {
                            null != n[r] || (n[r] = new Set);
                            var i = !0,
                                a = !1,
                                u = void 0;
                            try {
                                for (var s, c, l = o.values[Symbol.iterator](); !(i = (c = l.next()).done); i = !0) {
                                    var f = c.value;
                                    n[r].add(f)
                                }
                            } catch (e) {
                                a = !0, u = e
                            } finally {
                                try {
                                    i || null == l.return || l.return()
                                } finally {
                                    if (a) throw u
                                }
                            }
                        }
                    }
                    return n
                });
                var a = t.catchall;
                e._zod.parse = function(t, r) {
                    null != n || (n = i.value);
                    var o = t.value;
                    if (!((void 0 === (d = o) ? "undefined" : (0, eH._)(d)) === "object" && null !== d && !Array.isArray(d))) return t.issues.push({
                        expected: "object",
                        code: "invalid_type",
                        input: o,
                        inst: e
                    }), t;
                    t.value = {};
                    var u = [],
                        s = n.shape,
                        c = !0,
                        l = !1,
                        f = void 0;
                    try {
                        for (var d, p, h = n.keys[Symbol.iterator](); !(c = (p = h.next()).done); c = !0) ! function() {
                            var e = p.value,
                                n = s[e]._zod.run({
                                    value: o[e],
                                    issues: []
                                }, r);
                            (0, eW._)(n, Promise) ? u.push(n.then(function(n) {
                                return sA(n, t, e, o)
                            })): sA(n, t, e, o)
                        }()
                    } catch (e) {
                        l = !0, f = e
                    } finally {
                        try {
                            c || null == h.return || h.return()
                        } finally {
                            if (l) throw f
                        }
                    }
                    return a ? function(e, t, n, r, o, i) {
                        var a = [],
                            u = o.keySet,
                            s = o.catchall._zod,
                            c = s.def.type,
                            l = !0,
                            f = !1,
                            d = void 0;
                        try {
                            for (var p, h = Object.keys(t)[Symbol.iterator](); !(l = (p = h.next()).done); l = !0) ! function() {
                                var o = p.value;
                                if (!u.has(o)) {
                                    if ("never" === c) return a.push(o);
                                    var i = s.run({
                                        value: t[o],
                                        issues: []
                                    }, r);
                                    (0, eW._)(i, Promise) ? e.push(i.then(function(e) {
                                        return sA(e, n, o, t)
                                    })): sA(i, n, o, t)
                                }
                            }()
                        } catch (e) {
                            f = !0, d = e
                        } finally {
                            try {
                                l || null == h.return || h.return()
                            } finally {
                                if (f) throw d
                            }
                        }
                        return (a.length && n.issues.push({
                            code: "unrecognized_keys",
                            keys: a,
                            input: t,
                            inst: i
                        }), e.length) ? Promise.all(e).then(function() {
                            return n
                        }) : n
                    }(u, o, t, r, i.value, e) : u.length ? Promise.all(u).then(function() {
                        return t
                    }) : t
                }
            });

            function sT(e, t, n, r) {
                var o = !0,
                    i = !1,
                    a = void 0;
                try {
                    for (var u, s = e[Symbol.iterator](); !(o = (u = s.next()).done); o = !0) {
                        var c = u.value;
                        if (0 === c.issues.length) return t.value = c.value, t
                    }
                } catch (e) {
                    i = !0, a = e
                } finally {
                    try {
                        o || null == s.return || s.return()
                    } finally {
                        if (i) throw a
                    }
                }
                var l = e.filter(function(e) {
                    return !su(e)
                });
                return 1 === l.length ? (t.value = l[0].value, l[0]) : (t.issues.push({
                    code: "invalid_union",
                    input: t.value,
                    inst: n,
                    errors: e.map(function(e) {
                        return e.issues.map(function(e) {
                            return sc(e, r, u7())
                        })
                    })
                }), t)
            }
            var sI = u3("$ZodUnion", function(e, t) {
                    sO.init(e, t), so(e._zod, "optin", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optin
                        }) ? "optional" : void 0
                    }), so(e._zod, "optout", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optout
                        }) ? "optional" : void 0
                    }), so(e._zod, "values", function() {
                        if (t.options.every(function(e) {
                                return e._zod.values
                            })) return new Set(t.options.flatMap(function(e) {
                            return Array.from(e._zod.values)
                        }))
                    }), so(e._zod, "pattern", function() {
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
                    e._zod.parse = function(o, i) {
                        if (n) return r(o, i);
                        var a = !1,
                            u = [],
                            s = !0,
                            c = !1,
                            l = void 0;
                        try {
                            for (var f, d = t.options[Symbol.iterator](); !(s = (f = d.next()).done); s = !0) {
                                var p = f.value._zod.run({
                                    value: o.value,
                                    issues: []
                                }, i);
                                if ((0, eW._)(p, Promise)) u.push(p), a = !0;
                                else {
                                    if (0 === p.issues.length) return p;
                                    u.push(p)
                                }
                            }
                        } catch (e) {
                            c = !0, l = e
                        } finally {
                            try {
                                s || null == d.return || d.return()
                            } finally {
                                if (c) throw l
                            }
                        }
                        return a ? Promise.all(u).then(function(t) {
                            return sT(t, o, e, i)
                        }) : sT(u, o, e, i)
                    }
                }),
                sC = u3("$ZodTransform", function(e, t) {
                    sO.init(e, t), e._zod.parse = function(n, r) {
                        if ("backward" === r.direction) throw new u6(e.constructor.name);
                        var o = t.transform(n.value, n);
                        if (r.async) return ((0, eW._)(o, Promise) ? o : Promise.resolve(o)).then(function(e) {
                            return n.value = e, n
                        });
                        if ((0, eW._)(o, Promise)) throw new u5;
                        return n.value = o, n
                    }
                }),
                sR = u3("$ZodCatch", function(e, t) {
                    sO.init(e, t), so(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), so(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), so(e._zod, "values", function() {
                        return t.innerType._zod.values
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) return t.innerType._zod.run(e, n);
                        var r = t.innerType._zod.run(e, n);
                        return (0, eW._)(r, Promise) ? r.then(function(r) {
                            return e.value = r.value, r.issues.length && (e.value = t.catchValue(nE(eX({}, e), {
                                error: {
                                    issues: r.issues.map(function(e) {
                                        return sc(e, n, u7())
                                    })
                                },
                                input: e.value
                            })), e.issues = []), e
                        }) : (e.value = r.value, r.issues.length && (e.value = t.catchValue(nE(eX({}, e), {
                            error: {
                                issues: r.issues.map(function(e) {
                                    return sc(e, n, u7())
                                })
                            },
                            input: e.value
                        })), e.issues = []), e)
                    }
                }),
                sL = u3("$ZodPipe", function(e, t) {
                    sO.init(e, t), so(e._zod, "values", function() {
                        return t.in._zod.values
                    }), so(e._zod, "optin", function() {
                        return t.in._zod.optin
                    }), so(e._zod, "optout", function() {
                        return t.out._zod.optout
                    }), so(e._zod, "propValues", function() {
                        return t.in._zod.propValues
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) {
                            var r = t.out._zod.run(e, n);
                            return (0, eW._)(r, Promise) ? r.then(function(e) {
                                return sD(e, t.in, n)
                            }) : sD(r, t.in, n)
                        }
                        var o = t.in._zod.run(e, n);
                        return (0, eW._)(o, Promise) ? o.then(function(e) {
                            return sD(e, t.out, n)
                        }) : sD(o, t.out, n)
                    }
                });

            function sD(e, t, n) {
                return e.issues.length ? (e.aborted = !0, e) : t._zod.run({
                    value: e.value,
                    issues: e.issues
                }, n)
            }
            var sP = u3("$ZodCodec", function(e, t) {
                sO.init(e, t), so(e._zod, "values", function() {
                    return t.in._zod.values
                }), so(e._zod, "optin", function() {
                    return t.in._zod.optin
                }), so(e._zod, "optout", function() {
                    return t.out._zod.optout
                }), so(e._zod, "propValues", function() {
                    return t.in._zod.propValues
                }), e._zod.parse = function(e, n) {
                    if ("forward" === (n.direction || "forward")) {
                        var r = t.in._zod.run(e, n);
                        return (0, eW._)(r, Promise) ? r.then(function(e) {
                            return sU(e, t, n)
                        }) : sU(r, t, n)
                    }
                    var o = t.out._zod.run(e, n);
                    return (0, eW._)(o, Promise) ? o.then(function(e) {
                        return sU(e, t, n)
                    }) : sU(o, t, n)
                }
            });

            function sU(e, t, n) {
                if (e.issues.length) return e.aborted = !0, e;
                if ("forward" === (n.direction || "forward")) {
                    var r = t.transform(e.value, e);
                    return (0, eW._)(r, Promise) ? r.then(function(r) {
                        return sk(e, r, t.out, n)
                    }) : sk(e, r, t.out, n)
                }
                var o = t.reverseTransform(e.value, e);
                return (0, eW._)(o, Promise) ? o.then(function(r) {
                    return sk(e, r, t.in, n)
                }) : sk(e, o, t.in, n)
            }

            function sk(e, t, n, r) {
                return e.issues.length ? (e.aborted = !0, e) : n._zod.run({
                    value: t,
                    issues: e.issues
                }, r)
            }

            function sM(e, t) {
                var n, r, o, i, a, u = sa(t),
                    s = null != (n = u.truthy) ? n : ["true", "1", "yes", "on", "y", "enabled"],
                    c = null != (r = u.falsy) ? r : ["false", "0", "no", "off", "n", "disabled"];
                "sensitive" !== u.case && (s = s.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }), c = c.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }));
                var l = new Set(s),
                    f = new Set(c),
                    d = null != (o = e.Codec) ? o : sP,
                    p = null != (i = e.Boolean) ? i : sN,
                    h = new d({
                        type: "pipe",
                        in: new(null != (a = e.String) ? a : s_)({
                            type: "string",
                            error: u.error
                        }),
                        out: new p({
                            type: "boolean",
                            error: u.error
                        }),
                        transform: function(e, t) {
                            var n = e;
                            return "sensitive" !== u.case && (n = n.toLowerCase()), !!l.has(n) || !f.has(n) && (t.issues.push({
                                code: "invalid_value",
                                expected: "stringbool",
                                values: se(l).concat(se(f)),
                                input: t.value,
                                inst: h,
                                continue: !1
                            }), {})
                        },
                        reverseTransform: function(e, t) {
                            return !0 === e ? s[0] || "true" : c[0] || "false"
                        },
                        error: u.error
                    });
                return h
            }
            Symbol("ZodOutput"), Symbol("ZodInput");
            var sj = u3("ZodMiniType", function(e, t) {
                    if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
                    sO.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                        return sp(e, t, n, {
                            callee: e.parse
                        })
                    }, e.safeParse = function(t, n) {
                        return sv(e, t, n)
                    }, e.parseAsync = function(t, n) {
                        return tn(function() {
                            return tr(this, function(r) {
                                return [2, sh(e, t, n, {
                                    callee: e.parseAsync
                                })]
                            })
                        })()
                    }, e.safeParseAsync = function(t, n) {
                        return tn(function() {
                            return tr(this, function(r) {
                                return [2, sm(e, t, n)]
                            })
                        })()
                    }, e.check = function() {
                        for (var n, r = arguments.length, o = Array(r), i = 0; i < r; i++) o[i] = arguments[i];
                        return e.clone(nE(eX({}, t), {
                            checks: se(null != (n = t.checks) ? n : []).concat(se(o.map(function(e) {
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
                sW = u3("ZodMiniString", function(e, t) {
                    s_.init(e, t), sj.init(e, t)
                });

            function sz(e) {
                return new sW(eX({
                    type: "string"
                }, sa(e)))
            }
            var sV = u3("ZodMiniBoolean", function(e, t) {
                    sN.init(e, t), sj.init(e, t)
                }),
                sF = u3("ZodMiniObject", function(e, t) {
                    sx.init(e, t), sj.init(e, t), so(e, "shape", function() {
                        return t.shape
                    })
                }),
                sB = u3("ZodMiniUnion", function(e, t) {
                    sI.init(e, t), sj.init(e, t)
                }),
                sK = u3("ZodMiniTransform", function(e, t) {
                    sC.init(e, t), sj.init(e, t)
                });

            function sH(e) {
                return new sK({
                    type: "transform",
                    transform: e
                })
            }
            var sY = u3("ZodMiniCatch", function(e, t) {
                sR.init(e, t), sj.init(e, t)
            });

            function sG(e, t) {
                return new sY({
                    type: "catch",
                    innerType: e,
                    catchValue: "function" == typeof t ? t : function() {
                        return t
                    }
                })
            }
            var sq = u3("ZodMiniPipe", function(e, t) {
                sL.init(e, t), sj.init(e, t)
            });

            function sX(e, t) {
                return new sq({
                    type: "pipe",
                    in: e,
                    out: t
                })
            }
            var sQ = u3("ZodMiniCodec", function(e, t) {
                    sq.init(e, t), sP.init(e, t)
                }),
                sZ = ["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"];
            sZ.map(function(e) {
                return [e.toLowerCase(), e]
            });
            var s$ = sG((a = [new sV(eX({
                    type: "boolean"
                }, sa(void 0))), function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return sM.apply(void 0, [{
                        Codec: sQ,
                        Boolean: sV,
                        String: sW
                    }].concat(se(t)))
                }({
                    truthy: ["true"],
                    falsy: ["false"]
                })], new sB(eX({
                    type: "union",
                    options: a
                }, sa(void 0)))), !1),
                sJ = function(e, t) {
                    var n = new Map(e.map(function(e) {
                        return [e.toLowerCase(), e]
                    }));
                    return sX(sG(sz().check(new sS({
                        check: "overwrite",
                        tx: function(e) {
                            return e.toLowerCase()
                        }
                    })), t.toLowerCase()), sH(function(e) {
                        var r;
                        return null != (r = n.get(e)) ? r : t
                    }))
                },
                s0 = {
                    isUwpApp: "isUWPApp",
                    isPcgdkApp: "isPcGdkApp"
                },
                s1 = new sF(eX({
                    type: "object",
                    shape: {
                        browser: sJ(["chrome", "edge", "firefox", "safari", "unknown"], "unknown"),
                        operatingSystem: sJ(["ios", "android", "osx", "windows", "windowsPhone", "xboxOne", "xboxOneSTx", "playStation", "chromeOS", "unknown"], "unknown"),
                        deviceType: sJ(["computer", "tablet", "phone", "console", "vr", "unknown"], "unknown"),
                        appType: sJ(sZ, "unknown"),
                        isInApp: s$,
                        isDesktop: s$,
                        isPhone: s$,
                        isTablet: s$,
                        isConsole: s$,
                        isAndroidApp: s$,
                        isIosApp: s$,
                        isUWPApp: s$,
                        isXboxApp: s$,
                        isAmazonApp: s$,
                        isWin32App: s$,
                        isStudio: s$,
                        isIosDevice: s$,
                        isAndroidDevice: s$,
                        isUniversalApp: s$,
                        isChromeOs: s$,
                        isSamsungGalaxyStoreApp: s$,
                        isPcGdkApp: s$,
                        isMac: s$,
                        isWindows: s$
                    }
                }, sa(void 0))),
                s2 = Object.assign(sX(sH(function(e) {
                    if (!((void 0 === e ? "undefined" : (0, eH._)(e)) === "object" && null != e && !Array.isArray(e))) return e;
                    var t = eX({}, e),
                        n = !0,
                        r = !1,
                        o = void 0;
                    try {
                        for (var i, a = Object.entries(s0)[Symbol.iterator](); !(n = (i = a.next()).done); n = !0) {
                            var u = e0(i.value, 2),
                                s = u[0],
                                c = u[1];
                            void 0 === t[c] && void 0 !== t[s] && (t[c] = t[s])
                        }
                    } catch (e) {
                        r = !0, o = e
                    } finally {
                        try {
                            n || null == a.return || a.return()
                        } finally {
                            if (r) throw o
                        }
                    }
                    return t
                }), s1), {
                    shape: s1.shape
                }),
                s4 = {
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
                s3 = function() {
                    if (null == u2) return s4;
                    var e = u2.querySelector('meta[name="device-meta"]');
                    if (null != e) {
                        var t, n, r = s2.safeParse(e.dataset);
                        if (r.success) return nE(eX({}, r.data), {
                            browser: "unknown" === r.data.browser ? (t = null != (n = null == u4 ? void 0 : u4.userAgent) ? n : "", /Firefox\/|FxiOS\//i.test(t) ? "firefox" : /Edg(?:e|A|iOS)?\//i.test(t) ? "edge" : /Chrome\/|CriOS\//i.test(t) ? "chrome" : /Safari\//i.test(t) ? "safari" : "unknown") : r.data.browser
                        })
                    }
                    return s4
                },
                s5 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                s6 = {
                    isSecureAuthenticationIntentEnabled: !0,
                    isBoundAuthTokenEnabled: !0,
                    boundAuthTokenWhitelist: "",
                    boundAuthTokenExemptlist: '{"Exemptlist":[]}',
                    hbaIndexedDBVersion: 1,
                    batEventSampleRate: 500
                },
                s8 = nE(eX({}, s6), {
                    hbaIndexedDBName: "hbaDB",
                    hbaIndexedDBObjStoreName: "hbaObjectStore",
                    hbaIndexedDBKeyName: "hba_keys"
                }),
                s7 = nE(eX({}, s6), {
                    hbaIndexedDBName: "hbaDb-Test",
                    hbaIndexedDBObjStoreName: "hbaObjStore-Test",
                    hbaIndexedDBKeyName: "hba-keys"
                }),
                s9 = function() {
                    if ("u" < typeof document) return null;
                    var e, t, n, r, o, i, a, u, s, c = document.querySelector('meta[name="hardware-backed-authentication-data"]');
                    if (null == c) return null;
                    var l = c.dataset;
                    return {
                        isBoundAuthTokenEnabled: "true" === l.isBoundAuthTokenEnabled,
                        boundAuthTokenWhitelist: null != (e = l.boundAuthTokenWhitelist) ? e : "",
                        boundAuthTokenExemptlist: null != (t = l.boundAuthTokenExemptlist) ? t : "",
                        hbaIndexedDBName: null != (n = l.hbaIndexedDbName) ? n : "",
                        hbaIndexedDBObjStoreName: null != (r = l.hbaIndexedDbObjStoreName) ? r : "",
                        hbaIndexedDBKeyName: null != (o = l.hbaIndexedDbKeyName) ? o : "",
                        hbaIndexedDBVersion: null != (i = s5(null != (a = l.hbaIndexedDbVersion) ? a : "")) ? i : 1,
                        batEventSampleRate: null != (u = s5(null != (s = l.batEventSampleRate) ? s : "")) ? u : 0,
                        isSecureAuthenticationIntentEnabled: "true" === l.isSecureAuthenticationIntentEnabled
                    }
                },
                ce = function() {
                    var e;
                    return null != (e = s9()) ? e : "roblox.com" === th().domain ? s8 : s7
                };
            new TextEncoder, new TextDecoder;
            var ct = {
                    name: "ECDSA",
                    namedCurve: "P-256"
                },
                cn = {
                    name: "ECDSA",
                    hash: {
                        name: "SHA-256"
                    }
                },
                cr = function(e) {
                    for (var t = new Uint8Array(e.length), n = 0; n < e.length; n += 1) t[n] = e.charCodeAt(n);
                    return t.buffer
                },
                co = function(e) {
                    return btoa(Array.from(new Uint8Array(e), function(e) {
                        return String.fromCodePoint(e)
                    }).join(""))
                },
                ci = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : F;
                    return tn(function() {
                        var t;
                        return tr(this, function(n) {
                            try {
                                return t = indexedDB.deleteDatabase(e), [2, new Promise(function(e, n) {
                                    t.onerror = function() {
                                        n(t.error)
                                    }, t.onblocked = function() {
                                        n(Error("IndexedDB delete blocked by an open connection"))
                                    }, t.onsuccess = function() {
                                        e()
                                    }
                                })]
                            } catch (e) {
                                return console.warn("delete crypto db error: ", e), [2, {}]
                            }
                        })
                    })()
                };

            function ca(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function cu(e, t, n) {
                return t && ca(e.prototype, t), n && ca(e, n), e
            }
            var cs = function e() {
                    var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                        baseUrl: ""
                    };
                    ez(this, e), eV(this, "configuration", void 0), eV(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                },
                cc = function() {
                    function e() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : new cs;
                        ez(this, e), eV(this, "configuration", void 0), eV(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                    }
                    return cu(e, [{
                        key: "sendEvent",
                        value: function(e) {
                            var t = e.localTime,
                                n = e.target,
                                r = e.eventType,
                                o = e.context,
                                i = e.additionalProperties,
                                a = e.currentUrl,
                                u = e.guestId,
                                s = e.sessionId,
                                c = t.toISOString(),
                                l = new URL("".concat(this.baseUrl, "/pe"));
                            return l.searchParams.append("t", n), l.searchParams.append("evt", r), l.searchParams.append("ctx", o), l.searchParams.append("lt", c), l.searchParams.append("url", a || window.location.href), void 0 !== u && l.searchParams.append("gid", u), void 0 !== s && l.searchParams.append("sid", s), void 0 !== i && Object.keys(i).forEach(function(e) {
                                var t;
                                l.searchParams.append(e, (null != (t = i[e]) ? t : "").toString())
                            }), fetch(l.href, {
                                credentials: "same-origin"
                            })
                        }
                    }, {
                        key: "sendEventViaImg",
                        value: function(e, t) {
                            var n = this.buildEventUrl(e),
                                r = new Image;
                            return r.src = n.href, r.onload = function() {
                                void 0 !== t && t(!0)
                            }, r.onerror = function() {
                                void 0 !== t && t(!1)
                            }, r
                        }
                    }, {
                        key: "sendEventViaFetch",
                        value: function(e, t) {
                            return tn(function() {
                                var n;
                                return tr(this, function(r) {
                                    switch (r.label) {
                                        case 0:
                                            return [4, fetch(this.buildEventUrl(e).href, {
                                                mode: "cors",
                                                credentials: "include",
                                                keepalive: !0
                                            }).then(function(e) {
                                                return e.ok
                                            }, function() {
                                                return !1
                                            })];
                                        case 1:
                                            return n = r.sent(), null == t || t(n), [2]
                                    }
                                })
                            }).call(this)
                        }
                    }, {
                        key: "buildEventUrl",
                        value: function(e) {
                            var t = e.localTime,
                                n = e.target,
                                r = e.eventType,
                                o = e.context,
                                i = e.additionalProperties,
                                a = e.currentUrl,
                                u = e.guestId,
                                s = e.sessionId,
                                c = t.toISOString(),
                                l = new URL("".concat(this.baseUrl, "/e.png"));
                            return l.searchParams.append("t", n), l.searchParams.append("evt", r), l.searchParams.append("ctx", o), l.searchParams.append("lt", c), l.searchParams.append("url", a || window.location.href), void 0 !== u && l.searchParams.append("gid", u), void 0 !== s && l.searchParams.append("sid", s), void 0 !== i && Object.keys(i).forEach(function(e) {
                                var t;
                                l.searchParams.append(e, (null != (t = i[e]) ? t : "").toString())
                            }), l
                        }
                    }]), e
                }(),
                cl = null,
                cf = function(e, t) {
                    "u" > typeof window && (null != cl || (cl = new cc(new cs({
                        baseUrl: "https://ecsv2.".concat(th().domain, "/www")
                    }))), cl).sendEventViaImg({
                        target: "www",
                        localTime: new Date,
                        eventType: e,
                        context: "hba",
                        additionalProperties: t
                    })
                },
                cd = function() {
                    cf("saiCreated", {})
                },
                cp = function(e) {
                    cf("saiMissing", {
                        messageRaw: e.message
                    })
                };
            n(848);
            var ch = function() {
                    function e(t) {
                        ez(this, e), eV(this, "value", void 0), this.value = t
                    }
                    return cu(e, [{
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
                            return cm.fromResult(this.cast())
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
                cv = function() {
                    function e(t) {
                        ez(this, e), eV(this, "error", void 0), this.error = t
                    }
                    return cu(e, [{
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
                            return cm.fromResult(this.cast())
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
            (B || (B = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new ch(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var cm = function() {
                function e(t) {
                    ez(this, e), eV(this, "promise", void 0), this.promise = t
                }
                return cu(e, [{
                    key: "map",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return tn(function() {
                                var n, r;
                                return tr(this, function(o) {
                                    switch (o.label) {
                                        case 0:
                                            if (!e.isOk()) return [3, 2];
                                            return r = ch.bind, [4, t(e.value)];
                                        case 1:
                                            return n = new(r.apply(ch, [void 0, o.sent()])), [3, 3];
                                        case 2:
                                            n = e.cast(), o.label = 3;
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
                            return tn(function() {
                                var n, r;
                                return tr(this, function(o) {
                                    switch (o.label) {
                                        case 0:
                                            if (!e.isErr()) return [3, 2];
                                            return r = cv.bind, [4, t(e.error)];
                                        case 1:
                                            return n = new(r.apply(cv, [void 0, o.sent()])), [3, 3];
                                        case 2:
                                            n = e.cast(), o.label = 3;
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
                            return (0, eW._)(r, e) ? r.promise : r
                        }))
                    }
                }, {
                    key: "orElse",
                    value: function(t) {
                        return new e(this.promise.then(function(n) {
                            if (n.isOk()) return n.cast();
                            var r = t(n.error);
                            return (0, eW._)(r, e) ? r.promise : r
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
                            return new ch(e)
                        }).catch(function(e) {
                            return new cv(n(e))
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
                        return (0, eW._)(t, e) ? t : (0, eW._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                    }
                }, {
                    key: "fn",
                    value: function(t) {
                        return function() {
                            for (var n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                            return e.fromPromiseResult(t.apply(void 0, se(r)))
                        }
                    }
                }, {
                    key: "all",
                    value: function(t) {
                        return new e(Promise.all(t).then(B.all))
                    }
                }]), e
            }();
            e2(Error);
            var cy = function(e) {
                    function t(e) {
                        var n;
                        return ez(this, t), eV(n = eY(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return eq(t, e), t
                }(e2(Error)),
                cg = function(e, t) {
                    try {
                        var n;
                        return n = JSON.stringify(e, void 0, t), new ch(n)
                    } catch (e) {
                        return new cv(new cy(e))
                    }
                },
                cb = function(e) {
                    return null != e && (void 0 === e ? "undefined" : (0, eH._)(e)) === "object" && "message" in e && "string" == typeof e.message ? e : cg(e).map(function(e) {
                        return Error(e)
                    }).getOrElse(function() {
                        return Error(String(e))
                    })
                },
                cw = null,
                cS = "saiIndexedDb",
                cE = function(e) {
                    var t = e.hbaIndexedDBName,
                        n = e.hbaIndexedDBObjStoreName,
                        r = e.hbaIndexedDBKeyName,
                        o = e.hbaIndexedDBVersion;
                    return tn(function() {
                        var e, i, a, u, s, c, l, f, d, p, h;
                        return tr(this, function(v) {
                            switch (v.label) {
                                case 0:
                                    if (rR(i = (e = function(e) {
                                            return rC(function() {
                                                return {
                                                    message: e
                                                }
                                            })(uX({
                                                databaseName: t,
                                                objectStoreName: n,
                                                version: o,
                                                instrumentationName: cS
                                            }))
                                        })("IndexedDBUnavailable"))) return [2, ry(i.left)];
                                    return [4, i.right];
                                case 1:
                                    if (u = (a = v.sent()).objectStoreNames.contains(n)) return [3, 3];
                                    return a.close(), [4, ci(t)];
                                case 2:
                                    v.sent(), v.label = 3;
                                case 3:
                                    var m, y;
                                    if (rR(s = (m = function() {
                                            return e("ObjectStoreRecoveryFailed")
                                        }, y = function() {
                                            return rg(Promise.resolve(a))
                                        }, function(e) {
                                            return e ? y() : m()
                                        })(u))) return [2, ry(s.left)];
                                    return [4, s.right];
                                case 4:
                                    if (ot(l = uQ({
                                            database: c = v.sent(),
                                            objectStoreName: n,
                                            key: r,
                                            instrumentationName: cS
                                        }))) return [2, ry({
                                        message: "ObjectStoreMissingEvenAfterRecovery"
                                    })];
                                    return [4, l.value];
                                case 5:
                                    if (null != (f = v.sent())) return [2, rg(f)];
                                    return [4, rq(function() {
                                        return tn(function() {
                                            return tr(this, function(e) {
                                                return [2, crypto.subtle.generateKey(ct, !1, ["sign"])]
                                            })
                                        })()
                                    }, function(e) {
                                        return e
                                    })()];
                                case 6:
                                    if (rR(d = v.sent())) return [2, ry({
                                        message: "NewSigningKeyGenerationFailed"
                                    })];
                                    if (h = ot(p = uZ({
                                            database: c,
                                            objectStoreName: n,
                                            key: r,
                                            value: d.right,
                                            instrumentationName: cS
                                        }))) return [3, 8];
                                    return [4, p.value];
                                case 7:
                                    h = !v.sent(), v.label = 8;
                                case 8:
                                    if (h) return [2, ry({
                                        message: "NewSigningKeyPersistenceFailed"
                                    })];
                                    return [2, d]
                            }
                        })
                    })()
                },
                cO = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : (null != cw || (cw = ce()), cw);
                    return tn(function() {
                        var t, n, r, o, i, a, u;
                        return tr(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    if (s.trys.push([0, 5, , 6]), !e.isSecureAuthenticationIntentEnabled || s3().isInApp) return [2, null];
                                    return [4, rq(function() {
                                        return tn(function() {
                                            var e;
                                            return tr(this, function(t) {
                                                switch (t.label) {
                                                    case 0:
                                                        return e = e3.Url.parse("".concat(th().apiGatewayUrl, "/hba-service/v1/getServerNonce")).getOrThrow(), [4, e4.get(e, sz().check(new sw(nE(eX({
                                                            check: "min_length"
                                                        }, sa(void 0)), {
                                                            minimum: 1
                                                        }))), {
                                                            credentials: "include"
                                                        })];
                                                    case 1:
                                                        return [2, t.sent().getOrThrow()]
                                                }
                                            })
                                        })()
                                    }, function(e) {
                                        return e
                                    })()];
                                case 1:
                                    if (rR(t = s.sent())) return console.warn("No hba server nonce available."), cp({
                                        message: "NonceUnavailable"
                                    }), [2, null];
                                    return [4, cE(e)];
                                case 2:
                                    if (rR(n = s.sent())) return cp(n.left), [2, null];
                                    return [4, rq(function() {
                                        var e;
                                        return e = n.right.publicKey, tn(function() {
                                            return tr(this, function(t) {
                                                switch (t.label) {
                                                    case 0:
                                                        return [4, crypto.subtle.exportKey("spki", e)];
                                                    case 1:
                                                        return [2, co(t.sent())]
                                                }
                                            })
                                        })()
                                    }, function(e) {
                                        return e
                                    })()];
                                case 3:
                                    var c;
                                    if (rR(r = s.sent())) return cp({
                                        message: "ExportClientKeyFailed"
                                    }), [2, null];
                                    return o = Math.floor(Date.now() / 1e3), i = [r.right, o, t.right].join("|"), [4, (c = n.right.privateKey, tn(function() {
                                        return tr(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return [4, crypto.subtle.sign(cn, c, cr(i))];
                                                case 1:
                                                    return [2, co(e.sent())]
                                            }
                                        })
                                    })())];
                                case 4:
                                    return a = s.sent(), u = {
                                        clientPublicKey: r.right,
                                        clientEpochTimestamp: o,
                                        serverNonce: t.right,
                                        saiSignature: a
                                    }, cd(), [2, u];
                                case 5:
                                    return cp({
                                        message: cb(s.sent()).message
                                    }), [2, null];
                                case 6:
                                    return [2]
                            }
                        })
                    })()
                },
                c_ = {
                    isBoundAuthTokenEnabled: "true" === (h = null != (u = null == (p = document.querySelector('meta[name="hardware-backed-authentication-data"]')) ? void 0 : p.dataset) ? u : {}).isBoundAuthTokenEnabled,
                    boundAuthTokenWhitelist: null != (s = h.boundAuthTokenWhitelist) ? s : "",
                    boundAuthTokenExemptlist: null != (c = h.boundAuthTokenExemptlist) ? c : "",
                    hbaIndexedDBName: null != (l = h.hbaIndexedDbName) ? l : "",
                    hbaIndexedDBObjStoreName: null != (f = h.hbaIndexedDbObjStoreName) ? f : "",
                    hbaIndexedDBKeyName: null != (d = h.hbaIndexedDbKeyName) ? d : "",
                    hbaIndexedDBVersion: null != h.hbaIndexedDbVersion ? parseInt(h.hbaIndexedDbVersion, 10) : 1,
                    batEventSampleRate: null != h.batEventSampleRate ? parseInt(h.batEventSampleRate, 10) : 0,
                    isSecureAuthenticationIntentEnabled: "true" === h.isSecureAuthenticationIntentEnabled
                },
                cN = function() {
                    return cO(c_)
                },
                cA = "URL_NOT_FOUND",
                cx = null != (K = th().twoStepVerificationApi) ? K : cA,
                cT = null != (H = th().economyApi) ? H : cA,
                cI = null != (Y = th().tradesApi) ? Y : cA,
                cC = ((v = {})[v.UNKNOWN = 0] = "UNKNOWN", v[v.INVALID_CHALLENGE_ID = 1] = "INVALID_CHALLENGE_ID", v[v.INVALID_USER_ID = 2] = "INVALID_USER_ID", v[v.INVALID_EMAIL = 3] = "INVALID_EMAIL", v[v.INVALID_PASSWORD = 4] = "INVALID_PASSWORD", v[v.TOO_MANY_REQUESTS = 5] = "TOO_MANY_REQUESTS", v[v.PIN_LOCKED = 6] = "PIN_LOCKED", v[v.FEATURE_DISABLED = 7] = "FEATURE_DISABLED", v[v.NOT_ALLOWED = 8] = "NOT_ALLOWED", v[v.INVALID_CONFIGURATION = 9] = "INVALID_CONFIGURATION", v[v.INVALID_CODE = 10] = "INVALID_CODE", v[v.CONFIGURATION_ALREADY_ENABLED = 11] = "CONFIGURATION_ALREADY_ENABLED", v[v.INVALID_SETUP_TOKEN = 12] = "INVALID_SETUP_TOKEN", v[v.REAUTHENTICATION_REQUIRED = 13] = "REAUTHENTICATION_REQUIRED", v[v.INVALID_PHONE_NUMBER = 15] = "INVALID_PHONE_NUMBER", v[v.EXCEEDED_REGISTERED_KEYS_LIMIT = 16] = "EXCEEDED_REGISTERED_KEYS_LIMIT", v[v.INVALID_CREDENTIAL_NICKNAME = 17] = "INVALID_CREDENTIAL_NICKNAME", v[v.AUTHENTICATOR_CODE_ALREADY_USED = 18] = "AUTHENTICATOR_CODE_ALREADY_USED", v[v.CHALLENGE_DENIED = 19] = "CHALLENGE_DENIED", v[v.CROSS_DEVICE_DIALOG_EXPIRED = 20] = "CROSS_DEVICE_DIALOG_EXPIRED", v),
                cR = {
                    url: "".concat(cx, "/v1/metadata"),
                    withCredentials: !0,
                    timeout: 1e4
                },
                cL = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/spend-friction/two-step-verification/status"),
                    timeout: 1e4
                },
                cD = {
                    withCredentials: !0,
                    url: "".concat(cI, "/v1/trade-friction/two-step-verification/status"),
                    timeout: 1e4
                },
                cP = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/resale-friction/two-step-verification/status"),
                    timeout: 1e4
                },
                cU = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/spend-friction/two-step-verification/generate"),
                    timeout: 1e4
                },
                ck = {
                    withCredentials: !0,
                    url: "".concat(cI, "/v1/trade-friction/two-step-verification/generate"),
                    timeout: 1e4
                },
                cM = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/resale-friction/two-step-verification/generate"),
                    timeout: 1e4
                },
                cj = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/spend-friction/two-step-verification/redeem"),
                    timeout: 1e4
                },
                cW = {
                    withCredentials: !0,
                    url: "".concat(cI, "/v1/trade-friction/two-step-verification/redeem"),
                    timeout: 1e4
                },
                cz = {
                    withCredentials: !0,
                    url: "".concat(cT, "/v2/resale-friction/two-step-verification/redeem"),
                    timeout: 1e4
                },
                cV = function(e) {
                    return tf(te.get(cR, e || {}), cC)
                },
                cF = function(e, t) {
                    return tf(te.get({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration"),
                        timeout: 1e4
                    }, t || {}), cC)
                },
                cB = function(e) {
                    return tn(function() {
                        var t, n, r;
                        return tr(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = te.post, n = [{
                                        withCredentials: !0,
                                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/email/enable"),
                                        timeout: 1e4
                                    }], r = {}, [4, cN()];
                                case 1:
                                    return [2, tf.apply(void 0, [t.apply(te, n.concat([(r.secureAuthenticationIntent = o.sent(), r)])), cC])]
                            }
                        })
                    })()
                },
                cK = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/email/send-code"),
                        timeout: 1e4
                    }, t), cC)
                },
                cH = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/email/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                cY = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/email/disable"),
                        timeout: 1e4
                    }, {}), cC)
                },
                cG = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/authenticator/enable"),
                        timeout: 1e4
                    }, {}), cC)
                },
                cq = function(e, t, n) {
                    return tn(function() {
                        var r, o, i;
                        return tr(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return r = te.post, o = [{
                                        withCredentials: !0,
                                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/authenticator/enable-verify"),
                                        timeout: 1e4
                                    }], i = {
                                        setupToken: t,
                                        code: n
                                    }, [4, cN()];
                                case 1:
                                    return [2, tf.apply(void 0, [r.apply(te, o.concat([(i.secureAuthenticationIntent = a.sent(), i)])), cC])]
                            }
                        })
                    })()
                },
                cX = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/authenticator/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                cQ = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/authenticator/disable"),
                        timeout: 1e4
                    }, {}), cC)
                },
                cZ = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/recovery-codes/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                c$ = function(e) {
                    return tf(te.get({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/recovery-codes"),
                        timeout: 1e4
                    }), cC)
                },
                cJ = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/recovery-codes/clear"),
                        timeout: 1e4
                    }, {}), cC)
                },
                c0 = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/recovery-codes/regenerate"),
                        timeout: 1e4
                    }, {
                        password: "password"
                    }), cC)
                },
                c1 = function(e) {
                    return tn(function() {
                        var t, n, r;
                        return tr(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = te.post, n = [{
                                        withCredentials: !0,
                                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/sms/enable"),
                                        timeout: 1e4
                                    }], r = {}, [4, cN()];
                                case 1:
                                    return [2, tf.apply(void 0, [t.apply(te, n.concat([(r.secureAuthenticationIntent = o.sent(), r)])), cC])]
                            }
                        })
                    })()
                },
                c2 = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/sms/send-code"),
                        timeout: 1e4
                    }, t), cC)
                },
                c4 = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/sms/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                c3 = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/sms/disable"),
                        timeout: 1e4
                    }, {}), cC)
                },
                c5 = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/security-key/enable"),
                        timeout: 1e4
                    }, {}), cC, function(e) {
                        return {
                            creationOptions: JSON.parse(e.creationOptions),
                            sessionId: e.sessionId
                        }
                    })
                },
                c6 = function(e, t, n, r) {
                    return tn(function() {
                        var o, i, a;
                        return tr(this, function(u) {
                            switch (u.label) {
                                case 0:
                                    return o = te.post, i = [{
                                        withCredentials: !0,
                                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/security-key/enable-verify"),
                                        timeout: 1e4
                                    }], a = {
                                        sessionId: t,
                                        credentialNickname: n,
                                        attestationResponse: r
                                    }, [4, cN()];
                                case 1:
                                    return [2, tf.apply(void 0, [o.apply(te, i.concat([(a.secureAuthenticationIntent = u.sent(), a)])), cC])]
                            }
                        })
                    })()
                },
                c8 = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/security-key/verify-start"),
                        timeout: 1e4
                    }, t), cC)
                },
                c7 = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/security-key/verify-finish"),
                        timeout: 1e4
                    }, t), cC)
                },
                c9 = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/security-key/disable"),
                        timeout: 1e4
                    }, {
                        credentialIDs: t
                    }), cC)
                },
                le = function(e, t, n) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/security-key/rename"),
                        timeout: 1e4
                    }, {
                        credentialID: t,
                        newNickname: n
                    }), cC)
                },
                lt = function(e) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/configuration/security-key/list"),
                        timeout: 1e4
                    }, {}), cC)
                },
                ln = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/passkey/verify-start"),
                        timeout: 1e4
                    }, t), cC)
                },
                lr = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/passkey/verify-finish"),
                        timeout: 1e4
                    }, t), cC)
                },
                lo = function() {
                    return tf(te.get(cL, {}), cC)
                },
                li = function() {
                    return tf(te.get(cD, {}), cC)
                },
                la = function() {
                    return tf(te.get(cP, {}), cC)
                },
                lu = function() {
                    return tf(te.post(cU, {}), cC)
                },
                ls = function() {
                    return tf(te.post(ck, {}), cC)
                },
                lc = function() {
                    return tf(te.post(cM, {}), cC)
                },
                ll = function(e, t) {
                    return tf(te.post(cj, {
                        challengeToken: e,
                        verificationToken: t
                    }), cC)
                },
                lf = function(e, t) {
                    return tf(te.post(cW, {
                        challengeToken: e,
                        verificationToken: t
                    }), cC)
                },
                ld = function(e, t) {
                    return tf(te.post(cz, {
                        challengeToken: e,
                        verificationToken: t
                    }), cC)
                },
                lp = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/cross-device/retry"),
                        timeout: 1e4
                    }, t), cC)
                },
                lh = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/cross-device/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                lv = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/cross-device/retract"),
                        timeout: 1e4
                    }, t), cC)
                },
                lm = function(e, t) {
                    return tf(te.post({
                        withCredentials: !0,
                        url: "".concat(cx, "/v1/users/").concat(e, "/challenges/password/verify"),
                        timeout: 1e4
                    }, t), cC)
                },
                ly = window.Roblox["core-scripts"].guac,
                lg = ((m = {})[m.INTERNAL_ERROR = 9] = "INTERNAL_ERROR", m),
                lb = function() {
                    return tn(function() {
                        var e;
                        return tr(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return t.trys.push([0, 2, , 3]), [4, (0, ly.callBehaviour)("account-settings-ui")];
                                case 1:
                                    return [2, {
                                        isError: !1,
                                        value: t.sent()
                                    }];
                                case 2:
                                    return e = t.sent(), [2, {
                                        isError: !0,
                                        error: lg.INTERNAL_ERROR,
                                        errorRaw: e,
                                        errorStatusCode: null
                                    }];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                lw = null != (G = th().authApi) ? G : "URL_NOT_FOUND",
                lS = ((y = {})[y.UNKNOWN = 0] = "UNKNOWN", y),
                lE = {
                    withCredentials: !0,
                    url: "".concat(lw, "/v1/xbox/connection"),
                    timeout: 1e4
                },
                lO = {
                    withCredentials: !0,
                    url: "".concat(lw, "/v1/xbox/disconnect"),
                    timeout: 1e4
                },
                l_ = function() {
                    return tf(te.get(lE, {}), lS)
                },
                lN = function() {
                    return tf(te.post(lO, {}), lS)
                },
                lA = null != (q = th().apiGatewayUrl) ? q : "URL_NOT_FOUND",
                lx = ((g = {})[g.UNKNOWN = 1] = "UNKNOWN", g[g.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", g[g.INVAID_METRIC_NAME = 3] = "INVAID_METRIC_NAME", g[g.INVALID_METRIC_LABELS = 4] = "INVALID_METRIC_LABELS", g),
                lT = {
                    withCredentials: !0,
                    url: "".concat("".concat(lA, "/account-security-service"), "/v1/metrics/record"),
                    timeout: 1e4
                },
                lI = function(e) {
                    return tf(te.post(lT, e), lx)
                },
                lC = null != (X = th().apiGatewayUrl) ? X : "URL_NOT_FOUND",
                lR = ((b = {})[b.UNKNOWN = 0] = "UNKNOWN", b),
                lL = {
                    withCredentials: !0,
                    url: "".concat("".concat(lC, "/private-access-token"), "/v1/getPATToken"),
                    timeout: 1e4
                },
                lD = function(e) {
                    return tn(function() {
                        return tr(this, function(t) {
                            return [2, tf(te.post(lL, {
                                challengeId: e
                            }), lR)]
                        })
                    })()
                },
                lP = null != (Q = th().apiGatewayUrl) ? Q : "URL_NOT_FOUND",
                lU = ((w = {})[w.UNKNOWN = 1] = "UNKNOWN", w),
                lk = {
                    withCredentials: !0,
                    url: "".concat("".concat(lP, "/challenge"), "/v1/continue"),
                    timeout: 1e4
                },
                lM = function(e, t, n) {
                    return tn(function() {
                        return tr(this, function(r) {
                            return [2, tf(te.post(lk, {
                                challengeId: e,
                                challengeType: t,
                                challengeMetadata: n
                            }), lU)]
                        })
                    })()
                },
                lj = null != (Z = th().authApi) ? Z : "URL_NOT_FOUND",
                lW = ((S = {})[S.UNKNOWN = 0] = "UNKNOWN", S[S.EXCEEDED_REGISTERED_KEYS_LIMIT = 1] = "EXCEEDED_REGISTERED_KEYS_LIMIT", S[S.FEATURE_DISABLED = 2] = "FEATURE_DISABLED", S[S.INVALID_CREDENTIAL_NICKNAME = 3] = "INVALID_CREDENTIAL_NICKNAME", S),
                lz = ((E = {})[E.UNKNOWN = 0] = "UNKNOWN", E[E.FEATURE_DISABLED = 1] = "FEATURE_DISABLED", E[E.FLOODED = 2] = "FLOODED", E[E.INVALID_PASSWORD = 20] = "INVALID_PASSWORD", E[E.PASSWORDS_DO_NOT_MATCH = 21] = "PASSWORDS_DO_NOT_MATCH", E[E.TWO_STEP_VERIFICATION_REQUIRED = 24] = "TWO_STEP_VERIFICATION_REQUIRED", E[E.PASSWORD_LOW_COMPLEXITY = 27] = "PASSWORD_LOW_COMPLEXITY", E[E.PASSWORD_TOO_SIMILAR_TO_USERNAME = 28] = "PASSWORD_TOO_SIMILAR_TO_USERNAME", E),
                lV = {
                    withCredentials: !0,
                    url: "".concat(lj, "/v1/passkey/ListCredentials"),
                    timeout: 1e4
                },
                lF = {
                    withCredentials: !0,
                    url: "".concat(lj, "/v2/passwords/reset"),
                    timeout: 1e4
                },
                lB = {
                    withCredentials: !0,
                    url: "".concat(lj, "/v1/revert/invalidate-tickets"),
                    timeout: 1e4
                },
                lK = function(e) {
                    return {
                        isError: !1,
                        value: e
                    }
                },
                lH = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : null;
                    return {
                        isError: !0,
                        error: e,
                        errorRaw: t,
                        errorStatusCode: n
                    }
                },
                lY = function(e) {
                    var t;
                    return (void 0 === e ? "undefined" : (0, eH._)(e)) === "object" && null !== e && "data" in e && null != (t = (0, eF.getApiErrorCodes)(e.data)[0]) ? t : null
                },
                lG = function(e) {
                    if ((void 0 === e ? "undefined" : (0, eH._)(e)) !== "object" || null === e || !("status" in e)) return null;
                    var t, n = null != (t = e.status) ? t : null;
                    return "number" != typeof n ? null : n
                },
                lq = function(e, t, n) {
                    return tn(function() {
                        var r, o, i, a;
                        return tr(this, function(u) {
                            switch (u.label) {
                                case 0:
                                    return u.trys.push([0, 2, , 3]), [4, e];
                                case 1:
                                    if (r = u.sent(), void 0 !== n) return [2, lK(n(r.data))];
                                    return [2, lK(r.data)];
                                case 2:
                                    return i = lY(o = u.sent()), a = lG(o), [2, lH(null == t ? null : Object.values(t).includes(i) ? i : null, o, a)];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                lX = th().authApi,
                lQ = ((O = {})[O.UNKNOWN = 0] = "UNKNOWN", O[O.EXCEEDED_REGISTERED_KEYS_LIMIT = 1] = "EXCEEDED_REGISTERED_KEYS_LIMIT", O[O.FEATURE_DISABLED = 2] = "FEATURE_DISABLED", O[O.INVALID_CREDENTIAL_NICKNAME = 3] = "INVALID_CREDENTIAL_NICKNAME", O),
                lZ = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/StartRegistration"),
                    timeout: 1e4
                },
                l$ = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/start-preauth-registration"),
                    timeout: 1e4
                },
                lJ = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/FinishRegistration"),
                    timeout: 1e4
                },
                l0 = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/finish-ar-preauth-registration"),
                    timeout: 1e4
                },
                l1 = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/DeleteCredentialBatch"),
                    timeout: 1e4
                },
                l2 = {
                    withCredentials: !0,
                    url: "".concat(lX, "/v1/passkey/RenameCredential"),
                    timeout: 1e4
                },
                l4 = {
                    AccountRecoveryPasskeyOnly: "accountRecoveryPasskeyOnly",
                    AccountRecoveryPasswordAndPasskey: "accountRecoveryPasswordAndPasskey"
                },
                l3 = function() {
                    return lq((0, eF.post)(lZ, {}), lQ, function(e) {
                        return {
                            creationOptions: JSON.parse(e.creationOptions),
                            sessionId: e.sessionId
                        }
                    })
                },
                l5 = function(e) {
                    return lq((0, eF.post)(l$, {
                        username: e
                    }), lQ, function(e) {
                        return {
                            creationOptions: JSON.parse(e.creationOptions),
                            sessionId: e.sessionId
                        }
                    })
                },
                l6 = function(e, t, n, r) {
                    return lq((0, eF.post)(lJ, eX({
                        sessionId: e,
                        credentialNickname: t,
                        attestationResponse: n
                    }, r ? {
                        source: r
                    } : {})), lQ)
                },
                l8 = function(e, t, n, r, o, i) {
                    return lq((0, eF.post)(l0, {
                        recoverySession: e,
                        passkeySessionId: n,
                        passkeyRegistrationResponse: r,
                        userId: t,
                        isPostRecovery: o,
                        source: i
                    }), lQ)
                },
                l7 = function(e, t) {
                    return lq((0, eF.post)(l1, {
                        credentialIDs: e,
                        passkeyCount: t
                    }), lQ)
                },
                l9 = function(e, t) {
                    return lq((0, eF.post)(l2, {
                        credentialID: e,
                        newNickname: t
                    }), lQ)
                },
                fe = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                        all: !0
                    };
                    return tf(te.post(lV, e), lW)
                },
                ft = function(e, t, n, r, o, i, a, u, s, c, l, f) {
                    return tf(te.post(lF, {
                        targetType: e,
                        ticket: t,
                        userId: n,
                        password: r,
                        passwordRepeated: o,
                        twoStepVerificationChallengeId: i,
                        twoStepVerificationToken: a,
                        accountBlob: u,
                        secureAuthenticationIntent: s,
                        passkeySessionId: c,
                        passkeyRegistrationResponse: l,
                        newEmail: f
                    }), lz)
                },
                fn = function() {
                    return tf(te.post(lB, {}), lW)
                },
                fr = window.Roblox["core-scripts"].auth.fido2,
                fo = window.Roblox["core-scripts"].auth.hybridResponse,
                fi = window.Roblox["core-scripts"].meta.device,
                fa = ((_ = {})[_.UNKNOWN = 0] = "UNKNOWN", _[_.CANCELLATION_ERROR = 1] = "CANCELLATION_ERROR", _[_.INTERRUPTED_ERROR = 2] = "INTERRUPTED_ERROR", _[_.INVALID_REQUEST = 3] = "INVALID_REQUEST", _[_.JSON_EXCEPTION = 4] = "JSON_EXCEPTION", _[_.CREDENTIALS_PROTOCOL_NOT_SUPPORTED = 5] = "CREDENTIALS_PROTOCOL_NOT_SUPPORTED", _[_.NO_CREDENTIALS_FOUND = 6] = "NO_CREDENTIALS_FOUND", _[_.INVALID_STATE_ERROR = 11] = "INVALID_STATE_ERROR", _),
                fu = function(e) {
                    return e.code
                },
                fs = function(e, t, n) {
                    return td(fo.getNativeResponse(e, t, n), fa, fu, function(e) {
                        if (null === e) return null;
                        var t = JSON.parse(e);
                        if (void 0 !== t.errorCode) throw {
                            name: "getNativeResponse Error",
                            message: t.errorMsg,
                            code: t.errorCode
                        };
                        var n = (0, fi.getDeviceMeta)();
                        return (null == n ? void 0 : n.isInApp) && (null == n ? void 0 : n.isAndroidApp) ? e : fr.formatCredentialAuthenticationResponseApp(e)
                    })
                },
                fc = function(e) {
                    return td(navigator.credentials.get(e), fa).then(function(e) {
                        return ta(e, function(e) {
                            return null === e ? null : fr.formatCredentialAuthenticationResponseWeb(e)
                        })
                    })
                },
                fl = null != ($ = th().apiGatewayUrl) ? $ : "URL_NOT_FOUND",
                ff = "".concat(fl, "/account-recovery-service"),
                fd = ((N = {})[N.UNKNOWN = 1] = "UNKNOWN", N[N.REQUEST_TYPE_WAS_INVALID = 2] = "REQUEST_TYPE_WAS_INVALID", N[N.IDENTIFIER_INVALID = 3] = "IDENTIFIER_INVALID", N[N.TOO_MANY_REQUESTS = 4] = "TOO_MANY_REQUESTS", N[N.ACCOUNT_NOT_VERIFIED = 5] = "ACCOUNT_NOT_VERIFIED", N[N.INVALID_CODE = 6] = "INVALID_CODE", N[N.INVALID_USER = 7] = "INVALID_USER", N[N.TWO_STEP_VERIFICATION_REQUIRED = 8] = "TWO_STEP_VERIFICATION_REQUIRED", N[N.TRY_A_DIFFERENT_CONTACT_METHOD = 9] = "TRY_A_DIFFERENT_CONTACT_METHOD", N),
                fp = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/request-recovery"),
                    timeout: 1e4
                },
                fh = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/send-code"),
                    timeout: 1e4
                },
                fv = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/resend-code"),
                    timeout: 1e4
                },
                fm = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/verify-code"),
                    timeout: 1e4
                },
                fy = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/get-recovery-intent-status"),
                    timeout: 1e4
                },
                fg = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/get-recovery-intents"),
                    timeout: 1e4
                },
                fb = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/approve-recovery-intent"),
                    timeout: 1e4
                },
                fw = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/deny-recovery-intent"),
                    timeout: 1e4
                },
                fS = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/verify-recovery-intent"),
                    timeout: 1e4
                },
                fE = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/verify-backup-code"),
                    timeout: 1e4
                },
                fO = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/continue-recovery"),
                    timeout: 1e4
                },
                f_ = {
                    url: "".concat(ff, "/v1/recovery-session-metadata"),
                    timeout: 1e4
                },
                fN = {
                    url: "".concat(ff, "/v1/set-email"),
                    timeout: 1e4
                },
                fA = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/get-current-two-step-method"),
                    timeout: 1e4
                },
                fx = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/disable-two-step-method"),
                    timeout: 1e4
                },
                fT = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/get-credentials-to-invalidate"),
                    timeout: 1e4
                },
                fI = {
                    withCredentials: !0,
                    url: "".concat(ff, "/v1/invalidate-credentials"),
                    timeout: 1e4
                },
                fC = function(e, t, n, r) {
                    return tf(te.post(fp, {
                        identifier: e,
                        identifierType: t,
                        recoverySessionId: r,
                        requestedRecoveryTypes: n
                    }), fd)
                },
                fR = function(e, t, n, r) {
                    return tf(te.post(fh, {
                        contactMethod: e,
                        contactMethodType: t,
                        recoverySessionId: n,
                        contactMethodNumber: r
                    }), fd)
                },
                fL = function(e, t) {
                    return tf(te.post(fv, {
                        recoverySessionId: e,
                        contactMethodNumber: t
                    }), fd)
                },
                fD = function(e, t, n) {
                    return tf(te.post(fm, {
                        recoverySessionId: e,
                        code: t,
                        contactMethodNumber: n
                    }), fd)
                },
                fP = function(e) {
                    return tf(te.get(fy, {
                        recoveryId: e
                    }), fd)
                },
                fU = function() {
                    return tf(te.get(fg), fd)
                },
                fk = function(e) {
                    return tf(te.post(fb, e), fd)
                },
                fM = function(e) {
                    return tf(te.post(fw, e), fd)
                },
                fj = function(e) {
                    return tf(te.post(fS, {
                        recoverySessionId: e
                    }), fd)
                },
                fW = function(e, t) {
                    return tf(te.post(fE, {
                        recoverySessionId: e,
                        backupCode: t
                    }), fd)
                },
                fz = function(e, t, n, r, o) {
                    return tf(te.post(fO, {
                        recoverySessionId: e,
                        userId: t,
                        recover2sv: n,
                        twoStepVerificationToken: r,
                        twoStepVerificationChallengeId: o
                    }), fd)
                },
                fV = function(e) {
                    return tf(te.post(f_, {
                        recoverySessionId: e
                    }), fd)
                },
                fF = function(e) {
                    return tf(te.post(fN, {
                        recoverySessionId: e
                    }), fd)
                },
                fB = function(e) {
                    return tf(te.get(fA, {
                        recoverySessionId: e
                    }), fd)
                },
                fK = function(e, t) {
                    return tf(te.post(fx, {
                        recoverySessionId: e,
                        twoStepMethod: t
                    }), fd)
                },
                fH = function(e) {
                    return tf(te.get(fT, {
                        recoverySessionId: e
                    }), fd)
                },
                fY = function(e, t) {
                    return tf(te.post(fI, {
                        recoverySessionId: e,
                        shouldInvalidateCredentials: t
                    }), fd)
                },
                fG = {
                    url: "/my/settings/json",
                    withCredentials: !0
                },
                fq = ((A = {})[A.UNKNOWN = 0] = "UNKNOWN", A),
                fX = function() {
                    return tf(te.get(fG), fq)
                },
                fQ = ((x = {})[x.UNKNOWN = 0] = "UNKNOWN", x[x.FLAG_OFF = 1] = "FLAG_OFF", x),
                fZ = {
                    withCredentials: !0,
                    url: "".concat(null === th() || void 0 === th() ? void 0 : th().userSettingsApi, "/v1/user-settings"),
                    timeout: 1e4
                },
                f$ = function() {
                    return tf(te.get(fZ), fQ)
                },
                fJ = function(e, t) {
                    return !1 === t ? Promise.resolve(ti(fQ.FLAG_OFF, null, null)) : tf(te.post(fZ, {
                        eppEnrollmentStatus: e
                    }), fQ)
                },
                f0 = null != (J = th().usersApi) ? J : "URL_NOT_FOUND",
                f1 = ((T = {})[T.UNKNOWN = 0] = "UNKNOWN", T),
                f2 = {
                    withCredentials: !0,
                    url: "".concat(f0, "/v1/usernames/users"),
                    timeout: 1e4
                },
                f4 = {
                    withCredentials: !0,
                    url: "".concat(f0, "/v1/users"),
                    timeout: 1e4
                },
                f3 = function(e) {
                    return tf(te.get({
                        withCredentials: !0,
                        url: "".concat(f0, "/v1/users/").concat(e),
                        timeout: 1e4
                    }), f1)
                },
                f5 = function(e) {
                    return tf(te.post(f2, {
                        usernames: [e],
                        excludeBannedUsers: !0
                    }), f1)
                },
                f6 = function(e) {
                    return tf(te.post(f4, {
                        userIds: e,
                        excludeBannedUsers: !1
                    }), f1)
                },
                f8 = window.TanstackQuery,
                f7 = window.ReactUtilities,
                f9 = "sessionManagementEvent",
                de = "signedOutOfAllSessions",
                dt = "signedOutOfSession",
                dn = "openedSessionDetails";

            function dr(e) {
                return eQ(e) || u9(e) || eJ(e) || eZ()
            }
            var di = function() {
                    for (var e, t, n = 0, r = "", o = arguments.length; n < o; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, o = "";
                        if ("string" == typeof t || "number" == typeof t) o += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, eH._)(t)))
                            if (Array.isArray(t)) {
                                var i = t.length;
                                for (n = 0; n < i; n++) t[n] && (r = e(t[n])) && (o && (o += " "), o += r)
                            } else
                                for (r in t) t[r] && (o && (o += " "), o += r);
                        return o
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                da = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                du = function(e) {
                    var t = e.className;
                    return eP().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: di("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                ds = (0, eD.createContext)(null),
                dc = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-medium"
                },
                dl = {
                    XSmall: "text-title-small",
                    Small: "text-title-medium",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                df = {
                    XSmall: "text-body-small",
                    Small: "text-body-medium",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                dd = (0, eD.forwardRef)(function(e, t) {
                    var n = e.isContained,
                        r = e.size,
                        o = e.divider,
                        i = e.alignment,
                        a = e.title,
                        u = e.isTitleBold,
                        s = e.text,
                        c = e.isMultiline,
                        l = e.metadata,
                        f = e.description,
                        d = e.leading,
                        p = e.trailing,
                        h = e.onSelect,
                        v = e.className,
                        m = void 0 === l && void 0 === f && void 0 === i && void 0 === r;
                    if ((void 0 !== s || void 0 !== c) && !m) throw Error('ListItem: Cannot use deprecated "text" or "isMultiline" props with "metadata", "description", "alignment", or "size".');
                    var y = null != r ? r : "Large",
                        g = void 0 !== h,
                        b = g ? "button" : "div",
                        w = !!m && c,
                        S = "Top" === i ? "justify-start" : "justify-center";
                    w && (S = "justify-start");
                    var E = eP().createElement(b, eX({
                            className: di("bg-none width-full flex gap-medium stroke-none foundation-web-list-item padding-y-none", n ? "padding-x-medium" : "padding-x-xlarge", "Full" === o && "foundation-web-list-item-bottom-divider", g && "relative clip group/interactable focus-visible:outline-focus disabled:outline-none", g && "cursor-pointer", v)
                        }, g && {
                            onClick: function() {
                                return h()
                            }
                        }), g && eP().createElement(du, null), d && eP().createElement("div", {
                            className: di("flex flex-col padding-y-large", S)
                        }, d), eP().createElement("div", {
                            className: "flex fill clip-x padding-y-large gap-x-medium relative "
                        }, eP().createElement("div", {
                            className: di("flex flex-col fill clip-x justify-center", w && "gap-xsmall")
                        }, a && eP().createElement("div", {
                            className: di("content-emphasis text-align-x-start", void 0 === u || u ? dl[y] : df[y])
                        }, a), m && s && eP().createElement("div", {
                            className: di("content-default text-align-x-start", dc[y], !c && "text-truncate-split text-no-wrap")
                        }, s), !m && l && eP().createElement("div", {
                            className: di("content-default text-align-x-start text-truncate-split text-no-wrap", dc[y])
                        }, l), !m && f && eP().createElement("div", {
                            className: di("content-default text-align-x-start padding-top-xsmall", dc[y])
                        }, f)), p && eP().createElement("div", {
                            className: di("flex flex-col", S)
                        }, p), "Inset" === o && eP().createElement("div", {
                            className: "foundation-web-list-item-inset-divider"
                        }))),
                        O = (0, eD.useMemo)(function() {
                            return {
                                size: y
                            }
                        }, [y]);
                    return eP().createElement("li", {
                        ref: t,
                        style: {
                            listStyle: "none"
                        }
                    }, eP().createElement(ds.Provider, {
                        value: O
                    }, E))
                });
            dd.displayName = "ListItem";
            var dp = (0, eD.forwardRef)(function(e, t) {
                var n = dr([e, t]),
                    r = n[0],
                    o = n.slice(1),
                    i = r.children,
                    a = r.className,
                    u = r.as,
                    s = on(r, ["children", "className", "as"]),
                    c = e0(o, 1)[0];
                return eP().createElement(void 0 === u ? "ul" : u, eX({
                    ref: c,
                    className: di("foundation-web-list", a)
                }, s), i)
            });

            function dh(e) {
                var t = e.className;
                return eP().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: di("block", t),
                    style: {
                        marginTop: -1
                    }
                }, eP().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function dv(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function dm(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function dy() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = dm(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : dm(t[e], null)
                        }
                    }
                }
            }

            function dg() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return eD.useCallback(dy.apply(void 0, se(t)), t)
            }

            function db(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return eD.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return eD.useMemo(function() {
                                return eV({}, "__scope".concat(e), nE(eX({}, n), eV({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = eD.createContext(r),
                        i = n.length;
                    n = se(n).concat([r]);
                    var a = function(t) {
                        var n, r = t.scope,
                            a = t.children,
                            u = on(t, ["scope", "children"]),
                            s = (null == r || null == (n = r[e]) ? void 0 : n[i]) || o,
                            c = eD.useMemo(function() {
                                return u
                            }, Object.values(u));
                        return (0, eL.jsx)(s.Provider, {
                            value: c,
                            children: a
                        })
                    };
                    return a.displayName = t + "Provider", [a, function(n, a) {
                        var u, s = (null == a || null == (u = a[e]) ? void 0 : u[i]) || o,
                            c = eD.useContext(s);
                        if (c) return c;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, dw.apply(void 0, [r].concat(se(t)))]
            }

            function dw() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return eX({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return eD.useMemo(function() {
                            return eV({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            dp.displayName = "List";
            var dS = window.RadixUI["react-dismissable-layer"],
                dE = (null == (ee = globalThis) ? void 0 : ee.document) ? eD.useLayoutEffect : function() {},
                dO = eD["useId".toString()] || function() {},
                d_ = 0,
                dN = ["top", "right", "bottom", "left"],
                dA = Math.min,
                dx = Math.max,
                dT = Math.round,
                dI = Math.floor,
                dC = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                dR = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                dL = {
                    start: "end",
                    end: "start"
                };

            function dD(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function dP(e) {
                return e.split("-")[0]
            }

            function dU(e) {
                return e.split("-")[1]
            }

            function dk(e) {
                return "x" === e ? "y" : "x"
            }

            function dM(e) {
                return "y" === e ? "height" : "width"
            }
            var dj = new Set(["top", "bottom"]);

            function dW(e) {
                return dj.has(dP(e)) ? "y" : "x"
            }

            function dz(e) {
                return e.replace(/start|end/g, function(e) {
                    return dL[e]
                })
            }
            var dV = ["left", "right"],
                dF = ["right", "left"],
                dB = ["top", "bottom"],
                dK = ["bottom", "top"];

            function dH(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return dR[e]
                })
            }

            function dY(e) {
                return "number" != typeof e ? eX({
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

            function dG(e) {
                var t = e.x,
                    n = e.y,
                    r = e.width,
                    o = e.height;
                return {
                    width: r,
                    height: o,
                    top: n,
                    left: t,
                    right: t + r,
                    bottom: n + o,
                    x: t,
                    y: n
                }
            }

            function dq(e, t, n) {
                var r, o = e.reference,
                    i = e.floating,
                    a = dW(t),
                    u = dk(dW(t)),
                    s = dM(u),
                    c = dP(t),
                    l = "y" === a,
                    f = o.x + o.width / 2 - i.width / 2,
                    d = o.y + o.height / 2 - i.height / 2,
                    p = o[s] / 2 - i[s] / 2;
                switch (c) {
                    case "top":
                        r = {
                            x: f,
                            y: o.y - i.height
                        };
                        break;
                    case "bottom":
                        r = {
                            x: f,
                            y: o.y + o.height
                        };
                        break;
                    case "right":
                        r = {
                            x: o.x + o.width,
                            y: d
                        };
                        break;
                    case "left":
                        r = {
                            x: o.x - i.width,
                            y: d
                        };
                        break;
                    default:
                        r = {
                            x: o.x,
                            y: o.y
                        }
                }
                switch (dU(t)) {
                    case "start":
                        r[u] -= p * (n && l ? -1 : 1);
                        break;
                    case "end":
                        r[u] += p * (n && l ? -1 : 1)
                }
                return r
            }

            function dX(e, t) {
                return tn(function() {
                    var n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L;
                    return tr(this, function(D) {
                        switch (D.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, o = e.y, i = e.platform, a = e.rects, u = e.elements, s = e.strategy, f = void 0 === (l = (c = dD(t, e)).boundary) ? "clippingAncestors" : l, p = void 0 === (d = c.rootBoundary) ? "viewport" : d, v = void 0 === (h = c.elementContext) ? "floating" : h, y = void 0 !== (m = c.altBoundary) && m, b = dY(void 0 === (g = c.padding) ? 0 : g), w = "floating" === v ? "reference" : "floating", S = u[y ? w : v], O = i.getClippingRect, _ = {}, [4, null == i.isElement ? void 0 : i.isElement(S)];
                            case 1:
                                if (!(null == (n = D.sent()) || n)) return [3, 2];
                                return N = S, [3, 5];
                            case 2:
                                if (A = S.contextElement) return [3, 4];
                                return [4, null == i.getDocumentElement ? void 0 : i.getDocumentElement(u.floating)];
                            case 3:
                                A = D.sent(), D.label = 4;
                            case 4:
                                N = A, D.label = 5;
                            case 5:
                                return [4, O.apply(i, [(_.element = N, _.boundary = f, _.rootBoundary = p, _.strategy = s, _)])];
                            case 6:
                                return E = dG.apply(void 0, [D.sent()]), x = "floating" === v ? {
                                    x: r,
                                    y: o,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == i.getOffsetParent ? void 0 : i.getOffsetParent(u.floating)];
                            case 7:
                                return T = D.sent(), [4, null == i.isElement ? void 0 : i.isElement(T)];
                            case 8:
                                if (!D.sent()) return [3, 10];
                                return [4, null == i.getScale ? void 0 : i.getScale(T)];
                            case 9:
                                return C = D.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                C = {
                                    x: 1,
                                    y: 1
                                }, D.label = 11;
                            case 11:
                                if (I = C, !i.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, i.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: u,
                                    rect: x,
                                    offsetParent: T,
                                    strategy: s
                                })];
                            case 12:
                                return L = D.sent(), [3, 14];
                            case 13:
                                L = x, D.label = 14;
                            case 14:
                                return R = dG.apply(void 0, [L]), [2, {
                                    top: (E.top - R.top + b.top) / I.y,
                                    bottom: (R.bottom - E.bottom + b.bottom) / I.y,
                                    left: (E.left - R.left + b.left) / I.x,
                                    right: (R.right - E.right + b.right) / I.x
                                }]
                        }
                    })
                })()
            }

            function dQ(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function dZ(e) {
                return dN.some(function(t) {
                    return e[t] >= 0
                })
            }
            var d$ = new Set(["left", "top"]);

            function dJ() {
                return "u" > typeof window
            }

            function d0(e) {
                return d4(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function d1(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function d2(e) {
                var t;
                return null == (t = (d4(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function d4(e) {
                return !!dJ() && ((0, eW._)(e, Node) || (0, eW._)(e, d1(e).Node))
            }

            function d3(e) {
                return !!dJ() && ((0, eW._)(e, Element) || (0, eW._)(e, d1(e).Element))
            }

            function d5(e) {
                return !!dJ() && ((0, eW._)(e, HTMLElement) || (0, eW._)(e, d1(e).HTMLElement))
            }

            function d6(e) {
                return !(!dJ() || "u" < typeof ShadowRoot) && ((0, eW._)(e, ShadowRoot) || (0, eW._)(e, d1(e).ShadowRoot))
            }
            var d8 = new Set(["inline", "contents"]);

            function d7(e) {
                var t = pc(e),
                    n = t.overflow,
                    r = t.overflowX,
                    o = t.overflowY,
                    i = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + o + r) && !d8.has(i)
            }
            var d9 = new Set(["table", "td", "th"]),
                pe = [":popover-open", ":modal"];

            function pt(e) {
                return pe.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var pn = ["transform", "translate", "scale", "rotate", "perspective"],
                pr = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                po = ["paint", "layout", "strict", "content"];

            function pi(e) {
                var t = pa(),
                    n = d3(e) ? pc(e) : e;
                return pn.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || pr.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || po.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function pa() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var pu = new Set(["html", "body", "#document"]);

            function ps(e) {
                return pu.has(d0(e))
            }

            function pc(e) {
                return d1(e).getComputedStyle(e)
            }

            function pl(e) {
                return d3(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function pf(e) {
                if ("html" === d0(e)) return e;
                var t = e.assignedSlot || e.parentNode || d6(e) && e.host || d2(e);
                return d6(t) ? t.host : t
            }

            function pd(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, o = function e(t) {
                        var n = pf(t);
                        return ps(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : d5(n) && d7(n) ? n : e(n)
                    }(e),
                    i = o === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = d1(o);
                if (i) {
                    var u = pp(a);
                    return t.concat(a, a.visualViewport || [], d7(o) ? o : [], u && n ? pd(u) : [])
                }
                return t.concat(o, pd(o, [], n))
            }

            function pp(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function ph(e) {
                var t = pc(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    o = d5(e),
                    i = o ? e.offsetWidth : n,
                    a = o ? e.offsetHeight : r,
                    u = dT(n) !== i || dT(r) !== a;
                return u && (n = i, r = a), {
                    width: n,
                    height: r,
                    $: u
                }
            }

            function pv(e) {
                return d3(e) ? e : e.contextElement
            }

            function pm(e) {
                var t = pv(e);
                if (!d5(t)) return dC(1);
                var n = t.getBoundingClientRect(),
                    r = ph(t),
                    o = r.width,
                    i = r.height,
                    a = r.$,
                    u = (a ? dT(n.width) : n.width) / o,
                    s = (a ? dT(n.height) : n.height) / i;
                return u && Number.isFinite(u) || (u = 1), s && Number.isFinite(s) || (s = 1), {
                    x: u,
                    y: s
                }
            }
            var py = dC(0);

            function pg(e) {
                var t = d1(e);
                return pa() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : py
            }

            function pb(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var o, i = e.getBoundingClientRect(),
                    a = pv(e),
                    u = dC(1);
                t && (r ? d3(r) && (u = pm(r)) : u = pm(e));
                var s = (void 0 === (o = n) && (o = !1), r && (!o || r === d1(a)) && o) ? pg(a) : dC(0),
                    c = (i.left + s.x) / u.x,
                    l = (i.top + s.y) / u.y,
                    f = i.width / u.x,
                    d = i.height / u.y;
                if (a)
                    for (var p = d1(a), h = r && d3(r) ? d1(r) : r, v = p, m = pp(v); m && r && h !== v;) {
                        var y = pm(m),
                            g = m.getBoundingClientRect(),
                            b = pc(m),
                            w = g.left + (m.clientLeft + parseFloat(b.paddingLeft)) * y.x,
                            S = g.top + (m.clientTop + parseFloat(b.paddingTop)) * y.y;
                        c *= y.x, l *= y.y, f *= y.x, d *= y.y, c += w, l += S, m = pp(v = d1(m))
                    }
                return dG({
                    width: f,
                    height: d,
                    x: c,
                    y: l
                })
            }

            function pw(e, t) {
                var n = pl(e).scrollLeft;
                return t ? t.left + n : pb(d2(e)).left + n
            }

            function pS(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - pw(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var pE = new Set(["absolute", "fixed"]);

            function pO(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = d1(e),
                        r = d2(e),
                        o = n.visualViewport,
                        i = r.clientWidth,
                        a = r.clientHeight,
                        u = 0,
                        s = 0;
                    if (o) {
                        i = o.width, a = o.height;
                        var c = pa();
                        (!c || c && "fixed" === t) && (u = o.offsetLeft, s = o.offsetTop)
                    }
                    var l = pw(r);
                    if (l <= 0) {
                        var f = r.ownerDocument,
                            d = f.body,
                            p = getComputedStyle(d),
                            h = "CSS1Compat" === f.compatMode && parseFloat(p.marginLeft) + parseFloat(p.marginRight) || 0,
                            v = Math.abs(r.clientWidth - d.clientWidth - h);
                        v <= 25 && (i -= v)
                    } else l <= 25 && (i += l);
                    return {
                        width: i,
                        height: a,
                        x: u,
                        y: s
                    }
                }(e, n);
                else if ("document" === t) o = d2(e), i = d2(o), a = pl(o), u = o.ownerDocument.body, s = dx(i.scrollWidth, i.clientWidth, u.scrollWidth, u.clientWidth), c = dx(i.scrollHeight, i.clientHeight, u.scrollHeight, u.clientHeight), l = -a.scrollLeft + pw(o), f = -a.scrollTop, "rtl" === pc(u).direction && (l += dx(i.clientWidth, u.clientWidth) - s), r = {
                    width: s,
                    height: c,
                    x: l,
                    y: f
                };
                else if (d3(t)) p = (d = pb(t, !0, "fixed" === n)).top + t.clientTop, h = d.left + t.clientLeft, v = d5(t) ? pm(t) : dC(1), r = {
                    width: t.clientWidth * v.x,
                    height: t.clientHeight * v.y,
                    x: h * v.x,
                    y: p * v.y
                };
                else {
                    var r, o, i, a, u, s, c, l, f, d, p, h, v, m = pg(e);
                    r = {
                        x: t.x - m.x,
                        y: t.y - m.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return dG(r)
            }

            function p_(e, t, n) {
                var r = d5(t),
                    o = d2(t),
                    i = "fixed" === n,
                    a = pb(e, !0, i, t),
                    u = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    s = dC(0);
                if (r || !r && !i)
                    if (("body" !== d0(t) || d7(o)) && (u = pl(t)), r) {
                        var c = pb(t, !0, i, t);
                        s.x = c.x + t.clientLeft, s.y = c.y + t.clientTop
                    } else o && (s.x = pw(o));
                i && !r && o && (s.x = pw(o));
                var l = !o || r || i ? dC(0) : pS(o, u);
                return {
                    x: a.left + u.scrollLeft - s.x - l.x,
                    y: a.top + u.scrollTop - s.y - l.y,
                    width: a.width,
                    height: a.height
                }
            }

            function pN(e) {
                return "static" === pc(e).position
            }

            function pA(e, t) {
                if (!d5(e) || "fixed" === pc(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return d2(e) === n && (n = n.ownerDocument.body), n
            }

            function px(e, t) {
                var n, r = d1(e);
                if (pt(e)) return r;
                if (!d5(e)) {
                    for (var o = pf(e); o && !ps(o);) {
                        if (d3(o) && !pN(o)) return o;
                        o = pf(o)
                    }
                    return r
                }
                for (var i = pA(e, t); i && (n = i, d9.has(d0(n))) && pN(i);) i = pA(i, t);
                return i && ps(i) && pN(i) && !pi(i) ? r : i || function(e) {
                    for (var t = pf(e); d5(t) && !ps(t);) {
                        if (pi(t)) return t;
                        if (pt(t)) break;
                        t = pf(t)
                    }
                    return null
                }(e) || r
            }
            var pT = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        o = "fixed" === e.strategy,
                        i = d2(r),
                        a = !!t && pt(t.floating);
                    if (r === i || a && o) return n;
                    var u = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        s = dC(1),
                        c = dC(0),
                        l = d5(r);
                    if ((l || !l && !o) && (("body" !== d0(r) || d7(i)) && (u = pl(r)), d5(r))) {
                        var f = pb(r);
                        s = pm(r), c.x = f.x + r.clientLeft, c.y = f.y + r.clientTop
                    }
                    var d = !i || l || o ? dC(0) : pS(i, u);
                    return {
                        width: n.width * s.x,
                        height: n.height * s.y,
                        x: n.x * s.x - u.scrollLeft * s.x + c.x + d.x,
                        y: n.y * s.y - u.scrollTop * s.y + c.y + d.y
                    }
                },
                getDocumentElement: d2,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        o = e.strategy,
                        i = se("clippingAncestors" === n ? pt(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = pd(e, [], !1).filter(function(e) {
                                    return d3(e) && "body" !== d0(e)
                                }), o = null, i = "fixed" === pc(e).position, a = i ? pf(e) : e; d3(a) && !ps(a);) {
                                var u = pc(a),
                                    s = pi(a);
                                s || "fixed" !== u.position || (o = null), (i ? !s && !o : !s && "static" === u.position && !!o && pE.has(o.position) || d7(a) && !s && function e(t, n) {
                                    var r = pf(t);
                                    return !(r === n || !d3(r) || ps(r)) && ("fixed" === pc(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : o = u, a = pf(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        a = i[0],
                        u = i.reduce(function(e, n) {
                            var r = pO(t, n, o);
                            return e.top = dx(r.top, e.top), e.right = dA(r.right, e.right), e.bottom = dA(r.bottom, e.bottom), e.left = dx(r.left, e.left), e
                        }, pO(t, a, o));
                    return {
                        width: u.right - u.left,
                        height: u.bottom - u.top,
                        x: u.left,
                        y: u.top
                    }
                },
                getOffsetParent: px,
                getElementRects: function(e) {
                    return tn(function() {
                        var t, n, r, o;
                        return tr(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = this.getOffsetParent || px, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = i.sent(), r = {}, o = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = p_.apply(void 0, o.concat([i.sent(), e.strategy])), r.floating = {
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
                    var t = ph(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: pm,
                isElement: d3,
                isRTL: function(e) {
                    return "rtl" === pc(e).direction
                }
            };

            function pI(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function pC(e, t, n, r) {
                void 0 === r && (r = {});
                var o, i = r.ancestorScroll,
                    a = void 0 === i || i,
                    u = r.ancestorResize,
                    s = void 0 === u || u,
                    c = r.elementResize,
                    l = void 0 === c ? "function" == typeof ResizeObserver : c,
                    f = r.layoutShift,
                    d = void 0 === f ? "function" == typeof IntersectionObserver : f,
                    p = r.animationFrame,
                    h = void 0 !== p && p,
                    v = pv(e),
                    m = a || s ? se(v ? pd(v) : []).concat(se(pd(t))) : [];
                m.forEach(function(e) {
                    a && e.addEventListener("scroll", n, {
                        passive: !0
                    }), s && e.addEventListener("resize", n)
                });
                var y = v && d ? function(e, t) {
                        var n, r = null,
                            o = d2(e);

                        function i() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(u, s) {
                            void 0 === u && (u = !1), void 0 === s && (s = 1), i();
                            var c = e.getBoundingClientRect(),
                                l = c.left,
                                f = c.top,
                                d = c.width,
                                p = c.height;
                            if (u || t(), d && p) {
                                var h = {
                                        rootMargin: -dI(f) + "px " + -dI(o.clientWidth - (l + d)) + "px " + -dI(o.clientHeight - (f + p)) + "px " + -dI(l) + "px",
                                        threshold: dx(0, dA(1, s)) || 1
                                    },
                                    v = !0;
                                try {
                                    r = new IntersectionObserver(m, nE(eX({}, h), {
                                        root: o.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(m, h)
                                }
                                r.observe(e)
                            }

                            function m(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== s) {
                                    if (!v) return a();
                                    r ? a(!1, r) : n = setTimeout(function() {
                                        a(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || pI(c, e.getBoundingClientRect()) || a(), v = !1
                            }
                        }(!0), i
                    }(v, n) : null,
                    g = -1,
                    b = null;
                l && (b = new ResizeObserver(function(e) {
                    var r = e0(e, 1)[0];
                    r && r.target === v && b && (b.unobserve(t), cancelAnimationFrame(g), g = requestAnimationFrame(function() {
                        var e;
                        null == (e = b) || e.observe(t)
                    })), n()
                }), v && !h && b.observe(v), b.observe(t));
                var w = h ? pb(e) : null;
                return h && function t() {
                        var r = pb(e);
                        w && !pI(w, r) && n(), w = r, o = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        m.forEach(function(e) {
                            a && e.removeEventListener("scroll", n), s && e.removeEventListener("resize", n)
                        }), null == y || y(), null == (e = b) || e.disconnect(), b = null, h && cancelAnimationFrame(o)
                    }
            }
            var pR = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return tn(function() {
                                var n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L, D, P, U, k, M, j;
                                return tr(this, function(W) {
                                    switch (W.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, o = t.placement, i = t.rects, a = t.platform, u = t.elements, s = t.middlewareData, l = (c = dD(e, t) || {}).element, d = void 0 === (f = c.padding) ? 0 : f, null == l) return [2, {}];
                                            return p = dY(d), h = {
                                                x: n,
                                                y: r
                                            }, m = dM(v = dk(dW(o))), [4, a.getDimensions(l)];
                                        case 1:
                                            return y = W.sent(), b = (g = "y" === v) ? "top" : "left", w = g ? "bottom" : "right", S = g ? "clientHeight" : "clientWidth", E = i.reference[m] + i.reference[v] - h[v] - i.floating[m], O = h[v] - i.reference[v], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(l)];
                                        case 2:
                                            if (A = !(N = (_ = W.sent()) ? _[S] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(_)];
                                        case 3:
                                            A = !W.sent(), W.label = 4;
                                        case 4:
                                            return A && (N = u.floating[S] || i.floating[m]), x = E / 2 - O / 2, T = N / 2 - y[m] / 2 - 1, I = dA(p[b], T), C = dA(p[w], T), R = I, L = N - y[m] - C, P = dx(R, dA(D = N / 2 - y[m] / 2 + x, L)), k = (U = !s.arrow && null != dU(o) && D !== P && i.reference[m] / 2 - (D < R ? I : C) - y[m] / 2 < 0) ? D < R ? D - R : D - L : 0, [2, (eV(j = {}, v, h[v] + k), eV(j, "data", eX((eV(M = {}, v, P), eV(M, "centerOffset", D - P - k), M), U && {
                                                alignmentOffset: k
                                            })), eV(j, "reset", U), j)]
                                    }
                                })
                            })()
                        }
                    }
                },
                pL = function(e, t, n) {
                    var r, o = new Map,
                        i = eX({
                            platform: pT
                        }, n),
                        a = nE(eX({}, i.platform), {
                            _c: o
                        });
                    return r = nE(eX({}, i), {
                        platform: a
                    }), tn(function() {
                        var n, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T;
                        return tr(this, function(I) {
                            switch (I.label) {
                                case 0:
                                    return o = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (i = r.strategy) ? "absolute" : i, s = void 0 === (u = r.middleware) ? [] : u, c = r.platform, l = s.filter(Boolean), [4, null == c.isRTL ? void 0 : c.isRTL(t)];
                                case 1:
                                    return f = I.sent(), [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    h = (p = dq(d = I.sent(), o, f)).x, v = p.y, m = o, y = {}, g = 0, b = 0, I.label = 3;
                                case 3:
                                    if (!(b < l.length)) return [3, 11];
                                    return S = (w = l[b]).name, [4, (0, w.fn)({
                                        x: h,
                                        y: v,
                                        initialPlacement: o,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: y,
                                        rects: d,
                                        platform: c,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (O = (E = I.sent()).x, _ = E.y, N = E.data, A = E.reset, h = null != O ? O : h, v = null != _ ? _ : v, y = nE(eX({}, y), eV({}, S, eX({}, y[S], N))), !(A && g <= 50)) return [3, 10];
                                    if (g++, (void 0 === A ? "undefined" : (0, eH._)(A)) !== "object") return [3, 9];
                                    if (A.placement && (m = A.placement), !A.rects) return [3, 8];
                                    if (!0 !== A.rects) return [3, 6];
                                    return [4, c.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return x = I.sent(), [3, 7];
                                case 6:
                                    x = A.rects, I.label = 7;
                                case 7:
                                    d = x, I.label = 8;
                                case 8:
                                    h = (T = dq(d, m, f)).x, v = T.y, I.label = 9;
                                case 9:
                                    b = -1, I.label = 10;
                                case 10:
                                    return b++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: h,
                                        y: v,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: y
                                    }]
                            }
                        })
                    })()
                },
                pD = "u" > typeof document ? eD.useLayoutEffect : function() {};

            function pP(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, eH._)(e)) !== (void 0 === t ? "undefined" : (0, eH._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, eH._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!pP(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (o = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, o[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, o, i = o[r];
                        if (("_owner" !== i || !e.$$typeof) && !pP(e[i], t[i])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function pU(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function pk(e, t) {
                var n = pU(e);
                return Math.round(t * n) / n
            }

            function pM(e) {
                var t = eD.useRef(e);
                return pD(function() {
                    t.current = e
                }), t
            }
            var pj = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return tn(function() {
                                var t, r, o, i, a, u, s;
                                return tr(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            var l;
                                            return o = e.x, i = e.y, a = e.placement, u = e.middlewareData, [4, (l = n, tn(function() {
                                                var t, n, r, o, i, a, u, s, c, f, d, p, h, v;
                                                return tr(this, function(m) {
                                                    switch (m.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return o = m.sent(), i = dP(t), a = dU(t), u = "y" === dW(t), s = d$.has(i) ? -1 : 1, c = o && u ? -1 : 1, p = (d = "number" == typeof(f = dD(l, e)) ? {
                                                                mainAxis: f,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: f.mainAxis || 0,
                                                                crossAxis: f.crossAxis || 0,
                                                                alignmentAxis: f.alignmentAxis
                                                            }).mainAxis, h = d.crossAxis, v = d.alignmentAxis, a && "number" == typeof v && (h = "end" === a ? -1 * v : v), [2, u ? {
                                                                x: h * c,
                                                                y: p * s
                                                            } : {
                                                                x: p * s,
                                                                y: h * c
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (s = c.sent(), a === (null == (t = u.offset) ? void 0 : t.placement) && null != (r = u.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: o + s.x,
                                                y: i + s.y,
                                                data: nE(eX({}, s), {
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
                pW = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return tn(function() {
                                var t, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I;
                                return tr(this, function(C) {
                                    switch (C.label) {
                                        case 0:
                                            return t = e.x, r = e.y, o = e.placement, u = void 0 === (a = (i = dD(n, e)).mainAxis) || a, c = void 0 !== (s = i.crossAxis) && s, f = void 0 === (l = i.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : l, d = on(i, ["mainAxis", "crossAxis", "limiter"]), p = {
                                                x: t,
                                                y: r
                                            }, [4, dX(e, d)];
                                        case 1:
                                            return h = C.sent(), y = p[m = dk(v = dW(dP(o)))], g = p[v], u && (b = "y" === m ? "top" : "left", w = "y" === m ? "bottom" : "right", S = y + h[b], E = y - h[w], y = dx(S, dA(y, E))), c && (O = "y" === v ? "top" : "left", _ = "y" === v ? "bottom" : "right", N = g + h[O], A = g - h[_], g = dx(N, dA(g, A))), T = f.fn(nE(eX({}, e), (eV(x = {}, m, y), eV(x, v, g), x))), [2, nE(eX({}, T), {
                                                data: {
                                                    x: T.x - t,
                                                    y: T.y - r,
                                                    enabled: (eV(I = {}, m, u), eV(I, v, c), I)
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
                pz = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                o = e.y,
                                i = e.placement,
                                a = e.rects,
                                u = e.middlewareData,
                                s = dD(n, e),
                                c = s.offset,
                                l = s.mainAxis,
                                f = s.crossAxis,
                                d = {
                                    x: r,
                                    y: o
                                },
                                p = dW(i),
                                h = dk(p),
                                v = d[h],
                                m = d[p],
                                y = dD(void 0 === c ? 0 : c, e),
                                g = "number" == typeof y ? {
                                    mainAxis: y,
                                    crossAxis: 0
                                } : eX({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, y);
                            if (void 0 === l || l) {
                                var b = "y" === h ? "height" : "width",
                                    w = a.reference[h] - a.floating[b] + g.mainAxis,
                                    S = a.reference[h] + a.reference[b] - g.mainAxis;
                                v < w ? v = w : v > S && (v = S)
                            }
                            if (void 0 === f || f) {
                                var E, O, _ = "y" === h ? "width" : "height",
                                    N = d$.has(dP(i)),
                                    A = a.reference[p] - a.floating[_] + (N && (null == (E = u.offset) ? void 0 : E[p]) || 0) + (N ? 0 : g.crossAxis),
                                    x = a.reference[p] + a.reference[_] + (N ? 0 : (null == (O = u.offset) ? void 0 : O[p]) || 0) - (N ? g.crossAxis : 0);
                                m < A ? m = A : m > x && (m = x)
                            }
                            return eV(t = {}, h, v), eV(t, p, m), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                pV = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return tn(function() {
                                var t, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L, D, P, U, k, M, j, W, z, V;
                                return tr(this, function(F) {
                                    var B, K, H, Y, G, q, X, Q, Z, $, J, ee, et, en, er;
                                    switch (F.label) {
                                        case 0:
                                            if (o = e.placement, i = e.middlewareData, a = e.rects, u = e.initialPlacement, s = e.platform, c = e.elements, d = void 0 === (f = (l = dD(n, e)).mainAxis) || f, h = void 0 === (p = l.crossAxis) || p, v = l.fallbackPlacements, y = void 0 === (m = l.fallbackStrategy) ? "bestFit" : m, b = void 0 === (g = l.fallbackAxisSideDirection) ? "none" : g, S = void 0 === (w = l.flipAlignment) || w, E = on(l, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = i.arrow) && t.alignmentOffset) return [2, {}];
                                            return O = dP(o), _ = dW(u), N = dP(u) === u, [4, null == s.isRTL ? void 0 : s.isRTL(c.floating)];
                                        case 1:
                                            return A = F.sent(), x = v || (N || !S ? [dH(u)] : (K = dH(B = u), [dz(B), K, dz(K)])), T = "none" !== b, !v && T && (I = x).push.apply(I, se((H = u, Y = S, G = b, q = A, X = dU(H), Q = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? dF : dV;
                                                        return t ? dV : dF;
                                                    case "left":
                                                    case "right":
                                                        return t ? dB : dK;
                                                    default:
                                                        return []
                                                }
                                            }(dP(H), "start" === G, q), X && (Q = Q.map(function(e) {
                                                return e + "-" + X
                                            }), Y && (Q = Q.concat(Q.map(dz)))), Q))), C = [u].concat(se(x)), [4, dX(e, E)];
                                        case 2:
                                            if (R = F.sent(), L = [], D = (null == (r = i.flip) ? void 0 : r.overflows) || [], d && L.push(R[O]), h && (Z = o, $ = a, void 0 === (J = A) && (J = !1), ee = dU(Z), en = dM(et = dk(dW(Z))), er = "x" === et ? ee === (J ? "end" : "start") ? "right" : "left" : "start" === ee ? "bottom" : "top", $.reference[en] > $.floating[en] && (er = dH(er)), P = [er, dH(er)], L.push(R[P[0]], R[P[1]])), D = se(D).concat([{
                                                    placement: o,
                                                    overflows: L
                                                }]), !L.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((j = C[M = ((null == (U = i.flip) ? void 0 : U.index) || 0) + 1]) && ("alignment" !== h || _ === dW(j) || D.every(function(e) {
                                                        return dW(e.placement) !== _ || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: M,
                                                        overflows: D
                                                    },
                                                    reset: {
                                                        placement: j
                                                    }
                                                }];
                                                if (!(W = null == (k = D.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : k.placement)) switch (y) {
                                                    case "bestFit":
                                                        (V = null == (z = D.filter(function(e) {
                                                            if (T) {
                                                                var t = dW(e.placement);
                                                                return t === _ || "y" === t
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
                                                        })[0]) ? void 0 : z[0]) && (W = V);
                                                        break;
                                                    case "initialPlacement":
                                                        W = u
                                                }
                                                if (o !== W) return [2, {
                                                    reset: {
                                                        placement: W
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
                pF = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return tn(function() {
                                var t, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R;
                                return tr(this, function(L) {
                                    switch (L.label) {
                                        case 0:
                                            return o = e.placement, i = e.rects, a = e.platform, u = e.elements, l = void 0 === (c = (s = dD(n, e)).apply) ? function() {} : c, [4, dX(e, on(s, ["apply"]))];
                                        case 1:
                                            if (f = L.sent(), d = dP(o), p = dU(o), h = "y" === dW(o), m = (v = i.floating).width, y = v.height, "top" !== d && "bottom" !== d) return [3, 3];
                                            return g = d, [4, null == a.isRTL ? void 0 : a.isRTL(u.floating)];
                                        case 2:
                                            return b = p === (L.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = d, g = "end" === p ? "top" : "bottom", L.label = 4;
                                        case 4:
                                            return w = y - f.top - f.bottom, S = m - f.left - f.right, E = dA(y - f[g], w), O = dA(m - f[b], S), _ = !e.middlewareData.shift, N = E, A = O, null != (t = e.middlewareData.shift) && t.enabled.x && (A = S), null != (r = e.middlewareData.shift) && r.enabled.y && (N = w), _ && !p && (x = dx(f.left, 0), T = dx(f.right, 0), I = dx(f.top, 0), C = dx(f.bottom, 0), h ? A = m - 2 * (0 !== x || 0 !== T ? x + T : dx(f.left, f.right)) : N = y - 2 * (0 !== I || 0 !== C ? I + C : dx(f.top, f.bottom))), [4, l(nE(eX({}, e), {
                                                availableWidth: A,
                                                availableHeight: N
                                            }))];
                                        case 5:
                                            return L.sent(), [4, a.getDimensions(u.floating)];
                                        case 6:
                                            if (R = L.sent(), m !== R.width || y !== R.height) return [2, {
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
                pB = function(e, t) {
                    var n;
                    return nE(eX({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return tn(function() {
                                var t, r, o, i, a, u, s;
                                return tr(this, function(c) {
                                    switch (c.label) {
                                        case 0:
                                            switch (t = e.rects, i = void 0 === (o = (r = dD(n, e)).strategy) ? "referenceHidden" : o, a = on(r, ["strategy"]), i) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, dX(e, nE(eX({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: u = dQ(c.sent(), t.reference),
                                                    referenceHidden: dZ(u)
                                                }
                                            }];
                                        case 3:
                                            return [4, dX(e, nE(eX({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: s = dQ(c.sent(), t.floating),
                                                    escaped: dZ(s)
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
                pK = function(e, t) {
                    return nE(eX({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                o = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? pR({
                                element: r.current,
                                padding: o
                            }).fn(t) : {} : r ? pR({
                                element: r,
                                padding: o
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                pH = eD.forwardRef(function(e, t) {
                    var n = e.children,
                        r = on(e, ["children"]),
                        o = eD.Children.toArray(n),
                        i = o.find(pq);
                    if (i) {
                        var a = i.props.children,
                            u = o.map(function(e) {
                                return e !== i ? e : eD.Children.count(a) > 1 ? eD.Children.only(null) : eD.isValidElement(a) ? a.props.children : null
                            });
                        return (0, eL.jsx)(pY, nE(eX({}, r), {
                            ref: t,
                            children: eD.isValidElement(a) ? eD.cloneElement(a, void 0, u) : null
                        }))
                    }
                    return (0, eL.jsx)(pY, nE(eX({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            pH.displayName = "Slot";
            var pY = eD.forwardRef(function(e, t) {
                var n = e.children,
                    r = on(e, ["children"]);
                if (eD.isValidElement(n)) {
                    var o, i, a, u, s, c = (s = (u = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in u && u.isReactWarning) ? o.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? o.props.ref : o.props.ref || o.ref;
                    return eD.cloneElement(n, nE(eX({}, function(e, t) {
                        var n = eX({}, t);
                        for (var r in t) ! function(r) {
                            var o = e[r],
                                i = t[r];
                            /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                i.apply(void 0, se(t)), o.apply(void 0, se(t))
                            } : o && (n[r] = o) : "style" === r ? n[r] = eX({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                        }(r);
                        return eX({}, e, n)
                    }(r, n.props)), {
                        ref: t ? dy(t, c) : c
                    }))
                }
                return eD.Children.count(n) > 1 ? eD.Children.only(null) : null
            });
            pY.displayName = "SlotClone";
            var pG = function(e) {
                var t = e.children;
                return (0, eL.jsx)(eL.Fragment, {
                    children: t
                })
            };

            function pq(e) {
                return eD.isValidElement(e) && e.type === pG
            }
            var pX = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = eD.forwardRef(function(e, n) {
                        var r = e.asChild,
                            o = on(e, ["asChild"]),
                            i = r ? pH : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, eL.jsx)(i, nE(eX({}, o), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), nE(eX({}, e), eV({}, t, n))
                }, {}),
                pQ = eD.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        o = e.height,
                        i = on(e, ["children", "width", "height"]);
                    return (0, eL.jsx)(pX.svg, nE(eX({}, i), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === o ? 5 : o,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, eL.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function pZ(e) {
                var t = eD.useRef(e);
                return eD.useEffect(function() {
                    t.current = e
                }), eD.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(se(r)))
                    }
                }, [])
            }
            pQ.displayName = "Arrow";
            var p$ = "Popper",
                pJ = e0(db(p$), 2),
                p0 = pJ[0],
                p1 = pJ[1],
                p2 = e0(p0(p$), 2),
                p4 = p2[0],
                p3 = p2[1],
                p5 = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = e0(eD.useState(null), 2),
                        o = r[0],
                        i = r[1];
                    return (0, eL.jsx)(p4, {
                        scope: t,
                        anchor: o,
                        onAnchorChange: i,
                        children: n
                    })
                };
            p5.displayName = p$;
            var p6 = "PopperAnchor",
                p8 = eD.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        o = on(e, ["__scopePopper", "virtualRef"]),
                        i = p3(p6, n),
                        a = eD.useRef(null),
                        u = dg(t, a);
                    return eD.useEffect(function() {
                        i.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, eL.jsx)(pX.div, nE(eX({}, o), {
                        ref: u
                    }))
                });
            p8.displayName = p6;
            var p7 = "PopperContent",
                p9 = e0(p0(p7), 2),
                he = p9[0],
                ht = p9[1],
                hn = eD.forwardRef(function(e, t) {
                    var n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S, E, O, _, N, A, x, T, I, C, R, L, D, P, U, k, M, j, W, z, V, F, B, K, H, Y, G, q, X, Q, Z, $, J, ee, et, en, er = e.__scopePopper,
                        eo = e.side,
                        ei = e.sideOffset,
                        ea = e.align,
                        eu = void 0 === ea ? "center" : ea,
                        es = e.alignOffset,
                        ec = e.arrowPadding,
                        el = e.avoidCollisions,
                        ef = void 0 === el || el,
                        ed = e.collisionBoundary,
                        ep = void 0 === ed ? [] : ed,
                        eh = e.collisionPadding,
                        ev = void 0 === eh ? 0 : eh,
                        em = e.sticky,
                        ey = e.hideWhenDetached,
                        eg = e.updatePositionStrategy,
                        eb = void 0 === eg ? "optimized" : eg,
                        ew = e.onPlaced,
                        eS = on(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        eE = p3(p7, er),
                        eO = e0(eD.useState(null), 2),
                        e_ = eO[0],
                        eN = eO[1],
                        eA = dg(t, function(e) {
                            return eN(e)
                        }),
                        ex = e0(eD.useState(null), 2),
                        eT = ex[0],
                        eI = ex[1],
                        eC = (r = (n = e0(eD.useState(void 0), 2))[0], o = n[1], dE(function() {
                            if (eT) {
                                o({
                                    width: eT.offsetWidth,
                                    height: eT.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                a = Array.isArray(i) ? i[0] : i;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = eT.offsetWidth, n = eT.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(eT, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(eT)
                                    }
                            }
                            o(void 0)
                        }, [eT]), r),
                        eR = null != (X = null == eC ? void 0 : eC.width) ? X : 0,
                        eP = null != (Q = null == eC ? void 0 : eC.height) ? Q : 0,
                        ek = "number" == typeof ev ? ev : eX({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, ev),
                        eM = Array.isArray(ep) ? ep : [ep],
                        ej = eM.length > 0,
                        eW = {
                            padding: ek,
                            boundary: eM.filter(ha),
                            altBoundary: ej
                        },
                        ez = (u = void 0 === (a = (i = {
                            strategy: "fixed",
                            placement: (void 0 === eo ? "bottom" : eo) + ("center" !== eu ? "-" + eu : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return pC.apply(void 0, se(t).concat([{
                                    animationFrame: "always" === eb
                                }]))
                            },
                            elements: {
                                reference: eE.anchor
                            },
                            middleware: [pj({
                                mainAxis: (void 0 === ei ? 0 : ei) + eP,
                                alignmentAxis: void 0 === es ? 0 : es
                            }), ef && pW(eX({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === em ? "partial" : em) ? pz() : void 0
                            }, eW)), ef && pV(eX({}, eW)), pF(nE(eX({}, eW), {
                                apply: function(e) {
                                    var t = e.elements,
                                        n = e.rects,
                                        r = e.availableWidth,
                                        o = e.availableHeight,
                                        i = n.reference,
                                        a = i.width,
                                        u = i.height,
                                        s = t.floating.style;
                                    s.setProperty("--radix-popper-available-width", "".concat(r, "px")), s.setProperty("--radix-popper-available-height", "".concat(o, "px")), s.setProperty("--radix-popper-anchor-width", "".concat(a, "px")), s.setProperty("--radix-popper-anchor-height", "".concat(u, "px"))
                                }
                            })), eT && pK({
                                element: eT,
                                padding: void 0 === ec ? 0 : ec
                            }), hu({
                                arrowWidth: eR,
                                arrowHeight: eP
                            }), void 0 !== ey && ey && pB(eX({
                                strategy: "referenceHidden"
                            }, eW))]
                        }).placement) ? "bottom" : a, c = void 0 === (s = i.strategy) ? "absolute" : s, f = void 0 === (l = i.middleware) ? [] : l, d = i.platform, v = (h = void 0 === (p = i.elements) ? {} : p).reference, m = h.floating, g = void 0 === (y = i.transform) || y, b = i.whileElementsMounted, w = i.open, E = (S = e0(eD.useState({
                            x: 0,
                            y: 0,
                            strategy: c,
                            placement: u,
                            middlewareData: {},
                            isPositioned: !1
                        }), 2))[0], O = S[1], N = (_ = e0(eD.useState(f), 2))[0], A = _[1], pP(N, f) || A(f), T = (x = e0(eD.useState(null), 2))[0], I = x[1], R = (C = e0(eD.useState(null), 2))[0], L = C[1], D = eD.useCallback(function(e) {
                            e !== M.current && (M.current = e, I(e))
                        }, []), P = eD.useCallback(function(e) {
                            e !== j.current && (j.current = e, L(e))
                        }, []), U = v || T, k = m || R, M = eD.useRef(null), j = eD.useRef(null), W = eD.useRef(E), z = null != b, V = pM(b), F = pM(d), B = pM(w), K = eD.useCallback(function() {
                            if (M.current && j.current) {
                                var e = {
                                    placement: u,
                                    strategy: c,
                                    middleware: N
                                };
                                F.current && (e.platform = F.current), pL(M.current, j.current, e).then(function(e) {
                                    var t = nE(eX({}, e), {
                                        isPositioned: !1 !== B.current
                                    });
                                    H.current && !pP(W.current, t) && (W.current = t, eU.flushSync(function() {
                                        O(t)
                                    }))
                                })
                            }
                        }, [N, u, c, F, B]), pD(function() {
                            !1 === w && W.current.isPositioned && (W.current.isPositioned = !1, O(function(e) {
                                return nE(eX({}, e), {
                                    isPositioned: !1
                                })
                            }))
                        }, [w]), H = eD.useRef(!1), pD(function() {
                            return H.current = !0,
                                function() {
                                    H.current = !1
                                }
                        }, []), pD(function() {
                            if (U && (M.current = U), k && (j.current = k), U && k) {
                                if (V.current) return V.current(U, k, K);
                                K()
                            }
                        }, [U, k, K, V, z]), Y = eD.useMemo(function() {
                            return {
                                reference: M,
                                floating: j,
                                setReference: D,
                                setFloating: P
                            }
                        }, [D, P]), G = eD.useMemo(function() {
                            return {
                                reference: U,
                                floating: k
                            }
                        }, [U, k]), q = eD.useMemo(function() {
                            var e = {
                                position: c,
                                left: 0,
                                top: 0
                            };
                            if (!G.floating) return e;
                            var t = pk(G.floating, E.x),
                                n = pk(G.floating, E.y);
                            return g ? eX(nE(eX({}, e), {
                                transform: "translate(" + t + "px, " + n + "px)"
                            }), pU(G.floating) >= 1.5 && {
                                willChange: "transform"
                            }) : {
                                position: c,
                                left: t,
                                top: n
                            }
                        }, [c, g, G.floating, E.x, E.y]), eD.useMemo(function() {
                            return nE(eX({}, E), {
                                update: K,
                                refs: Y,
                                elements: G,
                                floatingStyles: q
                            })
                        }, [E, K, Y, G, q])),
                        eF = ez.refs,
                        eB = ez.floatingStyles,
                        eK = ez.placement,
                        eH = ez.isPositioned,
                        eY = ez.middlewareData,
                        eG = e0(hs(eK), 2),
                        eq = eG[0],
                        eQ = eG[1],
                        eZ = pZ(ew);
                    dE(function() {
                        eH && (null == eZ || eZ())
                    }, [eH, eZ]);
                    var e$ = null == (Z = eY.arrow) ? void 0 : Z.x,
                        eJ = null == ($ = eY.arrow) ? void 0 : $.y,
                        e1 = (null == (J = eY.arrow) ? void 0 : J.centerOffset) !== 0,
                        e2 = e0(eD.useState(), 2),
                        e4 = e2[0],
                        e3 = e2[1];
                    return dE(function() {
                        e_ && e3(window.getComputedStyle(e_).zIndex)
                    }, [e_]), (0, eL.jsx)("div", {
                        ref: eF.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: eX(nE(eX({}, eB), eV({
                            transform: eH ? eB.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: e4
                        }, "--radix-popper-transform-origin", [null == (ee = eY.transformOrigin) ? void 0 : ee.x, null == (et = eY.transformOrigin) ? void 0 : et.y].join(" "))), (null == (en = eY.hide) ? void 0 : en.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, eL.jsx)(he, {
                            scope: er,
                            placedSide: eq,
                            onArrowChange: eI,
                            arrowX: e$,
                            arrowY: eJ,
                            shouldHideArrow: e1,
                            children: (0, eL.jsx)(pX.div, nE(eX({
                                "data-side": eq,
                                "data-align": eQ
                            }, eS), {
                                ref: eA,
                                style: nE(eX({}, eS.style), {
                                    animation: eH ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            hn.displayName = p7;
            var hr = "PopperArrow",
                ho = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                hi = eD.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        o = on(e, ["__scopePopper"]),
                        i = ht(hr, r),
                        a = ho[i.placedSide];
                    return (0, eL.jsx)("span", {
                        ref: i.onArrowChange,
                        style: (eV(n = {
                            position: "absolute",
                            left: i.arrowX,
                            top: i.arrowY
                        }, a, 0), eV(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [i.placedSide]), eV(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [i.placedSide]), eV(n, "visibility", i.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, eL.jsx)(pQ, nE(eX({}, o), {
                            ref: t,
                            style: nE(eX({}, o.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function ha(e) {
                return null !== e
            }
            hi.displayName = hr;
            var hu = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, o, i, a, u = t.placement,
                            s = t.rects,
                            c = t.middlewareData,
                            l = (null == (o = c.arrow) ? void 0 : o.centerOffset) !== 0,
                            f = l ? 0 : e.arrowWidth,
                            d = l ? 0 : e.arrowHeight,
                            p = e0(hs(u), 2),
                            h = p[0],
                            v = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [p[1]],
                            m = (null != (n = null == (i = c.arrow) ? void 0 : i.x) ? n : 0) + f / 2,
                            y = (null != (r = null == (a = c.arrow) ? void 0 : a.y) ? r : 0) + d / 2,
                            g = "",
                            b = "";
                        return "bottom" === h ? (g = l ? v : "".concat(m, "px"), b = "".concat(-d, "px")) : "top" === h ? (g = l ? v : "".concat(m, "px"), b = "".concat(s.floating.height + d, "px")) : "right" === h ? (g = "".concat(-d, "px"), b = l ? v : "".concat(y, "px")) : "left" === h && (g = "".concat(s.floating.width + d, "px"), b = l ? v : "".concat(y, "px")), {
                            data: {
                                x: g,
                                y: b
                            }
                        }
                    }
                }
            };

            function hs(e) {
                var t = e0(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var hc = eD.forwardRef(function(e, t) {
                var n, r, o = e.container,
                    i = on(e, ["container"]),
                    a = e0(eD.useState(!1), 2),
                    u = a[0],
                    s = a[1];
                dE(function() {
                    return s(!0)
                }, []);
                var c = o || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return c ? ek().createPortal((0, eL.jsx)(pX.div, nE(eX({}, i), {
                    ref: t
                })), c) : null
            });
            hc.displayName = "Portal";
            var hl = function(e) {
                var t, n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g = e.present,
                    b = e.children,
                    w = (t = g, i = (o = e0(eD.useState(), 2))[0], a = o[1], u = eD.useRef({}), s = eD.useRef(t), c = eD.useRef("none"), f = (l = e0((n = t ? "mounted" : "unmounted", r = {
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
                    }, eD.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = l[1], eD.useEffect(function() {
                        var e = hf(u.current);
                        c.current = "mounted" === f ? e : "none"
                    }, [f]), dE(function() {
                        var e = u.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                o = hf(e);
                            t ? d("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== o ? d("ANIMATION_OUT") : d("UNMOUNT"), s.current = t
                        }
                    }, [t, d]), dE(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = hf(u.current).includes(e.animationName);
                                    if (e.target === i && r && (d("ANIMATION_END"), !s.current)) {
                                        var o = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === i && (c.current = hf(u.current))
                                };
                            return i.addEventListener("animationstart", o), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", o), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [i, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: eD.useCallback(function(e) {
                            e && (u.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    S = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : eD.Children.only(b),
                    E = dg(w.ref, (y = (m = null == (h = Object.getOwnPropertyDescriptor((p = S).props, "ref")) ? void 0 : h.get) && "isReactWarning" in m && m.isReactWarning) ? p.ref : (y = (m = null == (v = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : v.get) && "isReactWarning" in m && m.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || w.isPresent ? eD.cloneElement(S, {
                    ref: E
                }) : null
            };

            function hf(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            hl.displayName = "Presence";
            var hd = eD.forwardRef(function(e, t) {
                return (0, eL.jsx)(pX.span, nE(eX({}, e), {
                    ref: t,
                    style: eX({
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
                    }, e.style)
                }))
            });
            hd.displayName = "VisuallyHidden";
            var hp = e0(db("Tooltip", [p1]), 2),
                hh = hp[0];
            hp[1];
            var hv = p1(),
                hm = "TooltipProvider",
                hy = "tooltip.open",
                hg = e0(hh(hm), 2),
                hb = hg[0],
                hw = hg[1],
                hS = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        o = void 0 === r ? 300 : r,
                        i = e.disableHoverableContent,
                        a = e.children,
                        u = e0(eD.useState(!0), 2),
                        s = u[0],
                        c = u[1],
                        l = eD.useRef(!1),
                        f = eD.useRef(0);
                    return eD.useEffect(function() {
                        var e = f.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, eL.jsx)(hb, {
                        scope: t,
                        isOpenDelayed: s,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: eD.useCallback(function() {
                            window.clearTimeout(f.current), c(!1)
                        }, []),
                        onClose: eD.useCallback(function() {
                            window.clearTimeout(f.current), f.current = window.setTimeout(function() {
                                return c(!0)
                            }, o)
                        }, [o]),
                        isPointerInTransitRef: l,
                        onPointerInTransitChange: eD.useCallback(function(e) {
                            l.current = e
                        }, []),
                        disableHoverableContent: void 0 !== i && i,
                        children: a
                    })
                };
            hS.displayName = hm;
            var hE = "Tooltip",
                hO = e0(hh(hE), 2),
                h_ = hO[0],
                hN = hO[1],
                hA = function(e) {
                    var t, n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g, b, w, S = e.__scopeTooltip,
                        E = e.children,
                        O = e.open,
                        _ = e.defaultOpen,
                        N = e.onOpenChange,
                        A = e.disableHoverableContent,
                        x = e.delayDuration,
                        T = hw(hE, e.__scopeTooltip),
                        I = hv(S),
                        C = e0(eD.useState(null), 2),
                        R = C[0],
                        L = C[1],
                        D = (c = (s = e0(eD.useState(dO()), 2))[0], l = s[1], dE(function() {
                            l(function(e) {
                                return null != e ? e : String(d_++)
                            })
                        }, [void 0]), c ? "radix-".concat(c) : ""),
                        P = eD.useRef(0),
                        U = null != A ? A : T.disableHoverableContent,
                        k = null != x ? x : T.delayDuration,
                        M = eD.useRef(!1),
                        j = e0((d = (f = {
                            prop: O,
                            defaultProp: void 0 !== _ && _,
                            onChange: function(e) {
                                e ? (T.onOpen(), document.dispatchEvent(new CustomEvent(hy))) : T.onClose(), null == N || N(e)
                            }
                        }).prop, m = (v = e0((n = (t = {
                            defaultProp: f.defaultProp,
                            onChange: h = void 0 === (p = f.onChange) ? function() {} : p
                        }).defaultProp, r = t.onChange, i = e0(o = eD.useState(n), 1)[0], a = eD.useRef(i), u = pZ(r), eD.useEffect(function() {
                            a.current !== i && (u(i), a.current = i)
                        }, [i, a, u]), o), 2))[0], y = v[1], b = (g = void 0 !== d) ? d : m, w = pZ(h), [b, eD.useCallback(function(e) {
                            if (g) {
                                var t = "function" == typeof e ? e(d) : e;
                                t !== d && w(t)
                            } else y(e)
                        }, [g, d, y, w])]), 2),
                        W = j[0],
                        z = void 0 !== W && W,
                        V = j[1],
                        F = eD.useMemo(function() {
                            return z ? M.current ? "delayed-open" : "instant-open" : "closed"
                        }, [z]),
                        B = eD.useCallback(function() {
                            window.clearTimeout(P.current), P.current = 0, M.current = !1, V(!0)
                        }, [V]),
                        K = eD.useCallback(function() {
                            window.clearTimeout(P.current), P.current = 0, V(!1)
                        }, [V]),
                        H = eD.useCallback(function() {
                            window.clearTimeout(P.current), P.current = window.setTimeout(function() {
                                M.current = !0, V(!0), P.current = 0
                            }, k)
                        }, [k, V]);
                    return eD.useEffect(function() {
                        return function() {
                            P.current && (window.clearTimeout(P.current), P.current = 0)
                        }
                    }, []), (0, eL.jsx)(p5, nE(eX({}, I), {
                        children: (0, eL.jsx)(h_, {
                            scope: S,
                            contentId: D,
                            open: z,
                            stateAttribute: F,
                            trigger: R,
                            onTriggerChange: L,
                            onTriggerEnter: eD.useCallback(function() {
                                T.isOpenDelayed ? H() : B()
                            }, [T.isOpenDelayed, H, B]),
                            onTriggerLeave: eD.useCallback(function() {
                                U ? K() : (window.clearTimeout(P.current), P.current = 0)
                            }, [K, U]),
                            onOpen: B,
                            onClose: K,
                            disableHoverableContent: U,
                            children: E
                        })
                    }))
                };
            hA.displayName = hE;
            var hx = "TooltipTrigger",
                hT = eD.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = on(e, ["__scopeTooltip"]),
                        o = hN(hx, n),
                        i = hw(hx, n),
                        a = hv(n),
                        u = dg(t, eD.useRef(null), o.onTriggerChange),
                        s = eD.useRef(!1),
                        c = eD.useRef(!1),
                        l = eD.useCallback(function() {
                            return s.current = !1
                        }, []);
                    return eD.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", l)
                        }
                    }, [l]), (0, eL.jsx)(p8, nE(eX({
                        asChild: !0
                    }, a), {
                        children: (0, eL.jsx)(pX.button, nE(eX({
                            "aria-describedby": o.open ? o.contentId : void 0,
                            "data-state": o.stateAttribute
                        }, r), {
                            ref: u,
                            onPointerMove: dv(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (c.current || i.isPointerInTransitRef.current || (o.onTriggerEnter(), c.current = !0))
                            }),
                            onPointerLeave: dv(e.onPointerLeave, function() {
                                o.onTriggerLeave(), c.current = !1
                            }),
                            onPointerDown: dv(e.onPointerDown, function() {
                                s.current = !0, document.addEventListener("pointerup", l, {
                                    once: !0
                                })
                            }),
                            onFocus: dv(e.onFocus, function() {
                                s.current || o.onOpen()
                            }),
                            onBlur: dv(e.onBlur, o.onClose),
                            onClick: dv(e.onClick, o.onClose)
                        }))
                    }))
                });
            hT.displayName = hx;
            var hI = "TooltipPortal",
                hC = e0(hh(hI, {
                    forceMount: void 0
                }), 2),
                hR = hC[0],
                hL = hC[1],
                hD = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        i = hN(hI, t);
                    return (0, eL.jsx)(hR, {
                        scope: t,
                        forceMount: n,
                        children: (0, eL.jsx)(hl, {
                            present: n || i.open,
                            children: (0, eL.jsx)(hc, {
                                asChild: !0,
                                container: o,
                                children: r
                            })
                        })
                    })
                };
            hD.displayName = hI;
            var hP = "TooltipContent",
                hU = eD.forwardRef(function(e, t) {
                    var n = hL(hP, e.__scopeTooltip),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = e.side,
                        a = void 0 === i ? "top" : i,
                        u = on(e, ["forceMount", "side"]),
                        s = hN(hP, e.__scopeTooltip);
                    return (0, eL.jsx)(hl, {
                        present: o || s.open,
                        children: s.disableHoverableContent ? (0, eL.jsx)(hz, nE(eX({
                            side: a
                        }, u), {
                            ref: t
                        })) : (0, eL.jsx)(hk, nE(eX({
                            side: a
                        }, u), {
                            ref: t
                        }))
                    })
                }),
                hk = eD.forwardRef(function(e, t) {
                    var n = hN(hP, e.__scopeTooltip),
                        r = hw(hP, e.__scopeTooltip),
                        o = eD.useRef(null),
                        i = dg(t, o),
                        a = e0(eD.useState(null), 2),
                        u = a[0],
                        s = a[1],
                        c = n.trigger,
                        l = n.onClose,
                        f = o.current,
                        d = r.onPointerInTransitChange,
                        p = eD.useCallback(function() {
                            s(null), d(!1)
                        }, [d]),
                        h = eD.useCallback(function(e, t) {
                            var n, r, o, i, a, u, c = e.currentTarget,
                                l = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                f = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        o = Math.abs(t.right - e.x),
                                        i = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, o, i)) {
                                        case i:
                                            return "left";
                                        case o:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(l, c.getBoundingClientRect()),
                                p = function(e, t) {
                                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : 5,
                                        r = [];
                                    switch (t) {
                                        case "top":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y + n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "bottom":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y - n
                                            });
                                            break;
                                        case "left":
                                            r.push({
                                                x: e.x + n,
                                                y: e.y - n
                                            }, {
                                                x: e.x + n,
                                                y: e.y + n
                                            });
                                            break;
                                        case "right":
                                            r.push({
                                                x: e.x - n,
                                                y: e.y - n
                                            }, {
                                                x: e.x - n,
                                                y: e.y + n
                                            })
                                    }
                                    return r
                                }(l, f),
                                h = (r = (n = t.getBoundingClientRect()).top, o = n.right, i = n.bottom, [{
                                    x: a = n.left,
                                    y: r
                                }, {
                                    x: o,
                                    y: r
                                }, {
                                    x: o,
                                    y: i
                                }, {
                                    x: a,
                                    y: i
                                }]);
                            s(((u = se(p).concat(se(h)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var o = t[t.length - 1],
                                            i = t[t.length - 2];
                                        if ((o.x - i.x) * (r.y - i.y) >= (o.y - i.y) * (r.x - i.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var a = [], u = e.length - 1; u >= 0; u--) {
                                    for (var s = e[u]; a.length >= 2;) {
                                        var c = a[a.length - 1],
                                            l = a[a.length - 2];
                                        if ((c.x - l.x) * (s.y - l.y) >= (c.y - l.y) * (s.x - l.x)) a.pop();
                                        else break
                                    }
                                    a.push(s)
                                }
                                return (a.pop(), 1 === t.length && 1 === a.length && t[0].x === a[0].x && t[0].y === a[0].y) ? t : t.concat(a)
                            }(u))), d(!0)
                        }, [d]);
                    return eD.useEffect(function() {
                        return function() {
                            return p()
                        }
                    }, [p]), eD.useEffect(function() {
                        if (c && f) {
                            var e = function(e) {
                                    return h(e, f)
                                },
                                t = function(e) {
                                    return h(e, c)
                                };
                            return c.addEventListener("pointerleave", e), f.addEventListener("pointerleave", t),
                                function() {
                                    c.removeEventListener("pointerleave", e), f.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [c, f, h, p]), eD.useEffect(function() {
                        if (u) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == c ? void 0 : c.contains(t)) || (null == f ? void 0 : f.contains(t)),
                                    o = ! function(e, t) {
                                        for (var n = e.x, r = e.y, o = !1, i = 0, a = t.length - 1; i < t.length; a = i++) {
                                            var u = t[i].x,
                                                s = t[i].y,
                                                c = t[a].x,
                                                l = t[a].y;
                                            s > r != l > r && n < (c - u) * (r - s) / (l - s) + u && (o = !o)
                                        }
                                        return o
                                    }(n, u);
                                r ? p() : o && (p(), l())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [c, f, u, l, p]), (0, eL.jsx)(hz, nE(eX({}, e), {
                        ref: i
                    }))
                }),
                hM = e0(hh(hE, {
                    isInside: !1
                }), 2),
                hj = hM[0],
                hW = hM[1],
                hz = eD.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        o = e["aria-label"],
                        i = e.onEscapeKeyDown,
                        a = e.onPointerDownOutside,
                        u = on(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        s = hN(hP, n),
                        c = hv(n),
                        l = s.onClose;
                    return eD.useEffect(function() {
                        return document.addEventListener(hy, l),
                            function() {
                                return document.removeEventListener(hy, l)
                            }
                    }, [l]), eD.useEffect(function() {
                        if (s.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(s.trigger)) && l()
                            };
                            return window.addEventListener("scroll", e, {
                                    capture: !0
                                }),
                                function() {
                                    return window.removeEventListener("scroll", e, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [s.trigger, l]), (0, eL.jsx)(dS.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: i,
                        onPointerDownOutside: a,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: l,
                        children: (0, eL.jsxs)(hn, nE(eX({
                            "data-state": s.stateAttribute
                        }, c, u), {
                            ref: t,
                            style: eX({}, u.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, eL.jsx)(pG, {
                                children: r
                            }), (0, eL.jsx)(hj, {
                                scope: n,
                                isInside: !0,
                                children: (0, eL.jsx)(hd, {
                                    id: s.contentId,
                                    role: "tooltip",
                                    children: o || r
                                })
                            })]
                        }))
                    })
                });
            hU.displayName = hP;
            var hV = "TooltipArrow",
                hF = eD.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = on(e, ["__scopeTooltip"]),
                        o = hv(n);
                    return hW(hV, n).isInside ? null : (0, eL.jsx)(hi, nE(eX({}, o, r), {
                        ref: t
                    }))
                });

            function hB(e) {
                var t = e.position,
                    n = e.hasBeak,
                    r = e.title,
                    o = e.description,
                    i = e.ariaLabel,
                    a = e.delayDurationMs,
                    u = e.children,
                    s = e.open,
                    c = e.onOpenChange,
                    l = e.contentClassName,
                    f = e0(t.split("-"), 2),
                    d = f[0],
                    p = f[1],
                    h = null != i ? i : "string" == typeof r && null == o ? r : void 0;
                return eD.createElement(hS, {
                    delayDuration: void 0 === a ? 500 : a
                }, eD.createElement(hA, {
                    open: s,
                    onOpenChange: c
                }, u, eD.createElement(hD, null, eD.createElement(hU, {
                    side: d,
                    align: p,
                    "aria-label": h,
                    className: di("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", l),
                    sideOffset: 5
                }, (void 0 === n || n) && eD.createElement(hF, {
                    asChild: !0
                }, eD.createElement(dh, {
                    className: "content-[var(--inverse-surface-0)]"
                })), eD.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, eD.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), o && eD.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, o))))))
            }

            function hK(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return eD.createElement(hT, {
                    asChild: n,
                    className: r
                }, t)
            }
            hF.displayName = hV;
            var hH = "opacity-[0.5]";

            function hY(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function hG() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = hY(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : hY(t[e], null)
                        }
                    }
                }
            }

            function hq() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return eD.useCallback(hG.apply(void 0, se(t)), t)
            }
            var hX = Symbol.for("react.lazy"),
                hQ = eD[" use ".trim().toString()];

            function hZ(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, eH._)(e)) === "object" && "$$typeof" in e && e.$$typeof === hX && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, eH._)(t)) === "object" && null !== t && "then" in t
            }
            var h$ = ((i = eD.forwardRef(function(e, t) {
                    var n = e.children,
                        r = on(e, ["children"]);
                    if (hZ(n) && "function" == typeof hQ && (n = hQ(n._payload)), eD.isValidElement(n)) {
                        var o, i, a, u, s, c = (s = (u = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in u && u.isReactWarning) ? o.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                            l = function(e, t) {
                                var n = eX({}, t);
                                for (var r in t) ! function(r) {
                                    var o = e[r],
                                        i = t[r];
                                    /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = i.apply(void 0, se(t));
                                        return o.apply(void 0, se(t)), r
                                    } : o && (n[r] = o) : "style" === r ? n[r] = eX({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                }(r);
                                return eX({}, e, n)
                            }(r, n.props);
                        return n.type !== eD.Fragment && (l.ref = t ? hG(t, c) : c), eD.cloneElement(n, l)
                    }
                    return eD.Children.count(n) > 1 ? eD.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), I = i, (C = eD.forwardRef(function(e, t) {
                    var n = e.children,
                        r = on(e, ["children"]);
                    hZ(n) && "function" == typeof hQ && (n = hQ(n._payload));
                    var o = eD.Children.toArray(n),
                        i = o.find(h0);
                    if (i) {
                        var a = i.props.children,
                            u = o.map(function(e) {
                                return e !== i ? e : eD.Children.count(a) > 1 ? eD.Children.only(null) : eD.isValidElement(a) ? a.props.children : null
                            });
                        return (0, eL.jsx)(I, nE(eX({}, r), {
                            ref: t,
                            children: eD.isValidElement(a) ? eD.cloneElement(a, void 0, u) : null
                        }))
                    }
                    return (0, eL.jsx)(I, nE(eX({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), C),
                hJ = Symbol("radix.slottable");

            function h0(e) {
                return eD.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === hJ
            }
            var h1 = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                h2 = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                h4 = {
                    Large: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Medium: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    Small: {
                        circular: "radius-circle",
                        square: "radius-medium"
                    },
                    XSmall: {
                        circular: "radius-circle",
                        square: "radius-small"
                    }
                },
                h3 = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                h5 = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                h6 = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                h8 = {
                    Default: {
                        Emphasis: "content-action-emphasis",
                        Standard: "content-action-standard",
                        Alert: "content-action-alert",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-emphasis",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-alert",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                h7 = {
                    Default: {
                        Emphasis: "content-action-standard",
                        Standard: "content-action-standard",
                        Alert: "content-action-standard",
                        Utility: "content-emphasis",
                        OverMedia: "content-emphasis"
                    },
                    Inverse: {
                        Emphasis: "content-inverse-action-standard",
                        Standard: "content-inverse-action-standard",
                        Alert: "content-inverse-action-standard",
                        Utility: "content-inverse-emphasis",
                        OverMedia: "content-inverse-emphasis"
                    }
                },
                h9 = (0, eD.forwardRef)(function(e, t) {
                    var n, r = dr([e, t]),
                        o = r[0],
                        i = r.slice(1),
                        a = o.className,
                        u = o.icon,
                        s = o.ariaLabel,
                        c = o.isDisabled,
                        l = void 0 !== c && c,
                        f = o.isCircular,
                        d = o.isSelected,
                        p = o.size,
                        h = void 0 === p ? "Large" : p,
                        v = o.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        y = o.iconColor,
                        g = void 0 === y ? "Default" : y,
                        b = o.asChild,
                        w = o.children,
                        S = on(o, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        E = e0(i, 1)[0];
                    n = l ? h5[m] : void 0 !== d && d ? h6[m] : h3[m];
                    var O = di("foundation-web-icon-button", l ? hH : [da, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", h1[h], h4[h][void 0 !== f && f ? "circular" : "square"], n, a),
                        _ = eP().createElement(eP().Fragment, null, eP().createElement(du, null), eP().createElement("span", {
                            className: di("icon", u, h2[h], l ? h7[g][m] : h8[g][m])
                        }));
                    if (b) {
                        S.as;
                        var N = on(S, ["as"]),
                            A = eP().Children.only(w);
                        return eP().createElement(h$, nE(eX({
                            ref: E
                        }, N), {
                            className: O,
                            "aria-label": s,
                            "aria-disabled": l || void 0
                        }), eP().cloneElement(A, {}, _))
                    }
                    if ("a" === S.as) {
                        S.as;
                        var x = S.href,
                            T = on(S, ["as", "href"]);
                        return eP().createElement("a", nE(eX({
                            ref: E
                        }, T), {
                            "aria-label": s,
                            "aria-disabled": l,
                            href: l ? void 0 : x,
                            className: O
                        }), _)
                    }
                    S.as;
                    var I = on(S, ["as"]);
                    return eP().createElement("button", nE(eX({
                        ref: E,
                        type: "button"
                    }, I), {
                        "aria-label": s,
                        disabled: l,
                        className: O
                    }), _)
                }),
                ve = function(e) {
                    var t = e.width,
                        n = e.height;
                    return eP().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, eP().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                vt = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                vn = eP().forwardRef(function(e, t) {
                    var n = dr([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        i = r.name,
                        a = r.size,
                        u = r.className,
                        s = (r.children, on(r, ["name", "size", "className", "children"])),
                        c = e0(o, 1)[0];
                    return eP().createElement("span", eX({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: di("grow-0 shrink-0 basis-auto icon", i, vt[void 0 === a ? "Medium" : a], u)
                    }, s))
                });
            vn.displayName = "Icon";
            var vr = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                vo = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                vi = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                va = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                vu = (0, eD.forwardRef)(function(e, t) {
                    var n = dr([e, t]),
                        r = n[0],
                        o = n.slice(1),
                        i = r.children,
                        a = r.className,
                        u = r.style,
                        s = r.isDisabled,
                        c = void 0 !== s && s,
                        l = r.isLoading,
                        f = void 0 !== l && l,
                        d = r.icon,
                        p = r.size,
                        h = void 0 === p ? "Large" : p,
                        v = r.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        y = r.asChild,
                        g = on(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = e0(o, 1)[0],
                        w = di("foundation-web-button", c ? hH : [da, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", vo[h], c ? va[m] : vi[m], a),
                        S = eX({
                            textDecoration: "none"
                        }, u),
                        E = function(e) {
                            return eP().createElement(eP().Fragment, null, eP().createElement(du, null), f && eP().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, eP().createElement(ve, {
                                width: vr[h],
                                height: vr[h]
                            })), eP().createElement("span", {
                                className: di("flex items-center min-width-0", "Large" === h || "Medium" === h ? "gap-small" : "gap-xsmall", f && "invisible")
                            }, d && eP().createElement(vn, {
                                name: d,
                                size: h
                            }), eP().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (y) {
                        g.as;
                        var O = on(g, ["as"]),
                            _ = eP().Children.only(i);
                        return eP().createElement(h$, nE(eX({
                            ref: b
                        }, O), {
                            className: w,
                            style: S,
                            "aria-disabled": c || void 0
                        }), eP().cloneElement(_, {}, E(_.props.children)))
                    }
                    if ("a" === g.as) {
                        g.as;
                        var N = g.href,
                            A = on(g, ["as", "href"]);
                        return eP().createElement("a", nE(eX({
                            ref: b
                        }, A), {
                            "aria-disabled": c,
                            href: c ? void 0 : N,
                            className: w,
                            style: S
                        }), E(i))
                    }
                    g.as;
                    var x = on(g, ["as"]);
                    return eP().createElement("button", nE(eX({
                        ref: b,
                        type: "button"
                    }, x), {
                        disabled: c,
                        className: w,
                        style: S
                    }), E(i))
                }),
                vs = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                vc = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                vl = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        o = e.className,
                        i = on(e, ["variant", "size", "isCircular", "className"]);
                    return eP().createElement("button", eX({
                        type: "button",
                        className: di("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", da, vc[t], vs[n], r && "radius-circle", o)
                    }, i), eP().createElement(du, null), eP().createElement(vn, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function vf(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    o = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === o || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function vd() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                var r = t[0];
                if (1 === t.length) return r;
                var o = function() {
                    var e = t.map(function(e) {
                        return {
                            useScope: e(),
                            scopeName: e.scopeName
                        }
                    });
                    return function(t) {
                        var n = e.reduce(function(e, n) {
                            var r = n.useScope,
                                o = n.scopeName;
                            return eX({}, e, r(t)["__scope".concat(o)])
                        }, {});
                        return eD.useMemo(function() {
                            return eV({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return o.scopeName = r.scopeName, o
            }
            var vp = (null == (et = globalThis) ? void 0 : et.document) ? eD.useLayoutEffect : function() {},
                vh = eD[" useId ".trim().toString()] || function() {},
                vv = 0;

            function vm(e) {
                var t = e0(eD.useState(vh()), 2),
                    n = t[0],
                    r = t[1];
                return vp(function() {
                    e || r(function(e) {
                        return null != e ? e : String(vv++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function vy(e) {
                var t = eD.useRef(e);
                return eD.useEffect(function() {
                    t.current = e
                }), eD.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(se(r)))
                    }
                }, [])
            }
            var vg = window.RadixUI["react-focus-scope"];

            function vb(e) {
                var t, n, r = (t = e, (n = eD.forwardRef(function(e, t) {
                        var n = e.children,
                            r = on(e, ["children"]);
                        if (eD.isValidElement(n)) {
                            var o, i, a, u, s, c = (s = (u = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in u && u.isReactWarning) ? o.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                l = function(e, t) {
                                    var n = eX({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            i = t[r];
                                        /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            i.apply(void 0, se(t)), o.apply(void 0, se(t))
                                        } : o && (n[r] = o) : "style" === r ? n[r] = eX({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                    }(r);
                                    return eX({}, e, n)
                                }(r, n.props);
                            return n.type !== eD.Fragment && (l.ref = t ? hG(t, c) : c), eD.cloneElement(n, l)
                        }
                        return eD.Children.count(n) > 1 ? eD.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = eD.forwardRef(function(e, t) {
                        var n = e.children,
                            o = on(e, ["children"]),
                            i = eD.Children.toArray(n),
                            a = i.find(vS);
                        if (a) {
                            var u = a.props.children,
                                s = i.map(function(e) {
                                    return e !== a ? e : eD.Children.count(u) > 1 ? eD.Children.only(null) : eD.isValidElement(u) ? u.props.children : null
                                });
                            return (0, eL.jsx)(r, nE(eX({}, o), {
                                ref: t,
                                children: eD.isValidElement(u) ? eD.cloneElement(u, void 0, s) : null
                            }))
                        }
                        return (0, eL.jsx)(r, nE(eX({}, o), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var vw = Symbol("radix.slottable");

            function vS(e) {
                return eD.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === vw
            }
            var vE = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = vb("Primitive.".concat(t)),
                        r = eD.forwardRef(function(e, r) {
                            var o = e.asChild,
                                i = on(e, ["asChild"]),
                                a = o ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, eL.jsx)(a, nE(eX({}, i), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), nE(eX({}, e), eV({}, t, r))
                }, {}),
                vO = eD.forwardRef(function(e, t) {
                    var n, r, o = e.container,
                        i = on(e, ["container"]),
                        a = e0(eD.useState(!1), 2),
                        u = a[0],
                        s = a[1];
                    vp(function() {
                        return s(!0)
                    }, []);
                    var c = o || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? ek().createPortal((0, eL.jsx)(vE.div, nE(eX({}, i), {
                        ref: t
                    })), c) : null
                });
            vO.displayName = "Portal";
            var v_ = function(e) {
                var t, n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g = e.present,
                    b = e.children,
                    w = (t = g, i = (o = e0(eD.useState(), 2))[0], a = o[1], u = eD.useRef({}), s = eD.useRef(t), c = eD.useRef("none"), f = (l = e0((n = t ? "mounted" : "unmounted", r = {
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
                    }, eD.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], d = l[1], eD.useEffect(function() {
                        var e = vN(u.current);
                        c.current = "mounted" === f ? e : "none"
                    }, [f]), vp(function() {
                        var e = u.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                o = vN(e);
                            t ? d("MOUNT") : "none" === o || (null == e ? void 0 : e.display) === "none" ? d("UNMOUNT") : n && r !== o ? d("ANIMATION_OUT") : d("UNMOUNT"), s.current = t
                        }
                    }, [t, d]), vp(function() {
                        if (i) {
                            var e, t, n = null != (e = i.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = vN(u.current).includes(e.animationName);
                                    if (e.target === i && r && (d("ANIMATION_END"), !s.current)) {
                                        var o = i.style.animationFillMode;
                                        i.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === i.style.animationFillMode && (i.style.animationFillMode = o)
                                        })
                                    }
                                },
                                o = function(e) {
                                    e.target === i && (c.current = vN(u.current))
                                };
                            return i.addEventListener("animationstart", o), i.addEventListener("animationcancel", r), i.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), i.removeEventListener("animationstart", o), i.removeEventListener("animationcancel", r), i.removeEventListener("animationend", r)
                                }
                        }
                        d("ANIMATION_END")
                    }, [i, d]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: eD.useCallback(function(e) {
                            e && (u.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    S = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : eD.Children.only(b),
                    E = hq(w.ref, (y = (m = null == (h = Object.getOwnPropertyDescriptor((p = S).props, "ref")) ? void 0 : h.get) && "isReactWarning" in m && m.isReactWarning) ? p.ref : (y = (m = null == (v = Object.getOwnPropertyDescriptor(p, "ref")) ? void 0 : v.get) && "isReactWarning" in m && m.isReactWarning) ? p.props.ref : p.props.ref || p.ref);
                return "function" == typeof b || w.isPresent ? eD.cloneElement(S, {
                    ref: E
                }) : null
            };

            function vN(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            v_.displayName = "Presence";
            var vA = window.RadixUI["react-focus-guards"],
                vx = function() {
                    return (vx = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var o in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, o) && (e[o] = t[o]);
                        return e
                    }).apply(this, arguments)
                };

            function vT(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var o = 0, r = Object.getOwnPropertySymbols(e); o < r.length; o++) 0 > t.indexOf(r[o]) && Object.prototype.propertyIsEnumerable.call(e, r[o]) && (n[r[o]] = e[r[o]]);
                return n
            }
            var vI = "right-scroll-bar-position",
                vC = "width-before-scroll-bar";

            function vR(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var vL = "u" > typeof window ? eD.useLayoutEffect : eD.useEffect,
                vD = new WeakMap,
                vP = (void 0 === R && (R = {}), (void 0 === L && (L = function(e) {
                    return e
                }), D = [], P = !1, U = {
                    read: function() {
                        if (P) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return D.length ? D[D.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = L(e, P);
                        return D.push(t),
                            function() {
                                D = D.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (P = !0; D.length;) {
                            var t = D;
                            D = [], t.forEach(e)
                        }
                        D = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return D
                            }
                        }
                    },
                    assignMedium: function(e) {
                        P = !0;
                        var t = [];
                        if (D.length) {
                            var n = D;
                            D = [], n.forEach(e), t = D
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            o = function() {
                                return Promise.resolve().then(r)
                            };
                        o(), D = {
                            push: function(e) {
                                t.push(e), o()
                            },
                            filter: function(e) {
                                return t = t.filter(e), D
                            }
                        }
                    }
                }).options = vx({
                    async: !0,
                    ssr: !1
                }, R), U),
                vU = function() {},
                vk = eD.forwardRef(function(e, t) {
                    var n, r, o, i, a = eD.useRef(null),
                        u = eD.useState({
                            onScrollCapture: vU,
                            onWheelCapture: vU,
                            onTouchMoveCapture: vU
                        }),
                        s = u[0],
                        c = u[1],
                        l = e.forwardProps,
                        f = e.children,
                        d = e.className,
                        p = e.removeScrollBar,
                        h = e.enabled,
                        v = e.shards,
                        m = e.sideCar,
                        y = e.noRelative,
                        g = e.noIsolation,
                        b = e.inert,
                        w = e.allowPinchZoom,
                        S = e.as,
                        E = e.gapMode,
                        O = vT(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        _ = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return vR(t, e)
                            })
                        }, (o = (0, eD.useState)(function() {
                            return {
                                value: null,
                                callback: r,
                                facade: {
                                    get current() {
                                        return o.value
                                    },
                                    set current(value) {
                                        var e = o.value;
                                        e !== value && (o.value = value, o.callback(value, e))
                                    }
                                }
                            }
                        })[0]).callback = r, i = o.facade, vL(function() {
                            var e = vD.get(i);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    o = i.current;
                                t.forEach(function(e) {
                                    r.has(e) || vR(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || vR(e, o)
                                })
                            }
                            vD.set(i, n)
                        }, [n]), i),
                        N = vx(vx({}, O), s);
                    return eD.createElement(eD.Fragment, null, h && eD.createElement(m, {
                        sideCar: vP,
                        removeScrollBar: p,
                        shards: v,
                        noRelative: y,
                        noIsolation: g,
                        inert: b,
                        setCallbacks: c,
                        allowPinchZoom: !!w,
                        lockRef: a,
                        gapMode: E
                    }), l ? eD.cloneElement(eD.Children.only(f), vx(vx({}, N), {
                        ref: _
                    })) : eD.createElement(void 0 === S ? "div" : S, vx({}, N, {
                        className: d,
                        ref: _
                    }), f))
                });
            vk.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, vk.classNames = {
                fullWidth: vC,
                zeroRight: vI
            };
            var vM = function(e) {
                var t = e.sideCar,
                    n = vT(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return eD.createElement(r, vx({}, n))
            };
            vM.isSideCarExport = !0;
            var vj = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = en || n.nc;
                                    return t && e.setAttribute("nonce", t), e
                                }())) {
                                var o, i;
                                (o = t).styleSheet ? o.styleSheet.cssText = r : o.appendChild(document.createTextNode(r)), i = t, (document.head || document.getElementsByTagName("head")[0]).appendChild(i)
                            }
                            e++
                        },
                        remove: function() {
                            --e || !t || (t.parentNode && t.parentNode.removeChild(t), t = null)
                        }
                    }
                },
                vW = function() {
                    var e = vj();
                    return function(t, n) {
                        eD.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                vz = function() {
                    var e = vW();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                vV = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                vF = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                vB = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        o = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [vF(n), vF(r), vF(o)]
                },
                vK = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return vV;
                    var t = vB(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                vH = vz(),
                vY = "data-scroll-locked",
                vG = function(e, t, n, r) {
                    var o = e.left,
                        i = e.top,
                        a = e.right,
                        u = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(vY, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(o, "px;\n    padding-top: ").concat(i, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(vI, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(vC, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(vI, " .").concat(vI, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(vC, " .").concat(vC, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(vY, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
                },
                vq = function() {
                    var e = parseInt(document.body.getAttribute(vY) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                vX = function() {
                    eD.useEffect(function() {
                        return document.body.setAttribute(vY, (vq() + 1).toString()),
                            function() {
                                var e = vq() - 1;
                                e <= 0 ? document.body.removeAttribute(vY) : document.body.setAttribute(vY, e.toString())
                            }
                    }, [])
                },
                vQ = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        o = void 0 === r ? "margin" : r;
                    vX();
                    var i = eD.useMemo(function() {
                        return vK(o)
                    }, [o]);
                    return eD.createElement(vH, {
                        styles: vG(i, !t, o, n ? "" : "!important")
                    })
                },
                vZ = !1;
            if ("u" > typeof window) try {
                var v$ = Object.defineProperty({}, "passive", {
                    get: function() {
                        return vZ = !0, !0
                    }
                });
                window.addEventListener("test", v$, v$), window.removeEventListener("test", v$, v$)
            } catch (e) {
                vZ = !1
            }
            var vJ = !!vZ && {
                    passive: !1
                },
                v0 = function(e, t) {
                    if (!(0, eW._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                v1 = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, eW._)(r, ShadowRoot) && (r = r.host), v2(e, r)) {
                            var o = v4(e, r);
                            if (o[1] > o[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                v2 = function(e, t) {
                    return "v" === e ? v0(t, "overflowY") : v0(t, "overflowX")
                },
                v4 = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                v3 = function(e, t, n, r, o) {
                    var i, a = (i = window.getComputedStyle(t).direction, "h" === e && "rtl" === i ? -1 : 1),
                        u = a * r,
                        s = n.target,
                        c = t.contains(s),
                        l = !1,
                        f = u > 0,
                        d = 0,
                        p = 0;
                    do {
                        if (!s) break;
                        var h = v4(e, s),
                            v = h[0],
                            m = h[1] - h[2] - a * v;
                        (v || m) && v2(e, s) && (d += m, p += v);
                        var y = s.parentNode;
                        s = y && y.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? y.host : y
                    } while (!c && s !== document.body || c && (t.contains(s) || t === s));
                    return f && (o && 1 > Math.abs(d) || !o && u > d) ? l = !0 : !f && (o && 1 > Math.abs(p) || !o && -u > p) && (l = !0), l
                },
                v5 = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                v6 = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                v8 = function(e) {
                    return e && "current" in e ? e.current : e
                },
                v7 = 0,
                v9 = [],
                me = (k = function(e) {
                    var t = eD.useRef([]),
                        n = eD.useRef([0, 0]),
                        r = eD.useRef(),
                        o = eD.useState(v7++)[0],
                        i = eD.useState(vz)[0],
                        a = eD.useRef(e);
                    eD.useEffect(function() {
                        a.current = e
                    }, [e]), eD.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(o));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, o = 0, i = t.length; o < i; o++) !r && o in t || (r || (r = Array.prototype.slice.call(t, 0, o)), r[o] = t[o]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(v8), !0).filter(Boolean);
                            return t.forEach(function(e) {
                                    return e.classList.add("allow-interactivity-".concat(o))
                                }),
                                function() {
                                    document.body.classList.remove("block-interactivity-".concat(o)), t.forEach(function(e) {
                                        return e.classList.remove("allow-interactivity-".concat(o))
                                    })
                                }
                        }
                    }, [e.inert, e.lockRef.current, e.shards]);
                    var u = eD.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var o, i = v5(e),
                                u = n.current,
                                s = "deltaX" in e ? e.deltaX : u[0] - i[0],
                                c = "deltaY" in e ? e.deltaY : u[1] - i[1],
                                l = e.target,
                                f = Math.abs(s) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === f && "range" === l.type) return !1;
                            var d = v1(f, l);
                            if (!d) return !0;
                            if (d ? o = f : (o = "v" === f ? "h" : "v", d = v1(f, l)), !d) return !1;
                            if (!r.current && "changedTouches" in e && (s || c) && (r.current = o), !o) return !0;
                            var p = r.current || o;
                            return v3(p, t, e, "h" === p ? s : c, !0)
                        }, []),
                        s = eD.useCallback(function(e) {
                            if (v9.length && v9[v9.length - 1] === i) {
                                var n = "deltaY" in e ? v6(e) : v5(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var o = (a.current.shards || []).map(v8).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (o.length > 0 ? u(e, o[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = eD.useCallback(function(e, n, r, o) {
                            var i = {
                                name: e,
                                delta: n,
                                target: r,
                                should: o,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, eW._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(i), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== i
                                })
                            }, 1)
                        }, []),
                        l = eD.useCallback(function(e) {
                            n.current = v5(e), r.current = void 0
                        }, []),
                        f = eD.useCallback(function(t) {
                            c(t.type, v6(t), t.target, u(t, e.lockRef.current))
                        }, []),
                        d = eD.useCallback(function(t) {
                            c(t.type, v5(t), t.target, u(t, e.lockRef.current))
                        }, []);
                    eD.useEffect(function() {
                        return v9.push(i), e.setCallbacks({
                                onScrollCapture: f,
                                onWheelCapture: f,
                                onTouchMoveCapture: d
                            }), document.addEventListener("wheel", s, vJ), document.addEventListener("touchmove", s, vJ), document.addEventListener("touchstart", l, vJ),
                            function() {
                                v9 = v9.filter(function(e) {
                                    return e !== i
                                }), document.removeEventListener("wheel", s, vJ), document.removeEventListener("touchmove", s, vJ), document.removeEventListener("touchstart", l, vJ)
                            }
                    }, []);
                    var p = e.removeScrollBar,
                        h = e.inert;
                    return eD.createElement(eD.Fragment, null, h ? eD.createElement(i, {
                        styles: "\n  .block-interactivity-".concat(o, " {pointer-events: none;}\n  .allow-interactivity-").concat(o, " {pointer-events: all;}\n")
                    }) : null, p ? eD.createElement(vQ, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, vP.useMedium(k), vM),
                mt = eD.forwardRef(function(e, t) {
                    return eD.createElement(vk, vx({}, e, {
                        ref: t,
                        sideCar: me
                    }))
                });
            mt.classNames = vk.classNames;
            var mn = new WeakMap,
                mr = new WeakMap,
                mo = {},
                mi = 0,
                ma = function(e) {
                    return e && (e.host || ma(e.parentNode))
                },
                mu = function(e, t, n, r) {
                    var o = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = ma(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    mo[n] || (mo[n] = new WeakMap);
                    var i = mo[n],
                        a = [],
                        u = new Set,
                        s = new Set(o),
                        c = function(e) {
                            !e || u.has(e) || (u.add(e), c(e.parentNode))
                        };
                    o.forEach(c);
                    var l = function(e) {
                        !e || s.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (u.has(e)) l(e);
                            else try {
                                var t = e.getAttribute(r),
                                    o = null !== t && "false" !== t,
                                    s = (mn.get(e) || 0) + 1,
                                    c = (i.get(e) || 0) + 1;
                                mn.set(e, s), i.set(e, c), a.push(e), 1 === s && o && mr.set(e, !0), 1 === c && e.setAttribute(n, "true"), o || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return l(t), u.clear(), mi++,
                        function() {
                            a.forEach(function(e) {
                                var t = mn.get(e) - 1,
                                    o = i.get(e) - 1;
                                mn.set(e, t), i.set(e, o), t || (mr.has(e) || e.removeAttribute(r), mr.delete(e)), o || e.removeAttribute(n)
                            }), --mi || (mn = new WeakMap, mn = new WeakMap, mr = new WeakMap, mo = {})
                        }
                },
                ms = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        o = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return o ? (r.push.apply(r, Array.from(o.querySelectorAll("[aria-live], script"))), mu(r, o, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                mc = "Dialog",
                ml = e0(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return eD.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return eD.useMemo(function() {
                                    return eV({}, "__scope".concat(e), nE(eX({}, n), eV({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var o = eD.createContext(r),
                            i = n.length;
                        n = se(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                u = on(t, ["scope", "children"]),
                                s = (null == r || null == (n = r[e]) ? void 0 : n[i]) || o,
                                c = eD.useMemo(function() {
                                    return u
                                }, Object.values(u));
                            return (0, eL.jsx)(s.Provider, {
                                value: c,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var u, s = (null == a || null == (u = a[e]) ? void 0 : u[i]) || o,
                                c = eD.useContext(s);
                            if (c) return c;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, vd.apply(void 0, [r].concat(se(t)))]
                }(mc), 2),
                mf = ml[0];
            ml[1];
            var md = e0(mf(mc), 2),
                mp = md[0],
                mh = md[1],
                mv = function(e) {
                    var t, n, r, o, i, a, u, s, c, l, f, d, p, h, v, m, y, g = e.__scopeDialog,
                        b = e.children,
                        w = e.open,
                        S = e.defaultOpen,
                        E = e.onOpenChange,
                        O = e.modal,
                        _ = eD.useRef(null),
                        N = eD.useRef(null),
                        A = e0((c = (s = {
                            prop: w,
                            defaultProp: S,
                            onChange: E
                        }).prop, p = (d = e0((n = (t = {
                            defaultProp: s.defaultProp,
                            onChange: f = void 0 === (l = s.onChange) ? function() {} : l
                        }).defaultProp, r = t.onChange, i = e0(o = eD.useState(n), 1)[0], a = eD.useRef(i), u = vy(r), eD.useEffect(function() {
                            a.current !== i && (u(i), a.current = i)
                        }, [i, a, u]), o), 2))[0], h = d[1], m = (v = void 0 !== c) ? c : p, y = vy(f), [m, eD.useCallback(function(e) {
                            if (v) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && y(t)
                            } else h(e)
                        }, [v, c, h, y])]), 2),
                        x = A[0],
                        T = A[1];
                    return (0, eL.jsx)(mp, {
                        scope: g,
                        triggerRef: _,
                        contentRef: N,
                        contentId: vm(),
                        titleId: vm(),
                        descriptionId: vm(),
                        open: void 0 !== x && x,
                        onOpenChange: T,
                        onOpenToggle: eD.useCallback(function() {
                            return T(function(e) {
                                return !e
                            })
                        }, [T]),
                        modal: void 0 === O || O,
                        children: b
                    })
                };
            mv.displayName = mc;
            var mm = "DialogTrigger";
            eD.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = on(e, ["__scopeDialog"]),
                    o = mh(mm, n),
                    i = hq(t, o.triggerRef);
                return (0, eL.jsx)(vE.button, nE(eX({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": o.open,
                    "aria-controls": o.contentId,
                    "data-state": mk(o.open)
                }, r), {
                    ref: i,
                    onClick: vf(e.onClick, o.onOpenToggle)
                }))
            }).displayName = mm;
            var my = "DialogPortal",
                mg = e0(mf(my, {
                    forceMount: void 0
                }), 2),
                mb = mg[0],
                mw = mg[1],
                mS = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        o = e.container,
                        i = mh(my, t);
                    return (0, eL.jsx)(mb, {
                        scope: t,
                        forceMount: n,
                        children: eD.Children.map(r, function(e) {
                            return (0, eL.jsx)(v_, {
                                present: n || i.open,
                                children: (0, eL.jsx)(vO, {
                                    asChild: !0,
                                    container: o,
                                    children: e
                                })
                            })
                        })
                    })
                };
            mS.displayName = my;
            var mE = "DialogOverlay",
                mO = eD.forwardRef(function(e, t) {
                    var n = mw(mE, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = on(e, ["forceMount"]),
                        a = mh(mE, e.__scopeDialog);
                    return a.modal ? (0, eL.jsx)(v_, {
                        present: o || a.open,
                        children: (0, eL.jsx)(mN, nE(eX({}, i), {
                            ref: t
                        }))
                    }) : null
                });
            mO.displayName = mE;
            var m_ = vb("DialogOverlay.RemoveScroll"),
                mN = eD.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = on(e, ["__scopeDialog"]),
                        o = mh(mE, n);
                    return (0, eL.jsx)(mt, {
                        as: m_,
                        allowPinchZoom: !0,
                        shards: [o.contentRef],
                        children: (0, eL.jsx)(vE.div, nE(eX({
                            "data-state": mk(o.open)
                        }, r), {
                            ref: t,
                            style: eX({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                mA = "DialogContent",
                mx = eD.forwardRef(function(e, t) {
                    var n = mw(mA, e.__scopeDialog),
                        r = e.forceMount,
                        o = void 0 === r ? n.forceMount : r,
                        i = on(e, ["forceMount"]),
                        a = mh(mA, e.__scopeDialog);
                    return (0, eL.jsx)(v_, {
                        present: o || a.open,
                        children: a.modal ? (0, eL.jsx)(mT, nE(eX({}, i), {
                            ref: t
                        })) : (0, eL.jsx)(mI, nE(eX({}, i), {
                            ref: t
                        }))
                    })
                });
            mx.displayName = mA;
            var mT = eD.forwardRef(function(e, t) {
                    var n = mh(mA, e.__scopeDialog),
                        r = eD.useRef(null),
                        o = hq(t, n.contentRef, r);
                    return eD.useEffect(function() {
                        var e = r.current;
                        if (e) return ms(e)
                    }, []), (0, eL.jsx)(mC, nE(eX({}, e), {
                        ref: o,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: vf(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: vf(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: vf(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                mI = eD.forwardRef(function(e, t) {
                    var n = mh(mA, e.__scopeDialog),
                        r = eD.useRef(!1),
                        o = eD.useRef(!1);
                    return (0, eL.jsx)(mC, nE(eX({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var i, a;
                            null == (i = e.onCloseAutoFocus) || i.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, o.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (i = e.onInteractOutside) || i.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (o.current = !0));
                            var i, a, u = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && o.current && t.preventDefault()
                        }
                    }))
                }),
                mC = eD.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        o = e.onOpenAutoFocus,
                        i = e.onCloseAutoFocus,
                        a = on(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        u = mh(mA, n),
                        s = eD.useRef(null),
                        c = hq(t, s);
                    return (0, vA.useFocusGuards)(), (0, eL.jsxs)(eL.Fragment, {
                        children: [(0, eL.jsx)(vg.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: o,
                            onUnmountAutoFocus: i,
                            children: (0, eL.jsx)(dS.DismissableLayer, nE(eX({
                                role: "dialog",
                                id: u.contentId,
                                "aria-describedby": u.descriptionId,
                                "aria-labelledby": u.titleId,
                                "data-state": mk(u.open)
                            }, a), {
                                ref: c,
                                onDismiss: function() {
                                    return u.onOpenChange(!1)
                                }
                            }))
                        }), (0, eL.jsxs)(eL.Fragment, {
                            children: [(0, eL.jsx)(mz, {
                                titleId: u.titleId
                            }), (0, eL.jsx)(mV, {
                                contentRef: s,
                                descriptionId: u.descriptionId
                            })]
                        })]
                    })
                }),
                mR = "DialogTitle",
                mL = eD.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = on(e, ["__scopeDialog"]),
                        o = mh(mR, n);
                    return (0, eL.jsx)(vE.h2, nE(eX({
                        id: o.titleId
                    }, r), {
                        ref: t
                    }))
                });
            mL.displayName = mR;
            var mD = "DialogDescription";
            eD.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = on(e, ["__scopeDialog"]),
                    o = mh(mD, n);
                return (0, eL.jsx)(vE.p, nE(eX({
                    id: o.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = mD;
            var mP = "DialogClose",
                mU = eD.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = on(e, ["__scopeDialog"]),
                        o = mh(mP, n);
                    return (0, eL.jsx)(vE.button, nE(eX({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: vf(e.onClick, function() {
                            return o.onOpenChange(!1)
                        })
                    }))
                });

            function mk(e) {
                return e ? "open" : "closed"
            }
            mU.displayName = mP;
            var mM = "DialogTitleWarning",
                mj = e0((M = {
                    contentName: mA,
                    titleName: mR,
                    docsSlug: "dialog"
                }, j = eD.createContext(M), (W = function(e) {
                    var t = e.children,
                        n = on(e, ["children"]),
                        r = eD.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, eL.jsx)(j.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = mM + "Provider", [W, function(e) {
                    var t = eD.useContext(j);
                    if (t) return t;
                    if (void 0 !== M) return M;
                    throw Error("`".concat(e, "` must be used within `").concat(mM, "`"))
                }]), 2),
                mW = (mj[0], mj[1]),
                mz = function(e) {
                    var t = e.titleId,
                        n = mW(mM),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return eD.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                mV = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = mW("DialogDescriptionWarning"),
                        o = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return eD.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(o))
                    }, [o, t, n]), null
                },
                mF = Symbol("radix.slottable");

            function mB(e) {
                return eD.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === mF
            }
            var mK = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, o, i, a, u = (n = o = "Primitive.".concat(t), (r = eD.forwardRef(function(e, t) {
                            var n = e.children,
                                r = on(e, ["children"]);
                            if (eD.isValidElement(n)) {
                                var o, i, a, u, s, c = (s = (u = null == (i = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : i.get) && "isReactWarning" in u && u.isReactWarning) ? o.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                    l = function(e, t) {
                                        var n = eX({}, t);
                                        for (var r in t) ! function(r) {
                                            var o = e[r],
                                                i = t[r];
                                            /^on[A-Z]/.test(r) ? o && i ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = i.apply(void 0, se(t));
                                                return o.apply(void 0, se(t)), r
                                            } : o && (n[r] = o) : "style" === r ? n[r] = eX({}, o, i) : "className" === r && (n[r] = [o, i].filter(Boolean).join(" "))
                                        }(r);
                                        return eX({}, e, n)
                                    }(r, n.props);
                                return n.type !== eD.Fragment && (l.ref = t ? hG(t, c) : c), eD.cloneElement(n, l)
                            }
                            return eD.Children.count(n) > 1 ? eD.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), i = r, (a = eD.forwardRef(function(e, t) {
                            var n = e.children,
                                r = on(e, ["children"]),
                                o = eD.Children.toArray(n),
                                a = o.find(mB);
                            if (a) {
                                var u = a.props.children,
                                    s = o.map(function(e) {
                                        return e !== a ? e : eD.Children.count(u) > 1 ? eD.Children.only(null) : eD.isValidElement(u) ? u.props.children : null
                                    });
                                return (0, eL.jsx)(i, nE(eX({}, r), {
                                    ref: t,
                                    children: eD.isValidElement(u) ? eD.cloneElement(u, void 0, s) : null
                                }))
                            }
                            return (0, eL.jsx)(i, nE(eX({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(o, ".Slot"), a),
                        s = eD.forwardRef(function(e, n) {
                            var r = e.asChild,
                                o = on(e, ["asChild"]),
                                i = r ? u : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, eL.jsx)(i, nE(eX({}, o), {
                                ref: n
                            }))
                        });
                    return s.displayName = "Primitive.".concat(t), nE(eX({}, e), eV({}, t, s))
                }, {}),
                mH = Object.freeze({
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
                mY = eD.forwardRef(function(e, t) {
                    return (0, eL.jsx)(mK.span, nE(eX({}, e), {
                        ref: t,
                        style: eX({}, mH, e.style)
                    }))
                });
            mY.displayName = "VisuallyHidden";
            var mG = (0, eD.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                mq = function() {
                    var e = (0, eD.useContext)(mG);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                mX = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                mQ = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                mZ = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                m$ = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        o = e.size,
                        i = e.type,
                        a = void 0 === i ? "Default" : i,
                        u = e.isModal,
                        s = e.hasCloseAffordance,
                        c = e.closeLabel,
                        l = e.hasMarginTop,
                        f = void 0 === l || l,
                        d = e.hasMarginBottom,
                        p = void 0 === d || d,
                        h = e.hasDescription,
                        v = void 0 !== h && h,
                        m = e.experimentalDisablePointerEventsStylingOnBody,
                        y = void 0 !== m && m,
                        g = (0, eD.useMemo)(function() {
                            return {
                                size: o,
                                isModal: u,
                                type: a,
                                hasCloseAffordance: s,
                                closeLabel: c,
                                hasMarginTop: f,
                                hasMarginBottom: p,
                                hasDescription: v
                            }
                        }, [o, u, a, s, c, f, p, v]);
                    return (0, eD.useEffect)(function() {
                        y && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [y, t]), eP().createElement(mG.Provider, {
                        value: g
                    }, eP().createElement(mv, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            m$.displayName = "Dialog";
            var mJ = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    o = e.overlayClassName,
                    i = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    u = on(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    s = mq(),
                    c = s.size,
                    l = s.isModal,
                    f = s.hasCloseAffordance,
                    d = s.closeLabel,
                    p = s.hasDescription,
                    h = di("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", l && "bg-common-backdrop", o),
                    v = di("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return eP().createElement(mS, null, eP().createElement(mO, {
                    className: h,
                    style: i
                }, eP().createElement(mx, eX({
                    className: v,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: a
                }, !p && {
                    "aria-describedby": void 0
                }, u), f && eP().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, eP().createElement(mU, {
                    asChild: !0
                }, eP().createElement(vl, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": d
                }))), t)))
            };
            mJ.displayName = "DialogContent";
            var m0 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = on(e, ["children", "className"]),
                    o = mq(),
                    i = o.size,
                    a = o.hasMarginTop,
                    u = o.hasMarginBottom,
                    s = di(mX[i], a && mQ[i], u && mZ[i], n);
                return eP().createElement("div", eX({
                    className: s
                }, r), t)
            };
            m0.displayName = "DialogBody";
            var m1 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    o = on(e, ["children", "className", "hidden"]),
                    i = eP().createElement(mL, eX({
                        className: n
                    }, o), t);
                return r ? eP().createElement(mY, null, i) : i
            };
            m1.displayName = "DialogTitle";
            var m2 = function(e) {
                var t = e.children,
                    n = e.className,
                    r = on(e, ["children", "className"]),
                    o = mq().size,
                    i = di(mX[o], mZ[o], n);
                return eP().createElement("div", eX({
                    className: i
                }, r), t)
            };
            m2.displayName = "DialogFooter";
            var m4 = function(e, t) {
                    var n = se(e),
                        r = [];
                    if (t) {
                        var o = e.findIndex(function(e) {
                            return e.isCurrentSession
                        }); - 1 !== o && (r.push(e[o]), n.splice(o, 1))
                    }
                    return n = n.sort(function(e, t) {
                        return null === e.lastAccessedTimestampEpochMilliseconds ? 1 : null === t.lastAccessedTimestampEpochMilliseconds ? -1 : parseInt(t.lastAccessedTimestampEpochMilliseconds, 10) - parseInt(e.lastAccessedTimestampEpochMilliseconds, 10)
                    }), r.concat(n)
                },
                m3 = function(e) {
                    for (var t = se(e), n = e.reduce(function(e, t) {
                            return e.set(t.token, t), e
                        }, new Map), r = new Set, o = 0; o < e.length; o++) {
                        var i = e[o].parentSessionToken;
                        if (null !== i && (null == (a = e[o]) ? void 0 : a.parent) == null) {
                            var a, u, s, c, l, f, d, p = n.get(i);
                            null == p || p.isCurrentSession || (null == (u = e[o]) ? void 0 : u.isCurrentSession) || p.lastAccessedIp !== (null == (s = e[o]) ? void 0 : s.lastAccessedIp) || null === p.lastAccessedIp && (null == (c = e[o]) ? void 0 : c.lastAccessedIp) === null || null !== p.agent && (null == (l = e[o]) ? void 0 : l.agent) !== null && p.agent.type !== (null == (d = e[o]) || null == (f = d.agent) ? void 0 : f.type) || (t[o].parent = p, r.add(p.token))
                        }
                    }
                    return t.filter(function(e) {
                        return !r.has(e.token)
                    })
                },
                m5 = function(e) {
                    for (var t = [], n = new Set([e.token]), r = e.parent; null != r && !n.has(r.token);) t.push(r), n.add(r.token), r = r.parent;
                    return t
                },
                m6 = function(e) {
                    var t = e.findIndex(function(e) {
                        return null === e.lastAccessedTimestampEpochMilliseconds && !e.isCurrentSession
                    });
                    return -1 === t ? {
                        knownSessions: e,
                        unknownSessions: []
                    } : {
                        knownSessions: e.slice(0, t),
                        unknownSessions: e.slice(t)
                    }
                },
                m8 = ["sessions"];

            function m7() {
                return tn(function() {
                    var e, t, n, r, o, i, a;
                    return tr(this, function(u) {
                        switch (u.label) {
                            case 0:
                                e = [], t = !0, n = "", r = 0, u.label = 1;
                            case 1:
                                if (!(e.length < 25 && r < 5 && t)) return [3, 3];
                                return o = (25 - e.length).toString(), [4, re(n || void 0, o)];
                            case 2:
                                if ((i = u.sent()).isError) throw Error(String(null != (a = i.error) ? a : "Unknown session fetch error"));
                                return e = e.concat(i.value.sessions), t = i.value.hasMore, n = i.value.nextCursor, r += 1, [3, 1];
                            case 3:
                                return [2, {
                                    sessions: e,
                                    hasMore: t,
                                    nextCursor: n
                                }]
                        }
                    })
                })()
            }
            var m9 = function() {
                    var e = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0];
                    return (0, f8.useQuery)({
                        queryKey: m8,
                        queryFn: m7,
                        enabled: e
                    })
                },
                ye = function(e, t) {
                    if (null === t) return e.Label.Value.UnknownDevice;
                    switch (t.type) {
                        case n6.UNKNOWN:
                            if (null !== t.os) return e.Label.Value.RobloxApp(t.os);
                            return e.Label.Value.UnknownDevice;
                        case n6.APP:
                            if (null === t.os) return e.Label.Value.RobloxAppOSUnknown;
                            return e.Label.Value.RobloxApp(t.os);
                        case n6.BROWSER:
                            if (null == t.value || null == t.os) {
                                if (null !== t.os) return e.Label.Value.BrowserWithOSInfo(t.os);
                                if (null !== t.value) return t.value;
                                return e.Label.Value.Browser
                            }
                            return e.Label.Value.BrowserWithOSandBrowserInfo(t.value, t.os);
                        case n6.STUDIO:
                            if (null === t.os) return e.Label.Value.Studio;
                            return e.Label.Value.StudioWithOS(t.os);
                        default:
                            return e.Label.Value.UnknownDevice
                    }
                },
                yt = function(e, t) {
                    if (null === t) return e.Label.Value.UnknownTime;
                    var n = new eM.Intl().getRobloxLocale().replace("_", "-");
                    return new Date(Number(t)).toLocaleString(n, {
                        month: "short",
                        day: "numeric",
                        year: "numeric",
                        hour: "numeric",
                        minute: "numeric"
                    })
                },
                yn = function(e, t) {
                    return null === t ? e.Label.Value.UnknownLocation : null != t.city && null != t.subdivision && null != t.country ? e.Label.Value.Location(t.city, t.subdivision, t.country) : null != t.city && null != t.subdivision ? e.Label.Value.LocationMissingOne(t.city, t.subdivision) : null != t.city && null != t.country ? e.Label.Value.LocationMissingOne(t.city, t.country) : null != t.city ? e.Label.Value.LocationMissingTwo(t.city) : null != t.subdivision && null != t.country ? e.Label.Value.LocationMissingOne(t.subdivision, t.country) : null != t.subdivision ? e.Label.Value.LocationMissingTwo(t.subdivision) : null != t.country ? e.Label.Value.LocationMissingTwo(t.country) : e.Label.Value.UnknownLocation
                },
                yr = ((z = {})[z.SET_SESSIONS = 0] = "SET_SESSIONS", z[z.SHOW_MORE = 1] = "SHOW_MORE", z[z.SET_MODAL_STATE = 2] = "SET_MODAL_STATE", z[z.REMOVE_SESSION = 3] = "REMOVE_SESSION", z[z.REMOVE_ALL_OTHER_SESSIONS = 4] = "REMOVE_ALL_OTHER_SESSIONS", z[z.REMOVE_UNKNOWN_SESSIONS = 5] = "REMOVE_UNKNOWN_SESSIONS", z[z.SET_CONSOLE_SESSION_STATUS = 6] = "SET_CONSOLE_SESSION_STATUS", z),
                yo = function(e, t) {
                    var n = eX({}, e);
                    switch (t.type) {
                        case yr.SET_SESSIONS:
                            return n.sessions = t.sessions, n.unknownSessions = t.unknownSessions, n.hasMore = t.hasMore, n.nextCursor = t.nextCursor, n.delaySummaries = t.delaySummaries, n;
                        case yr.SHOW_MORE:
                            if (n.numSessionsToDisplay = e.numSessionsToDisplay + t.amountToShowMore, null != t.sessionsToAdd) {
                                var r = m6(m4(m3(t.sessionsToAdd), !1));
                                n.sessions = n.sessions.concat(r.knownSessions), n.unknownSessions = n.unknownSessions.concat(r.unknownSessions)
                            }
                            return n.nextCursor = t.nextCursor, n.hasMore = t.hasMore, n;
                        case yr.SET_MODAL_STATE:
                            return n.modalState = t.modalState, n.selectedSession = t.session, n;
                        case yr.REMOVE_SESSION:
                            var o = n.sessions.indexOf(t.session);
                            return n.sessions = n.sessions.slice(0, o).concat(n.sessions.slice(o + 1)), n;
                        case yr.REMOVE_ALL_OTHER_SESSIONS:
                            return n.sessions = n.sessions.filter(function(e) {
                                return e.isCurrentSession
                            }), n.unknownSessions = [], n;
                        case yr.REMOVE_UNKNOWN_SESSIONS:
                            return n.unknownSessions = n.unknownSessions.filter(function(e) {
                                return !t.tokensToRemove.has(e.token)
                            }), n;
                        case yr.SET_CONSOLE_SESSION_STATUS:
                            return n.userHasConsoleSession = t.userHasConsoleSession, n;
                        default:
                            return n
                    }
                },
                yi = ((V = yi || {}).NONE = "NONE", V.SESSION_INFO = "SESSION_INFO", V.LOG_OUT_CONFIRMATION = "LOG_OUT_CONFIRMATION", V.LOG_OUT_OF_ALL_SESSIONS = "LOG_OUT_OF_ALL_SESSIONS", V.LOG_OUT_OF_UNKNOWN_SESSIONS = "LOG_OUT_OF_UNKNOWN_SESSIONS", V.SECURITY_DELAYS = "SECURITY_DELAYS", V),
                ya = [
                    [/^grouppayouts/i, "GroupPayouts"],
                    [/^grouptransfers/i, "GroupOwnershipTransfer"],
                    [/^experiencetransfers/i, "ExperienceOwnershipTransfer"],
                    [/^grouprolesorpermissions/i, "GroupRolesOrPermissions"],
                    [/^forgetuser/i, "ForgetUser"]
                ],
                yu = function(e, t) {
                    var n = ya.find(function(e) {
                        return e0(e, 1)[0].test(t)
                    });
                    return n ? e.Label.Delay.Subject[n[1]] : e.Label.Delay.Subject.Unknown
                },
                ys = function(e, t, n) {
                    var r = Number(null != t ? t : n);
                    if (Number.isNaN(r)) return e.Label.Delay.UnknownTime;
                    var o = new Date(r),
                        i = o.toLocaleDateString(void 0, {
                            month: "short",
                            day: "numeric",
                            year: "numeric"
                        }),
                        a = o.toLocaleTimeString(void 0, {
                            hour: "numeric",
                            minute: "2-digit",
                            hour12: !0
                        });
                    return e.Label.Delay.StartedAt(i, a)
                },
                yc = function(e, t, n) {
                    var r = Number(n) - Date.now();
                    if ("LOCK_STATE_UNLOCKED" === t && r > 0) {
                        var o = Math.max(0, Math.ceil(r / 6e4)),
                            i = Math.floor(o / 1440);
                        if (i > 0) return e.Label.Delay.Status.TimeLeft(e.Label.Delay.Status.DaysLeft(i));
                        var a = String(Math.floor(o % 1440 / 60)).padStart(2, "0"),
                            u = String(o % 60).padStart(2, "0");
                        return e.Label.Delay.Status.TimeLeft("".concat(a, ":").concat(u))
                    }
                    return e.Label.Delay.Status.Completed
                },
                yl = function(e, t) {
                    return {
                        label: yu(e, t.subject),
                        startedAt: ys(e, t.updatedAt, t.delayUntil),
                        status: yc(e, t.state, t.delayUntil)
                    }
                },
                yf = function(e, t) {
                    var n = new Map,
                        r = !0,
                        o = !1,
                        i = void 0;
                    try {
                        for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                            var s = a.value,
                                c = yl(e, s),
                                l = n.get(c.label);
                            l ? (l.count += 1, l.entries.push(c)) : n.set(c.label, {
                                label: c.label,
                                count: 1,
                                entries: [c]
                            })
                        }
                    } catch (e) {
                        o = !0, i = e
                    } finally {
                        try {
                            r || null == u.return || u.return()
                        } finally {
                            if (o) throw i
                        }
                    }
                    return se(n.values())
                },
                yd = function(e, t) {
                    if (0 === t.length) return e.Label.Value.NoActiveDelays;
                    var n = Date.now();
                    return Object.entries(t.reduce(function(t, r) {
                        var o = r.state,
                            i = r.delayUntil,
                            a = "LOCK_STATE_UNLOCKED" === o && n <= Number(i) ? e.Label.Delay.Status.PendingLower : e.Label.Delay.Status.CompletedLower;
                        return null != t[a] || (t[a] = []), t[a].push(r), t
                    }, {})).map(function(e) {
                        var t = e0(e, 2),
                            n = t[0],
                            r = t[1];
                        return "".concat(r.length, " ").concat(n)
                    }).join(", ")
                },
                yp = (0, eD.createContext)(null),
                yh = function(e) {
                    var t = e.eventService,
                        n = e.requestService,
                        r = e.numSessionsToDisplay,
                        o = e.userHasConsoleSession,
                        i = e.translate,
                        a = e.children,
                        u = yi.NONE,
                        s = e0((0, eD.useState)(function() {
                            return {
                                Action: {
                                    Cancel: i("Action.Cancel"),
                                    LogOut: i("Action.LogOut"),
                                    LogOutAllSessions: i("Action.LogOutAllSessions"),
                                    LogOutOfSession: i("Action.LogOutOfSession"),
                                    LogOutOfUnknownSessions: i("Action.LogOutOfUnknownSessions"),
                                    PleaseTryAgain: i("Action.PleaseTryAgain"),
                                    ShowMore: i("Action.ShowMore")
                                },
                                Description: {
                                    ConfidenceTrusted: i("Description.ConfidenceTrusted") || "When we have higher confidence that you’re the user, we trust that device.",
                                    ConsoleLogoutDisclaimer: i("Description.ConsoleLogoutDisclaimer"),
                                    CurrentlyLoggedIn: i("Description.CurrentlyLoggedIn"),
                                    OldSessionsWithUnknownData: i("Description.OldSessionsWithUnknownData"),
                                    YouWillBeLoggedOut: i("Description.YouWillBeLoggedOut"),
                                    YouWillBeLoggedOutAllSessions: i("Description.YouWillBeLoggedOutAllSessions")
                                },
                                Header: {
                                    LogOutAllSessions: i("Header.LogOutAllSessions"),
                                    LogOutOfSession: i("Header.LogOutOfSession"),
                                    UnknownInfo: i("Header.UnknownInfo"),
                                    WhereYoureLoggedIn: i("Header.WhereYoureLoggedIn"),
                                    ThisDevice: i("Header.ThisDevice") || "This device",
                                    YourSession: i("Header.YourSession"),
                                    DevicesWhereYouAreLoggedIn: i("Header.DevicesWhereYouAreLoggedIn") || "Devices where you're logged in"
                                },
                                Label: {
                                    ApproximateLocationAndTimestamp: i("Label.ApproximateLocationAndTimestamp"),
                                    DeviceDetails: i("Label.DeviceDetails"),
                                    LastActive: i("Label.LastActive"),
                                    Location: i("Label.Location"),
                                    TooltipTitle: i("Label.TooltipTitle") || "Time & Location Are Approximate",
                                    Value: {
                                        Browser: i("Label.Value.Browser"),
                                        BrowserWithOSandBrowserInfo: function(e, t) {
                                            return i("Label.Value.BrowserWithOSandBrowserInfo", {
                                                Browser: e,
                                                OS: t
                                            })
                                        },
                                        BrowserWithOSInfo: function(e) {
                                            return i("Label.Value.BrowserWithOSInfo", {
                                                OS: e
                                            })
                                        },
                                        JustNow: i("Label.Value.JustNow") || "Just Now",
                                        Location: function(e, t, n) {
                                            return i("Label.Value.Location", {
                                                city: e,
                                                subdivision: t,
                                                country: n
                                            })
                                        },
                                        LocationMissingOne: function(e, t) {
                                            return i("Label.Value.LocationMissingOne", {
                                                cityOrSubdivision: e,
                                                subdivisionOrCountry: t
                                            })
                                        },
                                        LocationMissingTwo: function(e) {
                                            return i("Label.Value.LocationMissingTwo", {
                                                cityOrSubdivisionOrCountry: e
                                            })
                                        },
                                        RobloxApp: function(e) {
                                            return i("Label.Value.RobloxApp", {
                                                OS: e
                                            })
                                        },
                                        RobloxAppOSUnknown: i("Label.Value.RobloxAppOSUnknown"),
                                        Studio: i("Label.Value.Studio"),
                                        StudioWithOS: function(e) {
                                            return i("Label.Value.StudioWithOS", {
                                                OS: e
                                            })
                                        },
                                        ThisSession: i("Label.Value.ThisSession"),
                                        UnknownDevice: i("Label.Value.UnknownDevice"),
                                        UnknownLocation: i("Label.Value.UnknownLocation"),
                                        UnknownTime: i("Label.Value.UnknownTime"),
                                        Trusted: i("Label.Value.Trusted") || "Trusted",
                                        NoActiveDelays: i("Label.Value.NoActiveDelays") || "No active delays",
                                        ActiveDelayCount: function(e) {
                                            return i("Label.Value.ActiveDelayCount", {
                                                count: e
                                            }) || "".concat(e, " active delay").concat(1 === e ? "" : "s")
                                        },
                                        UnknownWithCount: function(e) {
                                            return i("Label.Value.UnknownWithCount", {
                                                Count: e
                                            })
                                        }
                                    },
                                    SecurityDelays: i("Label.SecurityDelays") || "SECURITY DELAYS",
                                    Delay: {
                                        Subject: {
                                            ExperienceOwnershipTransfer: i("Label.Delay.Subject.Experience.OwnershipTransfer") || "Experience Ownership Transfer",
                                            GroupPayouts: i("Label.Delay.Subject.Group.Payouts") || "Group Payouts",
                                            GroupOwnershipTransfer: i("Label.Delay.Subject.Group.OwnershipTransfer") || "Group Ownership Transfer",
                                            GroupRolesOrPermissions: i("Label.Delay.Subject.Group.RolesOrPermissions") || "Group Roles / Permissions",
                                            ForgetUser: i("Label.Delay.Subject.ForgetUser") || "Account Deletion",
                                            Unknown: i("Label.Delay.Subject.Unknown") || "Unknown"
                                        },
                                        Status: {
                                            Completed: i("Label.Delay.Status.Completed") || "Completed",
                                            CompletedLower: i("Label.Delay.Status.CompletedLower") || "completed",
                                            PendingLower: i("Label.Delay.Status.PendingLower") || "pending",
                                            Abandoned: i("Label.Delay.Status.Abandoned") || "Abandoned",
                                            AbandonedLower: i("Label.Delay.Status.AbandonedLower") || "abandoned",
                                            TimeLeft: function(e) {
                                                return i("Label.Delay.Status.TimeLeft", {
                                                    timeLeft: e
                                                }) || "".concat(e, " left")
                                            },
                                            DaysLeft: function(e) {
                                                return i("Label.Delay.Status.DaysLeft", {
                                                    days: e
                                                }) || "".concat(e, " days left")
                                            }
                                        },
                                        StartedAt: function(e, t) {
                                            return i("Label.Delay.StartedAt", {
                                                date: e,
                                                time: t
                                            }) || "Started ".concat(e, " at ").concat(t)
                                        },
                                        UnknownTime: i("Label.Delay.UnknownTime") || "Unknown"
                                    },
                                    DelayLowercase: i("Label.DelayLowercase") || "delay(s)"
                                },
                                Message: {
                                    Error: {
                                        Default: i("Message.Error.Default")
                                    }
                                }
                            }
                        }), 1)[0],
                        c = e0((0, eD.useState)(function() {
                            return {
                                resources: s,
                                eventService: t,
                                requestService: n,
                                sessions: [],
                                unknownSessions: [],
                                hasMore: !1,
                                nextCursor: "",
                                numSessionsToDisplay: r,
                                userHasConsoleSession: o,
                                modalState: u,
                                selectedSession: null,
                                delaySummaries: []
                            }
                        }), 1)[0],
                        l = e0((0, eD.useReducer)(yo, c), 2),
                        f = l[0],
                        d = l[1],
                        p = m9().data;
                    return (0, eD.useEffect)(function() {
                        if (p) {
                            var e = m6(m4(m3(p.sessions), !0)),
                                t = yf(s, p.sessions.flatMap(function(e) {
                                    var t;
                                    return null != (t = e.delayLabels) ? t : []
                                }));
                            d({
                                type: yr.SET_SESSIONS,
                                sessions: e.knownSessions,
                                unknownSessions: e.unknownSessions,
                                hasMore: p.hasMore,
                                nextCursor: p.nextCursor,
                                delaySummaries: t
                            })
                        }
                    }, [p]), (0, eD.useEffect)(function() {
                        d({
                            type: yr.SET_CONSOLE_SESSION_STATUS,
                            userHasConsoleSession: o
                        })
                    }, [o]), (0, eL.jsx)(yp.Provider, {
                        value: {
                            state: f,
                            dispatch: d
                        },
                        children: a
                    })
                },
                yv = function() {
                    var e = (0, eD.useContext)(yp);
                    if (null === e) throw Error("SessionManagementContext was not provided in the current scope");
                    return e
                },
                ym = function(e) {
                    var t = e.closeModal,
                        n = yv(),
                        r = n.state,
                        o = r.resources,
                        i = r.eventService,
                        a = r.requestService,
                        u = r.selectedSession,
                        s = r.hasMore,
                        c = r.nextCursor,
                        l = n.dispatch,
                        f = e0((0, eD.useState)(!1), 2),
                        d = f[0],
                        p = f[1],
                        h = e0((0, eD.useState)(null), 2),
                        v = h[0],
                        m = h[1];
                    return (0, eL.jsxs)(eP().Fragment, {
                        children: [(0, eL.jsxs)(m0, {
                            children: [(0, eL.jsx)(m1, {
                                children: o.Header.LogOutOfSession
                            }), (0, eL.jsx)("p", {
                                className: "text-center modal-margin-bottom",
                                children: o.Description.YouWillBeLoggedOut
                            }), (0, eL.jsx)("p", {
                                className: "text-error xsmall",
                                children: v
                            })]
                        }), (0, eL.jsxs)(m2, {
                            className: "flex gap-medium justify-center",
                            children: [(0, eL.jsx)(vu, {
                                variant: "Standard",
                                onClick: t,
                                isDisabled: d,
                                isLoading: d,
                                size: "Large",
                                className: "flex-col fill",
                                children: o.Action.Cancel
                            }), (0, eL.jsx)(vu, {
                                variant: "Alert",
                                onClick: function() {
                                    return tn(function() {
                                        var e, n, r, f, d, h, v;
                                        return tr(this, function(y) {
                                            switch (y.label) {
                                                case 0:
                                                    if (p(!0), null === u) return p(!1), m("".concat(o.Message.Error.Default, " ").concat(o.Action.PleaseTryAgain)), [2];
                                                    return [4, a.sessionManagement.logoutSession(u.token)];
                                                case 1:
                                                    if (y.sent().isError) return p(!1), m("".concat(o.Message.Error.Default, " ").concat(o.Action.PleaseTryAgain)), [2];
                                                    i.sendSignedOutOfSessionEvent(u.token), l({
                                                        type: yr.REMOVE_SESSION,
                                                        session: u
                                                    }), e = !0, n = !1, r = void 0, y.label = 2;
                                                case 2:
                                                    y.trys.push([2, 7, 8, 9]), f = m5(u)[Symbol.iterator](), y.label = 3;
                                                case 3:
                                                    if (e = (d = f.next()).done) return [3, 6];
                                                    return h = d.value, [4, a.sessionManagement.logoutSession(h.token)];
                                                case 4:
                                                    if (y.sent().isError) return l({
                                                        type: yr.SHOW_MORE,
                                                        hasMore: s,
                                                        nextCursor: c,
                                                        sessionsToAdd: [h],
                                                        amountToShowMore: 0
                                                    }), [3, 6];
                                                    i.sendSignedOutOfSessionEvent(h.token), y.label = 5;
                                                case 5:
                                                    return e = !0, [3, 3];
                                                case 6:
                                                    return [3, 9];
                                                case 7:
                                                    return v = y.sent(), n = !0, r = v, [3, 9];
                                                case 8:
                                                    try {
                                                        e || null == f.return || f.return()
                                                    } finally {
                                                        if (n) throw r
                                                    }
                                                    return [7];
                                                case 9:
                                                    return m(null), t(), [2]
                                            }
                                        })
                                    })()
                                },
                                isDisabled: d,
                                isLoading: d,
                                size: "Large",
                                className: "flex-col fill",
                                children: d ? (0, eL.jsx)("span", {
                                    className: "spinner spinner-xs spinner-no-margin"
                                }) : o.Action.LogOut
                            })]
                        })]
                    })
                },
                yy = window.CoreRobloxUtilities.cryptoUtil.generateSecureAuthIntentV2,
                yg = function(e) {
                    var t = e.closeModal,
                        n = yv(),
                        r = n.state,
                        o = r.resources,
                        i = r.eventService,
                        a = r.requestService,
                        u = n.dispatch,
                        s = e0((0, eD.useState)(!1), 2),
                        c = s[0],
                        l = s[1],
                        f = e0((0, eD.useState)(null), 2),
                        d = f[0],
                        p = f[1];
                    return (0, eL.jsxs)(eP().Fragment, {
                        children: [(0, eL.jsxs)(m0, {
                            children: [(0, eL.jsx)(m1, {
                                children: o.Header.LogOutAllSessions
                            }), (0, eL.jsx)("p", {
                                className: "modal-margin-bottom",
                                children: o.Description.YouWillBeLoggedOutAllSessions
                            }), (0, eL.jsx)("p", {
                                className: "text-error xsmall",
                                children: d
                            })]
                        }), (0, eL.jsxs)(m2, {
                            className: "flex gap-medium",
                            children: [(0, eL.jsx)(vu, {
                                variant: "Standard",
                                onClick: t,
                                isDisabled: c,
                                isLoading: c,
                                size: "Large",
                                className: "flex-col fill",
                                children: o.Action.Cancel
                            }), (0, eL.jsx)(vu, {
                                variant: "Alert",
                                onClick: function() {
                                    return tn(function() {
                                        var e, n;
                                        return tr(this, function(r) {
                                            switch (r.label) {
                                                case 0:
                                                    return l(!0), n = (e = a.sessionManagement).logoutFromAllSessionsAndReauthenticate, [4, yy()];
                                                case 1:
                                                    return [4, n.apply(e, [r.sent()])];
                                                case 2:
                                                    return r.sent().isError ? (l(!1), p("".concat(o.Message.Error.Default, " ").concat(o.Action.PleaseTryAgain))) : (i.sendSignedOutOfAllSessionsEvent(), p(null), u({
                                                        type: yr.REMOVE_ALL_OTHER_SESSIONS
                                                    })), t(), [2]
                                            }
                                        })
                                    })()
                                },
                                isDisabled: c,
                                isLoading: c,
                                size: "Large",
                                className: "flex-col fill",
                                children: c ? (0, eL.jsx)("span", {
                                    className: "spinner spinner-xs spinner-no-margin"
                                }) : o.Action.LogOut
                            })]
                        })]
                    })
                },
                yb = function(e) {
                    var t = e.closeModal,
                        n = yv(),
                        r = n.state,
                        o = r.resources,
                        i = r.eventService,
                        a = r.requestService,
                        u = r.unknownSessions,
                        s = n.dispatch,
                        c = e0((0, eD.useState)(!1), 2),
                        l = c[0],
                        f = c[1],
                        d = e0((0, eD.useState)(null), 2),
                        p = d[0],
                        h = d[1];
                    return (0, eL.jsxs)(eP().Fragment, {
                        children: [(0, eL.jsxs)(m0, {
                            children: [(0, eL.jsx)(m1, {
                                children: o.Header.UnknownInfo
                            }), (0, eL.jsx)("p", {
                                className: "text-center modal-margin-bottom",
                                children: o.Description.OldSessionsWithUnknownData
                            }), (0, eL.jsx)("p", {
                                className: "text-error xsmall",
                                children: p
                            })]
                        }), (0, eL.jsx)(m2, {
                            children: (0, eL.jsx)(vu, {
                                variant: "Alert",
                                onClick: function() {
                                    return tn(function() {
                                        var e;
                                        return tr(this, function(n) {
                                            switch (n.label) {
                                                case 0:
                                                    return f(!0), [4, Promise.all(u.map(function(e) {
                                                        return a.sessionManagement.logoutSession(e.token)
                                                    }))];
                                                case 1:
                                                    if (e = n.sent().reduce(function(e, t, n) {
                                                            return t.isError || (i.sendSignedOutOfSessionEvent(u[n].token), e.add(u[n].token)), e
                                                        }, new Set), s({
                                                            type: yr.REMOVE_UNKNOWN_SESSIONS,
                                                            tokensToRemove: e
                                                        }), e.size < u.length) return f(!1), h("".concat(o.Message.Error.Default, " ").concat(o.Action.PleaseTryAgain)), [2];
                                                    return h(null), t(), [2]
                                            }
                                        })
                                    })()
                                },
                                isDisabled: l,
                                isLoading: l,
                                children: l ? (0, eL.jsx)("span", {
                                    className: "spinner spinner-xs spinner-no-margin"
                                }) : o.Action.LogOutOfUnknownSessions
                            })
                        })]
                    })
                };
            (0, eD.createContext)(null), (0, eD.createContext)(null);
            var yw = (0, eD.createContext)(null),
                yS = {
                    Small: "XSmall",
                    Medium: "Small",
                    Large: "Medium"
                },
                yE = {
                    Small: ["height-600", "text-label-small"],
                    Medium: ["height-800", "text-label-medium"],
                    Large: ["height-1000", "text-label-medium"]
                },
                yO = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-large"
                },
                y_ = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-medium"
                },
                yN = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-large"
                },
                yA = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-medium"
                },
                yx = {
                    Small: "padding-left-xsmall",
                    Medium: "padding-left-[var(--size-150)]",
                    Large: "padding-left-small"
                },
                yT = {
                    Small: "padding-right-[var(--size-150)]",
                    Medium: "padding-right-small",
                    Large: "padding-right-[var(--size-250)]"
                },
                yI = {
                    Standard: "bg-shift-300",
                    Utility: "bg-none"
                },
                yC = {
                    Small: "size-[var(--icon-size-xsmall)]",
                    Medium: "size-[var(--icon-size-small)]",
                    Large: "size-[var(--icon-size-medium)]"
                },
                yR = function(e) {
                    var t = e.iconName,
                        n = e.node,
                        r = e.size;
                    return null != t ? eP().createElement(vn, {
                        name: t,
                        size: yS[r]
                    }) : null != n ? eP().createElement("span", {
                        className: di("inline-flex items-center justify-center shrink-0", yC[r])
                    }, n) : null
                },
                yL = (0, eD.forwardRef)(function(e, t) {
                    var n, r = dr([e, t]),
                        o = r[0],
                        i = r.slice(1),
                        a = o.className,
                        u = o.style,
                        s = o.text,
                        c = o.isDisabled,
                        l = o.size,
                        f = o.variant,
                        d = void 0 === f ? "Standard" : f,
                        p = o.leadingIconName,
                        h = o.leadingIconNode,
                        v = o.trailingIconName,
                        m = o.trailingIconNode,
                        y = on(o, ["className", "style", "text", "isDisabled", "size", "variant", "leadingIconName", "leadingIconNode", "trailingIconName", "trailingIconNode"]),
                        g = e0(i, 1)[0],
                        b = (0, eD.useContext)(yw),
                        w = null != (n = null == b ? void 0 : b.size) ? n : void 0 === l ? "Medium" : l,
                        S = void 0 !== c && c || (null == b ? void 0 : b.isDisabled) || !1,
                        E = null != p || null != h,
                        O = null != v || null != m,
                        _ = di(S ? hH : [da, "cursor-pointer"], "relative flex justify-center items-center radius-circle stroke-none", E ? y_[w] : yO[w], O ? yA[w] : yN[w], yE[w], a),
                        N = eP().createElement(eP().Fragment, null, eP().createElement(du, null), eP().createElement(yR, {
                            iconName: p,
                            node: h,
                            size: w
                        }), eP().createElement("span", {
                            className: di("padding-y-xsmall text-no-wrap text-truncate-end", E && yx[w], O && yT[w])
                        }, s), eP().createElement(yR, {
                            iconName: v,
                            node: m,
                            size: w
                        })),
                        A = eX({
                            textDecoration: "none"
                        }, u);
                    if ("a" === y.as) {
                        y.as;
                        var x = y.href,
                            T = on(y, ["as", "href"]);
                        return eP().createElement("a", nE(eX({
                            ref: g
                        }, T), {
                            "aria-disabled": S,
                            href: S ? void 0 : x,
                            className: di(_, yI[d], "content-action-utility"),
                            style: A
                        }), N)
                    }
                    y.as;
                    var I = y.isChecked,
                        C = y.onCheckedChange,
                        R = on(y, ["as", "isChecked", "onCheckedChange"]);
                    return eP().createElement("button", nE(eX({
                        ref: g,
                        type: "button"
                    }, R), {
                        className: di(I ? "bg-inverse-surface-0" : yI[d], I ? "content-inverse-emphasis" : "content-action-utility", _),
                        style: A,
                        "aria-pressed": I,
                        disabled: S,
                        onClick: null == C ? void 0 : function() {
                            return C(!I)
                        }
                    }), N)
                }),
                yD = function() {
                    var e, t = yv().state,
                        n = t.selectedSession,
                        r = t.resources,
                        o = (null != (e = null == n ? void 0 : n.delayLabels) ? e : []).map(function(e) {
                            return yl(r, e)
                        }),
                        i = function(e) {
                            if (e !== r.Label.Delay.Status.Completed) return "icon-filled-clock"
                        };
                    return (0, eL.jsxs)(m0, {
                        children: [(0, eL.jsx)(m1, {
                            children: r.Label.SecurityDelays
                        }), (0, eL.jsx)(dp, {
                            children: o.map(function(e, t) {
                                return (0, eL.jsx)(dd, {
                                    title: e.label,
                                    description: e.startedAt,
                                    divider: t < o.length - 1 ? "Full" : "None",
                                    isContained: !0,
                                    trailing: (0, eL.jsx)(yL, {
                                        leadingIconName: i(e.status),
                                        as: "button",
                                        isChecked: !1,
                                        size: "Small",
                                        text: e.status,
                                        variant: "Standard"
                                    })
                                }, e.label)
                            })
                        })]
                    })
                },
                yP = function(e) {
                    e.closeModal;
                    var t, n, r = yv(),
                        o = r.state,
                        i = o.selectedSession,
                        a = o.resources,
                        u = r.dispatch,
                        s = "".concat(a.Message.Error.Default, " ").concat(a.Action.PleaseTryAgain),
                        c = null !== i && null !== i.agent && null !== i.agent.os && (i.agent.os.includes("Xbox") || i.agent.os.includes("PlayStation")),
                        l = (null == i ? void 0 : i.delayLabels) !== null && (null == i || null == (n = i.delayLabels) ? void 0 : n.length) && i.delayLabels.length > 0,
                        f = l ? (0, eL.jsx)(vn, {
                            name: "icon-regular-chevron-large-right",
                            size: "Medium"
                        }) : void 0,
                        d = l ? function() {
                            u({
                                type: yr.SET_MODAL_STATE,
                                modalState: yi.SECURITY_DELAYS,
                                session: i
                            })
                        } : void 0;
                    return (0, eL.jsxs)(eP().Fragment, {
                        children: [(0, eL.jsxs)(m0, {
                            children: [(0, eL.jsx)(m1, {
                                children: a.Header.ThisDevice
                            }), null === i ? (0, eL.jsx)("div", {
                                className: "session-info-section",
                                children: (0, eL.jsx)("div", {
                                    className: "no-footer",
                                    children: s
                                })
                            }) : (0, eL.jsxs)(dp, {
                                children: [(0, eL.jsx)(dd, {
                                    title: a.Label.DeviceDetails,
                                    description: ye(a, i.agent),
                                    divider: "Full",
                                    isContained: !0
                                }), (0, eL.jsx)(dd, {
                                    title: a.Label.Location,
                                    description: yn(a, i.location),
                                    divider: "Full",
                                    isContained: !0
                                }), (0, eL.jsx)(dd, {
                                    title: a.Label.LastActive,
                                    description: yt(a, i.lastAccessedTimestampEpochMilliseconds),
                                    divider: "Full",
                                    isContained: !0
                                }), (0, eL.jsx)(dd, {
                                    title: a.Label.SecurityDelays,
                                    description: yd(a, null != (t = null == i ? void 0 : i.delayLabels) ? t : []),
                                    divider: "None",
                                    trailing: f,
                                    onSelect: d,
                                    isContained: !0
                                })]
                            })]
                        }), null !== i && !i.isCurrentSession && (0, eL.jsxs)(m2, {
                            className: "flex flex-col gap-medium",
                            children: [c && (0, eL.jsx)("div", {
                                className: "small",
                                children: a.Description.ConsoleLogoutDisclaimer
                            }), (0, eL.jsx)(vu, {
                                variant: "Alert",
                                onClick: function() {
                                    u({
                                        type: yr.SET_MODAL_STATE,
                                        modalState: yi.LOG_OUT_CONFIRMATION,
                                        session: i
                                    })
                                },
                                children: a.Action.LogOutOfSession
                            })]
                        })]
                    })
                },
                yU = function(e) {
                    var t = e.session,
                        n = yv(),
                        r = n.state,
                        o = r.resources,
                        i = r.eventService,
                        a = n.dispatch;
                    return (0, eL.jsx)(dd, {
                        title: ye(o, t.agent),
                        metadata: t.isCurrentSession ? o.Label.Value.ThisSession : yn(o, t.location),
                        description: t.isCurrentSession ? o.Label.Value.JustNow : yt(o, t.lastAccessedTimestampEpochMilliseconds),
                        divider: "Full",
                        isContained: !0,
                        onSelect: function() {
                            i.sendOpenedSessionDetailsEvent(t.token), a({
                                type: yr.SET_MODAL_STATE,
                                modalState: yi.SESSION_INFO,
                                session: t
                            })
                        },
                        trailing: (0, eL.jsxs)("span", {
                            className: "flex items-center gap-small",
                            children: [t.isTrustedSession && (0, eL.jsx)(yL, {
                                as: "button",
                                isChecked: !1,
                                size: "Small",
                                text: o.Label.Value.Trusted,
                                variant: "Standard"
                            }), t.delayLabels && t.delayLabels.length > 0 && (0, eL.jsx)(yL, {
                                as: "button",
                                isChecked: !1,
                                size: "Small",
                                text: "".concat(t.delayLabels.length, " ").concat(o.Label.DelayLowercase),
                                variant: "Standard"
                            }), (0, eL.jsx)(vn, {
                                name: "icon-regular-chevron-large-right",
                                size: "Medium"
                            })]
                        }),
                        className: "padding-y-large"
                    })
                },
                yk = n(611),
                yM = n.n(yk),
                yj = function(e) {
                    var t = e.isLastSessionToDisplay,
                        n = yv(),
                        r = n.state,
                        o = r.resources,
                        i = r.unknownSessions,
                        a = n.dispatch,
                        u = function() {
                            a({
                                type: yr.SET_MODAL_STATE,
                                modalState: yi.LOG_OUT_OF_UNKNOWN_SESSIONS,
                                session: null
                            })
                        },
                        s = function(e) {
                            "Enter" === e.key && u()
                        },
                        c = yM()("rbx-divider text-new-line", {
                            "last-divider": t
                        }),
                        l = function() {
                            return (0, eL.jsxs)(eP().Fragment, {
                                children: [(0, eL.jsx)("div", {
                                    className: "text-description location-description",
                                    children: (0, eL.jsx)("div", {
                                        children: "\xa0"
                                    })
                                }), (0, eL.jsx)("span", {
                                    className: "unknown-sessions icon-moreinfo",
                                    role: "button",
                                    onClick: u,
                                    onKeyDown: s,
                                    tabIndex: 0,
                                    children: ""
                                }), (0, eL.jsx)("div", {
                                    children: o.Label.Value.UnknownWithCount(i.length)
                                }), (0, eL.jsx)("div", {
                                    className: "text-description text-new-line",
                                    children: (0, eL.jsx)("div", {
                                        children: "\xa0"
                                    })
                                }), (0, eL.jsx)("div", {
                                    className: c
                                })]
                            })
                        };
                    return (0, eL.jsxs)(eP().Fragment, {
                        children: [(0, eL.jsx)("div", {
                            className: "session-row-narrow",
                            role: "button",
                            onClick: u,
                            onKeyDown: s,
                            tabIndex: 0,
                            children: l()
                        }), (0, eL.jsx)("div", {
                            className: "session-row-wide",
                            children: l()
                        })]
                    })
                },
                yW = function(e) {
                    switch (e) {
                        case yi.SESSION_INFO:
                            return {
                                innerFragment: yP, size: "Large", hasCloseAffordance: !0
                            };
                        case yi.LOG_OUT_CONFIRMATION:
                            return {
                                innerFragment: ym, size: "Large", hasCloseAffordance: !1
                            };
                        case yi.LOG_OUT_OF_ALL_SESSIONS:
                            return {
                                innerFragment: yg, size: "Large", hasCloseAffordance: !1
                            };
                        case yi.LOG_OUT_OF_UNKNOWN_SESSIONS:
                            return {
                                innerFragment: yb, size: "Large", hasCloseAffordance: !1
                            };
                        case yi.SECURITY_DELAYS:
                            return {
                                innerFragment: yD, size: "Large", hasCloseAffordance: !0
                            };
                        default:
                            return null
                    }
                },
                yz = function() {
                    var e = yv(),
                        t = e.state,
                        n = t.resources,
                        r = t.requestService,
                        o = t.sessions,
                        i = t.unknownSessions,
                        a = t.hasMore,
                        u = t.nextCursor,
                        s = t.numSessionsToDisplay,
                        c = (t.userHasConsoleSession, t.modalState),
                        l = e.dispatch,
                        f = e0((0, eD.useState)(null), 2),
                        d = f[0],
                        p = f[1],
                        h = e0((0, eD.useState)(!1), 2),
                        v = h[0],
                        m = h[1],
                        y = e0((0, eD.useState)(!1), 2),
                        g = y[0],
                        b = y[1],
                        w = e0((0, eD.useState)(!1), 2),
                        S = w[0],
                        E = w[1],
                        O = (0, eD.useRef)(null),
                        _ = function() {
                            l({
                                type: yr.SET_MODAL_STATE,
                                modalState: yi.NONE,
                                session: null
                            })
                        },
                        N = function() {
                            return tn(function() {
                                var e, t, i, c, f;
                                return tr(this, function(d) {
                                    switch (d.label) {
                                        case 0:
                                            if (e = u, t = a, i = null, c = 10, !(a && o.length < s + c)) return [3, 2];
                                            return m(!0), [4, tn(function() {
                                                var e, t, n, o, i;
                                                return tr(this, function(a) {
                                                    switch (a.label) {
                                                        case 0:
                                                            e = 0, t = [], n = !0, o = u, a.label = 1;
                                                        case 1:
                                                            if (!(t.length < 25 && e < 5 && n)) return [3, 3];
                                                            return [4, r.sessionManagement.getSessions(o, (25 - t.length).toString())];
                                                        case 2:
                                                            if ((i = a.sent()).isError) return [2, {
                                                                isError: !0,
                                                                error: i.error
                                                            }];
                                                            return t = t.concat(i.value.sessions), n = i.value.hasMore, o = i.value.nextCursor, e += 1, [3, 1];
                                                        case 3:
                                                            return [2, {
                                                                isError: !1,
                                                                sessions: t,
                                                                hasMore: n,
                                                                nextCursor: o
                                                            }]
                                                    }
                                                })
                                            })()];
                                        case 1:
                                            if ((f = d.sent()).isError) return m(!1), p("".concat(n.Message.Error.Default, " ").concat(n.Action.PleaseTryAgain)), [2];
                                            i = f.sessions, e = f.nextCursor, t = f.hasMore, d.label = 2;
                                        case 2:
                                            return m(!1), p(null), l({
                                                type: yr.SHOW_MORE,
                                                sessionsToAdd: i,
                                                nextCursor: e,
                                                hasMore: t,
                                                amountToShowMore: c
                                            }), [2]
                                    }
                                })
                            })()
                        };
                    (0, eD.useEffect)(function() {
                        var e = O.current;
                        null !== e && !g && window.location.search.includes("scroll-to-session-management") && (b(!0), setTimeout(function() {
                            return e.scrollIntoView({
                                behavior: "smooth",
                                block: "start"
                            })
                        }, 1750))
                    }, [g]);
                    var A = o.slice(0, s),
                        x = A.map(function(e, t) {
                            return (0, eL.jsx)(yU, {
                                session: e,
                                isLastSessionToDisplay: t === o.length - 1 && !a && 0 === i.length
                            }, e.token)
                        }),
                        T = o.length > A.length || a;
                    i.length > 0 && x.push((0, eL.jsx)(yj, {
                        isLastSessionToDisplay: !T
                    }));
                    var I = yW(c);
                    return (0, eL.jsxs)(dp, {
                        className: "flex flex-col padding-large",
                        ref: O,
                        children: [(0, eL.jsx)(dd, {
                            title: n.Header.DevicesWhereYouAreLoggedIn,
                            description: n.Description.ConfidenceTrusted,
                            trailing: (0, eL.jsx)(hB, {
                                position: "top-start",
                                title: n.Label.TooltipTitle,
                                description: n.Label.ApproximateLocationAndTimestamp,
                                open: S,
                                onOpenChange: E,
                                children: (0, eL.jsx)(hK, {
                                    asChild: !0,
                                    children: (0, eL.jsx)(h9, {
                                        icon: "icon-regular-circle-question",
                                        size: "Small",
                                        variant: "Utility",
                                        ariaLabel: n.Label.ApproximateLocationAndTimestamp,
                                        isCircular: !0,
                                        onClick: function() {
                                            return E(function(e) {
                                                return !e
                                            })
                                        }
                                    })
                                })
                            }),
                            isContained: !0,
                            divider: "Full",
                            className: "padding-y-large"
                        }), 0 === o.length ? (0, eL.jsx)("span", {
                            className: "spinner spinner-default spinner-no-margin modal-margin-bottom-large"
                        }) : (0, eL.jsxs)(eP().Fragment, {
                            children: [x, T && (v ? (0, eL.jsx)("span", {
                                className: "spinner spinner-xs spinner-no-margin"
                            }) : (0, eL.jsxs)("div", {
                                children: [(0, eL.jsx)("div", {
                                    className: "show-more text-new-line modal-margin-bottom",
                                    role: "button",
                                    onClick: N,
                                    onKeyDown: function(e) {
                                        "Enter" === e.key && N()
                                    },
                                    tabIndex: 0,
                                    children: n.Action.ShowMore
                                }), (0, eL.jsx)("p", {
                                    className: "text-error xsmall",
                                    children: d
                                }), d && (0, eL.jsx)("div", {
                                    className: "text-new-line"
                                })]
                            })), (0, eL.jsx)(vu, {
                                className: "margin-y-medium",
                                onClick: function() {
                                    l({
                                        type: yr.SET_MODAL_STATE,
                                        modalState: yi.LOG_OUT_OF_ALL_SESSIONS,
                                        session: null
                                    })
                                },
                                size: "Large",
                                variant: "Standard",
                                isDisabled: v,
                                children: n.Action.LogOutAllSessions
                            })]
                        }), I && (0, eL.jsx)(m$, nE(eX({
                            open: !0,
                            onOpenChange: function(e) {
                                e || _()
                            },
                            size: I.size,
                            isModal: !0
                        }, I.hasCloseAffordance ? {
                            hasCloseAffordance: !0,
                            closeLabel: n.Action.Cancel
                        } : {
                            hasCloseAffordance: !1
                        }), {
                            children: (0, eL.jsx)(mJ, {
                                className: "width-full",
                                children: (0, eL.jsx)(m0, {
                                    children: (0, eL.jsx)(I.innerFragment, {
                                        closeModal: _
                                    })
                                })
                            })
                        }))]
                    })
                },
                yV = (0, f7.withTranslations)(function(e) {
                    var t = e.eventService,
                        n = e.requestService,
                        r = e.numSessionsToDisplay,
                        o = e.userHasConsoleSession,
                        i = e.translate;
                    return (0, eL.jsx)(f8.QueryClientProvider, {
                        client: f7.queryClient,
                        children: (0, eL.jsx)(yh, {
                            eventService: t,
                            requestService: n,
                            numSessionsToDisplay: r,
                            userHasConsoleSession: o,
                            translate: i,
                            children: (0, eL.jsx)(yz, {})
                        })
                    })
                }, {
                    common: [],
                    feature: "Feature.SessionManagement"
                }),
                yF = function() {
                    function e() {
                        ez(this, e)
                    }
                    return cu(e, [{
                        key: "sendSignedOutOfAllSessionsEvent",
                        value: function() {
                            ej().EventStream.SendEventWithTarget(f9, de, {}, ej().EventStream.TargetTypes.WWW)
                        }
                    }, {
                        key: "sendSignedOutOfSessionEvent",
                        value: function(e) {
                            ej().EventStream.SendEventWithTarget(f9, dt, {
                                sessionId: e
                            }, ej().EventStream.TargetTypes.WWW)
                        }
                    }, {
                        key: "sendOpenedSessionDetailsEvent",
                        value: function(e) {
                            ej().EventStream.SendEventWithTarget(f9, dn, {
                                sessionId: e
                            }, ej().EventStream.TargetTypes.WWW)
                        }
                    }]), e
                }(),
                yB = new function e() {
                    ez(this, e), eV(this, "captcha", er), eV(this, "captchaV2", ei), eV(this, "email", eo), eV(this, "fido2", ex), eV(this, "games", ea), eV(this, "metrics", eO), eV(this, "myAccount", eu), eV(this, "otp", es), eV(this, "password", ec), eV(this, "phone", el), eV(this, "playstation", ef), eV(this, "promptAssignments", ed), eV(this, "securityQuestions", em), eV(this, "sessionManagement", ey), eV(this, "rostile", ev), eV(this, "thumbnails", eg), eV(this, "turnstile", eb), eV(this, "twoStepVerification", ew), eV(this, "universalAppConfiguration", eS), eV(this, "proofOfSpace", ep), eV(this, "proofOfWork", eh), eV(this, "xbox", eE), eV(this, "privateAccessToken", e_), eV(this, "genericChallenge", eN), eV(this, "authApi", eA), eV(this, "accountRecoveryApi", eT), eV(this, "legacyAccountInfoApi", eI), eV(this, "userSettingsApi", eC), eV(this, "usersApi", eR)
                };
            Object.assign(ej(), {
                SessionManagement: {
                    renderComponent: function(e) {
                        var t = document.getElementById(e.containerId);
                        if (null !== t) {
                            (0, eU.unmountComponentAtNode)(t);
                            var n = new yF,
                                r = e.userHasConsoleSession || !1;
                            return (0, eU.render)((0, eL.jsx)(yV, {
                                eventService: n,
                                requestService: yB,
                                numSessionsToDisplay: 10,
                                userHasConsoleSession: r
                            }), t), !0
                        }
                        return !1
                    }
                }
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "SessionManagement");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/sessionManagement-80779a648f5b42e7.js.map