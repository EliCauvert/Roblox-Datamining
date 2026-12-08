! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "e6662b2033c8795527538c65b28a37f02a1516cd"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "4e048a37-150a-4820-bb8e-a3fb5b09619d", e._sentryDebugIdIdentifier = "sentry-dbid-4e048a37-150a-4820-bb8e-a3fb5b09619d")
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
                    var t = u(e),
                        n = t[0],
                        r = t[1];
                    return (n + r) * 3 / 4 - r
                }, t.toByteArray = function(e) {
                    var t, n, a = u(e),
                        o = a[0],
                        l = a[1],
                        s = new i((o + l) * 3 / 4 - l),
                        c = 0,
                        d = l > 0 ? o - 4 : o;
                    for (n = 0; n < d; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], s[c++] = t >> 16 & 255, s[c++] = t >> 8 & 255, s[c++] = 255 & t;
                    return 2 === l && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, s[c++] = 255 & t), 1 === l && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, s[c++] = t >> 8 & 255, s[c++] = 255 & t), s
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, i = r % 3, a = [], o = 0, l = r - i; o < l; o += 16383) a.push(function(e, t, r) {
                        for (var i, a = [], o = t; o < r; o += 3) i = (e[o] << 16 & 0xff0000) + (e[o + 1] << 8 & 65280) + (255 & e[o + 2]), a.push(n[i >> 18 & 63] + n[i >> 12 & 63] + n[i >> 6 & 63] + n[63 & i]);
                        return a.join("")
                    }(e, o, o + 16383 > l ? l : o + 16383));
                    return 1 === i ? a.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === i && a.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), a.join("")
                };
                for (var n = [], r = [], i = "u" > typeof Uint8Array ? Uint8Array : Array, a = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", o = 0, l = a.length; o < l; ++o) n[o] = a[o], r[a.charCodeAt(o)] = o;

                function u(e) {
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
                    i = n(844),
                    a = n(742),
                    o = n(619),
                    l = "function" == typeof Symbol && "function" == typeof Symbol.for ? Symbol.for("nodejs.util.inspect.custom") : null;

                function u(e) {
                    if (e > 0x7fffffff) throw RangeError('The value "' + e + '" is invalid for option "size"');
                    var t = new Uint8Array(e);
                    return Object.setPrototypeOf(t, s.prototype), t
                }

                function s(e, t, n) {
                    if ("number" == typeof e) {
                        if ("string" == typeof t) throw TypeError('The "string" argument must be of type string. Received type number');
                        return f(e)
                    }
                    return c(e, t, n)
                }

                function c(e, t, n) {
                    if ("string" == typeof e) {
                        var r = e,
                            a = t;
                        if (("string" != typeof a || "" === a) && (a = "utf8"), !s.isEncoding(a)) throw TypeError("Unknown encoding: " + a);
                        var o = 0 | v(r, a),
                            l = u(o),
                            c = l.write(r, a);
                        return c !== o && (l = l.slice(0, c)), l
                    }
                    if (ArrayBuffer.isView(e)) {
                        var d = e;
                        if (O(d, Uint8Array)) {
                            var f = new Uint8Array(d);
                            return p(f.buffer, f.byteOffset, f.byteLength)
                        }
                        return h(d)
                    }
                    if (null == e) throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)));
                    if (O(e, ArrayBuffer) || e && O(e.buffer, ArrayBuffer) || "u" > typeof SharedArrayBuffer && (O(e, SharedArrayBuffer) || e && O(e.buffer, SharedArrayBuffer))) return p(e, t, n);
                    if ("number" == typeof e) throw TypeError('The "value" argument must not be of type number. Received type number');
                    var y = e.valueOf && e.valueOf();
                    if (null != y && y !== e) return s.from(y, t, n);
                    var g = function(e) {
                        if (s.isBuffer(e)) {
                            var t = 0 | m(e.length),
                                n = u(t);
                            return 0 === n.length || e.copy(n, 0, 0, t), n
                        }
                        return void 0 !== e.length ? "number" != typeof e.length || function(e) {
                            return e != e
                        }(e.length) ? u(0) : h(e) : "Buffer" === e.type && Array.isArray(e.data) ? h(e.data) : void 0
                    }(e);
                    if (g) return g;
                    if ("u" > typeof Symbol && null != Symbol.toPrimitive && "function" == typeof e[Symbol.toPrimitive]) return s.from(e[Symbol.toPrimitive]("string"), t, n);
                    throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)))
                }

                function d(e) {
                    if ("number" != typeof e) throw TypeError('"size" argument must be of type number');
                    if (e < 0) throw RangeError('The value "' + e + '" is invalid for option "size"')
                }

                function f(e) {
                    return d(e), u(e < 0 ? 0 : 0 | m(e))
                }

                function h(e) {
                    for (var t = e.length < 0 ? 0 : 0 | m(e.length), n = u(t), r = 0; r < t; r += 1) n[r] = 255 & e[r];
                    return n
                }

                function p(e, t, n) {
                    var r;
                    if (t < 0 || e.byteLength < t) throw RangeError('"offset" is outside of buffer bounds');
                    if (e.byteLength < t + (n || 0)) throw RangeError('"length" is outside of buffer bounds');
                    return Object.setPrototypeOf(r = void 0 === t && void 0 === n ? new Uint8Array(e) : void 0 === n ? new Uint8Array(e, t) : new Uint8Array(e, t, n), s.prototype), r
                }

                function m(e) {
                    if (e >= 0x7fffffff) throw RangeError("Attempt to allocate Buffer larger than maximum size: 0x7fffffff bytes");
                    return 0 | e
                }

                function v(e, t) {
                    if (s.isBuffer(e)) return e.length;
                    if (ArrayBuffer.isView(e) || O(e, ArrayBuffer)) return e.byteLength;
                    if ("string" != typeof e) throw TypeError('The "string" argument must be one of type string, Buffer, or ArrayBuffer. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    var n = e.length,
                        r = arguments.length > 2 && !0 === arguments[2];
                    if (!r && 0 === n) return 0;
                    for (var a = !1;;) switch (t) {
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
                            return k(e).length;
                        default:
                            if (a) return r ? -1 : T(e).length;
                            t = ("" + t).toLowerCase(), a = !0
                    }
                }

                function y(e, t, n) {
                    var r, i, o, l = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var i = "", a = t; a < n; ++a) i += R[e[a]];
                                return i
                            }(this, t, n);
                        case "utf8":
                        case "utf-8":
                            return E(this, t, n);
                        case "ascii":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var i = t; i < n; ++i) r += String.fromCharCode(127 & e[i]);
                                return r
                            }(this, t, n);
                        case "latin1":
                        case "binary":
                            return function(e, t, n) {
                                var r = "";
                                n = Math.min(e.length, n);
                                for (var i = t; i < n; ++i) r += String.fromCharCode(e[i]);
                                return r
                            }(this, t, n);
                        case "base64":
                            return r = this, i = t, o = n, 0 === i && o === r.length ? a.fromByteArray(r) : a.fromByteArray(r.slice(i, o));
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return function(e, t, n) {
                                for (var r = e.slice(t, n), i = "", a = 0; a < r.length - 1; a += 2) i += String.fromCharCode(r[a] + 256 * r[a + 1]);
                                return i
                            }(this, t, n);
                        default:
                            if (l) throw TypeError("Unknown encoding: " + e);
                            e = (e + "").toLowerCase(), l = !0
                    }
                }

                function g(e, t, n) {
                    var r = e[t];
                    e[t] = e[n], e[n] = r
                }

                function b(e, t, n, r, i) {
                    var a;
                    if (0 === e.length) return -1;
                    if ("string" == typeof n ? (r = n, n = 0) : n > 0x7fffffff ? n = 0x7fffffff : n < -0x80000000 && (n = -0x80000000), (a = n *= 1) != a && (n = i ? 0 : e.length - 1), n < 0 && (n = e.length + n), n >= e.length)
                        if (i) return -1;
                        else n = e.length - 1;
                    else if (n < 0)
                        if (!i) return -1;
                        else n = 0;
                    if ("string" == typeof t && (t = s.from(t, r)), s.isBuffer(t)) return 0 === t.length ? -1 : w(e, t, n, r, i);
                    if ("number" == typeof t) {
                        if (t &= 255, "function" == typeof Uint8Array.prototype.indexOf)
                            if (i) return Uint8Array.prototype.indexOf.call(e, t, n);
                            else return Uint8Array.prototype.lastIndexOf.call(e, t, n);
                        return w(e, [t], n, r, i)
                    }
                    throw TypeError("val must be string, number or Buffer")
                }

                function w(e, t, n, r, i) {
                    var a, o = 1,
                        l = e.length,
                        u = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        o = 2, l /= 2, u /= 2, n /= 2
                    }

                    function s(e, t) {
                        return 1 === o ? e[t] : e.readUInt16BE(t * o)
                    }
                    if (i) {
                        var c = -1;
                        for (a = n; a < l; a++)
                            if (s(e, a) === s(t, -1 === c ? 0 : a - c)) {
                                if (-1 === c && (c = a), a - c + 1 === u) return c * o
                            } else - 1 !== c && (a -= a - c), c = -1
                    } else
                        for (n + u > l && (n = l - u), a = n; a >= 0; a--) {
                            for (var d = !0, f = 0; f < u; f++)
                                if (s(e, a + f) !== s(t, f)) {
                                    d = !1;
                                    break
                                } if (d) return a
                        }
                    return -1
                }

                function E(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], i = t; i < n;) {
                        var a, o, l, u, s = e[i],
                            c = null,
                            d = s > 239 ? 4 : s > 223 ? 3 : s > 191 ? 2 : 1;
                        if (i + d <= n) switch (d) {
                            case 1:
                                s < 128 && (c = s);
                                break;
                            case 2:
                                (192 & (a = e[i + 1])) == 128 && (u = (31 & s) << 6 | 63 & a) > 127 && (c = u);
                                break;
                            case 3:
                                a = e[i + 1], o = e[i + 2], (192 & a) == 128 && (192 & o) == 128 && (u = (15 & s) << 12 | (63 & a) << 6 | 63 & o) > 2047 && (u < 55296 || u > 57343) && (c = u);
                                break;
                            case 4:
                                a = e[i + 1], o = e[i + 2], l = e[i + 3], (192 & a) == 128 && (192 & o) == 128 && (192 & l) == 128 && (u = (15 & s) << 18 | (63 & a) << 12 | (63 & o) << 6 | 63 & l) > 65535 && u < 1114112 && (c = u)
                        }
                        null === c ? (c = 65533, d = 1) : c > 65535 && (c -= 65536, r.push(c >>> 10 & 1023 | 55296), c = 56320 | 1023 & c), r.push(c), i += d
                    }
                    var f = r,
                        h = f.length;
                    if (h <= 4096) return String.fromCharCode.apply(String, f);
                    for (var p = "", m = 0; m < h;) p += String.fromCharCode.apply(String, f.slice(m, m += 4096));
                    return p
                }

                function I(e, t, n) {
                    if (e % 1 != 0 || e < 0) throw RangeError("offset is not uint");
                    if (e + t > n) throw RangeError("Trying to access beyond buffer length")
                }

                function S(e, t, n, r, i, a) {
                    if (!s.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > i || t < a) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function P(e, t, n, r, i, a) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function x(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || P(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), o.write(e, t, n, r, 23, 4), n + 4
                }

                function A(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || P(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), o.write(e, t, n, r, 52, 8), n + 8
                }
                t.Buffer = s, t.SlowBuffer = function(e) {
                    return +e != e && (e = 0), s.alloc(+e)
                }, t.INSPECT_MAX_BYTES = 50, t.kMaxLength = 0x7fffffff, s.TYPED_ARRAY_SUPPORT = function() {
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
                }(), !s.TYPED_ARRAY_SUPPORT && "u" > typeof console && "function" == typeof console.error && console.error("This browser lacks typed array (Uint8Array) support which is required by `buffer` v5.x. Use `buffer` v4.x if you require old browser support."), Object.defineProperty(s.prototype, "parent", {
                    enumerable: !0,
                    get: function() {
                        if (s.isBuffer(this)) return this.buffer
                    }
                }), Object.defineProperty(s.prototype, "offset", {
                    enumerable: !0,
                    get: function() {
                        if (s.isBuffer(this)) return this.byteOffset
                    }
                }), s.poolSize = 8192, s.from = function(e, t, n) {
                    return c(e, t, n)
                }, Object.setPrototypeOf(s.prototype, Uint8Array.prototype), Object.setPrototypeOf(s, Uint8Array), s.alloc = function(e, t, n) {
                    return (d(e), e <= 0) ? u(e) : void 0 !== t ? "string" == typeof n ? u(e).fill(t, n) : u(e).fill(t) : u(e)
                }, s.allocUnsafe = function(e) {
                    return f(e)
                }, s.allocUnsafeSlow = function(e) {
                    return f(e)
                }, s.isBuffer = function(e) {
                    return null != e && !0 === e._isBuffer && e !== s.prototype
                }, s.compare = function(e, t) {
                    if (O(e, Uint8Array) && (e = s.from(e, e.offset, e.byteLength)), O(t, Uint8Array) && (t = s.from(t, t.offset, t.byteLength)), !s.isBuffer(e) || !s.isBuffer(t)) throw TypeError('The "buf1", "buf2" arguments must be one of type Buffer or Uint8Array');
                    if (e === t) return 0;
                    for (var n = e.length, r = t.length, i = 0, a = Math.min(n, r); i < a; ++i)
                        if (e[i] !== t[i]) {
                            n = e[i], r = t[i];
                            break
                        } return n < r ? -1 : +(r < n)
                }, s.isEncoding = function(e) {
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
                }, s.concat = function(e, t) {
                    if (!Array.isArray(e)) throw TypeError('"list" argument must be an Array of Buffers');
                    if (0 === e.length) return s.alloc(0);
                    if (void 0 === t)
                        for (n = 0, t = 0; n < e.length; ++n) t += e[n].length;
                    var n, r = s.allocUnsafe(t),
                        i = 0;
                    for (n = 0; n < e.length; ++n) {
                        var a = e[n];
                        if (O(a, Uint8Array)) i + a.length > r.length ? s.from(a).copy(r, i) : Uint8Array.prototype.set.call(r, a, i);
                        else if (s.isBuffer(a)) a.copy(r, i);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        i += a.length
                    }
                    return r
                }, s.byteLength = v, s.prototype._isBuffer = !0, s.prototype.swap16 = function() {
                    var e = this.length;
                    if (e % 2 != 0) throw RangeError("Buffer size must be a multiple of 16-bits");
                    for (var t = 0; t < e; t += 2) g(this, t, t + 1);
                    return this
                }, s.prototype.swap32 = function() {
                    var e = this.length;
                    if (e % 4 != 0) throw RangeError("Buffer size must be a multiple of 32-bits");
                    for (var t = 0; t < e; t += 4) g(this, t, t + 3), g(this, t + 1, t + 2);
                    return this
                }, s.prototype.swap64 = function() {
                    var e = this.length;
                    if (e % 8 != 0) throw RangeError("Buffer size must be a multiple of 64-bits");
                    for (var t = 0; t < e; t += 8) g(this, t, t + 7), g(this, t + 1, t + 6), g(this, t + 2, t + 5), g(this, t + 3, t + 4);
                    return this
                }, s.prototype.toString = function() {
                    var e = this.length;
                    return 0 === e ? "" : 0 == arguments.length ? E(this, 0, e) : y.apply(this, arguments)
                }, s.prototype.toLocaleString = s.prototype.toString, s.prototype.equals = function(e) {
                    if (!s.isBuffer(e)) throw TypeError("Argument must be a Buffer");
                    return this === e || 0 === s.compare(this, e)
                }, s.prototype.inspect = function() {
                    var e = "",
                        n = t.INSPECT_MAX_BYTES;
                    return e = this.toString("hex", 0, n).replace(/(.{2})/g, "$1 ").trim(), this.length > n && (e += " ... "), "<Buffer " + e + ">"
                }, l && (s.prototype[l] = s.prototype.inspect), s.prototype.compare = function(e, t, n, r, a) {
                    if (O(e, Uint8Array) && (e = s.from(e, e.offset, e.byteLength)), !s.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === a && (a = this.length), t < 0 || n > e.length || r < 0 || a > this.length) throw RangeError("out of range index");
                    if (r >= a && t >= n) return 0;
                    if (r >= a) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, a >>>= 0, this === e) return 0;
                    for (var o = a - r, l = n - t, u = Math.min(o, l), c = this.slice(r, a), d = e.slice(t, n), f = 0; f < u; ++f)
                        if (c[f] !== d[f]) {
                            o = c[f], l = d[f];
                            break
                        } return o < l ? -1 : +(l < o)
                }, s.prototype.includes = function(e, t, n) {
                    return -1 !== this.indexOf(e, t, n)
                }, s.prototype.indexOf = function(e, t, n) {
                    return b(this, e, t, n, !0)
                }, s.prototype.lastIndexOf = function(e, t, n) {
                    return b(this, e, t, n, !1)
                }, s.prototype.write = function(e, t, n, r) {
                    if (void 0 === t) r = "utf8", n = this.length, t = 0;
                    else if (void 0 === n && "string" == typeof t) r = t, n = this.length, t = 0;
                    else if (isFinite(t)) t >>>= 0, isFinite(n) ? (n >>>= 0, void 0 === r && (r = "utf8")) : (r = n, n = void 0);
                    else throw Error("Buffer.write(string, encoding, offset[, length]) is no longer supported");
                    var i, a, o, l, u, s, c, d, f = this.length - t;
                    if ((void 0 === n || n > f) && (n = f), e.length > 0 && (n < 0 || t < 0) || t > this.length) throw RangeError("Attempt to write outside buffer bounds");
                    r || (r = "utf8");
                    for (var h = !1;;) switch (r) {
                        case "hex":
                            return function(e, t, n, r) {
                                n = Number(n) || 0;
                                var i = e.length - n;
                                r ? (r = Number(r)) > i && (r = i) : r = i;
                                var a = t.length;
                                r > a / 2 && (r = a / 2);
                                for (var o = 0; o < r; ++o) {
                                    var l, u = parseInt(t.substr(2 * o, 2), 16);
                                    if ((l = u) != l) break;
                                    e[n + o] = u
                                }
                                return o
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return i = t, a = n, _(T(e, this.length - i), this, i, a);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return o = t, l = n, _(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, o, l);
                        case "base64":
                            return u = t, s = n, _(k(e), this, u, s);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return c = t, d = n, _(function(e, t) {
                                for (var n, r, i = [], a = 0; a < e.length && !((t -= 2) < 0); ++a) r = (n = e.charCodeAt(a)) >> 8, i.push(n % 256), i.push(r);
                                return i
                            }(e, this.length - c), this, c, d);
                        default:
                            if (h) throw TypeError("Unknown encoding: " + r);
                            r = ("" + r).toLowerCase(), h = !0
                    }
                }, s.prototype.toJSON = function() {
                    return {
                        type: "Buffer",
                        data: Array.prototype.slice.call(this._arr || this, 0)
                    }
                }, s.prototype.slice = function(e, t) {
                    var n = this.length;
                    e = ~~e, t = void 0 === t ? n : ~~t, e < 0 ? (e += n) < 0 && (e = 0) : e > n && (e = n), t < 0 ? (t += n) < 0 && (t = 0) : t > n && (t = n), t < e && (t = e);
                    var r = this.subarray(e, t);
                    return Object.setPrototypeOf(r, s.prototype), r
                }, s.prototype.readUintLE = s.prototype.readUIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || I(e, t, this.length);
                    for (var r = this[e], i = 1, a = 0; ++a < t && (i *= 256);) r += this[e + a] * i;
                    return r
                }, s.prototype.readUintBE = s.prototype.readUIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || I(e, t, this.length);
                    for (var r = this[e + --t], i = 1; t > 0 && (i *= 256);) r += this[e + --t] * i;
                    return r
                }, s.prototype.readUint8 = s.prototype.readUInt8 = function(e, t) {
                    return e >>>= 0, t || I(e, 1, this.length), this[e]
                }, s.prototype.readUint16LE = s.prototype.readUInt16LE = function(e, t) {
                    return e >>>= 0, t || I(e, 2, this.length), this[e] | this[e + 1] << 8
                }, s.prototype.readUint16BE = s.prototype.readUInt16BE = function(e, t) {
                    return e >>>= 0, t || I(e, 2, this.length), this[e] << 8 | this[e + 1]
                }, s.prototype.readUint32LE = s.prototype.readUInt32LE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), (this[e] | this[e + 1] << 8 | this[e + 2] << 16) + 0x1000000 * this[e + 3]
                }, s.prototype.readUint32BE = s.prototype.readUInt32BE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), 0x1000000 * this[e] + (this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3])
                }, s.prototype.readIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || I(e, t, this.length);
                    for (var r = this[e], i = 1, a = 0; ++a < t && (i *= 256);) r += this[e + a] * i;
                    return r >= (i *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, s.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || I(e, t, this.length);
                    for (var r = t, i = 1, a = this[e + --r]; r > 0 && (i *= 256);) a += this[e + --r] * i;
                    return a >= (i *= 128) && (a -= Math.pow(2, 8 * t)), a
                }, s.prototype.readInt8 = function(e, t) {
                    return (e >>>= 0, t || I(e, 1, this.length), 128 & this[e]) ? -((255 - this[e] + 1) * 1) : this[e]
                }, s.prototype.readInt16LE = function(e, t) {
                    e >>>= 0, t || I(e, 2, this.length);
                    var n = this[e] | this[e + 1] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, s.prototype.readInt16BE = function(e, t) {
                    e >>>= 0, t || I(e, 2, this.length);
                    var n = this[e + 1] | this[e] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, s.prototype.readInt32LE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), this[e] | this[e + 1] << 8 | this[e + 2] << 16 | this[e + 3] << 24
                }, s.prototype.readInt32BE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), this[e] << 24 | this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3]
                }, s.prototype.readFloatLE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), o.read(this, e, !0, 23, 4)
                }, s.prototype.readFloatBE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), o.read(this, e, !1, 23, 4)
                }, s.prototype.readDoubleLE = function(e, t) {
                    return e >>>= 0, t || I(e, 8, this.length), o.read(this, e, !0, 52, 8)
                }, s.prototype.readDoubleBE = function(e, t) {
                    return e >>>= 0, t || I(e, 8, this.length), o.read(this, e, !1, 52, 8)
                }, s.prototype.writeUintLE = s.prototype.writeUIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        S(this, e, t, n, i, 0)
                    }
                    var a = 1,
                        o = 0;
                    for (this[t] = 255 & e; ++o < n && (a *= 256);) this[t + o] = e / a & 255;
                    return t + n
                }, s.prototype.writeUintBE = s.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        S(this, e, t, n, i, 0)
                    }
                    var a = n - 1,
                        o = 1;
                    for (this[t + a] = 255 & e; --a >= 0 && (o *= 256);) this[t + a] = e / o & 255;
                    return t + n
                }, s.prototype.writeUint8 = s.prototype.writeUInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 1, 255, 0), this[t] = 255 & e, t + 1
                }, s.prototype.writeUint16LE = s.prototype.writeUInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 2, 65535, 0), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, s.prototype.writeUint16BE = s.prototype.writeUInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 2, 65535, 0), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, s.prototype.writeUint32LE = s.prototype.writeUInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 4, 0xffffffff, 0), this[t + 3] = e >>> 24, this[t + 2] = e >>> 16, this[t + 1] = e >>> 8, this[t] = 255 & e, t + 4
                }, s.prototype.writeUint32BE = s.prototype.writeUInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 4, 0xffffffff, 0), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, s.prototype.writeIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        S(this, e, t, n, i - 1, -i)
                    }
                    var a = 0,
                        o = 1,
                        l = 0;
                    for (this[t] = 255 & e; ++a < n && (o *= 256);) e < 0 && 0 === l && 0 !== this[t + a - 1] && (l = 1), this[t + a] = (e / o | 0) - l & 255;
                    return t + n
                }, s.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        S(this, e, t, n, i - 1, -i)
                    }
                    var a = n - 1,
                        o = 1,
                        l = 0;
                    for (this[t + a] = 255 & e; --a >= 0 && (o *= 256);) e < 0 && 0 === l && 0 !== this[t + a + 1] && (l = 1), this[t + a] = (e / o | 0) - l & 255;
                    return t + n
                }, s.prototype.writeInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 1, 127, -128), e < 0 && (e = 255 + e + 1), this[t] = 255 & e, t + 1
                }, s.prototype.writeInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 2, 32767, -32768), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, s.prototype.writeInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 2, 32767, -32768), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, s.prototype.writeInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 4, 0x7fffffff, -0x80000000), this[t] = 255 & e, this[t + 1] = e >>> 8, this[t + 2] = e >>> 16, this[t + 3] = e >>> 24, t + 4
                }, s.prototype.writeInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || S(this, e, t, 4, 0x7fffffff, -0x80000000), e < 0 && (e = 0xffffffff + e + 1), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, s.prototype.writeFloatLE = function(e, t, n) {
                    return x(this, e, t, !0, n)
                }, s.prototype.writeFloatBE = function(e, t, n) {
                    return x(this, e, t, !1, n)
                }, s.prototype.writeDoubleLE = function(e, t, n) {
                    return A(this, e, t, !0, n)
                }, s.prototype.writeDoubleBE = function(e, t, n) {
                    return A(this, e, t, !1, n)
                }, s.prototype.copy = function(e, t, n, r) {
                    if (!s.isBuffer(e)) throw TypeError("argument should be a Buffer");
                    if (n || (n = 0), r || 0 === r || (r = this.length), t >= e.length && (t = e.length), t || (t = 0), r > 0 && r < n && (r = n), r === n || 0 === e.length || 0 === this.length) return 0;
                    if (t < 0) throw RangeError("targetStart out of bounds");
                    if (n < 0 || n >= this.length) throw RangeError("Index out of range");
                    if (r < 0) throw RangeError("sourceEnd out of bounds");
                    r > this.length && (r = this.length), e.length - t < r - n && (r = e.length - t + n);
                    var i = r - n;
                    return this === e && "function" == typeof Uint8Array.prototype.copyWithin ? this.copyWithin(t, n, r) : Uint8Array.prototype.set.call(e, this.subarray(n, r), t), i
                }, s.prototype.fill = function(e, t, n, r) {
                    if ("string" == typeof e) {
                        if ("string" == typeof t ? (r = t, t = 0, n = this.length) : "string" == typeof n && (r = n, n = this.length), void 0 !== r && "string" != typeof r) throw TypeError("encoding must be a string");
                        if ("string" == typeof r && !s.isEncoding(r)) throw TypeError("Unknown encoding: " + r);
                        if (1 === e.length) {
                            var i, a = e.charCodeAt(0);
                            ("utf8" === r && a < 128 || "latin1" === r) && (e = a)
                        }
                    } else "number" == typeof e ? e &= 255 : "boolean" == typeof e && (e = Number(e));
                    if (t < 0 || this.length < t || this.length < n) throw RangeError("Out of range index");
                    if (n <= t) return this;
                    if (t >>>= 0, n = void 0 === n ? this.length : n >>> 0, e || (e = 0), "number" == typeof e)
                        for (i = t; i < n; ++i) this[i] = e;
                    else {
                        var o = s.isBuffer(e) ? e : s.from(e, r),
                            l = o.length;
                        if (0 === l) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (i = 0; i < n - t; ++i) this[i + t] = o[i % l]
                    }
                    return this
                };
                var C = /[^+/0-9A-Za-z-_]/g;

                function T(e, t) {
                    t = t || 1 / 0;
                    for (var n, r = e.length, i = null, a = [], o = 0; o < r; ++o) {
                        if ((n = e.charCodeAt(o)) > 55295 && n < 57344) {
                            if (!i) {
                                if (n > 56319 || o + 1 === r) {
                                    (t -= 3) > -1 && a.push(239, 191, 189);
                                    continue
                                }
                                i = n;
                                continue
                            }
                            if (n < 56320) {
                                (t -= 3) > -1 && a.push(239, 191, 189), i = n;
                                continue
                            }
                            n = (i - 55296 << 10 | n - 56320) + 65536
                        } else i && (t -= 3) > -1 && a.push(239, 191, 189);
                        if (i = null, n < 128) {
                            if ((t -= 1) < 0) break;
                            a.push(n)
                        } else if (n < 2048) {
                            if ((t -= 2) < 0) break;
                            a.push(n >> 6 | 192, 63 & n | 128)
                        } else if (n < 65536) {
                            if ((t -= 3) < 0) break;
                            a.push(n >> 12 | 224, n >> 6 & 63 | 128, 63 & n | 128)
                        } else if (n < 1114112) {
                            if ((t -= 4) < 0) break;
                            a.push(n >> 18 | 240, n >> 12 & 63 | 128, n >> 6 & 63 | 128, 63 & n | 128)
                        } else throw Error("Invalid code point")
                    }
                    return a
                }

                function k(e) {
                    return a.toByteArray(function(e) {
                        if ((e = (e = e.split("=")[0]).trim().replace(C, "")).length < 2) return "";
                        for (; e.length % 4 != 0;) e += "=";
                        return e
                    }(e))
                }

                function _(e, t, n, r) {
                    for (var i = 0; i < r && !(i + n >= t.length) && !(i >= e.length); ++i) t[i + n] = e[i];
                    return i
                }

                function O(e, t) {
                    return r._(e, t) || null != e && null != e.constructor && null != e.constructor.name && e.constructor.name === t.name
                }
                var R = function() {
                    for (var e = "0123456789abcdef", t = Array(256), n = 0; n < 16; ++n)
                        for (var r = 16 * n, i = 0; i < 16; ++i) t[r + i] = e[n] + e[i];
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
            619: function(e, t) {
                /*! ieee754. BSD-3-Clause License. Feross Aboukhadijeh <https://feross.org/opensource> */
                t.read = function(e, t, n, r, i) {
                    var a, o, l = 8 * i - r - 1,
                        u = (1 << l) - 1,
                        s = u >> 1,
                        c = -7,
                        d = n ? i - 1 : 0,
                        f = n ? -1 : 1,
                        h = e[t + d];
                    for (d += f, a = h & (1 << -c) - 1, h >>= -c, c += l; c > 0; a = 256 * a + e[t + d], d += f, c -= 8);
                    for (o = a & (1 << -c) - 1, a >>= -c, c += r; c > 0; o = 256 * o + e[t + d], d += f, c -= 8);
                    if (0 === a) a = 1 - s;
                    else {
                        if (a === u) return o ? NaN : 1 / 0 * (h ? -1 : 1);
                        o += Math.pow(2, r), a -= s
                    }
                    return (h ? -1 : 1) * o * Math.pow(2, a - r)
                }, t.write = function(e, t, n, r, i, a) {
                    var o, l, u, s = 8 * a - i - 1,
                        c = (1 << s) - 1,
                        d = c >> 1,
                        f = 5960464477539062e-23 * (23 === i),
                        h = r ? 0 : a - 1,
                        p = r ? 1 : -1,
                        m = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (l = +!!isNaN(t), o = c) : (o = Math.floor(Math.log(t) / Math.LN2), t * (u = Math.pow(2, -o)) < 1 && (o--, u *= 2), o + d >= 1 ? t += f / u : t += f * Math.pow(2, 1 - d), t * u >= 2 && (o++, u /= 2), o + d >= c ? (l = 0, o = c) : o + d >= 1 ? (l = (t * u - 1) * Math.pow(2, i), o += d) : (l = t * Math.pow(2, d - 1) * Math.pow(2, i), o = 0)); i >= 8; e[n + h] = 255 & l, h += p, l /= 256, i -= 8);
                    for (o = o << i | l, s += i; s > 0; e[n + h] = 255 & o, h += p, o /= 256, s -= 8);
                    e[n + h - p] |= 128 * m
                }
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
                                for (var t = e, n = a(t); n;) n = a(t = n.ownerDocument);
                                return t
                            }(window.document),
                            t = [],
                            n = null,
                            i = null;
                        l.prototype.THROTTLE_TIMEOUT = 100, l.prototype.POLL_INTERVAL = null, l.prototype.USE_MUTATION_OBSERVER = !0, l._setupCrossOriginUpdater = function() {
                            return n || (n = function(e, n) {
                                i = e && n ? h(e, n) : d(), t.forEach(function(e) {
                                    e._checkForIntersections()
                                })
                            }), n
                        }, l._resetCrossOriginUpdater = function() {
                            n = null, i = null
                        }, l.prototype.observe = function(e) {
                            if (!this._observationTargets.some(function(t) {
                                    return t.element == e
                                })) {
                                if (!(e && 1 == e.nodeType)) throw Error("target must be an Element");
                                this._registerInstance(), this._observationTargets.push({
                                    element: e,
                                    entry: null
                                }), this._monitorIntersections(e.ownerDocument), this._checkForIntersections()
                            }
                        }, l.prototype.unobserve = function(e) {
                            this._observationTargets = this._observationTargets.filter(function(t) {
                                return t.element != e
                            }), this._unmonitorIntersections(e.ownerDocument), 0 == this._observationTargets.length && this._unregisterInstance()
                        }, l.prototype.disconnect = function() {
                            this._observationTargets = [], this._unmonitorAllIntersections(), this._unregisterInstance()
                        }, l.prototype.takeRecords = function() {
                            var e = this._queuedEntries.slice();
                            return this._queuedEntries = [], e
                        }, l.prototype._initThresholds = function(e) {
                            var t = e || [0];
                            return Array.isArray(t) || (t = [t]), t.sort().filter(function(e, t, n) {
                                if ("number" != typeof e || isNaN(e) || e < 0 || e > 1) throw Error("threshold must be a number between 0 and 1 inclusively");
                                return e !== n[t - 1]
                            })
                        }, l.prototype._parseRootMargin = function(e) {
                            var t = (e || "0px").split(/\s+/).map(function(e) {
                                var t = /^(-?\d*\.?\d+)(px|%)$/.exec(e);
                                if (!t) throw Error("rootMargin must be specified in pixels or percent");
                                return {
                                    value: parseFloat(t[1]),
                                    unit: t[2]
                                }
                            });
                            return t[1] = t[1] || t[0], t[2] = t[2] || t[0], t[3] = t[3] || t[1], t
                        }, l.prototype._monitorIntersections = function(t) {
                            var n = t.defaultView;
                            if (n && -1 == this._monitoringDocuments.indexOf(t)) {
                                var r = this._checkForIntersections,
                                    i = null,
                                    o = null;
                                if (this.POLL_INTERVAL ? i = n.setInterval(r, this.POLL_INTERVAL) : (u(n, "resize", r, !0), u(t, "scroll", r, !0), this.USE_MUTATION_OBSERVER && "MutationObserver" in n && (o = new n.MutationObserver(r)).observe(t, {
                                        attributes: !0,
                                        childList: !0,
                                        characterData: !0,
                                        subtree: !0
                                    })), this._monitoringDocuments.push(t), this._monitoringUnsubscribes.push(function() {
                                        var e = t.defaultView;
                                        e && (i && e.clearInterval(i), s(e, "resize", r, !0)), s(t, "scroll", r, !0), o && o.disconnect()
                                    }), t != (this.root && (this.root.ownerDocument || this.root) || e)) {
                                    var l = a(t);
                                    l && this._monitorIntersections(l.ownerDocument)
                                }
                            }
                        }, l.prototype._unmonitorIntersections = function(t) {
                            var n = this._monitoringDocuments.indexOf(t);
                            if (-1 != n) {
                                var r = this.root && (this.root.ownerDocument || this.root) || e;
                                if (!this._observationTargets.some(function(e) {
                                        var n = e.element.ownerDocument;
                                        if (n == t) return !0;
                                        for (; n && n != r;) {
                                            var i = a(n);
                                            if ((n = i && i.ownerDocument) == t) return !0
                                        }
                                        return !1
                                    })) {
                                    var i = this._monitoringUnsubscribes[n];
                                    if (this._monitoringDocuments.splice(n, 1), this._monitoringUnsubscribes.splice(n, 1), i(), t != r) {
                                        var o = a(t);
                                        o && this._unmonitorIntersections(o.ownerDocument)
                                    }
                                }
                            }
                        }, l.prototype._unmonitorAllIntersections = function() {
                            var e = this._monitoringUnsubscribes.slice(0);
                            this._monitoringDocuments.length = 0, this._monitoringUnsubscribes.length = 0;
                            for (var t = 0; t < e.length; t++) e[t]()
                        }, l.prototype._checkForIntersections = function() {
                            if (this.root || !n || i) {
                                var e = this._rootIsInDom(),
                                    t = e ? this._getRootRect() : d();
                                this._observationTargets.forEach(function(r) {
                                    var i = r.element,
                                        a = c(i),
                                        l = this._rootContainsTarget(i),
                                        u = r.entry,
                                        s = e && l && this._computeTargetAndRootIntersection(i, a, t),
                                        f = null;
                                    this._rootContainsTarget(i) ? (!n || this.root) && (f = t) : f = d();
                                    var h = r.entry = new o({
                                        time: window.performance && performance.now && performance.now(),
                                        target: i,
                                        boundingClientRect: a,
                                        rootBounds: f,
                                        intersectionRect: s
                                    });
                                    u ? e && l ? this._hasCrossedThreshold(u, h) && this._queuedEntries.push(h) : u && u.isIntersecting && this._queuedEntries.push(h) : this._queuedEntries.push(h)
                                }, this), this._queuedEntries.length && this._callback(this.takeRecords(), this)
                            }
                        }, l.prototype._computeTargetAndRootIntersection = function(t, r, a) {
                            if ("none" != window.getComputedStyle(t).display) {
                                for (var o = r, l = m(t), u = !1; !u && l;) {
                                    var s = null,
                                        d = 1 == l.nodeType ? window.getComputedStyle(l) : {};
                                    if ("none" == d.display) return null;
                                    if (l == this.root || 9 == l.nodeType)
                                        if (u = !0, l == this.root || l == e) n && !this.root ? i && (0 != i.width || 0 != i.height) ? s = i : (l = null, s = null, o = null) : s = a;
                                        else {
                                            var f = m(l),
                                                p = f && c(f),
                                                v = f && this._computeTargetAndRootIntersection(f, p, a);
                                            p && v ? (l = f, s = h(p, v)) : (l = null, o = null)
                                        }
                                    else {
                                        var y = l.ownerDocument;
                                        l != y.body && l != y.documentElement && "visible" != d.overflow && (s = c(l))
                                    }
                                    if (s && (o = function(e, t) {
                                            var n = Math.max(e.top, t.top),
                                                r = Math.min(e.bottom, t.bottom),
                                                i = Math.max(e.left, t.left),
                                                a = Math.min(e.right, t.right),
                                                o = a - i,
                                                l = r - n;
                                            return o >= 0 && l >= 0 && {
                                                top: n,
                                                bottom: r,
                                                left: i,
                                                right: a,
                                                width: o,
                                                height: l
                                            } || null
                                        }(s, o)), !o) break;
                                    l = l && m(l)
                                }
                                return o
                            }
                        }, l.prototype._getRootRect = function() {
                            var t;
                            if (this.root && !v(this.root)) t = c(this.root);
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
                        }, l.prototype._expandRectByRootMargin = function(e) {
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
                        }, l.prototype._hasCrossedThreshold = function(e, t) {
                            var n = e && e.isIntersecting ? e.intersectionRatio || 0 : -1,
                                r = t.isIntersecting ? t.intersectionRatio || 0 : -1;
                            if (n !== r)
                                for (var i = 0; i < this.thresholds.length; i++) {
                                    var a = this.thresholds[i];
                                    if (a == n || a == r || a < n != a < r) return !0
                                }
                        }, l.prototype._rootIsInDom = function() {
                            return !this.root || p(e, this.root)
                        }, l.prototype._rootContainsTarget = function(t) {
                            var n = this.root && (this.root.ownerDocument || this.root) || e;
                            return p(n, t) && (!this.root || n == t.ownerDocument)
                        }, l.prototype._registerInstance = function() {
                            0 > t.indexOf(this) && t.push(this)
                        }, l.prototype._unregisterInstance = function() {
                            var e = t.indexOf(this); - 1 != e && t.splice(e, 1)
                        }, window.IntersectionObserver = l, window.IntersectionObserverEntry = o
                    }

                    function a(e) {
                        try {
                            return e.defaultView && e.defaultView.frameElement || null
                        } catch (e) {
                            return null
                        }
                    }

                    function o(e) {
                        this.time = e.time, this.target = e.target, this.rootBounds = f(e.rootBounds), this.boundingClientRect = f(e.boundingClientRect), this.intersectionRect = f(e.intersectionRect || d()), this.isIntersecting = !!e.intersectionRect;
                        var t = this.boundingClientRect,
                            n = t.width * t.height,
                            r = this.intersectionRect,
                            i = r.width * r.height;
                        n ? this.intersectionRatio = Number((i / n).toFixed(4)) : this.intersectionRatio = +!!this.isIntersecting
                    }

                    function l(e, t) {
                        var n, r, i, a = t || {};
                        if ("function" != typeof e) throw Error("callback must be a function");
                        if (a.root && 1 != a.root.nodeType && 9 != a.root.nodeType) throw Error("root must be a Document or Element");
                        this._checkForIntersections = (n = this._checkForIntersections.bind(this), r = this.THROTTLE_TIMEOUT, i = null, function() {
                            i || (i = setTimeout(function() {
                                n(), i = null
                            }, r))
                        }), this._callback = e, this._observationTargets = [], this._queuedEntries = [], this._rootMarginValues = this._parseRootMargin(a.rootMargin), this.thresholds = this._initThresholds(a.threshold), this.root = a.root || null, this.rootMargin = this._rootMarginValues.map(function(e) {
                            return e.value + e.unit
                        }).join(" "), this._monitoringDocuments = [], this._monitoringUnsubscribes = []
                    }

                    function u(e, t, n, r) {
                        "function" == typeof e.addEventListener ? e.addEventListener(t, n, r || !1) : "function" == typeof e.attachEvent && e.attachEvent("on" + t, n)
                    }

                    function s(e, t, n, r) {
                        "function" == typeof e.removeEventListener ? e.removeEventListener(t, n, r || !1) : "function" == typeof e.detachEvent && e.detachEvent("on" + t, n)
                    }

                    function c(e) {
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

                    function h(e, t) {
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

                    function p(e, t) {
                        for (var n = t; n;) {
                            if (n == e) return !0;
                            n = m(n)
                        }
                        return !1
                    }

                    function m(t) {
                        var n = t.parentNode;
                        return 9 == t.nodeType && t != e ? a(t) : (n && n.assignedSlot && (n = n.assignedSlot.parentNode), n && 11 == n.nodeType && n.host) ? n.host : n
                    }

                    function v(e) {
                        return e && 9 === e.nodeType
                    }
                }()
            },
            977: function(e, t, n) {
                var r = n(844),
                    i = 0 / 0,
                    a = /^\s+|\s+$/g,
                    o = /^[-+]0x[0-9a-f]+$/i,
                    l = /^0b[01]+$/i,
                    u = /^0o[0-7]+$/i,
                    s = parseInt,
                    c = (void 0 === n.g ? "undefined" : r._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                    d = ("u" < typeof self ? "undefined" : r._(self)) == "object" && self && self.Object === Object && self,
                    f = c || d || Function("return this")(),
                    h = Object.prototype.toString,
                    p = Math.max,
                    m = Math.min,
                    v = function() {
                        return f.Date.now()
                    };

                function y(e) {
                    var t = void 0 === e ? "undefined" : r._(e);
                    return !!e && ("object" == t || "function" == t)
                }

                function g(e) {
                    if ("number" == typeof e) return e;
                    if ((void 0 === (t = e) ? "undefined" : r._(t)) == "symbol" || t && (void 0 === t ? "undefined" : r._(t)) == "object" && "[object Symbol]" == h.call(t)) return i;
                    if (y(e)) {
                        var t, n = "function" == typeof e.valueOf ? e.valueOf() : e;
                        e = y(n) ? n + "" : n
                    }
                    if ("string" != typeof e) return 0 === e ? e : +e;
                    e = e.replace(a, "");
                    var c = l.test(e);
                    return c || u.test(e) ? s(e.slice(2), c ? 2 : 8) : o.test(e) ? i : +e
                }
                e.exports = function(e, t, n) {
                    var r, i, a, o, l, u, s = 0,
                        c = !1,
                        d = !1,
                        f = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function h(t) {
                        var n = r,
                            a = i;
                        return r = i = void 0, s = t, o = e.apply(a, n)
                    }

                    function b(e) {
                        var n = e - u,
                            r = e - s;
                        return void 0 === u || n >= t || n < 0 || d && r >= a
                    }

                    function w() {
                        var e, n, r, i = v();
                        if (b(i)) return E(i);
                        l = setTimeout(w, (e = i - u, n = i - s, r = t - e, d ? m(r, a - n) : r))
                    }

                    function E(e) {
                        return (l = void 0, f && r) ? h(e) : (r = i = void 0, o)
                    }

                    function I() {
                        var e, n = v(),
                            a = b(n);
                        if (r = arguments, i = this, u = n, a) {
                            if (void 0 === l) return s = e = u, l = setTimeout(w, t), c ? h(e) : o;
                            if (d) return l = setTimeout(w, t), h(u)
                        }
                        return void 0 === l && (l = setTimeout(w, t)), o
                    }
                    return t = g(t) || 0, y(n) && (c = !!n.leading, a = (d = "maxWait" in n) ? p(g(n.maxWait) || 0, t) : a, f = "trailing" in n ? !!n.trailing : f), I.cancel = function() {
                        void 0 !== l && clearTimeout(l), s = 0, r = u = i = l = void 0
                    }, I.flush = function() {
                        return void 0 === l ? o : E(v())
                    }, I
                }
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

                function l() {
                    throw Error("setTimeout has not been defined")
                }

                function u() {
                    throw Error("clearTimeout has not been defined")
                }
                try {
                    n = "function" == typeof setTimeout ? setTimeout : l
                } catch (e) {
                    n = l
                }
                try {
                    r = "function" == typeof clearTimeout ? clearTimeout : u
                } catch (e) {
                    r = u
                }

                function s(e) {
                    if (n === setTimeout) return setTimeout(e, 0);
                    if ((n === l || !n) && setTimeout) return n = setTimeout, setTimeout(e, 0);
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
                    d = !1,
                    f = -1;

                function h() {
                    d && i && (d = !1, i.length ? c = i.concat(c) : f = -1, c.length && p())
                }

                function p() {
                    if (!d) {
                        var e = s(h);
                        d = !0;
                        for (var t = c.length; t;) {
                            for (i = c, c = []; ++f < t;) i && i[f].run();
                            f = -1, t = c.length
                        }
                        i = null, d = !1,
                            function(e) {
                                if (r === clearTimeout) return clearTimeout(e);
                                if ((r === u || !r) && clearTimeout) return r = clearTimeout, clearTimeout(e);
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

                function y() {}
                o.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    c.push(new m(e, t)), 1 !== c.length || d || s(p)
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
                var g = a.exports.browser,
                    b = a.exports.binding,
                    w = {},
                    E = "browser",
                    I = "browser",
                    S = "browser",
                    P = [],
                    x = {
                        nextTick: a.exports.nextTick,
                        title: a.exports.title,
                        browser: g,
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
                        emitWarning: y,
                        prependListener: a.exports.prependListener,
                        prependOnceListener: a.exports.prependOnceListener,
                        listeners: a.exports.listeners,
                        binding: b,
                        cwd: a.exports.cwd,
                        chdir: a.exports.chdir,
                        umask: a.exports.umask,
                        exit: y,
                        pid: 1,
                        features: w,
                        kill: y,
                        dlopen: y,
                        uptime: y,
                        memoryUsage: y,
                        uvCounters: y,
                        platform: E,
                        arch: I,
                        execPath: S,
                        execArgv: P
                    };
                t.addListener = a.exports.addListener, t.arch = I, t.argv = a.exports.argv, t.binding = b, t.browser = g, t.chdir = a.exports.chdir, t.cwd = a.exports.cwd, t.default = x, t.dlopen = y, t.emit = a.exports.emit, t.emitWarning = y, t.env = a.exports.env, t.execArgv = P, t.execPath = S, t.exit = y, t.features = w, t.kill = y, t.listeners = a.exports.listeners, t.memoryUsage = y, t.nextTick = a.exports.nextTick, t.off = a.exports.off, t.on = a.exports.on, t.once = a.exports.once, t.pid = 1, t.platform = E, t.prependListener = a.exports.prependListener, t.prependOnceListener = a.exports.prependOnceListener, t.removeAllListeners = a.exports.removeAllListeners, t.removeListener = a.exports.removeListener, t.title = a.exports.title, t.umask = a.exports.umask, t.uptime = y, t.uvCounters = y, t.version = a.exports.version, t.versions = a.exports.versions, e.exports = x
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    i = n(844),
                    a = void 0 !== r,
                    o = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    l = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function u(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : i._(t)) === "object" && (n = t, t = void 0), a && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var u = JSON.parse(e, t);
                    if (null === u || (void 0 === u ? "undefined" : i._(u)) !== "object") return u;
                    var c = n && n.protoAction || "error",
                        d = n && n.constructorAction || "error";
                    if ("ignore" === c && "ignore" === d) return u;
                    if ("ignore" !== c && "ignore" !== d) {
                        if (!1 === o.test(e) && !1 === l.test(e)) return u
                    } else if ("ignore" !== c && "ignore" === d) {
                        if (!1 === o.test(e)) return u
                    } else if (!1 === l.test(e)) return u;
                    return s(u, {
                        protoAction: c,
                        constructorAction: d,
                        safe: n && n.safe
                    })
                }

                function s(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, a = t.constructorAction, o = void 0 === a ? "error" : a, l = t.safe, u = [e]; u.length;) {
                        var s = u;
                        u = [];
                        var c = !0,
                            d = !1,
                            f = void 0;
                        try {
                            for (var h, p = s[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                                var m = h.value;
                                if ("ignore" !== r && Object.prototype.hasOwnProperty.call(m, "__proto__")) {
                                    if (!0 === l) return null;
                                    if ("error" === r) throw SyntaxError("Object contains forbidden prototype property");
                                    delete m.__proto__
                                }
                                if ("ignore" !== o && Object.prototype.hasOwnProperty.call(m, "constructor") && null !== m.constructor && "object" === i._(m.constructor) && Object.prototype.hasOwnProperty.call(m.constructor, "prototype")) {
                                    if (!0 === l) return null;
                                    if ("error" === o) throw SyntaxError("Object contains forbidden prototype property");
                                    delete m.constructor
                                }
                                for (var v in m) {
                                    var y = m[v];
                                    y && (void 0 === y ? "undefined" : i._(y)) === "object" && u.push(y)
                                }
                            }
                        } catch (e) {
                            d = !0, f = e
                        } finally {
                            try {
                                c || null == p.return || p.return()
                            } finally {
                                if (d) throw f
                            }
                        }
                    }
                    return e
                }

                function c(e, t, n) {
                    var r = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return u(e, t, n)
                    } finally {
                        Error.stackTraceLimit = r
                    }
                }
                e.exports = c, e.exports.default = c, e.exports.parse = c, e.exports.safeParse = function(e, t) {
                    var n = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return u(e, t, {
                            safe: !0
                        })
                    } catch (e) {
                        return
                    } finally {
                        Error.stackTraceLimit = n
                    }
                }, e.exports.scan = s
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
            var e, t, r, i, a, o, l, u, s, c, d, f, h, p, m, v, y, g, b, w, E, I, S, P, x, A, C, T, k, _, O, R, N, L, B, U, D, M, j, F, H, G, z, V, W, q, K, Z, Y, J, X, $, Q, ee, et, en, er, ei, ea, eo, el, eu, es, ec, ed, ef, eh, ep, em, ev, ey, eg, eb, ew, eE, eI, eS, eP, ex, eA, eC, eT, ek, e_, eO, eR, eN = window.jQuery,
                eL = n.n(eN),
                eB = window.Roblox;

            function eU(e, t, n, r, i, a, o) {
                try {
                    var l = e[a](o),
                        u = l.value
                } catch (e) {
                    n(e);
                    return
                }
                l.done ? t(u) : Promise.resolve(u).then(r, i)
            }

            function eD(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var a = e.apply(t, n);

                        function o(e) {
                            eU(a, r, i, o, l, "next", e)
                        }

                        function l(e) {
                            eU(a, r, i, o, l, "throw", e)
                        }
                        o(void 0)
                    })
                }
            }

            function eM(e, t) {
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
                    l = Object.defineProperty;
                return l(o, "next", {
                    value: u(0)
                }), l(o, "throw", {
                    value: u(1)
                }), l(o, "return", {
                    value: u(2)
                }), "function" == typeof Symbol && l(o, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), o;

                function u(l) {
                    return function(u) {
                        var s = [l, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; o && (o = 0, s[0] && (a = 0)), a;) try {
                            if (n = 1, r && (i = 2 & s[0] ? r.return : s[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, s[1])).done) return i;
                            switch (r = 0, i && (s = [2 & s[0], i.value]), s[0]) {
                                case 0:
                                case 1:
                                    i = s;
                                    break;
                                case 4:
                                    return a.label++, {
                                        value: s[1],
                                        done: !1
                                    };
                                case 5:
                                    a.label++, r = s[1], s = [0];
                                    continue;
                                case 7:
                                    s = a.ops.pop(), a.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = a.trys).length > 0 && i[i.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                        a = 0;
                                        continue
                                    }
                                    if (3 === s[0] && (!i || s[1] > i[0] && s[1] < i[3])) {
                                        a.label = s[1];
                                        break
                                    }
                                    if (6 === s[0] && a.label < i[1]) {
                                        a.label = i[1], i = s;
                                        break
                                    }
                                    if (i && a.label < i[2]) {
                                        a.label = i[2], a.ops.push(s);
                                        break
                                    }
                                    i[2] && a.ops.pop(), a.trys.pop();
                                    continue
                            }
                            s = t.call(e, a)
                        } catch (e) {
                            s = [6, e], r = 0
                        } finally {
                            n = i = 0
                        }
                        if (5 & s[0]) throw s[1];
                        return {
                            value: s[0] ? s[1] : void 0,
                            done: !0
                        }
                    }
                }
            }
            var ej = window.React,
                eF = n.n(ej),
                eH = window.TanstackQuery;

            function eG(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function ez(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        eG(e, t, n[t])
                    })
                }
                return e
            }
            var eV = window.Roblox["core-scripts"].environmentUrls,
                eW = n.n(eV),
                eq = window.Roblox["core-lib"].http.index,
                eK = window.Roblox["core-lib"].url.index,
                eZ = function() {
                    return eK.Url.parse(eW().metricsApi).getOrThrow().withPath("/v1/games/report-event")
                },
                eY = function(e, t, n) {
                    try {
                        eq.postUntyped(e().withSearchParams(ez({
                            name: t
                        }, n)), "", {
                            credentials: "include",
                            keepalive: !0,
                            signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                        })
                    } catch (e) {}
                },
                eJ = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    t.forEach(function(e) {
                        eY(eZ, e)
                    })
                },
                eX = window.Roblox["core-scripts"].http.http,
                e$ = window.Roblox["core-scripts"].dataStore,
                eQ = n.n(e$),
                e0 = window.Roblox["core-scripts"].guac,
                e1 = eQ().gamesDataStore,
                e2 = function() {
                    return eD(function() {
                        return eM(this, function(e) {
                            return [2, (0, e0.callBehaviour)("play-button-ui")]
                        })
                    })()
                },
                e3 = function() {
                    var e = {
                        url: "".concat(eW().apiGatewayUrl, "/user-settings-api/v1/user-settings/settings-and-options"),
                        withCredentials: !0
                    };
                    return eX.get(e).then(function(e) {
                        return e.data
                    })
                },
                e5 = function(e) {
                    var t = {
                        url: "".concat(eW().apiGatewayUrl, "/experience-guidelines-api/experience-guidelines/get-age-recommendation"),
                        withCredentials: !0
                    };
                    return eX.post(t, {
                        universeId: e
                    }).then(function(e) {
                        return e.data
                    })
                },
                e4 = function(e, t) {
                    var n = {
                        url: "".concat(eW().apiGatewayUrl, "/fiat-paid-access-service/v1/purchase"),
                        withCredentials: !0,
                        retryable: !0
                    };
                    return eX.post(n, {
                        rootPlaceId: e,
                        expectedBasePriceId: t
                    }).then(function(e) {
                        var t, n;
                        return null != (n = JSON.parse(null != (t = e.data.checkoutUrl) ? t : "").checkoutUrl) ? n : ""
                    })
                };

            function e6(e, t) {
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
            var e8 = {
                    UnplayableOtherReason: "UnplayableOtherReason",
                    Playable: "Playable",
                    GuestProhibited: "GuestProhibited",
                    GameUnapproved: "GameUnapproved",
                    IncorrectConfiguration: "IncorrectConfiguration",
                    UniverseRootPlaceIsPrivate: "UniverseRootPlaceIsPrivate",
                    InsufficientPermissionFriendsOnly: "InsufficientPermissionFriendsOnly",
                    InsufficientPermissionGroupOnly: "InsufficientPermissionGroupOnly",
                    InsufficientPermissionEditorsOnly: "InsufficientPermissionEditorsOnly",
                    InsufficientPermissionPlayTestersOnly: "InsufficientPermissionPlayTestersOnly",
                    DeviceRestricted: "DeviceRestricted",
                    UnderReview: "UnderReview",
                    PurchaseRequired: "PurchaseRequired",
                    AccountRestricted: "AccountRestricted",
                    TemporarilyUnavailable: "TemporarilyUnavailable",
                    ComplianceBlocked: "ComplianceBlocked",
                    ContextualPlayabilityRegionalAvailability: "ContextualPlayabilityRegionalAvailability",
                    ContextualPlayabilityRegionalCompliance: "ContextualPlayabilityRegionalCompliance",
                    ContextualPlayabilityAgeRecommendationParentalControls: "ContextualPlayabilityAgeRecommendationParentalControls",
                    ContextualPlayabilityAgeGated: "ContextualPlayabilityAgeGated",
                    PlaceHasNoPublishedVersion: "PlaceHasNoPublishedVersion",
                    ContextualPlayabilityUnverifiedSeventeenPlusUser: "ContextualPlayabilityUnverifiedSeventeenPlusUser",
                    FiatPurchaseRequired: "FiatPurchaseRequired",
                    ContextualPlayabilityUnrated: "ContextualPlayabilityUnrated",
                    ContextualPlayabilityGeneral: "ContextualPlayabilityGeneral",
                    ContextualPlayabilityAgeGatedByDescriptor: "ContextualPlayabilityAgeGatedByDescriptor",
                    ContextualPlayabilityExperienceBlockedParentalControls: "ContextualPlayabilityExperienceBlockedParentalControls",
                    ContextualPlayabilityRequireParentApproval: "ContextualPlayabilityRequireParentApproval",
                    ContextualPlayabilityCoreGated: "ContextualPlayabilityCoreGated",
                    ContextualPlayabilityAgeCheckRequired: "ContextualPlayabilityAgeCheckRequired",
                    ContextualPlayabilityPlaytestDisabled: "ContextualPlayabilityPlaytestDisabled",
                    ContextualPlayabilityTrustedFriendRequired: "ContextualPlayabilityTrustedFriendRequired",
                    FiatPurchaseDeviceRestricted: "FiatPurchaseDeviceRestricted"
                },
                e7 = (eG(ef = {}, e8.UnplayableOtherReason, "UnplayableError.UnplayableOther"), eG(ef, e8.TemporarilyUnavailable, "UnplayableError.TemporarilyUnavailable"), eG(ef, e8.GameUnapproved, "UnplayableError.GameUnapproved"), eG(ef, e8.IncorrectConfiguration, "UnplayableError.IncorrectConfiguration"), eG(ef, e8.UniverseRootPlaceIsPrivate, "UnplayableError.CreatorHasntMadeAvailable"), eG(ef, e8.InsufficientPermissionFriendsOnly, "UnplayableError.CreatorHasntMadeAvailable"), eG(ef, e8.InsufficientPermissionGroupOnly, "UnplayableError.CreatorHasntMadeAvailable"), eG(ef, e8.InsufficientPermissionEditorsOnly, "UnplayableError.UnplayableOther"), eG(ef, e8.InsufficientPermissionPlayTestersOnly, "UnplayableError.UnplayableOther"), eG(ef, e8.DeviceRestricted, "UnplayableError.DeviceRestrictedDefault"), eG(ef, e8.FiatPurchaseDeviceRestricted, "UnplayableError.FiatPurchaseDeviceRestricted"), eG(ef, e8.UnderReview, "UnplayableError.Moderated"), eG(ef, e8.AccountRestricted, "UnplayableError.AccountRestricted"), eG(ef, e8.ComplianceBlocked, "UnplayableError.ComplianceBlocked"), eG(ef, e8.ContextualPlayabilityRegionalAvailability, "UnplayableError.ContextualPlayabilityRegionalAvailability"), eG(ef, e8.ContextualPlayabilityRegionalCompliance, "UnplayableError.ContextualPlayabilityRegionalCompliance"), eG(ef, e8.ContextualPlayabilityAgeRecommendationParentalControls, "UnplayableError.ContextualPlayabilityAgeRecommendationParentalControls"), eG(ef, e8.ContextualPlayabilityAgeGated, "UnplayableError.ContextualPlayabilityAgeGated"), eG(ef, e8.PlaceHasNoPublishedVersion, "UnplayableError.CreatorHasntMadeAvailable"), eG(ef, e8.ContextualPlayabilityUnrated, "UnplayableError.ContextualPlayabilityUnrated"), eG(ef, e8.ContextualPlayabilityGeneral, "UnplayableError.UnplayableOther"), eG(ef, e8.ContextualPlayabilityAgeGatedByDescriptor, "UnplayableError.ContextualPlayabilityAgeGatedByDescriptor"), eG(ef, e8.ContextualPlayabilityExperienceBlockedParentalControls, "UnplayableError.ContextualPlayabilityExperienceBlockedParentalControls"), eG(ef, e8.ContextualPlayabilityRequireParentApproval, "UnplayableError.ContextualPlayabilityRequireParentApproval"), ef),
                e9 = "PlayButtonMessage.AgreeToNotice",
                te = {
                    Unlock: "PlayButtonText.Unlock",
                    Unplayable: "PlayButtonText.Unavailable",
                    Buy: "PlayButtonText.Buy",
                    PlayDemo: "PlayButtonText.PlayDemo",
                    PlayOnWeb: "PlayButtonText.PlayOnWeb",
                    PlayOnWebBetaNotice: "PlayButtonText.PlayOnWebBetaNotice",
                    Playtest: "PlayButtonText.Playtest"
                },
                tt = function(e, t) {
                    return {
                        eventName: "playGameClicked",
                        ctx: "click",
                        properties: e6(ez({}, t), {
                            placeId: e
                        }),
                        gamePlayIntentEventCtx: "PlayButton"
                    }
                },
                tn = {
                    ActionNeeded: "ActionNeededButtonShown",
                    Unplayable: "UnplayableErrorShown",
                    SeventeenPlusInPlayable: "ReachedSeventeenPlusCaseInPlayable",
                    PlayButtonUpsellSelfUpdateSettingTriggered: "PlayButtonUpsellSelfUpdateSettingTriggered",
                    PlayButtonUpsellAskYourParentTriggered: "PlayButtonUpsellAskYourParentTriggered",
                    PlayButtonUpsellRestrictedUnplayableTriggered: "PlayButtonUpsellRestrictedUnplayableTriggered",
                    PlayButtonUpsellAgeRestrictionVerificationTriggered: "PlayButtonUpsellAgeRestrictionVerificationTriggered",
                    PlayButtonUpsellUnknownSettingOrAge: "PlayButtonUpsellUnknownSettingOrAge",
                    PlayButtonUpsellMinimalMaturityRating: "PlayButtonUpsellMinimalMaturityRating",
                    PlayButtonUpsellAgeNotInMapping: "PlayButtonUpsellAgeNotInMapping",
                    PlayButtonUpsellParentalConsentError: "PlayButtonUpsellParentalConsentError",
                    PlayButtonUpsellAgeRestrictionVerificationError: "PlayButtonUpsellAgeRestrictionVerificationError",
                    PlayButtonUpsellUnknownRequirement: "PlayButtonUpsellUnknownRequirement",
                    PlayButtonUpsellExperienceApprovalTriggered: "PlayButtonUpsellExperienceApprovalTriggered",
                    PlayButtonUpsellExperienceApprovalError: "PlayButtonUpsellExperienceApprovalError",
                    PreparePurchaseUrlError: "PreparePurchaseUrlError",
                    PlayButtonShowIdentificationError: "PlayButtonShowIdentificationIssueCaught",
                    PlayabilityStatusFetchInvalidUniverseId: "PlayabilityStatusFetchInvalidUniverseId",
                    PlayabilityStatusFetchInvalidResponse: "PlayabilityStatusFetchInvalidResponse",
                    PlayabilityStatusFetchFailed: "PlayabilityStatusFetchFailed",
                    PlayableUxTreatmentMalformedData: "PlayableUxTreatmentMalformedData",
                    PlayableUxTreatmentUnknownTreatment: "PlayableUxTreatmentUnknownTreatment",
                    PlayableUxTreatmentPlayabilityStatusStillLoading: "PlayableUxTreatmentPlayabilityStatusStillLoading",
                    MobileWebSignupLayerReadFailed: "MobileWebSignupLayerReadFailed",
                    MobileWebSignupExposureLogFailed: "MobileWebSignupExposureLogFailed"
                },
                tr = {
                    eventName: "unlockPlayIntent",
                    ageCheckUpsellName: "AgeCheckRequired",
                    gameLaunchFallbackUpsellName: "GameLaunch",
                    restrictedUnplayableUpsellName: "RestrictedUnplayableOptionNotFound",
                    unverifiedSeventeenPlusUpsellName: "AgeVerificationUnverifiedSeventeenPlusUser",
                    fiatPurchaseUpsellName: "FiatPurchase",
                    reconfirmLaunchModalUpsellName: "ReconfirmLaunchModal",
                    experienceApprovalUpsellName: "ExperienceApproval",
                    updatePlaytestSettingsUpsellName: "UpdatePlaytestSettings",
                    trustedFriendRequiredUpsellName: "TrustedFriendRequired"
                },
                ti = "gameJoinAgeCheckRequired",
                ta = "gameJoinContentMaturityLock",
                to = {
                    settingChange: "account_management/SettingsChange",
                    accountManagement: "account_management/AccountManagement"
                },
                tl = {
                    playabilityStatus: e8.TemporarilyUnavailable,
                    isPlayable: void 0,
                    unplayableDisplayText: void 0,
                    playableUxTreatment: void 0,
                    upsellUxTreatment: void 0,
                    demoModeAvailable: void 0,
                    privatePlaytestInfo: void 0
                },
                tu = function(e) {
                    var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
                        n = (0, eH.useQuery)({
                            queryKey: ["playabilityStatus", e],
                            queryFn: function() {
                                return eD(function() {
                                    var t, n;
                                    return eM(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                if (!e) throw eJ(tn.PlayabilityStatusFetchInvalidUniverseId), Error("Invalid universe ID for playability status fetch");
                                                r.label = 1;
                                            case 1:
                                                var i;
                                                return r.trys.push([1, 3, , 4]), [4, (i = [e], eD(function() {
                                                    var e;
                                                    return eM(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, e1.getPlayabilityStatus(i)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })())];
                                            case 2:
                                                return n = r.sent(), [3, 4];
                                            case 3:
                                                throw r.sent(), eJ(tn.PlayabilityStatusFetchFailed), Error("Playability status fetch failed");
                                            case 4:
                                                if (!(null == n ? void 0 : n.playabilityStatus) || void 0 === n.isPlayable) throw eJ(tn.PlayabilityStatusFetchInvalidResponse), Error("Invalid playability status response");
                                                return [2, {
                                                    playabilityStatus: n.playabilityStatus,
                                                    isPlayable: n.isPlayable,
                                                    unplayableDisplayText: n.unplayableDisplayText,
                                                    playableUxTreatment: n.playableUxTreatment,
                                                    upsellUxTreatment: n.upsellUxTreatment,
                                                    demoModeAvailable: n.demoModeAvailable,
                                                    privatePlaytestInfo: null != (t = n.privatePlaytestInfo) ? t : void 0
                                                }]
                                        }
                                    })
                                })()
                            },
                            staleTime: 3e4,
                            enabled: t
                        }),
                        r = n.data,
                        i = n.isFetching,
                        a = n.isError,
                        o = n.refetch,
                        l = (0, ej.useCallback)(function() {
                            o()
                        }, [o]);
                    return (0, ej.useEffect)(function() {
                        var e = function(e) {
                            e.persisted && t && l()
                        };
                        return window.addEventListener("pageshow", e),
                            function() {
                                window.removeEventListener("pageshow", e)
                            }
                    }, [l, t]), (0, ej.useMemo)(function() {
                        return a ? {
                            playabilityStatus: tl.playabilityStatus,
                            isPlayable: tl.isPlayable,
                            unplayableDisplayText: tl.unplayableDisplayText,
                            playableUxTreatment: tl.playableUxTreatment,
                            upsellUxTreatment: tl.upsellUxTreatment,
                            demoModeAvailable: tl.demoModeAvailable,
                            privatePlaytestInfo: tl.privatePlaytestInfo,
                            isFetchingPlayability: i,
                            refetchPlayabilityData: l
                        } : {
                            playabilityStatus: null == r ? void 0 : r.playabilityStatus,
                            isPlayable: null == r ? void 0 : r.isPlayable,
                            unplayableDisplayText: null == r ? void 0 : r.unplayableDisplayText,
                            playableUxTreatment: null == r ? void 0 : r.playableUxTreatment,
                            upsellUxTreatment: null == r ? void 0 : r.upsellUxTreatment,
                            demoModeAvailable: null == r ? void 0 : r.demoModeAvailable,
                            privatePlaytestInfo: null == r ? void 0 : r.privatePlaytestInfo,
                            isFetchingPlayability: i,
                            refetchPlayabilityData: l
                        }
                    }, [r, a, i, l])
                };

            function ts(e, t) {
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
            var tc = window.Roblox["core-scripts"].endpoints,
                td = window.Roblox["core-scripts"].game,
                tf = window.Roblox["core-scripts"].eventStream,
                th = window.Roblox["core-scripts"].util.url,
                tp = "function" == typeof crypto.randomUUID,
                tm = function() {
                    var e = new Uint8Array(16);
                    crypto.getRandomValues(e);
                    var t = Array.from(e, function(e, t) {
                        return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
                    });
                    return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
                },
                tv = function() {
                    return tp ? crypto.randomUUID() : tm()
                },
                ty = window.Roblox["core-scripts"].meta.device,
                tg = function(e, t, n) {
                    return new Promise(function(r) {
                        var i = new CustomEvent(e, {
                            cancelable: !0,
                            detail: t(r)
                        });
                        window.dispatchEvent(i) && r(n)
                    })
                },
                tb = globalThis.window,
                tw = globalThis.document,
                tE = globalThis.navigator,
                tI = void 0 === tb ? void 0 : tb,
                tS = void 0 === tw ? void 0 : tw,
                tP = null == tI || void 0 === tE ? void 0 : tE,
                tx = function() {
                    return null
                },
                tA = function() {
                    var e;
                    return null == tI || null == (e = tI.Roblox) ? void 0 : e.GameLauncher
                },
                tC = function() {
                    var e, t;
                    return null != tx() || null != (e = null == (t = tA()) ? void 0 : t.isJoinAttemptIdEnabled()) && e
                };

            function tT(e) {
                if (Array.isArray(e)) return e
            }

            function tk() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function t_(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function tO(e, t) {
                if (e) {
                    if ("string" == typeof e) return t_(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return t_(e, t)
                }
            }

            function tR(e, t) {
                return tT(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var a = [],
                            o = !0,
                            l = !1;
                        try {
                            for (i = i.call(e); !(o = (n = i.next()).done) && (a.push(n.value), !t || a.length !== t); o = !0);
                        } catch (e) {
                            l = !0, r = e
                        } finally {
                            try {
                                o || null == i.return || i.return()
                            } finally {
                                if (l) throw r
                            }
                        }
                        return a
                    }
                }(e, t) || tO(e, t) || tk()
            }
            var tN = function() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : null == tP ? void 0 : tP.userAgent;
                if (void 0 !== e) {
                    if (null !== /Edge\/([0-9._]+)/.exec(e) || null !== /EdgA?\/([0-9.]+)/.exec(e)) return "edge";
                    if (null !== /(?!Chrom.*OPR)Chrom(?:e|ium)\/([0-9.]+)(:?\s|$)/.exec(e)) return "chrome";
                    if (null !== /Firefox\/([0-9.]+)(?:\s|$)/.exec(e)) return "firefox";
                    if (null !== /Opera\/([0-9.]+)(?:\s|$)/.exec(e) || null !== /OPR\/([0-9.]+)(:?\s|$)/.exec(e)) return "opera";
                    if (null !== /Trident\/7\.0.*rv:([0-9.]+).*\).*Gecko$/.exec(e) || null !== /MSIE\s([0-9.]+);.*Trident\/[4-7].0/.exec(e) || null !== /MSIE\s(7\.0)/.exec(e)) return "ie";
                    if (null !== /Version\/([0-9._]+).*Safari/.exec(e)) return "safari"
                }
                return ""
            };

            function tL(e) {
                return (tL = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function tB() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (tB = function() {
                    return !!e
                })()
            }
            var tU = n(844);

            function tD(e, t, n) {
                t = tL(t);
                var r = tB() ? Reflect.construct(t, n || [], tL(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, tU._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }
            var tM = n(784);

            function tj(e, t) {
                if (!(0, tM._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function tF(e, t) {
                return (tF = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function tH(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && tF(e, t)
            }

            function tG(e, t, n) {
                return (tG = tB() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && tF(i, n.prototype), i
                }).apply(null, arguments)
            }

            function tz(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (tz = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return tG(e, arguments, tL(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), tF(n, e)
                })(e)
            }

            function tV(e, t, n) {
                function r(n, r) {
                    var i, a;
                    for (var l in Object.defineProperty(n, "_zod", {
                            value: null != (i = n._zod) ? i : {},
                            enumerable: !1
                        }), null != (a = n._zod).traits || (a.traits = new Set), n._zod.traits.add(e), t(n, r), o.prototype) l in n || Object.defineProperty(n, l, {
                        value: o.prototype[l].bind(n)
                    });
                    n._zod.constr = o, n._zod.def = r
                }
                var i, a = function(e) {
                    function t() {
                        return tj(this, t), tD(this, t, arguments)
                    }
                    return tH(t, e), t
                }(null != (i = null == n ? void 0 : n.Parent) ? i : Object);

                function o(e) {
                    var t = (null == n ? void 0 : n.Parent) ? new a : this;
                    r(t, e), null != (s = t._zod).deferred || (s.deferred = []);
                    var i = !0,
                        o = !1,
                        l = void 0;
                    try {
                        for (var u, s, c, d = t._zod.deferred[Symbol.iterator](); !(i = (c = d.next()).done); i = !0)(0, c.value)()
                    } catch (e) {
                        o = !0, l = e
                    } finally {
                        try {
                            i || null == d.return || d.return()
                        } finally {
                            if (o) throw l
                        }
                    }
                    return t
                }
                return Object.defineProperty(a, "name", {
                    value: e
                }), Object.defineProperty(o, "init", {
                    value: r
                }), Object.defineProperty(o, Symbol.hasInstance, {
                    value: function(t) {
                        var r, i;
                        return !!((null == n ? void 0 : n.Parent) && (0, tM._)(t, n.Parent)) || (null == t || null == (i = t._zod) || null == (r = i.traits) ? void 0 : r.has(e))
                    }
                }), Object.defineProperty(o, "name", {
                    value: e
                }), o
            }
            Object.freeze({
                status: "aborted"
            }), Symbol("zod_brand");
            var tW = function(e) {
                function t() {
                    return tj(this, t), tD(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
                }
                return tH(t, e), t
            }(tz(Error));
            tz(Error);
            var tq = {};

            function tK(e) {
                return e && Object.assign(tq, e), tq
            }

            function tZ(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function tY(e) {
                return function(e) {
                    if (Array.isArray(e)) return t_(e)
                }(e) || tZ(e) || tO(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function tJ(e, t) {
                return (void 0 === t ? "undefined" : (0, tU._)(t)) === "bigint" ? t.toString() : t
            }

            function tX(e) {
                return {
                    get value() {
                        var t = e();
                        return Object.defineProperty(this, "value", {
                            value: t
                        }), t
                    }
                }
            }

            function t$(e) {
                var t = +!!e.startsWith("^"),
                    n = e.endsWith("$") ? e.length - 1 : e.length;
                return e.slice(t, n)
            }
            var tQ = Symbol("evaluating");

            function t0(e, t, n) {
                var r = void 0;
                Object.defineProperty(e, t, {
                    get: function() {
                        if (r !== tQ) return void 0 === r && (r = tQ, r = n()), r
                    },
                    set: function(n) {
                        Object.defineProperty(e, t, {
                            value: n
                        })
                    },
                    configurable: !0
                })
            }
            var t1 = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
            };

            function t2(e) {
                return e.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
            }

            function t3(e) {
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
                return (delete e.message, "string" == typeof e.error) ? e6(ez({}, e), {
                    error: function() {
                        return e.error
                    }
                }) : e
            }

            function t5(e) {
                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (!0 === e.aborted) return !0;
                for (var r = n; r < e.issues.length; r++)
                    if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
                return !1
            }

            function t4(e, t) {
                return t.map(function(t) {
                    return null != t.path || (t.path = []), t.path.unshift(e), t
                })
            }

            function t6(e) {
                return "string" == typeof e ? e : null == e ? void 0 : e.message
            }

            function t8(e, t, n) {
                var r, i, a, o, l, u, s, c, d, f, h, p = e6(ez({}, e), {
                    path: null != (r = e.path) ? r : []
                });
                return e.message || (p.message = null != (i = null != (a = null != (o = null != (l = t6(null == (c = e.inst) || null == (s = c._zod.def) || null == (u = s.error) ? void 0 : u.call(s, e))) ? l : t6(null == t || null == (d = t.error) ? void 0 : d.call(t, e))) ? o : t6(null == (f = n.customError) ? void 0 : f.call(n, e))) ? a : t6(null == (h = n.localeError) ? void 0 : h.call(n, e))) ? i : "Invalid input"), delete p.inst, delete p.continue, (null == t ? void 0 : t.reportInput) || delete p.input, p
            }
            tX(function() {
                var e, t;
                if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
                try {
                    return Function(""), !0
                } catch (e) {
                    return !1
                }
            });
            var t7 = function(e, t) {
                    e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                        value: e._zod,
                        enumerable: !1
                    }), Object.defineProperty(e, "issues", {
                        value: t,
                        enumerable: !1
                    }), e.message = JSON.stringify(t, tJ, 2), Object.defineProperty(e, "toString", {
                        value: function() {
                            return e.message
                        },
                        enumerable: !1
                    })
                },
                t9 = tV("$ZodError", t7),
                ne = tV("$ZodError", t7, {
                    Parent: Error
                }),
                nt = (e = ne, function(t, n, r, i) {
                    var a = r ? Object.assign(r, {
                            async: !1
                        }) : {
                            async: !1
                        },
                        o = t._zod.run({
                            value: n,
                            issues: []
                        }, a);
                    if ((0, tM._)(o, Promise)) throw new tW;
                    if (o.issues.length) {
                        var l, u = new(null != (l = null == i ? void 0 : i.Err) ? l : e)(o.issues.map(function(e) {
                            return t8(e, a, tK())
                        }));
                        throw t1(u, null == i ? void 0 : i.callee), u
                    }
                    return o.value
                }),
                nn = (t = ne, function(e, n, r, i) {
                    return eD(function() {
                        var a, o, l, u;
                        return eM(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    if (a = r ? Object.assign(r, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, o = e._zod.run({
                                            value: n,
                                            issues: []
                                        }, a), !(0, tM._)(o, Promise)) return [3, 2];
                                    return [4, o];
                                case 1:
                                    o = s.sent(), s.label = 2;
                                case 2:
                                    if (o.issues.length) throw t1(u = new(null != (l = null == i ? void 0 : i.Err) ? l : t)(o.issues.map(function(e) {
                                        return t8(e, a, tK())
                                    })), null == i ? void 0 : i.callee), u;
                                    return [2, o.value]
                            }
                        })
                    })()
                }),
                nr = (r = ne, function(e, t, n) {
                    var i = n ? e6(ez({}, n), {
                            async: !1
                        }) : {
                            async: !1
                        },
                        a = e._zod.run({
                            value: t,
                            issues: []
                        }, i);
                    if ((0, tM._)(a, Promise)) throw new tW;
                    return a.issues.length ? {
                        success: !1,
                        error: new(null != r ? r : t9)(a.issues.map(function(e) {
                            return t8(e, i, tK())
                        }))
                    } : {
                        success: !0,
                        data: a.value
                    }
                }),
                ni = (i = ne, function(e, t, n) {
                    return eD(function() {
                        var r, a;
                        return eM(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    if (r = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, a = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, r), !(0, tM._)(a, Promise)) return [3, 2];
                                    return [4, a];
                                case 1:
                                    a = o.sent(), o.label = 2;
                                case 2:
                                    return [2, a.issues.length ? {
                                        success: !1,
                                        error: new i(a.issues.map(function(e) {
                                            return t8(e, r, tK())
                                        }))
                                    } : {
                                        success: !0,
                                        data: a.value
                                    }]
                            }
                        })
                    })()
                });
            RegExp('^[^\\s@"]{1,64}@[^\\s@]{1,255}$', "u");
            var na = function(e) {
                    var t, n, r = e ? "[\\s\\S]{".concat(null != (t = null == e ? void 0 : e.minimum) ? t : 0, ",").concat(null != (n = null == e ? void 0 : e.maximum) ? n : "", "}") : "[\\s\\S]*";
                    return new RegExp("^".concat(r, "$"))
                },
                no = {
                    major: 4,
                    minor: 1,
                    patch: 11
                },
                nl = tV("$ZodType", function(e, t) {
                    null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = no;
                    var n, r = tY(null != (l = e._zod.def.checks) ? l : []);
                    e._zod.traits.has("$ZodCheck") && r.unshift(e);
                    var i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var l, u, s, c = r[Symbol.iterator](); !(i = (s = c.next()).done); i = !0) {
                            var d = s.value,
                                f = !0,
                                h = !1,
                                p = void 0;
                            try {
                                for (var m, v = d._zod.onattach[Symbol.iterator](); !(f = (m = v.next()).done); f = !0)(0, m.value)(e)
                            } catch (e) {
                                h = !0, p = e
                            } finally {
                                try {
                                    f || null == v.return || v.return()
                                } finally {
                                    if (h) throw p
                                }
                            }
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == c.return || c.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    if (0 === r.length) null != (u = e._zod).deferred || (u.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                        e._zod.run = e._zod.parse
                    });
                    else {
                        var y = function(e, t, n) {
                                var r = t5(e),
                                    i = !0,
                                    a = !1,
                                    o = void 0;
                                try {
                                    for (var l, u, s = t[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) ! function() {
                                        var t = u.value;
                                        if (t._zod.def.when) {
                                            if (!t._zod.def.when(e)) return
                                        } else if (r) return;
                                        var i = e.issues.length,
                                            a = t._zod.check(e);
                                        if ((0, tM._)(a, Promise) && (null == n ? void 0 : n.async) === !1) throw new tW;
                                        if (l || (0, tM._)(a, Promise)) l = (null != l ? l : Promise.resolve()).then(function() {
                                            return eD(function() {
                                                return eM(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, a];
                                                        case 1:
                                                            if (t.sent(), e.issues.length === i) return [2];
                                                            return r || (r = t5(e, i)), [2]
                                                    }
                                                })
                                            })()
                                        });
                                        else {
                                            if (e.issues.length === i) return;
                                            r || (r = t5(e, i))
                                        }
                                    }()
                                } catch (e) {
                                    a = !0, o = e
                                } finally {
                                    try {
                                        i || null == s.return || s.return()
                                    } finally {
                                        if (a) throw o
                                    }
                                }
                                return l ? l.then(function() {
                                    return e
                                }) : e
                            },
                            g = function(t, n, i) {
                                if (t5(t)) return t.aborted = !0, t;
                                var a = y(n, r, i);
                                if ((0, tM._)(a, Promise)) {
                                    if (!1 === i.async) throw new tW;
                                    return a.then(function(t) {
                                        return e._zod.parse(t, i)
                                    })
                                }
                                return e._zod.parse(a, i)
                            };
                        e._zod.run = function(t, n) {
                            if (n.skipChecks) return e._zod.parse(t, n);
                            if ("backward" === n.direction) {
                                var i = e._zod.parse({
                                    value: t.value,
                                    issues: []
                                }, e6(ez({}, n), {
                                    skipChecks: !0
                                }));
                                return (0, tM._)(i, Promise) ? i.then(function(e) {
                                    return g(e, t, n)
                                }) : g(i, t, n)
                            }
                            var a = e._zod.parse(t, n);
                            if ((0, tM._)(a, Promise)) {
                                if (!1 === n.async) throw new tW;
                                return a.then(function(e) {
                                    return y(e, r, n)
                                })
                            }
                            return y(a, r, n)
                        }
                    }
                    e["~standard"] = {
                        validate: function(t) {
                            try {
                                var n, r = nr(e, t);
                                return r.success ? {
                                    value: r.data
                                } : {
                                    issues: null == (n = r.error) ? void 0 : n.issues
                                }
                            } catch (n) {
                                return ni(e, t).then(function(e) {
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
                nu = tV("$ZodString", function(e, t) {
                    var n, r, i;
                    nl.init(e, t), e._zod.pattern = null != (n = tY(null != (r = null == e || null == (i = e._zod.bag) ? void 0 : i.patterns) ? r : []).pop()) ? n : na(e._zod.bag), e._zod.parse = function(n, r) {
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
                });

            function ns(e, t, n) {
                if (e.issues.length) {
                    var r;
                    (r = t.issues).push.apply(r, tY(t4(n, e.issues)))
                }
                t.value[n] = e.value
            }
            var nc = tV("$ZodArray", function(e, t) {
                nl.init(e, t), e._zod.parse = function(n, r) {
                    var i = function(e) {
                            var i = a[e],
                                l = t.element._zod.run({
                                    value: i,
                                    issues: []
                                }, r);
                            (0, tM._)(l, Promise) ? o.push(l.then(function(t) {
                                return ns(t, n, e)
                            })): ns(l, n, e)
                        },
                        a = n.value;
                    if (!Array.isArray(a)) return n.issues.push({
                        expected: "array",
                        code: "invalid_type",
                        input: a,
                        inst: e
                    }), n;
                    n.value = Array(a.length);
                    for (var o = [], l = 0; l < a.length; l++) i(l);
                    return o.length ? Promise.all(o).then(function() {
                        return n
                    }) : n
                }
            });

            function nd(e, t, n, r) {
                if (e.issues.length) {
                    var i;
                    (i = t.issues).push.apply(i, tY(t4(n, e.issues)))
                }
                void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
            }
            var nf = tV("$ZodObject", function(e, t) {
                    nl.init(e, t);
                    var n, r = Object.getOwnPropertyDescriptor(t, "shape");
                    if (!(null == r ? void 0 : r.get)) {
                        var i = t.shape;
                        Object.defineProperty(t, "shape", {
                            get: function() {
                                var e = ez({}, i);
                                return Object.defineProperty(t, "shape", {
                                    value: e
                                }), e
                            }
                        })
                    }
                    var a = tX(function() {
                        return function(e) {
                            var t, n = Object.keys(e.shape),
                                r = !0,
                                i = !1,
                                a = void 0;
                            try {
                                for (var o, l = n[Symbol.iterator](); !(r = (o = l.next()).done); r = !0) {
                                    var u, s, c, d, f = o.value;
                                    if (!(null == (d = e.shape) || null == (c = d[f]) || null == (s = c._zod) || null == (u = s.traits) ? void 0 : u.has("$ZodType"))) throw Error('Invalid element at key "'.concat(f, '": expected a Zod schema'))
                                }
                            } catch (e) {
                                i = !0, a = e
                            } finally {
                                try {
                                    r || null == l.return || l.return()
                                } finally {
                                    if (i) throw a
                                }
                            }
                            var h = Object.keys(t = e.shape).filter(function(e) {
                                return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                            });
                            return e6(ez({}, e), {
                                keys: n,
                                keySet: new Set(n),
                                numKeys: n.length,
                                optionalKeys: new Set(h)
                            })
                        }(t)
                    });
                    t0(e._zod, "propValues", function() {
                        var e = t.shape,
                            n = {};
                        for (var r in e) {
                            var i = e[r]._zod;
                            if (i.values) {
                                null != n[r] || (n[r] = new Set);
                                var a = !0,
                                    o = !1,
                                    l = void 0;
                                try {
                                    for (var u, s, c = i.values[Symbol.iterator](); !(a = (s = c.next()).done); a = !0) {
                                        var d = s.value;
                                        n[r].add(d)
                                    }
                                } catch (e) {
                                    o = !0, l = e
                                } finally {
                                    try {
                                        a || null == c.return || c.return()
                                    } finally {
                                        if (o) throw l
                                    }
                                }
                            }
                        }
                        return n
                    });
                    var o = t.catchall;
                    e._zod.parse = function(t, r) {
                        null != n || (n = a.value);
                        var i = t.value;
                        if (!((void 0 === (f = i) ? "undefined" : (0, tU._)(f)) === "object" && null !== f && !Array.isArray(f))) return t.issues.push({
                            expected: "object",
                            code: "invalid_type",
                            input: i,
                            inst: e
                        }), t;
                        t.value = {};
                        var l = [],
                            u = n.shape,
                            s = !0,
                            c = !1,
                            d = void 0;
                        try {
                            for (var f, h, p = n.keys[Symbol.iterator](); !(s = (h = p.next()).done); s = !0) ! function() {
                                var e = h.value,
                                    n = u[e]._zod.run({
                                        value: i[e],
                                        issues: []
                                    }, r);
                                (0, tM._)(n, Promise) ? l.push(n.then(function(n) {
                                    return nd(n, t, e, i)
                                })): nd(n, t, e, i)
                            }()
                        } catch (e) {
                            c = !0, d = e
                        } finally {
                            try {
                                s || null == p.return || p.return()
                            } finally {
                                if (c) throw d
                            }
                        }
                        return o ? function(e, t, n, r, i, a) {
                            var o = [],
                                l = i.keySet,
                                u = i.catchall._zod,
                                s = u.def.type,
                                c = !0,
                                d = !1,
                                f = void 0;
                            try {
                                for (var h, p = Object.keys(t)[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) ! function() {
                                    var i = h.value;
                                    if (!l.has(i)) {
                                        if ("never" === s) return o.push(i);
                                        var a = u.run({
                                            value: t[i],
                                            issues: []
                                        }, r);
                                        (0, tM._)(a, Promise) ? e.push(a.then(function(e) {
                                            return nd(e, n, i, t)
                                        })): nd(a, n, i, t)
                                    }
                                }()
                            } catch (e) {
                                d = !0, f = e
                            } finally {
                                try {
                                    c || null == p.return || p.return()
                                } finally {
                                    if (d) throw f
                                }
                            }
                            return (o.length && n.issues.push({
                                code: "unrecognized_keys",
                                keys: o,
                                input: t,
                                inst: a
                            }), e.length) ? Promise.all(e).then(function() {
                                return n
                            }) : n
                        }(l, i, t, r, a.value, e) : l.length ? Promise.all(l).then(function() {
                            return t
                        }) : t
                    }
                }),
                nh = tV("$ZodLiteral", function(e, t) {
                    if (nl.init(e, t), 0 === t.values.length) throw Error("Cannot create literal schema with no valid values");
                    e._zod.values = new Set(t.values), e._zod.pattern = new RegExp("^(".concat(t.values.map(function(e) {
                        return "string" == typeof e ? t2(e) : e ? t2(e.toString()) : String(e)
                    }).join("|"), ")$")), e._zod.parse = function(n, r) {
                        var i = n.value;
                        return e._zod.values.has(i) || n.issues.push({
                            code: "invalid_value",
                            values: t.values,
                            input: i,
                            inst: e
                        }), n
                    }
                });

            function np(e, t) {
                return e.issues.length && void 0 === t ? {
                    issues: [],
                    value: void 0
                } : e
            }
            var nm = tV("$ZodOptional", function(e, t) {
                    nl.init(e, t), e._zod.optin = "optional", e._zod.optout = "optional", t0(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(tY(t.innerType._zod.values).concat([void 0])) : void 0
                    }), t0(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(t$(e.source), ")?$")) : void 0
                    }), e._zod.parse = function(e, n) {
                        if ("optional" === t.innerType._zod.optin) {
                            var r = t.innerType._zod.run(e, n);
                            return (0, tM._)(r, Promise) ? r.then(function(t) {
                                return np(t, e.value)
                            }) : np(r, e.value)
                        }
                        return void 0 === e.value ? e : t.innerType._zod.run(e, n)
                    }
                }),
                nv = tV("$ZodNullable", function(e, t) {
                    nl.init(e, t), t0(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), t0(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), t0(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(t$(e.source), "|null)$")) : void 0
                    }), t0(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(tY(t.innerType._zod.values).concat([null])) : void 0
                    }), e._zod.parse = function(e, n) {
                        return null === e.value ? e : t.innerType._zod.run(e, n)
                    }
                });
            Symbol("ZodOutput"), Symbol("ZodInput");
            var ny = tV("ZodMiniType", function(e, t) {
                    if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
                    nl.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                        return nt(e, t, n, {
                            callee: e.parse
                        })
                    }, e.safeParse = function(t, n) {
                        return nr(e, t, n)
                    }, e.parseAsync = function(t, n) {
                        return eD(function() {
                            return eM(this, function(r) {
                                return [2, nn(e, t, n, {
                                    callee: e.parseAsync
                                })]
                            })
                        })()
                    }, e.safeParseAsync = function(t, n) {
                        return eD(function() {
                            return eM(this, function(r) {
                                return [2, ni(e, t, n)]
                            })
                        })()
                    }, e.check = function() {
                        for (var n, r = arguments.length, i = Array(r), a = 0; a < r; a++) i[a] = arguments[a];
                        return e.clone(e6(ez({}, t), {
                            checks: tY(null != (n = t.checks) ? n : []).concat(tY(i.map(function(e) {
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
                ng = tV("ZodMiniString", function(e, t) {
                    nu.init(e, t), ny.init(e, t)
                });

            function nb(e) {
                return new ng(ez({
                    type: "string"
                }, t3(e)))
            }
            var nw = tV("ZodMiniArray", function(e, t) {
                    nc.init(e, t), ny.init(e, t)
                }),
                nE = tV("ZodMiniObject", function(e, t) {
                    nf.init(e, t), ny.init(e, t), t0(e, "shape", function() {
                        return t.shape
                    })
                });

            function nI(e, t) {
                return new nE(ez({
                    type: "object",
                    shape: null != e ? e : {}
                }, t3(t)))
            }
            var nS = tV("ZodMiniLiteral", function(e, t) {
                    nh.init(e, t), ny.init(e, t)
                }),
                nP = tV("ZodMiniOptional", function(e, t) {
                    nm.init(e, t), ny.init(e, t)
                }),
                nx = tV("ZodMiniNullable", function(e, t) {
                    nv.init(e, t), ny.init(e, t)
                }),
                nA = n(848);

            function nC(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function nT(e, t, n) {
                return t && nC(e.prototype, t), n && nC(e, n), e
            }
            var nk = function() {
                    function e(t) {
                        tj(this, e), eG(this, "value", void 0), this.value = t
                    }
                    return nT(e, [{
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
                            return nO.fromResult(this.cast())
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
                n_ = function() {
                    function e(t) {
                        tj(this, e), eG(this, "error", void 0), this.error = t
                    }
                    return nT(e, [{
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
                            return nO.fromResult(this.cast())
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
            (eh || (eh = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new nk(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var nO = function() {
                    function e(t) {
                        tj(this, e), eG(this, "promise", void 0), this.promise = t
                    }
                    return nT(e, [{
                        key: "map",
                        value: function(t) {
                            return new e(this.promise.then(function(e) {
                                return eD(function() {
                                    var n, r;
                                    return eM(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!e.isOk()) return [3, 2];
                                                return r = nk.bind, [4, t(e.value)];
                                            case 1:
                                                return n = new(r.apply(nk, [void 0, i.sent()])), [3, 3];
                                            case 2:
                                                n = e.cast(), i.label = 3;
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
                                return eD(function() {
                                    var n, r;
                                    return eM(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!e.isErr()) return [3, 2];
                                                return r = n_.bind, [4, t(e.error)];
                                            case 1:
                                                return n = new(r.apply(n_, [void 0, i.sent()])), [3, 3];
                                            case 2:
                                                n = e.cast(), i.label = 3;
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
                                return (0, tM._)(r, e) ? r.promise : r
                            }))
                        }
                    }, {
                        key: "orElse",
                        value: function(t) {
                            return new e(this.promise.then(function(n) {
                                if (n.isOk()) return n.cast();
                                var r = t(n.error);
                                return (0, tM._)(r, e) ? r.promise : r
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
                                return new nk(e)
                            }).catch(function(e) {
                                return new n_(n(e))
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
                            return (0, tM._)(t, e) ? t : (0, tM._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                        }
                    }, {
                        key: "fn",
                        value: function(t) {
                            return function() {
                                for (var n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                                return e.fromPromiseResult(t.apply(void 0, tY(r)))
                            }
                        }
                    }, {
                        key: "all",
                        value: function(t) {
                            return new e(Promise.all(t).then(eh.all))
                        }
                    }]), e
                }(),
                nR = function(e) {
                    return new nk(e)
                },
                nN = function(e) {
                    return new n_(e)
                },
                nL = function(e) {
                    function t(e) {
                        var n;
                        return tj(this, t), eG(n = tD(this, t, [e.error.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return tH(t, e), t
                }(tz(Error)),
                nB = function(e) {
                    function t(e) {
                        var n;
                        return tj(this, t), eG(n = tD(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return tH(t, e), t
                }(tz(Error)),
                nU = function(e) {
                    var t;
                    try {
                        t = JSON.parse(e)
                    } catch (e) {
                        return nN(new nL({
                            code: "Syntax",
                            error: e
                        }))
                    }
                    if (null != t && (void 0 === t ? "undefined" : (0, tU._)(t)) === "object") try {
                        (0, nA.scan)(t)
                    } catch (e) {
                        return nN(new nL({
                            code: "PrototypeProperty",
                            error: e
                        }))
                    }
                    return nR(t)
                },
                nD = function(e, t) {
                    try {
                        return nR(JSON.stringify(e, void 0, t))
                    } catch (e) {
                        return nN(new nB(e))
                    }
                },
                nM = function(e, t) {
                    return eK.Url.parse("".concat(e.replace(/\/+$/, "")).concat(t)).getOrThrow()
                },
                nj = nI({
                    status: nb()
                }),
                nF = ["Unknown", "BootstrapperInstalling", "AppStarted", "AcquiringGame", "JoiningGame", "InGame", "LeftGame"],
                nH = function() {
                    return eD(function() {
                        var e, t, n, r;
                        return eM(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return [4, eq.getUntyped(nM(eW().authApi, "/v1/client-assertion/"), {
                                        credentials: "include"
                                    })];
                                case 1:
                                    return t = i.sent(), [4, eq.fetch(nM(eW().authApi, "/v1/authentication-ticket/"), {
                                        method: "POST",
                                        credentials: "include",
                                        headers: {
                                            "content-type": "application/json"
                                        },
                                        body: nD(null != (e = t.isOk() ? t.value : null) ? e : {}).getOrThrow()
                                    })];
                                case 2:
                                    if ((n = i.sent()).isErr() || !(r = n.value.headers.get("rbx-authentication-ticket"))) return [2, void 0];
                                    return [2, r]
                            }
                        })
                    })()
                },
                nG = function(e) {
                    return "play" !== e
                },
                nz = ["sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com"],
                nV = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : eW().domain;
                    return nz.includes(t) ? "".concat(e, "-").concat(t.split(".")[0]) : e
                },
                nW = function(e, t, n) {
                    var r = ["1", "launchmode:".concat(e.launchMode)];
                    return t && r.push("gameinfo:".concat(encodeURIComponent(t))), r.push("launchtime:".concat(String(e.launchTime))), n && (null != n.userId && r.push("distributorType:Global", "userId:".concat(String(n.userId))), r.push("browser:".concat(n.browser))), Object.entries(e.otherParams).forEach(function(e) {
                        var t = tR(e, 2),
                            n = t[0],
                            i = t[1];
                        r.push(n === i ? n : "".concat(n, ":").concat(encodeURIComponent(String(i))))
                    }), "".concat(e.protocolName, ":").concat(r.join("+"))
                },
                nq = function(e, t, n, r) {
                    var i = n.eventName,
                        a = n.ctx,
                        o = n.gamePlayIntentEventCtx,
                        l = n.properties,
                        u = t.rootPlaceId,
                        s = t.placeId,
                        c = t.gameInstanceId,
                        d = t.playerId,
                        f = t.joinData,
                        h = t.privateServerLinkCode,
                        p = t.referredByPlayerId,
                        m = t.isEarlyTesting,
                        v = t.showedMaturityRating;
                    if (null != s) {
                        var y = tv(),
                            g = function(e) {
                                return ez(e6(ez({}, e), {
                                    joinAttemptId: null != y ? y : tv()
                                }), o ? {
                                    joinAttemptOrigin: o
                                } : {})
                            },
                            b = function(e) {
                                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                                (0, tf.sendEventWithTarget)(i, a, ez(e6(ez({}, l), {
                                    joinAttemptId: y
                                }), t, null == r ? {} : {
                                    actionType: r
                                })), (0, tf.sendGamePlayEvent)(o, e, void 0, y, r)
                            };
                        return s === u && c ? (b(u, {
                            gameInstanceId: c
                        }), e.joinGameInstance(g({
                            placeId: s,
                            gameId: c,
                            isPlayTogetherGame: !0,
                            referredByPlayerId: p
                        }))) : u && d ? (b(u, {
                            playerId: d
                        }), e.followPlayerIntoGame(g({
                            userId: d
                        }))) : h ? (b(s), e.joinPrivateGame(g({
                            placeId: s,
                            linkCode: h
                        }))) : (b(s), e.joinMultiplayerGame(g({
                            placeId: s,
                            isPlayTogetherGame: !1,
                            launchData: null == f ? void 0 : f.launchData,
                            eventId: null == f ? void 0 : f.eventId,
                            referredByPlayerId: p,
                            isEarlyTesting: !0 === m ? "true" : void 0,
                            showedMaturityRating: !0 === v ? "true" : void 0
                        })))
                    }
                },
                nK = function(e, t, n) {
                    var r = tx();
                    null == r ? (0, td.launchGame)(e, t, n) : nq(r, e, t, n)
                },
                nZ = function(e) {
                    var t = e.featureName,
                        n = e.redirectLink,
                        r = e.ampFeatureCheckData,
                        i = void 0 === r ? [] : r,
                        a = e.isAsyncCall,
                        o = void 0 === a || a,
                        l = e.usePrologue,
                        u = void 0 !== l && l,
                        s = e.ampRecourseData,
                        c = void 0 === s ? null : s,
                        d = e.featureSpecificData,
                        f = e.namespace,
                        h = e.wizardIntent;
                    return tg("StartAccessManagementUpsell", function(e) {
                        return {
                            featureName: t,
                            redirectLink: null != n ? n : null,
                            ampFeatureCheckData: i,
                            isAsyncCall: o,
                            usePrologue: u,
                            ampRecourseData: c,
                            featureSpecificData: null != d ? d : null,
                            namespace: null != f ? f : null,
                            wizardIntent: null != h ? h : null,
                            closeCallback: function(t) {
                                e("Granted" === t)
                            }
                        }
                    }, !1)
                },
                nY = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS,
                nJ = function() {
                    if (nY) return nZ;
                    var e = null == tI ? void 0 : tI.Roblox.AccessManagementUpsellV2Service;
                    return e && function(t) {
                        return e.startAccessManagementUpsell(t)
                    }
                },
                nX = "AgeVerification",
                n$ = "UpdatePlaytestSettings",
                nQ = {
                    pid: "experiencestart_mobileweb",
                    is_retargeting: "false"
                };

            function n0(e) {
                if (!tC()) return {};
                var t = e.joinAttemptOrigin,
                    n = e.joinAttemptId;
                return {
                    joinAttemptId: n = "string" == typeof n ? n : tv(),
                    joinAttemptOrigin: t
                }
            }

            function n1(e, t, n, r) {
                var i = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : "click";
                n.getPlayOnWeb;
                var a = ts(n, ["getPlayOnWeb"]),
                    o = ez({
                        placeId: t
                    }, e, n0(e), a, null == r ? {} : {
                        actionType: r
                    });
                return (0, tf.sendEventWithTarget)("playGameClicked", i, o), o
            }

            function n2(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = "";
                if (tC()) {
                    var i = n0(e),
                        a = i.joinAttemptId,
                        o = i.joinAttemptOrigin;
                    "string" == typeof a && a.length > 0 && (r += "&joinAttemptId=".concat(a), "string" == typeof o && o.length > 0 && (r += "&joinAttemptOrigin=".concat(o)))
                }
                var l = e.launchData,
                    u = e.eventId;
                return "string" == typeof l && l.length > 0 && (r += "&launchData=".concat(l)), "string" == typeof u && u.length > 0 && (r += "&eventId=".concat(u)), t && (r += "&isEarlyTesting=true"), n && (r += "&showedMaturityRating=true"), r
            }

            function n3(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                return encodeURIComponent("".concat(eW().websiteUrl, "/games/start?placeid=").concat(e).concat(n2(t, n, r)))
            }

            function n5(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                return encodeURIComponent("roblox://experiences/start?placeId=".concat(e).concat(n2(t, n, r)))
            }
            var n4 = function(e, t, n, r) {
                    var i = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : {},
                        a = arguments.length > 5 && void 0 !== arguments[5] ? arguments[5] : {},
                        o = arguments.length > 6 && void 0 !== arguments[6] ? arguments[6] : {},
                        l = arguments.length > 7 ? arguments[7] : void 0,
                        u = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                        s = arguments.length > 9 && void 0 !== arguments[9] && arguments[9],
                        c = (0, ty.getDeviceMeta)();
                    if ((null == c ? void 0 : c.isIosDevice) || (null == c ? void 0 : c.isAndroidDevice) || (0, ty.isIos13Ipad)() || (null == c ? void 0 : c.isChromeOs)) {
                        var d = n1(i, e, a, l),
                            f = n3(e, d, u, s),
                            h = n5(e, d, u, s),
                            p = (0, th.composeQueryString)(ez({}, nQ, o));
                        window.open("https://ro.blox.com/Ebh5?".concat(p, "&af_dp=").concat(h, "&af_web_dp=").concat(f, "&deep_link_value=").concat(f), "_self")
                    } else {
                        var m = "0";
                        null !== window.localStorage.getItem("ref_info") && (m = function() {
                            var e = window.localStorage.getItem("ref_info");
                            if (!e) return {};
                            try {
                                return JSON.parse(atob(e))
                            } catch (e) {
                                return {}
                            }
                        }()[e]), nK((0, td.buildPlayGameProperties)(t, e, r, void 0, n, m, a, u, s), tt(e, i), l), window.localStorage.getItem("ref_info") && window.localStorage.removeItem("ref_info")
                    }
                },
                n6 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                        r = (0, ty.getDeviceMeta)();
                    if ((null == r ? void 0 : r.isIosDevice) || (null == r ? void 0 : r.isAndroidDevice) || (0, ty.isIos13Ipad)() || (null == r ? void 0 : r.isChromeOs)) {
                        var i = n1({}, e, {}),
                            a = n3(e, i, !1, n),
                            o = n5(e, i, !1, n),
                            l = (0, th.composeQueryString)(ez({}, nQ, t));
                        window.open("https://ro.blox.com/Ebh5?".concat(l, "&af_dp=").concat(o, "&af_web_dp=").concat(a, "&deep_link_value=").concat(a), "_self")
                    } else nK((0, td.buildPlayGameProperties)(void 0, e, void 0, void 0, void 0, void 0, void 0, !1, n), tt(e, {}))
                },
                n8 = /^(\/[a-z]{2}(-[a-z]{2})?)?\/games\/[0-9]+(\/|$)/i,
                n7 = function(e) {
                    n1({}, e, {});
                    var t = n8.test(window.location.pathname) ? window.location.href : (0, tc.getAbsoluteUrl)("/games/".concat(e)),
                        n = (0, th.composeQueryString)(eG({
                            returnUrl: t
                        }, "signupEntry", "play"));
                    window.location.assign("".concat((0, tc.getAbsoluteUrl)("/CreateAccount"), "?").concat(n))
                },
                n9 = function() {
                    var e;
                    return null == (e = window.Roblox) ? void 0 : e.IdentityVerificationService
                },
                re = function(e) {
                    var t = e.context,
                        n = e.pageContext;
                    return eD(function() {
                        var e, r, i, a;
                        return eM(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return o.trys.push([0, 2, , 3]), i = {
                                        featureName: "TriggerAgeCheckUpsellIncludingVPC",
                                        isAsyncCall: !1,
                                        usePrologue: !1,
                                        namespace: "core_content/CoreContent",
                                        featureSpecificData: {
                                            context: "".concat(t, "-").concat(n)
                                        }
                                    }, [4, null == (r = nJ()) ? void 0 : r(i)];
                                case 1:
                                    return [2, null != (e = o.sent()) && e];
                                case 2:
                                    throw a = o.sent(), eJ(tn.PlayButtonUpsellAgeRestrictionVerificationError), a;
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                rt = function(e, t) {
                    try {
                        var n = eK.UrlSearchParams.parse(window.location.search).get("shareLinkSourceType");
                        if ((null == n ? void 0 : n.toLowerCase()) !== "experiencedetails") return;
                        (0, tf.sendEventWithTarget)("shareLinkGameJoin", "GamePlayButtonWeb", {
                            placeId: e,
                            universeId: t
                        }, tf.targetTypes.WWW)
                    } catch (e) {}
                },
                rn = function(e, t) {
                    return void 0 !== e && e !== e8.Playable && e !== e8.GuestProhibited && e !== e8.PurchaseRequired && e !== e8.ContextualPlayabilityUnverifiedSeventeenPlusUser && e !== e8.FiatPurchaseRequired && e !== e8.ContextualPlayabilityAgeCheckRequired && (e !== e8.ContextualPlayabilityAgeRecommendationParentalControls && e !== e8.ContextualPlayabilityRequireParentApproval || !t) && !0
                },
                rr = function(e, t, n, r) {
                    (0, tf.sendEvent)({
                        name: tr.eventName,
                        type: tr.eventName,
                        context: tf.eventTypes.formInteraction
                    }, {
                        universeId: e,
                        upsellName: t,
                        playabilityStatus: n,
                        pg: r
                    })
                },
                ri = function(e) {
                    return e === e8.ContextualPlayabilityUnverifiedSeventeenPlusUser || e === e8.ContextualPlayabilityAgeCheckRequired ? nX : e === e8.ContextualPlayabilityRequireParentApproval || e === e8.ContextualPlayabilityPlaytestDisabled ? n$ : e === e8.ContextualPlayabilityTrustedFriendRequired ? "AddTrustedFriend" : void 0
                },
                ra = function() {
                    window.location.assign((0, tc.getAbsoluteUrl)("/my/account#!/privacy/ContentRestrictions/PrivatePlaytest"))
                },
                ro = function(e) {
                    window.location.assign((0, tc.getAbsoluteUrl)("/users/".concat(e, "/profile")))
                },
                rl = function(e) {
                    var t, n;
                    return {
                        launchData: null != (t = new URLSearchParams(window.location.search).get("launchData")) ? t : e,
                        eventId: null != (n = new URLSearchParams(window.location.search).get("eventId")) ? n : void 0
                    }
                },
                ru = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                        r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                        i = arguments.length > 4 ? arguments[4] : void 0;
                    rt(e, t);
                    var a = n1(n, e, r, "PlayOnWebButtonClick", i),
                        o = a.joinAttemptId,
                        l = a.joinAttemptOrigin;
                    return tC() && "string" == typeof o && "" !== o ? {
                        joinAttemptId: o,
                        joinAttemptOrigin: "string" == typeof l && l.length > 0 ? l : void 0
                    } : {}
                },
                rs = window.ReactJSX,
                rc = n(611),
                rd = n.n(rc),
                rf = function(e) {
                    return e
                },
                rh = function(e) {
                    if (!e.trim()) return null;
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                },
                rp = function(e) {
                    return e > 0 && e <= Number.MAX_SAFE_INTEGER ? rf(e.toString()) : null
                },
                rm = function(e) {
                    var t = rh(e);
                    return null == t ? null : rp(t)
                },
                rv = "blackbird",
                ry = function(e) {
                    var t, n, r, i, a = null != (t = e.userid) ? t : e.user,
                        o = null == a ? void 0 : null != (n = rm(a)) ? n : void 0;
                    if ("string" == typeof o) return {
                        isAuthenticated: !0,
                        id: o,
                        userName: null != (r = e.name) ? r : e.userName,
                        displayName: null != (i = e.displayname) ? i : e.userDisplayName,
                        isPremiumUser: "true" === e.ispremiumuser || "true" === e.userIsPremium,
                        membership: e.membership === rv || e.userMembership === rv ? rv : void 0,
                        isVerified: "true" === e.hasverifiedbadge || "true" === e.userHasVerifiedBadge,
                        isUnder13: "true" === e.isunder13 || "AgeUnder13" === e.userAgeBracket
                    }
                },
                rg = function() {
                    if ("u" > typeof document) {
                        var e, t;
                        return ry(null != (e = null == (t = document.querySelector('meta[name="user-data"]')) ? void 0 : t.dataset) ? e : document.documentElement.dataset)
                    }
                };

            function rb(e) {
                return tT(e) || tZ(e) || tO(e) || tk()
            }
            var rw = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, tU._)(t)))
                            if (Array.isArray(t)) {
                                var a = t.length;
                                for (n = 0; n < a; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                rE = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                rI = function(e) {
                    var t = e.className;
                    return eF().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: rw("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                rS = function(e) {
                    var t = e.width,
                        n = e.height;
                    return eF().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, eF().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                rP = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                rx = eF().forwardRef(function(e, t) {
                    var n = rb([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.name,
                        o = r.size,
                        l = r.className,
                        u = (r.children, ts(r, ["name", "size", "className", "children"])),
                        s = tR(i, 1)[0];
                    return eF().createElement("span", ez({
                        ref: s,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: rw("grow-0 shrink-0 basis-auto icon", a, rP[void 0 === o ? "Medium" : o], l)
                    }, u))
                });

            function rA(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function rC() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = rA(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : rA(t[e], null)
                        }
                    }
                }
            }

            function rT() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return ej.useCallback(rC.apply(void 0, tY(t)), t)
            }
            rx.displayName = "Icon";
            var rk = Symbol.for("react.lazy"),
                r_ = ej[" use ".trim().toString()];

            function rO(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, tU._)(e)) === "object" && "$$typeof" in e && e.$$typeof === rk && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, tU._)(t)) === "object" && null !== t && "then" in t
            }
            var rR = ((a = ej.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ts(e, ["children"]);
                    if (rO(n) && "function" == typeof r_ && (n = r_(n._payload)), ej.isValidElement(n)) {
                        var i, a, o, l, u, s = (u = (l = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            c = function(e, t) {
                                var n = ez({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, tY(t));
                                        return i.apply(void 0, tY(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = ez({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                }(r);
                                return ez({}, e, n)
                            }(r, n.props);
                        return n.type !== ej.Fragment && (c.ref = t ? rC(t, s) : s), ej.cloneElement(n, c)
                    }
                    return ej.Children.count(n) > 1 ? ej.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), m = a, (v = ej.forwardRef(function(e, t) {
                    var n = e.children,
                        r = ts(e, ["children"]);
                    rO(n) && "function" == typeof r_ && (n = r_(n._payload));
                    var i = ej.Children.toArray(n),
                        a = i.find(rL);
                    if (a) {
                        var o = a.props.children,
                            l = i.map(function(e) {
                                return e !== a ? e : ej.Children.count(o) > 1 ? ej.Children.only(null) : ej.isValidElement(o) ? o.props.children : null
                            });
                        return (0, rs.jsx)(m, e6(ez({}, r), {
                            ref: t,
                            children: ej.isValidElement(o) ? ej.cloneElement(o, void 0, l) : null
                        }))
                    }
                    return (0, rs.jsx)(m, e6(ez({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), v),
                rN = Symbol("radix.slottable");

            function rL(e) {
                return ej.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rN
            }
            var rB = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                rU = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                rD = {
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
                rj = (0, ej.forwardRef)(function(e, t) {
                    var n = rb([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.children,
                        o = r.className,
                        l = r.style,
                        u = r.isDisabled,
                        s = void 0 !== u && u,
                        c = r.isLoading,
                        d = void 0 !== c && c,
                        f = r.icon,
                        h = r.size,
                        p = void 0 === h ? "Large" : h,
                        m = r.variant,
                        v = void 0 === m ? "Emphasis" : m,
                        y = r.asChild,
                        g = ts(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = tR(i, 1)[0],
                        w = rw("foundation-web-button", s ? "opacity-[0.5]" : [rE, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", rU[p], s ? rM[v] : rD[v], o),
                        E = ez({
                            textDecoration: "none"
                        }, l),
                        I = function(e) {
                            return eF().createElement(eF().Fragment, null, eF().createElement(rI, null), d && eF().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, eF().createElement(rS, {
                                width: rB[p],
                                height: rB[p]
                            })), eF().createElement("span", {
                                className: rw("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && eF().createElement(rx, {
                                name: f,
                                size: p
                            }), eF().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (y) {
                        g.as;
                        var S = ts(g, ["as"]),
                            P = eF().Children.only(a);
                        return eF().createElement(rR, e6(ez({
                            ref: b
                        }, S), {
                            className: w,
                            style: E,
                            "aria-disabled": s || void 0
                        }), eF().cloneElement(P, {}, I(P.props.children)))
                    }
                    if ("a" === g.as) {
                        g.as;
                        var x = g.href,
                            A = ts(g, ["as", "href"]);
                        return eF().createElement("a", e6(ez({
                            ref: b
                        }, A), {
                            "aria-disabled": s,
                            href: s ? void 0 : x,
                            className: w,
                            style: E
                        }), I(a))
                    }
                    g.as;
                    var C = ts(g, ["as"]);
                    return eF().createElement("button", e6(ez({
                        ref: b,
                        type: "button"
                    }, C), {
                        disabled: s,
                        className: w,
                        style: E
                    }), I(a))
                }),
                rF = window.Roblox.NavigationService,
                rH = window.Roblox.ExperimentationService,
                rG = n.n(rH),
                rz = "full",
                rV = function(e) {
                    return e === rz && "btn-full-width"
                },
                rW = {
                    display: "flex"
                },
                rq = "OneButton",
                rK = "TwoButton";

            function rZ(e, t) {
                var n = t && t.cache ? t.cache : rQ,
                    r = t && t.serializer ? t.serializer : rX;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? rY : rJ;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function rY(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.call(this, r), t.set(i, a)), a
            }

            function rJ(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    a = t.get(i);
                return void 0 === a && (a = e.apply(this, r), t.set(i, a)), a
            }
            var rX = function() {
                    return JSON.stringify(arguments)
                },
                r$ = function() {
                    function e() {
                        tj(this, e), this.cache = Object.create(null)
                    }
                    return nT(e, [{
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
                rQ = {
                    create: function() {
                        return new r$
                    }
                },
                r0 = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, rJ.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, rY.bind(this, e, n, r)
                    }
                },
                r1 = function(e) {
                    function t(e, n) {
                        tj(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = tD(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return tH(t, e), t
                }(tz(Error)),
                r2 = ((y = r2 || {}).MISSING_MESSAGE = "MISSING_MESSAGE", y.MISSING_FORMAT = "MISSING_FORMAT", y.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", y.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", y.INVALID_MESSAGE = "INVALID_MESSAGE", y.INVALID_KEY = "INVALID_KEY", y.FORMATTING_ERROR = "FORMATTING_ERROR", y);

            function r3(e, t) {
                return rZ(e, {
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
                    strategy: r0.variadic
                })
            }

            function r5(e, t) {
                return r3(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return tG(e, tY(n))
                }, t)
            }

            function r4() {
                return (r4 = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }
            var r6 = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                r8 = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                r7 = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                r9 = /^(@+)?(\+|#+)?[rs]?$/g,
                ie = /(\*)(0+)|(#+)(0+)|(0+)/g,
                it = /^(0+)$/;

            function ir(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(r9, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function ii(e) {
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

            function ia(e) {
                var t = ii(e);
                return t || {}
            }
            var io = ((g = {})[g.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", g[g.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", g[g.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", g[g.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", g[g.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", g[g.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", g[g.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", g[g.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", g[g.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", g[g.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", g[g.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", g[g.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", g[g.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", g[g.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", g[g.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", g[g.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", g[g.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", g[g.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", g[g.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", g[g.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", g[g.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", g[g.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", g[g.INVALID_TAG = 23] = "INVALID_TAG", g[g.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", g[g.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", g[g.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", g);

            function il(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tU._)(e)) === "object" && 0 === e.type)
            }

            function iu(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tU._)(e)) === "object" && 1 === e.type)
            }
            var is = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                ic = {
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
                id = new RegExp("^".concat(is.source, "*")),
                ih = new RegExp("".concat(is.source, "*$"));

            function ip(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var im = !!Object.fromEntries,
                iv = !!String.prototype.trimStart,
                iy = !!String.prototype.trimEnd,
                ig = im ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = e[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var l = tR(a.value, 2),
                                u = l[0],
                                s = l[1];
                            t[u] = s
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
                ib = iv ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(id, "")
                },
                iw = iy ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(ih, "")
                },
                iE = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                iI = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        tj(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return nT(e, [{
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
                                                location: ip(n, this.clonePosition())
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
                                        location: ip(o, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && iS(this.peek() || 0)) {
                                        var l = this.parseTag(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    } else {
                                        var u = this.parseLiteral(e, t);
                                        if (u.err) return u;
                                        r.push(u.val)
                                    }
                                else if (!n) return this.error(26, ip(this.clonePosition(), this.clonePosition()));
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
                                    location: ip(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, ip(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var a = i.val,
                                o = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, ip(n, this.clonePosition()));
                            if (this.isEOF() || !iS(this.char())) return this.error(23, ip(o, this.clonePosition()));
                            var l = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, ip(l, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: a,
                                    location: ip(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, ip(o, this.clonePosition()))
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
                                    location: ip(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (iS(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, tY(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ip(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, ip(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, ip(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, ip(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: ip(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, ip(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, ip(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, iE.lastIndex = r, null != (t = iE.exec(e)[1]) ? t : ""),
                                a = r + i.length;
                            return this.bumpTo(a), {
                                value: i,
                                location: ip(n, this.clonePosition())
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
                                    return this.error(4, ip(i, o));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var l, u = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var s = this.clonePosition(),
                                            c = this.parseSimpleArgStyleIfPossible();
                                        if (c.err) return c;
                                        var d = iw(c.val);
                                        if (0 === d.length) return this.error(6, ip(this.clonePosition(), this.clonePosition()));
                                        u = {
                                            style: d,
                                            styleLocation: ip(s, this.clonePosition())
                                        }
                                    }
                                    var f = this.tryParseArgumentClose(r);
                                    if (f.err) return f;
                                    var h = ip(r, this.clonePosition());
                                    if (u && u.style.startsWith("::")) {
                                        var p = ib(u.style.slice(2));
                                        if ("number" === a) {
                                            var m = this.parseNumberSkeletonFromString(p, u.styleLocation);
                                            if (m.err) return m;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: h,
                                                    style: m.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === p.length) return this.error(10, h);
                                        var v, y = p;
                                        return this.locale && (y = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var a = 0; r + 1 < e.length && e.charAt(r + 1) === i;) a++, r++;
                                                    var o = 1 + (1 & a),
                                                        l = a < 2 ? 1 : 3 + (a >> 1),
                                                        u = function(e) {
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
                                                            return "root" !== r && (t = e.maximize().region), (ic[t || ""] || ic[r || ""] || ic["".concat(r, "-001")] || ic["001"])[0]
                                                        }(t);
                                                    for (("H" == u || "k" == u) && (l = 0); l-- > 0;) n += "a";
                                                    for (; o-- > 0;) n = u + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(p, this.locale)), {
                                            val: {
                                                type: "date" === a ? 3 : 4,
                                                value: n,
                                                location: h,
                                                style: {
                                                    type: 1,
                                                    pattern: y,
                                                    location: u.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, y.replace(r6, function(e) {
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
                                            location: h,
                                            style: null != (l = null == u ? void 0 : u.style) ? l : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var g = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, ip(g, ez({}, g)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        w = 0;
                                    if ("select" !== a && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, ip(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var E = this.tryParseDecimalInteger(13, 14);
                                        if (E.err) return E;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), w = E.val
                                    }
                                    var I = this.tryParsePluralOrSelectOptions(e, a, t, b);
                                    if (I.err) return I;
                                    var S = this.tryParseArgumentClose(r);
                                    if (S.err) return S;
                                    var P = ip(r, this.clonePosition());
                                    if ("select" === a) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: ig(I.val),
                                            location: P
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: ig(I.val),
                                            offset: w,
                                            pluralType: "plural" === a ? "cardinal" : "ordinal",
                                            location: P
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, ip(i, o))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, ip(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, ip(n, this.clonePosition()));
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
                                    var t = e.split(r8).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        a = void 0;
                                    try {
                                        for (var o, l = t[Symbol.iterator](); !(r = (o = l.next()).done); r = !0) {
                                            var u = o.value.split("/");
                                            if (0 === u.length) throw Error("Invalid number skeleton");
                                            var s = rb(u),
                                                c = s[0],
                                                d = s.slice(1),
                                                f = !0,
                                                h = !1,
                                                p = void 0;
                                            try {
                                                for (var m, v = d[Symbol.iterator](); !(f = (m = v.next()).done); f = !0) {
                                                    var y = m.value;
                                                    if (0 === y.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                h = !0, p = e
                                            } finally {
                                                try {
                                                    f || null == v.return || v.return()
                                                } finally {
                                                    if (h) throw p
                                                }
                                            }
                                            n.push({
                                                stem: c,
                                                options: d
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, a = e
                                    } finally {
                                        try {
                                            r || null == l.return || l.return()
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
                                                var l = a.value;
                                                switch (l.stem) {
                                                    case "percent":
                                                    case "%":
                                                        t.style = "percent";
                                                        continue;
                                                    case "%x100":
                                                        t.style = "percent", t.scale = 100;
                                                        continue;
                                                    case "currency":
                                                        t.style = "currency", t.currency = l.options[0];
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
                                                        t.style = "unit", t.unit = l.options[0].replace(/^(.*?)-/, "");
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
                                                        t = ez(e6(ez({}, t), {
                                                            notation: "scientific"
                                                        }), l.options.reduce(function(e, t) {
                                                            return ez({}, e, ia(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = ez(e6(ez({}, t), {
                                                            notation: "engineering"
                                                        }), l.options.reduce(function(e, t) {
                                                            return ez({}, e, ia(t))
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
                                                        t.scale = parseFloat(l.options[0]);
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
                                                        if (l.options.length > 1) throw RangeError("integer-width stems only accept a single optional option");
                                                        l.options[0].replace(ie, function(e, n, r, i, a, o) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && a) throw Error("We currently do not support maximum integer digits");
                                                            else if (o) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (it.test(l.stem)) {
                                                    t.minimumIntegerDigits = l.stem.length;
                                                    continue
                                                }
                                                if (r7.test(l.stem)) {
                                                    if (l.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    l.stem.replace(r7, function(e, n, r, i, a, o) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : a && o ? (t.minimumFractionDigits = a.length, t.maximumFractionDigits = a.length + o.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var u = l.options[0];
                                                    "w" === u ? t = e6(ez({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : u && (t = ez({}, t, ir(u)));
                                                    continue
                                                }
                                                if (r9.test(l.stem)) {
                                                    t = ez({}, t, ir(l.stem));
                                                    continue
                                                }
                                                var s = ii(l.stem);
                                                s && (t = ez({}, t, s));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !it.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(l.stem);
                                                c && (t = ez({}, t, c))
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
                            for (var i = !1, a = [], o = new Set, l = r.value, u = r.location;;) {
                                if (0 === l.length) {
                                    var s, c = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        u = ip(c, this.clonePosition()), l = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (o.has(l)) return this.error("select" === t ? 21 : 20, u);
                                "other" === l && (i = !0), this.bumpSpace();
                                var f = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, ip(this.clonePosition(), this.clonePosition()));
                                var h = this.parseMessage(e + 1, t, n);
                                if (h.err) return h;
                                var p = this.tryParseArgumentClose(f);
                                if (p.err) return p;
                                a.push([l, {
                                    value: h.val,
                                    location: ip(f, this.clonePosition())
                                }]), o.add(l), this.bumpSpace(), l = (s = this.parseIdentifierIfPossible()).value, u = s.location
                            }
                            return 0 === a.length ? this.error("select" === t ? 15 : 16, ip(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, ip(this.clonePosition(), this.clonePosition())) : {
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
                            var l = ip(r, this.clonePosition());
                            return i ? Number.isSafeInteger(a *= n) ? {
                                val: a,
                                err: null
                            } : this.error(t, l) : this.error(e, l)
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

            function iS(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var iP = function(e) {
                    function t(e, n, r) {
                        var i;
                        return tj(this, t), (i = tD(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return tH(t, e), nT(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(tz(Error)),
                ix = function(e) {
                    function t(e, n, r, i) {
                        return tj(this, t), tD(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return tH(t, e), t
                }(iP),
                iA = function(e) {
                    function t(e, n, r) {
                        return tj(this, t), tD(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return tH(t, e), t
                }(iP),
                iC = function(e) {
                    function t(e, n) {
                        return tj(this, t), tD(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return tH(t, e), t
                }(iP);

            function iT(e) {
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
            var ik = ((ep = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        a = arguments.length > 2 ? arguments[2] : void 0,
                        o = arguments.length > 3 ? arguments[3] : void 0;
                    if (tj(this, e), this.formatterCache = {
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
                            return function e(t, n, r, i, a, o, l) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var u = [],
                                    s = !0,
                                    c = !1,
                                    d = void 0;
                                try {
                                    for (var f, h = t[Symbol.iterator](); !(s = (f = h.next()).done); s = !0) {
                                        var p = f.value;
                                        if (0 === p.type) {
                                            u.push({
                                                type: 0,
                                                value: p.value
                                            });
                                            continue
                                        }
                                        if (7 === p.type) {
                                            "number" == typeof o && u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(o)
                                            });
                                            continue
                                        }
                                        var m = p.value;
                                        if (!(a && m in a)) throw new iC(m, l);
                                        var v = a[m];
                                        if (1 === p.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : (0, tU._)(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : (0, tU._)(v)) === "bigint" ? String(v) : ""), u.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var y = "string" == typeof p.style ? i.date[p.style] : iu(p.style) ? p.style.parsedOptions : void 0;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var g = "string" == typeof p.style ? i.time[p.style] : iu(p.style) ? p.style.parsedOptions : i.time.medium;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : il(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var w = b.scale || 1;
                                                if ((void 0 === v ? "undefined" : (0, tU._)(v)) === "bigint") {
                                                    if (!Number.isInteger(w)) throw TypeError("Cannot apply fractional scale ".concat(w, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    v *= BigInt(w)
                                                } else v *= w
                                            }
                                            u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, b).format(v)
                                            });
                                            continue
                                        }
                                        if (8 === p.type) {
                                            var E = p.children,
                                                I = p.value,
                                                S = a[I];
                                            if ("function" != typeof S) throw new iA(I, "function", l);
                                            var P = S(e(E, n, r, i, a, o).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(P) || (P = [P]), u.push.apply(u, tY(P.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var x = v,
                                                A = (Object.prototype.hasOwnProperty.call(p.options, x) ? p.options[x] : void 0) || p.options.other;
                                            if (!A) throw new ix(p.value, v, Object.keys(p.options), l);
                                            u.push.apply(u, tY(e(A.value, n, r, i, a)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var C = "=".concat(v),
                                                T = Object.prototype.hasOwnProperty.call(p.options, C) ? p.options[C] : void 0;
                                            if (!T) {
                                                if (!Intl.PluralRules) throw new iP('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", l);
                                                var k = (void 0 === v ? "undefined" : (0, tU._)(v)) === "bigint" ? Number(v) : v,
                                                    _ = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(k - (p.offset || 0));
                                                T = (Object.prototype.hasOwnProperty.call(p.options, _) ? p.options[_] : void 0) || p.options.other
                                            }
                                            if (!T) throw new ix(p.value, v, Object.keys(p.options), l);
                                            var O = (void 0 === v ? "undefined" : (0, tU._)(v)) === "bigint" ? Number(v) : v;
                                            u.push.apply(u, tY(e(T.value, n, r, i, a, O - (p.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    c = !0, d = e
                                } finally {
                                    try {
                                        s || null == h.return || h.return()
                                    } finally {
                                        if (c) throw d
                                    }
                                }
                                return u.length < 2 ? u : u.reduce(function(e, t) {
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
                        var l = o || {},
                            u = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(l), r4({}, l));
                        this.ast = e.__parse(t, e6(ez({}, u), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = a[t]) ? ez({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = ez({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, ez({}, n)) : n), this.formatters = o && o.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: rZ(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tG(Intl.NumberFormat, tY(t))
                            }, {
                                cache: iT(e.number),
                                strategy: r0.variadic
                            }),
                            getDateTimeFormat: rZ(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tG(Intl.DateTimeFormat, tY(t))
                            }, {
                                cache: iT(e.dateTime),
                                strategy: r0.variadic
                            }),
                            getPluralRules: rZ(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tG(Intl.PluralRules, tY(t))
                            }, {
                                cache: iT(e.pluralRules),
                                strategy: r0.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return nT(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, ep.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, ep.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new iI(e, t = ez({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(io[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && il(t.style) || (3 === t.type || 4 === t.type) && iu(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, ep.formats = {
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
            }, ep);

            function i_() {
                for (var e, t, n, r, i, a = arguments.length, o = Array(a), l = 0; l < a; l++) o[l] = arguments[l];
                var u = tR(o, 4),
                    s = (u[0], u[1]),
                    c = u[2],
                    d = u[3];
                if (Array.isArray(s)) throw new r1(r2.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === s ? "undefined" : (0, tU._)(s))) throw new r1(r2.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof s) {
                    var f = c || /'[{}<#|']/.test(s) ? void 0 : s;
                    if (f) return f
                }
                var h = d.cache,
                    p = d.formats,
                    m = d.formatters,
                    v = d.globalFormats,
                    y = d.locale,
                    g = d.timeZone;
                m.getMessageFormat || (m.getMessageFormat = r3(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new ik(t[0], t[1], t[2], ez({
                        formatters: m
                    }, t[3]))
                }, h.message));
                try {
                    i = m.getMessageFormat(s, y, (e = ik.formats.date, t = ik.formats.time, n = ez({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: ez({}, e, n),
                        time: ez({}, t, n),
                        number: ez({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
                    }, g && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            a = void 0;
                        try {
                            for (var o, l = Object.entries(t)[Symbol.iterator](); !(n = (o = l.next()).done); n = !0) {
                                var u = tR(o.value, 2),
                                    s = u[0],
                                    c = u[1];
                                t[s] = ez({
                                    timeZone: g
                                }, c)
                            }
                        } catch (e) {
                            i = !0, a = e
                        } finally {
                            try {
                                n || null == l.return || l.return()
                            } finally {
                                if (i) throw a
                            }
                        }
                    }), r), {
                        formatters: e6(ez({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, e6(ez({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : g
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new r1(r2.INVALID_MESSAGE, void 0)
                }
                var b = i.format(c);
                return (0, ej.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function iO() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function iR(e) {
                return iO(e.namespace, e.key)
            }

            function iN(e) {
                console.error(e)
            }

            function iL(e, t, n, r) {
                var i = iO(r, n);
                if (!t) throw Error(i);
                var a = t;
                return n.split(".").forEach(function(t) {
                    var n = a[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    a = n
                }), a
            }
            i_.raw = !0;
            var iB = (0, ej.createContext)(void 0);

            function iU(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    a = e.messages,
                    o = e.now,
                    l = e.onError,
                    u = e.timeZone,
                    s = (0, ej.useContext)(iB),
                    c = (0, ej.useMemo)(function() {
                        return (null == s ? void 0 : s.cache) || {
                            dateTime: {},
                            number: {},
                            message: {},
                            relativeTime: {},
                            pluralRules: {},
                            list: {},
                            displayNames: {}
                        }
                    }, [i, null == s ? void 0 : s.cache]),
                    d = (0, ej.useMemo)(function() {
                        return (null == s ? void 0 : s.formatters) || {
                            getDateTimeFormat: r5(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: r5(Intl.NumberFormat, c.number),
                            getPluralRules: r5(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: r5(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: r5(Intl.ListFormat, c.list),
                            getDisplayNames: r5(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == s ? void 0 : s.formatters]),
                    f = (0, ej.useMemo)(function() {
                        var e, t, f, h, p;
                        return e6(ez({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == s ? void 0 : s.formats : n,
                            getMessageFallback: r || (null == s ? void 0 : s.getMessageFallback),
                            messages: void 0 === a ? null == s ? void 0 : s.messages : a,
                            now: o || (null == s ? void 0 : s.now),
                            onError: l || (null == s ? void 0 : s.onError),
                            timeZone: u || (null == s ? void 0 : s.timeZone)
                        }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, e6(ez({}, ts(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: h || void 0,
                            onError: p || iN,
                            getMessageFallback: f || iR
                        }))), {
                            formatters: d,
                            cache: c
                        })
                    }, [c, n, d, r, i, a, o, l, s, u]);
                return (0, rs.jsx)(iB.Provider, {
                    value: f,
                    children: t
                })
            }

            function iD() {
                var e = (0, ej.useContext)(iB);
                if (!e) throw Error(void 0);
                return e
            }
            var iM = !1,
                ij = "u" < typeof window,
                iF = "__FN_nvfToKPAOuiV__",
                iH = "__FN_END_nvfToKPAOuiV__",
                iG = new RegExp("".concat(iF, "(\\d+)\\|")),
                iz = new RegExp("".concat(iH, "(\\d+)\\|")),
                iV = function(e, t, n) {
                    var r = ez({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            a = "".concat(iF).concat(n, "|"),
                            o = "".concat(iH).concat(n, "|");
                        r[e.opening] = a, r[e.closing] = o, i[n] = {
                            start: a,
                            end: o,
                            render: e.render
                        }
                    });
                    var a = function(e) {
                            var t = [],
                                n = iG.exec(e),
                                r = iz.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var o = null == n[1] ? void 0 : i[n[1]];
                            if (null == o) return null;
                            var l = e.indexOf(o.end);
                            if (l < n.index + n[0].length) return null;
                            var u = a(e.slice(n.index + n[0].length, l));
                            if (null == u) return null;
                            t.push(o.render(u));
                            var s = e.slice(l + o.end.length);
                            if (s.length > 0) {
                                var c = a(s);
                                if (null == c) return null;
                                t.push.apply(t, tY(c))
                            }
                            return t
                        },
                        o = a(e(r));
                    return null == o ? null : o.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, rs.jsx)(ej.Fragment, {
                            children: e
                        }, t)
                    })
                },
                iW = function(e) {
                    return e.replaceAll(".", ":")
                };

            function iq(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function iK() {
                return null != em || (em = "".concat(eW().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), em
            }
            var iZ = function() {},
                iY = function(e, t) {
                    return e << 3 | t
                },
                iJ = iY(1, 2),
                iX = iY(2, 2),
                i$ = iY(5, 2),
                iQ = iY(6, 2),
                i0 = iY(8, 2),
                i1 = iY(1, 2),
                i2 = iY(2, 1),
                i3 = iY(3, 0),
                i5 = iY(5, 2);
            iY(1, 2), iY(2, 1), iY(3, 0), iY(4, 2), iY(5, 2), iY(6, 0), iY(8, 2);
            var i4 = iY(4, 0),
                i6 = iY(6, 2),
                i8 = iY(7, 2);
            iY(1, 0), iY(2, 2);
            var i7 = iY(1, 2),
                i9 = iY(2, 2),
                ae = iY(1, 2);
            iY(1, 2), iY(2, 2), iY(1, 2);
            var at = new TextEncoder,
                an = function() {
                    function e() {
                        tj(this, e), eG(this, "buf", [])
                    }
                    return nT(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, tU._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = at.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var a, o = t[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                    var l = a.value;
                                    this.buf.push(l)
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

            function ar(e, t, n) {
                var r = new an;
                return r.writeVarint(iY(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function ai(e) {
                var t = new an;
                if (t.writeVarint(i1), t.writeString(e.name), t.writeVarint(i2), t.writeDouble(e.value), t.writeVarint(i3), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new an,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var a, o = Object.entries(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) ! function() {
                                var e = tR(a.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = ar(n, iY(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(i$), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var o = ar(n, iY(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(iQ), t.writeBytes(o)
                                } else if ((void 0 === r ? "undefined" : (0, tU._)(r)) === "bigint") {
                                    var l = ar(n, iY(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(iX), t.writeBytes(l)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var u = ar(n, iY(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(iJ), t.writeBytes(u)
                                        } else if (Number.isInteger(r)) {
                                    var s = ar(n, iY(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(iX), t.writeBytes(s)
                                } else {
                                    var c = ar(n, iY(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(i0), t.writeBytes(c)
                                } else {
                                    var d = ar(n, iY(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(i$), t.writeBytes(d)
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
                    t.writeVarint(i5), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function aa(e, t, n) {
                var r = new an;
                r.writeVarint(i4), r.writeVarint(n);
                var i = !0,
                    a = !1,
                    o = void 0;
                try {
                    for (var l, u = e[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) {
                        var s = l.value;
                        r.writeVarint(i6), r.writeBytes(s)
                    }
                } catch (e) {
                    a = !0, o = e
                } finally {
                    try {
                        i || null == u.return || u.return()
                    } finally {
                        if (a) throw o
                    }
                }
                var c = !0,
                    d = !1,
                    f = void 0;
                try {
                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                        var m = h.value;
                        r.writeVarint(i8), r.writeBytes(m)
                    }
                } catch (e) {
                    d = !0, f = e
                } finally {
                    try {
                        c || null == p.return || p.return()
                    } finally {
                        if (d) throw f
                    }
                }
                return r.toBytes()
            }

            function ao(e) {
                var t = new an;
                t.writeVarint(i7), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(i9), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new an;
                return r.writeVarint(ae), r.writeBytes(n), r.toBytes()
            }
            var al = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function au(e) {
                return al.test(e)
            }
            var as = [],
                ac = !1,
                ad = !1;

            function af(e, t, n) {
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
                        !0 === t || ad || "u" > typeof document && "hidden" === document.visibilityState ? (n = ao(aa(i.map(ai), [], a)).buffer, fetch("".concat(iK()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(iZ)) : (r = ao(aa(i.map(ai), [], a)), eD(function() {
                            var e, t, n, i, a, o, l, u, s, c, d, f, h;
                            return eM(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(iZ), t.close().catch(iZ), n = [], [4, (i = e.readable.getReader()).read()];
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
                                        }, 0)), l = 0, u = !0, s = !1, c = void 0;
                                        try {
                                            for (d = n[Symbol.iterator](); !(u = (f = d.next()).done); u = !0) h = f.value, o.set(h, l), l += h.length
                                        } catch (e) {
                                            s = !0, c = e
                                        } finally {
                                            try {
                                                u || null == d.return || d.return()
                                            } finally {
                                                if (s) throw c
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(iK()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(iZ)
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
                            l = a.onFlushError,
                            u = o.splice(0);
                        0 !== u.length && af(u, l, !0)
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

            function ap(e, t) {
                var n, r, i, a = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    o = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function l(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!au(e)) return l('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};
                if ("function" != typeof BigInt) return function() {};

                function u(t) {
                    l("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var s = [];
                return as.push({
                        items: s,
                        onFlushError: u
                    }), ac || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && ah()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        ad = !0, ah()
                    }), ac = !0),
                    function(t, n, r) {
                        var c = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!au(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        i = void 0;
                                    try {
                                        for (var a, o = Object.keys(t)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                                            var l = a.value;
                                            if (!au(l)) return !1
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
                            }(c, n)) return void l("@rbx/web-telemetry: invalid event name or attribute key", {
                            name: t,
                            attributes: n
                        });
                        var d = null != r ? r : 1;
                        if (!Number.isFinite(d)) return void l("@rbx/web-telemetry: value must be a finite number", {
                            name: t,
                            attributes: n
                        });
                        var f = n && Object.keys(n).length > 0 ? n : void 0;
                        s.push({
                            name: c,
                            attributes: f,
                            value: d,
                            timestampMs: BigInt(Date.now())
                        }), s.length >= a ? (void 0 !== i && (clearTimeout(i), i = void 0), af(s.splice(0, a), u)) : void 0 === i && (i = setTimeout(function() {
                            for (i = void 0; s.length > 0;) af(s.splice(0, a), u)
                        }, o))
                    }
            }
            var am = "WwwCommon",
                av = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var a = (0, tM._)(i, Error) ? i.name || "Error" : "UnknownError",
                                o = r ? "".concat(r, "_").concat(e) : e;
                            return iq("captureException", function() {
                                null == n || n(i, {
                                    error_counter: o
                                })
                            }), e6(ez({}, t), {
                                errorType: a
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = tR(n, 2),
                                a = i[0],
                                o = i[1];
                            iq("publish", function() {
                                t(a, o)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = tR(n, 3),
                                o = a[0],
                                l = a[1],
                                u = a[2],
                                s = i(o, e6(ez({}, null != l ? l : {}), {
                                    severity: "error"
                                }), u);
                            iq("publish", function() {
                                t(o, s)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var a = tR(n, 3),
                                o = a[0],
                                l = a[1],
                                u = a[2],
                                s = i(o, e6(ez({}, null != l ? l : {}), {
                                    severity: "critical"
                                }), u);
                            iq("publish", function() {
                                t(o, s)
                            })
                        }
                    }
                }({
                    publish: ap(am)
                });
            av.trackCounter;
            var ay = av.trackError;
            av.trackCriticalError;
            var ag = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                ab = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                aw = function(e, t, n) {
                    var r;
                    "u" > typeof window && ay(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = ag()) ? r : "unknown"
                    })
                },
                aE = function(e) {
                    var t, n, r, i, a, o, l, u, s, c, d, f, h, p = (t = iW(e), n = {
                        "!": iD().messages
                    }, r = t ? "!.".concat(t) : "!", a = (i = iD()).cache, o = i.formats, l = i.formatters, u = i.getMessageFallback, s = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || iM || !ij || (iM = !0, c(new r1(r2.ENVIRONMENT_FALLBACK, void 0))), (0, ej.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? iL(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new r1(r2.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: a,
                                formatters: l,
                                getMessageFallback: u,
                                messages: f,
                                namespace: h,
                                onError: c,
                                formats: o,
                                locale: s,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    a = void 0 === i ? iR : i,
                                    o = e.locale,
                                    l = e.messagesOrError,
                                    u = e.namespace,
                                    s = e.onError,
                                    c = e.timeZone,
                                    d = (0, tM._)(l, r1);

                                function f(e, t, n, r) {
                                    var i = new r1(t, n);
                                    return s(i), null != r ? r : a({
                                        error: i,
                                        key: e,
                                        namespace: u
                                    })
                                }

                                function h(e, i, h, p) {
                                    var m, v, y;
                                    if (d) {
                                        if (!p) return s(l), a({
                                            error: l,
                                            key: e,
                                            namespace: u
                                        });
                                        m = p
                                    } else try {
                                        m = iL(o, l, e, u)
                                    } catch (t) {
                                        if (!p) return f(e, r2.MISSING_MESSAGE, t.message, p);
                                        m = p
                                    }
                                    try {
                                        var g, b = iO(u, e);
                                        return i_(b, m, i ? (g = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, ej.isValidElement)(i) ? (0, ej.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, g[e] = t
                                        }), g) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: h,
                                            locale: o,
                                            timeZone: c
                                        })
                                    } catch (t) {
                                        return (0, tM._)(t, r1) ? (v = t.code, y = t.originalMessage) : (v = r2.FORMATTING_ERROR, y = t.message), f(e, v, y, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = h(e, t, n, r);
                                    return "string" != typeof i ? f(e, r2.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = h, p.markup = function(e, t, n, r) {
                                    return h(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (d) return s(l), a({
                                        error: l,
                                        key: e,
                                        namespace: u
                                    });
                                    try {
                                        return iL(o, l, e, u)
                                    } catch (t) {
                                        return f(e, r2.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return iL(o, l, e, u), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(e6(ez({}, e), {
                                messagesOrError: t
                            }))
                    }, [a, l, u, f, h, c, o, s, d]));
                    return (0, ej.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = iW(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (aw("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(iW(e), t)
                            },
                            has: function(e) {
                                return ab(e) && p.has(iW(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!ab(t)) return aw("TranslationKeyNotFound", e, String(t)), r;
                                var i = iW(t),
                                    a = p.has(i);
                                return a || aw("TranslationKeyNotFound", e, i), a ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!ab(t)) return aw("TranslationKeyNotFound", e, String(t)), null;
                                var i = iW(t);
                                if (!p.has(i)) return aw("TranslationKeyNotFound", e, i), null;
                                var a = iV(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == a && aw("TranslationMalformed", e, i), a
                            }
                        })
                    }, [p, e])
                },
                aI = ["Feature.GameLaunchGuestMode", "Common.VisitGame", "CommonUI.Controls", "Feature.ExperienceDetails", "Feature.DownloadLanding", "Feature.Build", "Feature.Friends"],
                aS = function() {
                    var e = tR(aI, 7),
                        t = e[0],
                        n = e[1],
                        r = e[2],
                        i = e[3],
                        a = e[4],
                        o = e[5],
                        l = e[6],
                        u = aE(t),
                        s = aE(n),
                        c = aE(r),
                        d = aE(i),
                        f = aE(a),
                        h = aE(o),
                        p = aE(l);
                    return (0, ej.useMemo)(function() {
                        var e = [p, h, f, d, c, s, u];
                        return function(t, n, r) {
                            var i = e.find(function(e) {
                                return e.has(t)
                            });
                            return i ? i.dynamic(t, n && Object.fromEntries(Object.entries(n).filter(function(e) {
                                return "string" == typeof e[1] || "number" == typeof e[1] || (0, tM._)(e[1], Date)
                            }))) : null != r ? r : ""
                        }
                    }, [u, s, c, d, f, h, p])
                },
                aP = function(e) {
                    var t = e.onButtonClick,
                        n = e.buttonWidth,
                        r = e.buttonClassName,
                        i = aS();
                    return (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)(rj, {
                            "data-testid": "play-action-needed-button",
                            variant: "Emphasis",
                            style: rW,
                            className: rd()(rV(void 0 === n ? rz : n), void 0 === r ? "game-play-button-action-needed-lg" : r),
                            onClick: t,
                            children: i(te.Unlock)
                        }), (0, rs.jsx)("div", {
                            id: "access-management-upsell-container-v1"
                        })]
                    })
                },
                ax = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.pageContext,
                        i = (0, ej.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), eJ(tn.PlayButtonUpsellExperienceApprovalTriggered), rr(t, tr.experienceApprovalUpsellName, e8.ContextualPlayabilityRequireParentApproval, r);
                            var n = nJ();
                            n ? n({
                                featureName: "CanApproveExperience",
                                namespace: to.accountManagement,
                                isAsyncCall: !1,
                                usePrologue: !0,
                                ampRecourseData: {
                                    universeId: t,
                                    experienceManagementAction: "Approve"
                                }
                            }).catch(function() {
                                eJ(tn.PlayButtonUpsellExperienceApprovalError)
                            }) : eJ(tn.PlayButtonUpsellExperienceApprovalError)
                        }, [t, r]);
                    return (0, rs.jsx)(aP, {
                        onButtonClick: i,
                        buttonClassName: n
                    })
                };
            ax.defaultProps = {
                buttonClassName: void 0
            };
            var aA = function(e) {
                    var t = e.buttonClassName,
                        n = e.buttonWidth;
                    return (0, rs.jsx)(rj, {
                        "data-testid": "play-button-loading",
                        variant: "Emphasis",
                        isLoading: !0,
                        "aria-label": "Loading",
                        style: rW,
                        className: rd()(rV(void 0 === n ? rz : n), void 0 === t ? "game-play-button-lg" : t)
                    })
                },
                aC = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                aT = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                ak = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        a = ts(e, ["variant", "size", "isCircular", "className"]);
                    return eF().createElement("button", ez({
                        type: "button",
                        className: rw("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", rE, aT[t], aC[n], r && "radius-circle", i)
                    }, a), eF().createElement(rI, null), eF().createElement(rx, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function a_(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function aO() {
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
                            return ez({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return ej.useMemo(function() {
                            return eG({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var aR = (null == (ev = globalThis) ? void 0 : ev.document) ? ej.useLayoutEffect : function() {},
                aN = ej[" useId ".trim().toString()] || function() {},
                aL = 0;

            function aB(e) {
                var t = tR(ej.useState(aN()), 2),
                    n = t[0],
                    r = t[1];
                return aR(function() {
                    e || r(function(e) {
                        return null != e ? e : String(aL++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function aU(e) {
                var t = ej.useRef(e);
                return ej.useEffect(function() {
                    t.current = e
                }), ej.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(tY(r)))
                    }
                }, [])
            }
            var aD = window.RadixUI["react-dismissable-layer"],
                aM = window.RadixUI["react-focus-scope"],
                aj = window.ReactDOM,
                aF = n.n(aj);

            function aH(e) {
                var t, n, r = (t = e, (n = ej.forwardRef(function(e, t) {
                        var n = e.children,
                            r = ts(e, ["children"]);
                        if (ej.isValidElement(n)) {
                            var i, a, o, l, u, s = (u = (l = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(e, t) {
                                    var n = ez({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            a.apply(void 0, tY(t)), i.apply(void 0, tY(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = ez({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                    }(r);
                                    return ez({}, e, n)
                                }(r, n.props);
                            return n.type !== ej.Fragment && (c.ref = t ? rC(t, s) : s), ej.cloneElement(n, c)
                        }
                        return ej.Children.count(n) > 1 ? ej.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = ej.forwardRef(function(e, t) {
                        var n = e.children,
                            i = ts(e, ["children"]),
                            a = ej.Children.toArray(n),
                            o = a.find(az);
                        if (o) {
                            var l = o.props.children,
                                u = a.map(function(e) {
                                    return e !== o ? e : ej.Children.count(l) > 1 ? ej.Children.only(null) : ej.isValidElement(l) ? l.props.children : null
                                });
                            return (0, rs.jsx)(r, e6(ez({}, i), {
                                ref: t,
                                children: ej.isValidElement(l) ? ej.cloneElement(l, void 0, u) : null
                            }))
                        }
                        return (0, rs.jsx)(r, e6(ez({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var aG = Symbol("radix.slottable");

            function az(e) {
                return ej.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === aG
            }
            var aV = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = aH("Primitive.".concat(t)),
                        r = ej.forwardRef(function(e, r) {
                            var i = e.asChild,
                                a = ts(e, ["asChild"]),
                                o = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, rs.jsx)(o, e6(ez({}, a), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), e6(ez({}, e), eG({}, t, r))
                }, {}),
                aW = ej.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        a = ts(e, ["container"]),
                        o = tR(ej.useState(!1), 2),
                        l = o[0],
                        u = o[1];
                    aR(function() {
                        return u(!0)
                    }, []);
                    var s = i || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return s ? aF().createPortal((0, rs.jsx)(aV.div, e6(ez({}, a), {
                        ref: t
                    })), s) : null
                });
            aW.displayName = "Portal";
            var aq = function(e) {
                var t, n, r, i, a, o, l, u, s, c, d, f, h, p, m, v, y, g = e.present,
                    b = e.children,
                    w = (t = g, a = (i = tR(ej.useState(), 2))[0], o = i[1], l = ej.useRef({}), u = ej.useRef(t), s = ej.useRef("none"), d = (c = tR((n = t ? "mounted" : "unmounted", r = {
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
                    }, ej.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], ej.useEffect(function() {
                        var e = aK(l.current);
                        s.current = "mounted" === d ? e : "none"
                    }, [d]), aR(function() {
                        var e = l.current,
                            n = u.current;
                        if (n !== t) {
                            var r = s.current,
                                i = aK(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), u.current = t
                        }
                    }, [t, f]), aR(function() {
                        if (a) {
                            var e, t, n = null != (e = a.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = aK(l.current).includes(e.animationName);
                                    if (e.target === a && r && (f("ANIMATION_END"), !u.current)) {
                                        var i = a.style.animationFillMode;
                                        a.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === a.style.animationFillMode && (a.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === a && (s.current = aK(l.current))
                                };
                            return a.addEventListener("animationstart", i), a.addEventListener("animationcancel", r), a.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), a.removeEventListener("animationstart", i), a.removeEventListener("animationcancel", r), a.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [a, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: ej.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), o(e)
                        }, [])
                    }),
                    E = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : ej.Children.only(b),
                    I = rT(w.ref, (y = (v = null == (p = Object.getOwnPropertyDescriptor((h = E).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (y = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || w.isPresent ? ej.cloneElement(E, {
                    ref: I
                }) : null
            };

            function aK(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aq.displayName = "Presence";
            var aZ = window.RadixUI["react-focus-guards"],
                aY = function() {
                    return (aY = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function aJ(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var aX = "right-scroll-bar-position",
                a$ = "width-before-scroll-bar";

            function aQ(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var a0 = "u" > typeof window ? ej.useLayoutEffect : ej.useEffect,
                a1 = new WeakMap,
                a2 = (void 0 === b && (b = {}), (void 0 === w && (w = function(e) {
                    return e
                }), E = [], I = !1, S = {
                    read: function() {
                        if (I) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return E.length ? E[E.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = w(e, I);
                        return E.push(t),
                            function() {
                                E = E.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (I = !0; E.length;) {
                            var t = E;
                            E = [], t.forEach(e)
                        }
                        E = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return E
                            }
                        }
                    },
                    assignMedium: function(e) {
                        I = !0;
                        var t = [];
                        if (E.length) {
                            var n = E;
                            E = [], n.forEach(e), t = E
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), E = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), E
                            }
                        }
                    }
                }).options = aY({
                    async: !0,
                    ssr: !1
                }, b), S),
                a3 = function() {},
                a5 = ej.forwardRef(function(e, t) {
                    var n, r, i, a, o = ej.useRef(null),
                        l = ej.useState({
                            onScrollCapture: a3,
                            onWheelCapture: a3,
                            onTouchMoveCapture: a3
                        }),
                        u = l[0],
                        s = l[1],
                        c = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        h = e.removeScrollBar,
                        p = e.enabled,
                        m = e.shards,
                        v = e.sideCar,
                        y = e.noRelative,
                        g = e.noIsolation,
                        b = e.inert,
                        w = e.allowPinchZoom,
                        E = e.as,
                        I = e.gapMode,
                        S = aJ(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        P = (n = [o, t], r = function(e) {
                            return n.forEach(function(t) {
                                return aQ(t, e)
                            })
                        }, (i = (0, ej.useState)(function() {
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
                        })[0]).callback = r, a = i.facade, a0(function() {
                            var e = a1.get(a);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = a.current;
                                t.forEach(function(e) {
                                    r.has(e) || aQ(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || aQ(e, i)
                                })
                            }
                            a1.set(a, n)
                        }, [n]), a),
                        x = aY(aY({}, S), u);
                    return ej.createElement(ej.Fragment, null, p && ej.createElement(v, {
                        sideCar: a2,
                        removeScrollBar: h,
                        shards: m,
                        noRelative: y,
                        noIsolation: g,
                        inert: b,
                        setCallbacks: s,
                        allowPinchZoom: !!w,
                        lockRef: o,
                        gapMode: I
                    }), c ? ej.cloneElement(ej.Children.only(d), aY(aY({}, x), {
                        ref: P
                    })) : ej.createElement(void 0 === E ? "div" : E, aY({}, x, {
                        className: f,
                        ref: P
                    }), d))
                });
            a5.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, a5.classNames = {
                fullWidth: a$,
                zeroRight: aX
            };
            var a4 = function(e) {
                var t = e.sideCar,
                    n = aJ(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return ej.createElement(r, aY({}, n))
            };
            a4.isSideCarExport = !0;
            var a6 = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = ey || n.nc;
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
                a8 = function() {
                    var e = a6();
                    return function(t, n) {
                        ej.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                a7 = function() {
                    var e = a8();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                a9 = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                oe = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                ot = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [oe(n), oe(r), oe(i)]
                },
                on = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return a9;
                    var t = ot(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                or = a7(),
                oi = "data-scroll-locked",
                oa = function(e, t, n, r) {
                    var i = e.left,
                        a = e.top,
                        o = e.right,
                        l = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(l, "px ").concat(r, ";\n  }\n  body[").concat(oi, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(a, "px;\n    padding-right: ").concat(o, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(l, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(l, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(aX, " {\n    right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(a$, " {\n    margin-right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(aX, " .").concat(aX, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(a$, " .").concat(a$, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(oi, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(l, "px;\n  }\n")
                },
                oo = function() {
                    var e = parseInt(document.body.getAttribute(oi) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                ol = function() {
                    ej.useEffect(function() {
                        return document.body.setAttribute(oi, (oo() + 1).toString()),
                            function() {
                                var e = oo() - 1;
                                e <= 0 ? document.body.removeAttribute(oi) : document.body.setAttribute(oi, e.toString())
                            }
                    }, [])
                },
                ou = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    ol();
                    var a = ej.useMemo(function() {
                        return on(i)
                    }, [i]);
                    return ej.createElement(or, {
                        styles: oa(a, !t, i, n ? "" : "!important")
                    })
                },
                os = !1;
            if ("u" > typeof window) try {
                var oc = Object.defineProperty({}, "passive", {
                    get: function() {
                        return os = !0, !0
                    }
                });
                window.addEventListener("test", oc, oc), window.removeEventListener("test", oc, oc)
            } catch (e) {
                os = !1
            }
            var od = !!os && {
                    passive: !1
                },
                of = function(e, t) {
                    if (!(0, tM._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                oh = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, tM._)(r, ShadowRoot) && (r = r.host), op(e, r)) {
                            var i = om(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                op = function(e, t) {
                    return "v" === e ? of(t, "overflowY") : of(t, "overflowX")
                },
                om = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                ov = function(e, t, n, r, i) {
                    var a, o = (a = window.getComputedStyle(t).direction, "h" === e && "rtl" === a ? -1 : 1),
                        l = o * r,
                        u = n.target,
                        s = t.contains(u),
                        c = !1,
                        d = l > 0,
                        f = 0,
                        h = 0;
                    do {
                        if (!u) break;
                        var p = om(e, u),
                            m = p[0],
                            v = p[1] - p[2] - o * m;
                        (m || v) && op(e, u) && (f += v, h += m);
                        var y = u.parentNode;
                        u = y && y.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? y.host : y
                    } while (!s && u !== document.body || s && (t.contains(u) || t === u));
                    return d && (i && 1 > Math.abs(f) || !i && l > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -l > h) && (c = !0), c
                },
                oy = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                og = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                ob = function(e) {
                    return e && "current" in e ? e.current : e
                },
                ow = 0,
                oE = [],
                oI = (P = function(e) {
                    var t = ej.useRef([]),
                        n = ej.useRef([0, 0]),
                        r = ej.useRef(),
                        i = ej.useState(ow++)[0],
                        a = ej.useState(a7)[0],
                        o = ej.useRef(e);
                    ej.useEffect(function() {
                        o.current = e
                    }, [e]), ej.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, a = t.length; i < a; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(ob), !0).filter(Boolean);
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
                    var l = ej.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !o.current.allowPinchZoom;
                            var i, a = oy(e),
                                l = n.current,
                                u = "deltaX" in e ? e.deltaX : l[0] - a[0],
                                s = "deltaY" in e ? e.deltaY : l[1] - a[1],
                                c = e.target,
                                d = Math.abs(u) > Math.abs(s) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === c.type) return !1;
                            var f = oh(d, c);
                            if (!f) return !0;
                            if (f ? i = d : (i = "v" === d ? "h" : "v", f = oh(d, c)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (u || s) && (r.current = i), !i) return !0;
                            var h = r.current || i;
                            return ov(h, t, e, "h" === h ? u : s, !0)
                        }, []),
                        u = ej.useCallback(function(e) {
                            if (oE.length && oE[oE.length - 1] === a) {
                                var n = "deltaY" in e ? og(e) : oy(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (o.current.shards || []).map(ob).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? l(e, i[0]) : !o.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        s = ej.useCallback(function(e, n, r, i) {
                            var a = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, tM._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(a), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== a
                                })
                            }, 1)
                        }, []),
                        c = ej.useCallback(function(e) {
                            n.current = oy(e), r.current = void 0
                        }, []),
                        d = ej.useCallback(function(t) {
                            s(t.type, og(t), t.target, l(t, e.lockRef.current))
                        }, []),
                        f = ej.useCallback(function(t) {
                            s(t.type, oy(t), t.target, l(t, e.lockRef.current))
                        }, []);
                    ej.useEffect(function() {
                        return oE.push(a), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", u, od), document.addEventListener("touchmove", u, od), document.addEventListener("touchstart", c, od),
                            function() {
                                oE = oE.filter(function(e) {
                                    return e !== a
                                }), document.removeEventListener("wheel", u, od), document.removeEventListener("touchmove", u, od), document.removeEventListener("touchstart", c, od)
                            }
                    }, []);
                    var h = e.removeScrollBar,
                        p = e.inert;
                    return ej.createElement(ej.Fragment, null, p ? ej.createElement(a, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, h ? ej.createElement(ou, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, a2.useMedium(P), a4),
                oS = ej.forwardRef(function(e, t) {
                    return ej.createElement(a5, aY({}, e, {
                        ref: t,
                        sideCar: oI
                    }))
                });
            oS.classNames = a5.classNames;
            var oP = new WeakMap,
                ox = new WeakMap,
                oA = {},
                oC = 0,
                oT = function(e) {
                    return e && (e.host || oT(e.parentNode))
                },
                ok = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = oT(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    oA[n] || (oA[n] = new WeakMap);
                    var a = oA[n],
                        o = [],
                        l = new Set,
                        u = new Set(i),
                        s = function(e) {
                            !e || l.has(e) || (l.add(e), s(e.parentNode))
                        };
                    i.forEach(s);
                    var c = function(e) {
                        !e || u.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (l.has(e)) c(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    u = (oP.get(e) || 0) + 1,
                                    s = (a.get(e) || 0) + 1;
                                oP.set(e, u), a.set(e, s), o.push(e), 1 === u && i && ox.set(e, !0), 1 === s && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return c(t), l.clear(), oC++,
                        function() {
                            o.forEach(function(e) {
                                var t = oP.get(e) - 1,
                                    i = a.get(e) - 1;
                                oP.set(e, t), a.set(e, i), t || (ox.has(e) || e.removeAttribute(r), ox.delete(e)), i || e.removeAttribute(n)
                            }), --oC || (oP = new WeakMap, oP = new WeakMap, ox = new WeakMap, oA = {})
                        }
                },
                o_ = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), ok(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                oO = "Dialog",
                oR = tR(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return ej.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return ej.useMemo(function() {
                                    return eG({}, "__scope".concat(e), e6(ez({}, n), eG({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = ej.createContext(r),
                            a = n.length;
                        n = tY(n).concat([r]);
                        var o = function(t) {
                            var n, r = t.scope,
                                o = t.children,
                                l = ts(t, ["scope", "children"]),
                                u = (null == r || null == (n = r[e]) ? void 0 : n[a]) || i,
                                s = ej.useMemo(function() {
                                    return l
                                }, Object.values(l));
                            return (0, rs.jsx)(u.Provider, {
                                value: s,
                                children: o
                            })
                        };
                        return o.displayName = t + "Provider", [o, function(n, o) {
                            var l, u = (null == o || null == (l = o[e]) ? void 0 : l[a]) || i,
                                s = ej.useContext(u);
                            if (s) return s;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, aO.apply(void 0, [r].concat(tY(t)))]
                }(oO), 2),
                oN = oR[0];
            oR[1];
            var oL = tR(oN(oO), 2),
                oB = oL[0],
                oU = oL[1],
                oD = function(e) {
                    var t, n, r, i, a, o, l, u, s, c, d, f, h, p, m, v, y, g = e.__scopeDialog,
                        b = e.children,
                        w = e.open,
                        E = e.defaultOpen,
                        I = e.onOpenChange,
                        S = e.modal,
                        P = ej.useRef(null),
                        x = ej.useRef(null),
                        A = tR((s = (u = {
                            prop: w,
                            defaultProp: E,
                            onChange: I
                        }).prop, h = (f = tR((n = (t = {
                            defaultProp: u.defaultProp,
                            onChange: d = void 0 === (c = u.onChange) ? function() {} : c
                        }).defaultProp, r = t.onChange, a = tR(i = ej.useState(n), 1)[0], o = ej.useRef(a), l = aU(r), ej.useEffect(function() {
                            o.current !== a && (l(a), o.current = a)
                        }, [a, o, l]), i), 2))[0], p = f[1], v = (m = void 0 !== s) ? s : h, y = aU(d), [v, ej.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(s) : e;
                                t !== s && y(t)
                            } else p(e)
                        }, [m, s, p, y])]), 2),
                        C = A[0],
                        T = A[1];
                    return (0, rs.jsx)(oB, {
                        scope: g,
                        triggerRef: P,
                        contentRef: x,
                        contentId: aB(),
                        titleId: aB(),
                        descriptionId: aB(),
                        open: void 0 !== C && C,
                        onOpenChange: T,
                        onOpenToggle: ej.useCallback(function() {
                            return T(function(e) {
                                return !e
                            })
                        }, [T]),
                        modal: void 0 === S || S,
                        children: b
                    })
                };
            oD.displayName = oO;
            var oM = "DialogTrigger";
            ej.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ts(e, ["__scopeDialog"]),
                    i = oU(oM, n),
                    a = rT(t, i.triggerRef);
                return (0, rs.jsx)(aV.button, e6(ez({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": o5(i.open)
                }, r), {
                    ref: a,
                    onClick: a_(e.onClick, i.onOpenToggle)
                }))
            }).displayName = oM;
            var oj = "DialogPortal",
                oF = tR(oN(oj, {
                    forceMount: void 0
                }), 2),
                oH = oF[0],
                oG = oF[1],
                oz = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        a = oU(oj, t);
                    return (0, rs.jsx)(oH, {
                        scope: t,
                        forceMount: n,
                        children: ej.Children.map(r, function(e) {
                            return (0, rs.jsx)(aq, {
                                present: n || a.open,
                                children: (0, rs.jsx)(aW, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            oz.displayName = oj;
            var oV = "DialogOverlay",
                oW = ej.forwardRef(function(e, t) {
                    var n = oG(oV, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = ts(e, ["forceMount"]),
                        o = oU(oV, e.__scopeDialog);
                    return o.modal ? (0, rs.jsx)(aq, {
                        present: i || o.open,
                        children: (0, rs.jsx)(oK, e6(ez({}, a), {
                            ref: t
                        }))
                    }) : null
                });
            oW.displayName = oV;
            var oq = aH("DialogOverlay.RemoveScroll"),
                oK = ej.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ts(e, ["__scopeDialog"]),
                        i = oU(oV, n);
                    return (0, rs.jsx)(oS, {
                        as: oq,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, rs.jsx)(aV.div, e6(ez({
                            "data-state": o5(i.open)
                        }, r), {
                            ref: t,
                            style: ez({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                oZ = "DialogContent",
                oY = ej.forwardRef(function(e, t) {
                    var n = oG(oZ, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        a = ts(e, ["forceMount"]),
                        o = oU(oZ, e.__scopeDialog);
                    return (0, rs.jsx)(aq, {
                        present: i || o.open,
                        children: o.modal ? (0, rs.jsx)(oJ, e6(ez({}, a), {
                            ref: t
                        })) : (0, rs.jsx)(oX, e6(ez({}, a), {
                            ref: t
                        }))
                    })
                });
            oY.displayName = oZ;
            var oJ = ej.forwardRef(function(e, t) {
                    var n = oU(oZ, e.__scopeDialog),
                        r = ej.useRef(null),
                        i = rT(t, n.contentRef, r);
                    return ej.useEffect(function() {
                        var e = r.current;
                        if (e) return o_(e)
                    }, []), (0, rs.jsx)(o$, e6(ez({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: a_(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: a_(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: a_(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                oX = ej.forwardRef(function(e, t) {
                    var n = oU(oZ, e.__scopeDialog),
                        r = ej.useRef(!1),
                        i = ej.useRef(!1);
                    return (0, rs.jsx)(o$, e6(ez({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var a, o;
                            null == (a = e.onCloseAutoFocus) || a.call(e, t), t.defaultPrevented || (r.current || null == (o = n.triggerRef.current) || o.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (a = e.onInteractOutside) || a.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var a, o, l = t.target;
                            (null == (o = n.triggerRef.current) ? void 0 : o.contains(l)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                o$ = ej.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        a = e.onCloseAutoFocus,
                        o = ts(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        l = oU(oZ, n),
                        u = ej.useRef(null),
                        s = rT(t, u);
                    return (0, aZ.useFocusGuards)(), (0, rs.jsxs)(rs.Fragment, {
                        children: [(0, rs.jsx)(aM.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: a,
                            children: (0, rs.jsx)(aD.DismissableLayer, e6(ez({
                                role: "dialog",
                                id: l.contentId,
                                "aria-describedby": l.descriptionId,
                                "aria-labelledby": l.titleId,
                                "data-state": o5(l.open)
                            }, o), {
                                ref: s,
                                onDismiss: function() {
                                    return l.onOpenChange(!1)
                                }
                            }))
                        }), (0, rs.jsxs)(rs.Fragment, {
                            children: [(0, rs.jsx)(o7, {
                                titleId: l.titleId
                            }), (0, rs.jsx)(o9, {
                                contentRef: u,
                                descriptionId: l.descriptionId
                            })]
                        })]
                    })
                }),
                oQ = "DialogTitle",
                o0 = ej.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ts(e, ["__scopeDialog"]),
                        i = oU(oQ, n);
                    return (0, rs.jsx)(aV.h2, e6(ez({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            o0.displayName = oQ;
            var o1 = "DialogDescription";
            ej.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = ts(e, ["__scopeDialog"]),
                    i = oU(o1, n);
                return (0, rs.jsx)(aV.p, e6(ez({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = o1;
            var o2 = "DialogClose",
                o3 = ej.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = ts(e, ["__scopeDialog"]),
                        i = oU(o2, n);
                    return (0, rs.jsx)(aV.button, e6(ez({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: a_(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function o5(e) {
                return e ? "open" : "closed"
            }
            o3.displayName = o2;
            var o4 = "DialogTitleWarning",
                o6 = tR((x = {
                    contentName: oZ,
                    titleName: oQ,
                    docsSlug: "dialog"
                }, A = ej.createContext(x), (C = function(e) {
                    var t = e.children,
                        n = ts(e, ["children"]),
                        r = ej.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, rs.jsx)(A.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = o4 + "Provider", [C, function(e) {
                    var t = ej.useContext(A);
                    if (t) return t;
                    if (void 0 !== x) return x;
                    throw Error("`".concat(e, "` must be used within `").concat(o4, "`"))
                }]), 2),
                o8 = (o6[0], o6[1]),
                o7 = function(e) {
                    var t = e.titleId,
                        n = o8(o4),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return ej.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                o9 = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = o8("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return ej.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                le = Symbol("radix.slottable");

            function lt(e) {
                return ej.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === le
            }
            var ln = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, a, o, l = (n = i = "Primitive.".concat(t), (r = ej.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ts(e, ["children"]);
                            if (ej.isValidElement(n)) {
                                var i, a, o, l, u, s = (u = (l = null == (a = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (o = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    c = function(e, t) {
                                        var n = ez({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                a = t[r];
                                            /^on[A-Z]/.test(r) ? i && a ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = a.apply(void 0, tY(t));
                                                return i.apply(void 0, tY(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = ez({}, i, a) : "className" === r && (n[r] = [i, a].filter(Boolean).join(" "))
                                        }(r);
                                        return ez({}, e, n)
                                    }(r, n.props);
                                return n.type !== ej.Fragment && (c.ref = t ? rC(t, s) : s), ej.cloneElement(n, c)
                            }
                            return ej.Children.count(n) > 1 ? ej.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), a = r, (o = ej.forwardRef(function(e, t) {
                            var n = e.children,
                                r = ts(e, ["children"]),
                                i = ej.Children.toArray(n),
                                o = i.find(lt);
                            if (o) {
                                var l = o.props.children,
                                    u = i.map(function(e) {
                                        return e !== o ? e : ej.Children.count(l) > 1 ? ej.Children.only(null) : ej.isValidElement(l) ? l.props.children : null
                                    });
                                return (0, rs.jsx)(a, e6(ez({}, r), {
                                    ref: t,
                                    children: ej.isValidElement(l) ? ej.cloneElement(l, void 0, u) : null
                                }))
                            }
                            return (0, rs.jsx)(a, e6(ez({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), o),
                        u = ej.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = ts(e, ["asChild"]),
                                a = r ? l : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, rs.jsx)(a, e6(ez({}, i), {
                                ref: n
                            }))
                        });
                    return u.displayName = "Primitive.".concat(t), e6(ez({}, e), eG({}, t, u))
                }, {}),
                lr = Object.freeze({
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
                li = ej.forwardRef(function(e, t) {
                    return (0, rs.jsx)(ln.span, e6(ez({}, e), {
                        ref: t,
                        style: ez({}, lr, e.style)
                    }))
                });
            li.displayName = "VisuallyHidden";
            var la = (0, ej.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                lo = function() {
                    var e = (0, ej.useContext)(la);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                ll = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                lu = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                ls = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                lc = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        a = e.type,
                        o = void 0 === a ? "Default" : a,
                        l = e.isModal,
                        u = e.hasCloseAffordance,
                        s = e.closeLabel,
                        c = e.hasMarginTop,
                        d = void 0 === c || c,
                        f = e.hasMarginBottom,
                        h = void 0 === f || f,
                        p = e.hasDescription,
                        m = void 0 !== p && p,
                        v = e.experimentalDisablePointerEventsStylingOnBody,
                        y = void 0 !== v && v,
                        g = (0, ej.useMemo)(function() {
                            return {
                                size: i,
                                isModal: l,
                                type: o,
                                hasCloseAffordance: u,
                                closeLabel: s,
                                hasMarginTop: d,
                                hasMarginBottom: h,
                                hasDescription: m
                            }
                        }, [i, l, o, u, s, d, h, m]);
                    return (0, ej.useEffect)(function() {
                        y && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [y, t]), eF().createElement(la.Provider, {
                        value: g
                    }, eF().createElement(oD, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            lc.displayName = "Dialog";
            var ld = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    a = e.overlayStyle,
                    o = e.onOpenAutoFocus,
                    l = ts(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    u = lo(),
                    s = u.size,
                    c = u.isModal,
                    d = u.hasCloseAffordance,
                    f = u.closeLabel,
                    h = u.hasDescription,
                    p = rw("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
                    m = rw("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return eF().createElement(oz, null, eF().createElement(oW, {
                    className: p,
                    style: a
                }, eF().createElement(oY, ez({
                    className: m,
                    "data-size": s,
                    style: r,
                    onOpenAutoFocus: o
                }, !h && {
                    "aria-describedby": void 0
                }, l), d && eF().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, eF().createElement(o3, {
                    asChild: !0
                }, eF().createElement(ak, {
                    variant: "OverMedia",
                    size: s,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            ld.displayName = "DialogContent";
            var lf = function(e) {
                var t = e.children,
                    n = e.className,
                    r = ts(e, ["children", "className"]),
                    i = lo(),
                    a = i.size,
                    o = i.hasMarginTop,
                    l = i.hasMarginBottom,
                    u = rw(ll[a], o && lu[a], l && ls[a], n);
                return eF().createElement("div", ez({
                    className: u
                }, r), t)
            };
            lf.displayName = "DialogBody";
            var lh = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = ts(e, ["children", "className", "hidden"]),
                    a = eF().createElement(o0, ez({
                        className: n
                    }, i), t);
                return r ? eF().createElement(li, null, a) : a
            };
            lh.displayName = "DialogTitle";
            var lp = function(e) {
                var t = e.children,
                    n = e.className,
                    r = ts(e, ["children", "className"]),
                    i = lo().size,
                    a = rw(ll[i], ls[i], n);
                return eF().createElement("div", ez({
                    className: a
                }, r), t)
            }; /*! @license DOMPurify 3.4.17 | (c) Cure53 and other contributors | Released under the Apache license 2.0 and Mozilla Public License 2.0 | github.com/cure53/DOMPurify/blob/3.4.17/LICENSE */
            function lm(e, t) {
                this.v = e, this.k = t
            }

            function lv(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function ly(e) {
                var t, n;

                function r(t, n) {
                    try {
                        var a = e[t](n),
                            o = a.value,
                            l = (0, tM._)(o, lm);
                        Promise.resolve(l ? o.v : o).then(function(n) {
                            if (l) {
                                var u = "return" === t && o.k ? t : "next";
                                if (!o.k || n.done) return r(u, n);
                                n = e[u](n).value
                            }
                            i(!!a.done, n)
                        }, function(e) {
                            r("throw", e)
                        })
                    } catch (e) {
                        i(2, e)
                    }
                }

                function i(e, i) {
                    2 === e ? t.reject(i) : t.resolve({
                        value: i,
                        done: e
                    }), (t = t.next) ? r(t.key, t.arg) : n = null
                }
                this._invoke = function(e, i) {
                    return new Promise(function(a, o) {
                        var l = {
                            key: e,
                            arg: i,
                            resolve: a,
                            reject: o,
                            next: null
                        };
                        n ? n = n.next = l : (t = n = l, r(e, i))
                    })
                }, "function" != typeof e.return && (this.return = void 0)
            }
            lp.displayName = "DialogFooter", ly.prototype["function" == typeof Symbol && Symbol.asyncIterator || "@@asyncIterator"] = function() {
                return this
            }, ly.prototype.next = function(e) {
                return this._invoke("next", e)
            }, ly.prototype.throw = function(e) {
                return this._invoke("throw", e)
            }, ly.prototype.return = function(e) {
                return this._invoke("return", e)
            };
            var lg = Object.entries,
                lb = Object.setPrototypeOf,
                lw = Object.isFrozen,
                lE = Object.getPrototypeOf,
                lI = Object.getOwnPropertyDescriptor,
                lS = Object.freeze,
                lP = Object.seal,
                lx = Object.create,
                lA = "u" > typeof Reflect && Reflect,
                lC = lA.apply,
                lT = lA.construct;
            lS || (lS = function(e) {
                return e
            }), lP || (lP = function(e) {
                return e
            }), lC || (lC = function(e, t) {
                for (var n = arguments.length, r = Array(n > 2 ? n - 2 : 0), i = 2; i < n; i++) r[i - 2] = arguments[i];
                return e.apply(t, r)
            }), lT || (lT = function(e) {
                for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; r < t; r++) n[r - 1] = arguments[r];
                return tG(e, tY(n))
            });
            var lk = lQ(Array.prototype.forEach);
            Array.prototype.indexOf;
            var l_ = lQ(Array.prototype.lastIndexOf),
                lO = lQ(Array.prototype.pop),
                lR = lQ(Array.prototype.push),
                lN = lQ(Array.prototype.slice),
                lL = lQ(Array.prototype.splice),
                lB = Array.isArray,
                lU = l0(Set),
                lD = lQ(Set.prototype.add),
                lM = lQ(Set.prototype.has),
                lj = lQ(String.prototype.toLowerCase),
                lF = lQ(String.prototype.toString),
                lH = lQ(String.prototype.match),
                lG = lQ(String.prototype.replace),
                lz = lQ(String.prototype.indexOf),
                lV = lQ(String.prototype.trim),
                lW = lQ(Number.prototype.toString),
                lq = lQ(Boolean.prototype.toString),
                lK = "u" < typeof BigInt ? null : lQ(BigInt.prototype.toString),
                lZ = "u" < typeof Symbol ? null : lQ(Symbol.prototype.toString),
                lY = lQ(Object.prototype.hasOwnProperty),
                lJ = lQ(Object.prototype.toString),
                lX = lQ(RegExp.prototype.test),
                l$ = l0(TypeError);

            function lQ(e) {
                return function(t) {
                    (0, tM._)(t, RegExp) && (t.lastIndex = 0);
                    for (var n = arguments.length, r = Array(n > 1 ? n - 1 : 0), i = 1; i < n; i++) r[i - 1] = arguments[i];
                    return lC(e, t, r)
                }
            }

            function l0(e) {
                return function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return lT(e, n)
                }
            }

            function l1(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : lj;
                if (lb && lb(e, null), !lB(t)) return e;
                for (var r = t.length; r--;) {
                    var i = t[r];
                    if ("string" == typeof i) {
                        var a = n(i);
                        a !== i && (lw(t) || (t[r] = a), i = a)
                    }
                    e[i] = !0
                }
                return e
            }

            function l2(e) {
                var t = lx(null),
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var a, o = lg(e)[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                        var l, u = (l = a.value, function(e) {
                                if (Array.isArray(e)) return e
                            }(l) || function(e) {
                                var t = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                                if (null != t) {
                                    var n, r, i, a, o = [],
                                        l = !0,
                                        u = !1;
                                    try {
                                        i = (t = t.call(e)).next, !1;
                                        for (; !(l = (n = i.call(t)).done) && (o.push(n.value), 2 !== o.length); l = !0);
                                    } catch (e) {
                                        u = !0, r = e
                                    } finally {
                                        try {
                                            if (!l && null != t.return && (a = t.return(), Object(a) !== a)) return
                                        } finally {
                                            if (u) throw r
                                        }
                                    }
                                    return o
                                }
                            }(l) || function(e) {
                                if (e) {
                                    if ("string" == typeof e) return lv(e, 2);
                                    var t = ({}).toString.call(e).slice(8, -1);
                                    return "Object" === t && e.constructor && (t = e.constructor.name), "Map" === t || "Set" === t ? Array.from(e) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? lv(e, 2) : void 0
                                }
                            }(l) || function() {
                                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                            }()),
                            s = u[0],
                            c = u[1];
                        lY(e, s) && (lB(c) ? t[s] = function(e) {
                            for (var t = 0; t < e.length; t++) lY(e, t) || (e[t] = null);
                            return e
                        }(c) : c && (void 0 === c ? "undefined" : (0, tU._)(c)) === "object" && c.constructor === Object ? t[s] = l2(c) : t[s] = c)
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
            }

            function l3(e, t) {
                for (; null !== e;) {
                    var n = lI(e, t);
                    if (n) {
                        if (n.get) return lQ(n.get);
                        if ("function" == typeof n.value) return lQ(n.value)
                    }
                    e = lE(e)
                }
                return function() {
                    return null
                }
            }
            var l5 = lS(["a", "abbr", "acronym", "address", "area", "article", "aside", "audio", "b", "bdi", "bdo", "big", "blink", "blockquote", "body", "br", "button", "canvas", "caption", "center", "cite", "code", "col", "colgroup", "content", "data", "datalist", "dd", "decorator", "del", "details", "dfn", "dialog", "dir", "div", "dl", "dt", "element", "em", "fieldset", "figcaption", "figure", "font", "footer", "form", "h1", "h2", "h3", "h4", "h5", "h6", "head", "header", "hgroup", "hr", "html", "i", "img", "input", "ins", "kbd", "label", "legend", "li", "main", "map", "mark", "marquee", "menu", "menuitem", "meter", "nav", "nobr", "ol", "optgroup", "option", "output", "p", "picture", "pre", "progress", "q", "rp", "rt", "ruby", "s", "samp", "search", "section", "select", "shadow", "slot", "small", "source", "spacer", "span", "strike", "strong", "style", "sub", "summary", "sup", "table", "tbody", "td", "template", "textarea", "tfoot", "th", "thead", "time", "tr", "track", "tt", "u", "ul", "var", "video", "wbr"]),
                l4 = lS(["svg", "a", "altglyph", "altglyphdef", "altglyphitem", "animatecolor", "animatemotion", "animatetransform", "circle", "clippath", "defs", "desc", "ellipse", "enterkeyhint", "exportparts", "filter", "font", "g", "glyph", "glyphref", "hkern", "image", "inputmode", "line", "lineargradient", "marker", "mask", "metadata", "mpath", "part", "path", "pattern", "polygon", "polyline", "radialgradient", "rect", "stop", "style", "switch", "symbol", "text", "textpath", "title", "tref", "tspan", "view", "vkern"]),
                l6 = lS(["feBlend", "feColorMatrix", "feComponentTransfer", "feComposite", "feConvolveMatrix", "feDiffuseLighting", "feDisplacementMap", "feDistantLight", "feDropShadow", "feFlood", "feFuncA", "feFuncB", "feFuncG", "feFuncR", "feGaussianBlur", "feImage", "feMerge", "feMergeNode", "feMorphology", "feOffset", "fePointLight", "feSpecularLighting", "feSpotLight", "feTile", "feTurbulence"]),
                l8 = lS(["animate", "color-profile", "cursor", "discard", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "foreignobject", "hatch", "hatchpath", "mesh", "meshgradient", "meshpatch", "meshrow", "missing-glyph", "script", "set", "solidcolor", "unknown", "use"]),
                l7 = lS(["math", "menclose", "merror", "mfenced", "mfrac", "mglyph", "mi", "mlabeledtr", "mmultiscripts", "mn", "mo", "mover", "mpadded", "mphantom", "mroot", "mrow", "ms", "mspace", "msqrt", "mstyle", "msub", "msup", "msubsup", "mtable", "mtd", "mtext", "mtr", "munder", "munderover", "mprescripts"]),
                l9 = lS(["maction", "maligngroup", "malignmark", "mlongdiv", "mscarries", "mscarry", "msgroup", "mstack", "msline", "msrow", "semantics", "annotation", "annotation-xml", "mprescripts", "none"]),
                ue = lS(["#text"]),
                ut = lS(["accept", "action", "align", "alt", "autocapitalize", "autocomplete", "autopictureinpicture", "autoplay", "background", "bgcolor", "border", "capture", "cellpadding", "cellspacing", "checked", "cite", "class", "clear", "color", "cols", "colspan", "command", "commandfor", "controls", "controlslist", "coords", "crossorigin", "datetime", "decoding", "default", "dir", "disabled", "disablepictureinpicture", "disableremoteplayback", "download", "draggable", "enctype", "enterkeyhint", "exportparts", "face", "for", "headers", "height", "hidden", "high", "href", "hreflang", "id", "inert", "inputmode", "integrity", "ismap", "kind", "label", "lang", "list", "loading", "loop", "low", "max", "maxlength", "media", "method", "min", "minlength", "multiple", "muted", "name", "nonce", "noshade", "novalidate", "nowrap", "open", "optimum", "part", "pattern", "placeholder", "playsinline", "popover", "popovertarget", "popovertargetaction", "poster", "preload", "pubdate", "radiogroup", "readonly", "rel", "required", "rev", "reversed", "role", "rows", "rowspan", "spellcheck", "scope", "selected", "shape", "size", "sizes", "slot", "span", "srclang", "start", "src", "srcset", "step", "style", "summary", "tabindex", "title", "translate", "type", "usemap", "valign", "value", "width", "wrap", "xmlns"]),
                un = lS(["accent-height", "accumulate", "additive", "alignment-baseline", "amplitude", "ascent", "attributename", "attributetype", "azimuth", "basefrequency", "baseline-shift", "begin", "bias", "by", "class", "clip", "clippathunits", "clip-path", "clip-rule", "color", "color-interpolation", "color-interpolation-filters", "color-profile", "color-rendering", "cx", "cy", "d", "dx", "dy", "diffuseconstant", "direction", "display", "divisor", "dominant-baseline", "dur", "edgemode", "elevation", "end", "exponent", "fill", "fill-opacity", "fill-rule", "filter", "filterunits", "flood-color", "flood-opacity", "font-family", "font-size", "font-size-adjust", "font-stretch", "font-style", "font-variant", "font-weight", "fx", "fy", "g1", "g2", "glyph-name", "glyphref", "gradientunits", "gradienttransform", "height", "href", "id", "image-rendering", "in", "in2", "intercept", "k", "k1", "k2", "k3", "k4", "kerning", "keypoints", "keysplines", "keytimes", "lang", "lengthadjust", "letter-spacing", "kernelmatrix", "kernelunitlength", "lighting-color", "local", "marker-end", "marker-mid", "marker-start", "markerheight", "markerunits", "markerwidth", "maskcontentunits", "maskunits", "max", "mask", "mask-type", "media", "method", "mode", "min", "name", "numoctaves", "offset", "operator", "opacity", "order", "orient", "orientation", "origin", "overflow", "paint-order", "path", "pathlength", "patterncontentunits", "patterntransform", "patternunits", "pointer-events", "points", "preservealpha", "preserveaspectratio", "primitiveunits", "r", "rx", "ry", "radius", "refx", "refy", "repeatcount", "repeatdur", "restart", "result", "rotate", "scale", "seed", "shape-rendering", "slope", "specularconstant", "specularexponent", "spreadmethod", "startoffset", "stddeviation", "stitchtiles", "stop-color", "stop-opacity", "stroke-dasharray", "stroke-dashoffset", "stroke-linecap", "stroke-linejoin", "stroke-miterlimit", "stroke-opacity", "stroke", "stroke-width", "style", "surfacescale", "systemlanguage", "tabindex", "tablevalues", "targetx", "targety", "transform", "transform-origin", "text-anchor", "text-decoration", "text-orientation", "text-rendering", "textlength", "type", "u1", "u2", "unicode", "values", "vector-effect", "viewbox", "visibility", "version", "vert-adv-y", "vert-origin-x", "vert-origin-y", "width", "word-spacing", "wrap", "writing-mode", "xchannelselector", "ychannelselector", "x", "x1", "x2", "xmlns", "y", "y1", "y2", "z", "zoomandpan"]),
                ur = lS(["accent", "accentunder", "align", "bevelled", "close", "columnalign", "columnlines", "columnspacing", "columnspan", "denomalign", "depth", "dir", "display", "displaystyle", "encoding", "fence", "frame", "height", "href", "id", "largeop", "length", "linethickness", "lquote", "lspace", "mathbackground", "mathcolor", "mathsize", "mathvariant", "maxsize", "minsize", "movablelimits", "notation", "numalign", "open", "rowalign", "rowlines", "rowspacing", "rowspan", "rspace", "rquote", "scriptlevel", "scriptminsize", "scriptsizemultiplier", "selection", "separator", "separators", "stretchy", "subscriptshift", "supscriptshift", "symmetric", "voffset", "width", "xmlns"]),
                ui = lS(["xlink:href", "xml:id", "xlink:title", "xml:space", "xmlns:xlink"]),
                ua = lP(/{{[\w\W]*|^[\w\W]*}}/g),
                uo = lP(/<%[\w\W]*|^[\w\W]*%>/g),
                ul = lP(/\${[\w\W]*/g),
                uu = lP(/^data-[\-\w.\u00B7-\uFFFF]+$/),
                us = lP(/^aria-[\-\w]+$/),
                uc = lP(/^(?:(?:(?:f|ht)tps?|mailto|tel|callto|sms|cid|xmpp|matrix):|[^a-z]|[a-z+.\-]+(?:[^a-z+.\-:]|$))/i),
                ud = lP(/^(?:\w+script|data):/i),
                uf = lP(/[\u0000-\u0020\u00A0\u1680\u180E\u2000-\u2029\u205F\u3000]/g),
                uh = lP(/^html$/i),
                up = lP(/^[a-z][.\w]*(-[.\w]+)+$/i),
                um = lP(/<[/\w!]/g),
                uv = lP(/<[/\w]/g),
                uy = lP(/<\/no(script|embed|frames)/i),
                ug = lP(/\/>/i),
                ub = lS(l1({}, ["style", "script", "xmp", "iframe", "noembed", "noframes", "plaintext", "noscript"])),
                uw = function(e, t) {
                    if ((void 0 === e ? "undefined" : (0, tU._)(e)) !== "object" || "function" != typeof e.createPolicy) return null;
                    var n = null,
                        r = "data-tt-policy-suffix";
                    t && t.hasAttribute(r) && (n = t.getAttribute(r));
                    var i = "dompurify" + (n ? "#" + n : "");
                    try {
                        return e.createPolicy(i, {
                            createHTML: function(e) {
                                return e
                            },
                            createScriptURL: function(e) {
                                return e
                            }
                        })
                    } catch (e) {
                        return console.warn("TrustedTypes policy " + i + " could not be created."), null
                    }
                },
                uE = function() {
                    return {
                        afterSanitizeAttributes: [],
                        afterSanitizeElements: [],
                        afterSanitizeShadowDOM: [],
                        beforeSanitizeAttributes: [],
                        beforeSanitizeElements: [],
                        beforeSanitizeShadowDOM: [],
                        uponSanitizeAttribute: [],
                        uponSanitizeElement: [],
                        uponSanitizeShadowNode: []
                    }
                },
                uI = function(e, t, n, r) {
                    return lY(e, t) && lB(e[t]) ? l1(r.base ? l2(r.base) : {}, e[t], r.transform) : n
                },
                uS = function(e, t, n) {
                    var r = lY(e, t) ? e[t] : void 0;
                    return r && (void 0 === r ? "undefined" : (0, tU._)(r)) === "object" ? l2(r) : n()
                },
                uP = function e() {
                    var t, n, r = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "u" < typeof window ? null : window,
                        i = function(t) {
                            return e(t)
                        };
                    if (i.version = "3.4.17", i.removed = [], !r || !r.document || 9 !== r.document.nodeType || !r.Element) return i.isSupported = !1, i;
                    var a = r.document,
                        o = a,
                        l = o.currentScript;
                    r.DocumentFragment;
                    var u = r.HTMLTemplateElement,
                        s = r.Node,
                        c = r.Element,
                        d = r.NodeFilter;
                    void 0 === r.NamedNodeMap && (r.NamedNodeMap || r.MozNamedAttrMap), r.HTMLFormElement;
                    var f = r.DOMParser,
                        h = r.trustedTypes,
                        p = c.prototype,
                        m = l3(p, "cloneNode"),
                        v = l3(p, "remove"),
                        y = l3(p, "removeAttributeNode"),
                        g = l3(p, "nextSibling"),
                        b = l3(p, "childNodes"),
                        w = l3(p, "parentNode"),
                        E = l3(p, "shadowRoot"),
                        I = l3(p, "attributes"),
                        S = s && s.prototype ? l3(s.prototype, "nodeType") : null,
                        P = s && s.prototype ? l3(s.prototype, "nodeName") : null,
                        x = s && s.prototype ? l3(s.prototype, "ownerDocument") : null,
                        A = function(e) {
                            return S ? S(e) : e.nodeType
                        },
                        C = function(e) {
                            return P ? P(e) : e.nodeName
                        },
                        T = function(e, t) {
                            for (; null !== e;) {
                                var n = lI(e, t);
                                if (n) return n.get ? lQ(n.get) : null;
                                e = lE(e)
                            }
                            return null
                        }(p, "namespaceURI"),
                        k = function(e) {
                            return T ? T(e) : e.namespaceURI
                        };
                    if ("function" == typeof u) {
                        var _ = a.createElement("template");
                        _.content && _.content.ownerDocument && (a = _.content.ownerDocument)
                    }
                    var O = "",
                        R = !1,
                        N = 0,
                        L = function() {
                            if (N > 0) throw l$('A configured TRUSTED_TYPES_POLICY callback (createHTML or createScriptURL) must not call DOMPurify.sanitize, as that causes infinite recursion. Do not pass a policy whose callbacks wrap DOMPurify as TRUSTED_TYPES_POLICY; see the "DOMPurify and Trusted Types" section of the README.')
                        },
                        B = function(e) {
                            L(), N++;
                            try {
                                return t.createHTML(e)
                            } finally {
                                N--
                            }
                        },
                        U = function(e) {
                            L(), N++;
                            try {
                                return t.createScriptURL(e)
                            } finally {
                                N--
                            }
                        },
                        D = a,
                        M = D.implementation,
                        j = D.createNodeIterator,
                        F = D.createDocumentFragment,
                        H = D.getElementsByTagName,
                        G = o.importNode,
                        z = uE();
                    i.isSupported = "function" == typeof lg && "function" == typeof w && M && void 0 !== M.createHTMLDocument;
                    var V = uc,
                        W = null,
                        q = l1({}, tY(l5).concat(tY(l4), tY(l6), tY(l7), tY(ue))),
                        K = null,
                        Z = l1({}, tY(ut).concat(tY(un), tY(ur), tY(ui))),
                        Y = Object.seal(lx(null, {
                            tagNameCheck: {
                                writable: !0,
                                configurable: !1,
                                enumerable: !0,
                                value: null
                            },
                            attributeNameCheck: {
                                writable: !0,
                                configurable: !1,
                                enumerable: !0,
                                value: null
                            },
                            allowCustomizedBuiltInElements: {
                                writable: !0,
                                configurable: !1,
                                enumerable: !0,
                                value: !1
                            }
                        })),
                        J = null,
                        X = null,
                        $ = Object.seal(lx(null, {
                            tagCheck: {
                                writable: !0,
                                configurable: !1,
                                enumerable: !0,
                                value: null
                            },
                            attributeCheck: {
                                writable: !0,
                                configurable: !1,
                                enumerable: !0,
                                value: null
                            }
                        })),
                        Q = !0,
                        ee = !0,
                        et = !1,
                        en = !0,
                        er = !1,
                        ei = !0,
                        ea = !1,
                        eo = !1,
                        el = null,
                        eu = null,
                        es = !1,
                        ec = !1,
                        ed = !1,
                        ef = !1,
                        eh = !0,
                        ep = !1,
                        em = "user-content-",
                        ev = !0,
                        ey = !1,
                        eg = null,
                        eb = {},
                        ew = null,
                        eE = l1({}, ["annotation-xml", "audio", "colgroup", "desc", "foreignobject", "head", "iframe", "math", "mi", "mn", "mo", "ms", "mtext", "noembed", "noframes", "noscript", "plaintext", "script", "selectedcontent", "style", "svg", "template", "thead", "title", "video", "xmp"]),
                        eI = null,
                        eS = l1({}, ["audio", "video", "img", "source", "image", "track"]),
                        eP = null,
                        ex = l1({}, ["alt", "class", "for", "id", "label", "name", "pattern", "placeholder", "role", "summary", "title", "value", "style", "xmlns"]),
                        eA = "http://www.w3.org/1998/Math/MathML",
                        eC = "http://www.w3.org/2000/svg",
                        eT = "http://www.w3.org/1999/xhtml",
                        ek = eT,
                        e_ = !1,
                        eO = null,
                        eR = l1({}, [eA, eC, eT], lF),
                        eN = lS(["mi", "mo", "mn", "ms", "mtext"]),
                        eL = l1({}, eN),
                        eB = lS(["annotation-xml"]),
                        eU = l1({}, eB),
                        eD = l1({}, ["title", "style", "font", "a", "script"]),
                        eM = null,
                        ej = ["application/xhtml+xml", "text/html"],
                        eF = null,
                        eH = null,
                        eG = a.createElement("form"),
                        ez = function(e) {
                            return (0, tM._)(e, RegExp) || (0, tM._)(e, Function)
                        },
                        eV = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                            if (!eH || eH !== e) {
                                e && (void 0 === e ? "undefined" : (0, tU._)(e)) === "object" || (e = {}), e = l2(e), eF = "application/xhtml+xml" === (eM = -1 === ej.indexOf(e.PARSER_MEDIA_TYPE) ? "text/html" : e.PARSER_MEDIA_TYPE) ? lF : lj, W = uI(e, "ALLOWED_TAGS", q, {
                                    transform: eF
                                }), K = uI(e, "ALLOWED_ATTR", Z, {
                                    transform: eF
                                }), eO = uI(e, "ALLOWED_NAMESPACES", eR, {
                                    transform: lF
                                }), eP = uI(e, "ADD_URI_SAFE_ATTR", ex, {
                                    transform: eF,
                                    base: ex
                                }), eI = uI(e, "ADD_DATA_URI_TAGS", eS, {
                                    transform: eF,
                                    base: eS
                                }), ew = uI(e, "FORBID_CONTENTS", eE, {
                                    transform: eF
                                }), J = uI(e, "FORBID_TAGS", l2({}), {
                                    transform: eF
                                }), X = uI(e, "FORBID_ATTR", l2({}), {
                                    transform: eF
                                }), eb = !!lY(e, "USE_PROFILES") && (e.USE_PROFILES && "object" === (0, tU._)(e.USE_PROFILES) ? l2(e.USE_PROFILES) : e.USE_PROFILES), Q = !1 !== e.ALLOW_ARIA_ATTR, ee = !1 !== e.ALLOW_DATA_ATTR, et = e.ALLOW_UNKNOWN_PROTOCOLS || !1, en = !1 !== e.ALLOW_SELF_CLOSE_IN_ATTR, er = e.SAFE_FOR_TEMPLATES || !1, ei = !1 !== e.SAFE_FOR_XML, ea = e.WHOLE_DOCUMENT || !1, ec = e.RETURN_DOM || !1, ed = e.RETURN_DOM_FRAGMENT || !1, ef = e.RETURN_TRUSTED_TYPE || !1, es = e.FORCE_BODY || !1, eh = !1 !== e.SANITIZE_DOM, ep = e.SANITIZE_NAMED_PROPS || !1, ev = !1 !== e.KEEP_CONTENT, ey = e.IN_PLACE || !1, V = ! function(e) {
                                    try {
                                        return lX(e, ""), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }(e.ALLOWED_URI_REGEXP) ? uc : e.ALLOWED_URI_REGEXP, ek = "string" == typeof e.NAMESPACE ? e.NAMESPACE : eT, eL = uS(e, "MATHML_TEXT_INTEGRATION_POINTS", function() {
                                    return l1({}, eN)
                                }), eU = uS(e, "HTML_INTEGRATION_POINTS", function() {
                                    return l1({}, eB)
                                });
                                var r = uS(e, "CUSTOM_ELEMENT_HANDLING", function() {
                                    return lx(null)
                                });
                                if (Y = lx(null), lY(r, "tagNameCheck") && ez(r.tagNameCheck) && (Y.tagNameCheck = r.tagNameCheck), lY(r, "attributeNameCheck") && ez(r.attributeNameCheck) && (Y.attributeNameCheck = r.attributeNameCheck), lY(r, "allowCustomizedBuiltInElements") && "boolean" == typeof r.allowCustomizedBuiltInElements && (Y.allowCustomizedBuiltInElements = r.allowCustomizedBuiltInElements), lP(Y), er && (ee = !1), ed && (ec = !0), eb && (W = l1({}, ue), K = lx(null), !0 === eb.html && (l1(W, l5), l1(K, ut)), !0 === eb.svg && (l1(W, l4), l1(K, un), l1(K, ui)), !0 === eb.svgFilters && (l1(W, l6), l1(K, un), l1(K, ui)), !0 === eb.mathMl && (l1(W, l7), l1(K, ur), l1(K, ui))), $.tagCheck = null, $.attributeCheck = null, lY(e, "ADD_TAGS") && ("function" == typeof e.ADD_TAGS ? $.tagCheck = e.ADD_TAGS : lB(e.ADD_TAGS) && (W === q && (W = l2(W)), l1(W, e.ADD_TAGS, eF))), lY(e, "ADD_ATTR") && ("function" == typeof e.ADD_ATTR ? $.attributeCheck = e.ADD_ATTR : lB(e.ADD_ATTR) && (K === Z && (K = l2(K)), l1(K, e.ADD_ATTR, eF))), lY(e, "ADD_FORBID_CONTENTS") && lB(e.ADD_FORBID_CONTENTS) && (ew === eE && (ew = l2(ew)), l1(ew, e.ADD_FORBID_CONTENTS, eF)), ev && (W["#text"] = !0), ea && l1(W, ["html", "head", "body"]), W.table && (l1(W, ["tbody"]), delete J.tbody), e.TRUSTED_TYPES_POLICY) {
                                    if ("function" != typeof e.TRUSTED_TYPES_POLICY.createHTML) throw l$('TRUSTED_TYPES_POLICY configuration option must provide a "createHTML" hook.');
                                    if ("function" != typeof e.TRUSTED_TYPES_POLICY.createScriptURL) throw l$('TRUSTED_TYPES_POLICY configuration option must provide a "createScriptURL" hook.');
                                    var i = t;
                                    t = e.TRUSTED_TYPES_POLICY;
                                    try {
                                        O = B("")
                                    } catch (e) {
                                        throw t = i, e
                                    }
                                } else null === e.TRUSTED_TYPES_POLICY ? (t = void 0, O = "") : (void 0 === t && (R || (n = uw(h, l), R = !0), t = n), t && "string" == typeof O && (O = B("")));
                                lS && lS(e), eH = e
                            }
                        },
                        eW = l1({}, tY(l4).concat(tY(l6), tY(l8))),
                        eq = l1({}, tY(l7).concat(tY(l9))),
                        eK = function(e) {
                            var t, n, r, i, a, o, l, u, s = k(e),
                                c = lj(C(e)),
                                d = w(e);
                            return d && 1 === A(d) ? (l = {
                                namespaceURI: k(d)
                            }, u = lj(C(d))) : (l = {
                                namespaceURI: ek
                            }, u = "template"), !!eO[s] && (s === eC ? (t = l, n = u, t.namespaceURI === eT ? "svg" === c : t.namespaceURI === eA ? "svg" === c && ("annotation-xml" === n || eL[n]) : !!eW[c]) : s === eA ? (r = l, i = u, r.namespaceURI === eT ? "math" === c : r.namespaceURI === eC ? "math" === c && eU[i] : !!eq[c]) : s === eT ? (a = l, o = u, (a.namespaceURI !== eC || !!eU[o]) && (a.namespaceURI !== eA || !!eL[o]) && !eq[c] && (eD[c] || !eW[c])) : "application/xhtml+xml" === eM && !!eO[s])
                        },
                        eZ = function(e) {
                            lR(i.removed, {
                                element: e
                            });
                            try {
                                w(e).removeChild(e)
                            } catch (t) {
                                if (v(e), !w(e)) throw l$("a node selected for removal could not be detached from its tree and cannot be safely returned; refusing to sanitize in place")
                            }
                        },
                        eY = function(e, t, n) {
                            try {
                                y(e, t)
                            } catch (t) {
                                try {
                                    e.removeAttribute(n)
                                } catch (e) {}
                            }
                        },
                        eJ = function(e) {
                            e0(e);
                            var t = b(e);
                            t && lk(lN(t), function(e) {
                                try {
                                    v(e)
                                } catch (e) {}
                            });
                            var n = 1 === A(e) ? I(e) : null;
                            if (n)
                                for (var r = n.length - 1; r >= 0; --r) {
                                    var i = n[r],
                                        a = i && i.name;
                                    "string" == typeof a && eY(e, i, a)
                                }
                        },
                        eX = function(e, t, n) {
                            if (!n) try {
                                n = t.getAttributeNode(e)
                            } catch (e) {
                                n = null
                            }
                            lR(i.removed, {
                                attribute: n || null,
                                from: t
                            });
                            try {
                                n ? y(t, n) : t.removeAttribute(e)
                            } catch (n) {
                                try {
                                    t.removeAttribute(e)
                                } catch (e) {}
                            }
                            if ("is" === e)
                                if (ec || ed) try {
                                    eZ(t)
                                } catch (e) {} else try {
                                    t.setAttribute(e, "")
                                } catch (e) {}
                        },
                        e$ = function(e) {
                            var t = I(e);
                            if (t)
                                for (var n = t.length - 1; n >= 0; --n) {
                                    var r = t[n],
                                        i = r && r.name;
                                    "string" != typeof i || K[eF(i)] || eY(e, r, i)
                                }
                        },
                        eQ = function(e, t) {
                            for (var n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2], r = [e]; r.length > 0;) {
                                var i = r.pop();
                                if (!1 !== t(i)) {
                                    if (n && 1 === A(i)) {
                                        var a = E(i);
                                        ta(a) && r.push(a)
                                    }
                                    var o = b(i);
                                    if (o)
                                        for (var l = o.length - 1; l >= 0; --l) r.push(o[l])
                                }
                            }
                        },
                        e0 = function(e) {
                            eQ(e, function(e) {
                                1 === A(e) && e$(e)
                            })
                        },
                        e1 = function(e) {
                            var t = [];
                            return eQ(e, function(e) {
                                t.push(e)
                            }, !0), t
                        },
                        e2 = function(e, t) {
                            var n = lU();
                            lk(e1(e), function(e) {
                                1 === A(e) && lD(n, e)
                            }), lk(t, function(e) {
                                1 !== A(e) || lM(n, e) || e$(e)
                            })
                        },
                        e3 = function(e, t) {
                            var n = !1;
                            return lk(i.removed, function(t) {
                                t.element && (n = n || t.element === e, e0(t.element))
                            }), e2(e, t), n
                        },
                        e5 = function(e, t) {
                            for (var n = eg, r = null, i = function() {
                                    return r || (r = lU(), lk(t, function(e) {
                                        lD(r, e)
                                    })), r
                                }, a = 0;; a++) {
                                var o = function(t) {
                                    var r = e1(e),
                                        a = [e],
                                        o = !1;
                                    if (lk(r, function(e) {
                                            11 === A(e) ? lR(a, e) : o || lM(n, e) || (o = lM(i(), e))
                                        }), !o) return {
                                        v: void 0
                                    };
                                    if (t >= 8) throw l$("the tree kept changing during in-place sanitization; refusing to return it");
                                    lk(a, function(t, n) {
                                        e4(t, n > 0, e, i())
                                    })
                                }(a);
                                if ("object" === (0, tU._)(o)) return o.v
                            }
                        },
                        e4 = function(e, t, n, r) {
                            for (var i, a = te(e); i = a.nextNode();) !(!lM(r, i) || lM(eg, i)) && (t && tl(z.uponSanitizeShadowNode, i, null), tf(i, n), tb(i, n), ta(i.content) && tw(i.content))
                        },
                        e6 = function(e) {
                            eg && lD(eg, e)
                        },
                        e8 = function(e, t) {
                            return !!ei && ("patchsrc" === e || "for" === e && "label" !== t && "output" !== t)
                        },
                        e7 = function(e) {
                            ei && eQ(e, function(e) {
                                var t = A(e);
                                if (7 === t || 8 === t && lX(uv, e.data)) {
                                    try {
                                        v(e)
                                    } catch (e) {}
                                    return !1
                                }
                                if (1 === t) {
                                    var n = eF(C(e));
                                    try {
                                        e.hasAttribute && e.hasAttribute("patchsrc") && e.removeAttribute("patchsrc"), e.hasAttribute && e.hasAttribute("for") && e8("for", n) && e.removeAttribute("for")
                                    } catch (e) {}
                                }
                                return !0
                            })
                        },
                        e9 = function(e) {
                            var n = null,
                                r = null;
                            if (es) e = "<remove></remove>" + e;
                            else {
                                var i = lH(e, /^[\r\n\t ]+/);
                                r = i && i[0]
                            }
                            "application/xhtml+xml" === eM && ek === eT && (e = '<html xmlns="http://www.w3.org/1999/xhtml"><head></head><body>' + e + "</body></html>");
                            var o = t ? B(e) : e;
                            if (ek === eT) try {
                                n = new f().parseFromString(o, eM)
                            } catch (e) {}
                            if (!n || !n.documentElement) {
                                n = M.createDocument(ek, "template", null);
                                try {
                                    n.documentElement.innerHTML = e_ ? O : o
                                } catch (e) {}
                            }
                            var l = n.body || n.documentElement;
                            return (e && r && l.insertBefore(a.createTextNode(r), l.childNodes[0] || null), ek === eT) ? H.call(n, ea ? "html" : "body")[0] : ea ? n.documentElement : l
                        },
                        te = function(e) {
                            var t = x ? x(e) : e.ownerDocument;
                            return j.call(t || e, e, d.SHOW_ELEMENT | d.SHOW_COMMENT | d.SHOW_TEXT | d.SHOW_PROCESSING_INSTRUCTION | d.SHOW_CDATA_SECTION, null)
                        },
                        tt = function(e) {
                            return e = lG(e, ua, " "), e = lG(e, uo, " "), e = lG(e, ul, " ")
                        },
                        tn = function(e) {
                            tr(e);
                            var t, n = null == (t = e.querySelectorAll) ? void 0 : t.call(e, "template");
                            n && lk(n, function(e) {
                                ta(e.content) && tn(e.content)
                            })
                        },
                        tr = function(e) {
                            e.normalize();
                            for (var t = x ? x(e) : e.ownerDocument, n = j.call(t || e, e, d.SHOW_TEXT | d.SHOW_COMMENT | d.SHOW_CDATA_SECTION | d.SHOW_PROCESSING_INSTRUCTION, null), r = n.nextNode(); r;) r.data = tt(r.data), r = n.nextNode()
                        },
                        ti = function(e) {
                            var t = P ? P(e) : null;
                            return "string" == typeof t && "form" === eF(t) && ("string" != typeof e.nodeName || "string" != typeof e.textContent || "function" != typeof e.removeChild || e.attributes !== I(e) || "function" != typeof e.removeAttribute || "function" != typeof e.removeAttributeNode || "function" != typeof e.getAttributeNode || "function" != typeof e.setAttribute || "string" != typeof e.namespaceURI || "function" != typeof e.insertBefore || "function" != typeof e.hasChildNodes || e.nodeType !== S(e) || e.childNodes !== b(e))
                        },
                        ta = function(e) {
                            if (!S || (void 0 === e ? "undefined" : (0, tU._)(e)) !== "object" || null === e) return !1;
                            try {
                                return 11 === S(e)
                            } catch (e) {
                                return !1
                            }
                        },
                        to = function(e) {
                            if (!S || (void 0 === e ? "undefined" : (0, tU._)(e)) !== "object" || null === e) return !1;
                            try {
                                return "number" == typeof S(e)
                            } catch (e) {
                                return !1
                            }
                        };

                    function tl(e, t, n) {
                        0 !== e.length && lk(e, function(e) {
                            e.call(i, t, n, eH)
                        })
                    }
                    var tu = function(e, t) {
                            if ((0, tM._)(e, RegExp)) return lX(e, t);
                            if ((0, tM._)(e, Function)) {
                                for (var n = arguments.length, r = Array(n > 2 ? n - 2 : 0), i = 2; i < n; i++) r[i - 2] = arguments[i];
                                return !!e.apply(void 0, [t].concat(tY(r)))
                            }
                            return !1
                        },
                        ts = function(e, t, n) {
                            if (!J[t] && tm(t) && tu(Y.tagNameCheck, t)) return !1;
                            if (ev && !ew[t] && !ew[lj(t)]) {
                                var r = w(e),
                                    i = b(e);
                                if (i && r)
                                    for (var a = i.length, o = a - 1; o >= 0; --o) {
                                        var l = e === n ? m(i[o], !0) : i[o];
                                        r.insertBefore(l, g(e))
                                    }
                            }
                            return eZ(e), !0
                        },
                        tc = function(e, t, n, r) {
                            return 0 === e.length ? t : t === n || t === r ? l2(t) : t
                        },
                        td = function(e, t) {
                            return e !== t && null === w(e) && (ey && e0(e), !0)
                        },
                        tf = function(e, t) {
                            if (e6(e), tl(z.beforeSanitizeElements, e, null), td(e, t)) return !0;
                            if (ti(e)) return eZ(e), !0;
                            var n = eF(C(e));
                            if (W = tc(z.uponSanitizeElement, W, q, el), tl(z.uponSanitizeElement, e, {
                                    tagName: n,
                                    allowedTags: W
                                }), td(e, t)) return !0;
                            if (ei && e.hasChildNodes() && !to(e.firstElementChild) && lX(um, e.textContent) && lX(um, e.innerHTML) || ei && ub[n] && 1 === A(e) && k(e) === eT && (to(e.firstElementChild) || "string" == typeof e.textContent && lX(um, e.textContent)) || 7 === e.nodeType || ei && 8 === e.nodeType && lX(uv, e.data)) return eZ(e), !0;
                            if (J[n] || !((0, tM._)($.tagCheck, Function) && $.tagCheck(n)) && !W[n]) {
                                var r = ts(e, n, t);
                                return !!(!1 === r && (tl(z.afterSanitizeElements, e, null), td(e, t))) || r
                            }
                            if (1 === A(e) && !eK(e) || ("noscript" === n || "noembed" === n || "noframes" === n) && lX(uy, e.innerHTML)) return eZ(e), !0;
                            if (er && 3 === e.nodeType) {
                                var a = tt(e.textContent);
                                e.textContent !== a && (lR(i.removed, {
                                    element: e.cloneNode()
                                }), e.textContent = a)
                            }
                            return tl(z.afterSanitizeElements, e, null), td(e, t)
                        },
                        th = function(e, t, n) {
                            if (X[t] || e8(t, e) || eh && ("id" === t || "name" === t) && (n in a || n in eG)) return !1;
                            var r = K[t] || (0, tM._)($.attributeCheck, Function) && $.attributeCheck(t, e);
                            return !!(ee && lX(uu, t) || Q && lX(us, t)) || (r ? !(!(eP[t] || lX(V, lG(n, uf, ""))) && ("src" !== t && "xlink:href" !== t && "href" !== t || "script" === e || 0 !== lz(n, "data:") || !eI[e]) && (!et || lX(ud, lG(n, uf, "")))) || !n : tm(e) && tu(Y.tagNameCheck, e) && tu(Y.attributeNameCheck, t, e) || "is" === t && Y.allowCustomizedBuiltInElements && tu(Y.tagNameCheck, n))
                        },
                        tp = l1({}, ["annotation-xml", "color-profile", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "missing-glyph"]),
                        tm = function(e) {
                            return !tp[lj(e)] && lX(up, e)
                        },
                        tv = function(e, n, r, i) {
                            if (t && (void 0 === h ? "undefined" : (0, tU._)(h)) === "object" && "function" == typeof h.getAttributeType && !r) switch (h.getAttributeType(e, n)) {
                                case "TrustedHTML":
                                    return B(i);
                                case "TrustedScriptURL":
                                    return U(i)
                            }
                            return i
                        },
                        ty = function(e, t, n, r) {
                            try {
                                if (n ? e.setAttributeNS(n, t, r) : e.setAttribute(t, r), ti(e)) return eZ(e), !1;
                                return !0
                            } catch (n) {
                                return eX(t, e), !1
                            }
                        },
                        tg = function(e, t) {
                            return !!(ei && lX(/((--!?|])>)|<\/(style|script|title|xmp|textarea|noscript|iframe|noembed|noframes)/i, t)) || "attributename" === lj(e) && null !== lH(t, "href")
                        },
                        tb = function(e, t) {
                            if (tl(z.beforeSanitizeAttributes, e, null), !td(e, t)) {
                                var n = e.attributes;
                                if (!(!n || ti(e))) {
                                    for (var r = {
                                            attrName: "",
                                            attrValue: "",
                                            keepAttr: !0,
                                            allowedAttributes: K = tc(z.uponSanitizeAttribute, K, Z, eu),
                                            forceKeepAttr: void 0
                                        }, a = n.length, o = eF(e.nodeName); a--;) {
                                        var l = n[a],
                                            u = l.name,
                                            s = l.namespaceURI,
                                            c = l.value,
                                            d = eF(u),
                                            f = "value" === u ? c : lV(c),
                                            h = !1;
                                        if (r.attrName = d, r.attrValue = f, r.keepAttr = !0, r.forceKeepAttr = void 0, tl(z.uponSanitizeAttribute, e, r), f = r.attrValue, ep && ("id" === d || "name" === d) && 0 !== lz(f, em) && (eX(u, e, l), f = em + f, h = !0), tg(u, f)) {
                                            eX(u, e, l);
                                            continue
                                        }
                                        if (!r.forceKeepAttr) {
                                            if (!r.keepAttr || !en && lX(ug, f) || (er && (f = tt(f)), !th(o, d, f))) {
                                                eX(u, e, l);
                                                continue
                                            }(f = tv(o, d, s, f)) !== c && ty(e, u, s, f) && h && lO(i.removed)
                                        }
                                    }
                                    tl(z.afterSanitizeAttributes, e, null), td(e, t)
                                }
                            }
                        },
                        tw = function(e) {
                            var t = null,
                                n = te(e);
                            for (tl(z.beforeSanitizeShadowDOM, e, null); t = n.nextNode();)
                                if (tl(z.uponSanitizeShadowNode, t, null), tf(t, e), tb(t, e), ta(t.content) && tw(t.content), 1 === A(t)) {
                                    var r = E(t);
                                    ta(r) && (tE(r), tw(r))
                                } er && tr(e), tl(z.afterSanitizeShadowDOM, e, null)
                        },
                        tE = function(e) {
                            for (var t = [{
                                    node: e,
                                    shadow: null
                                }]; t.length > 0;) {
                                var n = t.pop();
                                if (n.shadow) {
                                    tw(n.shadow);
                                    continue
                                }
                                var r = n.node,
                                    i = 1 === A(r),
                                    a = b(r);
                                if (a)
                                    for (var o = a.length - 1; o >= 0; --o) t.push({
                                        node: a[o],
                                        shadow: null
                                    });
                                if (i) {
                                    var l = P ? P(r) : null;
                                    if ("string" == typeof l && "template" === eF(l)) {
                                        var u = r.content;
                                        ta(u) && t.push({
                                            node: u,
                                            shadow: null
                                        })
                                    }
                                }
                                if (i) {
                                    var s = E(r);
                                    ta(s) && t.push({
                                        node: null,
                                        shadow: s
                                    }, {
                                        node: s,
                                        shadow: null
                                    })
                                }
                            }
                        };
                    return i.sanitize = function(e) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                            r = null,
                            a = null,
                            l = null,
                            u = null;
                        if ((e_ = !e) && (e = "\x3c!--\x3e"), "string" != typeof e && !to(e) && "string" != typeof(e = function(e) {
                                switch (void 0 === e ? "undefined" : (0, tU._)(e)) {
                                    case "string":
                                        return e;
                                    case "number":
                                        return lW(e);
                                    case "boolean":
                                        return lq(e);
                                    case "bigint":
                                        return lK ? lK(e) : "0";
                                    case "symbol":
                                        return lZ ? lZ(e) : "Symbol()";
                                    case "undefined":
                                    default:
                                        return lJ(e);
                                    case "function":
                                    case "object":
                                        if (null === e) return lJ(e);
                                        var t = l3(e, "toString");
                                        if ("function" == typeof t) {
                                            var n = t(e);
                                            return "string" == typeof n ? n : lJ(n)
                                        }
                                        return lJ(e)
                                }
                            }(e))) throw l$("dirty is not a string, aborting");
                        if (!i.isSupported) return e;
                        eo ? (W = el, K = eu) : eV(n), (z.uponSanitizeElement.length > 0 || z.uponSanitizeAttribute.length > 0) && (W = l2(W)), z.uponSanitizeAttribute.length > 0 && (K = l2(K)), i.removed = [];
                        var s = ey && "string" != typeof e && to(e),
                            c = [],
                            d = eg;
                        if (s) {
                            e7(e);
                            var f = C(e);
                            if ("string" == typeof f) {
                                var h = eF(f);
                                if (!W[h] || J[h]) throw eJ(e), l$("root node is forbidden and cannot be sanitized in-place")
                            }
                            if (ti(e)) throw eJ(e), l$("root node is clobbered and cannot be sanitized in-place");
                            c = e1(e), eg = lU()
                        } else if (to(e)) 1 === (a = (r = e9("\x3c!----\x3e")).ownerDocument.importNode(e, !0)).nodeType && "BODY" === a.nodeName || "HTML" === a.nodeName ? r = a : r.appendChild(a), tE(r);
                        else {
                            if (!ec && !er && !ea && -1 === e.indexOf("<")) return t && ef ? B(e) : e;
                            if (!(r = e9(e))) return ec ? null : ef ? O : ""
                        }
                        r && es && eZ(r.firstChild);
                        var p = s ? e : r;
                        try {
                            s && tE(e);
                            for (var m = te(p); l = m.nextNode();) tf(l, p), tb(l, p), ta(l.content) && tw(l.content);
                            s && e5(e, c)
                        } catch (t) {
                            throw s && (eJ(e), e3(e, c)), t
                        } finally {
                            eg = d
                        }
                        if (s) {
                            if (e3(e, c)) throw l$("a node selected for removal could not be safely returned; refusing to sanitize in place");
                            return er && tn(e), e
                        }
                        if (ec) {
                            if (er && tn(r), ed)
                                for (u = F.call(r.ownerDocument); r.firstChild;) u.appendChild(r.firstChild);
                            else u = r;
                            return (K.shadowroot || K.shadowrootmode) && (u = G.call(o, u, !0)), u
                        }
                        var v = ea ? r.outerHTML : r.innerHTML;
                        return ea && W["!doctype"] && r.ownerDocument && r.ownerDocument.doctype && r.ownerDocument.doctype.name && lX(uh, r.ownerDocument.doctype.name) && (v = "<!DOCTYPE " + r.ownerDocument.doctype.name + ">\n" + v), er && (v = tt(v)), t && ef ? B(v) : v
                    }, i.setConfig = function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                        eV(e), eo = !0, el = W, eu = K
                    }, i.clearConfig = function() {
                        eH = null, eo = !1, el = null, eu = null, t = n, O = ""
                    }, i.isValidAttribute = function(e, t, n) {
                        eH || eV({});
                        var r = eF(e),
                            i = eF(t);
                        return !("string" == typeof n && (tg(t, n) || !en && lX(ug, n))) && th(r, i, n)
                    }, i.addHook = function(e, t) {
                        "function" != typeof t || lY(z, e) && lR(z[e], t)
                    }, i.removeHook = function(e, t) {
                        if (lY(z, e)) {
                            if (void 0 !== t) {
                                var n = l_(z[e], t);
                                return -1 === n ? void 0 : lL(z[e], n, 1)[0]
                            }
                            return lO(z[e])
                        }
                    }, i.removeHooks = function(e) {
                        lY(z, e) && (z[e] = [])
                    }, i.removeAllHooks = function() {
                        z = uE()
                    }, i
                }(),
                ux = uP.sanitize.bind(uP),
                uA = uP.isSupported;
            uP.addHook.bind(uP), uP.removeHook.bind(uP), uP.removeHooks.bind(uP), uP.removeAllHooks.bind(uP), uP.setConfig.bind(uP), uP.clearConfig.bind(uP), uP.isValidAttribute.bind(uP), uP.version, uP.removed;
            var uC = {
                    ADD_ATTR: ["target"]
                },
                uT = e6(ez({}, uC), {
                    RETURN_DOM_FRAGMENT: !0
                }),
                uk = function(e) {
                    e.setAttribute("target", "_blank"), e.setAttribute("rel", "noopener noreferrer")
                },
                u_ = function(e, t) {
                    if (!t || !uA) return ux(e, uC);
                    var n = ux(e, uT);
                    if ("string" == typeof n) return n;
                    n.querySelectorAll("a").forEach(uk);
                    var r = n.ownerDocument.createElement("div");
                    return r.appendChild(n), r.innerHTML
                },
                uO = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = t.shouldOpenLinksInNewTab;
                    return (0, ej.useMemo)(function() {
                        return u_(e, null != n && n)
                    }, [e, n])
                },
                uR = function(e) {
                    var t = e.titleText,
                        n = e.bodyText,
                        r = e.primaryButtonText,
                        i = e.secondaryButtonText,
                        a = e.closeLabelText,
                        o = e.onPrimaryButtonClick,
                        l = e.onSecondaryButtonClick,
                        u = e.isModalOpen,
                        s = e.onCloseModal,
                        c = e.hasCloseAffordance,
                        d = e.orientButtonsVertically,
                        f = void 0 !== d && d,
                        h = uO(n, {
                            shouldOpenLinksInNewTab: !0
                        }),
                        p = r && o ? (0, rs.jsx)(rj, {
                            variant: "Emphasis",
                            size: "Medium",
                            onClick: o,
                            className: "grow basis-0",
                            children: r
                        }) : null,
                        m = i && l ? (0, rs.jsx)(rj, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: l,
                            className: "grow basis-0",
                            children: i
                        }) : null;
                    return (0, rs.jsx)(lc, {
                        open: u,
                        onOpenChange: function(e) {
                            e || s()
                        },
                        size: "Medium",
                        isModal: !0,
                        hasCloseAffordance: void 0 === c || c,
                        closeLabel: a,
                        children: (0, rs.jsxs)(ld, {
                            children: [(0, rs.jsxs)(lf, {
                                className: "flex flex-col gap-large",
                                children: [(0, rs.jsx)(lh, {
                                    children: t
                                }), (0, rs.jsx)("span", {
                                    className: "[&_a]:[font-weight:700] [&_a]:underline",
                                    dangerouslySetInnerHTML: {
                                        __html: h
                                    }
                                })]
                            }), (0, rs.jsx)(lp, {
                                className: f ? "flex flex-col gap-small" : "flex gap-x-medium",
                                children: f ? (0, rs.jsxs)(ej.Fragment, {
                                    children: [p, m]
                                }) : (0, rs.jsxs)(ej.Fragment, {
                                    children: [m, p]
                                })
                            })]
                        })
                    })
                },
                uN = function(e) {
                    var t = e.isModalOpen,
                        n = e.navigateToAccountSettings,
                        r = e.closeModal,
                        i = e.translate;
                    return (0, rs.jsx)(uR, {
                        titleText: i("UpdateMaturitySettingModal.Label.Title"),
                        bodyText: i("UpdateMaturitySettingModal.Label.Body"),
                        primaryButtonText: i("UpdateMaturitySettingModal.Action.GoToSettings"),
                        secondaryButtonText: i("UpdateMaturitySettingModal.Action.Cancel"),
                        closeLabelText: i("Action.Close"),
                        onPrimaryButtonClick: n,
                        onSecondaryButtonClick: r,
                        isModalOpen: t,
                        onCloseModal: r
                    })
                },
                uL = function(e) {
                    var t = e.isModalOpen,
                        n = e.closeModal,
                        r = e.translate;
                    return (0, rs.jsx)(uR, {
                        titleText: r("RestrictedUnplayableModal.Label.Title"),
                        bodyText: r("RestrictedUnplayableModal.Label.Body"),
                        secondaryButtonText: r("RestrictedUnplayableModal.Action.Ok"),
                        closeLabelText: r("Action.Close"),
                        onSecondaryButtonClick: n,
                        isModalOpen: t,
                        onCloseModal: n
                    })
                },
                uB = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                        n = !!e && !t,
                        r = (0, eH.useQuery)({
                            queryKey: ["ageRecommendation", e],
                            queryFn: function() {
                                return e5(e)
                            },
                            enabled: n
                        }),
                        i = r.data,
                        a = r.isError,
                        o = r.isLoading;
                    return {
                        ageRecommendationData: i,
                        hasError: a,
                        isLoading: n && o
                    }
                },
                uU = function(e) {
                    var t, n, r = tR((0, ej.useState)(void 0), 2),
                        i = r[0],
                        a = r[1],
                        o = tR((0, ej.useState)(!1), 2),
                        l = o[0],
                        u = o[1],
                        s = tR((0, ej.useState)(!1), 2),
                        c = s[0],
                        d = s[1];
                    (0, ej.useEffect)(function() {
                        d(!1), u(!0), e3().then(function(e) {
                            a(e.contentAgeRestriction)
                        }).catch(function() {
                            d(!0)
                        }).finally(function() {
                            u(!1)
                        })
                    }, []);
                    var f = uB(e),
                        h = f.ageRecommendationData,
                        p = f.hasError,
                        m = f.isLoading;
                    return {
                        contentAgeRestriction: i,
                        contentMaturityRating: null == h || null == (n = h.ageRecommendationDetails) || null == (t = n.summary.ageRecommendation) ? void 0 : t.contentMaturity,
                        isFetching: l || m,
                        hasError: c || p
                    }
                },
                uD = function(e, t, n, r, i, a, o, l) {
                    var u = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                        s = (0, eH.useQuery)({
                            queryKey: ["guacPlayButtonUI"],
                            queryFn: function() {
                                return e2()
                            },
                            staleTime: 6e4
                        }).data,
                        c = tR((0, ej.useState)(!1), 2),
                        d = c[0],
                        f = c[1],
                        h = tR((0, ej.useState)(!1), 2),
                        p = h[0],
                        m = h[1],
                        v = (0, ej.useCallback)(function() {
                            n4(e, r, i, a, o, void 0, l, void 0, !1, u)
                        }, [o, a, e, i, r, l, u]),
                        y = (0, ej.useCallback)(function(e, r, i) {
                            return eD(function() {
                                var a, o, l, u, c, d;
                                return eM(this, function(h) {
                                    switch (h.label) {
                                        case 0:
                                            if (a = function(e) {
                                                    rr(t, e, e8.ContextualPlayabilityAgeRecommendationParentalControls, n)
                                                }, i || void 0 === e || void 0 === r) return v(), eJ(tn.PlayButtonUpsellUnknownSettingOrAge), a(tr.gameLaunchFallbackUpsellName), [2];
                                            if ("minimal" === r) return v(), eJ(tn.PlayButtonUpsellMinimalMaturityRating), a(tr.gameLaunchFallbackUpsellName), [2];
                                            if (!(o = ({
                                                    mild: "NinePlus",
                                                    moderate: "ThirteenPlus",
                                                    restricted: "SeventeenPlus",
                                                    unrated: "ThirteenPlus"
                                                })[r])) return v(), eJ(tn.PlayButtonUpsellAgeNotInMapping), a(tr.gameLaunchFallbackUpsellName), [2];
                                            if (!(l = e.options.find(function(e) {
                                                    return e.option.optionValue === o
                                                }))) return [3, 13];
                                            switch (u = l.requirement) {
                                                case "SelfUpdateSetting":
                                                    return [3, 1];
                                                case "ParentalConsent":
                                                    return [3, 2];
                                                case "ContentAgeRestrictionVerification":
                                                    return [3, 7]
                                            }
                                            return [3, 11];
                                        case 1:
                                            return f(!0), eJ(tn.PlayButtonUpsellSelfUpdateSettingTriggered), a(u), [3, 12];
                                        case 2:
                                            if (eJ(tn.PlayButtonUpsellAskYourParentTriggered), a(u), !(c = nJ())) return eJ(tn.PlayButtonUpsellParentalConsentError), [3, 12];
                                            h.label = 3;
                                        case 3:
                                            return h.trys.push([3, 5, , 6]), d = (null == s ? void 0 : s.useExperienceApprovalForParentalConsent) ? {
                                                featureName: "CanApproveExperience",
                                                namespace: to.accountManagement,
                                                isAsyncCall: !1,
                                                usePrologue: !0,
                                                ampRecourseData: {
                                                    universeId: t,
                                                    experienceManagementAction: "Approve"
                                                }
                                            } : {
                                                featureName: "CanChangeSetting",
                                                namespace: to.settingChange,
                                                isAsyncCall: !1,
                                                usePrologue: !0,
                                                ampRecourseData: {
                                                    contentAgeRestriction: l.option.optionValue
                                                }
                                            }, [4, c(d)];
                                        case 4:
                                            return h.sent(), [3, 6];
                                        case 5:
                                            return h.sent(), v(), eJ(tn.PlayButtonUpsellParentalConsentError), a(tr.gameLaunchFallbackUpsellName), [3, 6];
                                        case 6:
                                        case 10:
                                            return [3, 12];
                                        case 7:
                                            return h.trys.push([7, 9, , 10]), eJ(tn.PlayButtonUpsellAgeRestrictionVerificationTriggered), a(u), [4, re({
                                                context: ta,
                                                pageContext: n
                                            })];
                                        case 8:
                                            return h.sent() && window.location.reload(), [3, 10];
                                        case 9:
                                            return h.sent(), v(), a(tr.gameLaunchFallbackUpsellName), [3, 10];
                                        case 11:
                                            v(), eJ(tn.PlayButtonUpsellUnknownRequirement), a(tr.gameLaunchFallbackUpsellName), h.label = 12;
                                        case 12:
                                            return [3, 14];
                                        case 13:
                                            m(!0), eJ(tn.PlayButtonUpsellRestrictedUnplayableTriggered), a(tr.restrictedUnplayableUpsellName), h.label = 14;
                                        case 14:
                                            return [2]
                                    }
                                })
                            })()
                        }, [s, v, t, n]),
                        g = (0, ej.useCallback)(function() {
                            f(!1)
                        }, []),
                        b = (0, ej.useCallback)(function() {
                            m(!1)
                        }, []);
                    return {
                        launchPlayButtonUpsell: y,
                        isSelfUpdateSettingModalOpen: d,
                        navigateToAccountSettings: (0, ej.useCallback)(function() {
                            var e = (0, tc.getAbsoluteUrl)("/my/account#!/privacy");
                            "u" > typeof window && (window.location.href = e, f(!1))
                        }, []),
                        closeSelfUpdateSettingModal: g,
                        isRestrictedUnplayableModalOpen: p,
                        closeRestrictedUnplayableModal: b
                    }
                },
                uM = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.placeId,
                        i = e.rootPlaceId,
                        a = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        l = e.eventProperties,
                        u = e.appsFlyerReferralProperties,
                        s = e.pageContext,
                        c = e.hasShownCompleteIarcRating,
                        d = aS(),
                        f = uU(t),
                        h = f.contentAgeRestriction,
                        p = f.contentMaturityRating,
                        m = f.isFetching,
                        v = f.hasError,
                        y = uD(r, t, s, i, a, o, l, u, void 0 !== c && c),
                        g = y.launchPlayButtonUpsell,
                        b = y.isSelfUpdateSettingModalOpen,
                        w = y.navigateToAccountSettings,
                        E = y.closeSelfUpdateSettingModal,
                        I = y.isRestrictedUnplayableModalOpen,
                        S = y.closeRestrictedUnplayableModal,
                        P = (0, ej.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), g(h, p, v)
                        }, [g, h, p, v]);
                    return !v && m ? (0, rs.jsx)(aA, {
                        buttonClassName: null != n ? n : "game-play-button-action-needed-lg"
                    }) : (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)(aP, {
                            onButtonClick: P,
                            buttonClassName: n
                        }), b && (0, rs.jsx)(uN, {
                            isModalOpen: b,
                            navigateToAccountSettings: w,
                            closeModal: E,
                            translate: d
                        }), I && (0, rs.jsx)(uL, {
                            isModalOpen: I,
                            closeModal: S,
                            translate: d
                        })]
                    })
                };
            uM.defaultProps = {
                buttonClassName: void 0,
                rootPlaceId: void 0,
                privateServerLinkCode: void 0,
                gameInstanceId: void 0,
                eventProperties: {},
                appsFlyerReferralProperties: {},
                hasShownCompleteIarcRating: !1
            };
            var uj = function(e, t) {
                    var n = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2],
                        r = (0, eH.useQuery)({
                            queryKey: ["purchaseProductData", e, t],
                            queryFn: function() {
                                return eD(function() {
                                    var n;
                                    return eM(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                var i, a;
                                                return [4, Promise.all([(i = [e], eD(function() {
                                                    var e;
                                                    return eM(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, e1.getProductInfo(i)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data.data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })()), (a = [t], eD(function() {
                                                    var e;
                                                    return eM(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, e1.getPlaceDetails(a)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })())])];
                                            case 1:
                                                return [2, {
                                                    productInfo: (n = tR.apply(void 0, [r.sent(), 2]))[0],
                                                    productDetails: n[1]
                                                }]
                                        }
                                    })
                                })()
                            },
                            enabled: n,
                            staleTime: 3e4
                        }).data,
                        i = null == r ? void 0 : r.productInfo,
                        a = null == r ? void 0 : r.productDetails;
                    return void 0 === i || void 0 === a ? {
                        isLoading: !0,
                        productInfo: void 0,
                        productDetails: void 0
                    } : {
                        isLoading: !1,
                        productInfo: i,
                        productDetails: a
                    }
                },
                uF = function(e) {
                    var t = e.buttonWidth,
                        n = e.buttonClassName,
                        r = e.iconClassName,
                        i = e.hideButtonText,
                        a = e.hideButtonIcon,
                        o = e.buttonContent,
                        l = e.onClick,
                        u = e.isPurchasing,
                        s = e.redirectUrl;
                    return s ? (0, rs.jsx)("a", {
                        href: s,
                        className: "purchase-button-link",
                        children: (0, rs.jsxs)(rj, {
                            "data-testid": "play-purchase-button",
                            variant: "Emphasis",
                            style: rW,
                            className: rd()(rV(t), n),
                            onClick: function() {
                                return null
                            },
                            isDisabled: u,
                            children: [!a && (0, rs.jsx)("span", {
                                className: r
                            }), !i && (0, rs.jsx)("span", {
                                className: "btn-text",
                                children: o
                            })]
                        })
                    }) : (0, rs.jsxs)(rj, {
                        "data-testid": "play-purchase-button",
                        variant: "Emphasis",
                        style: rW,
                        className: rd()(rV(t), n),
                        onClick: function(e) {
                            l && !u && l(e)
                        },
                        isDisabled: u,
                        children: [!a && (0, rs.jsx)("span", {
                            className: r
                        }), !i && (0, rs.jsx)("span", {
                            className: "btn-text",
                            children: o
                        })]
                    })
                };
            uF.defaultProps = {
                hideButtonText: !1,
                buttonWidth: rz,
                buttonClassName: "game-play-button-purchase-lg",
                iconClassName: "icon icon-regular-robux size-400",
                hideButtonIcon: !1,
                isPurchasing: !1,
                onClick: void 0,
                redirectUrl: void 0
            };
            var uH = function(e) {
                    var t, n, r = e.universeId,
                        i = e.placeId,
                        a = e.productDetails,
                        o = e.translate,
                        l = e.iconClassName,
                        u = e.buttonWidth,
                        s = e.buttonClassName,
                        c = e.hideButtonText,
                        d = e.redirectPurchaseUrl,
                        f = e.showDefaultPurchaseText,
                        h = e.pageContext,
                        p = tR((0, ej.useState)(!1), 2),
                        m = p[0],
                        v = p[1],
                        y = (0, ej.useCallback)(function(e) {
                            return eD(function() {
                                var t, n, o;
                                return eM(this, function(l) {
                                    switch (l.label) {
                                        case 0:
                                            if (e.preventDefault(), e.stopPropagation(), n = null == (t = a.fiatPurchaseData) ? void 0 : t.basePriceId, !i || !n) return [2];
                                            v(!0), l.label = 1;
                                        case 1:
                                            return l.trys.push([1, 3, 4, 5]), rr(r, tr.fiatPurchaseUpsellName, e8.FiatPurchaseRequired, h), [4, e4(i, n)];
                                        case 2:
                                            return (o = l.sent()) && (0, th.isValidStripeCheckoutUrl)(o) && (window.location.href = o), [3, 5];
                                        case 3:
                                            return l.sent(), eJ(tn.PreparePurchaseUrlError), console.error("Error preparing purchase url"), [3, 5];
                                        case 4:
                                            return v(!1), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, [i, a, r, h]);
                    return (0, rs.jsx)(uF, {
                        buttonWidth: u,
                        buttonClassName: s,
                        iconClassName: l,
                        hideButtonText: c,
                        hideButtonIcon: !0,
                        buttonContent: void 0 !== f && f ? o(te.Buy) : null != (t = null == (n = a.fiatPurchaseData) ? void 0 : n.localizedFiatPrice) ? t : "",
                        onClick: d ? void 0 : y,
                        redirectUrl: d,
                        isPurchasing: m
                    })
                },
                uG = window.RobloxItemPurchase,
                uz = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
                uV = (0, ej.forwardRef)(function(e, t) {
                    var n = rb([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        a = r.className,
                        o = r.style,
                        l = r.variant,
                        u = void 0 === l ? "Rectangle" : l,
                        s = r.isAnimated,
                        c = r.width,
                        d = r.height,
                        f = ts(r, ["className", "style", "variant", "isAnimated", "width", "height"]),
                        h = tR(i, 1)[0],
                        p = "Text" === u,
                        m = "Circle" === u,
                        v = {};
                    return p ? (v.height = null != d ? d : "1em", v.width = null != c ? c : "100%") : (void 0 !== c && (v.width = c), void 0 !== d && (v.height = d)), eF().createElement("div", e6(ez({
                        ref: h,
                        "aria-hidden": "true",
                        "data-variant": u
                    }, f), {
                        className: rw("relative clip block bg-[var(--color-common-shimmer)]", p && "radius-xsmall", m && "radius-circle", !p && !m && "radius-small", (void 0 === s || s) && uz, a),
                        style: ez({}, v, o)
                    }))
                });
            uV.displayName = "Skeleton";
            var uW = Error("thumbnail pending"),
                uq = function(e, t) {
                    return t === uW && e < 5
                },
                uK = function() {
                    var e, t;
                    return {
                        promise: new Promise(function(n, r) {
                            e = n, t = r
                        }),
                        resolve: e,
                        reject: t
                    }
                },
                uZ = "150x150",
                uY = "webp",
                uJ = function(e) {
                    var t, n, r, i;
                    return "".concat(e.type, ":").concat(e.targetId, ":").concat(null != (t = e.size) ? t : uZ, ":").concat(null != (n = e.format) ? n : uY, ":").concat(null != (r = e.version) ? r : "", ":").concat(null != (i = e.headShape) ? i : "", ":").concat(e.includeBackground ? "bg" : "", ":").concat(e.includeProfileFrame ? "frame" : "")
                },
                uX = nI({
                    data: (k = nI({
                        requestId: nb(),
                        state: new nS(ez({
                            type: "literal",
                            values: Array.isArray(T = ["Completed", "Pending", "Blocked", "Error", "InReview"]) ? T : [T]
                        }, t3(void 0))),
                        imageUrl: new nP({
                            type: "optional",
                            innerType: new nx({
                                type: "nullable",
                                innerType: nb()
                            })
                        })
                    }), new nw(ez({
                        type: "array",
                        element: k
                    }, t3(void 0))))
                }),
                u$ = function(e, t) {
                    var n = new Map;
                    return e.data.forEach(function(e) {
                        var r = e.requestId,
                            i = e.state,
                            a = e.imageUrl;
                        "Completed" === i ? n.set(r, null != a ? {
                            state: i,
                            imageUrl: a,
                            transportRetries: t
                        } : {
                            state: "Error",
                            transportRetries: t
                        }) : n.set(r, null != a ? {
                            state: i,
                            imageUrl: a,
                            transportRetries: t
                        } : {
                            state: i,
                            transportRetries: t
                        })
                    }), n
                },
                uQ = (_ = {
                    delay: 50,
                    maxSize: 100
                }, O = function(e) {
                    return eD(function() {
                        var t, n, r;
                        return eM(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = eK.Url.parse(eW().thumbnailsApi).getOrThrow().withPath("/v1/batch"), n = e.map(function(e) {
                                        var t, n;
                                        return ez({
                                            requestId: uJ(e),
                                            type: e.type,
                                            targetId: e.targetId,
                                            size: null != (t = e.size) ? t : uZ,
                                            format: null != (n = e.format) ? n : uY
                                        }, null != e.version ? {
                                            version: e.version
                                        } : {}, e.headShape ? {
                                            headShape: e.headShape
                                        } : {}, e.includeBackground ? {
                                            includeBackground: !0
                                        } : {}, e.includeProfileFrame && "AvatarHeadShot" === e.type ? {
                                            includeProfileFrame: !0
                                        } : {})
                                    }), r = 0, [4, eq.post(t, n, uX, {
                                        credentials: "include",
                                        headers: {
                                            Accept: "application/json"
                                        },
                                        retry: function(e, t) {
                                            var n = eq.defaultBrowserRetryDelay(e, t);
                                            return Number.isNaN(n) || (r += 1), n
                                        }
                                    })];
                                case 1:
                                    return [2, u$(i.sent().getOrThrow(), r)]
                            }
                        })
                    })()
                }, R = function(e, t) {
                    var n;
                    return null != (n = e.get(uJ(t))) ? n : {
                        state: "Error"
                    }
                }, o = _, l = O, s = o.delay, c = o.maxSize, d = [], f = uK(), h = function() {
                    var e = f.resolve,
                        t = f.reject,
                        n = d;
                    d = [], f = uK(), l(n).then(e).catch(t)
                }, N = function(e) {
                    0 === d.length && (u = setTimeout(h, s)), d.push(e);
                    var t = f.promise;
                    return null != c && d.length >= c && (clearTimeout(u), h()), t
                }, function(e) {
                    return N(e).then(function(t) {
                        return R(t, e)
                    })
                }),
                u0 = new Set(["GameIcon", "GameThumbnail"]),
                u1 = function(e) {
                    var t = e.type,
                        n = e.format;
                    return eD(function() {
                        var e;
                        return eM(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    if ("webp" !== (e = u0.has(t) ? "webp" : null != n ? n : uY)) return [2, e];
                                    return [4, (null != eg || (eg = new Promise(function(e) {
                                        if (void 0 === tI) return void e(!0);
                                        var t = new tI.Image;
                                        t.onload = function() {
                                            e(t.width > 0 && t.height > 0)
                                        }, t.onerror = function() {
                                            e(!1)
                                        }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
                                    })), eg)];
                                case 1:
                                    return [2, r.sent() ? "webp" : "png"]
                            }
                        })
                    })()
                },
                u2 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                u3 = function() {
                    if (void 0 === tS) return {
                        batchSize: 100,
                        waitMs: 1e3
                    };
                    var e, t, n, r, i, a = tS.getElementsByName("performance")[0],
                        o = u2(null != (e = null == a ? void 0 : a.getAttribute("data-ui-performance-metrics-batch-size")) ? e : ""),
                        l = tR((null != (t = null == a ? void 0 : a.getAttribute("data-ui-performance-metrics-batch-wait-time")) ? t : "").split(":"), 3),
                        u = l[0],
                        s = l[1],
                        c = l[2],
                        d = ((null != (n = u2(null != u ? u : "")) ? n : 0) * 3600 + (null != (r = u2(null != s ? s : "")) ? r : 0) * 60 + (null != (i = u2(null != c ? c : "")) ? i : 0)) * 1e3;
                    return {
                        batchSize: null != o ? o : 100,
                        waitMs: 0 === d ? 1e3 : d
                    }
                },
                u5 = [],
                u4 = !1,
                u6 = function() {
                    if (u4 = !1, 0 !== u5.length) {
                        var e = u5;
                        u5 = [];
                        try {
                            eq.postUntyped(eK.Url.parse("".concat(eW().beaconApi, "/v1/measurements")).getOrThrow(), e, {
                                credentials: "include",
                                keepalive: !0,
                                signal: AbortSignal.timeout(3e3)
                            })
                        } catch (e) {}
                    }
                },
                u8 = function() {
                    var e, t = null == tS ? void 0 : tS.getElementsByName("thumbnail-meta-data")[0],
                        n = void 0 === t ? 10 : u2(null != (e = t.dataset.thumbnailMetricsSampleSize) ? e : "");
                    return null !== n && Math.floor(100 * Math.random()) <= n
                },
                u7 = function(e) {
                    return "".concat("AvatarHeadShot" === e ? "AvatarHeadshot" : e, "_2d")
                },
                u9 = function(e, t) {
                    var n = nD(t);
                    u5.push({
                        metricName: e,
                        jsonData: n.isOk() ? n.value : "{}"
                    });
                    var r = u3(),
                        i = r.batchSize,
                        a = r.waitMs;
                    u5.length >= i ? u6() : u4 || (u4 = !0, setTimeout(u6, a))
                },
                se = function(e) {
                    var t, n = e.targetId,
                        r = e.type,
                        i = e.size,
                        a = e.format,
                        o = e.version,
                        l = e.headShape,
                        u = e.includeBackground,
                        s = e.includeProfileFrame,
                        c = e.altName,
                        d = e.imgClassName,
                        f = e.containerClassName,
                        h = e.onLoad,
                        p = (0, ej.useRef)(Date.now()),
                        m = (0, ej.useRef)(0),
                        v = (0, ej.useRef)(!1),
                        y = (0, ej.useRef)(!1),
                        g = null != u ? u : (null == r ? void 0 : r.toLowerCase()) === "avatarheadshot",
                        b = (0, eH.useQuery)({
                            queryKey: ["thumbnail-2d", r, n, i, a, o, l, g, s],
                            staleTime: 1 / 0,
                            retry: uq,
                            queryFn: function() {
                                return eD(function() {
                                    var e, t;
                                    return eM(this, function(u) {
                                        switch (u.label) {
                                            case 0:
                                                var c;
                                                return [4, (c = {
                                                    type: r,
                                                    targetId: n,
                                                    size: i,
                                                    format: a,
                                                    version: o,
                                                    headShape: l,
                                                    includeBackground: g,
                                                    includeProfileFrame: s
                                                }, eD(function() {
                                                    var e, t;
                                                    return eM(this, function(n) {
                                                        switch (n.label) {
                                                            case 0:
                                                                return e = [ez({}, c)], t = {}, [4, u1(c)];
                                                            case 1:
                                                                return [2, uQ.apply(void 0, [e6.apply(void 0, e.concat([(t.format = n.sent(), t)]))])]
                                                        }
                                                    })
                                                })())];
                                            case 1:
                                                if (t = u.sent(), m.current += null != (e = t.transportRetries) ? e : 0, "Pending" === t.state) throw m.current += 1, uW;
                                                return u8() && u9("ThumbnailStatusCountWebapp", {
                                                    Status: t.state,
                                                    ThumbnailType: u7(r)
                                                }), [2, t]
                                        }
                                    })
                                })()
                            }
                        }),
                        w = b.data,
                        E = b.isError,
                        I = b.error,
                        S = b.isPending,
                        P = b.isLoading;
                    (0, ej.useEffect)(function() {
                        p.current = Date.now(), m.current = 0, v.current = !1, y.current = !1
                    }, [r, n, i, a, o, l, g, s]), (0, ej.useEffect)(function() {
                        !v.current && E && I === uW && (v.current = !0, u8() && u9("ThumbnailTimeoutWebapp", {
                            ThumbnailType: u7(r)
                        }))
                    }, [E, I, r]);
                    var x = null != (t = null == w ? void 0 : w.imageUrl) ? t : null,
                        A = (null == w ? void 0 : w.state) === "Blocked" ? "icon-blocked" : (null == w ? void 0 : w.state) === "InReview" ? "icon-in-review" : (null == w ? void 0 : w.state) === "Error" ? "icon-broken" : E ? I === uW ? "icon-pending" : "icon-broken" : "",
                        C = null != S ? S : P,
                        T = ["thumbnail-2d-container float-left overflow-hidden", void 0 === f ? "" : f, A, C && "thumbnail-2d-loading"].filter(Boolean).join(" ");
                    return (0, rs.jsxs)("span", {
                        className: T,
                        children: [C && (0, rs.jsx)(uV, {
                            className: "thumbnail-2d-skeleton",
                            variant: "Rectangle",
                            width: "100%",
                            height: "100%"
                        }), null != x && "" !== x && (0, rs.jsx)("img", {
                            className: ["size-full", void 0 === d ? "" : d].filter(Boolean).join(" "),
                            src: x,
                            alt: void 0 === c ? "" : c,
                            onLoad: function() {
                                if (!y.current && (null == w ? void 0 : w.state) === "Completed") {
                                    y.current = !0;
                                    var e = u7(r),
                                        t = m.current;
                                    u9("ThumbnailLoadDurationWebapp", {
                                        Status: "Success",
                                        ThumbnailType: e,
                                        Value: String(Date.now() - p.current)
                                    }), u9(0 === t ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === t ? {
                                        ThumbnailType: e
                                    } : {
                                        ThumbnailType: e,
                                        Value: String(t)
                                    })
                                }
                                null == h || h()
                            }
                        })]
                    })
                },
                st = function(e) {
                    var t;
                    return null != (t = null == e ? void 0 : e.price.toString()) ? t : ""
                },
                sn = function(e) {
                    var t = e.universeId,
                        n = e.iconClassName,
                        r = e.buttonWidth,
                        i = e.buttonClassName,
                        a = e.hideButtonText,
                        o = e.redirectPurchaseUrl,
                        l = e.productDetails,
                        u = e.productInfo,
                        s = e.translate,
                        c = e.refetchPlayabilityStatus,
                        d = (0, ej.useRef)(void 0);
                    null != d.current || (d.current = (0, uG.createItemPurchase)());
                    var f = tR(d.current, 2),
                        h = f[0],
                        p = f[1],
                        m = (0, ej.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), p.start()
                        }, [p]);
                    return (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)(uF, {
                            buttonWidth: r,
                            buttonClassName: i,
                            iconClassName: n,
                            hideButtonText: a,
                            buttonContent: st(u),
                            onClick: o ? void 0 : m,
                            redirectUrl: o
                        }), (0, rs.jsx)(h, {
                            translate: s,
                            productId: u.productId,
                            expectedPrice: u.price,
                            thumbnail: (0, rs.jsx)(se, {
                                type: "GameIcon",
                                size: "150x150",
                                targetId: t,
                                imgClassName: "game-card-thumb"
                            }),
                            assetName: l.name,
                            assetType: "Place",
                            sellerName: l.builder,
                            expectedCurrency: 1,
                            expectedSellerId: u.sellerId,
                            onPurchaseSuccess: c,
                            isPlace: !0
                        })]
                    })
                },
                sr = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.iconClassName,
                        i = void 0 === r ? "icon icon-regular-robux size-400" : r,
                        a = e.buttonWidth,
                        o = void 0 === a ? rz : a,
                        l = e.buttonClassName,
                        u = void 0 === l ? "game-play-button-purchase-lg" : l,
                        s = e.refetchPlayabilityStatus,
                        c = e.hideButtonText,
                        d = void 0 !== c && c,
                        f = e.redirectPurchaseUrl,
                        h = e.playabilityStatus,
                        p = e.showDefaultPurchaseText,
                        m = e.pageContext,
                        v = aS(),
                        y = uj(t, n),
                        g = y.productInfo,
                        b = y.productDetails;
                    return y.isLoading ? (0, rs.jsx)(aA, {
                        buttonClassName: u,
                        buttonWidth: o
                    }) : "Fiat" == (h === e8.FiatPurchaseRequired && (null == b ? void 0 : b.fiatPurchaseData) ? "Fiat" : "Robux") ? (0, rs.jsx)(uH, {
                        universeId: t,
                        placeId: n,
                        iconClassName: i,
                        buttonWidth: o,
                        buttonClassName: u,
                        hideButtonText: d,
                        redirectPurchaseUrl: f,
                        productDetails: b,
                        translate: v,
                        showDefaultPurchaseText: void 0 !== p && p,
                        pageContext: m
                    }) : (0, rs.jsx)(sn, {
                        universeId: t,
                        iconClassName: i,
                        buttonWidth: o,
                        buttonClassName: u,
                        hideButtonText: d,
                        redirectPurchaseUrl: f,
                        productDetails: b,
                        productInfo: g,
                        translate: v,
                        refetchPlayabilityStatus: s
                    })
                },
                si = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        o = e.eventProperties,
                        l = e.appsFlyerReferralProperties,
                        u = e.hasShownCompleteIarcRating,
                        s = void 0 !== u && u,
                        c = aS(),
                        d = (0, ej.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), rt(n, t);
                            var u = rl((null == o ? void 0 : o.launchData) != null ? String(o.launchData) : void 0);
                            n4(n, r, i, a, o, u, l, "DemoPlayButtonClick", !1, s)
                        }, [t, n, r, i, a, o, l, s]),
                        f = c(te.PlayDemo) || "Play Demo";
                    return (0, rs.jsx)("button", {
                        type: "button",
                        "data-testid": "demo-play-button",
                        className: "btn-control-lg btn-full-width demo-play-button",
                        onClick: d,
                        children: f
                    })
                },
                sa = function(e, t) {
                    var n = null == tI ? void 0 : tI.IntersectionObserver;
                    if ("function" != typeof n) return function() {};
                    var r = e.element,
                        i = ts(e, ["element"]);
                    try {
                        var a = new n(function(e, n) {
                            var r, i = tR(e, 1)[0];
                            t(null != (r = null == i ? void 0 : i.isIntersecting) && r, n)
                        }, i);
                        return a.observe(r),
                            function() {
                                a.disconnect()
                            }
                    } catch (e) {}
                    return function() {}
                },
                so = ap("PlayButton"),
                sl = function() {
                    so("PlayOnWebImpression")
                },
                su = function() {
                    so("PlayOnWebClick")
                },
                ss = function(e, t, n) {
                    var r = (0, ej.useRef)(!1);
                    (0, ej.useEffect)(function() {
                        r.current = !1
                    }, [t]), (0, ej.useEffect)(function() {
                        if (n && e.current && !r.current) return sa({
                            element: e.current,
                            threshold: .5
                        }, function(e, t) {
                            e && !r.current && (r.current = !0, sl(), t.disconnect())
                        })
                    }, [e, t, n])
                },
                sc = {
                    create: function(e) {
                        var t = e.userId;
                        return eD(function() {
                            return eM(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        var n;
                                        return [4, (n = "wasm-hash-v1:".concat(t), eD(function() {
                                            var e, t;
                                            return eM(this, function(r) {
                                                switch (r.label) {
                                                    case 0:
                                                        return e = Array.from, t = Uint8Array.bind, [4, crypto.subtle.digest("SHA-256", new TextEncoder().encode(n))];
                                                    case 1:
                                                        return [2, e.apply(Array, [new(t.apply(Uint8Array, [void 0, r.sent()])), function(e) {
                                                            return e.toString(16).padStart(2, "0")
                                                        }]).join("")]
                                                }
                                            })
                                        })())];
                                    case 1:
                                        return [2, e.sent().slice(0, 16)]
                                }
                            })
                        })()
                    },
                    verify: function(e, t) {
                        return eD(function() {
                            return eM(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, sc.create(t)];
                                    case 1:
                                        return [2, e === n.sent()]
                                }
                            })
                        })()
                    }
                },
                sd = new Map([
                    ["3f", sc]
                ]),
                sf = function(e) {
                    var t = e.placeId,
                        n = e.rootPlaceId,
                        r = e.universeId,
                        i = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        o = e.eventProperties,
                        l = e.wasmJoinId,
                        u = e.joinData,
                        s = void 0 === u ? rl((null == o ? void 0 : o.launchData) != null ? String(o.launchData) : void 0) : u,
                        c = e.eventContext,
                        d = e.showedMaturityRating;
                    su();
                    var f = ru(t, r, o, s, c),
                        h = f.joinAttemptId,
                        p = f.joinAttemptOrigin,
                        m = new URL("".concat(eW().playWebsite, "/games/start?placeId=").concat(t));
                    s.launchData && m.searchParams.set("launchData", s.launchData), s.eventId && m.searchParams.set("eventId", s.eventId), a && t === n ? m.searchParams.set("gameInstanceId", a) : i && m.searchParams.set("privateServerLinkCode", i), h && m.searchParams.set("joinAttemptId", h), null != p && m.searchParams.set("joinAttemptOrigin", String(p)), l && m.searchParams.set("wasmJoinId", l), void 0 !== d && d && m.searchParams.set("showedMaturityRating", "true"), window.open(m.toString(), "_blank", "noopener")
                },
                sh = function(e) {
                    var t = e.treatmentData,
                        n = e.isModalOpen,
                        r = e.onConfirm,
                        i = e.onDismiss,
                        a = aS();
                    return (0, rs.jsx)(uR, {
                        titleText: t.titleText,
                        bodyText: t.bodyText,
                        primaryButtonText: t.primaryActionText,
                        secondaryButtonText: t.secondaryActionText,
                        closeLabelText: a("Action.Close"),
                        onPrimaryButtonClick: r,
                        onSecondaryButtonClick: i,
                        isModalOpen: n,
                        onCloseModal: i
                    })
                },
                sp = function(e) {
                    return !!e && "string" == typeof e.titleText && e.titleText.length > 0 && "string" == typeof e.bodyText && e.bodyText.length > 0 && "string" == typeof e.primaryActionText && e.primaryActionText.length > 0 && "string" == typeof e.secondaryActionText && e.secondaryActionText.length > 0
                },
                sm = function(e, t, n) {
                    var r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                        i = tR((0, ej.useState)(!1), 2),
                        a = i[0],
                        o = i[1],
                        l = tu(e, !r),
                        u = l.playabilityStatus,
                        s = l.playableUxTreatment,
                        c = l.isFetchingPlayability,
                        d = (0, ej.useCallback)(function(t) {
                            rr(e, t, e8.Playable, n)
                        }, [e, n]);
                    return {
                        doGameLaunchWithPlayableUxTreatment: (0, ej.useCallback)(function() {
                            if (r) return void t();
                            if (c) {
                                t(), eJ(tn.PlayableUxTreatmentPlayabilityStatusStillLoading), d(tr.gameLaunchFallbackUpsellName);
                                return
                            }
                            if (u !== e8.Playable || !(null == s ? void 0 : s.treatment)) return void t();
                            if ("reconfirmLaunchModal" !== s.treatment) {
                                t(), eJ(tn.PlayableUxTreatmentUnknownTreatment), d(tr.gameLaunchFallbackUpsellName);
                                return
                            }
                            if (!sp(s.data)) {
                                t(), eJ(tn.PlayableUxTreatmentMalformedData), d(tr.gameLaunchFallbackUpsellName);
                                return
                            }
                            o(!0), d(tr.reconfirmLaunchModalUpsellName)
                        }, [c, u, s, r, t, d]),
                        playableUxTreatmentModal: (0, ej.useMemo)(function() {
                            return a && s && sp(s.data) ? (0, rs.jsx)(sh, {
                                treatmentData: s.data,
                                isModalOpen: a,
                                onConfirm: function() {
                                    o(!1), t()
                                },
                                onDismiss: function() {
                                    o(!1)
                                }
                            }) : null
                        }, [s, a, t])
                    }
                },
                sv = function(e, t) {
                    var n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.universeId,
                        a = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        l = e.eventProperties,
                        u = e.wasmJoinId,
                        s = e.joinData,
                        c = e.eventContext,
                        d = e.showedMaturityRating,
                        f = (0, ej.useCallback)(function() {
                            sf({
                                placeId: n,
                                rootPlaceId: r,
                                universeId: i,
                                privateServerLinkCode: a,
                                gameInstanceId: o,
                                eventProperties: l,
                                wasmJoinId: u,
                                joinData: s,
                                eventContext: c,
                                showedMaturityRating: d
                            })
                        }, [n, r, i, a, o, l, u, s, c, d]),
                        h = sm(i, f, t);
                    return {
                        playOnWeb: h.doGameLaunchWithPlayableUxTreatment,
                        playableUxTreatmentModal: h.playableUxTreatmentModal
                    }
                },
                sy = function(e) {
                    var t = e.placeId,
                        n = e.rootPlaceId,
                        r = e.universeId,
                        i = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        o = e.eventProperties,
                        l = e.wasmJoinId,
                        u = e.playOnWebVariant,
                        s = e.pageContext,
                        c = e.hasShownCompleteIarcRating,
                        d = aE("Feature.ExperienceDetails"),
                        f = (0, ej.useRef)(null),
                        h = !!l;
                    ss(f, r, h);
                    var p = sv({
                            placeId: t,
                            rootPlaceId: n,
                            universeId: r,
                            privateServerLinkCode: i,
                            gameInstanceId: a,
                            eventProperties: o,
                            wasmJoinId: l,
                            showedMaturityRating: void 0 !== c && c
                        }, s),
                        m = p.playOnWeb,
                        v = p.playableUxTreatmentModal,
                        y = (0, ej.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), m()
                        }, [m]);
                    if (!h) return null;
                    var g = d.dynamic(te.PlayOnWeb, void 0, "Play in browser"),
                        b = u === rq;
                    return (0, rs.jsxs)("div", {
                        className: "play-on-web-button-container",
                        children: [(0, rs.jsx)(rj, {
                            ref: f,
                            "data-testid": "play-on-web-button",
                            variant: b ? "Emphasis" : "Standard",
                            size: "Large",
                            style: rW,
                            className: rd()("btn-full-width play-on-web-button", b ? "game-play-button-lg" : "btn-control-lg"),
                            "aria-label": b ? g : void 0,
                            onClick: y,
                            children: b ? (0, rs.jsx)("span", {
                                className: "icon icon-filled-play-large size-700"
                            }) : g
                        }), (0, rs.jsx)("span", {
                            "data-testid": "play-on-web-beta-notice",
                            className: "text-caption-medium content-muted play-on-web-beta-notice",
                            children: d.dynamic(te.PlayOnWebBetaNotice, void 0, "Play in browser is in beta")
                        }), v]
                    })
                },
                sg = function(e) {
                    var t = e.activeUpsell,
                        n = e.closeUpsell,
                        r = e.creatorId,
                        i = aS(),
                        a = i("Action.Cancel") || "Cancel",
                        o = i("Action.OK") || "OK",
                        l = i("Action.Close") || "Close";
                    return (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)(uR, {
                            titleText: i("Action.Settings") || "Settings",
                            bodyText: i("Message.UpdateSettingsToPlaytest") || "Update your settings to join this Playtest.",
                            primaryButtonText: i("Action.OpenSettings") || "Open Settings",
                            secondaryButtonText: a,
                            closeLabelText: l,
                            onPrimaryButtonClick: function() {
                                n(), ra()
                            },
                            onSecondaryButtonClick: n,
                            isModalOpen: "settings" === t,
                            onCloseModal: n,
                            hasCloseAffordance: !1,
                            orientButtonsVertically: !0
                        }), (0, rs.jsx)(uR, {
                            titleText: i("TrustedFriend.Label.AddTrustedFriend") || "Add trusted friend",
                            bodyText: i("Message.TrustedFriendsRequiredForPlaytest") || "Add this creator as a trusted friend to join the Playtest.",
                            primaryButtonText: void 0 !== r ? i("Action.Add") || "Add" : void 0,
                            secondaryButtonText: void 0 !== r ? a : o,
                            closeLabelText: l,
                            onPrimaryButtonClick: void 0 !== r ? function() {
                                n(), ro(r)
                            } : void 0,
                            onSecondaryButtonClick: n,
                            isModalOpen: "trustedFriends" === t,
                            onCloseModal: n,
                            hasCloseAffordance: !1,
                            orientButtonsVertically: !0
                        })]
                    })
                },
                sb = function(e) {
                    var t = e.creatorId,
                        n = tR((0, ej.useState)(null), 2),
                        r = n[0],
                        i = n[1],
                        a = (0, ej.useCallback)(function() {
                            i(null)
                        }, []);
                    return {
                        openUpdatePlaytestSettingsUpsell: (0, ej.useCallback)(function() {
                            i("settings")
                        }, []),
                        openTrustedFriendsPlaytestUpsell: (0, ej.useCallback)(function() {
                            i("trustedFriends")
                        }, []),
                        playtestUpsellModals: (0, rs.jsx)(sg, {
                            activeUpsell: r,
                            closeUpsell: a,
                            creatorId: t
                        })
                    }
                },
                sw = {},
                sE = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.creatorId,
                        a = e.privatePlaytestInfo,
                        o = e.refetchPlayabilityStatus,
                        l = e.pageContext,
                        u = e.eventProperties,
                        s = void 0 === u ? sw : u,
                        c = e.appsFlyerReferralProperties,
                        d = void 0 === c ? sw : c,
                        f = e.hasShownCompleteIarcRating,
                        h = void 0 !== f && f,
                        p = aS(),
                        m = sb({
                            creatorId: i
                        }),
                        v = m.openUpdatePlaytestSettingsUpsell,
                        y = m.openTrustedFriendsPlaytestUpsell,
                        g = m.playtestUpsellModals,
                        b = (0, ej.useCallback)(function() {
                            var e = rl(null != s.launchData ? String(s.launchData) : void 0);
                            n4(n, r, void 0, void 0, s, e, d, "PlaytestPlayButtonClick", !0, h)
                        }, [d, s, h, n, r]),
                        w = (0, ej.useCallback)(function(e) {
                            if (e.preventDefault(), e.stopPropagation(), a.isPlayable) return void b();
                            var n = a.playabilityStatus,
                                r = ri(n);
                            if (void 0 !== n && void 0 !== r) {
                                if (r === nX) {
                                    rr(t, tr.ageCheckUpsellName, n, l), eD(function() {
                                        return eM(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, re({
                                                        context: ti,
                                                        pageContext: l
                                                    })];
                                                case 1:
                                                    return e.sent() && o(), [3, 3];
                                                case 2:
                                                    return e.sent(), [3, 3];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })();
                                    return
                                }
                                if (r === n$) {
                                    v(), rr(t, tr.updatePlaytestSettingsUpsellName, n, l);
                                    return
                                }
                                y(), rr(t, tr.trustedFriendRequiredUpsellName, n, l)
                            }
                        }, [b, y, v, l, a, o, t]),
                        E = p(te.Playtest) || "Preview";
                    return (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)("button", {
                            type: "button",
                            "data-testid": "playtest-play-button",
                            className: "btn-control-lg btn-full-width playtest-play-button",
                            onClick: w,
                            children: E
                        }), g]
                    })
                },
                sI = function(e, t) {
                    if (void 0 === t) return null;
                    var n, r = e.find(function(e) {
                        var n = e.isEnabled,
                            r = e.primaryStatuses;
                        return n && r.has(t)
                    });
                    return null != (n = null == r ? void 0 : r.render()) ? n : null
                },
                sS = function(e) {
                    var t = e.primaryButton,
                        n = e.secondaryButton,
                        r = e.isPrimaryButtonLoading;
                    return n ? (0, rs.jsxs)("div", {
                        className: "stacked-play-buttons-container",
                        children: [(0, rs.jsx)("div", {
                            className: "stacked-play-button-primary",
                            "data-testid": "stacked-play-button-primary",
                            children: t
                        }), !(void 0 !== r && r) && n]
                    }) : t
                },
                sP = function(e) {
                    var t = e.iconClassName,
                        n = e.buttonWidth,
                        r = e.buttonClassName,
                        i = e.hideButtonText,
                        a = aS();
                    return (0, rs.jsxs)(rj, {
                        "data-testid": "play-unplayable-button",
                        variant: "Utility",
                        style: rW,
                        className: rd()(rV(void 0 === n ? rz : n), "game-play-button-unplayable", void 0 === r ? "game-play-button-unplayable-lg" : r),
                        isDisabled: !0,
                        onClick: function() {
                            return null
                        },
                        children: [(0, rs.jsx)("span", {
                            className: void 0 === t ? "icon icon-filled-circle-slash size-400" : t
                        }), !(void 0 !== i && i) && (0, rs.jsx)("span", {
                            className: "btn-text",
                            children: a(te.Unplayable)
                        })]
                    })
                };
            n(977), n(818);
            (L = eb || (eb = {})).ItemImpressions = "itemImpressions", L.ItemAction = "itemAction", (B = ew || (ew = {})).Games = "Games", B.Home = "Home", B.SearchLanding = "SearchLanding", B.Spotlight = "Spotlight", B.UserProfile = "UserProfile", B.GameDetail = "GameDetail", B.SongList = "SongList", B.SearchPage = "SearchPage", B.PreAuthLanding = "PreAuthLanding", (U = eE || (eE = {})).HomePageSessionInfo = "homePageSessionInfo", U.DiscoverPageSessionInfo = "discoverPageSessionInfo", U.GameSearchSessionInfo = "gameSearchSessionInfo", U.SpotlightPageSessionInfo = "spotlightPageSessionInfo", U.PreAuthLandingPageSessionInfo = "preAuthLandingPageSessionInfo", (D = eI || (eI = {})).ContentType = "contentType", D.Context = "context", D.CollectionId = "collectionId", D.CollectionPosition = "collectionPosition", D.CollectionComponentType = "collectionComponentType", D.InteractionUuid = "interactionUuid", (M = eS || (eS = {})).User = "User", M.Game = "Game", M.Song = "Song", M.Look = "Look", M.Description = "Description", (j = eP || (eP = {})).Online = "online", j.InGame = "inGame", j.InStudio = "inStudio", j.Offline = "offline", (F = ex || (ex = {})).Friend = "friend", F.NotFriend = "notFriend", (H = eA || (eA = {})).ItemIds = "itemIds", H.ItemPositions = "itemPositions", H.RowNumbers = "rowNumbers", H.FeedRowNumbers = "feedRowNumbers", H.PositionsInRow = "positionsInRow", H.PositionsInTopic = "positionsInTopic", H.TotalNumberOfItems = "totalNumberOfItems", (G = eC || (eC = {})).Presences = "presences", G.PresenceUniverseIds = "presenceUniverseIds", G.FriendStatuses = "friendStatuses", G.SourceCarousel = "sourceCarousel", (z = eT || (eT = {})).ItemId = "itemId", z.ItemPosition = "itemPosition", z.ItemComponentType = "itemComponentType", z.RowNumber = "rowNumber", z.FeedRowNumber = "feedRowNumber", z.PositionInRow = "positionInRow", z.PositionInTopic = "positionInTopic", z.TotalNumberOfItems = "totalNumberOfItems", z.ActionType = "actionType", (V = ek || (ek = {})).Presence = "presence", V.PresenceUniverseId = "presenceUniverseId", V.FriendStatus = "friendStatus", V.SourceCarousel = "sourceCarousel";
            var sx = function(e) {
                    try {
                        localStorage.removeItem(e)
                    } catch (e) {}
                },
                sA = function(e) {
                    var t = null;
                    try {
                        t = localStorage.getItem(e)
                    } catch (e) {}
                    return null == t ? null : nU(t).getOrNull()
                },
                sC = function(e) {
                    function t(e) {
                        var n;
                        return tj(this, t), eG(n = tD(this, t, [e.code, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return tH(t, e), t
                }(tz(Error)),
                sT = function(e, t) {
                    var n = nD(t);
                    if (n.isErr()) return nN(new sC({
                        code: "JsonSerialization",
                        error: n.error
                    }));
                    try {
                        return localStorage.setItem(e, n.value), nR(null)
                    } catch (e) {
                        return nN(new sC({
                            code: "Unknown",
                            error: e
                        }))
                    }
                },
                sk = 0,
                s_ = function(e) {
                    sk = Number.MAX_SAFE_INTEGER;
                    var t = sA("expiryList");
                    if (null != t && 0 !== t.version) return nN(new sC({
                        code: "PageRefreshNeeded"
                    }));
                    var n = Date.now(),
                        r = {},
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var l, u, s = Object.entries(null != (l = null == t ? void 0 : t.data) ? l : {})[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) {
                            var c = tR(u.value, 2),
                                d = c[0],
                                f = c[1];
                            if (d === (null == e ? void 0 : e.key)) {
                                var h = e.options.maxAge;
                                if (null != h) {
                                    var p = n + h;
                                    sk = Math.min(sk, p), r[d] = p
                                }
                            } else n >= f ? sx(d) : (sk = Math.min(sk, f), r[d] = f)
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == s.return || s.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return sT("expiryList", {
                        version: 0,
                        data: r
                    })
                },
                sO = function(e) {
                    return Date.now() >= sk && s_(), sA(e)
                },
                sR = "RBX_WASM_DEVICE_PROBE_V".concat(1, "_P").concat(4),
                sN = ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "bigInt", "sharedArrayBuffer", "crossOriginIsolated", "atomics", "webWorkers", "webgpu", "webSocket", "fetch", "audioContext", "audioWorklet", "opfs", "textDecoder", "can2GBAlloc", "can4GBAlloc"],
                sL = [
                    ["Edge", /\bEdg(?:e|A|iOS)?\/(\d+)/],
                    ["Opera", /\bOPR\/(\d+)/],
                    ["SamsungBrowser", /\bSamsungBrowser\/(\d+)/],
                    ["Firefox", /\b(?:Firefox|FxiOS)\/(\d+)/],
                    ["Chrome", /\b(?:Chrome|CriOS)\/(\d+)/],
                    ["Safari", /\bVersion\/(\d+)\b.*\bSafari\//]
                ],
                sB = function() {
                    var e = null != (i = null == tP ? void 0 : tP.userAgent) ? i : "",
                        t = !0,
                        n = !1,
                        r = void 0;
                    try {
                        for (var i, a, o = sL[Symbol.iterator](); !(t = (a = o.next()).done); t = !0) {
                            var l, u = tR(a.value, 2),
                                s = u[0],
                                c = null == (l = u[1].exec(e)) ? void 0 : l[1];
                            if (null != c) return "".concat(s, "/").concat(c)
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
                    return "unknown"
                },
                sU = function(e) {
                    return (void 0 === e ? "undefined" : (0, tU._)(e)) === "object" && null !== e && !Array.isArray(e)
                },
                sD = function(e) {
                    return "number" == typeof e && Number.isFinite(e)
                },
                sM = function(e) {
                    if (!sU(e)) return null;
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var a, o = sN[Symbol.iterator](); !(n = (a = o.next()).done); n = !0) {
                            var l = a.value,
                                u = e[l];
                            if ("boolean" != typeof u) return null;
                            t[l] = u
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
                sj = function(e) {
                    var t = e.isolated,
                        n = e.cpu,
                        r = e.gpu,
                        i = e.memory,
                        a = sM(e.features);
                    return "boolean" == typeof t && null != a && sU(n) && sD(n.effectiveCores) && sD(n.singleThreadScore) && sU(r) && "boolean" == typeof r.webgpuRenders && sD(r.webgpuScore) && sU(i) && (null === i.deviceMemoryGiB || sD(i.deviceMemoryGiB)) && sD(i.maxSharedAllocMiB) ? {
                        isolated: t,
                        features: a,
                        cpu: {
                            effectiveCores: n.effectiveCores,
                            singleThreadScore: n.singleThreadScore
                        },
                        gpu: {
                            webgpuRenders: r.webgpuRenders,
                            webgpuScore: r.webgpuScore
                        },
                        memory: {
                            deviceMemoryGiB: i.deviceMemoryGiB,
                            maxSharedAllocMiB: i.maxSharedAllocMiB
                        }
                    } : null
                };
            sN.map(function(e) {
                return "feature:".concat(e)
            });
            var sF = function(e) {
                    var t = sO(sR);
                    if (!sU(t) || t.browser !== sB() || !sD(t.measuredAt)) return null;
                    var n = t.measuredAt,
                        r = Math.min(sD(t.expiresAt) ? t.expiresAt : n + 1728e5, n + 6048e5);
                    return e >= n && e < r ? sj(t) : null
                },
                sH = new Set(["error", "timeout", "crashed"]),
                sG = function() {
                    var e = sO(sR);
                    return sU(e) && e.browser === sB() && sD(e.failedAt) && sD(e.failureCount) && !(e.failureCount < 1) && sH.has(e.reason) ? ez({
                        browser: e.browser,
                        failedAt: e.failedAt,
                        failureCount: e.failureCount,
                        reason: e.reason
                    }, !0 === e.crashReported && {
                        crashReported: !0
                    }) : null
                },
                sz = function(e, t) {
                    var n = sG();
                    if (null == n) return null;
                    var r = e - n.failedAt,
                        i = n.failureCount >= 2 ? 6048e5 : 36e5;
                    return r >= 0 && r < i && !("crashed" === n.reason && r < t) ? n : null
                },
                sV = function(e, t) {
                    var n, r, i = (n = e.features, t.requiredFeatures.filter(function(e) {
                        return !Object.hasOwn(n, e) || !n[e]
                    }).map(function(e) {
                        return "feature:".concat(e)
                    }));
                    return r = e.memory.deviceMemoryGiB, t.minDeviceMemoryGiB > 0 && (null != r ? r : 0) < t.minDeviceMemoryGiB && i.push("minDeviceMemoryGiB"), e.cpu.effectiveCores < t.minEffectiveCores && i.push("minEffectiveCores"), e.cpu.singleThreadScore < t.minSingleThreadScore && i.push("minSingleThreadScore"), e.gpu.webgpuScore < t.minWebgpuScore && i.push("minWebgpuScore"), t.requireWebgpuRenders && !e.gpu.webgpuRenders && i.push("requireWebgpuRenders"), i
                },
                sW = {
                    enabled: !1,
                    requiredSpec: {
                        requiredFeatures: ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "atomics", "webWorkers", "webgpu", "can2GBAlloc"],
                        minDeviceMemoryGiB: 4,
                        minEffectiveCores: 4,
                        minSingleThreadScore: 0,
                        minWebgpuScore: 0,
                        requireWebgpuRenders: !0
                    },
                    timeoutMs: 1e4
                },
                sq = function() {
                    return sW
                },
                sK = function() {
                    try {
                        return !0
                    } catch (e) {
                        return !1
                    }
                },
                sZ = function() {
                    try {
                        if (!sK()) return !1;
                        var e = Date.now(),
                            t = sF(e);
                        if (null == t) return null == sz(e, sq().timeoutMs) && null;
                        return 0 === sV(t, sq().requiredSpec).length
                    } catch (e) {
                        return null
                    }
                },
                sY = window.Roblox["core-scripts"].util.currentBrowser,
                sJ = "Website.LandingPage",
                sX = function() {
                    var e = (0, ty.getDeviceMeta)();
                    return (null == e ? void 0 : e.isAndroidDevice) === !0 && e.isPhone && !e.isInApp && (0, sY.currentBrowser)() === sY.Browser.Chrome
                },
                s$ = function() {
                    return eD(function() {
                        return eM(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return e.trys.push([0, 2, , 3]), [4, rG().getAllValuesForLayer(sJ)];
                                case 1:
                                    var t;
                                    return [2, !0 === (t = e.sent().IsDownloadPageHidden) || "string" == typeof t && "true" === t.trim().toLowerCase()];
                                case 2:
                                    return e.sent(), eJ(tn.MobileWebSignupLayerReadFailed), [2, !1];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                sQ = function(e, t, n) {
                    var r = tR((0, ej.useState)(function() {
                            return !0 === sZ()
                        }), 1)[0],
                        i = e === e8.GuestProhibited && t === ew.GameDetail && !1 === n && sX() && r,
                        a = (0, eH.useQuery)({
                            queryKey: ["mobileWebSignupForPlay"],
                            queryFn: s$,
                            enabled: i,
                            staleTime: 1 / 0,
                            retry: !1
                        }).data,
                        o = i && void 0 !== a;
                    return {
                        isMobileWebSignupEnabled: i && null != a && a,
                        logMobileWebSignupExposure: (0, ej.useCallback)(function() {
                            if (o) try {
                                rG().logLayerExposure(sJ)
                            } catch (e) {
                                eJ(tn.MobileWebSignupExposureLogFailed)
                            }
                        }, [o])
                    }
                },
                s0 = function() {
                    var e, t = null == (e = rg()) ? void 0 : e.id,
                        n = (0, eH.useQuery)({
                            queryKey: ["wasmJoinId", t],
                            queryFn: function() {
                                var e;
                                return null == t ? Promise.resolve(null) : (e = {
                                    userId: t
                                }, eD(function() {
                                    var t, n, r;
                                    return eM(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!(t = sd.get("3f"))) throw Error("No scheme registered for CURRENT_SCHEME_ID 3f");
                                                return r = (n = "3f").concat, [4, t.create(e)];
                                            case 1:
                                                return [2, r.apply(n, [i.sent()])]
                                        }
                                    })
                                })())
                            },
                            enabled: null != t,
                            staleTime: 1 / 0,
                            retry: !1
                        }),
                        r = n.data;
                    return {
                        wasmJoinId: null != r ? r : void 0,
                        isLoading: n.isInitialLoading
                    }
                },
                s1 = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.playabilityStatus,
                        i = e.pageContext;
                    return (0, rs.jsx)(aP, {
                        onButtonClick: function(e) {
                            return eD(function() {
                                return eM(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            e.preventDefault(), e.stopPropagation(), n.label = 1;
                                        case 1:
                                            return n.trys.push([1, 3, , 4]), rr(t, tr.ageCheckUpsellName, r, i), [4, re({
                                                context: ti,
                                                pageContext: i
                                            })];
                                        case 2:
                                            return n.sent() && window.location.reload(), [3, 4];
                                        case 3:
                                            return n.sent(), [3, 4];
                                        case 4:
                                            return [2]
                                    }
                                })
                            })()
                        },
                        buttonClassName: n
                    })
                },
                s2 = {},
                s3 = new Set([e8.PurchaseRequired, e8.FiatPurchaseRequired, e8.FiatPurchaseDeviceRestricted, e8.ContextualPlayabilityRegionalAvailability]),
                s5 = new Set(Object.values(e8).filter(function(e) {
                    return e !== e8.GuestProhibited
                })),
                s4 = new Set([e8.Playable]),
                s6 = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        o = e.status,
                        l = e.eventProperties,
                        u = void 0 === l ? s2 : l,
                        s = e.appsFlyerReferralProperties,
                        c = void 0 === s ? s2 : s,
                        d = e.iconClassName,
                        f = e.buttonWidth,
                        h = void 0 === f ? rz : f,
                        p = e.buttonClassName,
                        m = void 0 === p ? "game-play-button-lg" : p,
                        v = e.disableLoadingState,
                        y = e.skipPlayabilityFetch,
                        g = e.buttonText,
                        b = void 0 === g ? void 0 : g,
                        w = e.hideIcon,
                        E = e.analyticsCallback,
                        I = void 0 === E ? void 0 : E,
                        S = e.pageContext,
                        P = e.hasShownCompleteIarcRating,
                        x = void 0 !== P && P,
                        A = tR((0, ej.useState)(void 0), 2),
                        C = A[0],
                        T = A[1],
                        k = tR((0, ej.useState)(void 0), 2),
                        _ = k[0],
                        O = k[1],
                        R = tR((0, ej.useState)(void 0), 2),
                        N = R[0],
                        L = R[1],
                        B = tR((0, ej.useState)(void 0), 2),
                        U = B[0],
                        D = B[1],
                        M = tR((0, ej.useState)(void 0), 2),
                        j = M[0],
                        F = M[1],
                        H = tR((0, ej.useState)(void 0), 2),
                        G = H[0],
                        z = H[1],
                        V = tR((0, ej.useState)(void 0), 2),
                        W = V[0],
                        q = V[1],
                        K = tR((0, ej.useState)(void 0), 2),
                        Z = K[0],
                        Y = K[1],
                        J = (0, eH.useQuery)({
                            queryKey: ["tryGetIsVNGLandingRedirectEnabled"],
                            queryFn: rF.tryGetIsVNGLandingRedirectEnabled,
                            retry: !1
                        }).data;
                    (0, ej.useEffect)(function() {
                        eD(function() {
                            var e, n;
                            return eM(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        return r.trys.push([0, 2, , 3]), [4, eD(function() {
                                            var e, n, r, i, a, o, l, u, s, c, d, f, h, p, m, v, y;
                                            return eM(this, function(g) {
                                                switch (g.label) {
                                                    case 0:
                                                        if (e = {
                                                                isUniverseEnabledForVoice: !1,
                                                                isUniverseEnabledForAvatarVideo: !1
                                                            }, void 0 === rg()) return [2, {
                                                            elegibleToSeeVoiceUpsell: !1,
                                                            universePlaceVoiceEnabledSettings: e,
                                                            showAgeVerificationOverlay: !1,
                                                            showVoiceOptInOverlay: !1,
                                                            showAvatarVideoOptInOverlay: !1,
                                                            requireExplicitVoiceConsent: !0,
                                                            useCameraU13Design: !1,
                                                            useVoiceUpsellV2Design: !1
                                                        }];
                                                        return [4, e2()];
                                                    case 1:
                                                        var b;
                                                        if (r = (n = g.sent()).playButtonOverlayWebFlag, i = n.voiceOptInWebFlag, a = n.cameraOptInWebFlag, o = n.cameraOptInWebFlagU13, l = n.requireExplicitVoiceConsent, u = n.useCameraU13Design, s = n.useVoiceUpsellV2Design, !r && !(i || a)) return [2, {
                                                            elegibleToSeeVoiceUpsell: !1,
                                                            universePlaceVoiceEnabledSettings: e,
                                                            showAgeVerificationOverlay: !1,
                                                            showVoiceOptInOverlay: !1,
                                                            showAvatarVideoOptInOverlay: !1,
                                                            requireExplicitVoiceConsent: l,
                                                            useCameraU13Design: u,
                                                            useVoiceUpsellV2Design: s
                                                        }];
                                                        return [4, (b = t, eD(function() {
                                                            var e;
                                                            return eM(this, function(t) {
                                                                switch (t.label) {
                                                                    case 0:
                                                                        return e = {
                                                                            withCredentials: !0,
                                                                            url: "".concat(eW().voiceApi, "/v1/settings/verify/show-age-verification-overlay/").concat(b)
                                                                        }, [4, eX.get(e)];
                                                                    case 1:
                                                                        return [2, t.sent().data]
                                                                }
                                                            })
                                                        })())];
                                                    case 2:
                                                        if (d = (c = g.sent()).showAgeVerificationOverlay, f = c.showVoiceOptInOverlay, h = c.showAvatarVideoOptInOverlay, p = c.elegibleToSeeVoiceUpsell, m = c.universePlaceVoiceEnabledSettings, v = !1, y = !1, !rG().getAllValuesForLayer) return [3, 5];
                                                        return [4, rG().getAllValuesForLayer("Voice.AvatarChat.Upsell")];
                                                    case 3:
                                                        return v = Boolean.apply(void 0, [g.sent().ShouldShowUpsell]), [4, rG().getAllValuesForLayer("Voice.AvatarChat.U13Upsell")];
                                                    case 4:
                                                        y = Boolean.apply(void 0, [g.sent().ShouldShowUpsell]), g.label = 5;
                                                    case 5:
                                                        return [2, {
                                                            elegibleToSeeVoiceUpsell: p,
                                                            universePlaceVoiceEnabledSettings: m,
                                                            showAgeVerificationOverlay: r && d,
                                                            showVoiceOptInOverlay: i && f,
                                                            showAvatarVideoOptInOverlay: h && (a && v || o && y),
                                                            requireExplicitVoiceConsent: l,
                                                            useCameraU13Design: u,
                                                            useVoiceUpsellV2Design: s
                                                        }]
                                                }
                                            })
                                        })()];
                                    case 1:
                                        return T(null != (e = (n = r.sent()).universePlaceVoiceEnabledSettings.isUniverseEnabledForVoice) && e), L(n.elegibleToSeeVoiceUpsell), O(n.showAgeVerificationOverlay), D(n.showVoiceOptInOverlay), F(n.showAvatarVideoOptInOverlay), z(n.requireExplicitVoiceConsent), q(n.useCameraU13Design), Y(n.useVoiceUpsellV2Design), [3, 3];
                                    case 2:
                                        return r.sent(), eJ(tn.PlayButtonShowIdentificationError), L(!1), T(!1), O(!1), D(!1), F(!1), z(!0), q(!1), Y(!1), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        })()
                    }, []);
                    var X = (0, ej.useCallback)(function() {
                            rt(n, t);
                            var e = rl(null != u.launchData ? String(u.launchData) : void 0);
                            n4(n, r, i, a, u, e, c, void 0, !1, x)
                        }, [n, t, u, c, r, i, a, x]),
                        $ = sm(t, X, S, void 0 !== y && y),
                        Q = $.doGameLaunchWithPlayableUxTreatment,
                        ee = $.playableUxTreatmentModal,
                        et = sQ(o, S, J),
                        en = et.isMobileWebSignupEnabled,
                        er = et.logMobileWebSignupExposure;
                    return void 0 !== _ || void 0 !== v && v ? (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsxs)(rj, {
                            "data-testid": "play-button",
                            variant: "Emphasis",
                            style: rW,
                            className: rd()(rV(h), m),
                            onClick: function(e) {
                                return eD(function() {
                                    var t;
                                    return eM(this, function(r) {
                                        var i, a, l, u;
                                        switch (r.label) {
                                            case 0:
                                                if (e.preventDefault(), e.stopPropagation(), o !== e8.Playable) return [3, 7];
                                                if (N && C && rG().getAllValuesForLayer("SocialVoice.VoiceUpsell").then(function() {
                                                        rG().logLayerExposure("SocialVoice.VoiceUpsell")
                                                    }).catch(function() {
                                                        console.error("error logging exposure event in play-join")
                                                    }), !_) return [3, 2];
                                                return [4, eD(function() {
                                                    var e, t;
                                                    return eM(this, function(n) {
                                                        try {
                                                            return t = (e = n9()) ? e.startVerificationFlow() : tg("OpenIdentityVerificationModal", function(e) {
                                                                return {
                                                                    successCallback: function(t, n) {
                                                                        e([t, n])
                                                                    }
                                                                }
                                                            }, [!1, !1]), [2, t]
                                                        } catch (e) {
                                                            return [2, [!1, !1]]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                return (t = tR.apply(void 0, [r.sent(), 2]))[0], t[1] && O(!1), [3, 6];
                                            case 2:
                                                if (!U) return [3, 4];
                                                return [4, (i = null == G || G, a = null != Z && Z, eD(function() {
                                                    var e, t;
                                                    return eM(this, function(n) {
                                                        try {
                                                            return t = (e = n9()) ? e.showVoiceOptInOverlay(i, a) : tg("OpenVoiceOptInOverlay", function(e) {
                                                                return {
                                                                    closeCallback: function(t) {
                                                                        e(t)
                                                                    },
                                                                    requireExplicitVoiceConsent: i,
                                                                    useVoiceUpsellV2Design: a
                                                                }
                                                            }, !1), [2, t]
                                                        } catch (e) {
                                                            return [2, !1]
                                                        }
                                                    })
                                                })())];
                                            case 3:
                                                return r.sent() && D(!1), [3, 6];
                                            case 4:
                                                if (!j) return [3, 6];
                                                return [4, (l = null == G || G, u = null == W || W, eD(function() {
                                                    var e, t;
                                                    return eM(this, function(n) {
                                                        try {
                                                            return t = (e = n9()) ? e.showAvatarVideoOptInOverlay(l, u) : tg("OpenCameraOptInOverlay", function(e) {
                                                                return {
                                                                    closeCallback: function(t) {
                                                                        e(t)
                                                                    },
                                                                    requireExplicitCameraConsent: l,
                                                                    useCameraU13Design: u
                                                                }
                                                            }, !1), [2, t]
                                                        } catch (e) {
                                                            return [2, !1]
                                                        }
                                                    })
                                                })())];
                                            case 5:
                                                r.sent() && F(!1), r.label = 6;
                                            case 6:
                                                return Q(), [3, 8];
                                            case 7:
                                                o === e8.GuestProhibited && (J ? rF.navigateToLoginWithRedirect() : (er(), en ? n7(n) : n6(n, c, x))), r.label = 8;
                                            case 8:
                                                return I && I(), [2]
                                        }
                                    })
                                })()
                            },
                            children: [!(void 0 !== w && w) && (0, rs.jsx)("span", {
                                className: void 0 === d ? "icon icon-filled-play-large size-700" : d
                            }), b && (0, rs.jsx)("span", {
                                className: "play-button-text",
                                children: b
                            })]
                        }), (0, rs.jsx)("div", {
                            id: "id-verification-container"
                        }), ee]
                    }) : (0, rs.jsx)(aA, {
                        buttonClassName: m,
                        buttonWidth: h
                    })
                },
                s8 = function(e, t) {
                    var n = t.playabilityStatus,
                        r = t.shouldShowVpcPlayButtonUpsells,
                        i = t.shouldShowNoticeAgreementIfPlayable,
                        a = t.unplayableDisplayText;
                    if (void 0 !== n) {
                        if (n === e8.Playable && i) return {
                            message: e(e9),
                            testId: "play-contextual-message"
                        };
                        if (a) return {
                            message: a,
                            testId: "play-server-message"
                        };
                        if (n !== e8.ContextualPlayabilityCoreGated && rn(n, r)) return {
                            message: e(Object.hasOwn(e7, n) ? e7[n] : e7[e8.UnplayableOtherReason]),
                            testId: "play-error"
                        }
                    }
                },
                s7 = window.Roblox["core-scripts"].util.elementVisibility,
                s9 = function(e, t) {
                    var n = t.universeId,
                        r = t.playabilityStatus,
                        i = t.pageContext,
                        a = t.attributionId,
                        o = t.contextualMessage,
                        l = (0, ej.useRef)(!1);
                    (0, ej.useEffect)(function() {
                        l.current = !1
                    }, [n, r, i, a, o]), (0, ej.useEffect)(function() {
                        if (e.current && !l.current && o) {
                            var t = null;
                            return t = (0, s7.observeVisibility)({
                                    element: e.current,
                                    threshold: .5
                                }, function(e) {
                                    e && !l.current && (l.current = !0, (0, tf.sendEventWithTarget)("playButtonContextualMessageImpression", i, {
                                        universeId: n,
                                        playabilityStatus: r,
                                        contextualMessage: o,
                                        attributionId: a
                                    }), null == t || t(), t = null)
                                }),
                                function() {
                                    null == t || t()
                                }
                        }
                    }, [e, n, r, i, a, o])
                };

            function ce(e) {
                var t = new(eL()).Deferred;
                return eB.Hybrid.Game.launchGame(e, function() {
                    t.resolve(e)
                }), t
            }
            var ct = {
                isJoinAttemptIdEnabled: !1,
                joinMultiplayerGame: function(e) {
                    var t = !0 === e.isPlayTogetherGame,
                        n = {
                            requestType: eB.Hybrid.Game.LAUNCH_MODES.SIMPLE_GAME,
                            placeId: e.placeId.toString(),
                            isPlayTogetherGame: t,
                            browserTrackerId: eB.Cookies.getBrowserTrackerId()
                        };
                    return e.joinAttemptId && (n.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (n.joinAttemptOrigin = e.joinAttemptOrigin), ce(n)
                },
                followPlayerIntoGame: function(e) {
                    var t = {
                        requestType: eB.Hybrid.Game.LAUNCH_MODES.FOLLOW_USER,
                        userId: e.userId.toString(),
                        browserTrackerId: eB.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), ce(t)
                },
                joinGameInstance: function(e) {
                    var t = !0 === e.isPlayTogetherGame,
                        n = {
                            requestType: eB.Hybrid.Game.LAUNCH_MODES.GAME_INSTANCE,
                            placeId: e.placeId.toString(),
                            instanceId: e.gameId,
                            isPlayTogetherGame: t,
                            browserTrackerId: eB.Cookies.getBrowserTrackerId()
                        };
                    return e.joinAttemptId && (n.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (n.joinAttemptOrigin = e.joinAttemptOrigin), ce(n)
                },
                joinPrivateGame: function(e) {
                    var t = {
                        requestType: eB.Hybrid.Game.LAUNCH_MODES.PRIVATE_SERVER,
                        placeId: e.placeId.toString(),
                        accessCode: e.accessCode,
                        browserTrackerId: eB.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), ce(t)
                },
                playTogetherGame: function(e) {
                    var t = {
                        requestType: eB.Hybrid.Game.LAUNCH_MODES.SIMPLE_GAME,
                        placeId: e.placeId.toString(),
                        conversationId: e.conversationId.toString(),
                        browserTrackerId: eB.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), ce(t)
                }
            };
            eL()(document).ready(function() {
                e_ = new eB.TranslationResourceProvider().getTranslationResource("Feature.GameLaunchGuestMode")
            });
            var cn = {
                    restrictGuests: function(e) {
                        var t = new(eL()).Deferred;
                        return eB.CurrentUser.isAuthenticated ? t.resolve(e) : eB.Dialog.open({
                            titleText: e_.get("Heading.Dialog.SignUpOrLogin"),
                            bodyContent: e_.get("Description.Dialog.ConnectionsSignUpOrLogin"),
                            cssClass: "soli-modal",
                            acceptColor: eB.Dialog.green,
                            acceptText: e_.get("Action.Dialog.SignUp"),
                            declineText: e_.get("Action.Dialog.Login"),
                            onDecline: function() {
                                eB.FormEvents && eB.FormEvents.SendInteractionClick("gameDetails", "gameLaunch_login");
                                var e = "/login?returnurl=" + encodeURIComponent(window.location.origin + window.location.pathname + window.location.search);
                                window.location.href = eB.Endpoints ? eB.Endpoints.getAbsoluteUrl(e) : e
                            },
                            onAccept: function() {
                                var e;
                                eB.FormEvents && eB.FormEvents.SendInteractionClick("gameDetails", "gameLaunch_signup"), e = "/CreateAccount?returnurl=" + encodeURIComponent(window.location.origin + window.location.pathname + window.location.search), window.location.href = eB.Endpoints ? eB.Endpoints.getAbsoluteUrl(e) : e
                            }
                        }), t
                    }
                },
                cr = window.CoreUtilities,
                ci = {
                    gameLaunchInterface: null,
                    gameLaunchLogger: null,
                    initialized: new Promise(function(e) {
                        eO = e
                    })
                };

            function ca(e, t, n) {
                var r = e6(ez({}, e), {
                    joinAttemptId: null != t ? t : cr.uuidService.generateRandomUuid()
                });
                return n && (r.joinAttemptOrigin = n), r
            }

            function co(e, t, n) {
                var r, i, a = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                    o = arguments.length > 4 && void 0 !== arguments[4] && arguments[4],
                    l = arguments.length > 5 && void 0 !== arguments[5] && arguments[5],
                    u = arguments.length > 6 && void 0 !== arguments[6] ? arguments[6] : "",
                    s = arguments.length > 7 && void 0 !== arguments[7] ? arguments[7] : "";
                a && o && (r = {
                    url: "".concat(eB.EnvironmentUrls.gameJoinApi, "/v1/team-create-preemptive"),
                    withCredentials: !0,
                    headers: {
                        Accept: "application/json",
                        "Content-Type": "application/json"
                    }
                }, i = {
                    gameJoinAttemptId: cr.uuidService.generateRandomUuid(),
                    placeId: e
                }, cr.httpService.post(r, i)), ci.gameLaunchInterface.editGameInStudio(e, t, n, a && l, u, s)
            }

            function cl(e, t, n, r, i, a, o, l, u) {
                var s = {
                    placeId: e,
                    launchData: null == a ? void 0 : a.launchData,
                    eventId: null == a ? void 0 : a.eventId,
                    isPlayTogetherGame: !0 === n,
                    referredByPlayerId: o
                };
                return !0 === l && (s.isEarlyTesting = "true"), !0 === u && (s.showedMaturityRating = "true"), ci.gameLaunchInterface.isJoinAttemptIdEnabled && (s = ca(s, r, i)), cn.restrictGuests(s).then(function(e) {
                    return ci.gameLaunchInterface.joinMultiplayerGame(e, null == a ? void 0 : a.getPlayOnWeb)
                })
            }
            eL().fn.bindGameLaunch = function() {
                return this.find(".VisitButtonPlayGLI").click(function() {
                    var e = eL()(this);
                    cl(e.attr("placeid"), e.data("is-membership-level-ok"))
                }), this.find(".VisitButtonEditGLI").click(function() {
                    var e = eL()(this);
                    co(e.attr("placeid"), e.data("universeid"), !!e.data("allowupload"))
                }), this
            }, eL()(document).ready(function() {
                eL()("body").bindGameLaunch()
            }), Object.assign(ci, {
                authenticationChecker: cn,
                joinMultiplayerGame: cl,
                openStudio: function() {
                    ci.gameLaunchInterface.openStudio()
                },
                openPluginInStudio: function(e) {
                    ci.gameLaunchInterface.openPluginInStudio(e)
                },
                editGameInStudio: co,
                followPlayerIntoGame: function(e, t, n) {
                    var r = {
                        userId: e
                    };
                    return ci.gameLaunchInterface.isJoinAttemptIdEnabled && (r = ca(r, t, n)), cn.restrictGuests(r).then(ci.gameLaunchInterface.followPlayerIntoGame)
                },
                joinGameInstance: function(e, t, n, r, i, a, o, l) {
                    var u = {
                        placeId: e,
                        gameId: t,
                        isPlayTogetherGame: !0 === r,
                        referredByPlayerId: o
                    };
                    return ci.gameLaunchInterface.isJoinAttemptIdEnabled && (u = ca(u, i, a)), cn.restrictGuests(u).then(function(e) {
                        return ci.gameLaunchInterface.joinGameInstance(e, l)
                    })
                },
                joinPrivateGame: function(e, t, n, r, i, a) {
                    return eD(function() {
                        var o;
                        return eM(this, function(l) {
                            switch (l.label) {
                                case 0:
                                    return [4, ci.initialized];
                                case 1:
                                    return l.sent(), o = {
                                        placeId: e,
                                        accessCode: t,
                                        linkCode: n
                                    }, ci.gameLaunchInterface.isJoinAttemptIdEnabled && (o = ca(o, r, i)), [2, ci.gameLaunchInterface.joinPrivateGame(o, a)]
                            }
                        })
                    })()
                },
                playTogetherGame: function(e, t, n, r) {
                    var i = {
                        placeId: e,
                        conversationId: t
                    };
                    return ci.gameLaunchInterface.isJoinAttemptIdEnabled && (i = ca(i, n, r)), cn.restrictGuests(i).then(ci.gameLaunchInterface.playTogetherGame)
                },
                setGameLaunchInterface: function(e) {
                    ci.gameLaunchInterface = e, eO()
                },
                setGameLaunchLogger: function(e) {
                    ci.gameLaunchLogger = e
                },
                tryAssetInStudio: function(e) {
                    ci.gameLaunchInterface.tryAssetInStudio(e)
                },
                isJoinAttemptIdEnabled: function() {
                    var e;
                    return null == (e = ci.gameLaunchInterface) ? void 0 : e.isJoinAttemptIdEnabled
                },
                startClientAttemptedEvent: "startClientAttempted",
                startClientFailedEvent: "startClientFailed",
                startClientSucceededEvent: "startClientSucceeded",
                beginInstallEvent: "beginInstall",
                successfulInstallEvent: "successfulInstall",
                manualDownloadEvent: "manualDownload"
            });
            var cu = function(e) {
                    var t, n = "".concat(e, "="),
                        r = null == (t = document.cookie.split("; ").find(function(e) {
                            return e.startsWith(n)
                        })) ? void 0 : t.slice(n.length);
                    return null == r ? null : {
                        name: e,
                        value: decodeURIComponent(r)
                    }
                },
                cs = function() {
                    var e = cu("RBXcb");
                    if (null == e || "" === e.value) return !1;
                    var t = e.value.split("&").find(function(e) {
                        return "GoogleAnalytics" === e.split("=")[0]
                    });
                    return "true" === (null == t ? void 0 : t.split("=")[1])
                },
                cc = {
                    lastContext: "unknown",
                    contextCategories: {
                        joinUser: "JoinUser"
                    }
                };

            function cd(e, t, n, r, i, a) {
                var o, l, u;
                null !== t && "" !== t && "unknown" !== t && (cc.lastContext = t), eB.EventStream.SendEvent(e, cc.lastContext, ez({
                    lType: "protocol",
                    pid: n,
                    refuid: r,
                    pg: (o = window.location.pathname.toLowerCase(), l = "profile", -1 !== (u = o.lastIndexOf(l)) && o.length === u + l.length ? l : 0 === o.indexOf("/develop") ? "develop" : 0 === o.indexOf("/discover") ? "games" : "gameDetail"),
                    joinAttemptId: i
                }, null != a && {
                    actionType: a
                }))
            }
            Object.assign(cc, {
                SendGamePlayIntent: function(e, t, n, r, i) {
                    cd("gamePlayIntent", e, t, n, r, i), eL()(document).trigger("playButton:gamePlayIntent")
                },
                SendDevelopIntent: function(e, t) {
                    cd("developIntent", e, t)
                },
                SendInstallBegin: function(e, t) {
                    cd("installBegin", e, t)
                },
                SendInstallSuccess: function(e, t) {
                    cd("installSuccess", e, t)
                },
                SendClientStartAttempt: function(e, t) {
                    cd("clientStartAttempt", e, t)
                },
                SendClientStartSuccessWeb: function(e, t) {
                    cd("clientStartSuccessWeb", e, t)
                },
                SendManualDownloadClick: function(e, t) {
                    cd("manualDownload", e, t)
                }
            });
            var cf = {
                    logToConsoleEnabled: !1,
                    logToGAEnabled: !0,
                    logToEphemeralCountersEnabled: !0
                },
                ch = {};
            ch[ci.startClientAttemptedEvent] = ["GameLaunchAttempt_<os>", "GameLaunchAttempt_<os>_<launchmethod>"], ch[ci.startClientSucceededEvent] = ["GameLaunchSuccessWeb_<os>", "GameLaunchSuccessWeb_<os>_<launchmethod>"];
            var cp = {};
            eB.GaEventSettings.gaLaunchAttemptAndLaunchSuccessEnabled && (cp[ci.startClientAttemptedEvent] = "Launch Attempt", cp[ci.startClientSucceededEvent] = "Launch Success"), cp[ci.beginInstallEvent] = "Install Begin", cp[ci.successfulInstallEvent] = "Install Success", cp[ci.manualDownloadEvent] = "Manual Download";
            var cm = {};

            function cv(e) {
                cf.logToConsoleEnabled && console.log(e)
            }

            function cy(e, t) {
                if (cf.logToEphemeralCountersEnabled) {
                    var n, r = eL()("#PlaceLauncherStatusPanel").data("os-name");
                    "Windows" === r && (r = "Win32");
                    var i = e;
                    i = (i = i.replace("<os>", r)).replace("<launchmethod>", t), (null == (n = window.EventTracker) ? void 0 : n.fireEvent) && window.EventTracker.fireEvent(i)
                }
            }

            function cg(e, t, n, r) {
                cs() && void 0 !== window.GoogleAnalyticsEvents && cf.logToGAEnabled && window.GoogleAnalyticsEvents.FireEvent && window.GoogleAnalyticsEvents.FireEvent([e, t, n, r])
            }

            function cb(e, t) {
                cv("".concat(e.type, ": ").concat(JSON.stringify(t))), ch[e.type] && eL().each(ch[e.type], function(e, n) {
                    cy(n, t.launchMethod)
                }), cp[e.type] && cg(t.launchMethod, cp[e.type], t.params.launchMode, 0), cm[e.type] && cm[e.type](null, t.params.placeId)
            }
            cm[ci.startClientAttemptedEvent] = cc.SendClientStartAttempt, cm[ci.startClientSucceededEvent] = cc.SendClientStartSuccessWeb, cm[ci.beginInstallEvent] = cc.SendInstallBegin, cm[ci.successfulInstallEvent] = cc.SendInstallSuccess, cm[ci.manualDownloadEvent] = cc.SendManualDownloadClick, Object.assign(cf, {
                logToConsole: cv,
                logToEphemeralCounters: cy,
                logToGA: cg
            }), eL()(document).ready(function() {
                var e = [ci.startClientAttemptedEvent, ci.startClientFailedEvent, ci.startClientSucceededEvent, ci.beginInstallEvent, ci.successfulInstallEvent, ci.manualDownloadEvent];
                eL()(ci).on(e.join(" "), cb)
            });
            var cw = function() {
                    var e = "click";
                    eL()("body").on(e, ".VisitButtonPlay, .VisitButtonPlayGLI", function() {
                        var e, t = eL()(this);
                        if ((t.hasClass("VisitButtonPlay") || t.hasClass("VisitButtonPlayGLI")) && (e = "PlayButton"), e) {
                            var n = eL()(this).attr("placeid"),
                                r = eB.UrlParser ? eB.UrlParser.getParameterValueByName("rbxp") : null;
                            cc.SendGamePlayIntent(e, n, r)
                        }
                    }), eL()("body").on(e, ".VisitButtonEdit, .VisitButtonEditGLI", function() {
                        var e = eL()(this).attr("placeid");
                        cc.SendDevelopIntent("Edit", e)
                    }), eL()("#rbx-running-games").on(e, ".rbx-game-server-item .rbx-game-server-join", function() {
                        var e = eL()(this).data("placeid");
                        e && cc.SendGamePlayIntent("JoinInstance", e)
                    }), eL()("#rbx-friends-running-games").on(e, ".rbx-friends-game-server-item .rbx-friends-game-server-join", function() {
                        var e = eL()(this).data("placeid");
                        e && cc.SendGamePlayIntent("JoinInstance", e)
                    }), eL()("#game-instances").on(e, "#rbx-vip-servers .rbx-vip-server-item .rbx-vip-server-join", function() {
                        var e = eL()(this).data("placeid");
                        e && cc.SendGamePlayIntent("PrivateServer", e)
                    })
                },
                cE = window.Roblox["core-scripts"].react,
                cI = "u" > typeof window ? window.navigator.userAgent : "",
                cS = /Mac OS X/i.test(cI),
                cP = /Windows NT/i.test(cI);
            /Linux/i.test(cI) && /Android/i.test(cI);
            var cx = /Android/i.test(cI),
                cA = /iPhone|iPad|iPod/i.test(cI),
                cC = function(e) {
                    var t = e.alt,
                        n = void 0 === t ? "App Icon" : t,
                        r = e.className,
                        i = e.title,
                        a = e.style;
                    return eF().createElement("div", {
                        className: "app-icon-bluebg app-icon-".concat(cS ? "mac" : cP ? "windows" : cA ? "ios" : cx ? "android" : "windows", " ").concat(void 0 === r ? "" : r),
                        role: "img",
                        "aria-label": n,
                        title: (void 0 === i ? "" : i) || n,
                        style: void 0 === a ? {} : a
                    })
                },
                cT = ["Feature.GameLaunchGuestMode", "Common.VisitGame", "CommonUI.Controls", "Feature.ExperienceDetails", "Feature.DownloadLanding"],
                ck = ["Common.VisitGame", "CommonUI.Controls"],
                c_ = {
                    Unknown: 1,
                    WindowsDirectDownload: 2,
                    WindowsStore: 3,
                    MacDirectDownload: 4,
                    AppleAppStore: 5,
                    GooglePlayStore: 6,
                    AmazonAppStore: 7
                },
                cO = {
                    downloadPageHeader: "Heading.DownloadPage",
                    appStoreLinksHeader: "Heading.AppStoreLinks",
                    windowsDownloadLabel: "Action.DownloadWindowsApp",
                    windowsDownloadLink: (0, tc.getAbsoluteUrl)("/download/client?os=win"),
                    macDownloadLabel: "Action.DownloadMacApp",
                    macDownloadLink: (0, tc.getAbsoluteUrl)("/download/client?os=mac"),
                    androidAppDownloadLabel: "Action.DownloadAndroidApp",
                    amazonStoreLink: "Link.AmazonStoreRobloxApp",
                    googlePlayStoreLink: "Link.GooglePlayStoreRobloxApp",
                    iOSDownloadLabel: "Action.DownloadiOSApp",
                    appleAppStoreLink: "Link.AppleAppStoreRobloxApp",
                    downloadConfirmationHeader: "Heading.DownloadConfirmation",
                    followInstallStepsLabel: "Label.FollowInstallSteps",
                    retryDownloadLabel: "Label.RetryDownload",
                    installInstructionsHeader: "Heading.InstallInstructions",
                    mobileAppDownloadOptionHeading: "Heading.MobileAppDownloadOption",
                    mobileAppQrCodeLabel: "Label.MobileAppQrCode"
                },
                cR = (eG(eR = {}, c_.WindowsDirectDownload, {
                    href: cO.windowsDownloadLink,
                    title: cO.windowsDownloadLabel,
                    name: "windows",
                    icon: "icon-filled-microsoft",
                    legacyIcon: "icon-logo-win",
                    isDirectDownload: !0
                }), eG(eR, c_.MacDirectDownload, {
                    href: cO.macDownloadLink,
                    title: cO.macDownloadLabel,
                    name: "mac",
                    icon: "icon-filled-apple",
                    legacyIcon: "icon-logo-apple",
                    isDirectDownload: !0
                }), eG(eR, c_.AmazonAppStore, {
                    href: cO.amazonStoreLink,
                    title: cO.androidAppDownloadLabel,
                    name: "amazonStore",
                    icon: "icon-filled-amazon",
                    legacyIcon: "icon-logo-android",
                    isDirectDownload: !1
                }), eG(eR, c_.GooglePlayStore, {
                    href: cO.googlePlayStoreLink,
                    title: cO.androidAppDownloadLabel,
                    name: "android",
                    icon: "icon-filled-android",
                    legacyIcon: "icon-logo-android",
                    isDirectDownload: !1
                }), eG(eR, c_.AppleAppStore, {
                    href: cO.appleAppStoreLink,
                    title: cO.iOSDownloadLabel,
                    name: "iOS",
                    icon: "icon-filled-apple",
                    legacyIcon: "icon-logo-apple",
                    isDirectDownload: !1
                }), eR),
                cN = function(e) {
                    var t, n = e.translate;
                    return (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsxs)("div", {
                            className: "flex flex-col gap-small",
                            children: [(0, rs.jsx)("h3", {
                                className: "text-label-large content-emphasis padding-none",
                                children: n("Heading.MobileAppDownloadOption")
                            }), (0, rs.jsx)("p", {
                                className: "text-body-medium",
                                children: n("Label.MobileAppQrCode")
                            })]
                        }), (0, rs.jsx)("div", {
                            className: "flex grow justify-center items-center bg-shift-100 radius-medium padding-x-large",
                            children: (0, rs.jsx)("div", {
                                className: "radius-medium padding-small bg-[white]",
                                children: (0, rs.jsx)("img", {
                                    className: "size-2100",
                                    src: "string" == typeof(t = "https://images.rbxcdn.com/6674b8e189bf79c6.png") ? t : t.src,
                                    alt: ""
                                })
                            })
                        })]
                    })
                },
                cL = function() {
                    function e(t, n) {
                        tj(this, e), eG(this, "url", void 0), eG(this, "searchParams", void 0), this.url = t, this.searchParams = n
                    }
                    return nT(e, [{
                        key: "href",
                        get: function() {
                            return this.url.href
                        }
                    }, {
                        key: "scheme",
                        get: function() {
                            return this.url.protocol
                        }
                    }, {
                        key: "authority",
                        get: function() {
                            return this.url.host
                        }
                    }, {
                        key: "host",
                        get: function() {
                            return this.url.hostname
                        }
                    }, {
                        key: "port",
                        get: function() {
                            return this.url.port
                        }
                    }, {
                        key: "path",
                        get: function() {
                            return this.url.pathname
                        }
                    }, {
                        key: "query",
                        get: function() {
                            return this.url.search
                        }
                    }, {
                        key: "fragment",
                        get: function() {
                            return this.url.hash
                        }
                    }, {
                        key: "toMutable",
                        value: function() {
                            return new URL(this.url)
                        }
                    }, {
                        key: "toString",
                        value: function() {
                            return this.url.toString()
                        }
                    }, {
                        key: "toJson",
                        value: function() {
                            return this.url.toJSON()
                        }
                    }]), e
                }(),
                cB = function(e) {
                    return rf(new URLSearchParams(e))
                },
                cU = function(e) {
                    return Array.isArray(e)
                },
                cD = function(e) {
                    return String(e)
                },
                cM = ["__proto__", "prototype", "constructor"],
                cj = function(e) {
                    return cB(tY(e.entries()).filter(function(e) {
                        var t = tR(e, 2),
                            n = t[0],
                            r = t[1];
                        return !cM.includes(n) && !cM.includes(r)
                    }))
                },
                cF = function() {
                    function e(t) {
                        tj(this, e), eG(this, "searchParams", void 0), this.searchParams = t
                    }
                    return nT(e, [{
                        key: "resolveName",
                        value: function(e, t) {
                            if ("caseSensitive" === t || this.searchParams.has(e)) return e;
                            var n = e.toLowerCase(),
                                r = !0,
                                i = !1,
                                a = void 0;
                            try {
                                for (var o, l = this.searchParams.keys()[Symbol.iterator](); !(r = (o = l.next()).done); r = !0) {
                                    var u = o.value;
                                    if (u.toLowerCase() === n) return u
                                }
                            } catch (e) {
                                i = !0, a = e
                            } finally {
                                try {
                                    r || null == l.return || l.return()
                                } finally {
                                    if (i) throw a
                                }
                            }
                            return e
                        }
                    }, {
                        key: "size",
                        get: function() {
                            return this.searchParams.size
                        }
                    }, {
                        key: "get",
                        value: function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "caseInsensitive";
                            return this.searchParams.get(this.resolveName(e, t))
                        }
                    }, {
                        key: "getAll",
                        value: function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "caseInsensitive";
                            if ("caseSensitive" === t) return this.searchParams.getAll(e);
                            var n = e.toLowerCase();
                            return tY(this.searchParams.entries()).filter(function(e) {
                                return tR(e, 1)[0].toLowerCase() === n
                            }).map(function(e) {
                                return tR(e, 2)[1]
                            })
                        }
                    }, {
                        key: "has",
                        value: function(e, t) {
                            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive";
                            return this.searchParams.has(this.resolveName(e, n), void 0 === t ? void 0 : cD(t))
                        }
                    }, {
                        key: "copyAndAppend",
                        value: function(t, n) {
                            var r = cB(this.searchParams);
                            return r.append(t, cD(n)), e.fromUnique(r)
                        }
                    }, {
                        key: "copyAndAppendAll",
                        value: function(t) {
                            var n = (0, tM._)(t, URLSearchParams) || (0, tM._)(t, e) || cU(t) ? t : Object.entries(t);
                            return e.new(tY(this.searchParams).concat(tY(n)))
                        }
                    }, {
                        key: "copyAndSet",
                        value: function(t, n) {
                            var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive";
                            if ("caseSensitive" === r) {
                                var i = cB(this.searchParams);
                                return i.set(t, cD(n)), e.fromUnique(i)
                            }
                            var a = t.toLowerCase(),
                                o = [],
                                l = !1,
                                u = !0,
                                s = !1,
                                c = void 0;
                            try {
                                for (var d, f = this.searchParams.entries()[Symbol.iterator](); !(u = (d = f.next()).done); u = !0) {
                                    var h = tR(d.value, 2),
                                        p = h[0],
                                        m = h[1];
                                    p.toLowerCase() !== a ? o.push([p, m]) : l || (o.push([t, cD(n)]), l = !0)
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
                            return l || o.push([t, cD(n)]), e.fromUnique(cB(o))
                        }
                    }, {
                        key: "copyAndDelete",
                        value: function(t, n) {
                            var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive",
                                i = t.toLowerCase(),
                                a = void 0 === n ? void 0 : cD(n),
                                o = function(e) {
                                    var n = tR(e, 2),
                                        o = n[0],
                                        l = n[1];
                                    return ("caseSensitive" === r ? o === t : o.toLowerCase() === i) && (void 0 === a || l === a)
                                },
                                l = tY(this.searchParams.entries());
                            return l.some(o) ? e.fromUnique(cB(l.filter(function(e) {
                                return !o(e)
                            }))) : this
                        }
                    }, {
                        key: "toSorted",
                        value: function() {
                            var t = cB(this.searchParams);
                            return t.sort(), e.fromUnique(t)
                        }
                    }, {
                        key: "toMutable",
                        value: function() {
                            return new URLSearchParams(this.searchParams)
                        }
                    }, {
                        key: "toString",
                        value: function() {
                            return this.searchParams.toString()
                        }
                    }, {
                        key: Symbol.iterator,
                        value: function() {
                            return this.searchParams[Symbol.iterator]()
                        }
                    }, {
                        key: "entries",
                        value: function() {
                            return this.searchParams.entries()
                        }
                    }, {
                        key: "keys",
                        value: function() {
                            return this.searchParams.keys()
                        }
                    }, {
                        key: "values",
                        value: function() {
                            return this.searchParams.values()
                        }
                    }], [{
                        key: "fromUnique",
                        value: function(t) {
                            return new e(t)
                        }
                    }, {
                        key: "internalFromUniqueURLSearchParams",
                        value: function(t) {
                            return e.fromUnique(t)
                        }
                    }, {
                        key: "new",
                        value: function(t) {
                            var n = arguments.length > 1 && void 0 !== arguments[1] && arguments[1];
                            if ((0, tM._)(t, e)) return t;
                            var r = cB((cU(t) ? t : Object.entries(t)).map(function(e) {
                                var t = tR(e, 2);
                                return [t[0], cD(t[1])]
                            }));
                            return e.fromUnique(n ? cj(r) : r)
                        }
                    }, {
                        key: "fromURLSearchParams",
                        value: function(t) {
                            var n = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1];
                            return e.fromUnique(n ? cj(t) : cB(t))
                        }
                    }, {
                        key: "parse",
                        value: function(t) {
                            var n = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
                                r = cB(t);
                            return e.fromUnique(n ? cj(r) : r)
                        }
                    }]), e
                }();
            eG(cF, "empty", cF.fromUnique(cB(""))), tz(Error), tz(Error);
            var cH = function(e) {
                    return rf(new URL(e))
                },
                cG = function(e) {
                    function t(e, n) {
                        return tj(this, t), tD(this, t, [e, n])
                    }
                    return tH(t, e), nT(t, [{
                        key: "with",
                        value: function(e) {
                            var n = e.scheme,
                                r = e.host,
                                i = e.port,
                                a = e.path,
                                o = e.searchParams,
                                l = e.fragment;
                            if (null == n && null == r && null == i && null == a && null == o && null == l) return this;
                            var u = cH(this.url);
                            if (null != n && (u.protocol = n), null != r && (u.hostname = r), null != i && (u.port = "number" == typeof i ? i.toString() : i), null != a && (u.pathname = a), null != l && (u.hash = l), null != o) {
                                var s = cF.new(o);
                                return u.search = s.toString(), new t(u, s)
                            }
                            return new t(u, this.searchParams)
                        }
                    }, {
                        key: "withScheme",
                        value: function(e) {
                            var n = cH(this.url);
                            return n.protocol = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withHost",
                        value: function(e) {
                            var n = cH(this.url);
                            return n.hostname = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withPort",
                        value: function(e) {
                            var n = cH(this.url);
                            return n.port = "number" == typeof e ? e.toString() : e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withPath",
                        value: function(e) {
                            var n = cH(this.url);
                            return n.pathname = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withSearchParams",
                        value: function(e) {
                            var n = cF.new(e),
                                r = cH(this.url);
                            return r.search = n.toString(), new t(r, n)
                        }
                    }, {
                        key: "withSearchParamsAppended",
                        value: function(e) {
                            var n = this.searchParams.copyAndAppendAll(e),
                                r = cH(this.url);
                            return r.search = n.toString(), new t(r, n)
                        }
                    }, {
                        key: "withFragment",
                        value: function(e) {
                            var n = cH(this.url);
                            return n.hash = e, new t(n, this.searchParams)
                        }
                    }], [{
                        key: "new",
                        value: function(e) {
                            e.password = "", e.username = "";
                            var n = cF.internalFromUniqueURLSearchParams(rf(e.searchParams));
                            return new t(e, n)
                        }
                    }, {
                        key: "fromURL",
                        value: function(e) {
                            return t.new(cH(e))
                        }
                    }, {
                        key: "parse",
                        value: function(e) {
                            try {
                                return nR(t.new(rf(new URL(e))))
                            } catch (e) {
                                return nN(e)
                            }
                        }
                    }]), t
                }(cL),
                cz = function(e) {
                    var t, n = new URLSearchParams(document.location.search).get("downloadType");
                    if (null != n) {
                        var r = c_[n];
                        if (null != r) return r
                    }
                    if (!e) return c_.Unknown;
                    var i = ty.getDeviceMeta();
                    return (null == i ? void 0 : i.isIosDevice) ? c_.AppleAppStore : (t = e, /Kindle|Silk|KFAPW|KFARWI|KFASWI|KFFOWI|KFJW|KFMEWI|KFOT|KFSAW|KFSOWI|KFTBW|KFTHW|KFTT|WFFOWI|KFAPWI/i.test(t)) ? c_.AmazonAppStore : (null == i ? void 0 : i.isAndroidDevice) ? c_.GooglePlayStore : ty.isMac() ? c_.MacDirectDownload : ty.isWindows() ? c_.WindowsDirectDownload : c_.Unknown
                },
                cV = function(e, t) {
                    (0, tf.sendEventWithTarget)(tf.eventTypes.formInteraction, "downloadV2", ez({
                        field: "".concat(e, "DownloadLink"),
                        aType: "click"
                    }, t ? {
                        source: t
                    } : {}))
                },
                cW = function(e) {
                    return Object.values(c_).some(function(t) {
                        return t === e
                    })
                },
                cq = function(e) {
                    if (null != e) {
                        if ("number" == typeof e) return cW(e) && cR[e] ? e : void 0;
                        var t = c_[e];
                        if (null != t && cR[t]) return t;
                        var n = Number(e);
                        if (Number.isInteger(n) && cW(n) && cR[n]) return n
                    }
                },
                cK = function(e) {
                    var t;
                    return null != (t = cq(e)) ? t : cz(navigator.userAgent)
                },
                cZ = function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        n = t.downloadTypeOverride,
                        r = t.translate,
                        i = cK(n),
                        a = cR[i];
                    if (a) {
                        var o = a.isDirectDownload ? a.href : null != (e = null == r ? void 0 : r(a.href)) ? e : a.href,
                            l = cG.parse(o);
                        if (!l.isErr()) return {
                            downloadType: i,
                            link: a,
                            isDirectDownload: a.isDirectDownload,
                            href: l.value,
                            icon: a.icon,
                            legacyIcon: a.legacyIcon
                        }
                    }
                },
                cY = function(e) {
                    var t = e.indexOf(".");
                    return t >= 0 ? (0, rs.jsxs)(eF().Fragment, {
                        children: [(0, rs.jsx)("span", {
                            children: e.substring(0, t + 1)
                        }), (0, rs.jsx)("span", {
                            children: e.substring(t + 1)
                        })]
                    }) : e
                },
                cJ = "\x01LINK_START\x01",
                cX = "\x01LINK_END\x01",
                c$ = new RegExp("".concat(cJ, "|").concat(cX)),
                cQ = function() {
                    var e = tR(cT, 5),
                        t = e[0],
                        n = e[1],
                        r = e[2],
                        i = e[3],
                        a = e[4],
                        o = aE(t),
                        l = aE(n),
                        u = aE(r),
                        s = aE(i),
                        c = aE(a);
                    return (0, ej.useMemo)(function() {
                        var e;
                        return e = [c, s, u, l, o],
                            function(t, n, r) {
                                var i = n && Object.fromEntries(Object.entries(n).filter(function(e) {
                                        return "string" == typeof e[1] || "number" == typeof e[1] || (0, tM._)(e[1], Date)
                                    })),
                                    a = e.find(function(e) {
                                        return e.has(t)
                                    });
                                return a ? a.dynamic(t, i) : null != r ? r : ""
                            }
                    }, [c, s, u, l, o])
                },
                c0 = Error("client not started"),
                c1 = 0,
                c2 = function(e) {
                    var t = tR((0, ej.useState)(function() {
                            return c1 += 1
                        }), 1)[0],
                        n = (0, eH.useQuery)({
                            queryKey: ["client-status", t],
                            queryFn: function() {
                                return eD(function() {
                                    return eM(this, function(t) {
                                        switch (t.label) {
                                            case 0:
                                                return [4, eD(function() {
                                                    var e, t;
                                                    return eM(this, function(n) {
                                                        switch (n.label) {
                                                            case 0:
                                                                return [4, eq.get(nM(eW().matchmakingApi, "/v1/client-status"), nj, {
                                                                    credentials: "include"
                                                                })];
                                                            case 1:
                                                                return t = n.sent().getOrThrow().status, [2, null != (e = nF.find(function(e) {
                                                                    return e === t
                                                                })) ? e : "Unknown"]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                if ("Unknown" === t.sent()) throw c0;
                                                return e(), [2, !0]
                                        }
                                    })
                                })()
                            },
                            retry: 2,
                            retryDelay: 2500
                        }),
                        r = n.data,
                        i = n.isError;
                    return void 0 === r && !i
                },
                c3 = function(e) {
                    var t = e.closeLabel,
                        n = e.title,
                        r = e.description,
                        i = e.button,
                        a = e.unmount;
                    return (0, rs.jsx)(lc, {
                        hasCloseAffordance: !0,
                        closeLabel: t,
                        isModal: !0,
                        open: !0,
                        size: "Medium",
                        onOpenChange: a,
                        children: (0, rs.jsxs)(ld, {
                            className: "download-dialog",
                            children: [(0, rs.jsxs)(lf, {
                                className: "flex flex-col items-center gap-xlarge",
                                children: [(0, rs.jsx)(cC, {
                                    className: "size-1600"
                                }), (0, rs.jsx)(lh, {
                                    className: "text-heading-small padding-x-xxlarge padding-y-none text-align-x-center",
                                    children: n
                                }), r && (0, rs.jsx)("p", {
                                    className: "text-body-medium text-align-x-center",
                                    children: r
                                })]
                            }), (0, rs.jsx)(lp, {
                                className: "flex",
                                children: i
                            })]
                        })
                    })
                },
                c5 = function(e) {
                    var t = e.download,
                        n = e.launchGame,
                        r = e.getPlayOnWeb,
                        i = e.unmount,
                        a = tR((0, ej.useState)(!1), 2),
                        o = a[0],
                        l = a[1],
                        u = cQ(),
                        s = c2(i);
                    if (!o) {
                        if (r) {
                            var c = u("Action.Close");
                            if (s) return (0, rs.jsx)(c3, {
                                closeLabel: c,
                                title: u("PlayOnWebModal.Label.CheckingForRoblox", void 0, "Checking for Roblox..."),
                                button: (0, rs.jsx)(rj, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    isLoading: !0
                                }),
                                unmount: i
                            });
                            var d = r();
                            return d ? (0, rs.jsx)(c3, {
                                closeLabel: c,
                                title: u("PlayOnWebModal.Label.RobloxDidNotOpen", void 0, "Roblox didn't open?"),
                                description: u("PlayOnWebModal.Label.PlayInBrowserInstead", void 0, "You can play this game in your browser instead."),
                                button: (0, rs.jsx)(rj, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: function() {
                                        d(), i()
                                    },
                                    children: u("PlayButtonText.PlayOnWeb")
                                }),
                                unmount: i
                            }) : (0, rs.jsx)(c3, {
                                closeLabel: c,
                                title: u("Label.RobloxExciteToDownload"),
                                button: (0, rs.jsx)(rj, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: function() {
                                        return eD(function() {
                                            var e;
                                            return eM(this, function(n) {
                                                switch (n.label) {
                                                    case 0:
                                                        try {
                                                            (e = cZ()) && cV(e.link.name)
                                                        } catch (e) {}
                                                        return l(!0), [4, t()];
                                                    case 1:
                                                        return n.sent(), [2]
                                                }
                                            })
                                        })()
                                    },
                                    children: u("PlayOnWebModal.Action.Get", void 0, "Get")
                                }),
                                unmount: i
                            })
                        }
                        var f = u(s ? "Label.RobloxLoadingToPlay" : "Label.RobloxExciteToDownload");
                        return (0, rs.jsx)(lc, {
                            hasCloseAffordance: !0,
                            closeLabel: u("Action.Close"),
                            isModal: !0,
                            open: !0,
                            size: "Medium",
                            onOpenChange: i,
                            children: (0, rs.jsxs)(ld, {
                                className: "download-dialog",
                                children: [(0, rs.jsxs)(lf, {
                                    className: "flex flex-col items-center gap-xlarge",
                                    children: [(0, rs.jsx)(cC, {
                                        className: "size-1600"
                                    }), (0, rs.jsx)(lh, {
                                        className: "text-heading-small padding-x-xxlarge padding-y-none text-align-x-center flex flex-col",
                                        "aria-hidden": !0,
                                        children: s ? cY(f) : f
                                    })]
                                }), (0, rs.jsx)(lp, {
                                    className: "flex",
                                    children: s ? (0, rs.jsx)(rj, {
                                        variant: "Emphasis",
                                        size: "Medium",
                                        className: "grow",
                                        isLoading: !0
                                    }) : (0, rs.jsx)(rj, {
                                        variant: "Emphasis",
                                        size: "Medium",
                                        className: "grow",
                                        onClick: function() {
                                            return eD(function() {
                                                var e;
                                                return eM(this, function(n) {
                                                    switch (n.label) {
                                                        case 0:
                                                            try {
                                                                (e = cZ()) && cV(e.link.name)
                                                            } catch (e) {}
                                                            return l(!0), [4, t()];
                                                        case 1:
                                                            return n.sent(), [2]
                                                    }
                                                })
                                            })()
                                        },
                                        children: u("Title.DownloadPage")
                                    })
                                })]
                            })
                        })
                    }
                    var h = (0, ty.isMac)(),
                        p = h ? (0, tc.getAbsoluteUrl)("/download/client?os=mac") : (0, tc.getAbsoluteUrl)("/download/client?os=win");
                    return (0, rs.jsx)(lc, {
                        hasCloseAffordance: !0,
                        closeLabel: u("Action.Close"),
                        isModal: !0,
                        open: !0,
                        size: "Large",
                        onOpenChange: i,
                        children: (0, rs.jsx)(ld, {
                            className: "install-dialog",
                            children: (0, rs.jsx)(lf, {
                                className: "content-default",
                                children: (0, rs.jsxs)("div", {
                                    className: "flex flex-col gap-xlarge padding-xlarge",
                                    children: [(0, rs.jsxs)("div", {
                                        className: "flex flex-col gap-xsmall",
                                        children: [(0, rs.jsx)(lh, {
                                            className: "text-heading-medium content-emphasis padding-none",
                                            children: u("Heading.DownloadConfirmation")
                                        }), (0, rs.jsx)("p", {
                                            className: "text-body-large",
                                            dangerouslySetInnerHTML: {
                                                __html: "".concat(u("Label.FollowInstallSteps"), " ").concat(u("Label.RetryDownload", {
                                                    startLink: '<a href="'.concat(p, '" class="download-link-underline">'),
                                                    endLink: "</a>"
                                                }))
                                            }
                                        })]
                                    }), (0, rs.jsx)("div", {}), " ", (0, rs.jsxs)("div", {
                                        className: "flex gap-xxlarge",
                                        children: [(0, rs.jsxs)("section", {
                                            className: "flex flex-col fill basis-0 gap-large",
                                            children: [(0, rs.jsx)("h3", {
                                                className: "text-title-large content-emphasis padding-none",
                                                children: u("Heading.InstallInstructions")
                                            }), (0, rs.jsxs)("ol", {
                                                className: "download-instructions-list flex flex-col gap-xlarge margin-none padding-left-large text-body-medium",
                                                children: [(0, rs.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    dangerouslySetInnerHTML: {
                                                        __html: u(h ? "Response.Dialog.MacFirstInstruction" : "Response.Dialog.WindowsFirstInstruction", {
                                                            startBold: "<b>",
                                                            endBold: "</b>"
                                                        })
                                                    }
                                                }), (0, rs.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    dangerouslySetInnerHTML: {
                                                        __html: u("Response.Dialog.SecondInstruction", {
                                                            startBold: "<b>",
                                                            endBold: "</b>"
                                                        })
                                                    }
                                                }), (0, rs.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    children: u("Response.Dialog.ThirdInstruction")
                                                }), (0, rs.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    children: function() {
                                                        var e = u("Response.Dialog.FourthInstruction", {
                                                                startLink: cJ,
                                                                endLink: cX
                                                            }),
                                                            t = e.split(c$);
                                                        if (t.length < 3) return e;
                                                        var r = tR(t, 3),
                                                            i = r[0],
                                                            a = r[1],
                                                            o = r[2];
                                                        return (0, rs.jsxs)(eF().Fragment, {
                                                            children: [i, (0, rs.jsx)("button", {
                                                                type: "button",
                                                                className: "download-link-underline",
                                                                onClick: function() {
                                                                    return null == n ? void 0 : n()
                                                                },
                                                                children: a
                                                            }), o]
                                                        })
                                                    }()
                                                })]
                                            })]
                                        }), (0, rs.jsx)("div", {}), " ", (0, rs.jsx)("div", {
                                            className: "stroke-standard stroke-default"
                                        }), (0, rs.jsx)("div", {}), " ", (0, rs.jsx)("section", {
                                            className: "flex flex-col fill basis-0 gap-xxlarge",
                                            children: (0, rs.jsx)(cN, {
                                                translate: u
                                            })
                                        })]
                                    })]
                                })
                            })
                        })
                    })
                },
                c4 = function(e) {
                    var t = e.unmount,
                        n = tR(ck, 2),
                        r = n[0],
                        i = n[1],
                        a = aE(r),
                        o = aE(i);
                    return (0, rs.jsx)(lc, {
                        hasCloseAffordance: !1,
                        isModal: !0,
                        open: !0,
                        size: "Small",
                        onOpenChange: function(e) {
                            e || t()
                        },
                        children: (0, rs.jsxs)(ld, {
                            children: [(0, rs.jsxs)(lf, {
                                className: "flex flex-col gap-small",
                                children: [(0, rs.jsx)(lh, {
                                    className: "text-heading-small content-emphasis padding-none",
                                    children: a("Heading.ErrorStartingGame")
                                }), (0, rs.jsx)("p", {
                                    className: "text-body-medium content-default",
                                    children: a("Response.Dialog.ErrorLaunching")
                                })]
                            }), (0, rs.jsx)(lp, {
                                className: "flex",
                                children: (0, rs.jsx)(rj, {
                                    className: "grow",
                                    variant: "Emphasis",
                                    size: "Medium",
                                    onClick: t,
                                    children: o.has("Action.OK") ? o("Action.OK") : "OK"
                                })
                            })]
                        })
                    })
                },
                c6 = window.Roblox["core-lib"].index;
            tY(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(tY(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var c8 = tY(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(tY(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                c7 = tY(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(tY(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            tY(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(tY(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var c9 = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                de = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                dt = function(e) {
                    return e >= "0" && e <= "9"
                },
                dn = /^[0-9a-f]{4}$/i,
                dr = ["number", "date", "time"],
                di = ["plural", "selectordinal"],
                da = function() {
                    function e(t) {
                        tj(this, e), eG(this, "source", void 0), eG(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return nT(e, [{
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
                                    r = dn.test(n) ? u2(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return de(e) ? (this.position += 1, e) : null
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
                                for (; dt(this.peek());) this.position += 1;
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
                                r = dr.find(function(e) {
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
                            var a = di.find(function(e) {
                                    return n.consume(e)
                                }),
                                o = null != a ? a : this.consume("select") ? "select" : null;
                            if (null == o || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== o && this.consume("offset:")) {
                                this.whitespace();
                                var l = this.number();
                                if (null == l) return null;
                                t = l
                            }
                            var u = this.options();
                            return null == u ? null : {
                                type: "argument",
                                id: e,
                                format: o,
                                offset: t,
                                options: u
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), dt(this.peek())) t = this.number();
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
                dl = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        a = !1,
                        o = void 0;
                    try {
                        for (var l, u = e[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) {
                            var s = l.value;
                            "'" === s ? n += "''" : (("{}<".includes(s) || t && "#" === s) && (r || (n += "'", r = !0)), n += s)
                        }
                    } catch (e) {
                        a = !0, o = e
                    } finally {
                        try {
                            i || null == u.return || u.return()
                        } finally {
                            if (a) throw o
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                du = function(e, t) {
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
                        if ("text" === e.type) return dl(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = tR(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(du(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                ds = function(e) {
                    var t = new da(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? dl(e, !1) : du(t, !1)
                },
                dc = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                dd = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = tR(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [iW(n), ds(r)]
                        ]
                    }))
                },
                df = function(e) {
                    var t = dc(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [iW(e), ez({}, dd(null == i ? void 0 : i[e]), dd(null == n ? void 0 : n[e]), dd(null == r ? void 0 : r[e]))]
                    }))
                },
                dh = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        a = e.children,
                        o = r.join(","),
                        l = (0, ej.useMemo)(function() {
                            return df(r)
                        }, [o]);
                    return (0, rs.jsx)(iU, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, c6.arrayIncludes)(c7, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if ((0, tM._)(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = c9.get(n)) ? e : n;
                                    if ((0, c6.arrayIncludes)(c8, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: l,
                        children: a
                    })
                },
                dp = JSON.parse('{"P":["Feature.GameLaunchGuestMode","Common.VisitGame","CommonUI.Controls","Feature.ExperienceDetails","Feature.DownloadLanding"]}'),
                dm = window.Roblox["core-scripts"].meta.user,
                dv = function() {
                    var e, t, n;
                    return null != (e = null == (n = cu("RBXEventTrackerV2")) || null == (t = n.value.match(/browserid=([^&]*)/i)) ? void 0 : t[1]) && e
                };
            ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(function(e) {
                return new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))
            });
            var dy = "Website.DownloadFunnel",
                dg = "deeplink",
                db = ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(function(e) {
                    return new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))
                }),
                dw = ["/share-links"],
                dE = ["ExperienceAffiliate"],
                dI = function(e) {
                    var t;
                    return dw.includes(e.pathname) && dE.includes(null != (t = e.searchParams.get("type")) ? t : "")
                },
                dS = function(e) {
                    try {
                        var t = new URL(e).searchParams.get("referralUrl");
                        if (!t) return null;
                        var n = new URL(decodeURIComponent(t));
                        if (dI(n)) return n.href;
                        return null
                    } catch (e) {
                        return null
                    }
                },
                dP = function(e, t, n) {
                    var r;
                    try {
                        null == (r = window.Roblox.EventStream) || r.SendEventWithTarget("tokenAction", "EdpDownloadRobloxInstaller", {
                            link_url: t,
                            group: dg,
                            action: "create-token-attempt",
                            status_code: n,
                            token: null != e ? e : ""
                        }, window.Roblox.EventStream.TargetTypes.WWW)
                    } catch (e) {}
                },
                dx = "".concat(eW().apiGatewayUrl, "/deferred-deep-link/token-api"),
                dA = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return eD(function() {
                        var n, r, i, a, o, l, u, s, c;
                        return eM(this, function(d) {
                            switch (d.label) {
                                case 0:
                                    n = t.authTicket, r = t.btId, i = t.downloadSource, a = t.launchContext, o = {
                                        linkId: e,
                                        group: dg
                                    }, n && (o.authTicket = n), r && (o.btId = r), i && (o.downloadSource = i), a && (o.launchContext = a), l = {
                                        withCredentials: !0,
                                        url: "".concat(dx, "/create-token")
                                    }, d.label = 1;
                                case 1:
                                    return d.trys.push([1, 3, , 4]), [4, eX.post(l, o)];
                                case 2:
                                    return dP(c = null != (u = (s = d.sent()).data.token) ? u : null, e, s.status), [2, c];
                                case 3:
                                    return d.sent(), [2, null];
                                case 4:
                                    return [2]
                            }
                        })
                    })()
                },
                dC = ap("Download"),
                dT = function(e) {
                    dC("GameJoinDeeplinkToken", {
                        outcome: e
                    })
                },
                dk = new TextEncoder,
                d_ = function(e) {
                    var t;
                    return rf((t = e, rf(btoa(Array.from(dk.encode(t), function(e) {
                        return String.fromCodePoint(e)
                    }).join("")))).replace(/\+/g, "-").replace(/\//g, "_").replace(/=/g, ""))
                };
            new TextDecoder;
            var dO = ["joinAttemptOrigin", "accessCode", "linkCode", "gameId", "launchData", "eventId", "conversationId"],
                dR = function(e, t, n) {
                    var r = null == (p = cG.parse(e).getOrNull()) ? void 0 : p.searchParams;
                    if (null == r) return null;
                    var i = u2(null != (d = r.get("placeId")) ? d : "");
                    if (null == i || i <= 0) return null;
                    var a = u2(String(null != n ? n : "")),
                        o = {
                            v: 1,
                            joinType: "GameJoin",
                            placeId: i,
                            isPlayTogetherGame: "true" === r.get("isPlayTogetherGame"),
                            referredByPlayerId: null != a && a > 0 ? a : null != (f = u2(null != (h = r.get("referredByPlayerId")) ? h : "0")) ? f : 0
                        },
                        l = r.get("request");
                    l && (o.requestType = l);
                    var u = !0,
                        s = !1,
                        c = void 0;
                    try {
                        for (var d, f, h, p, m, v = dO[Symbol.iterator](); !(u = (m = v.next()).done); u = !0) {
                            var y = m.value,
                                g = r.get(y);
                            g && (o[y] = g)
                        }
                    } catch (e) {
                        s = !0, c = e
                    } finally {
                        try {
                            u || null == v.return || v.return()
                        } finally {
                            if (s) throw c
                        }
                    }
                    return t && (o.launchExp = t), d_(nD(o).value)
                },
                dN = new Map(["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"].map(function(e) {
                    return [e.toLowerCase(), e]
                })),
                dL = function(e) {
                    var t, n;
                    return null != (t = dN.get(null != (n = null == e ? void 0 : e.trim().toLowerCase()) ? n : "")) ? t : "unknown"
                },
                dB = ["Messages", "Avatar"],
                dU = function(e) {
                    var t;
                    return null != (t = dB.find(function(t) {
                        return t === e
                    })) ? t : "other"
                },
                dD = function() {
                    var e;
                    return dL(null == tS || null == (e = tS.querySelector('meta[name="device-meta"]')) ? void 0 : e.dataset.appType)
                },
                dM = {
                    featureName: "AppShell",
                    team: "User > Consumer Apps > Platforms - Web & Backend",
                    features: {
                        page: {
                            counters: [{
                                name: "ShellStart",
                                dimensions: ["host", "page", "appType", "auth_state"]
                            }, {
                                name: "PageHeartbeat",
                                dimensions: ["host", "page", "appType", "beat"]
                            }]
                        },
                        presence: {
                            counters: [{
                                name: "PresenceHeartbeat",
                                dimensions: ["host", "page", "appType", "outcome"]
                            }]
                        },
                        navigation: {
                            counters: [{
                                name: "NavLoad",
                                dimensions: ["host", "page", "appType", "outcome"]
                            }]
                        },
                        realtime: {
                            counters: [{
                                name: "RealtimeStart",
                                dimensions: ["host", "page", "appType", "outcome"]
                            }]
                        },
                        chat: {
                            counters: [{
                                name: "ChatLoad",
                                dimensions: ["host", "page", "appType", "outcome"]
                            }]
                        },
                        gameLaunch: {
                            counters: [{
                                name: "GameLaunch",
                                dimensions: ["host", "page", "appType", "outcome"]
                            }]
                        }
                    }
                },
                dj = function(e, t, n) {
                    var r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                        i = r.appType,
                        a = void 0 !== i && i;
                    return function(r, i) {
                        var o = Object.values(e.features).some(function(e) {
                            var t;
                            return null == (t = e.counters) ? void 0 : t.some(function(e) {
                                var t;
                                return "string" != typeof e && e.name === r && (null == (t = e.dimensions) ? void 0 : t.includes("page")) === !0
                            })
                        });
                        t(r, ez(e6(ez({}, o && null == i.page ? {
                            page: dU(ag())
                        } : {}, i), {
                            host: n
                        }), a ? {
                            appType: dD()
                        } : {}))
                    }
                }(dM, ap(dM.featureName), "dotnet", {
                    appType: !0
                }),
                dF = {
                    isInstalling: !1,
                    robloxLocale: "",
                    gameLocale: "",
                    isDuarAutoOptInEnabled: !1,
                    isDuarOptOutDisabled: !1,
                    isJoinAttemptIdEnabled: !1
                },
                dH = ["edit", "plugin", "asset"];

            function dG() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "react-dialog-container",
                    t = document.getElementById(e);
                return t ? (aF().unmountComponentAtNode(t), t.innerHTML = "") : ((t = document.createElement("div")).id = e, document.body.appendChild(t)), t
            }

            function dz() {
                eL().modal.close();
                var e = dG("react-launch-failure-dialog-container");
                (0, cE.renderWithErrorBoundary)((0, rs.jsx)(dh, {
                    namespaces: dp.P,
                    children: (0, rs.jsx)(c4, {
                        unmount: function() {
                            return aF().unmountComponentAtNode(e)
                        }
                    })
                }), e)
            }

            function dV(e) {
                var t = eL()("iframe#gamelaunch");
                t.length > 0 && t.remove(), t = eL()("<iframe id='gamelaunch' class='hidden'></iframe>").attr("src", e), eL()("body").append(t);
                var n = new Event("ProtocolLaunchStartSelenium");
                window.dispatchEvent(n)
            }

            function dW(e) {
                return eD(function() {
                    var t, n, r;
                    return eM(this, function(i) {
                        switch (i.label) {
                            case 0:
                                var a;
                                return t = document.getElementById("downloadInstallerIFrame"), n = "/download/client", t.referrerPolicy = "no-referrer", [4, (a = window.location.toString(), eD(function() {
                                    var t, n, r, i, o;
                                    return eM(this, function(l) {
                                        switch (l.label) {
                                            case 0:
                                                if (t = "", !(n = function(e) {
                                                        var t = dS(e);
                                                        if (t) return t;
                                                        var n = new URL(e);
                                                        return (n.search = "", n.hash = "", db.some(function(e) {
                                                            return e.test(n.pathname)
                                                        })) ? n.toString() : null
                                                    }(a))) return e && dT("unsupportedPage"), [2, t];
                                                return i = [n], o = [{}], [4, eD(function() {
                                                    var e;
                                                    return eM(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                if (null == (0, dm.authenticatedUser)()) return [3, 2];
                                                                return [4, nH()];
                                                            case 1:
                                                                return e = t.sent(), [3, 3];
                                                            case 2:
                                                                e = void 0, t.label = 3;
                                                            case 3:
                                                                return [2, {
                                                                    authTicket: e,
                                                                    btId: dv() || void 0
                                                                }]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                return [4, dA.apply(void 0, i.concat([ez.apply(void 0, [e6.apply(void 0, [ez.apply(void 0, o.concat([l.sent()])), {
                                                    downloadSource: "installer"
                                                }]), e ? {
                                                    launchContext: e
                                                } : {}])]))];
                                            case 2:
                                                return r = l.sent(), e && dT(r ? "minted" : "tokenFailed"), r && (t = "?".concat("token", "=").concat(r)), [2, t]
                                        }
                                    })
                                })())];
                            case 1:
                                return r = i.sent(), t.src = "".concat(n).concat(r), [2]
                        }
                    })
                })()
            }

            function dq() {
                return eD(function() {
                    return eM(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return eL()(ci).trigger(ci.manualDownloadEvent, {
                                    launchMethod: "Protocol",
                                    params: {}
                                }), [4, dW()];
                            case 1:
                                return e.sent(), [2]
                        }
                    })
                })()
            }
            var dK = (er = null != (et = (q = (W = {
                state: dF,
                getPlaceLauncherBaseUrl: function() {
                    var e = " ";
                    return eB.Endpoints && eB.Endpoints.Urls && (e = eB.Endpoints.getAbsoluteUrl("/Game/PlaceLauncher.ashx")), "h" !== e[0] && (e = "http://".concat(window.location.host, "/Game/PlaceLauncher.ashx")), e.replace("placelauncher", "PlaceLauncher")
                },
                triggerEvent: function(e, t) {
                    return eL()(ci).trigger(ci["".concat(e, "Event")], t)
                },
                logToConsole: function(e) {
                    var t, n;
                    return null == (n = ci.gameLaunchLogger) || null == (t = n.logToConsole) ? void 0 : t.call(n, e)
                },
                showDialog: function(e, t) {
                    return dF.showDialog(e, t)
                },
                closeDialog: function() {
                    return eL().modal.close()
                },
                showLaunchFailureDialog: dz,
                openProtocolUrl: dV
            }).state, K = W.getPlaceLauncherBaseUrl, Z = W.triggerEvent, Y = W.logToConsole, J = W.showDialog, X = W.closeDialog, $ = W.showLaunchFailureDialog, Q = W.openProtocolUrl, ee = {
                getConfig: function() {
                    return {
                        placeLauncherUrl: K(),
                        robloxLocale: q.robloxLocale,
                        gameLocale: q.gameLocale,
                        isDuarAutoOptInEnabled: !!q.isDuarAutoOptInEnabled,
                        isDuarOptOutDisabled: !!q.isDuarOptOutDisabled
                    }
                },
                getBrowserTrackerId: dv,
                isAuthenticated: dm.isAuthenticated,
                getUserId: dm.userId,
                onEvent: function(e, t) {
                    "startClientAttempted" === e && dj("GameLaunch", {
                        outcome: "attempted"
                    }), Z(e, t)
                },
                installState: {
                    get: function() {
                        return q.isInstalling
                    },
                    set: function(e) {
                        q.isInstalling = e
                    }
                },
                onLaunchStarted: J,
                onLaunchSucceeded: function() {
                    dj("GameLaunch", {
                        outcome: "succeeded"
                    }), X()
                },
                onLaunchFailed: function(e) {
                    dj("GameLaunch", {
                        outcome: "failed"
                    }), console.error(e), $()
                },
                openProtocolUrl: function(e) {
                    Y("launchProtocolUrl: ".concat(JSON.stringify({
                        url: e
                    }))), Q(e)
                }
            }).installState) ? et : (p = !1, {
                get: function() {
                    return p
                },
                set: function(e) {
                    p = e
                }
            }), ei = null != (en = ee.openProtocolUrl) ? en : function(e) {
                null == (t = document.querySelector("iframe#gamelaunch")) || t.remove();
                var t, n = document.createElement("iframe");
                n.id = "gamelaunch", n.className = "hidden", n.src = e, document.body.appendChild(n), window.dispatchEvent(new Event("ProtocolLaunchStartSelenium"))
            }, ea = function(e) {
                return {
                    launchMethod: "Protocol",
                    params: e
                }
            }, eo = function(e) {
                return eD(function() {
                    var t, n, r, i, a;
                    return eM(this, function(o) {
                        switch (o.label) {
                            case 0:
                                if (o.trys.push([0, 5, , 6]), t = nG(e.launchMode), n = eD(function() {
                                        return eM(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return [4, eq.fetch(nM(eW().matchmakingApi, "/v1/client-status"), {
                                                        method: "POST",
                                                        credentials: "include",
                                                        headers: {
                                                            "content-type": "application/json"
                                                        },
                                                        body: nD({
                                                            status: "Unknown"
                                                        }).value
                                                    })];
                                                case 1:
                                                    return e.sent().getOrThrow(), [2]
                                            }
                                        })
                                    })(), !(ee.isAuthenticated() && !t)) return [3, 2];
                                return [4, Promise.all([nH(), n])];
                            case 1:
                                return r = tR.apply(void 0, [o.sent(), 1])[0], [3, 4];
                            case 2:
                                return [4, n];
                            case 3:
                                o.sent(), o.label = 4;
                            case 4:
                                return i = t ? {
                                    userId: ee.isAuthenticated() ? ee.getUserId() : null,
                                    browser: tN()
                                } : void 0, ei(nW(e, r, i)), ee.onLaunchSucceeded(), ee.onEvent("startClientSucceeded", ea(e)), er.get() && (ee.onEvent("successfulInstall", ea(e)), er.set(!1)), [3, 6];
                            case 5:
                                return a = o.sent(), ee.onLaunchFailed(a), [3, 6];
                            case 6:
                                return [2]
                        }
                    })
                })()
            }, el = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "play",
                    n = ee.getConfig(),
                    r = nG(t),
                    i = e6(ez({}, e), {
                        protocolName: nV(r ? "roblox-studio" : "roblox-player"),
                        launchMode: t,
                        launchTime: Date.now()
                    }),
                    a = i.otherParams;
                a.browsertrackerid = ee.getBrowserTrackerId(), a.robloxLocale = n.robloxLocale, a.gameLocale = n.gameLocale, r || !n.isDuarAutoOptInEnabled || a.LaunchExp || (a.LaunchExp = n.isDuarOptOutDisabled ? "InApp" : "PreferInApp"), ee.onEvent("startClientAttempted", ea(i));
                var o = eo(i);
                return ee.onLaunchStarted(i, function() {
                    return eo(i)
                }), o
            }, eu = function(e, t) {
                var n = function() {
                    ei(e)
                };
                ee.onLaunchStarted(t, function() {
                    return n(), Promise.resolve()
                }), n()
            }, es = function(e, t) {
                var n, r, i, a;
                return n = ee.getConfig().placeLauncherUrl, r = e, i = ee.getBrowserTrackerId(), a = t, "".concat(n, "?").concat(Object.entries(ez({
                    request: r,
                    browserTrackerId: i
                }, Object.fromEntries(Object.entries(a).filter(function(e) {
                    return void 0 !== tR(e, 2)[1]
                })))).map(function(e) {
                    var t = tR(e, 2),
                        n = t[0],
                        r = t[1];
                    return "".concat(encodeURIComponent(n), "=").concat(encodeURIComponent(null != r ? r : ""))
                }).join("&").replace(/%20/g, "+"))
            }, ec = function(e) {
                return null == ee.onGuestLaunch || ee.isAuthenticated() ? e() : (ee.onGuestLaunch(), Promise.resolve())
            }, ed = function(e, t, n) {
                var r, i = null == (r = ee.launchInApp) ? void 0 : r.call(ee, ez(e6(ez({}, e), {
                    browserTrackerId: ee.getBrowserTrackerId()
                }), "string" == typeof t.joinAttemptId ? {
                    joinAttemptId: t.joinAttemptId
                } : {}, "string" == typeof t.joinAttemptOrigin ? {
                    joinAttemptOrigin: t.joinAttemptOrigin
                } : {}));
                return null != i ? i : n()
            }, {
                joinMultiplayerGame: function(e, t) {
                    return ec(function() {
                        return ed({
                            requestType: "RequestGame",
                            placeId: String(e.placeId),
                            isPlayTogetherGame: !0 === e.isPlayTogetherGame
                        }, e, function() {
                            return el({
                                otherParams: {
                                    placelauncherurl: es("RequestGame", e)
                                },
                                placeId: e.placeId,
                                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                                launchData: e.launchData,
                                eventId: e.eventId,
                                getPlayOnWeb: t
                            })
                        })
                    })
                },
                followPlayerIntoGame: function(e) {
                    return ec(function() {
                        return ed({
                            requestType: "RequestFollowUser",
                            userId: String(e.userId)
                        }, e, function() {
                            return el({
                                otherParams: {
                                    placelauncherurl: es("RequestFollowUser", e)
                                }
                            })
                        })
                    })
                },
                joinGameInstance: function(e, t) {
                    return ec(function() {
                        return ed({
                            requestType: "RequestGameJob",
                            placeId: String(e.placeId),
                            instanceId: e.gameId,
                            isPlayTogetherGame: !0 === e.isPlayTogetherGame
                        }, e, function() {
                            return el({
                                otherParams: {
                                    placelauncherurl: es("RequestGameJob", e)
                                },
                                placeId: e.placeId,
                                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                                getPlayOnWeb: t
                            })
                        })
                    })
                },
                joinPrivateGame: function(e, t) {
                    return ed(ez({
                        requestType: "RequestPrivateGame",
                        placeId: String(e.placeId)
                    }, null == e.accessCode ? {} : {
                        accessCode: e.accessCode
                    }, null == e.linkCode ? {} : {
                        linkCode: e.linkCode
                    }), e, function() {
                        return el({
                            otherParams: {
                                placelauncherurl: es("RequestPrivateGame", e)
                            },
                            placeId: e.placeId,
                            getPlayOnWeb: t
                        })
                    })
                },
                playTogetherGame: function(e) {
                    return ec(function() {
                        return ed({
                            requestType: "RequestGame",
                            placeId: String(e.placeId),
                            conversationId: String(e.conversationId)
                        }, e, function() {
                            return el({
                                otherParams: {
                                    placelauncherurl: es("RequestPlayTogetherGame", e)
                                },
                                placeId: e.placeId,
                                conversationId: e.conversationId
                            })
                        })
                    })
                },
                openStudio: function() {
                    return el({
                        otherParams: {
                            avatar: "avatar"
                        }
                    }, "edit")
                },
                editGameInStudio: function(e) {
                    var t = e.placeId,
                        n = e.universeId,
                        r = e.startTeamTest,
                        i = void 0 !== r && r,
                        a = e.instanceId,
                        o = e.annotationId;
                    return el({
                        otherParams: e6(ez({
                            task: i ? "StartTeamTest" : "EditPlace",
                            placeId: t,
                            universeId: n
                        }, !i && a ? {
                            targetInstanceId: a
                        } : {}, !i && o ? {
                            annotationId: o
                        } : {}), {
                            avatar: "avatar"
                        }),
                        placeId: t
                    }, "edit")
                },
                tryAssetInStudio: function(e) {
                    return el({
                        otherParams: {
                            assetid: e.assetId,
                            avatar: "avatar"
                        }
                    }, "asset")
                },
                openPluginInStudio: function(e) {
                    return el({
                        otherParams: {
                            pluginid: e.pluginId,
                            avatar: "avatar"
                        }
                    }, "plugin")
                },
                startDeepLinkFlow: function(e) {
                    eu(e, {})
                },
                startGameWithDeepLinkUrl: function(e, t) {
                    eu(e, {
                        protocolName: nV("roblox-player"),
                        launchMode: "play",
                        otherParams: {},
                        placeId: t
                    })
                },
                beginInstall: function(e) {
                    ee.onEvent("beginInstall", ea(e)), er.set(!0)
                },
                manualDownload: function() {
                    ee.onEvent("manualDownload", ea({}))
                }
            });
            Object.assign(dF, {
                joinMultiplayerGame: dK.joinMultiplayerGame,
                followPlayerIntoGame: dK.followPlayerIntoGame,
                joinGameInstance: dK.joinGameInstance,
                joinPrivateGame: dK.joinPrivateGame,
                playTogetherGame: dK.playTogetherGame,
                openStudio: dK.openStudio,
                tryAssetInStudio: function(e) {
                    return dK.tryAssetInStudio({
                        assetId: e
                    })
                },
                openPluginInStudio: function(e) {
                    return dK.openPluginInStudio({
                        pluginId: e
                    })
                },
                editGameInStudio: function(e, t, n, r, i, a) {
                    return dK.editGameInStudio({
                        placeId: e,
                        universeId: t,
                        startTeamTest: r,
                        instanceId: i,
                        annotationId: a
                    })
                },
                startDeepLinkFlow: dK.startDeepLinkFlow,
                startGameWithDeepLinkUrl: dK.startGameWithDeepLinkUrl,
                manualDownload: dq,
                attachManualDownloadToLink: function() {
                    return eD(function() {
                        return eM(this, function(e) {
                            return eL()("body #GameLaunchManualInstallLink").click(function() {
                                return eD(function() {
                                    return eM(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return [4, dq()];
                                            case 1:
                                                return e.sent(), [2, !1]
                                        }
                                    })
                                })()
                            }), [2]
                        })
                    })()
                },
                startDownload: dW,
                setLocationHref: dV,
                showDialog: function(e, t) {
                    var n = dG(),
                        r = function() {
                            return aF().unmountComponentAtNode(n)
                        },
                        i = dH.includes(null == e ? void 0 : e.launchMode);
                    (0, cE.renderWithErrorBoundary)((0, rs.jsx)(dh, {
                        namespaces: dp.P,
                        children: (0, rs.jsx)(eH.QueryClientProvider, {
                            client: cE.queryClient,
                            children: (0, rs.jsx)(c5, {
                                download: function() {
                                    return eD(function() {
                                        var t, n, a, o;
                                        return eM(this, function(l) {
                                            switch (l.label) {
                                                case 0:
                                                    if (e.placeId && null != (t = window.localStorage.getItem("ref_info"))) {
                                                        window.localStorage.removeItem("ref_info"), n = {};
                                                        try {
                                                            n = JSON.parse(atob(t))
                                                        } catch (e) {}
                                                        e.referredByPlayerId = n[e.placeId]
                                                    }
                                                    if (eL()(ci).trigger(ci.beginInstallEvent, {
                                                            launchMethod: "Protocol",
                                                            params: e
                                                        }), dF.isInstalling = !0, !i) return [3, 1];
                                                    return document.getElementById("downloadInstallerIFrame").src = "/download/studio", r(), [3, 4];
                                                case 1:
                                                    var u, s, c;
                                                    return [4, (u = null == e || null == (a = e.otherParams) ? void 0 : a.placelauncherurl, s = null == e || null == (o = e.otherParams) ? void 0 : o.LaunchExp, c = null == e ? void 0 : e.referredByPlayerId, eD(function() {
                                                        var e;
                                                        return eM(this, function(t) {
                                                            switch (t.label) {
                                                                case 0:
                                                                    if (null == (e = dR(null != u ? u : "", s, c))) return dT("noLaunchContext"), [2, void 0];
                                                                    return [4, eD(function() {
                                                                        var e;
                                                                        return eM(this, function(t) {
                                                                            switch (t.label) {
                                                                                case 0:
                                                                                    return t.trys.push([0, 2, , 3]), [4, rG().getAllValuesForLayer(dy)];
                                                                                case 1:
                                                                                    return e = t.sent(), rG().logLayerExposure(dy), [2, !0 === e.IsGameJoinDeeplinkEnabled];
                                                                                case 2:
                                                                                    return t.sent(), [2, !1];
                                                                                case 3:
                                                                                    return [2]
                                                                            }
                                                                        })
                                                                    })()];
                                                                case 1:
                                                                    if (!t.sent()) return dT("ixpOff"), [2, void 0];
                                                                    return [2, e]
                                                            }
                                                        })
                                                    })())];
                                                case 2:
                                                    return [4, dW(l.sent())];
                                                case 3:
                                                    l.sent(), l.label = 4;
                                                case 4:
                                                    return [2]
                                            }
                                        })
                                    })()
                                },
                                launchGame: function() {
                                    return eD(function() {
                                        return eM(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return [4, t()];
                                                case 1:
                                                    return [2, e.sent()]
                                            }
                                        })
                                    })()
                                },
                                getPlayOnWeb: null == e ? void 0 : e.getPlayOnWeb,
                                unmount: r
                            })
                        })
                    }), n)
                },
                showLaunchFailureDialog: dz
            }), eL()(document).ready(function() {
                ci.setGameLaunchInterface(dF);
                var e = eL()("#PlaceLauncherStatusPanel");
                dF.isJoinAttemptIdEnabled = !0, dF.robloxLocale = e.data("protocol-roblox-locale"), dF.gameLocale = e.data("protocol-game-locale"), dF.isDuarAutoOptInEnabled = e.data("is-duar-auto-opt-in-enabled"), dF.isDuarOptOutDisabled = e.data("is-duar-opt-out-disabled")
            }), Object.assign(window.Roblox, {
                AuthenticationChecker: cn,
                GameLauncher: ci,
                GameLaunchLogger: cf,
                GamePlayEvents: cc,
                ProtocolHandlerClientInterface: dF,
                PlayButton: {
                    usePlayabilityStatus: tu,
                    PlayabilityStatuses: e8,
                    launchGame: n4,
                    launchLogin: n6,
                    shouldShowUnplayableButton: rn,
                    DefaultPlayButton: function(e) {
                        var t, n = e.placeId,
                            r = e.rootPlaceId,
                            i = e.universeId,
                            a = e.privateServerLinkCode,
                            o = e.gameInstanceId,
                            l = e.refetchPlayabilityStatus,
                            u = e.playabilityStatus,
                            s = e.demoModeAvailable,
                            c = e.privatePlaytestInfo,
                            d = e.creatorId,
                            f = e.hideButtonText,
                            h = e.eventProperties,
                            p = void 0 === h ? s2 : h,
                            m = e.appsFlyerReferralProperties,
                            v = void 0 === m ? s2 : m,
                            y = e.disableLoadingState,
                            g = e.skipPlayabilityFetch,
                            b = e.buttonClassName,
                            w = e.iconClassName,
                            E = e.purchaseIconClassName,
                            I = e.unplayableIconClassName,
                            S = e.redirectPurchaseUrl,
                            P = e.showDefaultPurchaseText,
                            x = e.shouldShowVpcPlayButtonUpsells,
                            A = e.playabilityStatusCtaOverrides,
                            C = e.pageContext,
                            T = e.playOnWebVariant,
                            k = void 0 === T ? "None" : T,
                            _ = e.hasShownCompleteIarcRating,
                            O = void 0 !== _ && _,
                            R = uj(i, n, u === e8.PurchaseRequired || u === e8.FiatPurchaseRequired),
                            N = R.isLoading,
                            L = R.productInfo,
                            B = R.productDetails,
                            U = void 0 !== c && (c.isPlayable || void 0 !== ri(c.playabilityStatus)),
                            D = s0(),
                            M = D.wasmJoinId,
                            j = D.isLoading,
                            F = [{
                                isEnabled: U,
                                primaryStatuses: s5,
                                render: function() {
                                    return (0, rs.jsx)(sE, {
                                        universeId: i,
                                        placeId: n,
                                        rootPlaceId: r,
                                        creatorId: d,
                                        privatePlaytestInfo: c,
                                        refetchPlayabilityStatus: l,
                                        pageContext: C,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        hasShownCompleteIarcRating: O
                                    })
                                }
                            }, {
                                isEnabled: !!s,
                                primaryStatuses: s3,
                                render: function() {
                                    return (0, rs.jsx)(si, {
                                        universeId: i,
                                        placeId: n,
                                        rootPlaceId: r,
                                        privateServerLinkCode: a,
                                        gameInstanceId: o,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        hasShownCompleteIarcRating: O
                                    })
                                }
                            }, {
                                isEnabled: k === rK,
                                primaryStatuses: s4,
                                render: function() {
                                    return (0, rs.jsx)(sy, {
                                        placeId: n,
                                        rootPlaceId: r,
                                        universeId: i,
                                        privateServerLinkCode: a,
                                        gameInstanceId: o,
                                        eventProperties: p,
                                        wasmJoinId: M,
                                        playOnWebVariant: rK,
                                        pageContext: C,
                                        hasShownCompleteIarcRating: O
                                    })
                                }
                            }],
                            H = !1;
                        switch (u) {
                            case void 0:
                                if (!y) {
                                    t = (0, rs.jsx)(aA, {
                                        buttonClassName: b
                                    });
                                    break
                                }
                                t = (0, rs.jsx)(s6, {
                                    universeId: i,
                                    placeId: n,
                                    rootPlaceId: r,
                                    privateServerLinkCode: a,
                                    gameInstanceId: o,
                                    status: e8.Playable,
                                    eventProperties: p,
                                    appsFlyerReferralProperties: v,
                                    disableLoadingState: y,
                                    skipPlayabilityFetch: g,
                                    buttonClassName: b,
                                    iconClassName: w,
                                    pageContext: C,
                                    hasShownCompleteIarcRating: O
                                });
                                break;
                            case e8.GuestProhibited:
                            case e8.Playable:
                                var G = null == A ? void 0 : A[u];
                                if (void 0 !== G) {
                                    t = G;
                                    break
                                }
                                if (u === e8.Playable && k === rq) {
                                    if (j && !y) {
                                        t = (0, rs.jsx)(aA, {
                                            buttonClassName: b
                                        }), H = !0;
                                        break
                                    }
                                    if (M) {
                                        t = (0, rs.jsx)(sy, {
                                            placeId: n,
                                            rootPlaceId: r,
                                            universeId: i,
                                            privateServerLinkCode: a,
                                            gameInstanceId: o,
                                            eventProperties: p,
                                            wasmJoinId: M,
                                            playOnWebVariant: rq,
                                            pageContext: C,
                                            hasShownCompleteIarcRating: O
                                        });
                                        break
                                    }
                                }
                                t = (0, rs.jsx)(s6, {
                                    universeId: i,
                                    placeId: n,
                                    rootPlaceId: r,
                                    privateServerLinkCode: a,
                                    gameInstanceId: o,
                                    status: u,
                                    eventProperties: p,
                                    appsFlyerReferralProperties: v,
                                    disableLoadingState: y,
                                    skipPlayabilityFetch: g,
                                    buttonClassName: b,
                                    iconClassName: w,
                                    pageContext: C,
                                    hasShownCompleteIarcRating: O
                                });
                                break;
                            case e8.ContextualPlayabilityUnverifiedSeventeenPlusUser:
                            case e8.ContextualPlayabilityAgeCheckRequired:
                                eJ(tn.ActionNeeded), t = (0, rs.jsx)(s1, {
                                    universeId: i,
                                    buttonClassName: b,
                                    playabilityStatus: u,
                                    pageContext: C
                                });
                                break;
                            case e8.PurchaseRequired:
                            case e8.FiatPurchaseRequired:
                                var z = u === e8.FiatPurchaseRequired ? !!(null == B ? void 0 : B.fiatPurchaseData) : !!(null == L ? void 0 : L.isForSale);
                                if (!N && !z) {
                                    eJ(tn.Unplayable), t = (0, rs.jsx)(sP, {
                                        hideButtonText: f,
                                        buttonClassName: b,
                                        iconClassName: I
                                    });
                                    break
                                }
                                t = (0, rs.jsx)(sr, {
                                    refetchPlayabilityStatus: l,
                                    universeId: i,
                                    placeId: n,
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: E,
                                    redirectPurchaseUrl: S,
                                    playabilityStatus: u,
                                    showDefaultPurchaseText: P,
                                    pageContext: C
                                }), H = N;
                                break;
                            case e8.FiatPurchaseDeviceRestricted:
                            case e8.ContextualPlayabilityRegionalAvailability:
                                eJ(tn.Unplayable), t = (0, rs.jsx)(sP, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case e8.ContextualPlayabilityAgeRecommendationParentalControls:
                                if (x) {
                                    eJ(tn.ActionNeeded), t = (0, rs.jsx)(uM, {
                                        universeId: i,
                                        buttonClassName: b,
                                        placeId: n,
                                        rootPlaceId: r,
                                        privateServerLinkCode: a,
                                        gameInstanceId: o,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        pageContext: C,
                                        hasShownCompleteIarcRating: O
                                    });
                                    break
                                }
                                eJ(tn.Unplayable), t = (0, rs.jsx)(sP, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case e8.ContextualPlayabilityRequireParentApproval:
                                if (x) {
                                    eJ(tn.ActionNeeded), t = (0, rs.jsx)(ax, {
                                        universeId: i,
                                        buttonClassName: b,
                                        pageContext: C
                                    });
                                    break
                                }
                                eJ(tn.Unplayable), t = (0, rs.jsx)(sP, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case e8.UnplayableOtherReason:
                            case e8.GameUnapproved:
                            case e8.IncorrectConfiguration:
                            case e8.UniverseRootPlaceIsPrivate:
                            case e8.InsufficientPermissionFriendsOnly:
                            case e8.InsufficientPermissionGroupOnly:
                            case e8.InsufficientPermissionEditorsOnly:
                            case e8.InsufficientPermissionPlayTestersOnly:
                            case e8.DeviceRestricted:
                            case e8.UnderReview:
                            case e8.AccountRestricted:
                            case e8.TemporarilyUnavailable:
                            case e8.ComplianceBlocked:
                            case e8.ContextualPlayabilityRegionalCompliance:
                            case e8.ContextualPlayabilityAgeGated:
                            case e8.PlaceHasNoPublishedVersion:
                            case e8.ContextualPlayabilityUnrated:
                            case e8.ContextualPlayabilityGeneral:
                            case e8.ContextualPlayabilityAgeGatedByDescriptor:
                            case e8.ContextualPlayabilityExperienceBlockedParentalControls:
                            case e8.ContextualPlayabilityCoreGated:
                            case e8.ContextualPlayabilityPlaytestDisabled:
                            case e8.ContextualPlayabilityTrustedFriendRequired:
                            default:
                                eJ(tn.Unplayable), t = (0, rs.jsx)(sP, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                })
                        }
                        return (0, rs.jsx)(sS, {
                            primaryButton: t,
                            secondaryButton: sI(F, u),
                            isPrimaryButtonLoading: H
                        })
                    },
                    PlayButton: s6,
                    PurchaseButton: sr,
                    Error: function(e) {
                        var t = e.playabilityStatus,
                            n = e.errorClassName,
                            r = e.containerRef,
                            i = aS()(Object.hasOwn(e7, t) ? e7[t] : e7[e8.UnplayableOtherReason]);
                        return (0, rs.jsx)("span", {
                            "data-testid": "play-error",
                            className: void 0 === n ? "error-message" : n,
                            ref: r,
                            children: i
                        })
                    },
                    ContextualMessage: function(e) {
                        var t = e.playabilityStatus,
                            n = e.shouldShowVpcPlayButtonUpsells,
                            r = e.unplayableDisplayText,
                            i = e.shouldShowNoticeAgreementIfPlayable,
                            a = e.contextualMessageClassName,
                            o = e.analyticsConfig,
                            l = aS(),
                            u = (0, ej.useRef)(null),
                            s = s8(l, {
                                playabilityStatus: t,
                                shouldShowVpcPlayButtonUpsells: n,
                                shouldShowNoticeAgreementIfPlayable: i,
                                unplayableDisplayText: r
                            });
                        return (s9(u, {
                            universeId: o.universeId,
                            playabilityStatus: t,
                            pageContext: o.pageContext,
                            attributionId: o.attributionId,
                            contextualMessage: null == s ? void 0 : s.message
                        }), s) ? (0, rs.jsx)("span", {
                            ref: u,
                            "data-testid": s.testId,
                            className: void 0 === a ? "contextual-message" : a,
                            children: s.message
                        }) : null
                    }
                }
            }), eL()(document).ready(function() {
                cw();
                var e = (0, eB.DeviceMeta)();
                (e.isUWPApp || e.isUniversalApp) && (ct.isJoinAttemptIdEnabled = !0, window.Roblox.AppHybridClientInterface = ct, ci.setGameLaunchInterface(ct)), ci.setGameLaunchLogger(cf)
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "GameLaunch");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/gameLaunch-cf9b626a0e993d5e.js.map