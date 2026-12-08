! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "65296a3aa19bd482eee8f153e8b80f1fd9dff680"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "3535100c-0678-4cd2-9df3-24574042bf05", e._sentryDebugIdIdentifier = "sentry-dbid-3535100c-0678-4cd2-9df3-24574042bf05")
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
                    var t = l(e),
                        n = t[0],
                        r = t[1];
                    return (n + r) * 3 / 4 - r
                }, t.toByteArray = function(e) {
                    var t, n, o = l(e),
                        a = o[0],
                        s = o[1],
                        u = new i((a + s) * 3 / 4 - s),
                        c = 0,
                        d = s > 0 ? a - 4 : a;
                    for (n = 0; n < d; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], u[c++] = t >> 16 & 255, u[c++] = t >> 8 & 255, u[c++] = 255 & t;
                    return 2 === s && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, u[c++] = 255 & t), 1 === s && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, u[c++] = t >> 8 & 255, u[c++] = 255 & t), u
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, i = r % 3, o = [], a = 0, s = r - i; a < s; a += 16383) o.push(function(e, t, r) {
                        for (var i, o = [], a = t; a < r; a += 3) i = (e[a] << 16 & 0xff0000) + (e[a + 1] << 8 & 65280) + (255 & e[a + 2]), o.push(n[i >> 18 & 63] + n[i >> 12 & 63] + n[i >> 6 & 63] + n[63 & i]);
                        return o.join("")
                    }(e, a, a + 16383 > s ? s : a + 16383));
                    return 1 === i ? o.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === i && o.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), o.join("")
                };
                for (var n = [], r = [], i = "u" > typeof Uint8Array ? Uint8Array : Array, o = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", a = 0, s = o.length; a < s; ++a) n[a] = o[a], r[o.charCodeAt(a)] = a;

                function l(e) {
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
                    o = n(742),
                    a = n(619),
                    s = "function" == typeof Symbol && "function" == typeof Symbol.for ? Symbol.for("nodejs.util.inspect.custom") : null;

                function l(e) {
                    if (e > 0x7fffffff) throw RangeError('The value "' + e + '" is invalid for option "size"');
                    var t = new Uint8Array(e);
                    return Object.setPrototypeOf(t, u.prototype), t
                }

                function u(e, t, n) {
                    if ("number" == typeof e) {
                        if ("string" == typeof t) throw TypeError('The "string" argument must be of type string. Received type number');
                        return f(e)
                    }
                    return c(e, t, n)
                }

                function c(e, t, n) {
                    if ("string" == typeof e) {
                        var r = e,
                            o = t;
                        if (("string" != typeof o || "" === o) && (o = "utf8"), !u.isEncoding(o)) throw TypeError("Unknown encoding: " + o);
                        var a = 0 | m(r, o),
                            s = l(a),
                            c = s.write(r, o);
                        return c !== a && (s = s.slice(0, c)), s
                    }
                    if (ArrayBuffer.isView(e)) {
                        var d = e;
                        if (R(d, Uint8Array)) {
                            var f = new Uint8Array(d);
                            return p(f.buffer, f.byteOffset, f.byteLength)
                        }
                        return h(d)
                    }
                    if (null == e) throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)));
                    if (R(e, ArrayBuffer) || e && R(e.buffer, ArrayBuffer) || "u" > typeof SharedArrayBuffer && (R(e, SharedArrayBuffer) || e && R(e.buffer, SharedArrayBuffer))) return p(e, t, n);
                    if ("number" == typeof e) throw TypeError('The "value" argument must not be of type number. Received type number');
                    var g = e.valueOf && e.valueOf();
                    if (null != g && g !== e) return u.from(g, t, n);
                    var y = function(e) {
                        if (u.isBuffer(e)) {
                            var t = 0 | v(e.length),
                                n = l(t);
                            return 0 === n.length || e.copy(n, 0, 0, t), n
                        }
                        return void 0 !== e.length ? "number" != typeof e.length || function(e) {
                            return e != e
                        }(e.length) ? l(0) : h(e) : "Buffer" === e.type && Array.isArray(e.data) ? h(e.data) : void 0
                    }(e);
                    if (y) return y;
                    if ("u" > typeof Symbol && null != Symbol.toPrimitive && "function" == typeof e[Symbol.toPrimitive]) return u.from(e[Symbol.toPrimitive]("string"), t, n);
                    throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)))
                }

                function d(e) {
                    if ("number" != typeof e) throw TypeError('"size" argument must be of type number');
                    if (e < 0) throw RangeError('The value "' + e + '" is invalid for option "size"')
                }

                function f(e) {
                    return d(e), l(e < 0 ? 0 : 0 | v(e))
                }

                function h(e) {
                    for (var t = e.length < 0 ? 0 : 0 | v(e.length), n = l(t), r = 0; r < t; r += 1) n[r] = 255 & e[r];
                    return n
                }

                function p(e, t, n) {
                    var r;
                    if (t < 0 || e.byteLength < t) throw RangeError('"offset" is outside of buffer bounds');
                    if (e.byteLength < t + (n || 0)) throw RangeError('"length" is outside of buffer bounds');
                    return Object.setPrototypeOf(r = void 0 === t && void 0 === n ? new Uint8Array(e) : void 0 === n ? new Uint8Array(e, t) : new Uint8Array(e, t, n), u.prototype), r
                }

                function v(e) {
                    if (e >= 0x7fffffff) throw RangeError("Attempt to allocate Buffer larger than maximum size: 0x7fffffff bytes");
                    return 0 | e
                }

                function m(e, t) {
                    if (u.isBuffer(e)) return e.length;
                    if (ArrayBuffer.isView(e) || R(e, ArrayBuffer)) return e.byteLength;
                    if ("string" != typeof e) throw TypeError('The "string" argument must be one of type string, Buffer, or ArrayBuffer. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    var n = e.length,
                        r = arguments.length > 2 && !0 === arguments[2];
                    if (!r && 0 === n) return 0;
                    for (var o = !1;;) switch (t) {
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return n;
                        case "utf8":
                        case "utf-8":
                            return A(e).length;
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return 2 * n;
                        case "hex":
                            return n >>> 1;
                        case "base64":
                            return _(e).length;
                        default:
                            if (o) return r ? -1 : A(e).length;
                            t = ("" + t).toLowerCase(), o = !0
                    }
                }

                function g(e, t, n) {
                    var r, i, a, s = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var i = "", o = t; o < n; ++o) i += O[e[o]];
                                return i
                            }(this, t, n);
                        case "utf8":
                        case "utf-8":
                            return x(this, t, n);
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
                            return r = this, i = t, a = n, 0 === i && a === r.length ? o.fromByteArray(r) : o.fromByteArray(r.slice(i, a));
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return function(e, t, n) {
                                for (var r = e.slice(t, n), i = "", o = 0; o < r.length - 1; o += 2) i += String.fromCharCode(r[o] + 256 * r[o + 1]);
                                return i
                            }(this, t, n);
                        default:
                            if (s) throw TypeError("Unknown encoding: " + e);
                            e = (e + "").toLowerCase(), s = !0
                    }
                }

                function y(e, t, n) {
                    var r = e[t];
                    e[t] = e[n], e[n] = r
                }

                function b(e, t, n, r, i) {
                    var o;
                    if (0 === e.length) return -1;
                    if ("string" == typeof n ? (r = n, n = 0) : n > 0x7fffffff ? n = 0x7fffffff : n < -0x80000000 && (n = -0x80000000), (o = n *= 1) != o && (n = i ? 0 : e.length - 1), n < 0 && (n = e.length + n), n >= e.length)
                        if (i) return -1;
                        else n = e.length - 1;
                    else if (n < 0)
                        if (!i) return -1;
                        else n = 0;
                    if ("string" == typeof t && (t = u.from(t, r)), u.isBuffer(t)) return 0 === t.length ? -1 : w(e, t, n, r, i);
                    if ("number" == typeof t) {
                        if (t &= 255, "function" == typeof Uint8Array.prototype.indexOf)
                            if (i) return Uint8Array.prototype.indexOf.call(e, t, n);
                            else return Uint8Array.prototype.lastIndexOf.call(e, t, n);
                        return w(e, [t], n, r, i)
                    }
                    throw TypeError("val must be string, number or Buffer")
                }

                function w(e, t, n, r, i) {
                    var o, a = 1,
                        s = e.length,
                        l = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        a = 2, s /= 2, l /= 2, n /= 2
                    }

                    function u(e, t) {
                        return 1 === a ? e[t] : e.readUInt16BE(t * a)
                    }
                    if (i) {
                        var c = -1;
                        for (o = n; o < s; o++)
                            if (u(e, o) === u(t, -1 === c ? 0 : o - c)) {
                                if (-1 === c && (c = o), o - c + 1 === l) return c * a
                            } else - 1 !== c && (o -= o - c), c = -1
                    } else
                        for (n + l > s && (n = s - l), o = n; o >= 0; o--) {
                            for (var d = !0, f = 0; f < l; f++)
                                if (u(e, o + f) !== u(t, f)) {
                                    d = !1;
                                    break
                                } if (d) return o
                        }
                    return -1
                }

                function x(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], i = t; i < n;) {
                        var o, a, s, l, u = e[i],
                            c = null,
                            d = u > 239 ? 4 : u > 223 ? 3 : u > 191 ? 2 : 1;
                        if (i + d <= n) switch (d) {
                            case 1:
                                u < 128 && (c = u);
                                break;
                            case 2:
                                (192 & (o = e[i + 1])) == 128 && (l = (31 & u) << 6 | 63 & o) > 127 && (c = l);
                                break;
                            case 3:
                                o = e[i + 1], a = e[i + 2], (192 & o) == 128 && (192 & a) == 128 && (l = (15 & u) << 12 | (63 & o) << 6 | 63 & a) > 2047 && (l < 55296 || l > 57343) && (c = l);
                                break;
                            case 4:
                                o = e[i + 1], a = e[i + 2], s = e[i + 3], (192 & o) == 128 && (192 & a) == 128 && (192 & s) == 128 && (l = (15 & u) << 18 | (63 & o) << 12 | (63 & a) << 6 | 63 & s) > 65535 && l < 1114112 && (c = l)
                        }
                        null === c ? (c = 65533, d = 1) : c > 65535 && (c -= 65536, r.push(c >>> 10 & 1023 | 55296), c = 56320 | 1023 & c), r.push(c), i += d
                    }
                    var f = r,
                        h = f.length;
                    if (h <= 4096) return String.fromCharCode.apply(String, f);
                    for (var p = "", v = 0; v < h;) p += String.fromCharCode.apply(String, f.slice(v, v += 4096));
                    return p
                }

                function S(e, t, n) {
                    if (e % 1 != 0 || e < 0) throw RangeError("offset is not uint");
                    if (e + t > n) throw RangeError("Trying to access beyond buffer length")
                }

                function E(e, t, n, r, i, o) {
                    if (!u.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > i || t < o) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function I(e, t, n, r, i, o) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function T(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || I(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), a.write(e, t, n, r, 23, 4), n + 4
                }

                function C(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || I(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), a.write(e, t, n, r, 52, 8), n + 8
                }
                t.Buffer = u, t.SlowBuffer = function(e) {
                    return +e != e && (e = 0), u.alloc(+e)
                }, t.INSPECT_MAX_BYTES = 50, t.kMaxLength = 0x7fffffff, u.TYPED_ARRAY_SUPPORT = function() {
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
                }(), !u.TYPED_ARRAY_SUPPORT && "u" > typeof console && "function" == typeof console.error && console.error("This browser lacks typed array (Uint8Array) support which is required by `buffer` v5.x. Use `buffer` v4.x if you require old browser support."), Object.defineProperty(u.prototype, "parent", {
                    enumerable: !0,
                    get: function() {
                        if (u.isBuffer(this)) return this.buffer
                    }
                }), Object.defineProperty(u.prototype, "offset", {
                    enumerable: !0,
                    get: function() {
                        if (u.isBuffer(this)) return this.byteOffset
                    }
                }), u.poolSize = 8192, u.from = function(e, t, n) {
                    return c(e, t, n)
                }, Object.setPrototypeOf(u.prototype, Uint8Array.prototype), Object.setPrototypeOf(u, Uint8Array), u.alloc = function(e, t, n) {
                    return (d(e), e <= 0) ? l(e) : void 0 !== t ? "string" == typeof n ? l(e).fill(t, n) : l(e).fill(t) : l(e)
                }, u.allocUnsafe = function(e) {
                    return f(e)
                }, u.allocUnsafeSlow = function(e) {
                    return f(e)
                }, u.isBuffer = function(e) {
                    return null != e && !0 === e._isBuffer && e !== u.prototype
                }, u.compare = function(e, t) {
                    if (R(e, Uint8Array) && (e = u.from(e, e.offset, e.byteLength)), R(t, Uint8Array) && (t = u.from(t, t.offset, t.byteLength)), !u.isBuffer(e) || !u.isBuffer(t)) throw TypeError('The "buf1", "buf2" arguments must be one of type Buffer or Uint8Array');
                    if (e === t) return 0;
                    for (var n = e.length, r = t.length, i = 0, o = Math.min(n, r); i < o; ++i)
                        if (e[i] !== t[i]) {
                            n = e[i], r = t[i];
                            break
                        } return n < r ? -1 : +(r < n)
                }, u.isEncoding = function(e) {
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
                }, u.concat = function(e, t) {
                    if (!Array.isArray(e)) throw TypeError('"list" argument must be an Array of Buffers');
                    if (0 === e.length) return u.alloc(0);
                    if (void 0 === t)
                        for (n = 0, t = 0; n < e.length; ++n) t += e[n].length;
                    var n, r = u.allocUnsafe(t),
                        i = 0;
                    for (n = 0; n < e.length; ++n) {
                        var o = e[n];
                        if (R(o, Uint8Array)) i + o.length > r.length ? u.from(o).copy(r, i) : Uint8Array.prototype.set.call(r, o, i);
                        else if (u.isBuffer(o)) o.copy(r, i);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        i += o.length
                    }
                    return r
                }, u.byteLength = m, u.prototype._isBuffer = !0, u.prototype.swap16 = function() {
                    var e = this.length;
                    if (e % 2 != 0) throw RangeError("Buffer size must be a multiple of 16-bits");
                    for (var t = 0; t < e; t += 2) y(this, t, t + 1);
                    return this
                }, u.prototype.swap32 = function() {
                    var e = this.length;
                    if (e % 4 != 0) throw RangeError("Buffer size must be a multiple of 32-bits");
                    for (var t = 0; t < e; t += 4) y(this, t, t + 3), y(this, t + 1, t + 2);
                    return this
                }, u.prototype.swap64 = function() {
                    var e = this.length;
                    if (e % 8 != 0) throw RangeError("Buffer size must be a multiple of 64-bits");
                    for (var t = 0; t < e; t += 8) y(this, t, t + 7), y(this, t + 1, t + 6), y(this, t + 2, t + 5), y(this, t + 3, t + 4);
                    return this
                }, u.prototype.toString = function() {
                    var e = this.length;
                    return 0 === e ? "" : 0 == arguments.length ? x(this, 0, e) : g.apply(this, arguments)
                }, u.prototype.toLocaleString = u.prototype.toString, u.prototype.equals = function(e) {
                    if (!u.isBuffer(e)) throw TypeError("Argument must be a Buffer");
                    return this === e || 0 === u.compare(this, e)
                }, u.prototype.inspect = function() {
                    var e = "",
                        n = t.INSPECT_MAX_BYTES;
                    return e = this.toString("hex", 0, n).replace(/(.{2})/g, "$1 ").trim(), this.length > n && (e += " ... "), "<Buffer " + e + ">"
                }, s && (u.prototype[s] = u.prototype.inspect), u.prototype.compare = function(e, t, n, r, o) {
                    if (R(e, Uint8Array) && (e = u.from(e, e.offset, e.byteLength)), !u.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === o && (o = this.length), t < 0 || n > e.length || r < 0 || o > this.length) throw RangeError("out of range index");
                    if (r >= o && t >= n) return 0;
                    if (r >= o) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, o >>>= 0, this === e) return 0;
                    for (var a = o - r, s = n - t, l = Math.min(a, s), c = this.slice(r, o), d = e.slice(t, n), f = 0; f < l; ++f)
                        if (c[f] !== d[f]) {
                            a = c[f], s = d[f];
                            break
                        } return a < s ? -1 : +(s < a)
                }, u.prototype.includes = function(e, t, n) {
                    return -1 !== this.indexOf(e, t, n)
                }, u.prototype.indexOf = function(e, t, n) {
                    return b(this, e, t, n, !0)
                }, u.prototype.lastIndexOf = function(e, t, n) {
                    return b(this, e, t, n, !1)
                }, u.prototype.write = function(e, t, n, r) {
                    if (void 0 === t) r = "utf8", n = this.length, t = 0;
                    else if (void 0 === n && "string" == typeof t) r = t, n = this.length, t = 0;
                    else if (isFinite(t)) t >>>= 0, isFinite(n) ? (n >>>= 0, void 0 === r && (r = "utf8")) : (r = n, n = void 0);
                    else throw Error("Buffer.write(string, encoding, offset[, length]) is no longer supported");
                    var i, o, a, s, l, u, c, d, f = this.length - t;
                    if ((void 0 === n || n > f) && (n = f), e.length > 0 && (n < 0 || t < 0) || t > this.length) throw RangeError("Attempt to write outside buffer bounds");
                    r || (r = "utf8");
                    for (var h = !1;;) switch (r) {
                        case "hex":
                            return function(e, t, n, r) {
                                n = Number(n) || 0;
                                var i = e.length - n;
                                r ? (r = Number(r)) > i && (r = i) : r = i;
                                var o = t.length;
                                r > o / 2 && (r = o / 2);
                                for (var a = 0; a < r; ++a) {
                                    var s, l = parseInt(t.substr(2 * a, 2), 16);
                                    if ((s = l) != s) break;
                                    e[n + a] = l
                                }
                                return a
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return i = t, o = n, N(A(e, this.length - i), this, i, o);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return a = t, s = n, N(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, a, s);
                        case "base64":
                            return l = t, u = n, N(_(e), this, l, u);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return c = t, d = n, N(function(e, t) {
                                for (var n, r, i = [], o = 0; o < e.length && !((t -= 2) < 0); ++o) r = (n = e.charCodeAt(o)) >> 8, i.push(n % 256), i.push(r);
                                return i
                            }(e, this.length - c), this, c, d);
                        default:
                            if (h) throw TypeError("Unknown encoding: " + r);
                            r = ("" + r).toLowerCase(), h = !0
                    }
                }, u.prototype.toJSON = function() {
                    return {
                        type: "Buffer",
                        data: Array.prototype.slice.call(this._arr || this, 0)
                    }
                }, u.prototype.slice = function(e, t) {
                    var n = this.length;
                    e = ~~e, t = void 0 === t ? n : ~~t, e < 0 ? (e += n) < 0 && (e = 0) : e > n && (e = n), t < 0 ? (t += n) < 0 && (t = 0) : t > n && (t = n), t < e && (t = e);
                    var r = this.subarray(e, t);
                    return Object.setPrototypeOf(r, u.prototype), r
                }, u.prototype.readUintLE = u.prototype.readUIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
                    return r
                }, u.prototype.readUintBE = u.prototype.readUIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e + --t], i = 1; t > 0 && (i *= 256);) r += this[e + --t] * i;
                    return r
                }, u.prototype.readUint8 = u.prototype.readUInt8 = function(e, t) {
                    return e >>>= 0, t || S(e, 1, this.length), this[e]
                }, u.prototype.readUint16LE = u.prototype.readUInt16LE = function(e, t) {
                    return e >>>= 0, t || S(e, 2, this.length), this[e] | this[e + 1] << 8
                }, u.prototype.readUint16BE = u.prototype.readUInt16BE = function(e, t) {
                    return e >>>= 0, t || S(e, 2, this.length), this[e] << 8 | this[e + 1]
                }, u.prototype.readUint32LE = u.prototype.readUInt32LE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), (this[e] | this[e + 1] << 8 | this[e + 2] << 16) + 0x1000000 * this[e + 3]
                }, u.prototype.readUint32BE = u.prototype.readUInt32BE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), 0x1000000 * this[e] + (this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3])
                }, u.prototype.readIntLE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
                    return r >= (i *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, u.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || S(e, t, this.length);
                    for (var r = t, i = 1, o = this[e + --r]; r > 0 && (i *= 256);) o += this[e + --r] * i;
                    return o >= (i *= 128) && (o -= Math.pow(2, 8 * t)), o
                }, u.prototype.readInt8 = function(e, t) {
                    return (e >>>= 0, t || S(e, 1, this.length), 128 & this[e]) ? -((255 - this[e] + 1) * 1) : this[e]
                }, u.prototype.readInt16LE = function(e, t) {
                    e >>>= 0, t || S(e, 2, this.length);
                    var n = this[e] | this[e + 1] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, u.prototype.readInt16BE = function(e, t) {
                    e >>>= 0, t || S(e, 2, this.length);
                    var n = this[e + 1] | this[e] << 8;
                    return 32768 & n ? 0xffff0000 | n : n
                }, u.prototype.readInt32LE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), this[e] | this[e + 1] << 8 | this[e + 2] << 16 | this[e + 3] << 24
                }, u.prototype.readInt32BE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), this[e] << 24 | this[e + 1] << 16 | this[e + 2] << 8 | this[e + 3]
                }, u.prototype.readFloatLE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), a.read(this, e, !0, 23, 4)
                }, u.prototype.readFloatBE = function(e, t) {
                    return e >>>= 0, t || S(e, 4, this.length), a.read(this, e, !1, 23, 4)
                }, u.prototype.readDoubleLE = function(e, t) {
                    return e >>>= 0, t || S(e, 8, this.length), a.read(this, e, !0, 52, 8)
                }, u.prototype.readDoubleBE = function(e, t) {
                    return e >>>= 0, t || S(e, 8, this.length), a.read(this, e, !1, 52, 8)
                }, u.prototype.writeUintLE = u.prototype.writeUIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        E(this, e, t, n, i, 0)
                    }
                    var o = 1,
                        a = 0;
                    for (this[t] = 255 & e; ++a < n && (o *= 256);) this[t + a] = e / o & 255;
                    return t + n
                }, u.prototype.writeUintBE = u.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        E(this, e, t, n, i, 0)
                    }
                    var o = n - 1,
                        a = 1;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) this[t + o] = e / a & 255;
                    return t + n
                }, u.prototype.writeUint8 = u.prototype.writeUInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 1, 255, 0), this[t] = 255 & e, t + 1
                }, u.prototype.writeUint16LE = u.prototype.writeUInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 2, 65535, 0), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, u.prototype.writeUint16BE = u.prototype.writeUInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 2, 65535, 0), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, u.prototype.writeUint32LE = u.prototype.writeUInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 4, 0xffffffff, 0), this[t + 3] = e >>> 24, this[t + 2] = e >>> 16, this[t + 1] = e >>> 8, this[t] = 255 & e, t + 4
                }, u.prototype.writeUint32BE = u.prototype.writeUInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 4, 0xffffffff, 0), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, u.prototype.writeIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        E(this, e, t, n, i - 1, -i)
                    }
                    var o = 0,
                        a = 1,
                        s = 0;
                    for (this[t] = 255 & e; ++o < n && (a *= 256);) e < 0 && 0 === s && 0 !== this[t + o - 1] && (s = 1), this[t + o] = (e / a | 0) - s & 255;
                    return t + n
                }, u.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        E(this, e, t, n, i - 1, -i)
                    }
                    var o = n - 1,
                        a = 1,
                        s = 0;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) e < 0 && 0 === s && 0 !== this[t + o + 1] && (s = 1), this[t + o] = (e / a | 0) - s & 255;
                    return t + n
                }, u.prototype.writeInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 1, 127, -128), e < 0 && (e = 255 + e + 1), this[t] = 255 & e, t + 1
                }, u.prototype.writeInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 2, 32767, -32768), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, u.prototype.writeInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 2, 32767, -32768), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, u.prototype.writeInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 4, 0x7fffffff, -0x80000000), this[t] = 255 & e, this[t + 1] = e >>> 8, this[t + 2] = e >>> 16, this[t + 3] = e >>> 24, t + 4
                }, u.prototype.writeInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || E(this, e, t, 4, 0x7fffffff, -0x80000000), e < 0 && (e = 0xffffffff + e + 1), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, u.prototype.writeFloatLE = function(e, t, n) {
                    return T(this, e, t, !0, n)
                }, u.prototype.writeFloatBE = function(e, t, n) {
                    return T(this, e, t, !1, n)
                }, u.prototype.writeDoubleLE = function(e, t, n) {
                    return C(this, e, t, !0, n)
                }, u.prototype.writeDoubleBE = function(e, t, n) {
                    return C(this, e, t, !1, n)
                }, u.prototype.copy = function(e, t, n, r) {
                    if (!u.isBuffer(e)) throw TypeError("argument should be a Buffer");
                    if (n || (n = 0), r || 0 === r || (r = this.length), t >= e.length && (t = e.length), t || (t = 0), r > 0 && r < n && (r = n), r === n || 0 === e.length || 0 === this.length) return 0;
                    if (t < 0) throw RangeError("targetStart out of bounds");
                    if (n < 0 || n >= this.length) throw RangeError("Index out of range");
                    if (r < 0) throw RangeError("sourceEnd out of bounds");
                    r > this.length && (r = this.length), e.length - t < r - n && (r = e.length - t + n);
                    var i = r - n;
                    return this === e && "function" == typeof Uint8Array.prototype.copyWithin ? this.copyWithin(t, n, r) : Uint8Array.prototype.set.call(e, this.subarray(n, r), t), i
                }, u.prototype.fill = function(e, t, n, r) {
                    if ("string" == typeof e) {
                        if ("string" == typeof t ? (r = t, t = 0, n = this.length) : "string" == typeof n && (r = n, n = this.length), void 0 !== r && "string" != typeof r) throw TypeError("encoding must be a string");
                        if ("string" == typeof r && !u.isEncoding(r)) throw TypeError("Unknown encoding: " + r);
                        if (1 === e.length) {
                            var i, o = e.charCodeAt(0);
                            ("utf8" === r && o < 128 || "latin1" === r) && (e = o)
                        }
                    } else "number" == typeof e ? e &= 255 : "boolean" == typeof e && (e = Number(e));
                    if (t < 0 || this.length < t || this.length < n) throw RangeError("Out of range index");
                    if (n <= t) return this;
                    if (t >>>= 0, n = void 0 === n ? this.length : n >>> 0, e || (e = 0), "number" == typeof e)
                        for (i = t; i < n; ++i) this[i] = e;
                    else {
                        var a = u.isBuffer(e) ? e : u.from(e, r),
                            s = a.length;
                        if (0 === s) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (i = 0; i < n - t; ++i) this[i + t] = a[i % s]
                    }
                    return this
                };
                var P = /[^+/0-9A-Za-z-_]/g;

                function A(e, t) {
                    t = t || 1 / 0;
                    for (var n, r = e.length, i = null, o = [], a = 0; a < r; ++a) {
                        if ((n = e.charCodeAt(a)) > 55295 && n < 57344) {
                            if (!i) {
                                if (n > 56319 || a + 1 === r) {
                                    (t -= 3) > -1 && o.push(239, 191, 189);
                                    continue
                                }
                                i = n;
                                continue
                            }
                            if (n < 56320) {
                                (t -= 3) > -1 && o.push(239, 191, 189), i = n;
                                continue
                            }
                            n = (i - 55296 << 10 | n - 56320) + 65536
                        } else i && (t -= 3) > -1 && o.push(239, 191, 189);
                        if (i = null, n < 128) {
                            if ((t -= 1) < 0) break;
                            o.push(n)
                        } else if (n < 2048) {
                            if ((t -= 2) < 0) break;
                            o.push(n >> 6 | 192, 63 & n | 128)
                        } else if (n < 65536) {
                            if ((t -= 3) < 0) break;
                            o.push(n >> 12 | 224, n >> 6 & 63 | 128, 63 & n | 128)
                        } else if (n < 1114112) {
                            if ((t -= 4) < 0) break;
                            o.push(n >> 18 | 240, n >> 12 & 63 | 128, n >> 6 & 63 | 128, 63 & n | 128)
                        } else throw Error("Invalid code point")
                    }
                    return o
                }

                function _(e) {
                    return o.toByteArray(function(e) {
                        if ((e = (e = e.split("=")[0]).trim().replace(P, "")).length < 2) return "";
                        for (; e.length % 4 != 0;) e += "=";
                        return e
                    }(e))
                }

                function N(e, t, n, r) {
                    for (var i = 0; i < r && !(i + n >= t.length) && !(i >= e.length); ++i) t[i + n] = e[i];
                    return i
                }

                function R(e, t) {
                    return r._(e, t) || null != e && null != e.constructor && null != e.constructor.name && e.constructor.name === t.name
                }
                var O = function() {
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
                        for (var e = "", o = 0; o < arguments.length; o++) {
                            var a = arguments[o];
                            a && (e = i(e, function(e) {
                                if ("string" == typeof e || "number" == typeof e) return e;
                                if ((void 0 === e ? "undefined" : r._(e)) !== "object") return "";
                                if (Array.isArray(e)) return n.apply(null, e);
                                if (e.toString !== Object.prototype.toString && !e.toString.toString().includes("[native code]")) return e.toString();
                                var o = "";
                                for (var a in e) t.call(e, a) && e[a] && (o = i(o, a));
                                return o
                            }(a)))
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
                    var o, a, s = 8 * i - r - 1,
                        l = (1 << s) - 1,
                        u = l >> 1,
                        c = -7,
                        d = n ? i - 1 : 0,
                        f = n ? -1 : 1,
                        h = e[t + d];
                    for (d += f, o = h & (1 << -c) - 1, h >>= -c, c += s; c > 0; o = 256 * o + e[t + d], d += f, c -= 8);
                    for (a = o & (1 << -c) - 1, o >>= -c, c += r; c > 0; a = 256 * a + e[t + d], d += f, c -= 8);
                    if (0 === o) o = 1 - u;
                    else {
                        if (o === l) return a ? NaN : 1 / 0 * (h ? -1 : 1);
                        a += Math.pow(2, r), o -= u
                    }
                    return (h ? -1 : 1) * a * Math.pow(2, o - r)
                }, t.write = function(e, t, n, r, i, o) {
                    var a, s, l, u = 8 * o - i - 1,
                        c = (1 << u) - 1,
                        d = c >> 1,
                        f = 5960464477539062e-23 * (23 === i),
                        h = r ? 0 : o - 1,
                        p = r ? 1 : -1,
                        v = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (s = +!!isNaN(t), a = c) : (a = Math.floor(Math.log(t) / Math.LN2), t * (l = Math.pow(2, -a)) < 1 && (a--, l *= 2), a + d >= 1 ? t += f / l : t += f * Math.pow(2, 1 - d), t * l >= 2 && (a++, l /= 2), a + d >= c ? (s = 0, a = c) : a + d >= 1 ? (s = (t * l - 1) * Math.pow(2, i), a += d) : (s = t * Math.pow(2, d - 1) * Math.pow(2, i), a = 0)); i >= 8; e[n + h] = 255 & s, h += p, s /= 256, i -= 8);
                    for (a = a << i | s, u += i; u > 0; e[n + h] = 255 & a, h += p, a /= 256, u -= 8);
                    e[n + h - p] |= 128 * v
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
                                for (var t = e, n = o(t); n;) n = o(t = n.ownerDocument);
                                return t
                            }(window.document),
                            t = [],
                            n = null,
                            i = null;
                        s.prototype.THROTTLE_TIMEOUT = 100, s.prototype.POLL_INTERVAL = null, s.prototype.USE_MUTATION_OBSERVER = !0, s._setupCrossOriginUpdater = function() {
                            return n || (n = function(e, n) {
                                i = e && n ? h(e, n) : d(), t.forEach(function(e) {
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
                                        e && (i && e.clearInterval(i), u(e, "resize", r, !0)), u(t, "scroll", r, !0), a && a.disconnect()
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
                                        o = c(i),
                                        s = this._rootContainsTarget(i),
                                        l = r.entry,
                                        u = e && s && this._computeTargetAndRootIntersection(i, o, t),
                                        f = null;
                                    this._rootContainsTarget(i) ? (!n || this.root) && (f = t) : f = d();
                                    var h = r.entry = new a({
                                        time: window.performance && performance.now && performance.now(),
                                        target: i,
                                        boundingClientRect: o,
                                        rootBounds: f,
                                        intersectionRect: u
                                    });
                                    l ? e && s ? this._hasCrossedThreshold(l, h) && this._queuedEntries.push(h) : l && l.isIntersecting && this._queuedEntries.push(h) : this._queuedEntries.push(h)
                                }, this), this._queuedEntries.length && this._callback(this.takeRecords(), this)
                            }
                        }, s.prototype._computeTargetAndRootIntersection = function(t, r, o) {
                            if ("none" != window.getComputedStyle(t).display) {
                                for (var a = r, s = v(t), l = !1; !l && s;) {
                                    var u = null,
                                        d = 1 == s.nodeType ? window.getComputedStyle(s) : {};
                                    if ("none" == d.display) return null;
                                    if (s == this.root || 9 == s.nodeType)
                                        if (l = !0, s == this.root || s == e) n && !this.root ? i && (0 != i.width || 0 != i.height) ? u = i : (s = null, u = null, a = null) : u = o;
                                        else {
                                            var f = v(s),
                                                p = f && c(f),
                                                m = f && this._computeTargetAndRootIntersection(f, p, o);
                                            p && m ? (s = f, u = h(p, m)) : (s = null, a = null)
                                        }
                                    else {
                                        var g = s.ownerDocument;
                                        s != g.body && s != g.documentElement && "visible" != d.overflow && (u = c(s))
                                    }
                                    if (u && (a = function(e, t) {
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
                                        }(u, a)), !a) break;
                                    s = s && v(s)
                                }
                                return a
                            }
                        }, s.prototype._getRootRect = function() {
                            var t;
                            if (this.root && !m(this.root)) t = c(this.root);
                            else {
                                var n = m(this.root) ? this.root : e,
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
                            return !this.root || p(e, this.root)
                        }, s.prototype._rootContainsTarget = function(t) {
                            var n = this.root && (this.root.ownerDocument || this.root) || e;
                            return p(n, t) && (!this.root || n == t.ownerDocument)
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

                    function u(e, t, n, r) {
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
                            n = v(n)
                        }
                        return !1
                    }

                    function v(t) {
                        var n = t.parentNode;
                        return 9 == t.nodeType && t != e ? o(t) : (n && n.assignedSlot && (n = n.assignedSlot.parentNode), n && 11 == n.nodeType && n.host) ? n.host : n
                    }

                    function m(e) {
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
                    u = parseInt,
                    c = (void 0 === n.g ? "undefined" : r._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                    d = ("u" < typeof self ? "undefined" : r._(self)) == "object" && self && self.Object === Object && self,
                    f = c || d || Function("return this")(),
                    h = Object.prototype.toString,
                    p = Math.max,
                    v = Math.min,
                    m = function() {
                        return f.Date.now()
                    };

                function g(e) {
                    var t = void 0 === e ? "undefined" : r._(e);
                    return !!e && ("object" == t || "function" == t)
                }

                function y(e) {
                    if ("number" == typeof e) return e;
                    if ((void 0 === (t = e) ? "undefined" : r._(t)) == "symbol" || t && (void 0 === t ? "undefined" : r._(t)) == "object" && "[object Symbol]" == h.call(t)) return i;
                    if (g(e)) {
                        var t, n = "function" == typeof e.valueOf ? e.valueOf() : e;
                        e = g(n) ? n + "" : n
                    }
                    if ("string" != typeof e) return 0 === e ? e : +e;
                    e = e.replace(o, "");
                    var c = s.test(e);
                    return c || l.test(e) ? u(e.slice(2), c ? 2 : 8) : a.test(e) ? i : +e
                }
                e.exports = function(e, t, n) {
                    var r, i, o, a, s, l, u = 0,
                        c = !1,
                        d = !1,
                        f = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function h(t) {
                        var n = r,
                            o = i;
                        return r = i = void 0, u = t, a = e.apply(o, n)
                    }

                    function b(e) {
                        var n = e - l,
                            r = e - u;
                        return void 0 === l || n >= t || n < 0 || d && r >= o
                    }

                    function w() {
                        var e, n, r, i = m();
                        if (b(i)) return x(i);
                        s = setTimeout(w, (e = i - l, n = i - u, r = t - e, d ? v(r, o - n) : r))
                    }

                    function x(e) {
                        return (s = void 0, f && r) ? h(e) : (r = i = void 0, a)
                    }

                    function S() {
                        var e, n = m(),
                            o = b(n);
                        if (r = arguments, i = this, l = n, o) {
                            if (void 0 === s) return u = e = l, s = setTimeout(w, t), c ? h(e) : a;
                            if (d) return s = setTimeout(w, t), h(l)
                        }
                        return void 0 === s && (s = setTimeout(w, t)), a
                    }
                    return t = y(t) || 0, g(n) && (c = !!n.leading, o = (d = "maxWait" in n) ? p(y(n.maxWait) || 0, t) : o, f = "trailing" in n ? !!n.trailing : f), S.cancel = function() {
                        void 0 !== s && clearTimeout(s), u = 0, r = l = i = s = void 0
                    }, S.flush = function() {
                        return void 0 === s ? a : x(m())
                    }, S
                }
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    i = n(844),
                    o = void 0 !== r,
                    a = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    s = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function l(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : i._(t)) === "object" && (n = t, t = void 0), o && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var l = JSON.parse(e, t);
                    if (null === l || (void 0 === l ? "undefined" : i._(l)) !== "object") return l;
                    var c = n && n.protoAction || "error",
                        d = n && n.constructorAction || "error";
                    if ("ignore" === c && "ignore" === d) return l;
                    if ("ignore" !== c && "ignore" !== d) {
                        if (!1 === a.test(e) && !1 === s.test(e)) return l
                    } else if ("ignore" !== c && "ignore" === d) {
                        if (!1 === a.test(e)) return l
                    } else if (!1 === s.test(e)) return l;
                    return u(l, {
                        protoAction: c,
                        constructorAction: d,
                        safe: n && n.safe
                    })
                }

                function u(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, o = t.constructorAction, a = void 0 === o ? "error" : o, s = t.safe, l = [e]; l.length;) {
                        var u = l;
                        l = [];
                        var c = !0,
                            d = !1,
                            f = void 0;
                        try {
                            for (var h, p = u[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                                var v = h.value;
                                if ("ignore" !== r && Object.prototype.hasOwnProperty.call(v, "__proto__")) {
                                    if (!0 === s) return null;
                                    if ("error" === r) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.__proto__
                                }
                                if ("ignore" !== a && Object.prototype.hasOwnProperty.call(v, "constructor") && null !== v.constructor && "object" === i._(v.constructor) && Object.prototype.hasOwnProperty.call(v.constructor, "prototype")) {
                                    if (!0 === s) return null;
                                    if ("error" === a) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.constructor
                                }
                                for (var m in v) {
                                    var g = v[m];
                                    g && (void 0 === g ? "undefined" : i._(g)) === "object" && l.push(g)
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
                        return l(e, t, n)
                    } finally {
                        Error.stackTraceLimit = r
                    }
                }
                e.exports = c, e.exports.default = c, e.exports.parse = c, e.exports.safeParse = function(e, t) {
                    var n = Error.stackTraceLimit;
                    Error.stackTraceLimit = 0;
                    try {
                        return l(e, t, {
                            safe: !0
                        })
                    } catch (e) {
                        return
                    } finally {
                        Error.stackTraceLimit = n
                    }
                }, e.exports.scan = u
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

            function e(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function t(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function r(t, n) {
                if (t) {
                    if ("string" == typeof t) return e(t, n);
                    var r = Object.prototype.toString.call(t).slice(8, -1);
                    if ("Object" === r && t.constructor && (r = t.constructor.name), "Map" === r || "Set" === r) return Array.from(r);
                    if ("Arguments" === r || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(r)) return e(t, n)
                }
            }

            function i(n) {
                return function(t) {
                    if (Array.isArray(t)) return e(t)
                }(n) || t(n) || r(n) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            var o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _, N, R, O, k, M, L, D, B, j, F, H, U, z, G, V, W, K, q, X, Z, Y, $, Q, J, ee, et, en, er, ei, eo, ea, es, el, eu, ec, ed, ef, eh, ep, ev, em, eg, ey, eb, ew, ex, eS, eE, eI, eT, eC, eP, eA, e_, eN, eR, eO, ek, eM, eL, eD, eB, ej, eF, eH, eU, ez, eG, eV, eW, eK, eq, eX, eZ, eY, e$, eQ, eJ, e0, e1, e2, e5, e3, e4, e6, e8, e9 = window.ReactJSX,
                e7 = window.Roblox["core-scripts"].util.ready,
                te = n.n(e7),
                tt = window.Roblox["core-scripts"].react,
                tn = window.TanstackQuery,
                tr = {
                    MountSearchLanding: "MountSearchLanding",
                    ShowSearchLanding: "ShowSearchLanding",
                    UpdateSearchSessionInfo: "UpdateSearchSessionInfo",
                    SetSearchLandingHasContent: "SetSearchLandingHasContent"
                },
                ti = {
                    ModalEvent: tr,
                    mountSearchLanding: function() {
                        return new Promise(function() {
                            var e = new CustomEvent(tr.MountSearchLanding, {
                                detail: {}
                            });
                            window.dispatchEvent(e)
                        })
                    },
                    showSearchLanding: function(e) {
                        return new Promise(function() {
                            var t = new CustomEvent(tr.ShowSearchLanding, {
                                detail: {
                                    sessionInfo: e
                                }
                            });
                            window.dispatchEvent(t)
                        })
                    },
                    updateSessionInfo: function(e) {
                        return new Promise(function() {
                            var t = new CustomEvent(tr.UpdateSearchSessionInfo, {
                                detail: {
                                    sessionInfo: e
                                }
                            });
                            window.dispatchEvent(t)
                        })
                    },
                    setSearchLandingHasContent: function() {
                        return new Promise(function() {
                            var e = new CustomEvent(tr.SetSearchLandingHasContent, {});
                            window.dispatchEvent(e)
                        })
                    }
                },
                to = n(784);

            function ta(e) {
                if (Array.isArray(e)) return e
            }

            function ts() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function tl(e, t) {
                return ta(e) || function(e, t) {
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
                }(e, t) || r(e, t) || ts()
            }
            var tu = window.React,
                tc = n.n(tu);

            function td(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function tf(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        td(e, t, n[t])
                    })
                }
                return e
            }
            var th = window.Roblox["core-scripts"].environmentUrls,
                tp = n.n(th),
                tv = window.Roblox["core-lib"].http.index,
                tm = window.Roblox["core-lib"].url.index,
                tg = function() {
                    return tm.Url.parse(tp().metricsApi).getOrThrow().withPath("/v1/games/report-event")
                },
                ty = function(e, t, n) {
                    try {
                        tv.postUntyped(e().withSearchParams(tf({
                            name: t
                        }, n)), "", {
                            credentials: "include",
                            keepalive: !0,
                            signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                        })
                    } catch (e) {}
                },
                tb = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    t.forEach(function(e) {
                        ty(tg, e)
                    })
                };

            function tw(e, t) {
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

            function tx(e) {
                return (tx = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function tS() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (tS = function() {
                    return !!e
                })()
            }
            var tE = n(844);

            function tI(e, t, n) {
                t = tx(t);
                var r = tS() ? Reflect.construct(t, n || [], tx(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, tE._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }

            function tT(e, t) {
                if (!(0, to._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function tC(e, t) {
                return (tC = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function tP(e, t, n) {
                return (tP = tS() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && tC(i, n.prototype), i
                }).apply(null, arguments)
            }

            function tA(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && tC(e, t)
            }

            function t_(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (t_ = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return tP(e, arguments, tx(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), tC(n, e)
                })(e)
            }

            function tN(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function tR(e, t, n) {
                return t && tN(e.prototype, t), n && tN(e, n), e
            }

            function tO(e, t) {
                var n = t && t.cache ? t.cache : tB,
                    r = t && t.serializer ? t.serializer : tL;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? tk : tM;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function tk(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
            }

            function tM(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
            }
            var tL = function() {
                    return JSON.stringify(arguments)
                },
                tD = function() {
                    function e() {
                        tT(this, e), this.cache = Object.create(null)
                    }
                    return tR(e, [{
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
                tB = {
                    create: function() {
                        return new tD
                    }
                },
                tj = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, tM.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, tk.bind(this, e, n, r)
                    }
                },
                tF = function(e) {
                    function t(e, n) {
                        tT(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = tI(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return tA(t, e), t
                }(t_(Error)),
                tH = ((y = tH || {}).MISSING_MESSAGE = "MISSING_MESSAGE", y.MISSING_FORMAT = "MISSING_FORMAT", y.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", y.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", y.INVALID_MESSAGE = "INVALID_MESSAGE", y.INVALID_KEY = "INVALID_KEY", y.FORMATTING_ERROR = "FORMATTING_ERROR", y);

            function tU(e, t) {
                return tO(e, {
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
                    strategy: tj.variadic
                })
            }

            function tz(e, t) {
                return tU(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return tP(e, i(n))
                }, t)
            }

            function tG(e, t) {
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

            function tV() {
                return (tV = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function tW(e) {
                if (null == e) throw TypeError("Cannot destructure " + e);
                return e
            }

            function tK(e) {
                return ta(e) || t(e) || r(e) || ts()
            }
            var tq = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                tX = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                tZ = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                tY = /^(@+)?(\+|#+)?[rs]?$/g,
                t$ = /(\*)(0+)|(#+)(0+)|(0+)/g,
                tQ = /^(0+)$/;

            function tJ(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(tY, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function t0(e) {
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

            function t1(e) {
                var t = t0(e);
                return t || {}
            }
            var t2 = ((b = {})[b.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", b[b.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", b[b.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", b[b.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", b[b.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", b[b.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", b[b.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", b[b.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", b[b.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", b[b.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", b[b.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", b[b.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", b[b.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", b[b.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", b[b.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", b[b.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", b[b.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", b[b.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", b[b.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", b[b.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", b[b.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", b[b.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", b[b.INVALID_TAG = 23] = "INVALID_TAG", b[b.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", b[b.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", b[b.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", b);

            function t5(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tE._)(e)) === "object" && 0 === e.type)
            }

            function t3(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tE._)(e)) === "object" && 1 === e.type)
            }
            var t4 = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                t6 = {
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
                t8 = new RegExp("^".concat(t4.source, "*")),
                t9 = new RegExp("".concat(t4.source, "*$"));

            function t7(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var ne = !!Object.fromEntries,
                nt = !!String.prototype.trimStart,
                nn = !!String.prototype.trimEnd,
                nr = ne ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var s = tl(o.value, 2),
                                l = s[0],
                                u = s[1];
                            t[l] = u
                        }
                    } catch (e) {
                        r = !0, i = e
                    } finally {
                        try {
                            n || null == a.return || a.return()
                        } finally {
                            if (r) throw i
                        }
                    }
                    return t
                },
                ni = nt ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(t8, "")
                },
                no = nn ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(t9, "")
                },
                na = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                ns = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        tT(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return tR(e, [{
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
                                                var o = e.charCodeAt(r + 1);
                                                r += o >= 56320 && o <= 57343 ? 2 : 1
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
                                                location: t7(n, this.clonePosition())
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
                                    var o = this.parseArgument(e, n);
                                    if (o.err) return o;
                                    r.push(o.val)
                                } else if (125 === i && e > 0) break;
                                else if (35 === i && ("plural" === t || "selectordinal" === t)) {
                                    var a = this.clonePosition();
                                    this.bump(), r.push({
                                        type: 7,
                                        location: t7(a, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && nl(this.peek() || 0)) {
                                        var s = this.parseTag(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    } else {
                                        var l = this.parseLiteral(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    }
                                else if (!n) return this.error(26, t7(this.clonePosition(), this.clonePosition()));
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
                                    location: t7(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, t7(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var o = i.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, t7(n, this.clonePosition()));
                            if (this.isEOF() || !nl(this.char())) return this.error(23, t7(a, this.clonePosition()));
                            var s = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, t7(s, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: o,
                                    location: t7(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, t7(a, this.clonePosition()))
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
                                var o = this.tryParseUnquoted(e, t);
                                if (o) {
                                    r += o;
                                    continue
                                }
                                var a = this.tryParseLeftAngleBracket();
                                if (a) {
                                    r += a;
                                    continue
                                }
                                break
                            }
                            return {
                                val: {
                                    type: 0,
                                    value: r,
                                    location: t7(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (nl(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, i(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, t7(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, t7(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, t7(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, t7(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: t7(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, t7(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, t7(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, na.lastIndex = r, null != (t = na.exec(e)[1]) ? t : ""),
                                o = r + i.length;
                            return this.bumpTo(o), {
                                value: i,
                                location: t7(n, this.clonePosition())
                            }
                        }
                    }, {
                        key: "parseArgumentOptions",
                        value: function(e, t, n, r) {
                            var i = this.clonePosition(),
                                o = this.parseIdentifierIfPossible().value,
                                a = this.clonePosition();
                            switch (o) {
                                case "":
                                    return this.error(4, t7(i, a));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var s, l = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var u = this.clonePosition(),
                                            c = this.parseSimpleArgStyleIfPossible();
                                        if (c.err) return c;
                                        var d = no(c.val);
                                        if (0 === d.length) return this.error(6, t7(this.clonePosition(), this.clonePosition()));
                                        l = {
                                            style: d,
                                            styleLocation: t7(u, this.clonePosition())
                                        }
                                    }
                                    var f = this.tryParseArgumentClose(r);
                                    if (f.err) return f;
                                    var h = t7(r, this.clonePosition());
                                    if (l && l.style.startsWith("::")) {
                                        var p = ni(l.style.slice(2));
                                        if ("number" === o) {
                                            var v = this.parseNumberSkeletonFromString(p, l.styleLocation);
                                            if (v.err) return v;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: h,
                                                    style: v.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === p.length) return this.error(10, h);
                                        var m, g = p;
                                        return this.locale && (g = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var o = 0; r + 1 < e.length && e.charAt(r + 1) === i;) o++, r++;
                                                    var a = 1 + (1 & o),
                                                        s = o < 2 ? 1 : 3 + (o >> 1),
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
                                                            return "root" !== r && (t = e.maximize().region), (t6[t || ""] || t6[r || ""] || t6["".concat(r, "-001")] || t6["001"])[0]
                                                        }(t);
                                                    for (("H" == l || "k" == l) && (s = 0); s-- > 0;) n += "a";
                                                    for (; a-- > 0;) n = l + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(p, this.locale)), {
                                            val: {
                                                type: "date" === o ? 3 : 4,
                                                value: n,
                                                location: h,
                                                style: {
                                                    type: 1,
                                                    pattern: g,
                                                    location: l.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (m = {}, g.replace(tq, function(e) {
                                                        var t = e.length;
                                                        switch (e[0]) {
                                                            case "G":
                                                                m.era = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "y":
                                                                m.year = 2 === t ? "2-digit" : "numeric";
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
                                                                m.month = ["numeric", "2-digit", "short", "long", "narrow"][t - 1];
                                                                break;
                                                            case "w":
                                                            case "W":
                                                                throw RangeError("`w/W` (week) patterns are not supported");
                                                            case "d":
                                                                m.day = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "D":
                                                            case "F":
                                                            case "g":
                                                                throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
                                                            case "E":
                                                                m.weekday = 4 === t ? "long" : 5 === t ? "narrow" : "short";
                                                                break;
                                                            case "e":
                                                                if (t < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
                                                                m.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "c":
                                                                if (t < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
                                                                m.weekday = ["short", "long", "narrow", "short"][t - 4];
                                                                break;
                                                            case "a":
                                                                m.hour12 = !0;
                                                                break;
                                                            case "b":
                                                            case "B":
                                                                throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
                                                            case "h":
                                                                m.hourCycle = "h12", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "H":
                                                                m.hourCycle = "h23", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "K":
                                                                m.hourCycle = "h11", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "k":
                                                                m.hourCycle = "h24", m.hour = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "j":
                                                            case "J":
                                                            case "C":
                                                                throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
                                                            case "m":
                                                                m.minute = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "s":
                                                                m.second = ["numeric", "2-digit"][t - 1];
                                                                break;
                                                            case "S":
                                                            case "A":
                                                                throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
                                                            case "z":
                                                                m.timeZoneName = t < 4 ? "short" : "long";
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
                                                    }), m) : {}
                                                }
                                            },
                                            err: null
                                        }
                                    }
                                    return {
                                        val: {
                                            type: "number" === o ? 2 : "date" === o ? 3 : 4,
                                            value: n,
                                            location: h,
                                            style: null != (s = null == l ? void 0 : l.style) ? s : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var y = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, t7(y, tf({}, y)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        w = 0;
                                    if ("select" !== o && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, t7(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var x = this.tryParseDecimalInteger(13, 14);
                                        if (x.err) return x;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), w = x.val
                                    }
                                    var S = this.tryParsePluralOrSelectOptions(e, o, t, b);
                                    if (S.err) return S;
                                    var E = this.tryParseArgumentClose(r);
                                    if (E.err) return E;
                                    var I = t7(r, this.clonePosition());
                                    if ("select" === o) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: nr(S.val),
                                            location: I
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: nr(S.val),
                                            offset: w,
                                            pluralType: "plural" === o ? "cardinal" : "ordinal",
                                            location: I
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, t7(i, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, t7(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, t7(n, this.clonePosition()));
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
                                    var t = e.split(tX).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        o = void 0;
                                    try {
                                        for (var a, s = t[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) {
                                            var l = a.value.split("/");
                                            if (0 === l.length) throw Error("Invalid number skeleton");
                                            var u = tK(l),
                                                c = u[0],
                                                d = u.slice(1),
                                                f = !0,
                                                h = !1,
                                                p = void 0;
                                            try {
                                                for (var v, m = d[Symbol.iterator](); !(f = (v = m.next()).done); f = !0) {
                                                    var g = v.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                h = !0, p = e
                                            } finally {
                                                try {
                                                    f || null == m.return || m.return()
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
                                        i = !0, o = e
                                    } finally {
                                        try {
                                            r || null == s.return || s.return()
                                        } finally {
                                            if (i) throw o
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
                                            for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                                var s = o.value;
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
                                                        t = tf(tw(tf({}, t), {
                                                            notation: "scientific"
                                                        }), s.options.reduce(function(e, t) {
                                                            return tf({}, e, t1(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = tf(tw(tf({}, t), {
                                                            notation: "engineering"
                                                        }), s.options.reduce(function(e, t) {
                                                            return tf({}, e, t1(t))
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
                                                        s.options[0].replace(t$, function(e, n, r, i, o, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (tQ.test(s.stem)) {
                                                    t.minimumIntegerDigits = s.stem.length;
                                                    continue
                                                }
                                                if (tZ.test(s.stem)) {
                                                    if (s.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    s.stem.replace(tZ, function(e, n, r, i, o, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var l = s.options[0];
                                                    "w" === l ? t = tw(tf({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : l && (t = tf({}, t, tJ(l)));
                                                    continue
                                                }
                                                if (tY.test(s.stem)) {
                                                    t = tf({}, t, tJ(s.stem));
                                                    continue
                                                }
                                                var u = t0(s.stem);
                                                u && (t = tf({}, t, u));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !tQ.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(s.stem);
                                                c && (t = tf({}, t, c))
                                            }
                                        } catch (e) {
                                            r = !0, i = e
                                        } finally {
                                            try {
                                                n || null == a.return || a.return()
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
                            for (var i = !1, o = [], a = new Set, s = r.value, l = r.location;;) {
                                if (0 === s.length) {
                                    var u, c = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        l = t7(c, this.clonePosition()), s = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (a.has(s)) return this.error("select" === t ? 21 : 20, l);
                                "other" === s && (i = !0), this.bumpSpace();
                                var f = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, t7(this.clonePosition(), this.clonePosition()));
                                var h = this.parseMessage(e + 1, t, n);
                                if (h.err) return h;
                                var p = this.tryParseArgumentClose(f);
                                if (p.err) return p;
                                o.push([s, {
                                    value: h.val,
                                    location: t7(f, this.clonePosition())
                                }]), a.add(s), this.bumpSpace(), s = (u = this.parseIdentifierIfPossible()).value, l = u.location
                            }
                            return 0 === o.length ? this.error("select" === t ? 15 : 16, t7(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, t7(this.clonePosition(), this.clonePosition())) : {
                                val: o,
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseDecimalInteger",
                        value: function(e, t) {
                            var n = 1,
                                r = this.clonePosition();
                            this.bumpIf("+") || this.bumpIf("-") && (n = -1);
                            for (var i = !1, o = 0; !this.isEOF();) {
                                var a = this.char();
                                if (a >= 48 && a <= 57) i = !0, o = 10 * o + (a - 48), this.bump();
                                else break
                            }
                            var s = t7(r, this.clonePosition());
                            return i ? Number.isSafeInteger(o *= n) ? {
                                val: o,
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

            function nl(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var nu = function(e) {
                    function t(e, n, r) {
                        var i;
                        return tT(this, t), (i = tI(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return tA(t, e), tR(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(t_(Error)),
                nc = function(e) {
                    function t(e, n, r, i) {
                        return tT(this, t), tI(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return tA(t, e), t
                }(nu),
                nd = function(e) {
                    function t(e, n, r) {
                        return tT(this, t), tI(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return tA(t, e), t
                }(nu),
                nf = function(e) {
                    function t(e, n) {
                        return tT(this, t), tI(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return tA(t, e), t
                }(nu);

            function nh(e) {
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
            var np = ((ez = function() {
                function e(t) {
                    var n, r = this,
                        o = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        a = arguments.length > 2 ? arguments[2] : void 0,
                        s = arguments.length > 3 ? arguments[3] : void 0;
                    if (tT(this, e), this.formatterCache = {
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
                            return function e(t, n, r, o, a, s, l) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var u = [],
                                    c = !0,
                                    d = !1,
                                    f = void 0;
                                try {
                                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                                        var v = h.value;
                                        if (0 === v.type) {
                                            u.push({
                                                type: 0,
                                                value: v.value
                                            });
                                            continue
                                        }
                                        if (7 === v.type) {
                                            "number" == typeof s && u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(s)
                                            });
                                            continue
                                        }
                                        var m = v.value;
                                        if (!(a && m in a)) throw new nf(m, l);
                                        var g = a[m];
                                        if (1 === v.type) {
                                            g && "string" != typeof g && "number" != typeof g && (void 0 === g ? "undefined" : (0, tE._)(g)) !== "bigint" || (g = "string" == typeof g || "number" == typeof g || (void 0 === g ? "undefined" : (0, tE._)(g)) === "bigint" ? String(g) : ""), u.push({
                                                type: +("string" != typeof g),
                                                value: g
                                            });
                                            continue
                                        }
                                        if (3 === v.type) {
                                            var y = "string" == typeof v.style ? o.date[v.style] : t3(v.style) ? v.style.parsedOptions : void 0;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(g)
                                            });
                                            continue
                                        }
                                        if (4 === v.type) {
                                            var b = "string" == typeof v.style ? o.time[v.style] : t3(v.style) ? v.style.parsedOptions : o.time.medium;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, b).format(g)
                                            });
                                            continue
                                        }
                                        if (2 === v.type) {
                                            var w = "string" == typeof v.style ? o.number[v.style] : t5(v.style) ? v.style.parsedOptions : void 0;
                                            if (w && w.scale) {
                                                var x = w.scale || 1;
                                                if ((void 0 === g ? "undefined" : (0, tE._)(g)) === "bigint") {
                                                    if (!Number.isInteger(x)) throw TypeError("Cannot apply fractional scale ".concat(x, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    g *= BigInt(x)
                                                } else g *= x
                                            }
                                            u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, w).format(g)
                                            });
                                            continue
                                        }
                                        if (8 === v.type) {
                                            var S = v.children,
                                                E = v.value,
                                                I = a[E];
                                            if ("function" != typeof I) throw new nd(E, "function", l);
                                            var T = I(e(S, n, r, o, a, s).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(T) || (T = [T]), u.push.apply(u, i(T.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === v.type) {
                                            var C = g,
                                                P = (Object.prototype.hasOwnProperty.call(v.options, C) ? v.options[C] : void 0) || v.options.other;
                                            if (!P) throw new nc(v.value, g, Object.keys(v.options), l);
                                            u.push.apply(u, i(e(P.value, n, r, o, a)));
                                            continue
                                        }
                                        if (6 === v.type) {
                                            var A = "=".concat(g),
                                                _ = Object.prototype.hasOwnProperty.call(v.options, A) ? v.options[A] : void 0;
                                            if (!_) {
                                                if (!Intl.PluralRules) throw new nu('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", l);
                                                var N = (void 0 === g ? "undefined" : (0, tE._)(g)) === "bigint" ? Number(g) : g,
                                                    R = r.getPluralRules(n, {
                                                        type: v.pluralType
                                                    }).select(N - (v.offset || 0));
                                                _ = (Object.prototype.hasOwnProperty.call(v.options, R) ? v.options[R] : void 0) || v.options.other
                                            }
                                            if (!_) throw new nc(v.value, g, Object.keys(v.options), l);
                                            var O = (void 0 === g ? "undefined" : (0, tE._)(g)) === "bigint" ? Number(g) : g;
                                            u.push.apply(u, i(e(_.value, n, r, o, a, O - (v.offset || 0))));
                                            continue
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
                        }, this.locales = o, this.resolvedLocale = e.resolveLocale(o), "string" == typeof t) {
                        if (this.message = t, !e.__parse) throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
                        var l = s || {},
                            u = (tW(l), tV({}, l));
                        this.ast = e.__parse(t, tw(tf({}, u), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, a ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = a[t]) ? tf({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = tf({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, tf({}, n)) : n), this.formatters = s && s.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: tO(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tP(Intl.NumberFormat, i(t))
                            }, {
                                cache: nh(e.number),
                                strategy: tj.variadic
                            }),
                            getDateTimeFormat: tO(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tP(Intl.DateTimeFormat, i(t))
                            }, {
                                cache: nh(e.dateTime),
                                strategy: tj.variadic
                            }),
                            getPluralRules: tO(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return tP(Intl.PluralRules, i(t))
                            }, {
                                cache: nh(e.pluralRules),
                                strategy: tj.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return tR(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, ez.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, ez.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new ns(e, t = tf({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(t2[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && t5(t.style) || (3 === t.type || 4 === t.type) && t3(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, ez.formats = {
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
            }, ez);

            function nv() {
                for (var e, t, n, r, i, o = arguments.length, a = Array(o), s = 0; s < o; s++) a[s] = arguments[s];
                var l = tl(a, 4),
                    u = (l[0], l[1]),
                    c = l[2],
                    d = l[3];
                if (Array.isArray(u)) throw new tF(tH.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === u ? "undefined" : (0, tE._)(u))) throw new tF(tH.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof u) {
                    var f = c || /'[{}<#|']/.test(u) ? void 0 : u;
                    if (f) return f
                }
                var h = d.cache,
                    p = d.formats,
                    v = d.formatters,
                    m = d.globalFormats,
                    g = d.locale,
                    y = d.timeZone;
                v.getMessageFormat || (v.getMessageFormat = tU(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new np(t[0], t[1], t[2], tf({
                        formatters: v
                    }, t[3]))
                }, h.message));
                try {
                    i = v.getMessageFormat(u, g, (e = np.formats.date, t = np.formats.time, n = tf({}, null == m ? void 0 : m.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: tf({}, e, n),
                        time: tf({}, t, n),
                        number: tf({}, null == m ? void 0 : m.number, null == p ? void 0 : p.number)
                    }, y && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, s = Object.entries(t)[Symbol.iterator](); !(n = (a = s.next()).done); n = !0) {
                                var l = tl(a.value, 2),
                                    u = l[0],
                                    c = l[1];
                                t[u] = tf({
                                    timeZone: y
                                }, c)
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                n || null == s.return || s.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                    }), r), {
                        formatters: tw(tf({}, v), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return v.getDateTimeFormat(e, tw(tf({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : y
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new tF(tH.INVALID_MESSAGE, void 0)
                }
                var b = i.format(c);
                return (0, tu.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function nm() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function ng(e) {
                return nm(e.namespace, e.key)
            }

            function ny(e) {
                console.error(e)
            }

            function nb(e, t, n, r) {
                var i = nm(r, n);
                if (!t) throw Error(i);
                var o = t;
                return n.split(".").forEach(function(t) {
                    var n = o[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    o = n
                }), o
            }
            nv.raw = !0;
            var nw = (0, tu.createContext)(void 0);

            function nx(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    o = e.messages,
                    a = e.now,
                    s = e.onError,
                    l = e.timeZone,
                    u = (0, tu.useContext)(nw),
                    c = (0, tu.useMemo)(function() {
                        return (null == u ? void 0 : u.cache) || {
                            dateTime: {},
                            number: {},
                            message: {},
                            relativeTime: {},
                            pluralRules: {},
                            list: {},
                            displayNames: {}
                        }
                    }, [i, null == u ? void 0 : u.cache]),
                    d = (0, tu.useMemo)(function() {
                        return (null == u ? void 0 : u.formatters) || {
                            getDateTimeFormat: tz(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: tz(Intl.NumberFormat, c.number),
                            getPluralRules: tz(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: tz(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: tz(Intl.ListFormat, c.list),
                            getDisplayNames: tz(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == u ? void 0 : u.formatters]),
                    f = (0, tu.useMemo)(function() {
                        var e, t, f, h, p;
                        return tw(tf({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == u ? void 0 : u.formats : n,
                            getMessageFallback: r || (null == u ? void 0 : u.getMessageFallback),
                            messages: void 0 === o ? null == u ? void 0 : u.messages : o,
                            now: a || (null == u ? void 0 : u.now),
                            onError: s || (null == u ? void 0 : u.onError),
                            timeZone: l || (null == u ? void 0 : u.timeZone)
                        }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, tw(tf({}, tG(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: h || void 0,
                            onError: p || ny,
                            getMessageFallback: f || ng
                        }))), {
                            formatters: d,
                            cache: c
                        })
                    }, [c, n, d, r, i, o, a, s, u, l]);
                return (0, e9.jsx)(nw.Provider, {
                    value: f,
                    children: t
                })
            }

            function nS() {
                var e = (0, tu.useContext)(nw);
                if (!e) throw Error(void 0);
                return e
            }
            var nE = !1,
                nI = "u" < typeof window,
                nT = "__FN_nvfToKPAOuiV__",
                nC = "__FN_END_nvfToKPAOuiV__",
                nP = new RegExp("".concat(nT, "(\\d+)\\|")),
                nA = new RegExp("".concat(nC, "(\\d+)\\|")),
                n_ = function(e, t, n) {
                    var r = tf({}, n),
                        o = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            i = "".concat(nT).concat(n, "|"),
                            a = "".concat(nC).concat(n, "|");
                        r[e.opening] = i, r[e.closing] = a, o[n] = {
                            start: i,
                            end: a,
                            render: e.render
                        }
                    });
                    var a = function(e) {
                            var t = [],
                                n = nP.exec(e),
                                r = nA.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var s = null == n[1] ? void 0 : o[n[1]];
                            if (null == s) return null;
                            var l = e.indexOf(s.end);
                            if (l < n.index + n[0].length) return null;
                            var u = a(e.slice(n.index + n[0].length, l));
                            if (null == u) return null;
                            t.push(s.render(u));
                            var c = e.slice(l + s.end.length);
                            if (c.length > 0) {
                                var d = a(c);
                                if (null == d) return null;
                                t.push.apply(t, i(d))
                            }
                            return t
                        },
                        s = a(e(r));
                    return null == s ? null : s.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, e9.jsx)(tu.Fragment, {
                            children: e
                        }, t)
                    })
                },
                nN = function(e) {
                    return e.replaceAll(".", ":")
                };

            function nR(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function nO(e, t, n, r, i, o, a) {
                try {
                    var s = e[o](a),
                        l = s.value
                } catch (e) {
                    n(e);
                    return
                }
                s.done ? t(l) : Promise.resolve(l).then(r, i)
            }

            function nk(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var o = e.apply(t, n);

                        function a(e) {
                            nO(o, r, i, a, s, "next", e)
                        }

                        function s(e) {
                            nO(o, r, i, a, s, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function nM(e, t) {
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
                        var u = [s, l];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, u[0] && (o = 0)), o;) try {
                            if (n = 1, r && (i = 2 & u[0] ? r.return : u[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, u[1])).done) return i;
                            switch (r = 0, i && (u = [2 & u[0], i.value]), u[0]) {
                                case 0:
                                case 1:
                                    i = u;
                                    break;
                                case 4:
                                    return o.label++, {
                                        value: u[1],
                                        done: !1
                                    };
                                case 5:
                                    o.label++, r = u[1], u = [0];
                                    continue;
                                case 7:
                                    u = o.ops.pop(), o.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === u[0] || 2 === u[0])) {
                                        o = 0;
                                        continue
                                    }
                                    if (3 === u[0] && (!i || u[1] > i[0] && u[1] < i[3])) {
                                        o.label = u[1];
                                        break
                                    }
                                    if (6 === u[0] && o.label < i[1]) {
                                        o.label = i[1], i = u;
                                        break
                                    }
                                    if (i && o.label < i[2]) {
                                        o.label = i[2], o.ops.push(u);
                                        break
                                    }
                                    i[2] && o.ops.pop(), o.trys.pop();
                                    continue
                            }
                            u = t.call(e, o)
                        } catch (e) {
                            u = [6, e], r = 0
                        } finally {
                            n = i = 0
                        }
                        if (5 & u[0]) throw u[1];
                        return {
                            value: u[0] ? u[1] : void 0,
                            done: !0
                        }
                    }
                }
            }

            function nL() {
                return null != eG || (eG = "".concat(tp().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), eG
            }
            var nD = function() {},
                nB = function(e, t) {
                    return e << 3 | t
                },
                nj = nB(1, 2),
                nF = nB(2, 2),
                nH = nB(5, 2),
                nU = nB(6, 2),
                nz = nB(8, 2),
                nG = nB(1, 2),
                nV = nB(2, 1),
                nW = nB(3, 0),
                nK = nB(5, 2);
            nB(1, 2), nB(2, 1), nB(3, 0), nB(4, 2), nB(5, 2), nB(6, 0), nB(8, 2);
            var nq = nB(4, 0),
                nX = nB(6, 2),
                nZ = nB(7, 2);
            nB(1, 0), nB(2, 2);
            var nY = nB(1, 2),
                n$ = nB(2, 2),
                nQ = nB(1, 2);
            nB(1, 2), nB(2, 2), nB(1, 2);
            var nJ = new TextEncoder,
                n0 = function() {
                    function e() {
                        tT(this, e), td(this, "buf", [])
                    }
                    return tR(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, tE._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = nJ.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = t[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var s = o.value;
                                    this.buf.push(s)
                                }
                            } catch (e) {
                                r = !0, i = e
                            } finally {
                                try {
                                    n || null == a.return || a.return()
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
                                for (var i, o = e[Symbol.iterator](); !(t = (i = o.next()).done); t = !0) {
                                    var a = i.value;
                                    this.buf.push(a)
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

            function n1(e, t, n) {
                var r = new n0;
                return r.writeVarint(nB(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function n2(e) {
                var t = new n0;
                if (t.writeVarint(nG), t.writeString(e.name), t.writeVarint(nV), t.writeDouble(e.value), t.writeVarint(nW), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new n0,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                                var e = tl(o.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = n1(n, nB(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(nH), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var a = n1(n, nB(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(nU), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : (0, tE._)(r)) === "bigint") {
                                    var s = n1(n, nB(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(nF), t.writeBytes(s)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var l = n1(n, nB(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(nj), t.writeBytes(l)
                                        } else if (Number.isInteger(r)) {
                                    var u = n1(n, nB(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(nF), t.writeBytes(u)
                                } else {
                                    var c = n1(n, nB(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(nz), t.writeBytes(c)
                                } else {
                                    var d = n1(n, nB(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(nH), t.writeBytes(d)
                                }
                            }()
                        } catch (e) {
                            r = !0, i = e
                        } finally {
                            try {
                                n || null == a.return || a.return()
                            } finally {
                                if (r) throw i
                            }
                        }
                        return t.toBytes()
                    }(e.attributes);
                    t.writeVarint(nK), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function n5(e, t, n) {
                var r = new n0;
                r.writeVarint(nq), r.writeVarint(n);
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                        var u = s.value;
                        r.writeVarint(nX), r.writeBytes(u)
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        i || null == l.return || l.return()
                    } finally {
                        if (o) throw a
                    }
                }
                var c = !0,
                    d = !1,
                    f = void 0;
                try {
                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                        var v = h.value;
                        r.writeVarint(nZ), r.writeBytes(v)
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

            function n3(e) {
                var t = new n0;
                t.writeVarint(nY), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(n$), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new n0;
                return r.writeVarint(nQ), r.writeBytes(n), r.toBytes()
            }
            var n4 = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function n6(e) {
                return n4.test(e)
            }
            var n8 = [],
                n9 = !1,
                n7 = !1;

            function re(e, t, n) {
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
                            o = BigInt(Date.now());
                        !0 === t || n7 || "u" > typeof document && "hidden" === document.visibilityState ? (n = n3(n5(i.map(n2), [], o)).buffer, fetch("".concat(nL()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(nD)) : (r = n3(n5(i.map(n2), [], o)), nk(function() {
                            var e, t, n, i, o, a, s, l, u, c, d, f, h;
                            return nM(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(nD), t.close().catch(nD), n = [], [4, (i = e.readable.getReader()).read()];
                                    case 1:
                                        o = p.sent(), p.label = 2;
                                    case 2:
                                        if (o.done) return [3, 4];
                                        return n.push(o.value), [4, i.read()];
                                    case 3:
                                        return o = p.sent(), [3, 2];
                                    case 4:
                                        a = new Uint8Array(n.reduce(function(e, t) {
                                            return e + t.length
                                        }, 0)), s = 0, l = !0, u = !1, c = void 0;
                                        try {
                                            for (d = n[Symbol.iterator](); !(l = (f = d.next()).done); l = !0) h = f.value, a.set(h, s), s += h.length
                                        } catch (e) {
                                            u = !0, c = e
                                        } finally {
                                            try {
                                                l || null == d.return || d.return()
                                            } finally {
                                                if (u) throw c
                                            }
                                        }
                                        return [2, {
                                            body: a.buffer,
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(nL()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(nD)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function rt() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = n8[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var o = r.value,
                            a = o.items,
                            s = o.onFlushError,
                            l = a.splice(0);
                        0 !== l.length && re(l, s, !0)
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
            var rn = "WwwCommon",
                rr = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = (0, to._)(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return nR("captureException", function() {
                                null == n || n(i, {
                                    error_counter: a
                                })
                            }), tw(tf({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = tl(n, 2),
                                o = i[0],
                                a = i[1];
                            nR("publish", function() {
                                t(o, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = tl(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, tw(tf({}, null != s ? s : {}), {
                                    severity: "error"
                                }), l);
                            nR("publish", function() {
                                t(a, u)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = tl(n, 3),
                                a = o[0],
                                s = o[1],
                                l = o[2],
                                u = i(a, tw(tf({}, null != s ? s : {}), {
                                    severity: "critical"
                                }), l);
                            nR("publish", function() {
                                t(a, u)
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
                        if (!n6(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                                name: e
                            }),
                            function() {};
                        if ("function" != typeof BigInt) return function() {};

                        function o(t) {
                            i("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                                name: e
                            })
                        }
                        var a = [];
                        return n8.push({
                                items: a,
                                onFlushError: o
                            }), n9 || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                                "hidden" === document.visibilityState && rt()
                            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                                n7 = !0, rt()
                            }), n9 = !0),
                            function(s, l, u) {
                                var c = "".concat(e, "_").concat(s);
                                if (! function(e, t) {
                                        if (!n6(e)) return !1;
                                        if (t) {
                                            var n = !0,
                                                r = !1,
                                                i = void 0;
                                            try {
                                                for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                                    var s = o.value;
                                                    if (!n6(s)) return !1
                                                }
                                            } catch (e) {
                                                r = !0, i = e
                                            } finally {
                                                try {
                                                    n || null == a.return || a.return()
                                                } finally {
                                                    if (r) throw i
                                                }
                                            }
                                        }
                                        return !0
                                    }(c, l)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                    name: s,
                                    attributes: l
                                });
                                var d = null != u ? u : 1;
                                if (!Number.isFinite(d)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                    name: s,
                                    attributes: l
                                });
                                var f = l && Object.keys(l).length > 0 ? l : void 0;
                                a.push({
                                    name: c,
                                    attributes: f,
                                    value: d,
                                    timestampMs: BigInt(Date.now())
                                }), a.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), re(a.splice(0, n), o)) : void 0 === t && (t = setTimeout(function() {
                                    for (t = void 0; a.length > 0;) re(a.splice(0, n), o)
                                }, r))
                            }
                    }(rn)
                });
            rr.trackCounter;
            var ri = rr.trackError;
            rr.trackCriticalError;
            var ro = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                ra = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                rs = function(e, t, n) {
                    var r;
                    "u" > typeof window && ri(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = ro()) ? r : "unknown"
                    })
                },
                rl = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, d, f, h, p = (t = nN(e), n = {
                        "!": nS().messages
                    }, r = t ? "!.".concat(t) : "!", o = (i = nS()).cache, a = i.formats, s = i.formatters, l = i.getMessageFallback, u = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || nE || !nI || (nE = !0, c(new tF(tH.ENVIRONMENT_FALLBACK, void 0))), (0, tu.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? nb(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new tF(tH.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: o,
                                formatters: s,
                                getMessageFallback: l,
                                messages: f,
                                namespace: h,
                                onError: c,
                                formats: a,
                                locale: u,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    o = void 0 === i ? ng : i,
                                    a = e.locale,
                                    s = e.messagesOrError,
                                    l = e.namespace,
                                    u = e.onError,
                                    c = e.timeZone,
                                    d = (0, to._)(s, tF);

                                function f(e, t, n, r) {
                                    var i = new tF(t, n);
                                    return u(i), null != r ? r : o({
                                        error: i,
                                        key: e,
                                        namespace: l
                                    })
                                }

                                function h(e, i, h, p) {
                                    var v, m, g;
                                    if (d) {
                                        if (!p) return u(s), o({
                                            error: s,
                                            key: e,
                                            namespace: l
                                        });
                                        v = p
                                    } else try {
                                        v = nb(a, s, e, l)
                                    } catch (t) {
                                        if (!p) return f(e, tH.MISSING_MESSAGE, t.message, p);
                                        v = p
                                    }
                                    try {
                                        var y, b = nm(l, e);
                                        return nv(b, v, i ? (y = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, tu.isValidElement)(i) ? (0, tu.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, y[e] = t
                                        }), y) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: h,
                                            locale: a,
                                            timeZone: c
                                        })
                                    } catch (t) {
                                        return (0, to._)(t, tF) ? (m = t.code, g = t.originalMessage) : (m = tH.FORMATTING_ERROR, g = t.message), f(e, m, g, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = h(e, t, n, r);
                                    return "string" != typeof i ? f(e, tH.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = h, p.markup = function(e, t, n, r) {
                                    return h(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (d) return u(s), o({
                                        error: s,
                                        key: e,
                                        namespace: l
                                    });
                                    try {
                                        return nb(a, s, e, l)
                                    } catch (t) {
                                        return f(e, tH.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return nb(a, s, e, l), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(tw(tf({}, e), {
                                messagesOrError: t
                            }))
                    }, [o, s, l, f, h, c, a, u, d]));
                    return (0, tu.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = nN(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (rs("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(nN(e), t)
                            },
                            has: function(e) {
                                return ra(e) && p.has(nN(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!ra(t)) return rs("TranslationKeyNotFound", e, String(t)), r;
                                var i = nN(t),
                                    o = p.has(i);
                                return o || rs("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!ra(t)) return rs("TranslationKeyNotFound", e, String(t)), null;
                                var i = nN(t);
                                if (!p.has(i)) return rs("TranslationKeyNotFound", e, i), null;
                                var o = n_(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == o && rs("TranslationMalformed", e, i), o
                            }
                        })
                    }, [p, e])
                },
                ru = window.Roblox["core-scripts"].http.http,
                rc = window.Roblox["core-scripts"].guac,
                rd = tp().apiGatewayUrl,
                rf = tp().apiGatewayUrl,
                rh = {
                    url: {
                        getOmniRecommendations: {
                            url: "".concat(rf, "/discovery-api/omni-recommendation"),
                            withCredentials: !0
                        },
                        getHomePage: function() {
                            return {
                                url: "".concat(rf, "/discovery-api/v2/home-page"),
                                withCredentials: !0
                            }
                        },
                        getOmniRecommendationsMetadata: {
                            url: "".concat(rf, "/discovery-api/omni-recommendation-metadata"),
                            withCredentials: !0
                        },
                        getOmniSearch: {
                            url: "".concat(rf, "/search-api/omni-search"),
                            withCredentials: !0
                        },
                        getExploreSorts: {
                            url: "".concat(rf, "/explore-api/v1/get-sorts"),
                            withCredentials: !0
                        },
                        getExploreSortContents: {
                            url: "".concat(rf, "/explore-api/v1/get-sort-content"),
                            withCredentials: !0
                        },
                        getSearchLandingPage: {
                            url: "".concat(rf, "/search-landing-page-api/v1"),
                            withCredentials: !0
                        },
                        getChartsPage: function() {
                            return {
                                url: "".concat(rf, "/charts-api/v1/charts-page"),
                                withCredentials: !0
                            }
                        },
                        getChartsSortDetail: function() {
                            return {
                                url: "".concat(rf, "/charts-api/v1/charts-sort-detail"),
                                withCredentials: !0
                            }
                        },
                        postUserSignal: function() {
                            return {
                                url: "".concat(rf, "/user-signal-http-gateway/v1/user-signal/ingest"),
                                withCredentials: !0
                            }
                        }
                    }
                },
                rp = ((w = {}).Carousel = "Carousel", w.AvatarCarousel = "AvatarCarousel", w.SortlessGrid = "SortlessGrid", w.FriendCarousel = "FriendCarousel", w.InterestGrid = "InterestGrid", w.Pills = "Pills", w.Sdui = "sdui", w.SongCarousel = "SongCarousel", w.SearchPillCarousel = "SearchPillCarousel", w),
                rv = ((x = {}).AppGameTileNoMetadata = "AppGameTileNoMetadata", x.GridTile = "GridTile", x.EventTile = "EventTile", x.InterestTile = "InterestTile", x.ExperienceEventsTile = "ExperienceEventsTile", x),
                rm = ((S = {}).Always = "Always", S.Hover = "Hover", S.Footer = "Footer", S),
                rg = ((E = {}).Game = "Game", E.Text = "Text", E),
                ry = window.Roblox["core-scripts"].intl.intl,
                rb = window.Roblox["core-scripts"].format.number,
                rw = globalThis.window,
                rx = globalThis.document,
                rS = void 0 === rw ? void 0 : rw,
                rE = void 0 === rx ? void 0 : rx,
                rI = window.RobloxPresence,
                rT = n.n(rI),
                rC = n(977),
                rP = n.n(rC);
            n(818);
            var rA = function(e, t) {
                    if (0 === e.length || 0 === t) return [e];
                    for (var n = [], r = 0; r < e.length; r += t) n.push(e.slice(r, r + t));
                    return n
                },
                r_ = function(e, t, n) {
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
                rN = function(e, t, n) {
                    var r = (0, tu.useRef)(new Set),
                        i = (0, tu.useRef)(new Set),
                        o = (0, tu.useRef)(null),
                        a = (0, tu.useCallback)(function() {
                            rA(Array.from(i.current).filter(function(e) {
                                return !r.current.has(e)
                            }), 25).filter(function(e) {
                                return e.length > 0
                            }).forEach(function(e) {
                                n(e), e.forEach(function(e) {
                                    return r.current.add(e)
                                })
                            }), i.current.clear()
                        }, [n]),
                        s = (0, tu.useMemo)(function() {
                            return rP()(function() {
                                return a()
                            }, 200)
                        }, [a]);
                    (0, tu.useEffect)(function() {
                        var t, n, r = Array.from(null != (t = null == e || null == (n = e.current) ? void 0 : n.children) ? t : []).filter(function(e) {
                            return (0, to._)(e, HTMLElement)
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
                                s.cancel(), r_(r, e, t).forEach(function(e) {
                                    return i.current.add(e)
                                }), s()
                            }),
                            function() {
                                s.cancel(), o.current && (o.current(), o.current = null)
                            }
                    }, [e, t, s, i])
                };
            (I = eV || (eV = {})).ItemImpressions = "itemImpressions", I.ItemAction = "itemAction", (T = eW || (eW = {})).Games = "Games", T.Home = "Home", T.SearchLanding = "SearchLanding", T.Spotlight = "Spotlight", T.UserProfile = "UserProfile", T.GameDetail = "GameDetail", T.SongList = "SongList", T.SearchPage = "SearchPage", T.PreAuthLanding = "PreAuthLanding", (C = eK || (eK = {})).HomePageSessionInfo = "homePageSessionInfo", C.DiscoverPageSessionInfo = "discoverPageSessionInfo", C.GameSearchSessionInfo = "gameSearchSessionInfo", C.SpotlightPageSessionInfo = "spotlightPageSessionInfo", C.PreAuthLandingPageSessionInfo = "preAuthLandingPageSessionInfo", (P = eq || (eq = {})).ContentType = "contentType", P.Context = "context", P.CollectionId = "collectionId", P.CollectionPosition = "collectionPosition", P.CollectionComponentType = "collectionComponentType", P.InteractionUuid = "interactionUuid", (A = eX || (eX = {})).User = "User", A.Game = "Game", A.Song = "Song", A.Look = "Look", A.Description = "Description", (_ = eZ || (eZ = {})).Online = "online", _.InGame = "inGame", _.InStudio = "inStudio", _.Offline = "offline", (N = eY || (eY = {})).Friend = "friend", N.NotFriend = "notFriend", (R = e$ || (e$ = {})).ItemIds = "itemIds", R.ItemPositions = "itemPositions", R.RowNumbers = "rowNumbers", R.FeedRowNumbers = "feedRowNumbers", R.PositionsInRow = "positionsInRow", R.PositionsInTopic = "positionsInTopic", R.TotalNumberOfItems = "totalNumberOfItems", (O = eQ || (eQ = {})).Presences = "presences", O.PresenceUniverseIds = "presenceUniverseIds", O.FriendStatuses = "friendStatuses", O.SourceCarousel = "sourceCarousel", (k = eJ || (eJ = {})).ItemId = "itemId", k.ItemPosition = "itemPosition", k.ItemComponentType = "itemComponentType", k.RowNumber = "rowNumber", k.FeedRowNumber = "feedRowNumber", k.PositionInRow = "positionInRow", k.PositionInTopic = "positionInTopic", k.TotalNumberOfItems = "totalNumberOfItems", k.ActionType = "actionType", (M = e0 || (e0 = {})).Presence = "presence", M.PresenceUniverseId = "presenceUniverseId", M.FriendStatus = "friendStatus", M.SourceCarousel = "sourceCarousel";
            var rR = function(e) {
                    return Object.keys(e).reduce(function(t, n) {
                        var r, i = (r = e[n], Array.isArray(r) && 1 ? r.join(",") : (void 0 === r ? "undefined" : (0, tE._)(r)) === "object" && r ? JSON.stringify(r) : "number" == typeof r || "string" == typeof r ? r : "boolean" == typeof r ? +!!r : void 0);
                        return void 0 !== i && (t[n] = i), t
                    }, {})
                },
                rO = window.Roblox["core-scripts"].eventStream,
                rk = "function" == typeof crypto.randomUUID,
                rM = function() {
                    var e = new Uint8Array(16);
                    crypto.getRandomValues(e);
                    var t = Array.from(e, function(e, t) {
                        return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
                    });
                    return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
                },
                rL = function() {
                    return rk ? crypto.randomUUID() : rM()
                },
                rD = "robloxAttributionIds",
                rB = ((L = {}).GameDetailReferral = "gameDetailReferral", L),
                rj = function(e) {
                    var t = window,
                        n = t[rD];
                    n || (n = {}, t[rD] = n);
                    var r = n[e];
                    return r || (r = rL(), n[e] = r), r
                },
                rF = window.Roblox["core-scripts"].meta.user,
                rH = (window.Roblox["core-scripts"].endpoints, window.Roblox["core-scripts"].entityUrl),
                rU = window.Roblox["core-scripts"].util.url,
                rz = window.Roblox["core-scripts"].format.string,
                rG = ((D = {}).SearchPage = "searchPage", D.SortDetailPageDiscover = "sortDetailPageDiscover", D.SortDetailPageHome = "sortDetailPageHome", D.GameDetailPage = "gameDetailPage", D.GamesPage = "gamesPage", D.HomePage = "homePage", D.PeopleListInHomePage = "peopleListInHomePage", D.InterestCatcher = "interestCatcher", D.SearchLandingPage = "searchLandingPage", D.SpotlightPage = "spotlightPage", D.UserProfilePage = "userProfilePage", D.SongListPage = "songListPage", D.PreAuthLandingPage = "preAuthLandingPage", D),
                rV = function() {
                    return document.referrer
                },
                rW = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                        r = arguments.length > 3 ? arguments[3] : void 0,
                        i = r || "".concat(rH.game.getRelativePath(e), "/").concat((0, rz.formatStableSeoName)(t));
                    return (0, rU.getUrlWithQueries)(i, n)
                },
                rK = "{linkStart}",
                rq = "{linkEnd}",
                rX = {
                    numGameCarouselLookAheadWindows: 3,
                    adSortDiscoverId: 27,
                    carouselContainerBufferWidth: 80,
                    gameTileGutterWidth: 14,
                    wideGameTileGutterWidth: 16,
                    scrollerWidth: 30
                },
                rZ = {
                    maxTilesInGameImpressionsEvent: 25,
                    gameImpressionsIntersectionThreshold: .5,
                    filterImpressionsIntersectionThreshold: .5,
                    wideTileHoverGrowWidthPx: 26,
                    numberOfInGameAvatarIcons: 3,
                    numberOfInGameNames: 1,
                    maxFacepileFriendCountValue: 99,
                    numberOfGameTilesPerLoad: 60,
                    keyBoardEventCode: {
                        enter: "Enter",
                        escape: "Escape"
                    },
                    RatingPercentageText: "Label.RatingPercentage",
                    NoMatchingEventContextFoundCounterEvent: "NoMatchingEventContextFound",
                    NoMatchingVideoEventPageContextFoundCounterEvent: "NoMatchingVideoEventPageContextFound",
                    NoMatchingVideoCmcdInstanceTypeFoundCounterEvent: "NoMatchingVideoCmcdInstanceTypeFound",
                    NoMatchingSessionInfoTypeFoundCounterEvent: "NoMatchingSessionInfoTypeFound",
                    FetchExperimentationLayerValuesError: "FetchExperimentationLayerValuesError"
                },
                rY = function(e) {
                    switch (e) {
                        case rG.HomePage:
                            return eW.Home;
                        case rG.GamesPage:
                            return eW.Games;
                        case rG.SpotlightPage:
                            return eW.Spotlight;
                        case rG.SearchLandingPage:
                            return eW.SearchLanding;
                        case rG.GameDetailPage:
                            return eW.GameDetail;
                        case rG.SongListPage:
                            return eW.SongList;
                        case rG.SearchPage:
                            return eW.SearchPage;
                        case rG.UserProfilePage:
                            return eW.UserProfile;
                        case rG.PreAuthLandingPage:
                            return eW.PreAuthLanding;
                        default:
                            return tb(rZ.NoMatchingEventContextFoundCounterEvent), "UNKNOWN"
                    }
                },
                r$ = function(e) {
                    return Object.keys(e).reduce(function(t, n) {
                        return "object" === (0, tE._)(e[n]) && e[n] && (t[n] = JSON.stringify(e[n])), "number" == typeof e[n] && (t[n] = e[n]), "string" == typeof e[n] && (t[n] = encodeURIComponent(e[n])), "boolean" == typeof e[n] && (t[n] = +!!e[n]), t
                    }, {})
                },
                rQ = rO.eventTypes.pageLoad,
                rJ = rO.eventTypes.formInteraction,
                r0 = ((B = {}).ActionType = "actionType", B.AbsPositions = "absPositions", B.AdsPositions = "adsPositions", B.AdFlags = "adFlags", B.Algorithm = "algorithm", B.AppliedFilters = "appliedFilters", B.AttributionId = "attributionId", B.AutoAdvance = "autoAdvance", B.ComponentType = "componentType", B.Context = "ctx", B.ContentType = "contentType", B.Direction = "direction", B.Distance = "distance", B.HttpReferrer = "httpReferrer", B.EmphasisFlag = "emphasisFlag", B.FilterId = "filterId", B.FilterIds = "filterIds", B.FooterTextLiterals = "footerTextLiterals", B.FooterLocalizationKeys = "footerLocalizationKeys", B.GameSetTargetId = "gameSetTargetId", B.GameSetTypeId = "gameSetTypeId", B.HasSponsoredContent = "hasSponsoredContent", B.HeroUnitId = "heroUnitId", B.ImageAssetId = "imageAssetId", B.ImpressionThreshold = "impressionThreshold", B.InteractionType = "interactionType", B.InteractionUuid = "interactionUuid", B.IsAd = "isAd", B.IsButtonExpanded = "isButtonExpanded", B.IsVideo = "isVideo", B.IsYoutubeVideo = "isYoutubeVideo", B.ItemId = "itemId", B.LaunchData = "launchData", B.MediaGalleryEventType = "evt", B.NativeAdData = "nativeAdData", B.AdIds = "adIds", B.NumberOfLoadedTiles = "numberOfLoadedTiles", B.Page = "page", B.PageContext = "pageContext", B.PageSession = "pageSession", B.PlaceId = "placeId", B.PlaceIdOverride = "placeIdOverride", B.PlayContext = "playContext", B.Position = "position", B.PositionsInTopic = "positionsInTopic", B.Pos = "pos", B.PreviousOptionContextTag = "previousOptionContextTag", B.PreviousOptionId = "previousOptionId", B.PreviousIndex = "previousIndex", B.OmniSearchType = "omniSearchType", B.QueryText = "queryText", B.QueryTexts = "queryTexts", B.ResourceId = "resourceId", B.RootPlaceIds = "rootPlaceIds", B.ScreenSizeX = "screenSizeX", B.ScreenSizeY = "screenSizeY", B.ScrollAreaSize = "scrollAreaSize", B.ScrollDepth = "scrollDepth", B.SelectedOptionContextTag = "selectedOptionContextTag", B.SelectedOptionContextTags = "selectedOptionContextTags", B.SelectedOptionId = "selectedOptionId", B.SelectedOptionIds = "selectedOptionIds", B.SelectedIndex = "selectedIndex", B.ShareLinkType = "shareLinkType", B.ShareLinkId = "shareLinkId", B.SortId = "sortId", B.SortPos = "sortPos", B.SortSubId = "sortSubId", B.StartDepth = "startDepth", B.StartPos = "startPos", B.SubPageName = "subPageName", B.SuggestionKwd = "suggestionKwd", B.SuggestionReplacedKwd = "suggestionReplacedKwd", B.SuggestionCorrectedKwd = "suggestionCorrectedKwd", B.SuggestionAlgorithm = "suggestionAlgorithm", B.Topics = "topics", B.TreatmentType = "treatmentType", B.UniverseId = "universeId", B.UniverseIds = "universeIds", B.UnplayableReason = "unplayableReason", B.FriendId = "friendId", B.VideoAssetId = "videoAssetId", B.VideoThumbnailAssetIds = "videoThumbnailAssetIds", B.ThumbnailAssetIds = "thumbnailAssetIds", B.ThumbnailListIds = "thumbnailListIds", B.LinkPath = "linkPath", B.RowOnPage = "rowOnPage", B.RowsOnPage = "rowsOnPage", B.PositionInRow = "positionInRow", B.PositionsInRow = "positionsInRow", B.NavigationUids = "navigationUids", B.TileBadgeContexts = "tileBadgeContexts", B.ButtonName = "buttonName", B.IsInterested = "isInterested", B.IsActive = "isActive", B.InterestedUniverseIds = "interestedUniverseIds", B.MenuItem = "menuItem", B.AvailableMenuItems = "availableMenuItems", B.HiddenReason = "hiddenReason", B.IsDirectAction = "isDirectAction", B),
                r1 = ((j = {}).GameImpressions = "gameImpressions", j.GameDetailReferral = "gameDetailReferral", j.SortDetailReferral = "sortDetailReferral", j.FeedScroll = "feedScroll", j.NavigateToSortLink = "navigateToSortLink", j.InterestCatcherClick = "interestCatcherClick", j.FilterImpressions = "filterImpressions", j.GamesFilterClick = "gamesFilterClick", j.RequestRefundClick = "requestRefundClick", j.GameTileOverflowMenuAction = "gameTileOverflowMenuAction", j.GameTileHiddenAction = "gameTileHiddenAction", j.NotInterestedFeedbackFormAction = "notInterestedFeedbackFormAction", j.MediaGalleryMediaChanged = "mediaGalleryMediaChanged", j.QuerySuggestionClicked = "querySuggestionClicked", j.QueryImpressions = "queryImpressions", j.ExpandableTextImpression = "expandableTextImpression", j.GameDetailUnavailable = "gameDetailUnavailable", j.SafetyResourceBanner = "safetyResourceBanner", j),
                r2 = ((F = {}).HomePageSessionInfo = "homePageSessionInfo", F.GameSearchSessionInfo = "gameSearchSessionInfo", F.OmniSearchSessionInfo = "omniSearchSessionInfo", F.SearchUuid = "searchUuid", F.DiscoverPageSessionInfo = "discoverPageSessionInfo", F.SearchLandingPageSessionInfo = "searchLandingPageSessionInfo", F.SpotlightPageSessionInfo = "spotlightPageSessionInfo", F.PreAuthLandingPageSessionInfo = "preAuthLandingPageSessionInfo", F),
                r5 = ((H = {}).Horizontal = "horizontal", H.Vertical = "vertical", H),
                r3 = ((U = {}).GameTileOverflowMenuItemOpened = "GameTileOverflowMenuItemOpened", U.GameTileOverflowMenuItemClosed = "GameTileOverflowMenuItemClosed", U.GameTileOverflowMenuItemActivated = "GameTileOverflowMenuItemActivated", U),
                r4 = ((z = {}).GameTileHiddenUndone = "GameTileHiddenUndone", z),
                r6 = (td(e1 = {}, "gameImpressions", function(e) {
                    tW(e);
                    var t, n, r, i = tV({}, e);
                    return [{
                        name: "gameImpressions",
                        type: "gameImpressions",
                        context: rJ
                    }, r$(tw(tf((td(r = {}, "interactionUuid", rL()), td(r, "hasSponsoredContent", null != (t = null == (n = i.adFlags) ? void 0 : n.includes(1)) && t), r), i), td({}, "contentType", eX.Game)))]
                }), td(e1, "gameDetailReferral", function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "gameDetailReferral",
                        type: "gameDetailReferral",
                        context: rQ
                    }, r$(tf((td(e = {}, "attributionId", rj(rB.GameDetailReferral)), td(e, "httpReferrer", rV()), td(e, "contentType", eX.Game), td(e, "actionType", "OpenGameDetails"), td(e, "interactionUuid", rL()), e), t))]
                }), td(e1, "sortDetailReferral", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "sortDetailReferral",
                        type: "sortDetailReferral",
                        context: rQ
                    }, r$(tf({}, e))]
                }), td(e1, "navigateToSortLink", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "navigateToSortLink",
                        type: "navigateToSortLink",
                        context: rJ
                    }, r$(tf({}, e))]
                }), td(e1, "interestCatcherClick", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "interestCatcherClick",
                        type: "interestCatcherClick",
                        context: rJ
                    }, r$(tf({}, e))]
                }), td(e1, "filterImpressions", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "filterImpressions",
                        type: "filterImpressions",
                        context: rJ
                    }, r$(tf({}, e))]
                }), td(e1, "gamesFilterClick", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "gamesFilterClick",
                        type: "gamesFilterClick",
                        context: rJ
                    }, r$(tf({}, e))]
                }), td(e1, "requestRefundClick", function(e) {
                    return [{
                        name: "requestRefundClick",
                        type: "requestRefundClick",
                        context: rJ
                    }, r$(td({}, "placeId", e.placeId))]
                }), td(e1, "gameTileOverflowMenuAction", function(e, t) {
                    return [{
                        name: "gameTileOverflowMenuAction",
                        type: "gameTileOverflowMenuAction",
                        context: rY(t)
                    }, rR(tf({}, e))]
                }), td(e1, "gameTileHiddenAction", function(e, t) {
                    return [{
                        name: "gameTileHiddenAction",
                        type: "gameTileHiddenAction",
                        context: rY(t)
                    }, rR(tf({}, e))]
                }), td(e1, "notInterestedFeedbackFormAction", function(e, t) {
                    return [{
                        name: "notInterestedFeedbackFormAction",
                        type: "notInterestedFeedbackFormAction",
                        context: rY(t)
                    }, rR(tf({}, e))]
                }), td(e1, "mediaGalleryMediaChanged", function(e) {
                    return [{
                        name: "mediaGalleryMediaChanged",
                        type: "mediaGalleryMediaChanged",
                        context: rJ
                    }, rR(tf({}, e))]
                }), td(e1, "querySuggestionClicked", function(e) {
                    return [{
                        name: "querySuggestionClicked",
                        type: "querySuggestionClicked",
                        context: rJ
                    }, rR(tf({}, e))]
                }), td(e1, "queryImpressions", function(e) {
                    return [{
                        name: "queryImpressions",
                        type: "queryImpressions",
                        context: rJ
                    }, rR(tf({}, e))]
                }), td(e1, "expandableTextImpression", function(e) {
                    var t, n = e.pageContext;
                    return [{
                        name: "expandableTextImpression",
                        type: "expandableTextImpression",
                        context: rJ
                    }, rR(tw(tf({}, tG(e, ["pageContext"])), (td(t = {}, "pageContext", rY(n)), td(t, "interactionUuid", rL()), t)))]
                }), td(e1, "safetyResourceBanner", function(e, t) {
                    return [{
                        name: "safetyResourceBanner",
                        type: "safetyResourceBanner",
                        context: t
                    }, Object.fromEntries(Object.entries(e).filter(function(e) {
                        return void 0 !== tl(e, 2)[1]
                    }))]
                }), td(e1, "gameDetailUnavailable", function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    return [{
                        name: "gameDetailUnavailable",
                        type: "gameDetailUnavailable",
                        context: rQ
                    }, r$(tf(td({}, "httpReferrer", rV()), e))]
                }), e1),
                r8 = function(e, t) {
                    var n = e.layoutDataBySort && void 0 !== t && e.layoutDataBySort[t] ? e.layoutDataBySort[t] : e.defaultLayoutData;
                    return e.tileBadgesByPosition ? tw(tf({}, null != n ? n : {}), {
                        tileBadgesByPosition: e.tileBadgesByPosition
                    }) : n
                },
                r9 = function(e, t) {
                    return (0, tu.useMemo)(function() {
                        return r8(e, t)
                    }, [e, t])
                },
                r7 = function(e) {
                    return e === rv.GridTile || e === rv.EventTile || e === rv.InterestTile || e === rv.ExperienceEventsTile
                },
                ie = function(e, t) {
                    var n = 0;
                    if (void 0 !== e && void 0 !== t) {
                        if (!Number.isNaN(e) && !Number.isNaN(t)) {
                            if (0 === e && 0 === t) return;
                            n = 0 === e && 0 !== t ? 0 : 0 !== e && 0 === t || (n = Math.floor(e / (e + t) * 100)) > 100 ? 100 : n
                        }
                        return n
                    }
                },
                it = function(e, t) {
                    var n;
                    return t.some(function(t) {
                        var n;
                        return null == (n = e[t]) ? void 0 : n.isSponsored
                    }) ? (td(n = {}, r0.AdsPositions, t.map(function(t) {
                        return +!!e[t].isSponsored
                    })), td(n, r0.AdFlags, t.map(function(t) {
                        return +!!e[t].isSponsored
                    })), td(n, r0.AdIds, t.map(function(t) {
                        var n;
                        return (null == (n = e[t]) ? void 0 : n.nativeAdData) || "0"
                    })), n) : {}
                },
                ir = function(e, t) {
                    var n, r = function(e) {
                            var t, n = null == e || null == (t = e.primaryMediaAsset) ? void 0 : t.wideImageAssetId;
                            return n && "0" !== n ? parseInt(n, 10) : null
                        },
                        i = r({
                            primaryMediaAsset: e.contentMetadataMediaAsset
                        });
                    return i || (e.layoutDataBySort && t && e.layoutDataBySort[t] ? n = r(e.layoutDataBySort[t]) : e.defaultLayoutData && (n = r(e.defaultLayoutData)), n || r(e))
                },
                ii = function(e, t) {
                    var n, r, i, o, a = null == (n = e.contentMetadataMediaAsset) ? void 0 : n.wideImageListId;
                    return a || (e.layoutDataBySort && t && e.layoutDataBySort[t] ? null == (i = e.layoutDataBySort[t].primaryMediaAsset) ? void 0 : i.wideImageListId : e.defaultLayoutData ? null == (o = e.defaultLayoutData.primaryMediaAsset) ? void 0 : o.wideImageListId : null == (r = e.primaryMediaAsset) ? void 0 : r.wideImageListId)
                },
                io = function(e) {
                    var t, n = null == e || null == (t = e.primaryMediaAsset) ? void 0 : t.wideVideoAssetId;
                    return n && "0" !== n ? parseInt(n, 10) : null
                },
                ia = function(e, t) {
                    var n, r = io({
                        primaryMediaAsset: e.contentMetadataMediaAsset
                    });
                    return r || (e.layoutDataBySort && t && e.layoutDataBySort[t] ? n = io(e.layoutDataBySort[t]) : e.defaultLayoutData && (n = io(e.defaultLayoutData)), n || io(e))
                },
                is = function(e, t, n, r) {
                    if (r7(r)) {
                        var i, o = null == t ? void 0 : t.toString();
                        return td(i = {}, r0.ThumbnailAssetIds, n.map(function(t) {
                            var n;
                            return null != (n = ir(e[t], o)) ? n : "0"
                        })), td(i, r0.ThumbnailListIds, n.map(function(t) {
                            var n;
                            return null != (n = ii(e[t], o)) ? n : "0"
                        })), td(i, r0.VideoThumbnailAssetIds, n.map(function(t) {
                            var n;
                            return null != (n = ia(e[t], o)) ? n : 0
                        })), i
                    }
                    return {}
                },
                il = function(e) {
                    var t = e.tileBadgesByPosition,
                        n = [];
                    if (t) {
                        if (t.ImageTopLeft) {
                            var r = t.ImageTopLeft.map(function(e) {
                                return e.analyticsId
                            });
                            r && r.length > 0 && n.push("ImageTopLeft=".concat(r.join("+")))
                        }
                        return n.length > 0 ? n.join("&") : void 0
                    }
                },
                iu = function(e, t) {
                    var n = r8(e, t);
                    return n ? il(n) : void 0
                },
                ic = (rb.formatNumber, function(e) {
                    switch (e) {
                        case rG.HomePage:
                            return r2.HomePageSessionInfo;
                        case rG.SearchPage:
                            return r2.GameSearchSessionInfo;
                        case rG.GamesPage:
                            return r2.DiscoverPageSessionInfo;
                        case rG.SearchLandingPage:
                            return r2.SearchLandingPageSessionInfo;
                        case rG.SpotlightPage:
                            return r2.SpotlightPageSessionInfo;
                        case rG.UserProfilePage:
                            return null;
                        case rG.PreAuthLandingPage:
                            return r2.PreAuthLandingPageSessionInfo;
                        default:
                            return tb(rZ.NoMatchingSessionInfoTypeFoundCounterEvent), null
                    }
                }),
                id = function(e, t) {
                    var n = ie(e, t);
                    return void 0 !== n ? "".concat(n, "%") : void 0
                },
                ih = function(e) {
                    return -1 === e ? "--" : (0, rb.abbreviateNumber)(e)
                },
                ip = function() {
                    var e, t, n, r;
                    if ((null == (t = window) || null == (e = t.screen) ? void 0 : e.width) && (null == (r = window) || null == (n = r.screen) ? void 0 : n.height)) return "".concat(window.screen.width, "x").concat(window.screen.height)
                },
                iv = function() {
                    if ("deviceMemory" in navigator && "number" == typeof navigator.deviceMemory) return 1024 * navigator.deviceMemory
                },
                im = function() {
                    var e;
                    if ("connection" in navigator && (null == (e = navigator.connection) ? void 0 : e.effectiveType)) return navigator.connection.effectiveType
                },
                ig = function() {
                    try {
                        var e;
                        return {
                            cpuCores: null == (e = navigator) ? void 0 : e.hardwareConcurrency,
                            maxResolution: ip(),
                            maxMemory: iv(),
                            networkType: im()
                        }
                    } catch (e) {
                        return {}
                    }
                },
                iy = window.Roblox["core-lib"].index,
                ib = ((G = {}).TextLabel = "TextLabel", G.RatingWithGenre = "RatingWithGenre", G),
                iw = ((V = {}).Text = "Text", V.Icon = "Icon", V.IconWithText = "IconWithText", V),
                ix = ((W = {}).Pill = "Pill", W.RoundedRectangle = "RoundedRectangle", W),
                iS = ((K = {}).INVALID = "Invalid", K.IMAGE_TOP_LEFT = "ImageTopLeft", K.IMAGE_TOP_RIGHT = "ImageTopRight", K.IMAGE_BOTTOM_LEFT = "ImageBottomLeft", K.IMAGE_BOTTOM_RIGHT = "ImageBottomRight", K),
                iE = (td(e2 = {}, ix.Pill, ""), td(e2, ix.RoundedRectangle, "game-card-badge-rounded-rectangle"), e2),
                iI = function(e) {
                    return void 0 === e || "" === e
                },
                iT = function(e) {
                    if (e) {
                        var t = e.badgePosition,
                            n = e.badgeAnalyticsId,
                            r = e.badgeType,
                            i = e.badgeText,
                            o = e.badgeIcon,
                            a = e.badgeComponentType;
                        if (!(iI(t) || iI(n) || iI(r)) && (0, iy.isStringEnum)(iw, r)) return td({}, t, [{
                            analyticsId: n,
                            tileBadgeType: r,
                            text: i,
                            icons: o ? [o] : void 0,
                            tileBadgeComponentType: !iI(a) && (0, iy.isStringEnum)(ix, a) ? a : void 0
                        }])
                    }
                },
                iC = function(e) {
                    switch (e) {
                        case "icons/menu/gem_small":
                            return {
                                class: "icon-gem-dark-stroke", type: "core-ui"
                            };
                        case "icons/menu/lock_closed":
                            return {
                                class: "icon-regular-lock-closed", type: "foundation"
                            };
                        default:
                            return null
                    }
                },
                iP = function(e) {
                    switch (e) {
                        case iS.IMAGE_TOP_LEFT:
                            return "game-card-pill-top-left";
                        case iS.IMAGE_TOP_RIGHT:
                            return "game-card-pill-top-right";
                        case iS.IMAGE_BOTTOM_LEFT:
                            return "game-card-pill-bottom-left";
                        case iS.IMAGE_BOTTOM_RIGHT:
                            return "game-card-pill-bottom-right";
                        default:
                            return ""
                    }
                },
                iA = function(e) {
                    return e ? e.map(function(e) {
                        return iC(e)
                    }).filter(function(e) {
                        return null !== e
                    }) : []
                },
                i_ = function(e) {
                    var t = Object.values(iS).filter(function(e) {
                            return e !== iS.INVALID
                        }),
                        n = {};
                    return t.forEach(function(t) {
                        var r, i, o = (null == (i = null == e || null == (r = e.tileBadgesByPosition) ? void 0 : r[t]) ? void 0 : i.length) ? i.map(function(e) {
                            var t = {
                                id: e.analyticsId,
                                componentType: e.tileBadgeComponentType,
                                animationClass: e.isShimmerEnabled ? "shimmer-animation" : null
                            };
                            if (e.tileBadgeType === iw.Text && e.text) t.text = e.text;
                            else if (e.tileBadgeType === iw.Icon && e.icons) t.icons = iA(e.icons);
                            else {
                                if (e.tileBadgeType !== iw.IconWithText || !e.icons || !e.text) return;
                                t.icons = iA(e.icons), t.text = e.text
                            }
                            return t
                        }).filter(function(e) {
                            return void 0 !== e
                        }) : [];
                        o.length && (n[t] = o)
                    }), Object.keys(n).length > 0 ? n : null
                },
                iN = function(e) {
                    var t;
                    return (null == e || null == (t = e.footer) ? void 0 : t.type) === ib.TextLabel ? e.footer : null
                },
                iR = function(e) {
                    var t, n = null == e ? void 0 : e.footer;
                    return (null == n ? void 0 : n.type) === ib.RatingWithGenre && (null == (t = n.genre) ? void 0 : t.textLiteral) ? n : null
                },
                iO = function(e) {
                    return "games" in e
                },
                ik = function(e, t) {
                    if ("recommendationList" in e) {
                        var n;
                        return n = e.recommendationList, (null != n ? n : []).map(function(e) {
                            var n, r = e.contentType,
                                i = e.contentId,
                                o = e.contentMetadata,
                                a = null == t || null == (n = t[r]) ? void 0 : n[i];
                            if (a) {
                                var s = tf({}, a),
                                    l = null == o ? void 0 : o.EncryptedAdTrackingData;
                                s.isSponsored = null != l && l.length > 0, s.nativeAdData = l, s.payerName = null == o ? void 0 : o.PayerName, (null == o ? void 0 : o.PlaceIdOverride) && !isNaN(Number(o.PlaceIdOverride)) && (s.placeIdOverride = Number(o.PlaceIdOverride)), (null == o ? void 0 : o.LaunchDataOverride) && (s.launchDataOverride = o.LaunchDataOverride);
                                var u = null == o ? void 0 : o.PrimaryWideImageAssetId,
                                    c = null == o ? void 0 : o.PrimaryWideImageListId,
                                    d = null == o ? void 0 : o.PrimaryWideVideoAssetId;
                                (u || c || d) && (s.contentMetadataMediaAsset = tf({}, u ? {
                                    wideImageAssetId: u
                                } : {}, c ? {
                                    wideImageListId: c
                                } : {}, d ? {
                                    wideVideoAssetId: d
                                } : {}));
                                var f = iT(o);
                                return f && (s.tileBadgesByPosition = f), s
                            }
                            return a
                        }).filter(function(e) {
                            return void 0 !== e
                        })
                    }
                    return iO(e) ? e.games : []
                },
                iM = function(e) {
                    return "queries" in e && e.treatmentType === rp.SearchPillCarousel ? {
                        topic: e.sortDisplayName,
                        topicId: e.gameSetTypeId,
                        treatmentType: e.treatmentType,
                        queries: e.queries,
                        sortId: e.sortId,
                        gameSetTargetId: e.gameSetTargetId,
                        contentType: e.contentType,
                        nextPageToken: e.nextPageToken || "",
                        topicLayoutData: e.topicLayoutData
                    } : "games" in e ? {
                        topic: e.sortDisplayName,
                        topicId: e.gameSetTypeId,
                        treatmentType: e.treatmentType,
                        games: e.games.map(function(e) {
                            var t, n = iT(e.contentMetadata);
                            return tf(tw(tf({}, e), {
                                placeId: null != (t = e.placeId) ? t : e.rootPlaceId
                            }), n ? {
                                tileBadgesByPosition: n
                            } : {})
                        }),
                        sortId: e.sortId,
                        gameSetTargetId: e.gameSetTargetId,
                        contentType: e.contentType,
                        nextPageToken: e.nextPageToken || "",
                        subtitle: e.subtitle,
                        topicLayoutData: e.topicLayoutData,
                        appliedFilters: e.appliedFilters
                    } : "songs" in e ? {
                        topic: e.sortDisplayName,
                        topicId: e.gameSetTypeId,
                        treatmentType: e.treatmentType,
                        songs: e.songs,
                        sortId: e.sortId,
                        gameSetTargetId: e.gameSetTargetId,
                        contentType: e.contentType,
                        nextPageToken: e.nextPageToken || "",
                        subtitle: e.subtitle,
                        topicLayoutData: e.topicLayoutData
                    } : {
                        topic: e.sortDisplayName,
                        topicId: e.gameSetTypeId,
                        treatmentType: e.treatmentType,
                        filters: e.filters,
                        sortId: e.sortId,
                        gameSetTargetId: e.gameSetTargetId,
                        contentType: e.contentType,
                        nextPageToken: e.nextPageToken || "",
                        subtitle: e.subtitle,
                        topicLayoutData: e.topicLayoutData
                    }
                },
                iL = function(e) {
                    var t;
                    return {
                        header: (null == (t = e.header) ? void 0 : t.sorts) ? {
                            sorts: e.header.sorts.map(function(e) {
                                return iM(e)
                            }),
                            layoutData: e.header.layoutData
                        } : void 0,
                        sorts: e.sorts.map(function(e) {
                            return iM(e)
                        }),
                        nextSortsPageToken: e.nextSortsPageToken
                    }
                },
                iD = function(e) {
                    if (e && iO(e)) return e.gameSetTargetId
                },
                iB = function(e) {
                    var t = iD(e);
                    return void 0 !== t ? td({}, r0.GameSetTargetId, t) : {}
                },
                ij = (0, tu.createContext)(void 0),
                iF = (0, tu.createContext)({
                    contentMetadata: null,
                    appendContentMetadata: function() {}
                }),
                iH = function() {
                    var e = (0, tu.useContext)(iF);
                    return {
                        contentMetadata: e.contentMetadata,
                        appendContentMetadata: e.appendContentMetadata
                    }
                },
                iU = window.Roblox["core-scripts"].util.elementVisibility,
                iz = void 0,
                iG = function(e) {
                    var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 300;
                    return [function() {
                        for (var r = arguments.length, i = Array(r), o = 0; o < r; o++) i[o] = arguments[o];
                        clearTimeout(t), t = setTimeout(function() {
                            e.apply(iz, i)
                        }, n)
                    }, function() {
                        clearTimeout(t)
                    }]
                },
                iV = function(e, t, n) {
                    var r = tl((0, tu.useState)(new Set), 2),
                        o = r[0],
                        a = r[1],
                        s = tl((0, tu.useState)(new Set), 2),
                        l = s[0],
                        u = s[1],
                        c = (0, tu.useRef)(null),
                        d = (0, tu.useRef)(n);
                    (0, tu.useEffect)(function() {
                        d.current = n
                    }, [n]);
                    var f = (0, tu.useCallback)(function() {
                            var e, t;
                            (e = Array.from(l).filter(function(e) {
                                return !o.has(e)
                            }), t = rZ.maxTilesInGameImpressionsEvent, 0 === e.length || 0 === t ? [e] : Array(Math.ceil(e.length / t)).fill(0).map(function(n, r) {
                                return e.slice(r * t, (r + 1) * t)
                            })).filter(function(e) {
                                return e.length > 0
                            }).forEach(function(e) {
                                var t, n = d.current(e);
                                if (void 0 !== n && (null == (t = n.absPositions) ? void 0 : t.length) > 0) {
                                    var r = r6.gameImpressions(n);
                                    rO.sendEvent.apply(void 0, i(r)), a(function(t) {
                                        return e.forEach(function(e) {
                                            return t.add(e)
                                        }), t
                                    })
                                }
                            })
                        }, [o, l]),
                        h = tl(iG(function() {
                            return f()
                        }), 2),
                        p = h[0],
                        v = h[1];
                    (0, tu.useEffect)(function() {
                        var t, n, r = Array.from(null != (t = null == e || null == (n = e.current) ? void 0 : n.children) ? t : []),
                            i = function(e, t) {
                                var n = [];
                                return e.forEach(function(e) {
                                    if (null == e ? void 0 : e.isIntersecting) {
                                        var i = r.findIndex(function(t) {
                                            return t === e.target
                                        });
                                        i >= 0 && (n.push(i), t.unobserve(e.target))
                                    }
                                }), n.sort(function(e, t) {
                                    return e - t
                                })
                            };
                        return c.current = (0, iU.observeChildrenVisibility)({
                                elements: r,
                                threshold: rZ.gameImpressionsIntersectionThreshold
                            }, function(e, t) {
                                v();
                                var n = i(e, t);
                                u(function(e) {
                                    return n.forEach(function(t) {
                                        return e.add(t)
                                    }), e
                                }), p()
                            }),
                            function() {
                                (null == c ? void 0 : c.current) && c.current()
                            }
                    }, [e, t, l, p, v])
                },
                iW = n(611),
                iK = n.n(iW),
                iq = window.ReactRouterDOM,
                iX = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, tE._)(t)))
                            if (Array.isArray(t)) {
                                var o = t.length;
                                for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                };

            function iZ(e) {
                var t = e.className;
                return tc().createElement("svg", {
                    xmlns: "http://www.w3.org/2000/svg",
                    width: "13",
                    height: "6",
                    viewBox: "0 0 13 6",
                    fill: "none",
                    className: iX("block", t),
                    style: {
                        marginTop: -1
                    }
                }, tc().createElement("path", {
                    d: "M0.249999 0.666628L4.83579 5.25241C5.61683 6.03346 6.88316 6.03346 7.66421 5.25241L12.25 0.666626L0.249999 0.666628Z",
                    fill: "currentColor"
                }))
            }

            function iY(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function i$(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function iQ() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = i$(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : i$(t[e], null)
                        }
                    }
                }
            }

            function iJ() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return tu.useCallback(iQ.apply(void 0, i(t)), t)
            }

            function i0(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return tu.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return tu.useMemo(function() {
                                return td({}, "__scope".concat(e), tw(tf({}, n), td({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = tu.createContext(r),
                        a = n.length;
                    n = i(n).concat([r]);
                    var s = function(t) {
                        var n, r = t.scope,
                            i = t.children,
                            s = tG(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || o,
                            u = tu.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, e9.jsx)(l.Provider, {
                            value: u,
                            children: i
                        })
                    };
                    return s.displayName = t + "Provider", [s, function(n, i) {
                        var s, l = (null == i || null == (s = i[e]) ? void 0 : s[a]) || o,
                            u = tu.useContext(l);
                        if (u) return u;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, i1.apply(void 0, [r].concat(i(t)))]
            }

            function i1() {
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
                            return tf({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return tu.useMemo(function() {
                            return td({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var i2 = window.RadixUI["react-dismissable-layer"],
                i5 = (null == (e5 = globalThis) ? void 0 : e5.document) ? tu.useLayoutEffect : function() {},
                i3 = tu["useId".toString()] || function() {},
                i4 = 0,
                i6 = ["top", "right", "bottom", "left"],
                i8 = Math.min,
                i9 = Math.max,
                i7 = Math.round,
                oe = Math.floor,
                ot = function(e) {
                    return {
                        x: e,
                        y: e
                    }
                },
                on = {
                    left: "right",
                    right: "left",
                    bottom: "top",
                    top: "bottom"
                },
                or = {
                    start: "end",
                    end: "start"
                };

            function oi(e, t) {
                return "function" == typeof e ? e(t) : e
            }

            function oo(e) {
                return e.split("-")[0]
            }

            function oa(e) {
                return e.split("-")[1]
            }

            function os(e) {
                return "x" === e ? "y" : "x"
            }

            function ol(e) {
                return "y" === e ? "height" : "width"
            }
            var ou = new Set(["top", "bottom"]);

            function oc(e) {
                return ou.has(oo(e)) ? "y" : "x"
            }

            function od(e) {
                return e.replace(/start|end/g, function(e) {
                    return or[e]
                })
            }
            var of = ["left", "right"], oh = ["right", "left"], op = ["top", "bottom"], ov = ["bottom", "top"];

            function om(e) {
                return e.replace(/left|right|bottom|top/g, function(e) {
                    return on[e]
                })
            }

            function og(e) {
                return "number" != typeof e ? tf({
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

            function oy(e) {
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

            function ob(e, t, n) {
                var r, i = e.reference,
                    o = e.floating,
                    a = oc(t),
                    s = os(oc(t)),
                    l = ol(s),
                    u = oo(t),
                    c = "y" === a,
                    d = i.x + i.width / 2 - o.width / 2,
                    f = i.y + i.height / 2 - o.height / 2,
                    h = i[l] / 2 - o[l] / 2;
                switch (u) {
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
                switch (oa(t)) {
                    case "start":
                        r[s] -= h * (n && c ? -1 : 1);
                        break;
                    case "end":
                        r[s] += h * (n && c ? -1 : 1)
                }
                return r
            }

            function ow(e, t) {
                return nk(function() {
                    var n, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _, N, R, O;
                    return nM(this, function(k) {
                        switch (k.label) {
                            case 0:
                                return void 0 === t && (t = {}), r = e.x, i = e.y, o = e.platform, a = e.rects, s = e.elements, l = e.strategy, d = void 0 === (c = (u = oi(t, e)).boundary) ? "clippingAncestors" : c, h = void 0 === (f = u.rootBoundary) ? "viewport" : f, v = void 0 === (p = u.elementContext) ? "floating" : p, g = void 0 !== (m = u.altBoundary) && m, b = og(void 0 === (y = u.padding) ? 0 : y), w = "floating" === v ? "reference" : "floating", x = s[g ? w : v], E = o.getClippingRect, I = {}, [4, null == o.isElement ? void 0 : o.isElement(x)];
                            case 1:
                                if (!(null == (n = k.sent()) || n)) return [3, 2];
                                return T = x, [3, 5];
                            case 2:
                                if (C = x.contextElement) return [3, 4];
                                return [4, null == o.getDocumentElement ? void 0 : o.getDocumentElement(s.floating)];
                            case 3:
                                C = k.sent(), k.label = 4;
                            case 4:
                                T = C, k.label = 5;
                            case 5:
                                return [4, E.apply(o, [(I.element = T, I.boundary = d, I.rootBoundary = h, I.strategy = l, I)])];
                            case 6:
                                return S = oy.apply(void 0, [k.sent()]), P = "floating" === v ? {
                                    x: r,
                                    y: i,
                                    width: a.floating.width,
                                    height: a.floating.height
                                } : a.reference, [4, null == o.getOffsetParent ? void 0 : o.getOffsetParent(s.floating)];
                            case 7:
                                return A = k.sent(), [4, null == o.isElement ? void 0 : o.isElement(A)];
                            case 8:
                                if (!k.sent()) return [3, 10];
                                return [4, null == o.getScale ? void 0 : o.getScale(A)];
                            case 9:
                                return N = k.sent() || {
                                    x: 1,
                                    y: 1
                                }, [3, 11];
                            case 10:
                                N = {
                                    x: 1,
                                    y: 1
                                }, k.label = 11;
                            case 11:
                                if (_ = N, !o.convertOffsetParentRelativeRectToViewportRelativeRect) return [3, 13];
                                return [4, o.convertOffsetParentRelativeRectToViewportRelativeRect({
                                    elements: s,
                                    rect: P,
                                    offsetParent: A,
                                    strategy: l
                                })];
                            case 12:
                                return O = k.sent(), [3, 14];
                            case 13:
                                O = P, k.label = 14;
                            case 14:
                                return R = oy.apply(void 0, [O]), [2, {
                                    top: (S.top - R.top + b.top) / _.y,
                                    bottom: (R.bottom - S.bottom + b.bottom) / _.y,
                                    left: (S.left - R.left + b.left) / _.x,
                                    right: (R.right - S.right + b.right) / _.x
                                }]
                        }
                    })
                })()
            }

            function ox(e, t) {
                return {
                    top: e.top - t.height,
                    right: e.right - t.width,
                    bottom: e.bottom - t.height,
                    left: e.left - t.width
                }
            }

            function oS(e) {
                return i6.some(function(t) {
                    return e[t] >= 0
                })
            }
            var oE = new Set(["left", "top"]);

            function oI() {
                return "u" > typeof window
            }

            function oT(e) {
                return oA(e) ? (e.nodeName || "").toLowerCase() : "#document"
            }

            function oC(e) {
                var t;
                return (null == e || null == (t = e.ownerDocument) ? void 0 : t.defaultView) || window
            }

            function oP(e) {
                var t;
                return null == (t = (oA(e) ? e.ownerDocument : e.document) || window.document) ? void 0 : t.documentElement
            }

            function oA(e) {
                return !!oI() && ((0, to._)(e, Node) || (0, to._)(e, oC(e).Node))
            }

            function o_(e) {
                return !!oI() && ((0, to._)(e, Element) || (0, to._)(e, oC(e).Element))
            }

            function oN(e) {
                return !!oI() && ((0, to._)(e, HTMLElement) || (0, to._)(e, oC(e).HTMLElement))
            }

            function oR(e) {
                return !(!oI() || "u" < typeof ShadowRoot) && ((0, to._)(e, ShadowRoot) || (0, to._)(e, oC(e).ShadowRoot))
            }
            var oO = new Set(["inline", "contents"]);

            function ok(e) {
                var t = oV(e),
                    n = t.overflow,
                    r = t.overflowX,
                    i = t.overflowY,
                    o = t.display;
                return /auto|scroll|overlay|hidden|clip/.test(n + i + r) && !oO.has(o)
            }
            var oM = new Set(["table", "td", "th"]),
                oL = [":popover-open", ":modal"];

            function oD(e) {
                return oL.some(function(t) {
                    try {
                        return e.matches(t)
                    } catch (e) {
                        return !1
                    }
                })
            }
            var oB = ["transform", "translate", "scale", "rotate", "perspective"],
                oj = ["transform", "translate", "scale", "rotate", "perspective", "filter"],
                oF = ["paint", "layout", "strict", "content"];

            function oH(e) {
                var t = oU(),
                    n = o_(e) ? oV(e) : e;
                return oB.some(function(e) {
                    return !!n[e] && "none" !== n[e]
                }) || !!n.containerType && "normal" !== n.containerType || !t && !!n.backdropFilter && "none" !== n.backdropFilter || !t && !!n.filter && "none" !== n.filter || oj.some(function(e) {
                    return (n.willChange || "").includes(e)
                }) || oF.some(function(e) {
                    return (n.contain || "").includes(e)
                })
            }

            function oU() {
                return !("u" < typeof CSS) && !!CSS.supports && CSS.supports("-webkit-backdrop-filter", "none")
            }
            var oz = new Set(["html", "body", "#document"]);

            function oG(e) {
                return oz.has(oT(e))
            }

            function oV(e) {
                return oC(e).getComputedStyle(e)
            }

            function oW(e) {
                return o_(e) ? {
                    scrollLeft: e.scrollLeft,
                    scrollTop: e.scrollTop
                } : {
                    scrollLeft: e.scrollX,
                    scrollTop: e.scrollY
                }
            }

            function oK(e) {
                if ("html" === oT(e)) return e;
                var t = e.assignedSlot || e.parentNode || oR(e) && e.host || oP(e);
                return oR(t) ? t.host : t
            }

            function oq(e, t, n) {
                void 0 === t && (t = []), void 0 === n && (n = !0);
                var r, i = function e(t) {
                        var n = oK(t);
                        return oG(n) ? t.ownerDocument ? t.ownerDocument.body : t.body : oN(n) && ok(n) ? n : e(n)
                    }(e),
                    o = i === (null == (r = e.ownerDocument) ? void 0 : r.body),
                    a = oC(i);
                if (o) {
                    var s = oX(a);
                    return t.concat(a, a.visualViewport || [], ok(i) ? i : [], s && n ? oq(s) : [])
                }
                return t.concat(i, oq(i, [], n))
            }

            function oX(e) {
                return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null
            }

            function oZ(e) {
                var t = oV(e),
                    n = parseFloat(t.width) || 0,
                    r = parseFloat(t.height) || 0,
                    i = oN(e),
                    o = i ? e.offsetWidth : n,
                    a = i ? e.offsetHeight : r,
                    s = i7(n) !== o || i7(r) !== a;
                return s && (n = o, r = a), {
                    width: n,
                    height: r,
                    $: s
                }
            }

            function oY(e) {
                return o_(e) ? e : e.contextElement
            }

            function o$(e) {
                var t = oY(e);
                if (!oN(t)) return ot(1);
                var n = t.getBoundingClientRect(),
                    r = oZ(t),
                    i = r.width,
                    o = r.height,
                    a = r.$,
                    s = (a ? i7(n.width) : n.width) / i,
                    l = (a ? i7(n.height) : n.height) / o;
                return s && Number.isFinite(s) || (s = 1), l && Number.isFinite(l) || (l = 1), {
                    x: s,
                    y: l
                }
            }
            var oQ = ot(0);

            function oJ(e) {
                var t = oC(e);
                return oU() && t.visualViewport ? {
                    x: t.visualViewport.offsetLeft,
                    y: t.visualViewport.offsetTop
                } : oQ
            }

            function o0(e, t, n, r) {
                void 0 === t && (t = !1), void 0 === n && (n = !1);
                var i, o = e.getBoundingClientRect(),
                    a = oY(e),
                    s = ot(1);
                t && (r ? o_(r) && (s = o$(r)) : s = o$(e));
                var l = (void 0 === (i = n) && (i = !1), r && (!i || r === oC(a)) && i) ? oJ(a) : ot(0),
                    u = (o.left + l.x) / s.x,
                    c = (o.top + l.y) / s.y,
                    d = o.width / s.x,
                    f = o.height / s.y;
                if (a)
                    for (var h = oC(a), p = r && o_(r) ? oC(r) : r, v = h, m = oX(v); m && r && p !== v;) {
                        var g = o$(m),
                            y = m.getBoundingClientRect(),
                            b = oV(m),
                            w = y.left + (m.clientLeft + parseFloat(b.paddingLeft)) * g.x,
                            x = y.top + (m.clientTop + parseFloat(b.paddingTop)) * g.y;
                        u *= g.x, c *= g.y, d *= g.x, f *= g.y, u += w, c += x, m = oX(v = oC(m))
                    }
                return oy({
                    width: d,
                    height: f,
                    x: u,
                    y: c
                })
            }

            function o1(e, t) {
                var n = oW(e).scrollLeft;
                return t ? t.left + n : o0(oP(e)).left + n
            }

            function o2(e, t) {
                var n = e.getBoundingClientRect();
                return {
                    x: n.left + t.scrollLeft - o1(e, n),
                    y: n.top + t.scrollTop
                }
            }
            var o5 = new Set(["absolute", "fixed"]);

            function o3(e, t, n) {
                if ("viewport" === t) r = function(e, t) {
                    var n = oC(e),
                        r = oP(e),
                        i = n.visualViewport,
                        o = r.clientWidth,
                        a = r.clientHeight,
                        s = 0,
                        l = 0;
                    if (i) {
                        o = i.width, a = i.height;
                        var u = oU();
                        (!u || u && "fixed" === t) && (s = i.offsetLeft, l = i.offsetTop)
                    }
                    var c = o1(r);
                    if (c <= 0) {
                        var d = r.ownerDocument,
                            f = d.body,
                            h = getComputedStyle(f),
                            p = "CSS1Compat" === d.compatMode && parseFloat(h.marginLeft) + parseFloat(h.marginRight) || 0,
                            v = Math.abs(r.clientWidth - f.clientWidth - p);
                        v <= 25 && (o -= v)
                    } else c <= 25 && (o += c);
                    return {
                        width: o,
                        height: a,
                        x: s,
                        y: l
                    }
                }(e, n);
                else if ("document" === t) i = oP(e), o = oP(i), a = oW(i), s = i.ownerDocument.body, l = i9(o.scrollWidth, o.clientWidth, s.scrollWidth, s.clientWidth), u = i9(o.scrollHeight, o.clientHeight, s.scrollHeight, s.clientHeight), c = -a.scrollLeft + o1(i), d = -a.scrollTop, "rtl" === oV(s).direction && (c += i9(o.clientWidth, s.clientWidth) - l), r = {
                    width: l,
                    height: u,
                    x: c,
                    y: d
                };
                else if (o_(t)) h = (f = o0(t, !0, "fixed" === n)).top + t.clientTop, p = f.left + t.clientLeft, v = oN(t) ? o$(t) : ot(1), r = {
                    width: t.clientWidth * v.x,
                    height: t.clientHeight * v.y,
                    x: p * v.x,
                    y: h * v.y
                };
                else {
                    var r, i, o, a, s, l, u, c, d, f, h, p, v, m = oJ(e);
                    r = {
                        x: t.x - m.x,
                        y: t.y - m.y,
                        width: t.width,
                        height: t.height
                    }
                }
                return oy(r)
            }

            function o4(e, t, n) {
                var r = oN(t),
                    i = oP(t),
                    o = "fixed" === n,
                    a = o0(e, !0, o, t),
                    s = {
                        scrollLeft: 0,
                        scrollTop: 0
                    },
                    l = ot(0);
                if (r || !r && !o)
                    if (("body" !== oT(t) || ok(i)) && (s = oW(t)), r) {
                        var u = o0(t, !0, o, t);
                        l.x = u.x + t.clientLeft, l.y = u.y + t.clientTop
                    } else i && (l.x = o1(i));
                o && !r && i && (l.x = o1(i));
                var c = !i || r || o ? ot(0) : o2(i, s);
                return {
                    x: a.left + s.scrollLeft - l.x - c.x,
                    y: a.top + s.scrollTop - l.y - c.y,
                    width: a.width,
                    height: a.height
                }
            }

            function o6(e) {
                return "static" === oV(e).position
            }

            function o8(e, t) {
                if (!oN(e) || "fixed" === oV(e).position) return null;
                if (t) return t(e);
                var n = e.offsetParent;
                return oP(e) === n && (n = n.ownerDocument.body), n
            }

            function o9(e, t) {
                var n, r = oC(e);
                if (oD(e)) return r;
                if (!oN(e)) {
                    for (var i = oK(e); i && !oG(i);) {
                        if (o_(i) && !o6(i)) return i;
                        i = oK(i)
                    }
                    return r
                }
                for (var o = o8(e, t); o && (n = o, oM.has(oT(n))) && o6(o);) o = o8(o, t);
                return o && oG(o) && o6(o) && !oH(o) ? r : o || function(e) {
                    for (var t = oK(e); oN(t) && !oG(t);) {
                        if (oH(t)) return t;
                        if (oD(t)) break;
                        t = oK(t)
                    }
                    return null
                }(e) || r
            }
            var o7 = {
                convertOffsetParentRelativeRectToViewportRelativeRect: function(e) {
                    var t = e.elements,
                        n = e.rect,
                        r = e.offsetParent,
                        i = "fixed" === e.strategy,
                        o = oP(r),
                        a = !!t && oD(t.floating);
                    if (r === o || a && i) return n;
                    var s = {
                            scrollLeft: 0,
                            scrollTop: 0
                        },
                        l = ot(1),
                        u = ot(0),
                        c = oN(r);
                    if ((c || !c && !i) && (("body" !== oT(r) || ok(o)) && (s = oW(r)), oN(r))) {
                        var d = o0(r);
                        l = o$(r), u.x = d.x + r.clientLeft, u.y = d.y + r.clientTop
                    }
                    var f = !o || c || i ? ot(0) : o2(o, s);
                    return {
                        width: n.width * l.x,
                        height: n.height * l.y,
                        x: n.x * l.x - s.scrollLeft * l.x + u.x + f.x,
                        y: n.y * l.y - s.scrollTop * l.y + u.y + f.y
                    }
                },
                getDocumentElement: oP,
                getClippingRect: function(e) {
                    var t = e.element,
                        n = e.boundary,
                        r = e.rootBoundary,
                        o = e.strategy,
                        a = i("clippingAncestors" === n ? oD(t) ? [] : function(e, t) {
                            var n = t.get(e);
                            if (n) return n;
                            for (var r = oq(e, [], !1).filter(function(e) {
                                    return o_(e) && "body" !== oT(e)
                                }), i = null, o = "fixed" === oV(e).position, a = o ? oK(e) : e; o_(a) && !oG(a);) {
                                var s = oV(a),
                                    l = oH(a);
                                l || "fixed" !== s.position || (i = null), (o ? !l && !i : !l && "static" === s.position && !!i && o5.has(i.position) || ok(a) && !l && function e(t, n) {
                                    var r = oK(t);
                                    return !(r === n || !o_(r) || oG(r)) && ("fixed" === oV(r).position || e(r, n))
                                }(e, a)) ? r = r.filter(function(e) {
                                    return e !== a
                                }) : i = s, a = oK(a)
                            }
                            return t.set(e, r), r
                        }(t, this._c) : [].concat(n)).concat([r]),
                        s = a[0],
                        l = a.reduce(function(e, n) {
                            var r = o3(t, n, o);
                            return e.top = i9(r.top, e.top), e.right = i8(r.right, e.right), e.bottom = i8(r.bottom, e.bottom), e.left = i9(r.left, e.left), e
                        }, o3(t, s, o));
                    return {
                        width: l.right - l.left,
                        height: l.bottom - l.top,
                        x: l.left,
                        y: l.top
                    }
                },
                getOffsetParent: o9,
                getElementRects: function(e) {
                    return nk(function() {
                        var t, n, r, i;
                        return nM(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    return t = this.getOffsetParent || o9, [4, (0, this.getDimensions)(e.floating)];
                                case 1:
                                    return n = o.sent(), r = {}, i = [e.reference], [4, t(e.floating)];
                                case 2:
                                    return [2, (r.reference = o4.apply(void 0, i.concat([o.sent(), e.strategy])), r.floating = {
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
                    var t = oZ(e);
                    return {
                        width: t.width,
                        height: t.height
                    }
                },
                getScale: o$,
                isElement: o_,
                isRTL: function(e) {
                    return "rtl" === oV(e).direction
                }
            };

            function ae(e, t) {
                return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height
            }

            function at(e, t, n, r) {
                void 0 === r && (r = {});
                var o, a = r.ancestorScroll,
                    s = void 0 === a || a,
                    l = r.ancestorResize,
                    u = void 0 === l || l,
                    c = r.elementResize,
                    d = void 0 === c ? "function" == typeof ResizeObserver : c,
                    f = r.layoutShift,
                    h = void 0 === f ? "function" == typeof IntersectionObserver : f,
                    p = r.animationFrame,
                    v = void 0 !== p && p,
                    m = oY(e),
                    g = s || u ? i(m ? oq(m) : []).concat(i(oq(t))) : [];
                g.forEach(function(e) {
                    s && e.addEventListener("scroll", n, {
                        passive: !0
                    }), u && e.addEventListener("resize", n)
                });
                var y = m && h ? function(e, t) {
                        var n, r = null,
                            i = oP(e);

                        function o() {
                            var e;
                            clearTimeout(n), null == (e = r) || e.disconnect(), r = null
                        }
                        return ! function a(s, l) {
                            void 0 === s && (s = !1), void 0 === l && (l = 1), o();
                            var u = e.getBoundingClientRect(),
                                c = u.left,
                                d = u.top,
                                f = u.width,
                                h = u.height;
                            if (s || t(), f && h) {
                                var p = {
                                        rootMargin: -oe(d) + "px " + -oe(i.clientWidth - (c + f)) + "px " + -oe(i.clientHeight - (d + h)) + "px " + -oe(c) + "px",
                                        threshold: i9(0, i8(1, l)) || 1
                                    },
                                    v = !0;
                                try {
                                    r = new IntersectionObserver(m, tw(tf({}, p), {
                                        root: i.ownerDocument
                                    }))
                                } catch (e) {
                                    r = new IntersectionObserver(m, p)
                                }
                                r.observe(e)
                            }

                            function m(t) {
                                var r = t[0].intersectionRatio;
                                if (r !== l) {
                                    if (!v) return a();
                                    r ? a(!1, r) : n = setTimeout(function() {
                                        a(!1, 1e-7)
                                    }, 1e3)
                                }
                                1 !== r || ae(u, e.getBoundingClientRect()) || a(), v = !1
                            }
                        }(!0), o
                    }(m, n) : null,
                    b = -1,
                    w = null;
                d && (w = new ResizeObserver(function(e) {
                    var r = tl(e, 1)[0];
                    r && r.target === m && w && (w.unobserve(t), cancelAnimationFrame(b), b = requestAnimationFrame(function() {
                        var e;
                        null == (e = w) || e.observe(t)
                    })), n()
                }), m && !v && w.observe(m), w.observe(t));
                var x = v ? o0(e) : null;
                return v && function t() {
                        var r = o0(e);
                        x && !ae(x, r) && n(), x = r, o = requestAnimationFrame(t)
                    }(), n(),
                    function() {
                        var e;
                        g.forEach(function(e) {
                            s && e.removeEventListener("scroll", n), u && e.removeEventListener("resize", n)
                        }), null == y || y(), null == (e = w) || e.disconnect(), w = null, v && cancelAnimationFrame(o)
                    }
            }
            var an = function(e) {
                    return {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            return nk(function() {
                                var n, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _, N, R, O, k, M, L, D, B, j;
                                return nM(this, function(F) {
                                    switch (F.label) {
                                        case 0:
                                            if (n = t.x, r = t.y, i = t.placement, o = t.rects, a = t.platform, s = t.elements, l = t.middlewareData, c = (u = oi(e, t) || {}).element, f = void 0 === (d = u.padding) ? 0 : d, null == c) return [2, {}];
                                            return h = og(f), p = {
                                                x: n,
                                                y: r
                                            }, m = ol(v = os(oc(i))), [4, a.getDimensions(c)];
                                        case 1:
                                            return g = F.sent(), b = (y = "y" === v) ? "top" : "left", w = y ? "bottom" : "right", x = y ? "clientHeight" : "clientWidth", S = o.reference[m] + o.reference[v] - p[v] - o.floating[m], E = p[v] - o.reference[v], [4, null == a.getOffsetParent ? void 0 : a.getOffsetParent(c)];
                                        case 2:
                                            if (C = !(T = (I = F.sent()) ? I[x] : 0)) return [3, 4];
                                            return [4, null == a.isElement ? void 0 : a.isElement(I)];
                                        case 3:
                                            C = !F.sent(), F.label = 4;
                                        case 4:
                                            return C && (T = s.floating[x] || o.floating[m]), P = S / 2 - E / 2, A = T / 2 - g[m] / 2 - 1, _ = i8(h[b], A), N = i8(h[w], A), R = _, O = T - g[m] - N, M = i9(R, i8(k = T / 2 - g[m] / 2 + P, O)), D = (L = !l.arrow && null != oa(i) && k !== M && o.reference[m] / 2 - (k < R ? _ : N) - g[m] / 2 < 0) ? k < R ? k - R : k - O : 0, [2, (td(j = {}, v, p[v] + D), td(j, "data", tf((td(B = {}, v, M), td(B, "centerOffset", k - M - D), B), L && {
                                                alignmentOffset: D
                                            })), td(j, "reset", L), j)]
                                    }
                                })
                            })()
                        }
                    }
                },
                ar = function(e, t, n) {
                    var r, i = new Map,
                        o = tf({
                            platform: o7
                        }, n),
                        a = tw(tf({}, o.platform), {
                            _c: i
                        });
                    return r = tw(tf({}, o), {
                        platform: a
                    }), nk(function() {
                        var n, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A;
                        return nM(this, function(_) {
                            switch (_.label) {
                                case 0:
                                    return i = void 0 === (n = r.placement) ? "bottom" : n, a = void 0 === (o = r.strategy) ? "absolute" : o, l = void 0 === (s = r.middleware) ? [] : s, u = r.platform, c = l.filter(Boolean), [4, null == u.isRTL ? void 0 : u.isRTL(t)];
                                case 1:
                                    return d = _.sent(), [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 2:
                                    p = (h = ob(f = _.sent(), i, d)).x, v = h.y, m = i, g = {}, y = 0, b = 0, _.label = 3;
                                case 3:
                                    if (!(b < c.length)) return [3, 11];
                                    return x = (w = c[b]).name, [4, (0, w.fn)({
                                        x: p,
                                        y: v,
                                        initialPlacement: i,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: g,
                                        rects: f,
                                        platform: u,
                                        elements: {
                                            reference: e,
                                            floating: t
                                        }
                                    })];
                                case 4:
                                    if (E = (S = _.sent()).x, I = S.y, T = S.data, C = S.reset, p = null != E ? E : p, v = null != I ? I : v, g = tw(tf({}, g), td({}, x, tf({}, g[x], T))), !(C && y <= 50)) return [3, 10];
                                    if (y++, (void 0 === C ? "undefined" : (0, tE._)(C)) !== "object") return [3, 9];
                                    if (C.placement && (m = C.placement), !C.rects) return [3, 8];
                                    if (!0 !== C.rects) return [3, 6];
                                    return [4, u.getElementRects({
                                        reference: e,
                                        floating: t,
                                        strategy: a
                                    })];
                                case 5:
                                    return P = _.sent(), [3, 7];
                                case 6:
                                    P = C.rects, _.label = 7;
                                case 7:
                                    f = P, _.label = 8;
                                case 8:
                                    p = (A = ob(f, m, d)).x, v = A.y, _.label = 9;
                                case 9:
                                    b = -1, _.label = 10;
                                case 10:
                                    return b++, [3, 3];
                                case 11:
                                    return [2, {
                                        x: p,
                                        y: v,
                                        placement: m,
                                        strategy: a,
                                        middlewareData: g
                                    }]
                            }
                        })
                    })()
                },
                ai = window.ReactDOM,
                ao = n.n(ai),
                aa = "u" > typeof document ? tu.useLayoutEffect : function() {};

            function as(e, t) {
                if (e === t) return !0;
                if ((void 0 === e ? "undefined" : (0, tE._)(e)) !== (void 0 === t ? "undefined" : (0, tE._)(t))) return !1;
                if ("function" == typeof e && e.toString() === t.toString()) return !0;
                if (e && t && (void 0 === e ? "undefined" : (0, tE._)(e)) === "object") {
                    if (Array.isArray(e)) {
                        if ((n = e.length) !== t.length) return !1;
                        for (r = n; 0 != r--;)
                            if (!as(e[r], t[r])) return !1;
                        return !0
                    }
                    if ((n = (i = Object.keys(e)).length) !== Object.keys(t).length) return !1;
                    for (r = n; 0 != r--;)
                        if (!({}).hasOwnProperty.call(t, i[r])) return !1;
                    for (r = n; 0 != r--;) {
                        var n, r, i, o = i[r];
                        if (("_owner" !== o || !e.$$typeof) && !as(e[o], t[o])) return !1
                    }
                    return !0
                }
                return e != e && t != t
            }

            function al(e) {
                return "u" < typeof window ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1
            }

            function au(e, t) {
                var n = al(e);
                return Math.round(t * n) / n
            }

            function ac(e) {
                var t = tu.useRef(e);
                return aa(function() {
                    t.current = e
                }), t
            }

            function ad(e) {
                void 0 === e && (e = {});
                var t = e.placement,
                    n = void 0 === t ? "bottom" : t,
                    r = e.strategy,
                    i = void 0 === r ? "absolute" : r,
                    o = e.middleware,
                    a = void 0 === o ? [] : o,
                    s = e.platform,
                    l = e.elements,
                    u = void 0 === l ? {} : l,
                    c = u.reference,
                    d = u.floating,
                    f = e.transform,
                    h = void 0 === f || f,
                    p = e.whileElementsMounted,
                    v = e.open,
                    m = tl(tu.useState({
                        x: 0,
                        y: 0,
                        strategy: i,
                        placement: n,
                        middlewareData: {},
                        isPositioned: !1
                    }), 2),
                    g = m[0],
                    y = m[1],
                    b = tl(tu.useState(a), 2),
                    w = b[0],
                    x = b[1];
                as(w, a) || x(a);
                var S = tl(tu.useState(null), 2),
                    E = S[0],
                    I = S[1],
                    T = tl(tu.useState(null), 2),
                    C = T[0],
                    P = T[1],
                    A = tu.useCallback(function(e) {
                        e !== O.current && (O.current = e, I(e))
                    }, []),
                    _ = tu.useCallback(function(e) {
                        e !== k.current && (k.current = e, P(e))
                    }, []),
                    N = c || E,
                    R = d || C,
                    O = tu.useRef(null),
                    k = tu.useRef(null),
                    M = tu.useRef(g),
                    L = null != p,
                    D = ac(p),
                    B = ac(s),
                    j = ac(v),
                    F = tu.useCallback(function() {
                        if (O.current && k.current) {
                            var e = {
                                placement: n,
                                strategy: i,
                                middleware: w
                            };
                            B.current && (e.platform = B.current), ar(O.current, k.current, e).then(function(e) {
                                var t = tw(tf({}, e), {
                                    isPositioned: !1 !== j.current
                                });
                                H.current && !as(M.current, t) && (M.current = t, ai.flushSync(function() {
                                    y(t)
                                }))
                            })
                        }
                    }, [w, n, i, B, j]);
                aa(function() {
                    !1 === v && M.current.isPositioned && (M.current.isPositioned = !1, y(function(e) {
                        return tw(tf({}, e), {
                            isPositioned: !1
                        })
                    }))
                }, [v]);
                var H = tu.useRef(!1);
                aa(function() {
                    return H.current = !0,
                        function() {
                            H.current = !1
                        }
                }, []), aa(function() {
                    if (N && (O.current = N), R && (k.current = R), N && R) {
                        if (D.current) return D.current(N, R, F);
                        F()
                    }
                }, [N, R, F, D, L]);
                var U = tu.useMemo(function() {
                        return {
                            reference: O,
                            floating: k,
                            setReference: A,
                            setFloating: _
                        }
                    }, [A, _]),
                    z = tu.useMemo(function() {
                        return {
                            reference: N,
                            floating: R
                        }
                    }, [N, R]),
                    G = tu.useMemo(function() {
                        var e = {
                            position: i,
                            left: 0,
                            top: 0
                        };
                        if (!z.floating) return e;
                        var t = au(z.floating, g.x),
                            n = au(z.floating, g.y);
                        return h ? tf(tw(tf({}, e), {
                            transform: "translate(" + t + "px, " + n + "px)"
                        }), al(z.floating) >= 1.5 && {
                            willChange: "transform"
                        }) : {
                            position: i,
                            left: t,
                            top: n
                        }
                    }, [i, h, z.floating, g.x, g.y]);
                return tu.useMemo(function() {
                    return tw(tf({}, g), {
                        update: F,
                        refs: U,
                        elements: z,
                        floatingStyles: G
                    })
                }, [g, F, U, z, G])
            }
            var af = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = 0), {
                        name: "offset",
                        options: n,
                        fn: function(e) {
                            return nk(function() {
                                var t, r, i, o, a, s, l;
                                return nM(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            var c;
                                            return i = e.x, o = e.y, a = e.placement, s = e.middlewareData, [4, (c = n, nk(function() {
                                                var t, n, r, i, o, a, s, l, u, d, f, h, p, v;
                                                return nM(this, function(m) {
                                                    switch (m.label) {
                                                        case 0:
                                                            return t = e.placement, n = e.platform, r = e.elements, [4, null == n.isRTL ? void 0 : n.isRTL(r.floating)];
                                                        case 1:
                                                            return i = m.sent(), o = oo(t), a = oa(t), s = "y" === oc(t), l = oE.has(o) ? -1 : 1, u = i && s ? -1 : 1, h = (f = "number" == typeof(d = oi(c, e)) ? {
                                                                mainAxis: d,
                                                                crossAxis: 0,
                                                                alignmentAxis: null
                                                            } : {
                                                                mainAxis: d.mainAxis || 0,
                                                                crossAxis: d.crossAxis || 0,
                                                                alignmentAxis: d.alignmentAxis
                                                            }).mainAxis, p = f.crossAxis, v = f.alignmentAxis, a && "number" == typeof v && (p = "end" === a ? -1 * v : v), [2, s ? {
                                                                x: p * u,
                                                                y: h * l
                                                            } : {
                                                                x: h * l,
                                                                y: p * u
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 1:
                                            if (l = u.sent(), a === (null == (t = s.offset) ? void 0 : t.placement) && null != (r = s.arrow) && r.alignmentOffset) return [2, {}];
                                            return [2, {
                                                x: i + l.x,
                                                y: o + l.y,
                                                data: tw(tf({}, l), {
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
                ah = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = {}), {
                        name: "shift",
                        options: n,
                        fn: function(e) {
                            return nk(function() {
                                var t, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _;
                                return nM(this, function(N) {
                                    switch (N.label) {
                                        case 0:
                                            return t = e.x, r = e.y, i = e.placement, s = void 0 === (a = (o = oi(n, e)).mainAxis) || a, u = void 0 !== (l = o.crossAxis) && l, d = void 0 === (c = o.limiter) ? {
                                                fn: function(e) {
                                                    return {
                                                        x: e.x,
                                                        y: e.y
                                                    }
                                                }
                                            } : c, f = tG(o, ["mainAxis", "crossAxis", "limiter"]), h = {
                                                x: t,
                                                y: r
                                            }, [4, ow(e, f)];
                                        case 1:
                                            return p = N.sent(), g = h[m = os(v = oc(oo(i)))], y = h[v], s && (b = "y" === m ? "top" : "left", w = "y" === m ? "bottom" : "right", x = g + p[b], S = g - p[w], g = i9(x, i8(g, S))), u && (E = "y" === v ? "top" : "left", I = "y" === v ? "bottom" : "right", T = y + p[E], C = y - p[I], y = i9(T, i8(y, C))), A = d.fn(tw(tf({}, e), (td(P = {}, m, g), td(P, v, y), P))), [2, tw(tf({}, A), {
                                                data: {
                                                    x: A.x - t,
                                                    y: A.y - r,
                                                    enabled: (td(_ = {}, m, s), td(_, v, u), _)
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
                ap = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = {}), {
                        options: n,
                        fn: function(e) {
                            var t, r = e.x,
                                i = e.y,
                                o = e.placement,
                                a = e.rects,
                                s = e.middlewareData,
                                l = oi(n, e),
                                u = l.offset,
                                c = l.mainAxis,
                                d = l.crossAxis,
                                f = {
                                    x: r,
                                    y: i
                                },
                                h = oc(o),
                                p = os(h),
                                v = f[p],
                                m = f[h],
                                g = oi(void 0 === u ? 0 : u, e),
                                y = "number" == typeof g ? {
                                    mainAxis: g,
                                    crossAxis: 0
                                } : tf({
                                    mainAxis: 0,
                                    crossAxis: 0
                                }, g);
                            if (void 0 === c || c) {
                                var b = "y" === p ? "height" : "width",
                                    w = a.reference[p] - a.floating[b] + y.mainAxis,
                                    x = a.reference[p] + a.reference[b] - y.mainAxis;
                                v < w ? v = w : v > x && (v = x)
                            }
                            if (void 0 === d || d) {
                                var S, E, I = "y" === p ? "width" : "height",
                                    T = oE.has(oo(o)),
                                    C = a.reference[h] - a.floating[I] + (T && (null == (S = s.offset) ? void 0 : S[h]) || 0) + (T ? 0 : y.crossAxis),
                                    P = a.reference[h] + a.reference[I] + (T ? 0 : (null == (E = s.offset) ? void 0 : E[h]) || 0) - (T ? y.crossAxis : 0);
                                m < C ? m = C : m > P && (m = P)
                            }
                            return td(t = {}, p, v), td(t, h, m), t
                        }
                    })), {
                        options: [e, t]
                    })
                },
                av = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = {}), {
                        name: "flip",
                        options: n,
                        fn: function(e) {
                            return nk(function() {
                                var t, r, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _, N, R, O, k, M, L, D, B, j, F, H, U, z;
                                return nM(this, function(G) {
                                    var V, W, K, q, X, Z, Y, $, Q, J, ee, et, en, er, ei;
                                    switch (G.label) {
                                        case 0:
                                            if (o = e.placement, a = e.middlewareData, s = e.rects, l = e.initialPlacement, u = e.platform, c = e.elements, h = void 0 === (f = (d = oi(n, e)).mainAxis) || f, v = void 0 === (p = d.crossAxis) || p, m = d.fallbackPlacements, y = void 0 === (g = d.fallbackStrategy) ? "bestFit" : g, w = void 0 === (b = d.fallbackAxisSideDirection) ? "none" : b, S = void 0 === (x = d.flipAlignment) || x, E = tG(d, ["mainAxis", "crossAxis", "fallbackPlacements", "fallbackStrategy", "fallbackAxisSideDirection", "flipAlignment"]), null != (t = a.arrow) && t.alignmentOffset) return [2, {}];
                                            return I = oo(o), T = oc(l), C = oo(l) === l, [4, null == u.isRTL ? void 0 : u.isRTL(c.floating)];
                                        case 1:
                                            return P = G.sent(), A = m || (C || !S ? [om(l)] : (W = om(V = l), [od(V), W, od(W)])), _ = "none" !== w, !m && _ && (N = A).push.apply(N, i((K = l, q = S, X = w, Z = P, Y = oa(K), $ = function(e, t, n) {
                                                switch (e) {
                                                    case "top":
                                                    case "bottom":
                                                        if (n) return t ? oh : of;
                                                        return t ? of : oh;
                                                    case "left":
                                                    case "right":
                                                        return t ? op : ov;
                                                    default:
                                                        return []
                                                }
                                            }(oo(K), "start" === X, Z), Y && ($ = $.map(function(e) {
                                                return e + "-" + Y
                                            }), q && ($ = $.concat($.map(od)))), $))), R = [l].concat(i(A)), [4, ow(e, E)];
                                        case 2:
                                            if (O = G.sent(), k = [], M = (null == (r = a.flip) ? void 0 : r.overflows) || [], h && k.push(O[I]), v && (Q = o, J = s, void 0 === (ee = P) && (ee = !1), et = oa(Q), er = ol(en = os(oc(Q))), ei = "x" === en ? et === (ee ? "end" : "start") ? "right" : "left" : "start" === et ? "bottom" : "top", J.reference[er] > J.floating[er] && (ei = om(ei)), L = [ei, om(ei)], k.push(O[L[0]], O[L[1]])), M = i(M).concat([{
                                                    placement: o,
                                                    overflows: k
                                                }]), !k.every(function(e) {
                                                    return e <= 0
                                                })) {
                                                if ((F = R[j = ((null == (D = a.flip) ? void 0 : D.index) || 0) + 1]) && ("alignment" !== v || T === oc(F) || M.every(function(e) {
                                                        return oc(e.placement) !== T || e.overflows[0] > 0
                                                    }))) return [2, {
                                                    data: {
                                                        index: j,
                                                        overflows: M
                                                    },
                                                    reset: {
                                                        placement: F
                                                    }
                                                }];
                                                if (!(H = null == (B = M.filter(function(e) {
                                                        return e.overflows[0] <= 0
                                                    }).sort(function(e, t) {
                                                        return e.overflows[1] - t.overflows[1]
                                                    })[0]) ? void 0 : B.placement)) switch (y) {
                                                    case "bestFit":
                                                        (z = null == (U = M.filter(function(e) {
                                                            if (_) {
                                                                var t = oc(e.placement);
                                                                return t === T || "y" === t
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
                                                        })[0]) ? void 0 : U[0]) && (H = z);
                                                        break;
                                                    case "initialPlacement":
                                                        H = l
                                                }
                                                if (o !== H) return [2, {
                                                    reset: {
                                                        placement: H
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
                am = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = {}), {
                        name: "size",
                        options: n,
                        fn: function(e) {
                            return nk(function() {
                                var t, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E, I, T, C, P, A, _, N, R;
                                return nM(this, function(O) {
                                    switch (O.label) {
                                        case 0:
                                            return i = e.placement, o = e.rects, a = e.platform, s = e.elements, c = void 0 === (u = (l = oi(n, e)).apply) ? function() {} : u, [4, ow(e, tG(l, ["apply"]))];
                                        case 1:
                                            if (d = O.sent(), f = oo(i), h = oa(i), p = "y" === oc(i), m = (v = o.floating).width, g = v.height, "top" !== f && "bottom" !== f) return [3, 3];
                                            return y = f, [4, null == a.isRTL ? void 0 : a.isRTL(s.floating)];
                                        case 2:
                                            return b = h === (O.sent() ? "start" : "end") ? "left" : "right", [3, 4];
                                        case 3:
                                            b = f, y = "end" === h ? "top" : "bottom", O.label = 4;
                                        case 4:
                                            return w = g - d.top - d.bottom, x = m - d.left - d.right, S = i8(g - d[y], w), E = i8(m - d[b], x), I = !e.middlewareData.shift, T = S, C = E, null != (t = e.middlewareData.shift) && t.enabled.x && (C = x), null != (r = e.middlewareData.shift) && r.enabled.y && (T = w), I && !h && (P = i9(d.left, 0), A = i9(d.right, 0), _ = i9(d.top, 0), N = i9(d.bottom, 0), p ? C = m - 2 * (0 !== P || 0 !== A ? P + A : i9(d.left, d.right)) : T = g - 2 * (0 !== _ || 0 !== N ? _ + N : i9(d.top, d.bottom))), [4, c(tw(tf({}, e), {
                                                availableWidth: C,
                                                availableHeight: T
                                            }))];
                                        case 5:
                                            return O.sent(), [4, a.getDimensions(s.floating)];
                                        case 6:
                                            if (R = O.sent(), m !== R.width || g !== R.height) return [2, {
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
                ag = function(e, t) {
                    var n;
                    return tw(tf({}, (void 0 === (n = e) && (n = {}), {
                        name: "hide",
                        options: n,
                        fn: function(e) {
                            return nk(function() {
                                var t, r, i, o, a, s, l;
                                return nM(this, function(u) {
                                    switch (u.label) {
                                        case 0:
                                            switch (t = e.rects, o = void 0 === (i = (r = oi(n, e)).strategy) ? "referenceHidden" : i, a = tG(r, ["strategy"]), o) {
                                                case "referenceHidden":
                                                    return [3, 1];
                                                case "escaped":
                                                    return [3, 3]
                                            }
                                            return [3, 5];
                                        case 1:
                                            return [4, ow(e, tw(tf({}, a), {
                                                elementContext: "reference"
                                            }))];
                                        case 2:
                                            return [2, {
                                                data: {
                                                    referenceHiddenOffsets: s = ox(u.sent(), t.reference),
                                                    referenceHidden: oS(s)
                                                }
                                            }];
                                        case 3:
                                            return [4, ow(e, tw(tf({}, a), {
                                                altBoundary: !0
                                            }))];
                                        case 4:
                                            return [2, {
                                                data: {
                                                    escapedOffsets: l = ox(u.sent(), t.floating),
                                                    escaped: oS(l)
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
                ay = function(e, t) {
                    return tw(tf({}, {
                        name: "arrow",
                        options: e,
                        fn: function(t) {
                            var n = "function" == typeof e ? e(t) : e,
                                r = n.element,
                                i = n.padding;
                            return r && ({}).hasOwnProperty.call(r, "current") ? null != r.current ? an({
                                element: r.current,
                                padding: i
                            }).fn(t) : {} : r ? an({
                                element: r,
                                padding: i
                            }).fn(t) : {}
                        }
                    }), {
                        options: [e, t]
                    })
                },
                ab = tu.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tG(e, ["children"]),
                        i = tu.Children.toArray(n),
                        o = i.find(aS);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : tu.Children.count(a) > 1 ? tu.Children.only(null) : tu.isValidElement(a) ? a.props.children : null
                            });
                        return (0, e9.jsx)(aw, tw(tf({}, r), {
                            ref: t,
                            children: tu.isValidElement(a) ? tu.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, e9.jsx)(aw, tw(tf({}, r), {
                        ref: t,
                        children: n
                    }))
                });
            ab.displayName = "Slot";
            var aw = tu.forwardRef(function(e, t) {
                var n = e.children,
                    r = tG(e, ["children"]);
                if (tu.isValidElement(n)) {
                    var o, a, s, l, u, c = (u = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (u = (l = null == (s = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : s.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref;
                    return tu.cloneElement(n, tw(tf({}, function(e, t) {
                        var n = tf({}, t);
                        for (var r in t) ! function(r) {
                            var o = e[r],
                                a = t[r];
                            /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                a.apply(void 0, i(t)), o.apply(void 0, i(t))
                            } : o && (n[r] = o) : "style" === r ? n[r] = tf({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                        }(r);
                        return tf({}, e, n)
                    }(r, n.props)), {
                        ref: t ? iQ(t, c) : c
                    }))
                }
                return tu.Children.count(n) > 1 ? tu.Children.only(null) : null
            });
            aw.displayName = "SlotClone";
            var ax = function(e) {
                var t = e.children;
                return (0, e9.jsx)(e9.Fragment, {
                    children: t
                })
            };

            function aS(e) {
                return tu.isValidElement(e) && e.type === ax
            }
            var aE = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = tu.forwardRef(function(e, n) {
                        var r = e.asChild,
                            i = tG(e, ["asChild"]),
                            o = r ? ab : t;
                        return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, e9.jsx)(o, tw(tf({}, i), {
                            ref: n
                        }))
                    });
                    return n.displayName = "Primitive.".concat(t), tw(tf({}, e), td({}, t, n))
                }, {}),
                aI = tu.forwardRef(function(e, t) {
                    var n = e.children,
                        r = e.width,
                        i = e.height,
                        o = tG(e, ["children", "width", "height"]);
                    return (0, e9.jsx)(aE.svg, tw(tf({}, o), {
                        ref: t,
                        width: void 0 === r ? 10 : r,
                        height: void 0 === i ? 5 : i,
                        viewBox: "0 0 30 10",
                        preserveAspectRatio: "none",
                        children: e.asChild ? n : (0, e9.jsx)("polygon", {
                            points: "0,0 30,0 15,10"
                        })
                    }))
                });

            function aT(e) {
                var t = tu.useRef(e);
                return tu.useEffect(function() {
                    t.current = e
                }), tu.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(i(r)))
                    }
                }, [])
            }
            aI.displayName = "Arrow";
            var aC = "Popper",
                aP = tl(i0(aC), 2),
                aA = aP[0],
                a_ = aP[1],
                aN = tl(aA(aC), 2),
                aR = aN[0],
                aO = aN[1],
                ak = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = tl(tu.useState(null), 2),
                        i = r[0],
                        o = r[1];
                    return (0, e9.jsx)(aR, {
                        scope: t,
                        anchor: i,
                        onAnchorChange: o,
                        children: n
                    })
                };
            ak.displayName = aC;
            var aM = "PopperAnchor",
                aL = tu.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        i = tG(e, ["__scopePopper", "virtualRef"]),
                        o = aO(aM, n),
                        a = tu.useRef(null),
                        s = iJ(t, a);
                    return tu.useEffect(function() {
                        o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, e9.jsx)(aE.div, tw(tf({}, i), {
                        ref: s
                    }))
                });
            aL.displayName = aM;
            var aD = "PopperContent",
                aB = tl(aA(aD), 2),
                aj = aB[0],
                aF = aB[1],
                aH = tu.forwardRef(function(e, t) {
                    var n, r, o, a, s, l, u, c, d, f, h, p = e.__scopePopper,
                        v = e.side,
                        m = e.sideOffset,
                        g = e.align,
                        y = void 0 === g ? "center" : g,
                        b = e.alignOffset,
                        w = e.arrowPadding,
                        x = e.avoidCollisions,
                        S = void 0 === x || x,
                        E = e.collisionBoundary,
                        I = void 0 === E ? [] : E,
                        T = e.collisionPadding,
                        C = void 0 === T ? 0 : T,
                        P = e.sticky,
                        A = e.hideWhenDetached,
                        _ = e.updatePositionStrategy,
                        N = void 0 === _ ? "optimized" : _,
                        R = e.onPlaced,
                        O = tG(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        k = aO(aD, p),
                        M = tl(tu.useState(null), 2),
                        L = M[0],
                        D = M[1],
                        B = iJ(t, function(e) {
                            return D(e)
                        }),
                        j = tl(tu.useState(null), 2),
                        F = j[0],
                        H = j[1],
                        U = (r = (n = tl(tu.useState(void 0), 2))[0], o = n[1], i5(function() {
                            if (F) {
                                o({
                                    width: F.offsetWidth,
                                    height: F.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                a = Array.isArray(i) ? i[0] : i;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = F.offsetWidth, n = F.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(F, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(F)
                                    }
                            }
                            o(void 0)
                        }, [F]), r),
                        z = null != (a = null == U ? void 0 : U.width) ? a : 0,
                        G = null != (s = null == U ? void 0 : U.height) ? s : 0,
                        V = "number" == typeof C ? C : tf({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, C),
                        W = Array.isArray(I) ? I : [I],
                        K = W.length > 0,
                        q = {
                            padding: V,
                            boundary: W.filter(aV),
                            altBoundary: K
                        },
                        X = ad({
                            strategy: "fixed",
                            placement: (void 0 === v ? "bottom" : v) + ("center" !== y ? "-" + y : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return at.apply(void 0, i(t).concat([{
                                    animationFrame: "always" === N
                                }]))
                            },
                            elements: {
                                reference: k.anchor
                            },
                            middleware: [af({
                                mainAxis: (void 0 === m ? 0 : m) + G,
                                alignmentAxis: void 0 === b ? 0 : b
                            }), S && ah(tf({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === P ? "partial" : P) ? ap() : void 0
                            }, q)), S && av(tf({}, q)), am(tw(tf({}, q), {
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
                            })), F && ay({
                                element: F,
                                padding: void 0 === w ? 0 : w
                            }), aW({
                                arrowWidth: z,
                                arrowHeight: G
                            }), void 0 !== A && A && ag(tf({
                                strategy: "referenceHidden"
                            }, q))]
                        }),
                        Z = X.refs,
                        Y = X.floatingStyles,
                        $ = X.placement,
                        Q = X.isPositioned,
                        J = X.middlewareData,
                        ee = tl(aK($), 2),
                        et = ee[0],
                        en = ee[1],
                        er = aT(R);
                    i5(function() {
                        Q && (null == er || er())
                    }, [Q, er]);
                    var ei = null == (l = J.arrow) ? void 0 : l.x,
                        eo = null == (u = J.arrow) ? void 0 : u.y,
                        ea = (null == (c = J.arrow) ? void 0 : c.centerOffset) !== 0,
                        es = tl(tu.useState(), 2),
                        el = es[0],
                        eu = es[1];
                    return i5(function() {
                        L && eu(window.getComputedStyle(L).zIndex)
                    }, [L]), (0, e9.jsx)("div", {
                        ref: Z.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: tf(tw(tf({}, Y), td({
                            transform: Q ? Y.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: el
                        }, "--radix-popper-transform-origin", [null == (d = J.transformOrigin) ? void 0 : d.x, null == (f = J.transformOrigin) ? void 0 : f.y].join(" "))), (null == (h = J.hide) ? void 0 : h.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, e9.jsx)(aj, {
                            scope: p,
                            placedSide: et,
                            onArrowChange: H,
                            arrowX: ei,
                            arrowY: eo,
                            shouldHideArrow: ea,
                            children: (0, e9.jsx)(aE.div, tw(tf({
                                "data-side": et,
                                "data-align": en
                            }, O), {
                                ref: B,
                                style: tw(tf({}, O.style), {
                                    animation: Q ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            aH.displayName = aD;
            var aU = "PopperArrow",
                az = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                aG = tu.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        i = tG(e, ["__scopePopper"]),
                        o = aF(aU, r),
                        a = az[o.placedSide];
                    return (0, e9.jsx)("span", {
                        ref: o.onArrowChange,
                        style: (td(n = {
                            position: "absolute",
                            left: o.arrowX,
                            top: o.arrowY
                        }, a, 0), td(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [o.placedSide]), td(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [o.placedSide]), td(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, e9.jsx)(aI, tw(tf({}, i), {
                            ref: t,
                            style: tw(tf({}, i.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function aV(e) {
                return null !== e
            }
            aG.displayName = aU;
            var aW = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, i, o, a, s = t.placement,
                            l = t.rects,
                            u = t.middlewareData,
                            c = (null == (i = u.arrow) ? void 0 : i.centerOffset) !== 0,
                            d = c ? 0 : e.arrowWidth,
                            f = c ? 0 : e.arrowHeight,
                            h = tl(aK(s), 2),
                            p = h[0],
                            v = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [h[1]],
                            m = (null != (n = null == (o = u.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (a = u.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
                            y = "",
                            b = "";
                        return "bottom" === p ? (y = c ? v : "".concat(m, "px"), b = "".concat(-f, "px")) : "top" === p ? (y = c ? v : "".concat(m, "px"), b = "".concat(l.floating.height + f, "px")) : "right" === p ? (y = "".concat(-f, "px"), b = c ? v : "".concat(g, "px")) : "left" === p && (y = "".concat(l.floating.width + f, "px"), b = c ? v : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function aK(e) {
                var t = tl(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var aq = tu.forwardRef(function(e, t) {
                var n, r, i = e.container,
                    o = tG(e, ["container"]),
                    a = tl(tu.useState(!1), 2),
                    s = a[0],
                    l = a[1];
                i5(function() {
                    return l(!0)
                }, []);
                var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                return u ? ao().createPortal((0, e9.jsx)(aE.div, tw(tf({}, o), {
                    ref: t
                })), u) : null
            });
            aq.displayName = "Portal";
            var aX = function(e) {
                var t, n, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y = e.present,
                    b = e.children,
                    w = (t = y, o = (i = tl(tu.useState(), 2))[0], a = i[1], s = tu.useRef({}), l = tu.useRef(t), u = tu.useRef("none"), d = (c = tl((n = t ? "mounted" : "unmounted", r = {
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
                    }, tu.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], tu.useEffect(function() {
                        var e = aZ(s.current);
                        u.current = "mounted" === d ? e : "none"
                    }, [d]), i5(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = aZ(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), i5(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = aZ(s.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = aZ(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: tu.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    x = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : tu.Children.only(b),
                    S = iJ(w.ref, (g = (m = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in m && m.isReactWarning) ? h.ref : (g = (m = null == (v = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : v.get) && "isReactWarning" in m && m.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || w.isPresent ? tu.cloneElement(x, {
                    ref: S
                }) : null
            };

            function aZ(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            aX.displayName = "Presence";
            var aY = tu.forwardRef(function(e, t) {
                return (0, e9.jsx)(aE.span, tw(tf({}, e), {
                    ref: t,
                    style: tf({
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
            aY.displayName = "VisuallyHidden";
            var a$ = tl(i0("Tooltip", [a_]), 2),
                aQ = a$[0];
            a$[1];
            var aJ = a_(),
                a0 = "TooltipProvider",
                a1 = "tooltip.open",
                a2 = tl(aQ(a0), 2),
                a5 = a2[0],
                a3 = a2[1],
                a4 = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.delayDuration,
                        r = e.skipDelayDuration,
                        i = void 0 === r ? 300 : r,
                        o = e.disableHoverableContent,
                        a = e.children,
                        s = tl(tu.useState(!0), 2),
                        l = s[0],
                        u = s[1],
                        c = tu.useRef(!1),
                        d = tu.useRef(0);
                    return tu.useEffect(function() {
                        var e = d.current;
                        return function() {
                            return window.clearTimeout(e)
                        }
                    }, []), (0, e9.jsx)(a5, {
                        scope: t,
                        isOpenDelayed: l,
                        delayDuration: void 0 === n ? 700 : n,
                        onOpen: tu.useCallback(function() {
                            window.clearTimeout(d.current), u(!1)
                        }, []),
                        onClose: tu.useCallback(function() {
                            window.clearTimeout(d.current), d.current = window.setTimeout(function() {
                                return u(!0)
                            }, i)
                        }, [i]),
                        isPointerInTransitRef: c,
                        onPointerInTransitChange: tu.useCallback(function(e) {
                            c.current = e
                        }, []),
                        disableHoverableContent: void 0 !== o && o,
                        children: a
                    })
                };
            a4.displayName = a0;
            var a6 = "Tooltip",
                a8 = tl(aQ(a6), 2),
                a9 = a8[0],
                a7 = a8[1],
                se = function(e) {
                    var t, n, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x = e.__scopeTooltip,
                        S = e.children,
                        E = e.open,
                        I = e.defaultOpen,
                        T = e.onOpenChange,
                        C = e.disableHoverableContent,
                        P = e.delayDuration,
                        A = a3(a6, e.__scopeTooltip),
                        _ = aJ(x),
                        N = tl(tu.useState(null), 2),
                        R = N[0],
                        O = N[1],
                        k = (u = (l = tl(tu.useState(i3()), 2))[0], c = l[1], i5(function() {
                            c(function(e) {
                                return null != e ? e : String(i4++)
                            })
                        }, [void 0]), u ? "radix-".concat(u) : ""),
                        M = tu.useRef(0),
                        L = null != C ? C : A.disableHoverableContent,
                        D = null != P ? P : A.delayDuration,
                        B = tu.useRef(!1),
                        j = tl((f = (d = {
                            prop: E,
                            defaultProp: void 0 !== I && I,
                            onChange: function(e) {
                                e ? (A.onOpen(), document.dispatchEvent(new CustomEvent(a1))) : A.onClose(), null == T || T(e)
                            }
                        }).prop, m = (v = tl((n = (t = {
                            defaultProp: d.defaultProp,
                            onChange: p = void 0 === (h = d.onChange) ? function() {} : h
                        }).defaultProp, r = t.onChange, o = tl(i = tu.useState(n), 1)[0], a = tu.useRef(o), s = aT(r), tu.useEffect(function() {
                            a.current !== o && (s(o), a.current = o)
                        }, [o, a, s]), i), 2))[0], g = v[1], b = (y = void 0 !== f) ? f : m, w = aT(p), [b, tu.useCallback(function(e) {
                            if (y) {
                                var t = "function" == typeof e ? e(f) : e;
                                t !== f && w(t)
                            } else g(e)
                        }, [y, f, g, w])]), 2),
                        F = j[0],
                        H = void 0 !== F && F,
                        U = j[1],
                        z = tu.useMemo(function() {
                            return H ? B.current ? "delayed-open" : "instant-open" : "closed"
                        }, [H]),
                        G = tu.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, B.current = !1, U(!0)
                        }, [U]),
                        V = tu.useCallback(function() {
                            window.clearTimeout(M.current), M.current = 0, U(!1)
                        }, [U]),
                        W = tu.useCallback(function() {
                            window.clearTimeout(M.current), M.current = window.setTimeout(function() {
                                B.current = !0, U(!0), M.current = 0
                            }, D)
                        }, [D, U]);
                    return tu.useEffect(function() {
                        return function() {
                            M.current && (window.clearTimeout(M.current), M.current = 0)
                        }
                    }, []), (0, e9.jsx)(ak, tw(tf({}, _), {
                        children: (0, e9.jsx)(a9, {
                            scope: x,
                            contentId: k,
                            open: H,
                            stateAttribute: z,
                            trigger: R,
                            onTriggerChange: O,
                            onTriggerEnter: tu.useCallback(function() {
                                A.isOpenDelayed ? W() : G()
                            }, [A.isOpenDelayed, W, G]),
                            onTriggerLeave: tu.useCallback(function() {
                                L ? V() : (window.clearTimeout(M.current), M.current = 0)
                            }, [V, L]),
                            onOpen: G,
                            onClose: V,
                            disableHoverableContent: L,
                            children: S
                        })
                    }))
                };
            se.displayName = a6;
            var st = "TooltipTrigger",
                sn = tu.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = tG(e, ["__scopeTooltip"]),
                        i = a7(st, n),
                        o = a3(st, n),
                        a = aJ(n),
                        s = iJ(t, tu.useRef(null), i.onTriggerChange),
                        l = tu.useRef(!1),
                        u = tu.useRef(!1),
                        c = tu.useCallback(function() {
                            return l.current = !1
                        }, []);
                    return tu.useEffect(function() {
                        return function() {
                            return document.removeEventListener("pointerup", c)
                        }
                    }, [c]), (0, e9.jsx)(aL, tw(tf({
                        asChild: !0
                    }, a), {
                        children: (0, e9.jsx)(aE.button, tw(tf({
                            "aria-describedby": i.open ? i.contentId : void 0,
                            "data-state": i.stateAttribute
                        }, r), {
                            ref: s,
                            onPointerMove: iY(e.onPointerMove, function(e) {
                                "touch" !== e.pointerType && (u.current || o.isPointerInTransitRef.current || (i.onTriggerEnter(), u.current = !0))
                            }),
                            onPointerLeave: iY(e.onPointerLeave, function() {
                                i.onTriggerLeave(), u.current = !1
                            }),
                            onPointerDown: iY(e.onPointerDown, function() {
                                l.current = !0, document.addEventListener("pointerup", c, {
                                    once: !0
                                })
                            }),
                            onFocus: iY(e.onFocus, function() {
                                l.current || i.onOpen()
                            }),
                            onBlur: iY(e.onBlur, i.onClose),
                            onClick: iY(e.onClick, i.onClose)
                        }))
                    }))
                });
            sn.displayName = st;
            var sr = "TooltipPortal",
                si = tl(aQ(sr, {
                    forceMount: void 0
                }), 2),
                so = si[0],
                sa = si[1],
                ss = function(e) {
                    var t = e.__scopeTooltip,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = a7(sr, t);
                    return (0, e9.jsx)(so, {
                        scope: t,
                        forceMount: n,
                        children: (0, e9.jsx)(aX, {
                            present: n || o.open,
                            children: (0, e9.jsx)(aq, {
                                asChild: !0,
                                container: i,
                                children: r
                            })
                        })
                    })
                };
            ss.displayName = sr;
            var sl = "TooltipContent",
                su = tu.forwardRef(function(e, t) {
                    var n = sa(sl, e.__scopeTooltip),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = e.side,
                        a = void 0 === o ? "top" : o,
                        s = tG(e, ["forceMount", "side"]),
                        l = a7(sl, e.__scopeTooltip);
                    return (0, e9.jsx)(aX, {
                        present: i || l.open,
                        children: l.disableHoverableContent ? (0, e9.jsx)(sp, tw(tf({
                            side: a
                        }, s), {
                            ref: t
                        })) : (0, e9.jsx)(sc, tw(tf({
                            side: a
                        }, s), {
                            ref: t
                        }))
                    })
                }),
                sc = tu.forwardRef(function(e, t) {
                    var n = a7(sl, e.__scopeTooltip),
                        r = a3(sl, e.__scopeTooltip),
                        o = tu.useRef(null),
                        a = iJ(t, o),
                        s = tl(tu.useState(null), 2),
                        l = s[0],
                        u = s[1],
                        c = n.trigger,
                        d = n.onClose,
                        f = o.current,
                        h = r.onPointerInTransitChange,
                        p = tu.useCallback(function() {
                            u(null), h(!1)
                        }, [h]),
                        v = tu.useCallback(function(e, t) {
                            var n, r, o, a, s, l, c = e.currentTarget,
                                d = {
                                    x: e.clientX,
                                    y: e.clientY
                                },
                                f = function(e, t) {
                                    var n = Math.abs(t.top - e.y),
                                        r = Math.abs(t.bottom - e.y),
                                        i = Math.abs(t.right - e.x),
                                        o = Math.abs(t.left - e.x);
                                    switch (Math.min(n, r, i, o)) {
                                        case o:
                                            return "left";
                                        case i:
                                            return "right";
                                        case n:
                                            return "top";
                                        case r:
                                            return "bottom";
                                        default:
                                            throw Error("unreachable")
                                    }
                                }(d, c.getBoundingClientRect()),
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
                                }(d, f),
                                v = (r = (n = t.getBoundingClientRect()).top, o = n.right, a = n.bottom, [{
                                    x: s = n.left,
                                    y: r
                                }, {
                                    x: o,
                                    y: r
                                }, {
                                    x: o,
                                    y: a
                                }, {
                                    x: s,
                                    y: a
                                }]);
                            u(((l = i(p).concat(i(v)).slice()).sort(function(e, t) {
                                return e.x < t.x ? -1 : e.x > t.x ? 1 : e.y < t.y ? -1 : 1 * !!(e.y > t.y)
                            }), function(e) {
                                if (e.length <= 1) return e.slice();
                                for (var t = [], n = 0; n < e.length; n++) {
                                    for (var r = e[n]; t.length >= 2;) {
                                        var i = t[t.length - 1],
                                            o = t[t.length - 2];
                                        if ((i.x - o.x) * (r.y - o.y) >= (i.y - o.y) * (r.x - o.x)) t.pop();
                                        else break
                                    }
                                    t.push(r)
                                }
                                t.pop();
                                for (var a = [], s = e.length - 1; s >= 0; s--) {
                                    for (var l = e[s]; a.length >= 2;) {
                                        var u = a[a.length - 1],
                                            c = a[a.length - 2];
                                        if ((u.x - c.x) * (l.y - c.y) >= (u.y - c.y) * (l.x - c.x)) a.pop();
                                        else break
                                    }
                                    a.push(l)
                                }
                                return (a.pop(), 1 === t.length && 1 === a.length && t[0].x === a[0].x && t[0].y === a[0].y) ? t : t.concat(a)
                            }(l))), h(!0)
                        }, [h]);
                    return tu.useEffect(function() {
                        return function() {
                            return p()
                        }
                    }, [p]), tu.useEffect(function() {
                        if (c && f) {
                            var e = function(e) {
                                    return v(e, f)
                                },
                                t = function(e) {
                                    return v(e, c)
                                };
                            return c.addEventListener("pointerleave", e), f.addEventListener("pointerleave", t),
                                function() {
                                    c.removeEventListener("pointerleave", e), f.removeEventListener("pointerleave", t)
                                }
                        }
                    }, [c, f, v, p]), tu.useEffect(function() {
                        if (l) {
                            var e = function(e) {
                                var t = e.target,
                                    n = {
                                        x: e.clientX,
                                        y: e.clientY
                                    },
                                    r = (null == c ? void 0 : c.contains(t)) || (null == f ? void 0 : f.contains(t)),
                                    i = ! function(e, t) {
                                        for (var n = e.x, r = e.y, i = !1, o = 0, a = t.length - 1; o < t.length; a = o++) {
                                            var s = t[o].x,
                                                l = t[o].y,
                                                u = t[a].x,
                                                c = t[a].y;
                                            l > r != c > r && n < (u - s) * (r - l) / (c - l) + s && (i = !i)
                                        }
                                        return i
                                    }(n, l);
                                r ? p() : i && (p(), d())
                            };
                            return document.addEventListener("pointermove", e),
                                function() {
                                    return document.removeEventListener("pointermove", e)
                                }
                        }
                    }, [c, f, l, d, p]), (0, e9.jsx)(sp, tw(tf({}, e), {
                        ref: a
                    }))
                }),
                sd = tl(aQ(a6, {
                    isInside: !1
                }), 2),
                sf = sd[0],
                sh = sd[1],
                sp = tu.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = e.children,
                        i = e["aria-label"],
                        o = e.onEscapeKeyDown,
                        a = e.onPointerDownOutside,
                        s = tG(e, ["__scopeTooltip", "children", "aria-label", "onEscapeKeyDown", "onPointerDownOutside"]),
                        l = a7(sl, n),
                        u = aJ(n),
                        c = l.onClose;
                    return tu.useEffect(function() {
                        return document.addEventListener(a1, c),
                            function() {
                                return document.removeEventListener(a1, c)
                            }
                    }, [c]), tu.useEffect(function() {
                        if (l.trigger) {
                            var e = function(e) {
                                var t = e.target;
                                (null == t ? void 0 : t.contains(l.trigger)) && c()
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
                    }, [l.trigger, c]), (0, e9.jsx)(i2.DismissableLayer, {
                        asChild: !0,
                        disableOutsidePointerEvents: !1,
                        onEscapeKeyDown: o,
                        onPointerDownOutside: a,
                        onFocusOutside: function(e) {
                            return e.preventDefault()
                        },
                        onDismiss: c,
                        children: (0, e9.jsxs)(aH, tw(tf({
                            "data-state": l.stateAttribute
                        }, u, s), {
                            ref: t,
                            style: tf({}, s.style, {
                                "--radix-tooltip-content-transform-origin": "var(--radix-popper-transform-origin)",
                                "--radix-tooltip-content-available-width": "var(--radix-popper-available-width)",
                                "--radix-tooltip-content-available-height": "var(--radix-popper-available-height)",
                                "--radix-tooltip-trigger-width": "var(--radix-popper-anchor-width)",
                                "--radix-tooltip-trigger-height": "var(--radix-popper-anchor-height)"
                            }),
                            children: [(0, e9.jsx)(ax, {
                                children: r
                            }), (0, e9.jsx)(sf, {
                                scope: n,
                                isInside: !0,
                                children: (0, e9.jsx)(aY, {
                                    id: l.contentId,
                                    role: "tooltip",
                                    children: i || r
                                })
                            })]
                        }))
                    })
                });
            su.displayName = sl;
            var sv = "TooltipArrow",
                sm = tu.forwardRef(function(e, t) {
                    var n = e.__scopeTooltip,
                        r = tG(e, ["__scopeTooltip"]),
                        i = aJ(n);
                    return sh(sv, n).isInside ? null : (0, e9.jsx)(aG, tw(tf({}, i, r), {
                        ref: t
                    }))
                });

            function sg(e) {
                var t = e.position,
                    n = e.hasBeak,
                    r = e.title,
                    i = e.description,
                    o = e.ariaLabel,
                    a = e.delayDurationMs,
                    s = e.children,
                    l = e.open,
                    u = e.onOpenChange,
                    c = e.contentClassName,
                    d = tl(t.split("-"), 2),
                    f = d[0],
                    h = d[1],
                    p = null != o ? o : "string" == typeof r && null == i ? r : void 0;
                return tu.createElement(a4, {
                    delayDuration: void 0 === a ? 500 : a
                }, tu.createElement(se, {
                    open: l,
                    onOpenChange: u
                }, s, tu.createElement(ss, null, tu.createElement(su, {
                    side: f,
                    align: h,
                    "aria-label": p,
                    className: iX("foundation-web-portal-zindex bg-inverse-surface-0 padding-y-xsmall padding-x-small radius-small shadow-transient-low", c),
                    sideOffset: 5
                }, (void 0 === n || n) && tu.createElement(sm, {
                    asChild: !0
                }, tu.createElement(iZ, {
                    className: "content-[var(--inverse-surface-0)]"
                })), tu.createElement("div", {
                    className: "flex flex-col text-truncate-split"
                }, tu.createElement("div", {
                    className: "text-caption-medium content-inverse-default"
                }, r), i && tu.createElement("div", {
                    className: "text-body-small padding-top-xsmall content-inverse-default max-width-[calc(var(--size-100)*50)]"
                }, i))))))
            }

            function sy(e) {
                var t = e.children,
                    n = e.asChild,
                    r = e.className;
                return tu.createElement(sn, {
                    asChild: n,
                    className: r
                }, t)
            }
            sm.displayName = sv;
            var sb = {
                    top: "top-center",
                    bottom: "bottom-center",
                    left: "left-center",
                    right: "right-center"
                },
                sw = function(e) {
                    var t = e.tooltipText,
                        n = e.placement,
                        r = e.sizeInPx,
                        i = void 0 === r ? 16 : r,
                        o = e.centerIcon;
                    return (0, e9.jsx)("span", {
                        className: iK()("info-tooltip-container", {
                            "icon-centered": o
                        }),
                        children: (0, e9.jsx)("span", {
                            className: iK()("games-info-tooltip", {
                                "icon-centered": o
                            }),
                            children: (0, e9.jsx)(sg, {
                                position: Object.hasOwn(sb, n) ? sb[n] : "top-center",
                                title: t,
                                contentClassName: "games-info-tooltip-content",
                                children: (0, e9.jsx)(sy, {
                                    asChild: !0,
                                    children: (0, e9.jsx)("span", {
                                        children: (0, e9.jsxs)("svg", {
                                            width: i,
                                            height: i,
                                            viewBox: "0 0 16 16",
                                            fill: "none",
                                            xmlns: "http://www.w3.org/2000/svg",
                                            children: [(0, e9.jsx)("path", {
                                                d: "M8.97 5.44H7V4H8.97V5.44Z",
                                                fill: "currentColor"
                                            }), (0, e9.jsx)("path", {
                                                d: "M8.94347 11.9999H7.05347V6.37988H8.94347V11.9999Z",
                                                fill: "currentColor"
                                            }), (0, e9.jsx)("path", {
                                                fillRule: "evenodd",
                                                clipRule: "evenodd",
                                                d: "M8 16C12.4183 16 16 12.4183 16 8C16 3.58172 12.4183 0 8 0C3.58172 0 0 3.58172 0 8C0 12.4183 3.58172 16 8 16ZM8 14.5C11.5899 14.5 14.5 11.5899 14.5 8C14.5 4.41015 11.5899 1.5 8 1.5C4.41015 1.5 1.5 4.41015 1.5 8C1.5 11.5899 4.41015 14.5 8 14.5Z",
                                                fill: "currentColor"
                                            })]
                                        })
                                    })
                                })
                            })
                        })
                    })
                };
            sw.defaultProps = {
                sizeInPx: 16
            };
            var sx = "Label.SponsoredAdsDisclosureStatic",
                sS = rK,
                sE = rq,
                sI = function(e) {
                    var t = e.defaultSubtitle,
                        n = e.endTimestamp,
                        r = e.countdownString,
                        i = e.formatSubtitleLink,
                        o = e.subtitleLink,
                        a = e.handleSeeAllLinkClick,
                        s = e.backgroundImageAssetId,
                        l = (0, tu.useMemo)(function() {
                            var e = n && parseInt(n, 10);
                            if (e || 0 === e) return e
                        }, [n]),
                        u = tl((0, tu.useState)(void 0 !== l ? l - Math.floor(Date.now() / 1e3) : void 0), 2),
                        c = u[0],
                        d = u[1];
                    (0, tu.useEffect)(function() {
                        if (void 0 !== l) {
                            d(l - Math.floor(Date.now() / 1e3));
                            var e = setInterval(function() {
                                d(l - Math.floor(Date.now() / 1e3))
                            }, 15e3);
                            return function() {
                                clearInterval(e)
                            }
                        }
                        d(void 0)
                    }, [l]);
                    var f = (0, tu.useMemo)(function() {
                            if (void 0 !== c && r) {
                                var e = 0,
                                    n = 0;
                                if (c > 0 && (e = Math.floor((n = Math.ceil(c / 60)) / 60), n -= 60 * e), e < 24) return r.replace("{hours}", e.toString()).replace("{minutes}", n.toString())
                            }
                            return t
                        }, [t, c, r]),
                        h = (0, tu.useMemo)(function() {
                            if (i && o && f) {
                                var e = f.indexOf(sS),
                                    t = f.indexOf(sE);
                                if (-1 !== e && -1 !== t && e < t) {
                                    var n = f.slice(0, e),
                                        r = f.slice(e + sS.length, t),
                                        l = f.slice(t + sE.length);
                                    return (0, e9.jsxs)("a", {
                                        href: o,
                                        onClick: a,
                                        children: [n, (0, e9.jsx)("span", {
                                            className: "link-text",
                                            children: r
                                        }), l, s ? (0, e9.jsx)("span", {
                                            className: "icon-chevron-right-dark"
                                        }) : (0, e9.jsx)("span", {
                                            className: "icon-chevron-right"
                                        })]
                                    })
                                }
                            }
                            return f
                        }, [f, o, s, a]);
                    return f ? (0, e9.jsx)("div", {
                        className: "sort-subtitle-container",
                        children: (0, e9.jsx)("span", {
                            className: "font-sort-subtitle text-default",
                            children: h
                        })
                    }) : null
                },
                sT = function(e) {
                    var t = e.sortTitle,
                        n = e.sortSubtitle,
                        r = e.seeAllLink,
                        o = e.subtitleLink,
                        a = e.shouldShowSeparateSubtitleLink,
                        s = e.isSortLinkOverrideEnabled,
                        l = e.buildNavigateToSortLinkEventProperties,
                        u = e.subtitleAction,
                        c = e.shouldShowSponsoredTooltip,
                        d = e.tooltipInfoText,
                        f = e.titleContainerClassName,
                        h = e.hideSeeAll,
                        p = e.endTimestamp,
                        v = e.countdownString,
                        m = e.backgroundImageAssetId,
                        g = e.isNewSortHeaderEnabled,
                        y = e.useRouterLink,
                        b = e.permitLinkClickPropagation,
                        w = e.trailingComponent,
                        x = e.translate,
                        S = e.NewSortHeader,
                        E = (0, tu.useMemo)(function() {
                            return d || (c ? x(sx) || "Sponsored experiences are paid for by Creators. They may be shown to you based on general information about your device type, location, and demographics." : void 0)
                        }, [c, d, x]),
                        I = (0, tu.useMemo)(function() {
                            return s ? x("Label.LearnMore") : x("Action.SeeAll")
                        }, [s, x]),
                        T = (0, tu.useCallback)(function() {
                            if (s && l) {
                                var e = l(),
                                    t = r6.navigateToSortLink(e);
                                rO.sendEvent.apply(void 0, i(t))
                            }
                        }, [s, l]),
                        C = (0, tu.useMemo)(function() {
                            return h || !r ? (0, e9.jsx)("span", {
                                children: t
                            }) : y ? (0, e9.jsx)(iq.Link, {
                                to: r,
                                children: t
                            }) : (0, e9.jsx)("a", {
                                href: r,
                                children: t
                            })
                        }, [h, r, y, t]),
                        P = (0, tu.useMemo)(function() {
                            return h || !r ? null : y ? (0, e9.jsx)(iq.Link, {
                                to: r,
                                onClick: T,
                                className: "btn-secondary-xs see-all-link-icon btn-more",
                                children: I
                            }) : (0, e9.jsx)("a", {
                                href: r,
                                onClick: T,
                                className: "btn-secondary-xs see-all-link-icon btn-more",
                                children: I
                            })
                        }, [h, r, y, I, T]),
                        A = function(e) {
                            if (!(!y || !e || URL.canParse(e))) return iq.Link
                        };
                    return g && S ? (0, e9.jsx)(S, {
                        titleText: t,
                        sendNavigateToSortLinkEvent: T,
                        subtitleAction: u,
                        titleLink: r,
                        isSortLinkOverrideEnabled: s,
                        subtitleText: n,
                        subtitleLink: o,
                        shouldShowSeparateSubtitleLink: a,
                        hasBackgroundMural: !!m,
                        tooltipText: E,
                        hideSeeAll: h,
                        titleLinkComponent: A(r),
                        subtitleLinkComponent: A(o),
                        permitLinkClickPropagation: b
                    }) : (0, e9.jsxs)("div", {
                        className: "game-sort-header-container",
                        children: [(0, e9.jsxs)("div", {
                            className: iK()(f, {
                                "flex items-center": w
                            }),
                            children: [(0, e9.jsxs)("h2", {
                                className: iK()("sort-header", {
                                    grow: w
                                }),
                                children: [C, E && (0, e9.jsx)(sw, {
                                    tooltipText: E,
                                    placement: "right"
                                })]
                            }), w ? (0, e9.jsxs)("div", {
                                className: "flex items-center",
                                children: [P, w]
                            }) : P]
                        }), (0, e9.jsx)(sI, {
                            defaultSubtitle: n,
                            endTimestamp: p,
                            countdownString: v,
                            formatSubtitleLink: s || a,
                            subtitleLink: o,
                            handleSeeAllLinkClick: T,
                            backgroundImageAssetId: m
                        })]
                    })
                };
            sT.defaultProps = {
                sortSubtitle: void 0,
                tooltipInfoText: void 0,
                hideSeeAll: void 0,
                endTimestamp: void 0,
                countdownString: void 0,
                buildNavigateToSortLinkEventProperties: void 0,
                backgroundImageAssetId: void 0,
                isNewSortHeaderEnabled: void 0,
                useRouterLink: !1,
                trailingComponent: void 0
            };
            var sC = rZ.keyBoardEventCode,
                sP = function(e) {
                    var t = e.scrollClassNames,
                        n = e.scrollIconClassName,
                        r = e.scroll,
                        i = e.isDisabled,
                        o = e.isNewScrollArrowsEnabled;
                    return (0, e9.jsx)("div", {
                        "data-testid": "game-carousel-scroll-bar",
                        className: t,
                        onClick: r,
                        "aria-disabled": i,
                        onKeyDown: function(e) {
                            e.code === sC.enter && (e.stopPropagation(), e.preventDefault(), r())
                        },
                        role: "button",
                        tabIndex: 0,
                        children: o ? (0, e9.jsx)("span", {
                            className: n
                        }) : (0, e9.jsxs)(tc().Fragment, {
                            children: [(0, e9.jsx)("div", {
                                className: "arrow",
                                children: (0, e9.jsx)("span", {
                                    className: n
                                })
                            }), (0, e9.jsx)("div", {
                                className: "spacer"
                            })]
                        })
                    })
                },
                sA = function(e) {
                    var t = e.hideScrollBackWhenDisabled,
                        n = e.isScrollBackDisabled,
                        r = e.isScrollForwardDisabled,
                        i = e.onScrollBack,
                        o = e.onScrollForward;
                    return e.isNewScrollArrowsEnabled ? (0, e9.jsxs)(tc().Fragment, {
                        children: [!n && (0, e9.jsx)(sP, {
                            scrollClassNames: "scroller-new prev",
                            scrollIconClassName: "icon-chevron-heavy-left",
                            scroll: i,
                            isDisabled: n,
                            isNewScrollArrowsEnabled: !0
                        }), !r && (0, e9.jsx)(sP, {
                            scrollClassNames: "scroller-new next",
                            scrollIconClassName: "icon-chevron-heavy-right",
                            scroll: o,
                            isDisabled: r,
                            isNewScrollArrowsEnabled: !0
                        })]
                    }) : (0, e9.jsxs)(tc().Fragment, {
                        children: [void 0 !== t && t && n ? null : (0, e9.jsx)(sP, {
                            scrollClassNames: iK()("scroller", "prev", {
                                disabled: n
                            }),
                            scrollIconClassName: "icon-games-carousel-left",
                            isDisabled: n,
                            scroll: i,
                            isNewScrollArrowsEnabled: !1
                        }), (0, e9.jsx)(sP, {
                            scrollClassNames: iK()("scroller", "next", {
                                disabled: r
                            }),
                            scrollIconClassName: "icon-games-carousel-right",
                            isDisabled: r,
                            scroll: o,
                            isNewScrollArrowsEnabled: !1
                        })]
                    })
                };
            sA.defaultProps = {
                isNewScrollArrowsEnabled: void 0
            };
            var s_ = function(e) {
                    var t, n = e.distance,
                        r = e.scrollAreaSize,
                        i = e.direction,
                        o = e.startingPosition,
                        a = e.currentPage,
                        s = e.pageSession,
                        l = e.gameSetTypeId,
                        u = e.gameSetTargetId,
                        c = e.sortId,
                        d = e.sortPosition,
                        f = (td(t = {}, r0.StartPos, o), td(t, r0.Distance, n), td(t, r0.Direction, i), td(t, r0.PageSession, s), td(t, r0.GameSetTypeId, l), td(t, r0.GameSetTargetId, u), td(t, r0.SortId, c), td(t, r0.SortPos, d), td(t, r0.ScrollDepth, n / r), td(t, r0.StartDepth, o / r), td(t, r0.ScreenSizeX, window.innerWidth), td(t, r0.ScreenSizeY, window.innerHeight), td(t, r0.ScrollAreaSize, r), t);
                    (0, rO.sendEventWithTarget)(r1.FeedScroll, a, f, rO.targetTypes.WWW)
                },
                sN = {
                    robloxSearchSessions: ["omniSearchSessionId", "top", "games"],
                    sharedSession: ["sharedSessionId"]
                };
            Object.keys(sN), q = sN.sharedSession;
            var sR = (0, tu.createContext)({
                    sessionId: "",
                    rotateSessionId: function() {
                        return ""
                    }
                }),
                sO = function() {
                    return (0, tu.useContext)(sR).sessionId
                },
                sk = function(e) {
                    var t = e.scrollPosition,
                        n = e.page,
                        r = e.gameSetTypeId,
                        i = e.gameSetTargetId,
                        o = e.sortId,
                        a = e.sortPosition,
                        s = e.wrapperRef,
                        l = (0, tu.useRef)(t),
                        u = sO(),
                        c = (0, tu.useMemo)(function() {
                            return tl(iG(function(e) {
                                if (e !== l.current) {
                                    var t, c = Math.round((null == (t = s.current) ? void 0 : t.getBoundingClientRect().width) || window.innerWidth);
                                    s_({
                                        distance: e - l.current,
                                        scrollAreaSize: c,
                                        startingPosition: l.current,
                                        currentPage: n,
                                        direction: r5.Horizontal,
                                        gameSetTypeId: r,
                                        gameSetTargetId: i,
                                        sortId: o,
                                        sortPosition: a,
                                        pageSession: u
                                    }), l.current = e
                                }
                            }, 250), 1)[0]
                        }, [n, r, i, o, a, u, s]);
                    (0, tu.useEffect)(function() {
                        c(t)
                    }, [c, t])
                },
                sM = function() {
                    var e = tl((0, tu.useState)(void 0), 2),
                        t = e[0],
                        n = e[1],
                        r = (0, tu.useCallback)(function(e) {
                            var t, r = null == e || null == (t = e.getBoundingClientRect()) ? void 0 : t.width;
                            void 0 !== r && n(r)
                        }, []),
                        i = (0, tu.useCallback)(function(e) {
                            e && e[0] && e[0].target && r(e[0].target)
                        }, [r]),
                        o = (0, tu.useRef)(new ResizeObserver(i)),
                        a = (0, tu.useCallback)(function(e) {
                            e && (null == o ? void 0 : o.current) && (r(e), o.current.disconnect(), o.current.observe(e))
                        }, [r]);
                    return (0, tu.useEffect)(function() {
                        return function() {
                            (null == o ? void 0 : o.current) && o.current.disconnect()
                        }
                    }, []), [a, t]
                },
                sL = rX.numGameCarouselLookAheadWindows,
                sD = rX.gameTileGutterWidth,
                sB = rX.wideGameTileGutterWidth,
                sj = rX.scrollerWidth,
                sF = rZ.wideTileHoverGrowWidthPx,
                sH = function(e) {
                    var t = e.gameData,
                        n = e.sort,
                        r = e.positionId,
                        i = e.page,
                        o = e.gamesContainerRef,
                        a = e.buildEventProperties,
                        s = e.loadMoreGames,
                        l = e.isLoadingMoreGames,
                        u = e.componentType,
                        c = e.playerCountStyle,
                        d = e.playButtonStyle,
                        f = e.itemsPerRow,
                        h = e.friendData,
                        p = e.navigationRootPlaceId,
                        v = e.isSponsoredFooterAllowed,
                        m = e.hideTileMetadata,
                        g = e.hoverStyle,
                        y = e.topicId,
                        b = e.isDynamicLayoutSizingEnabled,
                        w = e.isCarouselHorizontalScrollEnabled,
                        x = e.isNewScrollArrowsEnabled,
                        S = e.hideScrollBackWhenDisabled,
                        E = e.sortId,
                        I = e.sortIdStr,
                        T = e.translate,
                        C = e.TileComponent,
                        P = (0, tu.useRef)(null),
                        A = tl((0, tu.useState)(0), 2),
                        _ = A[0],
                        N = A[1],
                        R = tl((0, tu.useState)(!1), 2),
                        O = R[0],
                        k = R[1],
                        M = tl((0, tu.useState)(!0), 2),
                        L = M[0],
                        D = M[1],
                        B = tl((0, tu.useState)(!0), 2),
                        j = B[0],
                        F = B[1],
                        H = tl((0, tu.useState)(0), 2),
                        U = H[0],
                        z = H[1],
                        G = (0, tu.useMemo)(function() {
                            return r7(u)
                        }, [u]),
                        V = (0, tu.useMemo)(function() {
                            return G ? sB : sD
                        }, [G]),
                        W = tl(sM(), 2),
                        K = W[0],
                        q = W[1],
                        X = tl(sM(), 2),
                        Z = X[0],
                        Y = X[1],
                        $ = (0, tu.useMemo)(function() {
                            if (G && f) return f;
                            var e, t, n = null == P || null == (t = P.current) || null == (e = t.getBoundingClientRect()) ? void 0 : e.width;
                            return void 0 !== Y && void 0 !== n ? Math.max(1, Math.floor((Y + V) / (n + V))) : 0
                        }, [Y, V, f, G]);
                    (0, tu.useEffect)(function() {
                        U >= 0 ? D(!0) : D(!1), l || void 0 !== Y && void 0 !== q && Math.abs(U) + Y + sF >= q ? F(!0) : F(!1)
                    }, [U, Y, q, null == t ? void 0 : t.length, l]);
                    var Q = (0, tu.useCallback)(function() {
                            _ + sL * $ >= (null == t ? void 0 : t.length) && s && !l && s()
                        }, [_, $, s, l, null == t ? void 0 : t.length]),
                        J = (0, tu.useCallback)(function() {
                            var e, t, n = null == P || null == (t = P.current) || null == (e = t.getBoundingClientRect()) ? void 0 : e.width;
                            return void 0 === n ? 0 : Math.floor($) * (n + V)
                        }, [$, V]),
                        ee = (0, tu.useCallback)(function() {
                            if (!L) {
                                var e = J();
                                z(function(t) {
                                    return Math.min(t + e, 0)
                                }), N(function(e) {
                                    return e - $
                                })
                            }
                        }, [J, L, $]),
                        et = (0, tu.useCallback)(function() {
                            if (!j) {
                                var e = J();
                                z(function(t) {
                                    return w && i === rG.HomePage ? void 0 !== q && void 0 !== Y ? Math.max(t - e, -1 * (q - Y)) : t - e : void 0 !== q ? Math.max(t - e, -1 * q) + (S && L ? sj : 0) : t - e
                                }), N(function(e) {
                                    return e + $
                                }), Q()
                            }
                        }, [j, J, Q, w, i, q, Y, S, L, $]),
                        en = (0, tu.useCallback)(function(e) {
                            return e >= _ && e < _ + $
                        }, [_, $]),
                        er = (0, tu.useCallback)(function(e) {
                            O || (k(!0), e(), setTimeout(function() {
                                k(!1)
                            }, 200))
                        }, [O]),
                        ei = (0, tu.useRef)(null);
                    sk({
                        scrollPosition: -U,
                        page: i,
                        gameSetTypeId: E,
                        gameSetTargetId: iD(n),
                        sortId: I,
                        wrapperRef: ei,
                        sortPosition: r
                    });
                    var eo = (0, tu.useMemo)(function() {
                        return iK()({
                            "hlist games game-cards game-tile-list": !G,
                            "game-carousel wide-game-tile-carousel scrollable-carousel": G,
                            "games-page-carousel": i === rG.GamesPage,
                            "home-page-carousel": i === rG.HomePage
                        })
                    }, [G, i]);
                    return (0, e9.jsx)("div", {
                        "data-testid": "game-carousel",
                        ref: ei,
                        className: iK()("horizontal-scroller games-list", {
                            "home-page-games-list": i === rG.HomePage,
                            "wide-game-tile-list": G,
                            "dynamic-layout-sizing": b,
                            "dynamic-layout-sizing-disabled": !b,
                            "new-scroll-arrows": x
                        }),
                        children: (0, e9.jsxs)("div", {
                            ref: Z,
                            className: "clearfix horizontal-scroll-window",
                            children: [(0, e9.jsx)("div", {
                                ref: K,
                                className: "horizontally-scrollable",
                                style: {
                                    left: "".concat(U, "px")
                                },
                                children: (0, e9.jsx)("ul", {
                                    ref: o,
                                    className: eo,
                                    children: t.map(function(e, t) {
                                        return G ? (0, e9.jsx)(C, {
                                            ref: P,
                                            id: t,
                                            isOnScreen: en(t),
                                            page: i,
                                            gameData: e,
                                            translate: T,
                                            buildEventProperties: a,
                                            componentType: u,
                                            playerCountStyle: c,
                                            playButtonStyle: d,
                                            hoverStyle: g,
                                            topicId: y,
                                            friendData: h,
                                            isSponsoredFooterAllowed: v,
                                            hideTileMetadata: m,
                                            navigationRootPlaceId: p
                                        }, e.universeId) : (0, e9.jsx)("li", {
                                            className: "list-item game-card game-tile",
                                            children: (0, e9.jsx)(C, {
                                                ref: P,
                                                id: t,
                                                isOnScreen: en(t),
                                                page: i,
                                                gameData: e,
                                                className: "game-card-container",
                                                translate: T,
                                                buildEventProperties: a,
                                                componentType: u,
                                                playerCountStyle: c,
                                                playButtonStyle: d,
                                                hoverStyle: g,
                                                topicId: y,
                                                friendData: h,
                                                isSponsoredFooterAllowed: v,
                                                hideTileMetadata: m,
                                                navigationRootPlaceId: p
                                            })
                                        }, e.universeId)
                                    })
                                })
                            }), (0, e9.jsx)(sA, {
                                hideScrollBackWhenDisabled: S,
                                isScrollBackDisabled: L,
                                isScrollForwardDisabled: j,
                                onScrollBack: function() {
                                    return er(ee)
                                },
                                onScrollForward: function() {
                                    return er(et)
                                },
                                isNewScrollArrowsEnabled: x
                            })]
                        })
                    })
                };
            sH.defaultProps = {
                loadMoreGames: void 0,
                componentType: void 0,
                itemsPerRow: void 0,
                playerCountStyle: void 0,
                playButtonStyle: void 0,
                friendData: void 0,
                navigationRootPlaceId: void 0,
                isSponsoredFooterAllowed: void 0,
                hideTileMetadata: void 0,
                hoverStyle: void 0,
                topicId: void 0,
                isDynamicLayoutSizingEnabled: void 0,
                isCarouselHorizontalScrollEnabled: void 0,
                isNewScrollArrowsEnabled: void 0,
                hideScrollBackWhenDisabled: !1
            };
            var sU = function() {
                    var e = tl((0, tu.useState)(!1), 2),
                        t = e[0],
                        n = e[1],
                        r = tl(iG(function() {
                            n(!0)
                        }, 100), 2),
                        i = r[0],
                        o = r[1],
                        a = tl(iG(function() {
                            n(!1)
                        }, 100), 2),
                        s = a[0],
                        l = a[1];
                    return [t, function() {
                        l(), i()
                    }, function() {
                        o(), s()
                    }]
                },
                sz = function(e, t, n) {
                    var r = sO(),
                        o = (0, tu.useCallback)(function(o, a, s) {
                            var l, u = ic(n),
                                c = tf((td(l = {}, r0.UniverseId, e.toString()), td(l, r0.SortId, t), td(l, r0.ActionType, o), td(l, r0.MenuItem, s), td(l, r0.AvailableMenuItems, a), l), u && td({}, u, r)),
                                d = r6.gameTileOverflowMenuAction(c, n);
                            rO.sendEvent.apply(void 0, i(d))
                        }, [e, t, n, r]),
                        a = tl((0, tu.useState)(!1), 2),
                        s = a[0],
                        l = a[1],
                        u = (0, tu.useCallback)(function(e) {
                            l(!1), o(r3.GameTileOverflowMenuItemClosed, e)
                        }, [o]),
                        c = (0, tu.useCallback)(function(e) {
                            l(function(t) {
                                return o(t ? r3.GameTileOverflowMenuItemClosed : r3.GameTileOverflowMenuItemOpened, e), !t
                            })
                        }, [o]);
                    return {
                        overflowMenuOpen: s,
                        sendGameTileOverflowMenuAction: o,
                        closeOverflowMenu: u,
                        toggleOverflowMenu: c
                    }
                },
                sG = function(e) {
                    function t(e, n, r) {
                        var i;
                        return tT(this, t), td(i = tI(this, t, [(0, to._)(e, Error) ? e.message : String(e)]), "confirmedIsFavorited", void 0), td(i, "hasNewerPendingAction", void 0), i.name = "GameFavoriteStatusMutationError", i.confirmedIsFavorited = n, i.hasNewerPendingAction = r, i
                    }
                    return tA(t, e), t
                }(t_(Error)),
                sV = window.Roblox["core-scripts"].dataStore,
                sW = n.n(sV),
                sK = tp().gamesApi,
                sq = {
                    getGameRecommendations: function(e) {
                        return {
                            url: "".concat(sK, "/v1/games/recommendations/game/").concat(e),
                            withCredentials: !0
                        }
                    },
                    getUniverseVoiceStatus: function(e) {
                        return {
                            withCredentials: !0,
                            url: "".concat(tp().voiceApi, "/v1/settings/universe/").concat(e)
                        }
                    },
                    getVoiceOptInStatus: {
                        withCredentials: !0,
                        url: "".concat(tp().voiceApi, "/v1/settings/user-opt-in")
                    },
                    getAssetDataFromAssetId: function(e) {
                        return {
                            url: "".concat(tp().assetDeliveryApi, "/v2/assetId/").concat(e),
                            withCredentials: !0
                        }
                    }
                },
                sX = {
                    refreshCache: !1,
                    expirationWindowMS: 3e4,
                    useCache: !0
                },
                sZ = {},
                sY = function() {
                    return sZ
                },
                s$ = sW().gamesDataStore,
                sQ = sW().userDataStoreV2,
                sJ = sW().localeDataStore,
                s0 = sW().userDataStore.FriendsUserSortType,
                s1 = function() {
                    var e, t = sY().getFriendsPresence;
                    return t ? t() : sQ.getFriends({
                        userId: null == (e = (0, rF.authenticatedUser)()) ? void 0 : e.id,
                        userSort: s0.StatusFrequents,
                        isGuest: !1
                    }, sX)
                },
                s2 = function(e) {
                    var t, n = e.enableExplicitFeedback,
                        r = e.setIsHidden,
                        i = e.enableSponsoredFeedback,
                        o = e.isSponsored,
                        a = e.enableReportExperience,
                        s = e.reportExperienceAttributes,
                        l = e.enableReportAd,
                        u = e.encryptedAdTrackingData,
                        c = e.enableRemoveFromFavorites,
                        d = e.onRemoveFromFavorites,
                        f = [];
                    return n && (!o || i) && r && f.push("NotInterested"), a && s && !o && (null == (t = (0, rF.authenticatedUser)()) ? void 0 : t.isAuthenticated) && f.push("ReportExperience"), i && o && f.push("WhyThisAd"), l && o && u && f.push("ReportAd"), c && d && f.push("RemoveFromFavorites"), f
                },
                s5 = ((X = {}).RemovedFromFavorites = "RemovedFromFavorites", X.NotInterested = "NotInterested", X),
                s3 = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                s4 = function(e) {
                    var t = e.className;
                    return tc().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: iX("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                s6 = "opacity-[0.5]",
                s8 = function(e) {
                    var t = e.width,
                        n = e.height;
                    return tc().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, tc().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                s9 = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                s7 = tc().forwardRef(function(e, t) {
                    var n = tK([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        s = r.className,
                        l = (r.children, tG(r, ["name", "size", "className", "children"])),
                        u = tl(i, 1)[0];
                    return tc().createElement("span", tf({
                        ref: u,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: iX("grow-0 shrink-0 basis-auto icon", o, s9[void 0 === a ? "Medium" : a], s)
                    }, l))
                });

            function le(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function lt() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = le(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : le(t[e], null)
                        }
                    }
                }
            }

            function ln() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return tu.useCallback(lt.apply(void 0, i(t)), t)
            }
            s7.displayName = "Icon";
            var lr = Symbol.for("react.lazy"),
                li = tu[" use ".trim().toString()];

            function lo(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, tE._)(e)) === "object" && "$$typeof" in e && e.$$typeof === lr && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, tE._)(t)) === "object" && null !== t && "then" in t
            }
            var la = ((o = tu.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tG(e, ["children"]);
                    if (lo(n) && "function" == typeof li && (n = li(n._payload)), tu.isValidElement(n)) {
                        var o, a, s, l, u, c = (u = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (u = (l = null == (s = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : s.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                            d = function(e, t) {
                                var n = tf({}, t);
                                for (var r in t) ! function(r) {
                                    var o = e[r],
                                        a = t[r];
                                    /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = a.apply(void 0, i(t));
                                        return o.apply(void 0, i(t)), r
                                    } : o && (n[r] = o) : "style" === r ? n[r] = tf({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                }(r);
                                return tf({}, e, n)
                            }(r, n.props);
                        return n.type !== tu.Fragment && (d.ref = t ? lt(t, c) : c), tu.cloneElement(n, d)
                    }
                    return tu.Children.count(n) > 1 ? tu.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), Z = o, (Y = tu.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tG(e, ["children"]);
                    lo(n) && "function" == typeof li && (n = li(n._payload));
                    var i = tu.Children.toArray(n),
                        o = i.find(ll);
                    if (o) {
                        var a = o.props.children,
                            s = i.map(function(e) {
                                return e !== o ? e : tu.Children.count(a) > 1 ? tu.Children.only(null) : tu.isValidElement(a) ? a.props.children : null
                            });
                        return (0, e9.jsx)(Z, tw(tf({}, r), {
                            ref: t,
                            children: tu.isValidElement(a) ? tu.cloneElement(a, void 0, s) : null
                        }))
                    }
                    return (0, e9.jsx)(Z, tw(tf({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), Y),
                ls = Symbol("radix.slottable");

            function ll(e) {
                return tu.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ls
            }
            var lu = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                lc = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                ld = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                lf = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                lh = (0, tu.forwardRef)(function(e, t) {
                    var n = tK([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        s = r.style,
                        l = r.isDisabled,
                        u = void 0 !== l && l,
                        c = r.isLoading,
                        d = void 0 !== c && c,
                        f = r.icon,
                        h = r.size,
                        p = void 0 === h ? "Large" : h,
                        v = r.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        g = r.asChild,
                        y = tG(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = tl(i, 1)[0],
                        w = iX("foundation-web-button", u ? s6 : [s3, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", lc[p], u ? lf[m] : ld[m], a),
                        x = tf({
                            textDecoration: "none"
                        }, s),
                        S = function(e) {
                            return tc().createElement(tc().Fragment, null, tc().createElement(s4, null), d && tc().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, tc().createElement(s8, {
                                width: lu[p],
                                height: lu[p]
                            })), tc().createElement("span", {
                                className: iX("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", d && "invisible")
                            }, f && tc().createElement(s7, {
                                name: f,
                                size: p
                            }), tc().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var E = tG(y, ["as"]),
                            I = tc().Children.only(o);
                        return tc().createElement(la, tw(tf({
                            ref: b
                        }, E), {
                            className: w,
                            style: x,
                            "aria-disabled": u || void 0
                        }), tc().cloneElement(I, {}, S(I.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var T = y.href,
                            C = tG(y, ["as", "href"]);
                        return tc().createElement("a", tw(tf({
                            ref: b
                        }, C), {
                            "aria-disabled": u,
                            href: u ? void 0 : T,
                            className: w,
                            style: x
                        }), S(o))
                    }
                    y.as;
                    var P = tG(y, ["as"]);
                    return tc().createElement("button", tw(tf({
                        ref: b,
                        type: "button"
                    }, P), {
                        disabled: u,
                        className: w,
                        style: x
                    }), S(o))
                }),
                lp = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
                lv = (0, tu.forwardRef)(function(e, t) {
                    var n = tK([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.style,
                        s = r.variant,
                        l = void 0 === s ? "Rectangle" : s,
                        u = r.isAnimated,
                        c = r.width,
                        d = r.height,
                        f = tG(r, ["className", "style", "variant", "isAnimated", "width", "height"]),
                        h = tl(i, 1)[0],
                        p = "Text" === l,
                        v = "Circle" === l,
                        m = {};
                    return p ? (m.height = null != d ? d : "1em", m.width = null != c ? c : "100%") : (void 0 !== c && (m.width = c), void 0 !== d && (m.height = d)), tc().createElement("div", tw(tf({
                        ref: h,
                        "aria-hidden": "true",
                        "data-variant": l
                    }, f), {
                        className: iX("relative clip block bg-[var(--color-common-shimmer)]", p && "radius-xsmall", v && "radius-circle", !p && !v && "radius-small", (void 0 === u || u) && lp, o),
                        style: tf({}, m, a)
                    }))
                });
            lv.displayName = "Skeleton";
            var lm = Error("thumbnail pending"),
                lg = function(e, t) {
                    return t === lm && e < 5
                };

            function ly(e, t, n) {
                function r(n, r) {
                    var i, o;
                    for (var s in Object.defineProperty(n, "_zod", {
                            value: null != (i = n._zod) ? i : {},
                            enumerable: !1
                        }), null != (o = n._zod).traits || (o.traits = new Set), n._zod.traits.add(e), t(n, r), a.prototype) s in n || Object.defineProperty(n, s, {
                        value: a.prototype[s].bind(n)
                    });
                    n._zod.constr = a, n._zod.def = r
                }
                var i, o = function(e) {
                    function t() {
                        return tT(this, t), tI(this, t, arguments)
                    }
                    return tA(t, e), t
                }(null != (i = null == n ? void 0 : n.Parent) ? i : Object);

                function a(e) {
                    var t = (null == n ? void 0 : n.Parent) ? new o : this;
                    r(t, e), null != (u = t._zod).deferred || (u.deferred = []);
                    var i = !0,
                        a = !1,
                        s = void 0;
                    try {
                        for (var l, u, c, d = t._zod.deferred[Symbol.iterator](); !(i = (c = d.next()).done); i = !0)(0, c.value)()
                    } catch (e) {
                        a = !0, s = e
                    } finally {
                        try {
                            i || null == d.return || d.return()
                        } finally {
                            if (a) throw s
                        }
                    }
                    return t
                }
                return Object.defineProperty(o, "name", {
                    value: e
                }), Object.defineProperty(a, "init", {
                    value: r
                }), Object.defineProperty(a, Symbol.hasInstance, {
                    value: function(t) {
                        var r, i;
                        return !!((null == n ? void 0 : n.Parent) && (0, to._)(t, n.Parent)) || (null == t || null == (i = t._zod) || null == (r = i.traits) ? void 0 : r.has(e))
                    }
                }), Object.defineProperty(a, "name", {
                    value: e
                }), a
            }
            Object.freeze({
                status: "aborted"
            }), Symbol("zod_brand");
            var lb = function(e) {
                function t() {
                    return tT(this, t), tI(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
                }
                return tA(t, e), t
            }(t_(Error));
            t_(Error);
            var lw = {};

            function lx(e) {
                return e && Object.assign(lw, e), lw
            }

            function lS(e, t) {
                return (void 0 === t ? "undefined" : (0, tE._)(t)) === "bigint" ? t.toString() : t
            }

            function lE(e) {
                return {
                    get value() {
                        var t = e();
                        return Object.defineProperty(this, "value", {
                            value: t
                        }), t
                    }
                }
            }

            function lI(e) {
                var t = +!!e.startsWith("^"),
                    n = e.endsWith("$") ? e.length - 1 : e.length;
                return e.slice(t, n)
            }
            var lT = Symbol("evaluating");

            function lC(e, t, n) {
                var r = void 0;
                Object.defineProperty(e, t, {
                    get: function() {
                        if (r !== lT) return void 0 === r && (r = lT, r = n()), r
                    },
                    set: function(n) {
                        Object.defineProperty(e, t, {
                            value: n
                        })
                    },
                    configurable: !0
                })
            }
            var lP = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
            };

            function lA(e) {
                return e.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
            }

            function l_(e) {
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
                return (delete e.message, "string" == typeof e.error) ? tw(tf({}, e), {
                    error: function() {
                        return e.error
                    }
                }) : e
            }

            function lN(e) {
                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (!0 === e.aborted) return !0;
                for (var r = n; r < e.issues.length; r++)
                    if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
                return !1
            }

            function lR(e, t) {
                return t.map(function(t) {
                    return null != t.path || (t.path = []), t.path.unshift(e), t
                })
            }

            function lO(e) {
                return "string" == typeof e ? e : null == e ? void 0 : e.message
            }

            function lk(e, t, n) {
                var r, i, o, a, s, l, u, c, d, f, h, p = tw(tf({}, e), {
                    path: null != (r = e.path) ? r : []
                });
                return e.message || (p.message = null != (i = null != (o = null != (a = null != (s = lO(null == (c = e.inst) || null == (u = c._zod.def) || null == (l = u.error) ? void 0 : l.call(u, e))) ? s : lO(null == t || null == (d = t.error) ? void 0 : d.call(t, e))) ? a : lO(null == (f = n.customError) ? void 0 : f.call(n, e))) ? o : lO(null == (h = n.localeError) ? void 0 : h.call(n, e))) ? i : "Invalid input"), delete p.inst, delete p.continue, (null == t ? void 0 : t.reportInput) || delete p.input, p
            }
            lE(function() {
                var e, t;
                if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
                try {
                    return Function(""), !0
                } catch (e) {
                    return !1
                }
            });
            var lM = function(e, t) {
                    e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                        value: e._zod,
                        enumerable: !1
                    }), Object.defineProperty(e, "issues", {
                        value: t,
                        enumerable: !1
                    }), e.message = JSON.stringify(t, lS, 2), Object.defineProperty(e, "toString", {
                        value: function() {
                            return e.message
                        },
                        enumerable: !1
                    })
                },
                lL = ly("$ZodError", lM),
                lD = ly("$ZodError", lM, {
                    Parent: Error
                }),
                lB = (a = lD, function(e, t, n, r) {
                    var i = n ? Object.assign(n, {
                            async: !1
                        }) : {
                            async: !1
                        },
                        o = e._zod.run({
                            value: t,
                            issues: []
                        }, i);
                    if ((0, to._)(o, Promise)) throw new lb;
                    if (o.issues.length) {
                        var s, l = new(null != (s = null == r ? void 0 : r.Err) ? s : a)(o.issues.map(function(e) {
                            return lk(e, i, lx())
                        }));
                        throw lP(l, null == r ? void 0 : r.callee), l
                    }
                    return o.value
                }),
                lj = (s = lD, function(e, t, n, r) {
                    return nk(function() {
                        var i, o, a, l;
                        return nM(this, function(u) {
                            switch (u.label) {
                                case 0:
                                    if (i = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, o = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, i), !(0, to._)(o, Promise)) return [3, 2];
                                    return [4, o];
                                case 1:
                                    o = u.sent(), u.label = 2;
                                case 2:
                                    if (o.issues.length) throw lP(l = new(null != (a = null == r ? void 0 : r.Err) ? a : s)(o.issues.map(function(e) {
                                        return lk(e, i, lx())
                                    })), null == r ? void 0 : r.callee), l;
                                    return [2, o.value]
                            }
                        })
                    })()
                }),
                lF = (l = lD, function(e, t, n) {
                    var r = n ? tw(tf({}, n), {
                            async: !1
                        }) : {
                            async: !1
                        },
                        i = e._zod.run({
                            value: t,
                            issues: []
                        }, r);
                    if ((0, to._)(i, Promise)) throw new lb;
                    return i.issues.length ? {
                        success: !1,
                        error: new(null != l ? l : lL)(i.issues.map(function(e) {
                            return lk(e, r, lx())
                        }))
                    } : {
                        success: !0,
                        data: i.value
                    }
                }),
                lH = (u = lD, function(e, t, n) {
                    return nk(function() {
                        var r, i;
                        return nM(this, function(o) {
                            switch (o.label) {
                                case 0:
                                    if (r = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, i = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, r), !(0, to._)(i, Promise)) return [3, 2];
                                    return [4, i];
                                case 1:
                                    i = o.sent(), o.label = 2;
                                case 2:
                                    return [2, i.issues.length ? {
                                        success: !1,
                                        error: new u(i.issues.map(function(e) {
                                            return lk(e, r, lx())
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
            var lU = function(e) {
                    var t, n, r = e ? "[\\s\\S]{".concat(null != (t = null == e ? void 0 : e.minimum) ? t : 0, ",").concat(null != (n = null == e ? void 0 : e.maximum) ? n : "", "}") : "[\\s\\S]*";
                    return new RegExp("^".concat(r, "$"))
                },
                lz = {
                    major: 4,
                    minor: 1,
                    patch: 11
                },
                lG = ly("$ZodType", function(e, t) {
                    null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = lz;
                    var n, r = i(null != (l = e._zod.def.checks) ? l : []);
                    e._zod.traits.has("$ZodCheck") && r.unshift(e);
                    var o = !0,
                        a = !1,
                        s = void 0;
                    try {
                        for (var l, u, c, d = r[Symbol.iterator](); !(o = (c = d.next()).done); o = !0) {
                            var f = c.value,
                                h = !0,
                                p = !1,
                                v = void 0;
                            try {
                                for (var m, g = f._zod.onattach[Symbol.iterator](); !(h = (m = g.next()).done); h = !0)(0, m.value)(e)
                            } catch (e) {
                                p = !0, v = e
                            } finally {
                                try {
                                    h || null == g.return || g.return()
                                } finally {
                                    if (p) throw v
                                }
                            }
                        }
                    } catch (e) {
                        a = !0, s = e
                    } finally {
                        try {
                            o || null == d.return || d.return()
                        } finally {
                            if (a) throw s
                        }
                    }
                    if (0 === r.length) null != (u = e._zod).deferred || (u.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                        e._zod.run = e._zod.parse
                    });
                    else {
                        var y = function(e, t, n) {
                                var r = lN(e),
                                    i = !0,
                                    o = !1,
                                    a = void 0;
                                try {
                                    for (var s, l, u = t[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) ! function() {
                                        var t = l.value;
                                        if (t._zod.def.when) {
                                            if (!t._zod.def.when(e)) return
                                        } else if (r) return;
                                        var i = e.issues.length,
                                            o = t._zod.check(e);
                                        if ((0, to._)(o, Promise) && (null == n ? void 0 : n.async) === !1) throw new lb;
                                        if (s || (0, to._)(o, Promise)) s = (null != s ? s : Promise.resolve()).then(function() {
                                            return nk(function() {
                                                return nM(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, o];
                                                        case 1:
                                                            if (t.sent(), e.issues.length === i) return [2];
                                                            return r || (r = lN(e, i)), [2]
                                                    }
                                                })
                                            })()
                                        });
                                        else {
                                            if (e.issues.length === i) return;
                                            r || (r = lN(e, i))
                                        }
                                    }()
                                } catch (e) {
                                    o = !0, a = e
                                } finally {
                                    try {
                                        i || null == u.return || u.return()
                                    } finally {
                                        if (o) throw a
                                    }
                                }
                                return s ? s.then(function() {
                                    return e
                                }) : e
                            },
                            b = function(t, n, i) {
                                if (lN(t)) return t.aborted = !0, t;
                                var o = y(n, r, i);
                                if ((0, to._)(o, Promise)) {
                                    if (!1 === i.async) throw new lb;
                                    return o.then(function(t) {
                                        return e._zod.parse(t, i)
                                    })
                                }
                                return e._zod.parse(o, i)
                            };
                        e._zod.run = function(t, n) {
                            if (n.skipChecks) return e._zod.parse(t, n);
                            if ("backward" === n.direction) {
                                var i = e._zod.parse({
                                    value: t.value,
                                    issues: []
                                }, tw(tf({}, n), {
                                    skipChecks: !0
                                }));
                                return (0, to._)(i, Promise) ? i.then(function(e) {
                                    return b(e, t, n)
                                }) : b(i, t, n)
                            }
                            var o = e._zod.parse(t, n);
                            if ((0, to._)(o, Promise)) {
                                if (!1 === n.async) throw new lb;
                                return o.then(function(e) {
                                    return y(e, r, n)
                                })
                            }
                            return y(o, r, n)
                        }
                    }
                    e["~standard"] = {
                        validate: function(t) {
                            try {
                                var n, r = lF(e, t);
                                return r.success ? {
                                    value: r.data
                                } : {
                                    issues: null == (n = r.error) ? void 0 : n.issues
                                }
                            } catch (n) {
                                return lH(e, t).then(function(e) {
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
                lV = ly("$ZodString", function(e, t) {
                    var n, r, o;
                    lG.init(e, t), e._zod.pattern = null != (n = i(null != (r = null == e || null == (o = e._zod.bag) ? void 0 : o.patterns) ? r : []).pop()) ? n : lU(e._zod.bag), e._zod.parse = function(n, r) {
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

            function lW(e, t, n) {
                if (e.issues.length) {
                    var r;
                    (r = t.issues).push.apply(r, i(lR(n, e.issues)))
                }
                t.value[n] = e.value
            }
            var lK = ly("$ZodArray", function(e, t) {
                lG.init(e, t), e._zod.parse = function(n, r) {
                    var i = function(e) {
                            var i = o[e],
                                s = t.element._zod.run({
                                    value: i,
                                    issues: []
                                }, r);
                            (0, to._)(s, Promise) ? a.push(s.then(function(t) {
                                return lW(t, n, e)
                            })): lW(s, n, e)
                        },
                        o = n.value;
                    if (!Array.isArray(o)) return n.issues.push({
                        expected: "array",
                        code: "invalid_type",
                        input: o,
                        inst: e
                    }), n;
                    n.value = Array(o.length);
                    for (var a = [], s = 0; s < o.length; s++) i(s);
                    return a.length ? Promise.all(a).then(function() {
                        return n
                    }) : n
                }
            });

            function lq(e, t, n, r) {
                if (e.issues.length) {
                    var o;
                    (o = t.issues).push.apply(o, i(lR(n, e.issues)))
                }
                void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
            }
            var lX = ly("$ZodObject", function(e, t) {
                    lG.init(e, t);
                    var n, r = Object.getOwnPropertyDescriptor(t, "shape");
                    if (!(null == r ? void 0 : r.get)) {
                        var i = t.shape;
                        Object.defineProperty(t, "shape", {
                            get: function() {
                                var e = tf({}, i);
                                return Object.defineProperty(t, "shape", {
                                    value: e
                                }), e
                            }
                        })
                    }
                    var o = lE(function() {
                        return function(e) {
                            var t, n = Object.keys(e.shape),
                                r = !0,
                                i = !1,
                                o = void 0;
                            try {
                                for (var a, s = n[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) {
                                    var l, u, c, d, f = a.value;
                                    if (!(null == (d = e.shape) || null == (c = d[f]) || null == (u = c._zod) || null == (l = u.traits) ? void 0 : l.has("$ZodType"))) throw Error('Invalid element at key "'.concat(f, '": expected a Zod schema'))
                                }
                            } catch (e) {
                                i = !0, o = e
                            } finally {
                                try {
                                    r || null == s.return || s.return()
                                } finally {
                                    if (i) throw o
                                }
                            }
                            var h = Object.keys(t = e.shape).filter(function(e) {
                                return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                            });
                            return tw(tf({}, e), {
                                keys: n,
                                keySet: new Set(n),
                                numKeys: n.length,
                                optionalKeys: new Set(h)
                            })
                        }(t)
                    });
                    lC(e._zod, "propValues", function() {
                        var e = t.shape,
                            n = {};
                        for (var r in e) {
                            var i = e[r]._zod;
                            if (i.values) {
                                null != n[r] || (n[r] = new Set);
                                var o = !0,
                                    a = !1,
                                    s = void 0;
                                try {
                                    for (var l, u, c = i.values[Symbol.iterator](); !(o = (u = c.next()).done); o = !0) {
                                        var d = u.value;
                                        n[r].add(d)
                                    }
                                } catch (e) {
                                    a = !0, s = e
                                } finally {
                                    try {
                                        o || null == c.return || c.return()
                                    } finally {
                                        if (a) throw s
                                    }
                                }
                            }
                        }
                        return n
                    });
                    var a = t.catchall;
                    e._zod.parse = function(t, r) {
                        null != n || (n = o.value);
                        var i = t.value;
                        if (!((void 0 === (f = i) ? "undefined" : (0, tE._)(f)) === "object" && null !== f && !Array.isArray(f))) return t.issues.push({
                            expected: "object",
                            code: "invalid_type",
                            input: i,
                            inst: e
                        }), t;
                        t.value = {};
                        var s = [],
                            l = n.shape,
                            u = !0,
                            c = !1,
                            d = void 0;
                        try {
                            for (var f, h, p = n.keys[Symbol.iterator](); !(u = (h = p.next()).done); u = !0) ! function() {
                                var e = h.value,
                                    n = l[e]._zod.run({
                                        value: i[e],
                                        issues: []
                                    }, r);
                                (0, to._)(n, Promise) ? s.push(n.then(function(n) {
                                    return lq(n, t, e, i)
                                })): lq(n, t, e, i)
                            }()
                        } catch (e) {
                            c = !0, d = e
                        } finally {
                            try {
                                u || null == p.return || p.return()
                            } finally {
                                if (c) throw d
                            }
                        }
                        return a ? function(e, t, n, r, i, o) {
                            var a = [],
                                s = i.keySet,
                                l = i.catchall._zod,
                                u = l.def.type,
                                c = !0,
                                d = !1,
                                f = void 0;
                            try {
                                for (var h, p = Object.keys(t)[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) ! function() {
                                    var i = h.value;
                                    if (!s.has(i)) {
                                        if ("never" === u) return a.push(i);
                                        var o = l.run({
                                            value: t[i],
                                            issues: []
                                        }, r);
                                        (0, to._)(o, Promise) ? e.push(o.then(function(e) {
                                            return lq(e, n, i, t)
                                        })): lq(o, n, i, t)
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
                            return (a.length && n.issues.push({
                                code: "unrecognized_keys",
                                keys: a,
                                input: t,
                                inst: o
                            }), e.length) ? Promise.all(e).then(function() {
                                return n
                            }) : n
                        }(s, i, t, r, o.value, e) : s.length ? Promise.all(s).then(function() {
                            return t
                        }) : t
                    }
                }),
                lZ = ly("$ZodLiteral", function(e, t) {
                    if (lG.init(e, t), 0 === t.values.length) throw Error("Cannot create literal schema with no valid values");
                    e._zod.values = new Set(t.values), e._zod.pattern = new RegExp("^(".concat(t.values.map(function(e) {
                        return "string" == typeof e ? lA(e) : e ? lA(e.toString()) : String(e)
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

            function lY(e, t) {
                return e.issues.length && void 0 === t ? {
                    issues: [],
                    value: void 0
                } : e
            }
            var l$ = ly("$ZodOptional", function(e, t) {
                    lG.init(e, t), e._zod.optin = "optional", e._zod.optout = "optional", lC(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(i(t.innerType._zod.values).concat([void 0])) : void 0
                    }), lC(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(lI(e.source), ")?$")) : void 0
                    }), e._zod.parse = function(e, n) {
                        if ("optional" === t.innerType._zod.optin) {
                            var r = t.innerType._zod.run(e, n);
                            return (0, to._)(r, Promise) ? r.then(function(t) {
                                return lY(t, e.value)
                            }) : lY(r, e.value)
                        }
                        return void 0 === e.value ? e : t.innerType._zod.run(e, n)
                    }
                }),
                lQ = ly("$ZodNullable", function(e, t) {
                    lG.init(e, t), lC(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), lC(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), lC(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(lI(e.source), "|null)$")) : void 0
                    }), lC(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(i(t.innerType._zod.values).concat([null])) : void 0
                    }), e._zod.parse = function(e, n) {
                        return null === e.value ? e : t.innerType._zod.run(e, n)
                    }
                });
            Symbol("ZodOutput"), Symbol("ZodInput");
            var lJ = ly("ZodMiniType", function(e, t) {
                    if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
                    lG.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                        return lB(e, t, n, {
                            callee: e.parse
                        })
                    }, e.safeParse = function(t, n) {
                        return lF(e, t, n)
                    }, e.parseAsync = function(t, n) {
                        return nk(function() {
                            return nM(this, function(r) {
                                return [2, lj(e, t, n, {
                                    callee: e.parseAsync
                                })]
                            })
                        })()
                    }, e.safeParseAsync = function(t, n) {
                        return nk(function() {
                            return nM(this, function(r) {
                                return [2, lH(e, t, n)]
                            })
                        })()
                    }, e.check = function() {
                        for (var n, r = arguments.length, o = Array(r), a = 0; a < r; a++) o[a] = arguments[a];
                        return e.clone(tw(tf({}, t), {
                            checks: i(null != (n = t.checks) ? n : []).concat(i(o.map(function(e) {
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
                l0 = ly("ZodMiniString", function(e, t) {
                    lV.init(e, t), lJ.init(e, t)
                });

            function l1(e) {
                return new l0(tf({
                    type: "string"
                }, l_(e)))
            }
            var l2 = ly("ZodMiniArray", function(e, t) {
                    lK.init(e, t), lJ.init(e, t)
                }),
                l5 = ly("ZodMiniObject", function(e, t) {
                    lX.init(e, t), lJ.init(e, t), lC(e, "shape", function() {
                        return t.shape
                    })
                });

            function l3(e, t) {
                return new l5(tf({
                    type: "object",
                    shape: null != e ? e : {}
                }, l_(t)))
            }
            var l4 = ly("ZodMiniLiteral", function(e, t) {
                    lZ.init(e, t), lJ.init(e, t)
                }),
                l6 = ly("ZodMiniOptional", function(e, t) {
                    l$.init(e, t), lJ.init(e, t)
                }),
                l8 = ly("ZodMiniNullable", function(e, t) {
                    lQ.init(e, t), lJ.init(e, t)
                }),
                l9 = function() {
                    var e, t;
                    return {
                        promise: new Promise(function(n, r) {
                            e = n, t = r
                        }),
                        resolve: e,
                        reject: t
                    }
                },
                l7 = "150x150",
                ue = "webp",
                ut = function(e) {
                    var t, n, r, i;
                    return "".concat(e.type, ":").concat(e.targetId, ":").concat(null != (t = e.size) ? t : l7, ":").concat(null != (n = e.format) ? n : ue, ":").concat(null != (r = e.version) ? r : "", ":").concat(null != (i = e.headShape) ? i : "", ":").concat(e.includeBackground ? "bg" : "", ":").concat(e.includeProfileFrame ? "frame" : "")
                },
                un = l3({
                    data: (Q = l3({
                        requestId: l1(),
                        state: new l4(tf({
                            type: "literal",
                            values: Array.isArray($ = ["Completed", "Pending", "Blocked", "Error", "InReview"]) ? $ : [$]
                        }, l_(void 0))),
                        imageUrl: new l6({
                            type: "optional",
                            innerType: new l8({
                                type: "nullable",
                                innerType: l1()
                            })
                        })
                    }), new l2(tf({
                        type: "array",
                        element: Q
                    }, l_(void 0))))
                }),
                ur = function(e, t) {
                    var n = new Map;
                    return e.data.forEach(function(e) {
                        var r = e.requestId,
                            i = e.state,
                            o = e.imageUrl;
                        "Completed" === i ? n.set(r, null != o ? {
                            state: i,
                            imageUrl: o,
                            transportRetries: t
                        } : {
                            state: "Error",
                            transportRetries: t
                        }) : n.set(r, null != o ? {
                            state: i,
                            imageUrl: o,
                            transportRetries: t
                        } : {
                            state: i,
                            transportRetries: t
                        })
                    }), n
                },
                ui = (J = {
                    delay: 50,
                    maxSize: 100
                }, ee = function(e) {
                    return nk(function() {
                        var t, n, r;
                        return nM(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = tm.Url.parse(tp().thumbnailsApi).getOrThrow().withPath("/v1/batch"), n = e.map(function(e) {
                                        var t, n;
                                        return tf({
                                            requestId: ut(e),
                                            type: e.type,
                                            targetId: e.targetId,
                                            size: null != (t = e.size) ? t : l7,
                                            format: null != (n = e.format) ? n : ue
                                        }, null != e.version ? {
                                            version: e.version
                                        } : {}, e.headShape ? {
                                            headShape: e.headShape
                                        } : {}, e.includeBackground ? {
                                            includeBackground: !0
                                        } : {}, e.includeProfileFrame && "AvatarHeadShot" === e.type ? {
                                            includeProfileFrame: !0
                                        } : {})
                                    }), r = 0, [4, tv.post(t, n, un, {
                                        credentials: "include",
                                        headers: {
                                            Accept: "application/json"
                                        },
                                        retry: function(e, t) {
                                            var n = tv.defaultBrowserRetryDelay(e, t);
                                            return Number.isNaN(n) || (r += 1), n
                                        }
                                    })];
                                case 1:
                                    return [2, ur(i.sent().getOrThrow(), r)]
                            }
                        })
                    })()
                }, et = function(e, t) {
                    var n;
                    return null != (n = e.get(ut(t))) ? n : {
                        state: "Error"
                    }
                }, c = J, d = ee, h = c.delay, p = c.maxSize, v = [], m = l9(), g = function() {
                    var e = m.resolve,
                        t = m.reject,
                        n = v;
                    v = [], m = l9(), d(n).then(e).catch(t)
                }, en = function(e) {
                    0 === v.length && (f = setTimeout(g, h)), v.push(e);
                    var t = m.promise;
                    return null != p && v.length >= p && (clearTimeout(f), g()), t
                }, function(e) {
                    return en(e).then(function(t) {
                        return et(t, e)
                    })
                }),
                uo = new Set(["GameIcon", "GameThumbnail"]),
                ua = function(e) {
                    var t = e.type,
                        n = e.format;
                    return nk(function() {
                        var e;
                        return nM(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    if ("webp" !== (e = uo.has(t) ? "webp" : null != n ? n : ue)) return [2, e];
                                    return [4, (null != e3 || (e3 = new Promise(function(e) {
                                        if (void 0 === rS) return void e(!0);
                                        var t = new rS.Image;
                                        t.onload = function() {
                                            e(t.width > 0 && t.height > 0)
                                        }, t.onerror = function() {
                                            e(!1)
                                        }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
                                    })), e3)];
                                case 1:
                                    return [2, r.sent() ? "webp" : "png"]
                            }
                        })
                    })()
                },
                us = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                };
            n(848);
            var ul = function() {
                    function e(t) {
                        tT(this, e), td(this, "value", void 0), this.value = t
                    }
                    return tR(e, [{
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
                            return uc.fromResult(this.cast())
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
                uu = function() {
                    function e(t) {
                        tT(this, e), td(this, "error", void 0), this.error = t
                    }
                    return tR(e, [{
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
                            return uc.fromResult(this.cast())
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
            (e4 || (e4 = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new ul(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var uc = function() {
                function e(t) {
                    tT(this, e), td(this, "promise", void 0), this.promise = t
                }
                return tR(e, [{
                    key: "map",
                    value: function(t) {
                        return new e(this.promise.then(function(e) {
                            return nk(function() {
                                var n, r;
                                return nM(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            if (!e.isOk()) return [3, 2];
                                            return r = ul.bind, [4, t(e.value)];
                                        case 1:
                                            return n = new(r.apply(ul, [void 0, i.sent()])), [3, 3];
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
                            return nk(function() {
                                var n, r;
                                return nM(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            if (!e.isErr()) return [3, 2];
                                            return r = uu.bind, [4, t(e.error)];
                                        case 1:
                                            return n = new(r.apply(uu, [void 0, i.sent()])), [3, 3];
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
                            return (0, to._)(r, e) ? r.promise : r
                        }))
                    }
                }, {
                    key: "orElse",
                    value: function(t) {
                        return new e(this.promise.then(function(n) {
                            if (n.isOk()) return n.cast();
                            var r = t(n.error);
                            return (0, to._)(r, e) ? r.promise : r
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
                            return new ul(e)
                        }).catch(function(e) {
                            return new uu(n(e))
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
                        return (0, to._)(t, e) ? t : (0, to._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                    }
                }, {
                    key: "fn",
                    value: function(t) {
                        return function() {
                            for (var n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                            return e.fromPromiseResult(t.apply(void 0, i(r)))
                        }
                    }
                }, {
                    key: "all",
                    value: function(t) {
                        return new e(Promise.all(t).then(e4.all))
                    }
                }]), e
            }();
            t_(Error);
            var ud = function(e) {
                    function t(e) {
                        var n;
                        return tT(this, t), td(n = tI(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return tA(t, e), t
                }(t_(Error)),
                uf = function(e, t) {
                    try {
                        var n;
                        return n = JSON.stringify(e, void 0, t), new ul(n)
                    } catch (e) {
                        return new uu(new ud(e))
                    }
                },
                uh = function() {
                    if (void 0 === rE) return {
                        batchSize: 100,
                        waitMs: 1e3
                    };
                    var e, t, n, r, i, o = rE.getElementsByName("performance")[0],
                        a = us(null != (e = null == o ? void 0 : o.getAttribute("data-ui-performance-metrics-batch-size")) ? e : ""),
                        s = tl((null != (t = null == o ? void 0 : o.getAttribute("data-ui-performance-metrics-batch-wait-time")) ? t : "").split(":"), 3),
                        l = s[0],
                        u = s[1],
                        c = s[2],
                        d = ((null != (n = us(null != l ? l : "")) ? n : 0) * 3600 + (null != (r = us(null != u ? u : "")) ? r : 0) * 60 + (null != (i = us(null != c ? c : "")) ? i : 0)) * 1e3;
                    return {
                        batchSize: null != a ? a : 100,
                        waitMs: 0 === d ? 1e3 : d
                    }
                },
                up = [],
                uv = !1,
                um = function() {
                    if (uv = !1, 0 !== up.length) {
                        var e = up;
                        up = [];
                        try {
                            tv.postUntyped(tm.Url.parse("".concat(tp().beaconApi, "/v1/measurements")).getOrThrow(), e, {
                                credentials: "include",
                                keepalive: !0,
                                signal: AbortSignal.timeout(3e3)
                            })
                        } catch (e) {}
                    }
                },
                ug = function() {
                    var e, t = null == rE ? void 0 : rE.getElementsByName("thumbnail-meta-data")[0],
                        n = void 0 === t ? 10 : us(null != (e = t.dataset.thumbnailMetricsSampleSize) ? e : "");
                    return null !== n && Math.floor(100 * Math.random()) <= n
                },
                uy = function(e) {
                    return "".concat("AvatarHeadShot" === e ? "AvatarHeadshot" : e, "_2d")
                },
                ub = function(e, t) {
                    var n = uf(t);
                    up.push({
                        metricName: e,
                        jsonData: n.isOk() ? n.value : "{}"
                    });
                    var r = uh(),
                        i = r.batchSize,
                        o = r.waitMs;
                    up.length >= i ? um() : uv || (uv = !0, setTimeout(um, o))
                },
                uw = function(e) {
                    var t, n = e.targetId,
                        r = e.type,
                        i = e.size,
                        o = e.format,
                        a = e.version,
                        s = e.headShape,
                        l = e.includeBackground,
                        u = e.includeProfileFrame,
                        c = e.altName,
                        d = e.imgClassName,
                        f = e.containerClassName,
                        h = e.onLoad,
                        p = (0, tu.useRef)(Date.now()),
                        v = (0, tu.useRef)(0),
                        m = (0, tu.useRef)(!1),
                        g = (0, tu.useRef)(!1),
                        y = null != l ? l : (null == r ? void 0 : r.toLowerCase()) === "avatarheadshot",
                        b = (0, tn.useQuery)({
                            queryKey: ["thumbnail-2d", r, n, i, o, a, s, y, u],
                            staleTime: 1 / 0,
                            retry: lg,
                            queryFn: function() {
                                return nk(function() {
                                    var e, t;
                                    return nM(this, function(l) {
                                        switch (l.label) {
                                            case 0:
                                                var c;
                                                return [4, (c = {
                                                    type: r,
                                                    targetId: n,
                                                    size: i,
                                                    format: o,
                                                    version: a,
                                                    headShape: s,
                                                    includeBackground: y,
                                                    includeProfileFrame: u
                                                }, nk(function() {
                                                    var e, t;
                                                    return nM(this, function(n) {
                                                        switch (n.label) {
                                                            case 0:
                                                                return e = [tf({}, c)], t = {}, [4, ua(c)];
                                                            case 1:
                                                                return [2, ui.apply(void 0, [tw.apply(void 0, e.concat([(t.format = n.sent(), t)]))])]
                                                        }
                                                    })
                                                })())];
                                            case 1:
                                                if (t = l.sent(), v.current += null != (e = t.transportRetries) ? e : 0, "Pending" === t.state) throw v.current += 1, lm;
                                                return ug() && ub("ThumbnailStatusCountWebapp", {
                                                    Status: t.state,
                                                    ThumbnailType: uy(r)
                                                }), [2, t]
                                        }
                                    })
                                })()
                            }
                        }),
                        w = b.data,
                        x = b.isError,
                        S = b.error,
                        E = b.isPending,
                        I = b.isLoading;
                    (0, tu.useEffect)(function() {
                        p.current = Date.now(), v.current = 0, m.current = !1, g.current = !1
                    }, [r, n, i, o, a, s, y, u]), (0, tu.useEffect)(function() {
                        !m.current && x && S === lm && (m.current = !0, ug() && ub("ThumbnailTimeoutWebapp", {
                            ThumbnailType: uy(r)
                        }))
                    }, [x, S, r]);
                    var T = null != (t = null == w ? void 0 : w.imageUrl) ? t : null,
                        C = (null == w ? void 0 : w.state) === "Blocked" ? "icon-blocked" : (null == w ? void 0 : w.state) === "InReview" ? "icon-in-review" : (null == w ? void 0 : w.state) === "Error" ? "icon-broken" : x ? S === lm ? "icon-pending" : "icon-broken" : "",
                        P = null != E ? E : I,
                        A = ["thumbnail-2d-container float-left overflow-hidden", void 0 === f ? "" : f, C, P && "thumbnail-2d-loading"].filter(Boolean).join(" ");
                    return (0, e9.jsxs)("span", {
                        className: A,
                        children: [P && (0, e9.jsx)(lv, {
                            className: "thumbnail-2d-skeleton",
                            variant: "Rectangle",
                            width: "100%",
                            height: "100%"
                        }), null != T && "" !== T && (0, e9.jsx)("img", {
                            className: ["size-full", void 0 === d ? "" : d].filter(Boolean).join(" "),
                            src: T,
                            alt: void 0 === c ? "" : c,
                            onLoad: function() {
                                if (!g.current && (null == w ? void 0 : w.state) === "Completed") {
                                    g.current = !0;
                                    var e = uy(r),
                                        t = v.current;
                                    ub("ThumbnailLoadDurationWebapp", {
                                        Status: "Success",
                                        ThumbnailType: e,
                                        Value: String(Date.now() - p.current)
                                    }), ub(0 === t ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === t ? {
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
                ux = function(e, t, n) {
                    var r = sO();
                    return (0, tu.useCallback)(function(o, a) {
                        var s, l = ic(n),
                            u = tf((td(s = {}, r0.UniverseId, e.toString()), td(s, r0.SortId, t), td(s, r0.ActionType, o), td(s, r0.HiddenReason, a), s), l && td({}, l, r)),
                            c = r6.gameTileHiddenAction(u, n);
                        rO.sendEvent.apply(void 0, i(c))
                    }, [e, t, n, r])
                },
                uS = window.PropTypes,
                uE = n.n(uS),
                uI = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                uT = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                uC = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        o = tG(e, ["variant", "size", "isCircular", "className"]);
                    return tc().createElement("button", tf({
                        type: "button",
                        className: iX("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", s3, uT[t], uI[n], r && "radius-circle", i)
                    }, o), tc().createElement(s4, null), tc().createElement(s7, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function uP(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function uA(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                    n = [],
                    r = function() {
                        var t = n.map(function(e) {
                            return tu.createContext(e)
                        });
                        return function(n) {
                            var r = (null == n ? void 0 : n[e]) || t;
                            return tu.useMemo(function() {
                                return td({}, "__scope".concat(e), tw(tf({}, n), td({}, e, r)))
                            }, [n, r])
                        }
                    };
                return r.scopeName = e, [function(t, r) {
                    var o = tu.createContext(r),
                        a = n.length;
                    n = i(n).concat([r]);
                    var s = function(t) {
                        var n, r = t.scope,
                            i = t.children,
                            s = tG(t, ["scope", "children"]),
                            l = (null == r || null == (n = r[e]) ? void 0 : n[a]) || o,
                            u = tu.useMemo(function() {
                                return s
                            }, Object.values(s));
                        return (0, e9.jsx)(l.Provider, {
                            value: u,
                            children: i
                        })
                    };
                    return s.displayName = t + "Provider", [s, function(n, i) {
                        var s, l = (null == i || null == (s = i[e]) ? void 0 : s[a]) || o,
                            u = tu.useContext(l);
                        if (u) return u;
                        if (void 0 !== r) return r;
                        throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                    }]
                }, u_.apply(void 0, [r].concat(i(t)))]
            }

            function u_() {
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
                            return tf({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return tu.useMemo(function() {
                            return td({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var uN = (null == (e6 = globalThis) ? void 0 : e6.document) ? tu.useLayoutEffect : function() {},
                uR = tu[" useId ".trim().toString()] || function() {},
                uO = 0;

            function uk(e) {
                var t = tl(tu.useState(uR()), 2),
                    n = t[0],
                    r = t[1];
                return uN(function() {
                    e || r(function(e) {
                        return null != e ? e : String(uO++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function uM(e) {
                var t = tu.useRef(e);
                return tu.useEffect(function() {
                    t.current = e
                }), tu.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), o = 0; o < n; o++) r[o] = arguments[o];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(i(r)))
                    }
                }, [])
            }

            function uL(e) {
                var t, n, r, i, o, a, s, l = e.prop,
                    u = e.defaultProp,
                    c = e.onChange,
                    d = void 0 === c ? function() {} : c,
                    f = tl((n = (t = {
                        defaultProp: u,
                        onChange: d
                    }).defaultProp, r = t.onChange, o = tl(i = tu.useState(n), 1)[0], a = tu.useRef(o), s = uM(r), tu.useEffect(function() {
                        a.current !== o && (s(o), a.current = o)
                    }, [o, a, s]), i), 2),
                    h = f[0],
                    p = f[1],
                    v = void 0 !== l,
                    m = v ? l : h,
                    g = uM(d);
                return [m, tu.useCallback(function(e) {
                    if (v) {
                        var t = "function" == typeof e ? e(l) : e;
                        t !== l && g(t)
                    } else p(e)
                }, [v, l, p, g])]
            }
            var uD = window.RadixUI["react-focus-scope"];

            function uB(e) {
                var t, n, r = (t = e, (n = tu.forwardRef(function(e, t) {
                        var n = e.children,
                            r = tG(e, ["children"]);
                        if (tu.isValidElement(n)) {
                            var o, a, s, l, u, c = (u = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (u = (l = null == (s = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : s.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                d = function(e, t) {
                                    var n = tf({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            a.apply(void 0, i(t)), o.apply(void 0, i(t))
                                        } : o && (n[r] = o) : "style" === r ? n[r] = tf({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                    }(r);
                                    return tf({}, e, n)
                                }(r, n.props);
                            return n.type !== tu.Fragment && (d.ref = t ? lt(t, c) : c), tu.cloneElement(n, d)
                        }
                        return tu.Children.count(n) > 1 ? tu.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = tu.forwardRef(function(e, t) {
                        var n = e.children,
                            i = tG(e, ["children"]),
                            o = tu.Children.toArray(n),
                            a = o.find(uF);
                        if (a) {
                            var s = a.props.children,
                                l = o.map(function(e) {
                                    return e !== a ? e : tu.Children.count(s) > 1 ? tu.Children.only(null) : tu.isValidElement(s) ? s.props.children : null
                                });
                            return (0, e9.jsx)(r, tw(tf({}, i), {
                                ref: t,
                                children: tu.isValidElement(s) ? tu.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, e9.jsx)(r, tw(tf({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var uj = Symbol("radix.slottable");

            function uF(e) {
                return tu.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === uj
            }
            var uH = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = uB("Primitive.".concat(t)),
                        r = tu.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = tG(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, e9.jsx)(a, tw(tf({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), tw(tf({}, e), td({}, t, r))
                }, {}),
                uU = tu.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        o = tG(e, ["container"]),
                        a = tl(tu.useState(!1), 2),
                        s = a[0],
                        l = a[1];
                    uN(function() {
                        return l(!0)
                    }, []);
                    var u = i || s && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return u ? ao().createPortal((0, e9.jsx)(uH.div, tw(tf({}, o), {
                        ref: t
                    })), u) : null
                });
            uU.displayName = "Portal";
            var uz = function(e) {
                var t, n, r, i, o, a, s, l, u, c, d, f, h, p, v, m, g, y = e.present,
                    b = e.children,
                    w = (t = y, o = (i = tl(tu.useState(), 2))[0], a = i[1], s = tu.useRef({}), l = tu.useRef(t), u = tu.useRef("none"), d = (c = tl((n = t ? "mounted" : "unmounted", r = {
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
                    }, tu.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], tu.useEffect(function() {
                        var e = uG(s.current);
                        u.current = "mounted" === d ? e : "none"
                    }, [d]), uN(function() {
                        var e = s.current,
                            n = l.current;
                        if (n !== t) {
                            var r = u.current,
                                i = uG(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), l.current = t
                        }
                    }, [t, f]), uN(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = uG(s.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !l.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (u.current = uG(s.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: tu.useCallback(function(e) {
                            e && (s.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    x = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : tu.Children.only(b),
                    S = ln(w.ref, (g = (m = null == (p = Object.getOwnPropertyDescriptor((h = x).props, "ref")) ? void 0 : p.get) && "isReactWarning" in m && m.isReactWarning) ? h.ref : (g = (m = null == (v = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : v.get) && "isReactWarning" in m && m.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || w.isPresent ? tu.cloneElement(x, {
                    ref: S
                }) : null
            };

            function uG(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            uz.displayName = "Presence";
            var uV = window.RadixUI["react-focus-guards"],
                uW = function() {
                    return (uW = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function uK(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var uq = "right-scroll-bar-position",
                uX = "width-before-scroll-bar";

            function uZ(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var uY = "u" > typeof window ? tu.useLayoutEffect : tu.useEffect,
                u$ = new WeakMap,
                uQ = (void 0 === er && (er = {}), (void 0 === ei && (ei = function(e) {
                    return e
                }), eo = [], ea = !1, es = {
                    read: function() {
                        if (ea) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return eo.length ? eo[eo.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = ei(e, ea);
                        return eo.push(t),
                            function() {
                                eo = eo.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (ea = !0; eo.length;) {
                            var t = eo;
                            eo = [], t.forEach(e)
                        }
                        eo = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return eo
                            }
                        }
                    },
                    assignMedium: function(e) {
                        ea = !0;
                        var t = [];
                        if (eo.length) {
                            var n = eo;
                            eo = [], n.forEach(e), t = eo
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), eo = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), eo
                            }
                        }
                    }
                }).options = uW({
                    async: !0,
                    ssr: !1
                }, er), es),
                uJ = function() {},
                u0 = tu.forwardRef(function(e, t) {
                    var n, r, i, o, a = tu.useRef(null),
                        s = tu.useState({
                            onScrollCapture: uJ,
                            onWheelCapture: uJ,
                            onTouchMoveCapture: uJ
                        }),
                        l = s[0],
                        u = s[1],
                        c = e.forwardProps,
                        d = e.children,
                        f = e.className,
                        h = e.removeScrollBar,
                        p = e.enabled,
                        v = e.shards,
                        m = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        w = e.allowPinchZoom,
                        x = e.as,
                        S = e.gapMode,
                        E = uK(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        I = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return uZ(t, e)
                            })
                        }, (i = (0, tu.useState)(function() {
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
                        })[0]).callback = r, o = i.facade, uY(function() {
                            var e = u$.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || uZ(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || uZ(e, i)
                                })
                            }
                            u$.set(o, n)
                        }, [n]), o),
                        T = uW(uW({}, E), l);
                    return tu.createElement(tu.Fragment, null, p && tu.createElement(m, {
                        sideCar: uQ,
                        removeScrollBar: h,
                        shards: v,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: u,
                        allowPinchZoom: !!w,
                        lockRef: a,
                        gapMode: S
                    }), c ? tu.cloneElement(tu.Children.only(d), uW(uW({}, T), {
                        ref: I
                    })) : tu.createElement(void 0 === x ? "div" : x, uW({}, T, {
                        className: f,
                        ref: I
                    }), d))
                });
            u0.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, u0.classNames = {
                fullWidth: uX,
                zeroRight: uq
            };
            var u1 = function(e) {
                var t = e.sideCar,
                    n = uK(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return tu.createElement(r, uW({}, n))
            };
            u1.isSideCarExport = !0;
            var u2 = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = e8 || n.nc;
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
                u5 = function() {
                    var e = u2();
                    return function(t, n) {
                        tu.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                u3 = function() {
                    var e = u5();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                u4 = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                u6 = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                u8 = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [u6(n), u6(r), u6(i)]
                },
                u9 = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return u4;
                    var t = u8(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                u7 = u3(),
                ce = "data-scroll-locked",
                ct = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        s = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(s, "px ").concat(r, ";\n  }\n  body[").concat(ce, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(s, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(s, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(uq, " {\n    right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(uX, " {\n    margin-right: ").concat(s, "px ").concat(r, ";\n  }\n  \n  .").concat(uq, " .").concat(uq, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(uX, " .").concat(uX, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(ce, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(s, "px;\n  }\n")
                },
                cn = function() {
                    var e = parseInt(document.body.getAttribute(ce) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                cr = function() {
                    tu.useEffect(function() {
                        return document.body.setAttribute(ce, (cn() + 1).toString()),
                            function() {
                                var e = cn() - 1;
                                e <= 0 ? document.body.removeAttribute(ce) : document.body.setAttribute(ce, e.toString())
                            }
                    }, [])
                },
                ci = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    cr();
                    var o = tu.useMemo(function() {
                        return u9(i)
                    }, [i]);
                    return tu.createElement(u7, {
                        styles: ct(o, !t, i, n ? "" : "!important")
                    })
                },
                co = !1;
            if ("u" > typeof window) try {
                var ca = Object.defineProperty({}, "passive", {
                    get: function() {
                        return co = !0, !0
                    }
                });
                window.addEventListener("test", ca, ca), window.removeEventListener("test", ca, ca)
            } catch (e) {
                co = !1
            }
            var cs = !!co && {
                    passive: !1
                },
                cl = function(e, t) {
                    if (!(0, to._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                cu = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, to._)(r, ShadowRoot) && (r = r.host), cc(e, r)) {
                            var i = cd(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                cc = function(e, t) {
                    return "v" === e ? cl(t, "overflowY") : cl(t, "overflowX")
                },
                cd = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                cf = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        s = a * r,
                        l = n.target,
                        u = t.contains(l),
                        c = !1,
                        d = s > 0,
                        f = 0,
                        h = 0;
                    do {
                        if (!l) break;
                        var p = cd(e, l),
                            v = p[0],
                            m = p[1] - p[2] - a * v;
                        (v || m) && cc(e, l) && (f += m, h += v);
                        var g = l.parentNode;
                        l = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!u && l !== document.body || u && (t.contains(l) || t === l));
                    return d && (i && 1 > Math.abs(f) || !i && s > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -s > h) && (c = !0), c
                },
                ch = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                cp = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                cv = function(e) {
                    return e && "current" in e ? e.current : e
                },
                cm = 0,
                cg = [],
                cy = (el = function(e) {
                    var t = tu.useRef([]),
                        n = tu.useRef([0, 0]),
                        r = tu.useRef(),
                        i = tu.useState(cm++)[0],
                        o = tu.useState(u3)[0],
                        a = tu.useRef(e);
                    tu.useEffect(function() {
                        a.current = e
                    }, [e]), tu.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(cv), !0).filter(Boolean);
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
                    var s = tu.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = ch(e),
                                s = n.current,
                                l = "deltaX" in e ? e.deltaX : s[0] - o[0],
                                u = "deltaY" in e ? e.deltaY : s[1] - o[1],
                                c = e.target,
                                d = Math.abs(l) > Math.abs(u) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === c.type) return !1;
                            var f = cu(d, c);
                            if (!f) return !0;
                            if (f ? i = d : (i = "v" === d ? "h" : "v", f = cu(d, c)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (l || u) && (r.current = i), !i) return !0;
                            var h = r.current || i;
                            return cf(h, t, e, "h" === h ? l : u, !0)
                        }, []),
                        l = tu.useCallback(function(e) {
                            if (cg.length && cg[cg.length - 1] === o) {
                                var n = "deltaY" in e ? cp(e) : ch(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(cv).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? s(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        u = tu.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, to._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        c = tu.useCallback(function(e) {
                            n.current = ch(e), r.current = void 0
                        }, []),
                        d = tu.useCallback(function(t) {
                            u(t.type, cp(t), t.target, s(t, e.lockRef.current))
                        }, []),
                        f = tu.useCallback(function(t) {
                            u(t.type, ch(t), t.target, s(t, e.lockRef.current))
                        }, []);
                    tu.useEffect(function() {
                        return cg.push(o), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", l, cs), document.addEventListener("touchmove", l, cs), document.addEventListener("touchstart", c, cs),
                            function() {
                                cg = cg.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", l, cs), document.removeEventListener("touchmove", l, cs), document.removeEventListener("touchstart", c, cs)
                            }
                    }, []);
                    var h = e.removeScrollBar,
                        p = e.inert;
                    return tu.createElement(tu.Fragment, null, p ? tu.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, h ? tu.createElement(ci, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, uQ.useMedium(el), u1),
                cb = tu.forwardRef(function(e, t) {
                    return tu.createElement(u0, uW({}, e, {
                        ref: t,
                        sideCar: cy
                    }))
                });
            cb.classNames = u0.classNames;
            var cw = new WeakMap,
                cx = new WeakMap,
                cS = {},
                cE = 0,
                cI = function(e) {
                    return e && (e.host || cI(e.parentNode))
                },
                cT = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = cI(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    cS[n] || (cS[n] = new WeakMap);
                    var o = cS[n],
                        a = [],
                        s = new Set,
                        l = new Set(i),
                        u = function(e) {
                            !e || s.has(e) || (s.add(e), u(e.parentNode))
                        };
                    i.forEach(u);
                    var c = function(e) {
                        !e || l.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (s.has(e)) c(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    l = (cw.get(e) || 0) + 1,
                                    u = (o.get(e) || 0) + 1;
                                cw.set(e, l), o.set(e, u), a.push(e), 1 === l && i && cx.set(e, !0), 1 === u && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return c(t), s.clear(), cE++,
                        function() {
                            a.forEach(function(e) {
                                var t = cw.get(e) - 1,
                                    i = o.get(e) - 1;
                                cw.set(e, t), o.set(e, i), t || (cx.has(e) || e.removeAttribute(r), cx.delete(e)), i || e.removeAttribute(n)
                            }), --cE || (cw = new WeakMap, cw = new WeakMap, cx = new WeakMap, cS = {})
                        }
                },
                cC = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), cT(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                cP = "Dialog",
                cA = tl(uA(cP), 2),
                c_ = cA[0];
            cA[1];
            var cN = tl(c_(cP), 2),
                cR = cN[0],
                cO = cN[1],
                ck = function(e) {
                    var t = e.__scopeDialog,
                        n = e.children,
                        r = e.open,
                        i = e.defaultOpen,
                        o = e.onOpenChange,
                        a = e.modal,
                        s = tu.useRef(null),
                        l = tu.useRef(null),
                        u = tl(uL({
                            prop: r,
                            defaultProp: i,
                            onChange: o
                        }), 2),
                        c = u[0],
                        d = u[1];
                    return (0, e9.jsx)(cR, {
                        scope: t,
                        triggerRef: s,
                        contentRef: l,
                        contentId: uk(),
                        titleId: uk(),
                        descriptionId: uk(),
                        open: void 0 !== c && c,
                        onOpenChange: d,
                        onOpenToggle: tu.useCallback(function() {
                            return d(function(e) {
                                return !e
                            })
                        }, [d]),
                        modal: void 0 === a || a,
                        children: n
                    })
                };
            ck.displayName = cP;
            var cM = "DialogTrigger";
            tu.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = tG(e, ["__scopeDialog"]),
                    i = cO(cM, n),
                    o = ln(t, i.triggerRef);
                return (0, e9.jsx)(uH.button, tw(tf({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": c0(i.open)
                }, r), {
                    ref: o,
                    onClick: uP(e.onClick, i.onOpenToggle)
                }))
            }).displayName = cM;
            var cL = "DialogPortal",
                cD = tl(c_(cL, {
                    forceMount: void 0
                }), 2),
                cB = cD[0],
                cj = cD[1],
                cF = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = cO(cL, t);
                    return (0, e9.jsx)(cB, {
                        scope: t,
                        forceMount: n,
                        children: tu.Children.map(r, function(e) {
                            return (0, e9.jsx)(uz, {
                                present: n || o.open,
                                children: (0, e9.jsx)(uU, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            cF.displayName = cL;
            var cH = "DialogOverlay",
                cU = tu.forwardRef(function(e, t) {
                    var n = cj(cH, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = tG(e, ["forceMount"]),
                        a = cO(cH, e.__scopeDialog);
                    return a.modal ? (0, e9.jsx)(uz, {
                        present: i || a.open,
                        children: (0, e9.jsx)(cG, tw(tf({}, o), {
                            ref: t
                        }))
                    }) : null
                });
            cU.displayName = cH;
            var cz = uB("DialogOverlay.RemoveScroll"),
                cG = tu.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tG(e, ["__scopeDialog"]),
                        i = cO(cH, n);
                    return (0, e9.jsx)(cb, {
                        as: cz,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, e9.jsx)(uH.div, tw(tf({
                            "data-state": c0(i.open)
                        }, r), {
                            ref: t,
                            style: tf({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                cV = "DialogContent",
                cW = tu.forwardRef(function(e, t) {
                    var n = cj(cV, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = tG(e, ["forceMount"]),
                        a = cO(cV, e.__scopeDialog);
                    return (0, e9.jsx)(uz, {
                        present: i || a.open,
                        children: a.modal ? (0, e9.jsx)(cK, tw(tf({}, o), {
                            ref: t
                        })) : (0, e9.jsx)(cq, tw(tf({}, o), {
                            ref: t
                        }))
                    })
                });
            cW.displayName = cV;
            var cK = tu.forwardRef(function(e, t) {
                    var n = cO(cV, e.__scopeDialog),
                        r = tu.useRef(null),
                        i = ln(t, n.contentRef, r);
                    return tu.useEffect(function() {
                        var e = r.current;
                        if (e) return cC(e)
                    }, []), (0, e9.jsx)(cX, tw(tf({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: uP(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: uP(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: uP(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                cq = tu.forwardRef(function(e, t) {
                    var n = cO(cV, e.__scopeDialog),
                        r = tu.useRef(!1),
                        i = tu.useRef(!1);
                    return (0, e9.jsx)(cX, tw(tf({}, e), {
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
                cX = tu.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = tG(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        s = cO(cV, n),
                        l = tu.useRef(null),
                        u = ln(t, l);
                    return (0, uV.useFocusGuards)(), (0, e9.jsxs)(e9.Fragment, {
                        children: [(0, e9.jsx)(uD.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: o,
                            children: (0, e9.jsx)(i2.DismissableLayer, tw(tf({
                                role: "dialog",
                                id: s.contentId,
                                "aria-describedby": s.descriptionId,
                                "aria-labelledby": s.titleId,
                                "data-state": c0(s.open)
                            }, a), {
                                ref: u,
                                onDismiss: function() {
                                    return s.onOpenChange(!1)
                                }
                            }))
                        }), (0, e9.jsxs)(e9.Fragment, {
                            children: [(0, e9.jsx)(c3, {
                                titleId: s.titleId
                            }), (0, e9.jsx)(c4, {
                                contentRef: l,
                                descriptionId: s.descriptionId
                            })]
                        })]
                    })
                }),
                cZ = "DialogTitle",
                cY = tu.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tG(e, ["__scopeDialog"]),
                        i = cO(cZ, n);
                    return (0, e9.jsx)(uH.h2, tw(tf({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            cY.displayName = cZ;
            var c$ = "DialogDescription";
            tu.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = tG(e, ["__scopeDialog"]),
                    i = cO(c$, n);
                return (0, e9.jsx)(uH.p, tw(tf({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = c$;
            var cQ = "DialogClose",
                cJ = tu.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tG(e, ["__scopeDialog"]),
                        i = cO(cQ, n);
                    return (0, e9.jsx)(uH.button, tw(tf({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: uP(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function c0(e) {
                return e ? "open" : "closed"
            }
            cJ.displayName = cQ;
            var c1 = "DialogTitleWarning",
                c2 = tl((eu = {
                    contentName: cV,
                    titleName: cZ,
                    docsSlug: "dialog"
                }, ec = tu.createContext(eu), (ed = function(e) {
                    var t = e.children,
                        n = tG(e, ["children"]),
                        r = tu.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, e9.jsx)(ec.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = c1 + "Provider", [ed, function(e) {
                    var t = tu.useContext(ec);
                    if (t) return t;
                    if (void 0 !== eu) return eu;
                    throw Error("`".concat(e, "` must be used within `").concat(c1, "`"))
                }]), 2),
                c5 = (c2[0], c2[1]),
                c3 = function(e) {
                    var t = e.titleId,
                        n = c5(c1),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return tu.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                c4 = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = c5("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return tu.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                };

            function c6(e) {
                var t, n, r = (t = e, (n = tu.forwardRef(function(e, t) {
                        var n = e.children,
                            r = tG(e, ["children"]);
                        if (tu.isValidElement(n)) {
                            var o, a, s, l, u, c = (u = (l = null == (a = Object.getOwnPropertyDescriptor((o = n).props, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? o.ref : (u = (l = null == (s = Object.getOwnPropertyDescriptor(o, "ref")) ? void 0 : s.get) && "isReactWarning" in l && l.isReactWarning) ? o.props.ref : o.props.ref || o.ref,
                                d = function(e, t) {
                                    var n = tf({}, t);
                                    for (var r in t) ! function(r) {
                                        var o = e[r],
                                            a = t[r];
                                        /^on[A-Z]/.test(r) ? o && a ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            var r = a.apply(void 0, i(t));
                                            return o.apply(void 0, i(t)), r
                                        } : o && (n[r] = o) : "style" === r ? n[r] = tf({}, o, a) : "className" === r && (n[r] = [o, a].filter(Boolean).join(" "))
                                    }(r);
                                    return tf({}, e, n)
                                }(r, n.props);
                            return n.type !== tu.Fragment && (d.ref = t ? lt(t, c) : c), tu.cloneElement(n, d)
                        }
                        return tu.Children.count(n) > 1 ? tu.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    o = tu.forwardRef(function(e, t) {
                        var n = e.children,
                            i = tG(e, ["children"]),
                            o = tu.Children.toArray(n),
                            a = o.find(c9);
                        if (a) {
                            var s = a.props.children,
                                l = o.map(function(e) {
                                    return e !== a ? e : tu.Children.count(s) > 1 ? tu.Children.only(null) : tu.isValidElement(s) ? s.props.children : null
                                });
                            return (0, e9.jsx)(r, tw(tf({}, i), {
                                ref: t,
                                children: tu.isValidElement(s) ? tu.cloneElement(s, void 0, l) : null
                            }))
                        }
                        return (0, e9.jsx)(r, tw(tf({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return o.displayName = "".concat(e, ".Slot"), o
            }
            var c8 = Symbol("radix.slottable");

            function c9(e) {
                return tu.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === c8
            }
            var c7 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = c6("Primitive.".concat(t)),
                        r = tu.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = tG(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, e9.jsx)(a, tw(tf({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), tw(tf({}, e), td({}, t, r))
                }, {}),
                de = Object.freeze({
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
                dt = tu.forwardRef(function(e, t) {
                    return (0, e9.jsx)(c7.span, tw(tf({}, e), {
                        ref: t,
                        style: tf({}, de, e.style)
                    }))
                });
            dt.displayName = "VisuallyHidden";
            var dn = (0, tu.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                dr = function() {
                    var e = (0, tu.useContext)(dn);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                di = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                da = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                ds = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                dl = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        o = e.type,
                        a = void 0 === o ? "Default" : o,
                        s = e.isModal,
                        l = e.hasCloseAffordance,
                        u = e.closeLabel,
                        c = e.hasMarginTop,
                        d = void 0 === c || c,
                        f = e.hasMarginBottom,
                        h = void 0 === f || f,
                        p = e.hasDescription,
                        v = void 0 !== p && p,
                        m = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== m && m,
                        y = (0, tu.useMemo)(function() {
                            return {
                                size: i,
                                isModal: s,
                                type: a,
                                hasCloseAffordance: l,
                                closeLabel: u,
                                hasMarginTop: d,
                                hasMarginBottom: h,
                                hasDescription: v
                            }
                        }, [i, s, a, l, u, d, h, v]);
                    return (0, tu.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), tc().createElement(dn.Provider, {
                        value: y
                    }, tc().createElement(ck, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            dl.displayName = "Dialog";
            var du = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    o = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    s = tG(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    l = dr(),
                    u = l.size,
                    c = l.isModal,
                    d = l.hasCloseAffordance,
                    f = l.closeLabel,
                    h = l.hasDescription,
                    p = iX("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
                    v = iX("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return tc().createElement(cF, null, tc().createElement(cU, {
                    className: p,
                    style: o
                }, tc().createElement(cW, tf({
                    className: v,
                    "data-size": u,
                    style: r,
                    onOpenAutoFocus: a
                }, !h && {
                    "aria-describedby": void 0
                }, s), d && tc().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, tc().createElement(cJ, {
                    asChild: !0
                }, tc().createElement(uC, {
                    variant: "OverMedia",
                    size: u,
                    isCircular: !0,
                    "aria-label": f
                }))), t)))
            };
            du.displayName = "DialogContent";
            var dc = function(e) {
                var t = e.children,
                    n = e.className,
                    r = tG(e, ["children", "className"]),
                    i = dr(),
                    o = i.size,
                    a = i.hasMarginTop,
                    s = i.hasMarginBottom,
                    l = iX(di[o], a && da[o], s && ds[o], n);
                return tc().createElement("div", tf({
                    className: l
                }, r), t)
            };
            dc.displayName = "DialogBody";
            var dd = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = tG(e, ["children", "className", "hidden"]),
                    o = tc().createElement(cY, tf({
                        className: n
                    }, i), t);
                return r ? tc().createElement(dt, null, o) : o
            };
            dd.displayName = "DialogTitle";
            var df = {
                goToProfileInPlacesList: {
                    name: "goToProfileInPlacesList",
                    ctx: "click"
                },
                openModalFromGameTile: {
                    name: "openModalFromGameTile",
                    ctx: "click"
                },
                goToChatInPlacesList: {
                    name: "goToChatInPlacesList",
                    ctx: "click"
                },
                joinGameInPlacesList: {
                    name: "joinGameInPlacesList",
                    ctx: "click"
                },
                goToGameDetailInPlacesList: {
                    name: "goToGameDetailInPlacesList",
                    ctx: "click"
                },
                gamePlayIntentInPlacesList: {
                    ctx: "placesListInHomePage"
                }
            };

            function dh(e) {
                var t = e.game,
                    n = e.translate,
                    r = t.universeId,
                    i = t.name,
                    o = t.referralUrl,
                    a = t.isPlayable,
                    s = (0, e9.jsx)(uw, {
                        type: "GameIcon",
                        size: "150x150",
                        targetId: r,
                        imgClassName: "game-card-thumb",
                        format: "jpeg"
                    });
                return (0, e9.jsxs)("div", {
                    className: "player-interaction-game flex items-start",
                    children: [(0, e9.jsx)("a", {
                        href: o,
                        className: "game-card-link player-interaction-game-icon shrink-0",
                        children: s
                    }), (0, e9.jsxs)("div", {
                        className: "flex flex-col items-start gap-small grow min-width-0",
                        children: [(0, e9.jsx)("a", {
                            href: o,
                            className: "player-interaction-game-name content-emphasis text-truncate-end",
                            children: i
                        }), !a && (0, e9.jsx)(lh, {
                            as: "a",
                            href: o,
                            variant: "Standard",
                            size: "Small",
                            children: n("Action.ViewDetails")
                        })]
                    })]
                })
            }

            function dp(e) {
                var t = e.playerId,
                    n = e.altName;
                return (0, e9.jsx)("div", {
                    className: "avatar-card-link",
                    children: (0, e9.jsx)(uw, {
                        type: "AvatarHeadShot",
                        size: "48x48",
                        targetId: t,
                        imgClassName: "avatar-card-image",
                        format: "webp",
                        altName: n
                    })
                })
            }
            dh.propTypes = {
                game: uE().shape({
                    universeId: uE().number,
                    placeId: uE().number,
                    name: uE().string,
                    playerCount: uE().number,
                    isShowSponsoredLabel: uE().bool,
                    nativeAdData: uE().string,
                    imageUrl: uE().string,
                    referralUrl: uE().string,
                    isPlayable: uE().bool
                }).isRequired,
                translate: uE().func.isRequired
            }, dp.defaultProps = {
                altName: ""
            }, dp.propTypes = {
                playerId: uE().number.isRequired,
                altName: uE().string
            };
            var dv = window.Roblox["core-scripts"].game,
                dm = function(e, t, n) {
                    (0, dv.launchGame)(e, t, n)
                };

            function dg(e) {
                var t = e.playerData,
                    n = e.dismissModal,
                    r = e.isPlayable,
                    i = e.translate,
                    o = t.presence,
                    a = o.rootPlaceId,
                    s = o.placeId,
                    l = o.gameId,
                    u = t.id,
                    c = t.nameForDisplay;
                return (0, e9.jsxs)("div", {
                    className: "player-interaction-info flex items-center justify-between grow min-width-0",
                    children: [(0, e9.jsx)("span", {
                        className: "player-interaction-name text-truncate-end",
                        children: c
                    }), (0, e9.jsx)(lh, {
                        className: "player-interaction-join",
                        variant: "Emphasis",
                        size: "Small",
                        onClick: function(e) {
                            var t = (0, dv.buildPlayGameProperties)(a, s, l, u),
                                r = df.joinGameInPlacesList,
                                i = df.gamePlayIntentInPlacesList;
                            dm(t, {
                                eventName: r.name,
                                ctx: r.ctx,
                                properties: {
                                    rootPlaceId: a,
                                    placeId: s
                                },
                                gamePlayIntentEventCtx: i.ctx
                            }), n(e)
                        },
                        isDisabled: !r,
                        children: i("Action.JoinGame")
                    })]
                })
            }

            function dy(e) {
                var t = e.friendsData,
                    n = e.friendsInGame,
                    r = e.dismissModal,
                    i = e.isPlayable,
                    o = e.translate,
                    a = {};
                return t.forEach(function(e) {
                    a[e.id] = e
                }), (0, e9.jsx)("ul", {
                    className: "flex flex-col",
                    style: {
                        maxHeight: 450,
                        overflowY: "auto"
                    },
                    children: n.map(function(e, t) {
                        var n = a[e],
                            s = n.id,
                            l = n.nameForDisplay;
                        return (0, e9.jsx)("li", {
                            className: "player-interaction-row",
                            children: (0, e9.jsxs)("div", {
                                className: "player-interaction-row-content flex items-start",
                                children: [(0, e9.jsx)("span", {
                                    className: "player-interaction-avatar shrink-0 radius-circle",
                                    style: {
                                        overflow: "hidden"
                                    },
                                    children: (0, e9.jsx)(dp, {
                                        playerId: s,
                                        altName: l
                                    })
                                }), (0, e9.jsx)(dg, {
                                    playerData: n,
                                    dismissModal: r,
                                    isPlayable: i,
                                    translate: o
                                })]
                            })
                        }, e + t)
                    })
                })
            }

            function db(e) {
                var t = e.show,
                    n = e.onHide,
                    r = e.friendsData,
                    i = e.friendsInGame,
                    o = e.game,
                    a = rl("Feature.PlacesList"),
                    s = rl("CommonUI.Controls");
                return (0, e9.jsx)("span", {
                    style: {
                        display: "contents"
                    },
                    onClick: function(e) {
                        return e.stopPropagation()
                    },
                    children: (0, e9.jsx)(dl, {
                        open: t,
                        onOpenChange: function(e) {
                            e || n(new Event("close"))
                        },
                        size: "Medium",
                        isModal: !0,
                        hasCloseAffordance: !0,
                        closeLabel: s("Action.Close", void 0, "Close"),
                        children: (0, e9.jsx)(du, {
                            className: "player-interaction-dialog",
                            style: {
                                width: 400,
                                maxWidth: "calc(100vw - 24px)"
                            },
                            children: (0, e9.jsxs)(dc, {
                                className: "player-interaction-body",
                                "data-testid": "game-players-player-interaction-modal",
                                children: [(0, e9.jsx)(dd, {
                                    className: "player-interaction-title content-emphasis",
                                    children: a("Label.ContextMenuTitle")
                                }), (0, e9.jsx)(dh, {
                                    game: o,
                                    translate: a
                                }), (0, e9.jsx)(dy, {
                                    friendsData: r,
                                    friendsInGame: i,
                                    dismissModal: n,
                                    isPlayable: o.isPlayable,
                                    translate: a
                                })]
                            })
                        })
                    })
                })
            }
            dg.propTypes = {
                playerData: uE().shape({
                    presence: uE().shape({
                        rootPlaceId: uE().number,
                        placeId: uE().number,
                        gameId: uE().string
                    }),
                    id: uE().number,
                    nameForDisplay: uE().string
                }).isRequired,
                dismissModal: uE().func.isRequired,
                isPlayable: uE().bool.isRequired,
                translate: uE().func.isRequired
            }, dy.propTypes = {
                friendsData: uE().arrayOf(uE().shape({
                    presense: uE().shape({
                        rootPlaceId: uE().number,
                        placeId: uE().number,
                        gameId: uE().string
                    }),
                    id: uE().number,
                    nameForDisplay: uE().string
                })).isRequired,
                friendsInGame: uE().arrayOf(uE().number).isRequired,
                dismissModal: uE().func.isRequired,
                isPlayable: uE().bool.isRequired,
                translate: uE().func.isRequired
            }, db.propTypes = {
                show: uE().bool.isRequired,
                onHide: uE().func.isRequired,
                friendsData: uE().arrayOf(uE().shape({
                    presense: uE().shape({
                        rootPlaceId: uE().number,
                        placeId: uE().number,
                        gameId: uE().string
                    }),
                    id: uE().number,
                    nameForDisplay: uE().string
                })).isRequired,
                friendsInGame: uE().arrayOf(uE().number).isRequired,
                game: uE().shape({
                    universeId: uE().number,
                    placeId: uE().number,
                    name: uE().string,
                    playerCount: uE().number,
                    isShowSponsoredLabel: uE().bool,
                    nativeAdData: uE().string,
                    imageUrl: uE().string,
                    referralUrl: uE().string,
                    isPlayable: uE().bool
                }).isRequired
            };
            var dw = function(e) {
                var t = e.animationClass,
                    n = e.isFocused,
                    r = e.icons,
                    i = e.text,
                    o = e.componentType;
                return (null == r ? void 0 : r.length) || i ? (0, e9.jsx)("div", {
                    className: iK()("game-card-pill-with-animation", iE[null != o ? o : ix.Pill]),
                    children: (0, e9.jsxs)("div", {
                        className: iK()("game-card-pill-animation-container", td({}, null != t ? t : "", t && n)),
                        children: [(null == r ? void 0 : r.length) && r.map(function(e, t) {
                            return "foundation" === e.type ? (0, e9.jsx)(s7, {
                                name: e.class,
                                size: "Small",
                                className: "game-card-pill-icon"
                            }, t) : (0, e9.jsx)("span", {
                                className: "game-card-pill-icon ".concat(e.class)
                            }, t)
                        }), i && (0, e9.jsx)("div", {
                            className: "game-card-pill-text",
                            children: i
                        })]
                    })
                }) : null
            };
            dw.defaultProps = {
                animation: void 0
            };
            var dx = function(e) {
                    var t = e.pills,
                        n = e.isFocused,
                        r = Object.keys(t),
                        i = function(e) {
                            var n;
                            return !!(null == (n = t[e]) ? void 0 : n.length)
                        };
                    return (0, e9.jsx)(tu.Fragment, {
                        children: r.map(function(e) {
                            var r;
                            return i(e) && (0, e9.jsx)("div", {
                                className: "game-card-pills-container ".concat(iP(e)),
                                children: null == (r = t[e]) ? void 0 : r.map(function(e) {
                                    return (0, e9.jsx)(dw, {
                                        id: e.id,
                                        animationClass: e.animationClass,
                                        icons: e.icons,
                                        text: e.text,
                                        componentType: e.componentType,
                                        isFocused: n
                                    }, e.id)
                                })
                            }, e)
                        })
                    })
                },
                dS = function(e) {
                    var t = ih(e.playerCount);
                    return (0, e9.jsxs)("div", {
                        className: "game-card-info",
                        "data-testid": "game-tile-stats-player-count",
                        children: [(0, e9.jsx)("span", {
                            className: "info-label icon-playing-counts-gray"
                        }), (0, e9.jsx)("span", {
                            className: "info-label playing-counts-label",
                            children: t
                        })]
                    })
                },
                dE = function(e) {
                    var t = e.playerCount,
                        n = e.playerCountStyle,
                        r = iK()("game-card-image-pill", {
                            "hover-only": n === rm.Hover
                        });
                    return (0, e9.jsx)("div", {
                        className: r,
                        "data-testid": "game-tile-player-count-pill",
                        children: (0, e9.jsx)(dS, {
                            playerCount: t
                        })
                    })
                };
            dE.defaultProps = {
                playerCountStyle: void 0
            };
            var dI = {
                    Voice: "pill-icon icon-default-voice-16x16-white",
                    Camera: "pill-icon icon-default-camera-white"
                },
                dT = function(e) {
                    var t = e.featureTypes;
                    return (0, e9.jsx)("div", {
                        className: "game-card-image-feature-pill",
                        "data-testid": "game-tile-social-feature-pill",
                        children: (0, e9.jsx)("div", {
                            className: "game-card-info",
                            "data-testid": "game-tile-social-feature-list",
                            children: t.map(function(e) {
                                return dI[e] && (0, e9.jsx)("span", {
                                    className: dI[e]
                                }, e)
                            })
                        })
                    })
                },
                dC = function(e) {
                    var t, n = e.gameLayoutData,
                        r = e.playerCountStyle,
                        i = e.playerCount,
                        o = e.isFocused,
                        a = i_(n);
                    return a ? (0, e9.jsx)(dx, {
                        pills: a,
                        isFocused: o
                    }) : (null == n || null == (t = n.pill) ? void 0 : t.types) && n.pill.types.length > 0 ? (0, e9.jsx)(dT, {
                        featureTypes: n.pill.types
                    }) : void 0 !== i && (r === rm.Always || r === rm.Hover) ? (0, e9.jsx)(dE, {
                        playerCount: i,
                        playerCountStyle: r
                    }) : null
                };
            dC.defaultProps = {
                gameLayoutData: void 0,
                playerCountStyle: void 0,
                playerCount: void 0
            };
            var dP = rZ.keyBoardEventCode,
                dA = rZ.numberOfInGameAvatarIcons,
                d_ = rZ.numberOfInGameNames,
                dN = function(e) {
                    var t = e.id,
                        n = e.children,
                        r = e.gameData,
                        i = e.isOnScreen,
                        o = e.page,
                        a = e.buildEventProperties,
                        s = e.isFocused,
                        l = r9(r, e.topicId);
                    return (0, e9.jsxs)("a", {
                        href: rW(r.placeId, r.name, a(r, t), r.canonicalUrlPath),
                        tabIndex: i ? 0 : -1,
                        "aria-hidden": !i,
                        className: "game-card-link",
                        id: r.universeId.toString(),
                        children: [(0, e9.jsx)(dC, {
                            gameLayoutData: l,
                            isFocused: !!s
                        }), (0, e9.jsx)("div", {
                            className: "game-card-thumb-container",
                            children: (0, e9.jsx)(uw, {
                                type: "GameIcon",
                                size: "256x256",
                                targetId: r.universeId,
                                containerClassName: o === rG.GamesPage ? "game-card-thumb" : "game-tile-thumb",
                                format: "jpeg",
                                altName: r.name
                            })
                        }), (0, e9.jsx)("div", {
                            className: "game-card-name game-name-title",
                            title: r.name,
                            children: r.name
                        }), n]
                    })
                };
            dN.defaultProps = {
                page: rG.HomePage,
                isOnScreen: !0,
                isFocused: !1
            };
            var dR = function(e) {
                    var t = e.totalDownVotes,
                        n = e.totalUpVotes,
                        r = e.playerCount,
                        i = id(n, t),
                        o = ih(r);
                    return (0, e9.jsxs)("div", {
                        className: "game-card-info",
                        "data-testid": "game-tile-stats",
                        children: [(0, e9.jsx)("span", {
                            className: "info-label icon-votes-gray"
                        }), i ? (0, e9.jsx)("span", {
                            className: "info-label vote-percentage-label",
                            children: i
                        }) : (0, e9.jsx)("span", {
                            className: "info-label no-vote"
                        }), (0, e9.jsx)("span", {
                            className: "info-label icon-playing-counts-gray"
                        }), (0, e9.jsx)("span", {
                            className: "info-label playing-counts-label",
                            children: o
                        })]
                    })
                },
                dO = function(e) {
                    var t = e.footerData;
                    return (0, e9.jsx)("div", {
                        className: "game-card-info",
                        "data-testid": "game-tile-stats-text-footer",
                        children: (0, e9.jsx)("span", {
                            className: "info-label",
                            children: t.text.textLiteral
                        })
                    })
                },
                dk = function(e) {
                    var t, n = e.footerData,
                        r = e.totalDownVotes,
                        i = ie(e.totalUpVotes, r),
                        o = null != (t = null == i ? void 0 : i.toString()) ? t : "--";
                    return (0, e9.jsxs)("div", {
                        className: "game-card-info",
                        "data-testid": "game-tile-stats-rating-with-genre",
                        children: [(0, e9.jsx)("span", {
                            className: "info-label icon-votes-gray"
                        }), (0, e9.jsx)("span", {
                            className: "info-label text-label-with-icon",
                            children: "".concat(o, "% • ").concat(n.genre.textLiteral)
                        })]
                    })
                },
                dM = function(e) {
                    var t = e.footerText;
                    return (0, e9.jsx)("div", {
                        className: "game-card-info",
                        "data-testid": "game-tile-stats-friend-activity",
                        children: (0, e9.jsx)("span", {
                            className: "info-label",
                            children: t
                        })
                    })
                },
                dL = function(e) {
                    var t = e.translate;
                    return (0, e9.jsx)("div", {
                        className: "game-card-native-ad",
                        "data-testid": "game-tile-sponsored-footer",
                        children: (0, e9.jsxs)("div", {
                            className: "native-ad-label",
                            children: [t("Label.SponsoredAd"), (0, e9.jsx)(sw, {
                                tooltipText: t(sx) || "Sponsored experiences are paid for by Creators. They may be shown to you based on general information about your device type, location, and demographics.",
                                placement: "right",
                                sizeInPx: 12
                            })]
                        })
                    })
                },
                dD = function(e) {
                    var t = e.message;
                    return (0, e9.jsx)("span", {
                        className: "text-body-medium",
                        children: t
                    })
                },
                dB = function(e) {
                    var t = e.translate,
                        n = e.onUndo,
                        r = e.className,
                        i = e.universeId,
                        o = e.topicId,
                        a = e.page,
                        s = e.hiddenReason,
                        l = ux(i, o, a),
                        u = (0, tu.useCallback)(function(e) {
                            e.stopPropagation(), l(r4.GameTileHiddenUndone, s), null == n || n()
                        }, [l, s, n]);
                    return (0, e9.jsx)(lh, {
                        className: r,
                        variant: "Standard",
                        size: "XSmall",
                        onClick: u,
                        children: t("Action.Undo", void 0, "Undo")
                    })
                },
                dj = function(e) {
                    var t = e.user;
                    return (0, e9.jsx)(uw, {
                        type: "AvatarHeadShot",
                        size: "48x48",
                        targetId: t.id,
                        containerClassName: "avatar avatar-headshot avatar-headshot-xs",
                        imgClassName: "avatar-card-image",
                        format: "webp",
                        altName: t.displayName
                    })
                },
                dF = function(e) {
                    var t = e.friendData,
                        n = e.gameData,
                        r = e.translate,
                        i = tl((0, tu.useState)(!1), 2),
                        o = i[0],
                        a = i[1];
                    if (0 === t.length) throw Error("friendData should not be empty");
                    return (0, e9.jsxs)("div", {
                        className: "game-card-friend-info game-card-info",
                        "data-testid": "game-tile-stats-friends",
                        children: [(0, e9.jsx)("div", {
                            className: "info-avatar",
                            style: {
                                width: "".concat((t.slice(0, dA).length - 1) * 22 + 32, "px")
                            },
                            children: t.slice(0, dA).map(function(e) {
                                return (0, e9.jsx)("div", {
                                    className: "avatar-card",
                                    role: "button",
                                    tabIndex: 0,
                                    onClick: function(e) {
                                        e.stopPropagation(), e.preventDefault(), a(!0)
                                    },
                                    onKeyDown: function(e) {
                                        e.code === dP.enter && (e.stopPropagation(), e.preventDefault(), a(!0))
                                    },
                                    children: (0, e9.jsx)(dj, {
                                        user: e
                                    })
                                }, e.displayName)
                            })
                        }), r && (0, e9.jsx)("span", {
                            className: "info-label text-overflow",
                            "data-testid": "game-tile-stats-info-label",
                            children: t.length > d_ ? r("LabelPlayingOnePlusUsersWithComma", {
                                username: t[0].displayName,
                                count: t.length - d_
                            }) : r("LabelPlayingOneUser", {
                                user: t[0].displayName
                            })
                        }), (0, e9.jsx)(dH, {
                            friendsDataInGame: t,
                            game: n,
                            show: o,
                            onHide: function(e) {
                                e.stopPropagation(), e.preventDefault(), a(!1)
                            }
                        })]
                    })
                };
            dF.defaultProps = {
                translate: void 0
            };
            var dH = function(e) {
                    var t = e.show,
                        n = e.onHide,
                        r = e.friendsDataInGame,
                        i = e.game;
                    return (0, e9.jsx)(db, {
                        show: t,
                        onHide: n,
                        friendsData: r.map(function(e) {
                            return tw(tf({}, e), {
                                nameForDisplay: e.displayName
                            })
                        }),
                        friendsInGame: r.map(function(e) {
                            return e.id
                        }),
                        game: i
                    })
                },
                dU = function(e) {
                    var t = e.translate,
                        n = e.universeId,
                        r = e.topicId,
                        i = e.page,
                        o = e.onUndo;
                    return (0, e9.jsxs)("div", {
                        className: "game-tile-hidden-placeholder-contents",
                        children: [(0, e9.jsx)(dD, {
                            message: t("Message.RemovedFromFavorites", void 0, "Removed from Favorites")
                        }), (0, e9.jsx)(dB, {
                            translate: t,
                            onUndo: o,
                            universeId: n,
                            topicId: r,
                            page: i,
                            hiddenReason: s5.RemovedFromFavorites
                        })]
                    })
                },
                dz = function(e) {
                    var t = e.translate,
                        n = e.reason,
                        r = e.universeId,
                        i = e.topicId,
                        o = e.page,
                        a = e.onUndo;
                    return n === s5.RemovedFromFavorites ? (0, e9.jsx)("div", {
                        className: "game-tile-hidden-placeholder",
                        "data-testid": "game-tile-hidden-placeholder",
                        children: (0, e9.jsx)(dU, {
                            translate: t,
                            universeId: r,
                            topicId: i,
                            page: o,
                            onUndo: a
                        })
                    }) : (console.error('GameTileHidden: unsupported reason "'.concat(String(n), '"')), null)
                },
                dG = (0, tu.forwardRef)(function(e, t) {
                    var n, r, i, o, a = e.id,
                        s = e.buildEventProperties,
                        l = e.gameData,
                        u = e.page,
                        c = void 0 === u ? rG.HomePage : u,
                        d = e.className,
                        f = e.friendData,
                        h = void 0 === f ? [] : f,
                        p = e.isOnScreen,
                        v = e.hideTileMetadata,
                        m = void 0 !== v && v,
                        g = e.isSponsoredFooterAllowed,
                        y = void 0 !== g && g,
                        b = e.topicId,
                        w = e.enableRemoveFromFavorites,
                        x = void 0 !== w && w,
                        S = e.onRemoveFromFavorites,
                        E = e.hiddenReason,
                        I = e.onUndoRemoveFromFavorites,
                        T = e.onFavoriteStatusMutationError,
                        C = e.translate,
                        P = e.OverflowMenu,
                        A = tl((0, tu.useState)(), 2),
                        _ = A[0],
                        N = A[1],
                        R = tl(sU(), 3),
                        O = R[0],
                        k = R[1],
                        M = R[2],
                        L = (0, tu.useMemo)(function() {
                            var e, t;
                            return e = h, t = l.universeId, e.filter(function(e) {
                                var n, r;
                                return (null == (n = e.presence) ? void 0 : n.universeId) === t && (null == (r = e.presence) ? void 0 : r.userPresenceType) === rT().PresenceType.Game
                            })
                        }, [h, l.universeId]),
                        D = r9(l, b),
                        B = sz(l.universeId, b, c),
                        j = B.overflowMenuOpen,
                        F = B.sendGameTileOverflowMenuAction,
                        H = B.closeOverflowMenu,
                        U = B.toggleOverflowMenu,
                        z = (n = l.universeId, r = (0, tu.useRef)(Promise.resolve()), i = (0, tu.useRef)(void 0), o = (0, tu.useRef)(0), (0, tn.useMutation)({
                            mutationFn: function(e) {
                                var t = o.current + 1;
                                o.current = t;
                                var a = r.current.catch(function() {}).then(function() {
                                    return nk(function() {
                                        var r;
                                        return nM(this, function(a) {
                                            switch (a.label) {
                                                case 0:
                                                    return a.trys.push([0, 2, , 3]), [4, nk(function() {
                                                        var t;
                                                        return nM(this, function(r) {
                                                            switch (r.label) {
                                                                case 0:
                                                                    return t = {
                                                                        url: "".concat(tp().gamesApi, "/v1/games/").concat(n, "/favorites"),
                                                                        withCredentials: !0,
                                                                        headers: {
                                                                            "Content-Type": "application/json"
                                                                        }
                                                                    }, [4, ru.post(t, {
                                                                        isFavorited: e
                                                                    })];
                                                                case 1:
                                                                    return r.sent(), [2]
                                                            }
                                                        })
                                                    })()];
                                                case 1:
                                                    return a.sent(), i.current = e, [3, 3];
                                                case 2:
                                                    throw new sG(a.sent(), null == (r = i.current) || r, o.current !== t);
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })()
                                });
                                return r.current = a, a
                            }
                        })).mutateAsync,
                        G = (0, tu.useCallback)(function(e, t) {
                            if (!(0, to._)(e, sG) || !e.hasNewerPendingAction) {
                                var n = (0, to._)(e, sG) ? e.confirmedIsFavorited : !t;
                                null == T || T(n)
                            }
                        }, [T]),
                        V = (0, tu.useCallback)(function() {
                            null == S || S(), z(!1).catch(function(e) {
                                return G(e, !1)
                            })
                        }, [S, z, G]),
                        W = (0, tu.useCallback)(function() {
                            null == I || I(), z(!0).catch(function(e) {
                                return G(e, !0)
                            })
                        }, [I, z, G]),
                        K = (0, tu.useMemo)(function() {
                            return s2({
                                enableRemoveFromFavorites: x,
                                onRemoveFromFavorites: V
                            })
                        }, [x, V]);
                    return (0, tu.useEffect)(function() {
                        void 0 === _ && L.length > 0 && nk(function() {
                            return nM(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        var t;
                                        return e.trys.push([0, 2, , 3]), [4, (t = l.placeId.toString(), nk(function() {
                                            var e, n;
                                            return nM(this, function(r) {
                                                switch (r.label) {
                                                    case 0:
                                                        if (e = sY().getPlaceDetails) return [2, e(t)];
                                                        return [4, s$.getPlaceDetails([t])];
                                                    case 1:
                                                        return [2, (void 0 === (n = r.sent().data) ? [] : n)[0]]
                                                }
                                            })
                                        })())];
                                    case 1:
                                        return N(e.sent()), [3, 3];
                                    case 2:
                                        return console.error(e.sent()), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        })()
                    }, [L, _]), (0, e9.jsx)("div", {
                        ref: t,
                        className: void 0 === d ? "grid-item-container game-card-container" : d,
                        "data-testid": "game-tile",
                        onMouseOver: k,
                        onMouseLeave: M,
                        onFocus: k,
                        onBlur: M,
                        children: E ? (0, e9.jsx)(dz, {
                            translate: C,
                            reason: E,
                            universeId: l.universeId,
                            topicId: b,
                            page: c,
                            onUndo: W
                        }) : (0, e9.jsxs)(tc().Fragment, {
                            children: [(0, e9.jsx)(dN, {
                                id: a,
                                isOnScreen: void 0 === p || p,
                                buildEventProperties: s,
                                gameData: l,
                                page: c,
                                isFocused: O,
                                topicId: b,
                                children: function() {
                                    if (m) return (0, e9.jsx)(tc().Fragment, {});
                                    if ((null == l ? void 0 : l.isShowSponsoredLabel) || (null == l ? void 0 : l.isSponsored) && y) return (0, e9.jsx)(dL, {
                                        translate: C
                                    });
                                    var e = iR(D);
                                    if (e) return (0, e9.jsx)(dk, {
                                        footerData: e,
                                        totalUpVotes: l.totalUpVotes,
                                        totalDownVotes: l.totalDownVotes
                                    });
                                    var t = iN(D);
                                    return t ? (0, e9.jsx)(dO, {
                                        footerData: t
                                    }) : L.length > 0 && _ ? (0, e9.jsx)(dF, {
                                        friendData: L,
                                        gameData: _
                                    }) : (null == l ? void 0 : l.friendActivityTitle) ? (0, e9.jsx)(dM, {
                                        footerText: l.friendActivityTitle
                                    }) : (0, e9.jsx)(dR, {
                                        totalUpVotes: l.totalUpVotes,
                                        totalDownVotes: l.totalDownVotes,
                                        playerCount: l.playerCount
                                    })
                                }()
                            }), P && K.length > 0 && (O || j) && (0, e9.jsx)(P, {
                                open: j,
                                menuItemsToShow: K,
                                closeMenu: H,
                                toggleMenu: U,
                                sendActionEvent: F,
                                universeId: l.universeId,
                                topicId: b,
                                page: c,
                                onRemoveFromFavorites: V,
                                translate: C
                            })]
                        })
                    })
                });
            dG.displayName = "GameTileContent";
            var dV = tu.forwardRef(function(e, t) {
                var n = e.children,
                    r = e.width,
                    i = e.height,
                    o = tG(e, ["children", "width", "height"]);
                return (0, e9.jsx)(uH.svg, tw(tf({}, o), {
                    ref: t,
                    width: void 0 === r ? 10 : r,
                    height: void 0 === i ? 5 : i,
                    viewBox: "0 0 30 10",
                    preserveAspectRatio: "none",
                    children: e.asChild ? n : (0, e9.jsx)("polygon", {
                        points: "0,0 30,0 15,10"
                    })
                }))
            });
            dV.displayName = "Arrow";
            var dW = "Popper",
                dK = tl(uA(dW), 2),
                dq = dK[0],
                dX = dK[1],
                dZ = tl(dq(dW), 2),
                dY = dZ[0],
                d$ = dZ[1],
                dQ = function(e) {
                    var t = e.__scopePopper,
                        n = e.children,
                        r = tl(tu.useState(null), 2),
                        i = r[0],
                        o = r[1];
                    return (0, e9.jsx)(dY, {
                        scope: t,
                        anchor: i,
                        onAnchorChange: o,
                        children: n
                    })
                };
            dQ.displayName = dW;
            var dJ = "PopperAnchor",
                d0 = tu.forwardRef(function(e, t) {
                    var n = e.__scopePopper,
                        r = e.virtualRef,
                        i = tG(e, ["__scopePopper", "virtualRef"]),
                        o = d$(dJ, n),
                        a = tu.useRef(null),
                        s = ln(t, a);
                    return tu.useEffect(function() {
                        o.onAnchorChange((null == r ? void 0 : r.current) || a.current)
                    }), r ? null : (0, e9.jsx)(uH.div, tw(tf({}, i), {
                        ref: s
                    }))
                });
            d0.displayName = dJ;
            var d1 = "PopperContent",
                d2 = tl(dq(d1), 2),
                d5 = d2[0],
                d3 = d2[1],
                d4 = tu.forwardRef(function(e, t) {
                    var n, r, o, a, s, l, u, c, d, f, h, p = e.__scopePopper,
                        v = e.side,
                        m = e.sideOffset,
                        g = e.align,
                        y = void 0 === g ? "center" : g,
                        b = e.alignOffset,
                        w = e.arrowPadding,
                        x = e.avoidCollisions,
                        S = void 0 === x || x,
                        E = e.collisionBoundary,
                        I = void 0 === E ? [] : E,
                        T = e.collisionPadding,
                        C = void 0 === T ? 0 : T,
                        P = e.sticky,
                        A = e.hideWhenDetached,
                        _ = e.updatePositionStrategy,
                        N = void 0 === _ ? "optimized" : _,
                        R = e.onPlaced,
                        O = tG(e, ["__scopePopper", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "avoidCollisions", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "updatePositionStrategy", "onPlaced"]),
                        k = d$(d1, p),
                        M = tl(tu.useState(null), 2),
                        L = M[0],
                        D = M[1],
                        B = ln(t, function(e) {
                            return D(e)
                        }),
                        j = tl(tu.useState(null), 2),
                        F = j[0],
                        H = j[1],
                        U = (r = (n = tl(tu.useState(void 0), 2))[0], o = n[1], uN(function() {
                            if (F) {
                                o({
                                    width: F.offsetWidth,
                                    height: F.offsetHeight
                                });
                                var e = new ResizeObserver(function(e) {
                                    if (Array.isArray(e) && e.length) {
                                        var t, n, r = e[0];
                                        if ("borderBoxSize" in r) {
                                            var i = r.borderBoxSize,
                                                a = Array.isArray(i) ? i[0] : i;
                                            t = a.inlineSize, n = a.blockSize
                                        } else t = F.offsetWidth, n = F.offsetHeight;
                                        o({
                                            width: t,
                                            height: n
                                        })
                                    }
                                });
                                return e.observe(F, {
                                        box: "border-box"
                                    }),
                                    function() {
                                        return e.unobserve(F)
                                    }
                            }
                            o(void 0)
                        }, [F]), r),
                        z = null != (a = null == U ? void 0 : U.width) ? a : 0,
                        G = null != (s = null == U ? void 0 : U.height) ? s : 0,
                        V = "number" == typeof C ? C : tf({
                            top: 0,
                            right: 0,
                            bottom: 0,
                            left: 0
                        }, C),
                        W = Array.isArray(I) ? I : [I],
                        K = W.length > 0,
                        q = {
                            padding: V,
                            boundary: W.filter(d7),
                            altBoundary: K
                        },
                        X = ad({
                            strategy: "fixed",
                            placement: (void 0 === v ? "bottom" : v) + ("center" !== y ? "-" + y : ""),
                            whileElementsMounted: function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return at.apply(void 0, i(t).concat([{
                                    animationFrame: "always" === N
                                }]))
                            },
                            elements: {
                                reference: k.anchor
                            },
                            middleware: [af({
                                mainAxis: (void 0 === m ? 0 : m) + G,
                                alignmentAxis: void 0 === b ? 0 : b
                            }), S && ah(tf({
                                mainAxis: !0,
                                crossAxis: !1,
                                limiter: "partial" === (void 0 === P ? "partial" : P) ? ap() : void 0
                            }, q)), S && av(tf({}, q)), am(tw(tf({}, q), {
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
                            })), F && ay({
                                element: F,
                                padding: void 0 === w ? 0 : w
                            }), fe({
                                arrowWidth: z,
                                arrowHeight: G
                            }), void 0 !== A && A && ag(tf({
                                strategy: "referenceHidden"
                            }, q))]
                        }),
                        Z = X.refs,
                        Y = X.floatingStyles,
                        $ = X.placement,
                        Q = X.isPositioned,
                        J = X.middlewareData,
                        ee = tl(ft($), 2),
                        et = ee[0],
                        en = ee[1],
                        er = uM(R);
                    uN(function() {
                        Q && (null == er || er())
                    }, [Q, er]);
                    var ei = null == (l = J.arrow) ? void 0 : l.x,
                        eo = null == (u = J.arrow) ? void 0 : u.y,
                        ea = (null == (c = J.arrow) ? void 0 : c.centerOffset) !== 0,
                        es = tl(tu.useState(), 2),
                        el = es[0],
                        eu = es[1];
                    return uN(function() {
                        L && eu(window.getComputedStyle(L).zIndex)
                    }, [L]), (0, e9.jsx)("div", {
                        ref: Z.setFloating,
                        "data-radix-popper-content-wrapper": "",
                        style: tf(tw(tf({}, Y), td({
                            transform: Q ? Y.transform : "translate(0, -200%)",
                            minWidth: "max-content",
                            zIndex: el
                        }, "--radix-popper-transform-origin", [null == (d = J.transformOrigin) ? void 0 : d.x, null == (f = J.transformOrigin) ? void 0 : f.y].join(" "))), (null == (h = J.hide) ? void 0 : h.referenceHidden) && {
                            visibility: "hidden",
                            pointerEvents: "none"
                        }),
                        dir: e.dir,
                        children: (0, e9.jsx)(d5, {
                            scope: p,
                            placedSide: et,
                            onArrowChange: H,
                            arrowX: ei,
                            arrowY: eo,
                            shouldHideArrow: ea,
                            children: (0, e9.jsx)(uH.div, tw(tf({
                                "data-side": et,
                                "data-align": en
                            }, O), {
                                ref: B,
                                style: tw(tf({}, O.style), {
                                    animation: Q ? void 0 : "none"
                                })
                            }))
                        })
                    })
                });
            d4.displayName = d1;
            var d6 = "PopperArrow",
                d8 = {
                    top: "bottom",
                    right: "left",
                    bottom: "top",
                    left: "right"
                },
                d9 = tu.forwardRef(function(e, t) {
                    var n, r = e.__scopePopper,
                        i = tG(e, ["__scopePopper"]),
                        o = d3(d6, r),
                        a = d8[o.placedSide];
                    return (0, e9.jsx)("span", {
                        ref: o.onArrowChange,
                        style: (td(n = {
                            position: "absolute",
                            left: o.arrowX,
                            top: o.arrowY
                        }, a, 0), td(n, "transformOrigin", {
                            top: "",
                            right: "0 0",
                            bottom: "center 0",
                            left: "100% 0"
                        } [o.placedSide]), td(n, "transform", {
                            top: "translateY(100%)",
                            right: "translateY(50%) rotate(90deg) translateX(-50%)",
                            bottom: "rotate(180deg)",
                            left: "translateY(50%) rotate(-90deg) translateX(50%)"
                        } [o.placedSide]), td(n, "visibility", o.shouldHideArrow ? "hidden" : void 0), n),
                        children: (0, e9.jsx)(dV, tw(tf({}, i), {
                            ref: t,
                            style: tw(tf({}, i.style), {
                                display: "block"
                            })
                        }))
                    })
                });

            function d7(e) {
                return null !== e
            }
            d9.displayName = d6;
            var fe = function(e) {
                return {
                    name: "transformOrigin",
                    options: e,
                    fn: function(t) {
                        var n, r, i, o, a, s = t.placement,
                            l = t.rects,
                            u = t.middlewareData,
                            c = (null == (i = u.arrow) ? void 0 : i.centerOffset) !== 0,
                            d = c ? 0 : e.arrowWidth,
                            f = c ? 0 : e.arrowHeight,
                            h = tl(ft(s), 2),
                            p = h[0],
                            v = {
                                start: "0%",
                                center: "50%",
                                end: "100%"
                            } [h[1]],
                            m = (null != (n = null == (o = u.arrow) ? void 0 : o.x) ? n : 0) + d / 2,
                            g = (null != (r = null == (a = u.arrow) ? void 0 : a.y) ? r : 0) + f / 2,
                            y = "",
                            b = "";
                        return "bottom" === p ? (y = c ? v : "".concat(m, "px"), b = "".concat(-f, "px")) : "top" === p ? (y = c ? v : "".concat(m, "px"), b = "".concat(l.floating.height + f, "px")) : "right" === p ? (y = "".concat(-f, "px"), b = c ? v : "".concat(g, "px")) : "left" === p && (y = "".concat(l.floating.width + f, "px"), b = c ? v : "".concat(g, "px")), {
                            data: {
                                x: y,
                                y: b
                            }
                        }
                    }
                }
            };

            function ft(e) {
                var t = tl(e.split("-"), 2),
                    n = t[0],
                    r = t[1];
                return [n, void 0 === r ? "center" : r]
            }
            var fn = "Popover",
                fr = tl(uA(fn, [dX]), 2),
                fi = fr[0];
            fr[1];
            var fo = dX(),
                fa = tl(fi(fn), 2),
                fs = fa[0],
                fl = fa[1],
                fu = function(e) {
                    var t = e.__scopePopover,
                        n = e.children,
                        r = e.open,
                        i = e.defaultOpen,
                        o = e.onOpenChange,
                        a = e.modal,
                        s = fo(t),
                        l = tu.useRef(null),
                        u = tl(tu.useState(!1), 2),
                        c = u[0],
                        d = u[1],
                        f = tl(uL({
                            prop: r,
                            defaultProp: i,
                            onChange: o
                        }), 2),
                        h = f[0],
                        p = f[1];
                    return (0, e9.jsx)(dQ, tw(tf({}, s), {
                        children: (0, e9.jsx)(fs, {
                            scope: t,
                            contentId: uk(),
                            triggerRef: l,
                            open: void 0 !== h && h,
                            onOpenChange: p,
                            onOpenToggle: tu.useCallback(function() {
                                return p(function(e) {
                                    return !e
                                })
                            }, [p]),
                            hasCustomAnchor: c,
                            onCustomAnchorAdd: tu.useCallback(function() {
                                return d(!0)
                            }, []),
                            onCustomAnchorRemove: tu.useCallback(function() {
                                return d(!1)
                            }, []),
                            modal: void 0 !== a && a,
                            children: n
                        })
                    }))
                };
            fu.displayName = fn;
            var fc = "PopoverAnchor";
            tu.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tG(e, ["__scopePopover"]),
                    i = fl(fc, n),
                    o = fo(n),
                    a = i.onCustomAnchorAdd,
                    s = i.onCustomAnchorRemove;
                return tu.useEffect(function() {
                    return a(),
                        function() {
                            return s()
                        }
                }, [a, s]), (0, e9.jsx)(d0, tw(tf({}, o, r), {
                    ref: t
                }))
            }).displayName = fc;
            var fd = "PopoverTrigger",
                ff = tu.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = tG(e, ["__scopePopover"]),
                        i = fl(fd, n),
                        o = fo(n),
                        a = ln(t, i.triggerRef),
                        s = (0, e9.jsx)(uH.button, tw(tf({
                            type: "button",
                            "aria-haspopup": "dialog",
                            "aria-expanded": i.open,
                            "aria-controls": i.contentId,
                            "data-state": fT(i.open)
                        }, r), {
                            ref: a,
                            onClick: uP(e.onClick, i.onOpenToggle)
                        }));
                    return i.hasCustomAnchor ? s : (0, e9.jsx)(d0, tw(tf({
                        asChild: !0
                    }, o), {
                        children: s
                    }))
                });
            ff.displayName = fd;
            var fh = "PopoverPortal",
                fp = tl(fi(fh, {
                    forceMount: void 0
                }), 2),
                fv = fp[0],
                fm = fp[1],
                fg = function(e) {
                    var t = e.__scopePopover,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = fl(fh, t);
                    return (0, e9.jsx)(fv, {
                        scope: t,
                        forceMount: n,
                        children: (0, e9.jsx)(uz, {
                            present: n || o.open,
                            children: (0, e9.jsx)(uU, {
                                asChild: !0,
                                container: i,
                                children: r
                            })
                        })
                    })
                };
            fg.displayName = fh;
            var fy = "PopoverContent",
                fb = tu.forwardRef(function(e, t) {
                    var n = fm(fy, e.__scopePopover),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = tG(e, ["forceMount"]),
                        a = fl(fy, e.__scopePopover);
                    return (0, e9.jsx)(uz, {
                        present: i || a.open,
                        children: a.modal ? (0, e9.jsx)(fx, tw(tf({}, o), {
                            ref: t
                        })) : (0, e9.jsx)(fS, tw(tf({}, o), {
                            ref: t
                        }))
                    })
                });
            fb.displayName = fy;
            var fw = uB("PopoverContent.RemoveScroll"),
                fx = tu.forwardRef(function(e, t) {
                    var n = fl(fy, e.__scopePopover),
                        r = tu.useRef(null),
                        i = ln(t, r),
                        o = tu.useRef(!1);
                    return tu.useEffect(function() {
                        var e = r.current;
                        if (e) return cC(e)
                    }, []), (0, e9.jsx)(cb, {
                        as: fw,
                        allowPinchZoom: !0,
                        children: (0, e9.jsx)(fE, tw(tf({}, e), {
                            ref: i,
                            trapFocus: n.open,
                            disableOutsidePointerEvents: !0,
                            onCloseAutoFocus: uP(e.onCloseAutoFocus, function(e) {
                                var t;
                                e.preventDefault(), o.current || null == (t = n.triggerRef.current) || t.focus()
                            }),
                            onPointerDownOutside: uP(e.onPointerDownOutside, function(e) {
                                var t = e.detail.originalEvent,
                                    n = 0 === t.button && !0 === t.ctrlKey;
                                o.current = 2 === t.button || n
                            }, {
                                checkForDefaultPrevented: !1
                            }),
                            onFocusOutside: uP(e.onFocusOutside, function(e) {
                                return e.preventDefault()
                            }, {
                                checkForDefaultPrevented: !1
                            })
                        }))
                    })
                }),
                fS = tu.forwardRef(function(e, t) {
                    var n = fl(fy, e.__scopePopover),
                        r = tu.useRef(!1),
                        i = tu.useRef(!1);
                    return (0, e9.jsx)(fE, tw(tf({}, e), {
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
                fE = tu.forwardRef(function(e, t) {
                    var n = e.__scopePopover,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = e.disableOutsidePointerEvents,
                        s = e.onEscapeKeyDown,
                        l = e.onPointerDownOutside,
                        u = e.onFocusOutside,
                        c = e.onInteractOutside,
                        d = tG(e, ["__scopePopover", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus", "disableOutsidePointerEvents", "onEscapeKeyDown", "onPointerDownOutside", "onFocusOutside", "onInteractOutside"]),
                        f = fl(fy, n),
                        h = fo(n);
                    return (0, uV.useFocusGuards)(), (0, e9.jsx)(uD.FocusScope, {
                        asChild: !0,
                        loop: !0,
                        trapped: r,
                        onMountAutoFocus: i,
                        onUnmountAutoFocus: o,
                        children: (0, e9.jsx)(i2.DismissableLayer, {
                            asChild: !0,
                            disableOutsidePointerEvents: a,
                            onInteractOutside: c,
                            onEscapeKeyDown: s,
                            onPointerDownOutside: l,
                            onFocusOutside: u,
                            onDismiss: function() {
                                return f.onOpenChange(!1)
                            },
                            children: (0, e9.jsx)(d4, tw(tf({
                                "data-state": fT(f.open),
                                role: "dialog",
                                id: f.contentId
                            }, h, d), {
                                ref: t,
                                style: tf({}, d.style, {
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
                fI = "PopoverClose";

            function fT(e) {
                return e ? "open" : "closed"
            }
            tu.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tG(e, ["__scopePopover"]),
                    i = fl(fI, n);
                return (0, e9.jsx)(uH.button, tw(tf({
                    type: "button"
                }, r), {
                    ref: t,
                    onClick: uP(e.onClick, function() {
                        return i.onOpenChange(!1)
                    })
                }))
            }).displayName = fI, tu.forwardRef(function(e, t) {
                var n = e.__scopePopover,
                    r = tG(e, ["__scopePopover"]),
                    i = fo(n);
                return (0, e9.jsx)(d9, tw(tf({}, i, r), {
                    ref: t
                }))
            }).displayName = "PopoverArrow";
            var fC = function(e) {
                var t, n, r, i, o, a, s = null != (t = null == (r = (i = window).matchMedia) || null == (n = r.call(i, "(pointer: coarse)")) ? void 0 : n.matches) && t,
                    l = null == (o = document.activeElement) ? void 0 : o.matches(":focus-visible");
                if (s && !l) return void e.preventDefault();
                var u = null == (a = e.currentTarget) ? void 0 : a.querySelector('[role="menuitem"]:not([aria-disabled="true"])');
                u && (e.preventDefault(), u.focus())
            };

            function fP(e) {
                var t = e.open,
                    n = e.defaultOpen,
                    r = e.onOpenChange,
                    i = e.children;
                return tu.createElement(fu, {
                    open: t,
                    defaultOpen: n,
                    onOpenChange: r
                }, i)
            }

            function fA(e) {
                var t = e.asChild,
                    n = e.disabled,
                    r = e.className,
                    i = e.children;
                return tu.createElement(ff, {
                    asChild: t,
                    disabled: n,
                    className: r
                }, i)
            }

            function f_(e) {
                var t = e.side,
                    n = e.align,
                    r = e.sideOffset,
                    i = e.className,
                    o = e.children,
                    a = e.ariaLabel,
                    s = e.onOpenAutoFocus,
                    l = tG(e, ["side", "align", "sideOffset", "className", "children", "ariaLabel", "onOpenAutoFocus"]);
                return tu.createElement(fg, null, tu.createElement(fb, tw(tf({
                    side: void 0 === t ? "bottom" : t,
                    align: void 0 === n ? "center" : n,
                    sideOffset: void 0 === r ? 4 : r
                }, l), {
                    "aria-label": null != a ? a : l["aria-label"],
                    onOpenAutoFocus: null != s ? s : fC,
                    className: iX("foundation-web-portal-zindex", i)
                }), o))
            }
            var fN = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                fR = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                fO = {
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
                fk = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                fM = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                fL = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                fD = {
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
                fB = {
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
                fj = (0, tu.forwardRef)(function(e, t) {
                    var n, r = tK([e, t]),
                        i = r[0],
                        o = r.slice(1),
                        a = i.className,
                        s = i.icon,
                        l = i.ariaLabel,
                        u = i.isDisabled,
                        c = void 0 !== u && u,
                        d = i.isCircular,
                        f = i.isSelected,
                        h = i.size,
                        p = void 0 === h ? "Large" : h,
                        v = i.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        g = i.iconColor,
                        y = void 0 === g ? "Default" : g,
                        b = i.asChild,
                        w = i.children,
                        x = tG(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        S = tl(o, 1)[0];
                    n = c ? fM[m] : void 0 !== f && f ? fL[m] : fk[m];
                    var E = iX("foundation-web-icon-button", c ? s6 : [s3, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", fN[p], fO[p][void 0 !== d && d ? "circular" : "square"], n, a),
                        I = tc().createElement(tc().Fragment, null, tc().createElement(s4, null), tc().createElement("span", {
                            className: iX("icon", s, fR[p], c ? fB[y][m] : fD[y][m])
                        }));
                    if (b) {
                        x.as;
                        var T = tG(x, ["as"]),
                            C = tc().Children.only(w);
                        return tc().createElement(la, tw(tf({
                            ref: S
                        }, T), {
                            className: E,
                            "aria-label": l,
                            "aria-disabled": c || void 0
                        }), tc().cloneElement(C, {}, I))
                    }
                    if ("a" === x.as) {
                        x.as;
                        var P = x.href,
                            A = tG(x, ["as", "href"]);
                        return tc().createElement("a", tw(tf({
                            ref: S
                        }, A), {
                            "aria-label": l,
                            "aria-disabled": c,
                            href: c ? void 0 : P,
                            className: E
                        }), I)
                    }
                    x.as;
                    var _ = tG(x, ["as"]);
                    return tc().createElement("button", tw(tf({
                        ref: S,
                        type: "button"
                    }, _), {
                        "aria-label": l,
                        disabled: c,
                        className: E
                    }), I)
                }),
                fF = 0,
                fH = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "\xabr",
                        t = (0, tu.useRef)();
                    return t.current || (fF += 1, t.current = "".concat(e).concat(fF)), t.current
                },
                fU = function(e) {
                    var t = e.title,
                        n = e.description,
                        r = e.position;
                    return tc().createElement(sg, {
                        position: void 0 === r ? "top-center" : r,
                        title: t,
                        description: n
                    }, tc().createElement(sy, {
                        asChild: !0
                    }, tc().createElement("span", {
                        role: "button",
                        tabIndex: 0,
                        "aria-label": t,
                        className: "flex items-center content-muted",
                        "data-testid": "label-tooltip-trigger"
                    }, tc().createElement(s7, {
                        name: "icon-regular-circle-i",
                        size: "Small"
                    }))))
                },
                fz = {
                    Standard: "bg-none",
                    Contrast: "bg-shift-200",
                    Utility: "bg-none"
                },
                fG = {
                    Standard: "stroke-standard",
                    Contrast: "stroke-none",
                    Utility: "stroke-none"
                };

            function fV(e, t) {
                var n = tl(t, 2),
                    r = n[0];
                return Math.min(n[1], Math.max(r, e))
            }
            var fW = tu.createContext(void 0);

            function fK(e) {
                var t = tu.useContext(fW);
                return e || t || "ltr"
            }
            var fq = tu.forwardRef(function(e, t) {
                return (0, e9.jsx)(uH.span, tw(tf({}, e), {
                    ref: t,
                    style: tf({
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
            fq.displayName = "VisuallyHidden";
            var fX = [" ", "Enter", "ArrowUp", "ArrowDown"],
                fZ = [" ", "Enter"],
                fY = "Select",
                f$ = tl((ep = (eh = tl(uA(ef = fY + "CollectionProvider"), 2))[0], ev = eh[1], eg = (em = tl(ep(ef, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], ey = em[1], (eb = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = tc().useRef(null),
                        i = tc().useRef(new Map).current;
                    return (0, e9.jsx)(eg, {
                        scope: t,
                        itemMap: i,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = ef, ex = uB(ew = fY + "CollectionSlot"), (eS = tc().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = ln(t, ey(ew, n).collectionRef);
                    return (0, e9.jsx)(ex, {
                        ref: i,
                        children: r
                    })
                })).displayName = ew, eI = "data-radix-collection-item", eT = uB(eE = fY + "CollectionItemSlot"), (eC = tc().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = tG(e, ["scope", "children"]),
                        o = tc().useRef(null),
                        a = ln(t, o),
                        s = ey(eE, n);
                    return tc().useEffect(function() {
                        return s.itemMap.set(o, tf({
                                ref: o
                            }, i)),
                            function() {
                                s.itemMap.delete(o)
                            }
                    }), (0, e9.jsx)(eT, tw(tf({}, td({}, eI, "")), {
                        ref: a,
                        children: r
                    }))
                })).displayName = eE, [{
                    Provider: eb,
                    Slot: eS,
                    ItemSlot: eC
                }, function(e) {
                    var t = ey(fY + "CollectionConsumer", e);
                    return tc().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(eI, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, ev]), 3),
                fQ = f$[0],
                fJ = f$[1],
                f0 = tl(uA(fY, [f$[2], dX]), 2),
                f1 = f0[0];
            f0[1];
            var f2 = dX(),
                f5 = tl(f1(fY), 2),
                f3 = f5[0],
                f4 = f5[1],
                f6 = tl(f1(fY), 2),
                f8 = f6[0],
                f9 = f6[1],
                f7 = function(e) {
                    var t = e.__scopeSelect,
                        n = e.children,
                        r = e.open,
                        i = e.defaultOpen,
                        o = e.onOpenChange,
                        a = e.value,
                        s = e.defaultValue,
                        l = e.onValueChange,
                        u = e.dir,
                        c = e.name,
                        d = e.autoComplete,
                        f = e.disabled,
                        h = e.required,
                        p = e.form,
                        v = f2(t),
                        m = tl(tu.useState(null), 2),
                        g = m[0],
                        y = m[1],
                        b = tl(tu.useState(null), 2),
                        w = b[0],
                        x = b[1],
                        S = tl(tu.useState(!1), 2),
                        E = S[0],
                        I = S[1],
                        T = fK(u),
                        C = tl(uL({
                            prop: r,
                            defaultProp: i,
                            onChange: o
                        }), 2),
                        P = C[0],
                        A = C[1],
                        _ = tl(uL({
                            prop: a,
                            defaultProp: s,
                            onChange: l
                        }), 2),
                        N = _[0],
                        R = _[1],
                        O = tu.useRef(null),
                        k = !g || p || !!g.closest("form"),
                        M = tl(tu.useState(new Set), 2),
                        L = M[0],
                        D = M[1],
                        B = Array.from(L).map(function(e) {
                            return e.props.value
                        }).join(";");
                    return (0, e9.jsx)(dQ, tw(tf({}, v), {
                        children: (0, e9.jsxs)(f3, {
                            required: h,
                            scope: t,
                            trigger: g,
                            onTriggerChange: y,
                            valueNode: w,
                            onValueNodeChange: x,
                            valueNodeHasChildren: E,
                            onValueNodeHasChildrenChange: I,
                            contentId: uk(),
                            value: N,
                            onValueChange: R,
                            open: void 0 !== P && P,
                            onOpenChange: A,
                            dir: T,
                            triggerPointerDownPosRef: O,
                            disabled: f,
                            children: [(0, e9.jsx)(fQ.Provider, {
                                scope: t,
                                children: (0, e9.jsx)(f8, {
                                    scope: e.__scopeSelect,
                                    onNativeOptionAdd: tu.useCallback(function(e) {
                                        D(function(t) {
                                            return new Set(t).add(e)
                                        })
                                    }, []),
                                    onNativeOptionRemove: tu.useCallback(function(e) {
                                        D(function(t) {
                                            var n = new Set(t);
                                            return n.delete(e), n
                                        })
                                    }, []),
                                    children: n
                                })
                            }), k ? (0, e9.jsxs)(hj, {
                                "aria-hidden": !0,
                                required: h,
                                tabIndex: -1,
                                name: c,
                                autoComplete: d,
                                value: N,
                                onChange: function(e) {
                                    return R(e.target.value)
                                },
                                disabled: f,
                                form: p,
                                children: [void 0 === N ? (0, e9.jsx)("option", {
                                    value: ""
                                }) : null, Array.from(L)]
                            }, B) : null]
                        })
                    }))
                };
            f7.displayName = fY;
            var he = "SelectTrigger",
                ht = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.disabled,
                        i = tG(e, ["__scopeSelect", "disabled"]),
                        o = f2(n),
                        a = f4(he, n),
                        s = a.disabled || void 0 !== r && r,
                        l = ln(t, a.onTriggerChange),
                        u = fJ(n),
                        c = tu.useRef("touch"),
                        d = tl(hF(function(e) {
                            var t = u().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.value === a.value
                                }),
                                r = hH(t, e, n);
                            void 0 !== r && a.onValueChange(r.value)
                        }), 3),
                        f = d[0],
                        h = d[1],
                        p = d[2],
                        v = function(e) {
                            s || (a.onOpenChange(!0), p()), e && (a.triggerPointerDownPosRef.current = {
                                x: Math.round(e.pageX),
                                y: Math.round(e.pageY)
                            })
                        };
                    return (0, e9.jsx)(d0, tw(tf({
                        asChild: !0
                    }, o), {
                        children: (0, e9.jsx)(uH.button, tw(tf({
                            type: "button",
                            role: "combobox",
                            "aria-controls": a.contentId,
                            "aria-expanded": a.open,
                            "aria-required": a.required,
                            "aria-autocomplete": "none",
                            dir: a.dir,
                            "data-state": a.open ? "open" : "closed",
                            disabled: s,
                            "data-disabled": s ? "" : void 0,
                            "data-placeholder": hB(a.value) ? "" : void 0
                        }, i), {
                            ref: l,
                            onClick: uP(i.onClick, function(e) {
                                e.currentTarget.focus(), "mouse" !== c.current && v(e)
                            }),
                            onPointerDown: uP(i.onPointerDown, function(e) {
                                c.current = e.pointerType;
                                var t = e.target;
                                t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), 0 === e.button && !1 === e.ctrlKey && "mouse" === e.pointerType && (v(e), e.preventDefault())
                            }),
                            onKeyDown: uP(i.onKeyDown, function(e) {
                                var t = "" !== f.current;
                                e.ctrlKey || e.altKey || e.metaKey || 1 !== e.key.length || h(e.key), (!t || " " !== e.key) && fX.includes(e.key) && (v(), e.preventDefault())
                            })
                        }))
                    }))
                });
            ht.displayName = he;
            var hn = "SelectValue",
                hr = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, e.children),
                        i = e.placeholder,
                        o = tG(e, ["__scopeSelect", "className", "style", "children", "placeholder"]),
                        a = f4(hn, n),
                        s = a.onValueNodeHasChildrenChange,
                        l = void 0 !== r,
                        u = ln(t, a.onValueNodeChange);
                    return uN(function() {
                        s(l)
                    }, [s, l]), (0, e9.jsx)(uH.span, tw(tf({}, o), {
                        ref: u,
                        style: {
                            pointerEvents: "none"
                        },
                        children: hB(a.value) ? (0, e9.jsx)(e9.Fragment, {
                            children: void 0 === i ? "" : i
                        }) : r
                    }))
                });
            hr.displayName = hn;
            var hi = tu.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = e.children,
                    r = tG(e, ["__scopeSelect", "children"]);
                return (0, e9.jsx)(uH.span, tw(tf({
                    "aria-hidden": !0
                }, r), {
                    ref: t,
                    children: n || "▼"
                }))
            });
            hi.displayName = "SelectIcon";
            var ho = function(e) {
                return (0, e9.jsx)(uU, tf({
                    asChild: !0
                }, e))
            };
            ho.displayName = "SelectPortal";
            var ha = "SelectContent",
                hs = tu.forwardRef(function(e, t) {
                    var n = f4(ha, e.__scopeSelect),
                        r = tl(tu.useState(), 2),
                        i = r[0],
                        o = r[1];
                    return (uN(function() {
                        o(new DocumentFragment)
                    }, []), n.open) ? (0, e9.jsx)(hf, tw(tf({}, e), {
                        ref: t
                    })) : i ? ai.createPortal((0, e9.jsx)(hu, {
                        scope: e.__scopeSelect,
                        children: (0, e9.jsx)(fQ.Slot, {
                            scope: e.__scopeSelect,
                            children: (0, e9.jsx)("div", {
                                children: e.children
                            })
                        })
                    }), i) : null
                });
            hs.displayName = ha;
            var hl = tl(f1(ha), 2),
                hu = hl[0],
                hc = hl[1],
                hd = uB("SelectContent.RemoveScroll"),
                hf = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.position,
                        i = void 0 === r ? "item-aligned" : r,
                        o = e.onCloseAutoFocus,
                        a = e.onEscapeKeyDown,
                        s = e.onPointerDownOutside,
                        l = e.side,
                        u = e.sideOffset,
                        c = e.align,
                        d = e.alignOffset,
                        f = e.arrowPadding,
                        h = e.collisionBoundary,
                        p = e.collisionPadding,
                        v = e.sticky,
                        m = e.hideWhenDetached,
                        g = e.avoidCollisions,
                        y = tG(e, ["__scopeSelect", "position", "onCloseAutoFocus", "onEscapeKeyDown", "onPointerDownOutside", "side", "sideOffset", "align", "alignOffset", "arrowPadding", "collisionBoundary", "collisionPadding", "sticky", "hideWhenDetached", "avoidCollisions"]),
                        b = f4(ha, n),
                        w = tl(tu.useState(null), 2),
                        x = w[0],
                        S = w[1],
                        E = tl(tu.useState(null), 2),
                        I = E[0],
                        T = E[1],
                        C = ln(t, function(e) {
                            return S(e)
                        }),
                        P = tl(tu.useState(null), 2),
                        A = P[0],
                        _ = P[1],
                        N = tl(tu.useState(null), 2),
                        R = N[0],
                        O = N[1],
                        k = fJ(n),
                        M = tl(tu.useState(!1), 2),
                        L = M[0],
                        D = M[1],
                        B = tu.useRef(!1);
                    tu.useEffect(function() {
                        if (x) return cC(x)
                    }, [x]), (0, uV.useFocusGuards)();
                    var j = tu.useCallback(function(e) {
                            var t = tK(k().map(function(e) {
                                    return e.ref.current
                                })),
                                n = t[0],
                                r = tl(t.slice(1).slice(-1), 1)[0],
                                i = document.activeElement,
                                o = !0,
                                a = !1,
                                s = void 0;
                            try {
                                for (var l, u = e[Symbol.iterator](); !(o = (l = u.next()).done); o = !0) {
                                    var c = l.value;
                                    if (c === i || (null == c || c.scrollIntoView({
                                            block: "nearest"
                                        }), c === n && I && (I.scrollTop = 0), c === r && I && (I.scrollTop = I.scrollHeight), null == c || c.focus(), document.activeElement !== i)) return
                                }
                            } catch (e) {
                                a = !0, s = e
                            } finally {
                                try {
                                    o || null == u.return || u.return()
                                } finally {
                                    if (a) throw s
                                }
                            }
                        }, [k, I]),
                        F = tu.useCallback(function() {
                            return j([A, x])
                        }, [j, A, x]);
                    tu.useEffect(function() {
                        L && F()
                    }, [L, F]);
                    var H = b.onOpenChange,
                        U = b.triggerPointerDownPosRef;
                    tu.useEffect(function() {
                        if (x) {
                            var e = {
                                    x: 0,
                                    y: 0
                                },
                                t = function(t) {
                                    var n, r, i, o;
                                    e = {
                                        x: Math.abs(Math.round(t.pageX) - (null != (n = null == (i = U.current) ? void 0 : i.x) ? n : 0)),
                                        y: Math.abs(Math.round(t.pageY) - (null != (r = null == (o = U.current) ? void 0 : o.y) ? r : 0))
                                    }
                                },
                                n = function(n) {
                                    e.x <= 10 && e.y <= 10 ? n.preventDefault() : x.contains(n.target) || H(!1), document.removeEventListener("pointermove", t), U.current = null
                                };
                            return null !== U.current && (document.addEventListener("pointermove", t), document.addEventListener("pointerup", n, {
                                    capture: !0,
                                    once: !0
                                })),
                                function() {
                                    document.removeEventListener("pointermove", t), document.removeEventListener("pointerup", n, {
                                        capture: !0
                                    })
                                }
                        }
                    }, [x, H, U]), tu.useEffect(function() {
                        var e = function() {
                            return H(!1)
                        };
                        return window.addEventListener("blur", e), window.addEventListener("resize", e),
                            function() {
                                window.removeEventListener("blur", e), window.removeEventListener("resize", e)
                            }
                    }, [H]);
                    var z = tl(hF(function(e) {
                            var t = k().filter(function(e) {
                                    return !e.disabled
                                }),
                                n = t.find(function(e) {
                                    return e.ref.current === document.activeElement
                                }),
                                r = hH(t, e, n);
                            r && setTimeout(function() {
                                return r.ref.current.focus()
                            })
                        }), 2),
                        G = z[0],
                        V = z[1],
                        W = tu.useCallback(function(e, t, n) {
                            var r = !B.current && !n;
                            (void 0 !== b.value && b.value === t || r) && (_(e), r && (B.current = !0))
                        }, [b.value]),
                        K = tu.useCallback(function() {
                            return null == x ? void 0 : x.focus()
                        }, [x]),
                        q = tu.useCallback(function(e, t, n) {
                            var r = !B.current && !n;
                            (void 0 !== b.value && b.value === t || r) && O(e)
                        }, [b.value]),
                        X = "popper" === i ? hp : hh,
                        Z = X === hp ? {
                            side: l,
                            sideOffset: u,
                            align: c,
                            alignOffset: d,
                            arrowPadding: f,
                            collisionBoundary: h,
                            collisionPadding: p,
                            sticky: v,
                            hideWhenDetached: m,
                            avoidCollisions: g
                        } : {};
                    return (0, e9.jsx)(hu, {
                        scope: n,
                        content: x,
                        viewport: I,
                        onViewportChange: T,
                        itemRefCallback: W,
                        selectedItem: A,
                        onItemLeave: K,
                        itemTextRefCallback: q,
                        focusSelectedItem: F,
                        selectedItemText: R,
                        position: i,
                        isPositioned: L,
                        searchRef: G,
                        children: (0, e9.jsx)(cb, {
                            as: hd,
                            allowPinchZoom: !0,
                            children: (0, e9.jsx)(uD.FocusScope, {
                                asChild: !0,
                                trapped: b.open,
                                onMountAutoFocus: function(e) {
                                    e.preventDefault()
                                },
                                onUnmountAutoFocus: uP(o, function(e) {
                                    var t;
                                    null == (t = b.trigger) || t.focus({
                                        preventScroll: !0
                                    }), e.preventDefault()
                                }),
                                children: (0, e9.jsx)(i2.DismissableLayer, {
                                    asChild: !0,
                                    disableOutsidePointerEvents: !0,
                                    onEscapeKeyDown: a,
                                    onPointerDownOutside: s,
                                    onFocusOutside: function(e) {
                                        return e.preventDefault()
                                    },
                                    onDismiss: function() {
                                        return b.onOpenChange(!1)
                                    },
                                    children: (0, e9.jsx)(X, tw(tf({
                                        role: "listbox",
                                        id: b.contentId,
                                        "data-state": b.open ? "open" : "closed",
                                        dir: b.dir,
                                        onContextMenu: function(e) {
                                            return e.preventDefault()
                                        }
                                    }, y, Z), {
                                        onPlaced: function() {
                                            return D(!0)
                                        },
                                        ref: C,
                                        style: tf({
                                            display: "flex",
                                            flexDirection: "column",
                                            outline: "none"
                                        }, y.style),
                                        onKeyDown: uP(y.onKeyDown, function(e) {
                                            var t = e.ctrlKey || e.altKey || e.metaKey;
                                            if ("Tab" === e.key && e.preventDefault(), t || 1 !== e.key.length || V(e.key), ["ArrowUp", "ArrowDown", "Home", "End"].includes(e.key)) {
                                                var n = k().filter(function(e) {
                                                    return !e.disabled
                                                }).map(function(e) {
                                                    return e.ref.current
                                                });
                                                if (["ArrowUp", "End"].includes(e.key) && (n = n.slice().reverse()), ["ArrowUp", "ArrowDown"].includes(e.key)) {
                                                    var r = e.target,
                                                        i = n.indexOf(r);
                                                    n = n.slice(i + 1)
                                                }
                                                setTimeout(function() {
                                                    return j(n)
                                                }), e.preventDefault()
                                            }
                                        })
                                    }))
                                })
                            })
                        })
                    })
                });
            hf.displayName = "SelectContentImpl";
            var hh = tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onPlaced,
                    i = tG(e, ["__scopeSelect", "onPlaced"]),
                    o = f4(ha, n),
                    a = hc(ha, n),
                    s = tl(tu.useState(null), 2),
                    l = s[0],
                    u = s[1],
                    c = tl(tu.useState(null), 2),
                    d = c[0],
                    f = c[1],
                    h = ln(t, function(e) {
                        return f(e)
                    }),
                    p = fJ(n),
                    v = tu.useRef(!1),
                    m = tu.useRef(!0),
                    g = a.viewport,
                    y = a.selectedItem,
                    b = a.selectedItemText,
                    w = a.focusSelectedItem,
                    x = tu.useCallback(function() {
                        if (o.trigger && o.valueNode && l && d && g && y && b) {
                            var e = o.trigger.getBoundingClientRect(),
                                t = d.getBoundingClientRect(),
                                n = o.valueNode.getBoundingClientRect(),
                                i = b.getBoundingClientRect();
                            if ("rtl" !== o.dir) {
                                var a = i.left - t.left,
                                    s = n.left - a,
                                    u = e.left - s,
                                    c = e.width + u,
                                    f = Math.max(c, t.width),
                                    h = fV(s, [10, Math.max(10, window.innerWidth - 10 - f)]);
                                l.style.minWidth = c + "px", l.style.left = h + "px"
                            } else {
                                var m = t.right - i.right,
                                    w = window.innerWidth - n.right - m,
                                    x = window.innerWidth - e.right - w,
                                    S = e.width + x,
                                    E = Math.max(S, t.width),
                                    I = fV(w, [10, Math.max(10, window.innerWidth - 10 - E)]);
                                l.style.minWidth = S + "px", l.style.right = I + "px"
                            }
                            var T = p(),
                                C = window.innerHeight - 20,
                                P = g.scrollHeight,
                                A = window.getComputedStyle(d),
                                _ = parseInt(A.borderTopWidth, 10),
                                N = parseInt(A.paddingTop, 10),
                                R = parseInt(A.borderBottomWidth, 10),
                                O = _ + N + P + parseInt(A.paddingBottom, 10) + R,
                                k = Math.min(5 * y.offsetHeight, O),
                                M = window.getComputedStyle(g),
                                L = parseInt(M.paddingTop, 10),
                                D = parseInt(M.paddingBottom, 10),
                                B = e.top + e.height / 2 - 10,
                                j = y.offsetHeight / 2,
                                F = _ + N + (y.offsetTop + j);
                            if (F <= B) {
                                var H = T.length > 0 && y === T[T.length - 1].ref.current;
                                l.style.bottom = "0px";
                                var U = Math.max(C - B, j + (H ? D : 0) + (d.clientHeight - g.offsetTop - g.offsetHeight) + R);
                                l.style.height = F + U + "px"
                            } else {
                                var z = T.length > 0 && y === T[0].ref.current;
                                l.style.top = "0px";
                                var G = Math.max(B, _ + g.offsetTop + (z ? L : 0) + j);
                                l.style.height = G + (O - F) + "px", g.scrollTop = F - B + g.offsetTop
                            }
                            l.style.margin = "".concat(10, "px 0"), l.style.minHeight = k + "px", l.style.maxHeight = C + "px", null == r || r(), requestAnimationFrame(function() {
                                return v.current = !0
                            })
                        }
                    }, [p, o.trigger, o.valueNode, l, d, g, y, b, o.dir, r]);
                uN(function() {
                    return x()
                }, [x]);
                var S = tl(tu.useState(), 2),
                    E = S[0],
                    I = S[1];
                uN(function() {
                    d && I(window.getComputedStyle(d).zIndex)
                }, [d]);
                var T = tu.useCallback(function(e) {
                    e && !0 === m.current && (x(), null == w || w(), m.current = !1)
                }, [x, w]);
                return (0, e9.jsx)(hm, {
                    scope: n,
                    contentWrapper: l,
                    shouldExpandOnScrollRef: v,
                    onScrollButtonChange: T,
                    children: (0, e9.jsx)("div", {
                        ref: u,
                        style: {
                            display: "flex",
                            flexDirection: "column",
                            position: "fixed",
                            zIndex: E
                        },
                        children: (0, e9.jsx)(uH.div, tw(tf({}, i), {
                            ref: h,
                            style: tf({
                                boxSizing: "border-box",
                                maxHeight: "100%"
                            }, i.style)
                        }))
                    })
                })
            });
            hh.displayName = "SelectItemAlignedPosition";
            var hp = tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.align,
                    i = e.collisionPadding,
                    o = tG(e, ["__scopeSelect", "align", "collisionPadding"]),
                    a = f2(n);
                return (0, e9.jsx)(d4, tw(tf({}, a, o), {
                    ref: t,
                    align: void 0 === r ? "start" : r,
                    collisionPadding: void 0 === i ? 10 : i,
                    style: tf({
                        boxSizing: "border-box"
                    }, o.style, {
                        "--radix-select-content-transform-origin": "var(--radix-popper-transform-origin)",
                        "--radix-select-content-available-width": "var(--radix-popper-available-width)",
                        "--radix-select-content-available-height": "var(--radix-popper-available-height)",
                        "--radix-select-trigger-width": "var(--radix-popper-anchor-width)",
                        "--radix-select-trigger-height": "var(--radix-popper-anchor-height)"
                    })
                }))
            });
            hp.displayName = "SelectPopperPosition";
            var hv = tl(f1(ha, {}), 2),
                hm = hv[0],
                hg = hv[1],
                hy = "SelectViewport",
                hb = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.nonce,
                        i = tG(e, ["__scopeSelect", "nonce"]),
                        o = hc(hy, n),
                        a = hg(hy, n),
                        s = ln(t, o.onViewportChange),
                        l = tu.useRef(0);
                    return (0, e9.jsxs)(e9.Fragment, {
                        children: [(0, e9.jsx)("style", {
                            dangerouslySetInnerHTML: {
                                __html: "[data-radix-select-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-select-viewport]::-webkit-scrollbar{display:none}"
                            },
                            nonce: r
                        }), (0, e9.jsx)(fQ.Slot, {
                            scope: n,
                            children: (0, e9.jsx)(uH.div, tw(tf({
                                "data-radix-select-viewport": "",
                                role: "presentation"
                            }, i), {
                                ref: s,
                                style: tf({
                                    position: "relative",
                                    flex: 1,
                                    overflow: "hidden auto"
                                }, i.style),
                                onScroll: uP(i.onScroll, function(e) {
                                    var t = e.currentTarget,
                                        n = a.contentWrapper,
                                        r = a.shouldExpandOnScrollRef;
                                    if ((null == r ? void 0 : r.current) && n) {
                                        var i = Math.abs(l.current - t.scrollTop);
                                        if (i > 0) {
                                            var o = window.innerHeight - 20,
                                                s = Math.max(parseFloat(n.style.minHeight), parseFloat(n.style.height));
                                            if (s < o) {
                                                var u = s + i,
                                                    c = Math.min(o, u),
                                                    d = u - c;
                                                n.style.height = c + "px", "0px" === n.style.bottom && (t.scrollTop = d > 0 ? d : 0, n.style.justifyContent = "flex-end")
                                            }
                                        }
                                    }
                                    l.current = t.scrollTop
                                })
                            }))
                        })]
                    })
                });
            hb.displayName = hy;
            var hw = "SelectGroup",
                hx = tl(f1(hw), 2),
                hS = hx[0],
                hE = hx[1];
            tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tG(e, ["__scopeSelect"]),
                    i = uk();
                return (0, e9.jsx)(hS, {
                    scope: n,
                    id: i,
                    children: (0, e9.jsx)(uH.div, tw(tf({
                        role: "group",
                        "aria-labelledby": i
                    }, r), {
                        ref: t
                    }))
                })
            }).displayName = hw;
            var hI = "SelectLabel";
            tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tG(e, ["__scopeSelect"]),
                    i = hE(hI, n);
                return (0, e9.jsx)(uH.div, tw(tf({
                    id: i.id
                }, r), {
                    ref: t
                }))
            }).displayName = hI;
            var hT = "SelectItem",
                hC = tl(f1(hT), 2),
                hP = hC[0],
                hA = hC[1],
                h_ = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = e.value,
                        i = e.disabled,
                        o = void 0 !== i && i,
                        a = e.textValue,
                        s = tG(e, ["__scopeSelect", "value", "disabled", "textValue"]),
                        l = f4(hT, n),
                        u = hc(hT, n),
                        c = l.value === r,
                        d = tl(tu.useState(null != a ? a : ""), 2),
                        f = d[0],
                        h = d[1],
                        p = tl(tu.useState(!1), 2),
                        v = p[0],
                        m = p[1],
                        g = ln(t, function(e) {
                            var t;
                            return null == (t = u.itemRefCallback) ? void 0 : t.call(u, e, r, o)
                        }),
                        y = uk(),
                        b = tu.useRef("touch"),
                        w = function() {
                            o || (l.onValueChange(r), l.onOpenChange(!1))
                        };
                    if ("" === r) throw Error("A <Select.Item /> must have a value prop that is not an empty string. This is because the Select value can be set to an empty string to clear the selection and show the placeholder.");
                    return (0, e9.jsx)(hP, {
                        scope: n,
                        value: r,
                        disabled: o,
                        textId: y,
                        isSelected: c,
                        onItemTextChange: tu.useCallback(function(e) {
                            h(function(t) {
                                var n;
                                return t || (null != (n = null == e ? void 0 : e.textContent) ? n : "").trim()
                            })
                        }, []),
                        children: (0, e9.jsx)(fQ.ItemSlot, {
                            scope: n,
                            value: r,
                            disabled: o,
                            textValue: f,
                            children: (0, e9.jsx)(uH.div, tw(tf({
                                role: "option",
                                "aria-labelledby": y,
                                "data-highlighted": v ? "" : void 0,
                                "aria-selected": c && v,
                                "data-state": c ? "checked" : "unchecked",
                                "aria-disabled": o || void 0,
                                "data-disabled": o ? "" : void 0,
                                tabIndex: o ? void 0 : -1
                            }, s), {
                                ref: g,
                                onFocus: uP(s.onFocus, function() {
                                    return m(!0)
                                }),
                                onBlur: uP(s.onBlur, function() {
                                    return m(!1)
                                }),
                                onClick: uP(s.onClick, function() {
                                    "mouse" !== b.current && w()
                                }),
                                onPointerUp: uP(s.onPointerUp, function() {
                                    "mouse" === b.current && w()
                                }),
                                onPointerDown: uP(s.onPointerDown, function(e) {
                                    b.current = e.pointerType
                                }),
                                onPointerMove: uP(s.onPointerMove, function(e) {
                                    if (b.current = e.pointerType, o) {
                                        var t;
                                        null == (t = u.onItemLeave) || t.call(u)
                                    } else "mouse" === b.current && e.currentTarget.focus({
                                        preventScroll: !0
                                    })
                                }),
                                onPointerLeave: uP(s.onPointerLeave, function(e) {
                                    if (e.currentTarget === document.activeElement) {
                                        var t;
                                        null == (t = u.onItemLeave) || t.call(u)
                                    }
                                }),
                                onKeyDown: uP(s.onKeyDown, function(e) {
                                    var t;
                                    ((null == (t = u.searchRef) ? void 0 : t.current) === "" || " " !== e.key) && (fZ.includes(e.key) && w(), " " === e.key && e.preventDefault())
                                })
                            }))
                        })
                    })
                });
            h_.displayName = hT;
            var hN = "SelectItemText",
                hR = tu.forwardRef(function(e, t) {
                    var n = e.__scopeSelect,
                        r = (e.className, e.style, tG(e, ["__scopeSelect", "className", "style"])),
                        i = f4(hN, n),
                        o = hc(hN, n),
                        a = hA(hN, n),
                        s = f9(hN, n),
                        l = tl(tu.useState(null), 2),
                        u = l[0],
                        c = l[1],
                        d = ln(t, function(e) {
                            return c(e)
                        }, a.onItemTextChange, function(e) {
                            var t;
                            return null == (t = o.itemTextRefCallback) ? void 0 : t.call(o, e, a.value, a.disabled)
                        }),
                        f = null == u ? void 0 : u.textContent,
                        h = tu.useMemo(function() {
                            return (0, e9.jsx)("option", {
                                value: a.value,
                                disabled: a.disabled,
                                children: f
                            }, a.value)
                        }, [a.disabled, a.value, f]),
                        p = s.onNativeOptionAdd,
                        v = s.onNativeOptionRemove;
                    return uN(function() {
                        return p(h),
                            function() {
                                return v(h)
                            }
                    }, [p, v, h]), (0, e9.jsxs)(e9.Fragment, {
                        children: [(0, e9.jsx)(uH.span, tw(tf({
                            id: a.textId
                        }, r), {
                            ref: d
                        })), a.isSelected && i.valueNode && !i.valueNodeHasChildren ? ai.createPortal(r.children, i.valueNode) : null]
                    })
                });
            hR.displayName = hN;
            var hO = "SelectItemIndicator";
            tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tG(e, ["__scopeSelect"]);
                return hA(hO, n).isSelected ? (0, e9.jsx)(uH.span, tw(tf({
                    "aria-hidden": !0
                }, r), {
                    ref: t
                })) : null
            }).displayName = hO;
            var hk = "SelectScrollUpButton";
            tu.forwardRef(function(e, t) {
                var n = hc(hk, e.__scopeSelect),
                    r = hg(hk, e.__scopeSelect),
                    i = tl(tu.useState(!1), 2),
                    o = i[0],
                    a = i[1],
                    s = ln(t, r.onScrollButtonChange);
                return uN(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                a(t.scrollTop > 0)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), o ? (0, e9.jsx)(hL, tw(tf({}, e), {
                    ref: s,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop - t.offsetHeight)
                    }
                })) : null
            }).displayName = hk;
            var hM = "SelectScrollDownButton";
            tu.forwardRef(function(e, t) {
                var n = hc(hM, e.__scopeSelect),
                    r = hg(hM, e.__scopeSelect),
                    i = tl(tu.useState(!1), 2),
                    o = i[0],
                    a = i[1],
                    s = ln(t, r.onScrollButtonChange);
                return uN(function() {
                    if (n.viewport && n.isPositioned) {
                        var e = function() {
                                var e = t.scrollHeight - t.clientHeight;
                                a(Math.ceil(t.scrollTop) < e)
                            },
                            t = n.viewport;
                        return e(), t.addEventListener("scroll", e),
                            function() {
                                return t.removeEventListener("scroll", e)
                            }
                    }
                }, [n.viewport, n.isPositioned]), o ? (0, e9.jsx)(hL, tw(tf({}, e), {
                    ref: s,
                    onAutoScroll: function() {
                        var e = n.viewport,
                            t = n.selectedItem;
                        e && t && (e.scrollTop = e.scrollTop + t.offsetHeight)
                    }
                })) : null
            }).displayName = hM;
            var hL = tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = e.onAutoScroll,
                    i = tG(e, ["__scopeSelect", "onAutoScroll"]),
                    o = hc("SelectScrollButton", n),
                    a = tu.useRef(null),
                    s = fJ(n),
                    l = tu.useCallback(function() {
                        null !== a.current && (window.clearInterval(a.current), a.current = null)
                    }, []);
                return tu.useEffect(function() {
                    return function() {
                        return l()
                    }
                }, [l]), uN(function() {
                    var e, t = s().find(function(e) {
                        return e.ref.current === document.activeElement
                    });
                    null == t || null == (e = t.ref.current) || e.scrollIntoView({
                        block: "nearest"
                    })
                }, [s]), (0, e9.jsx)(uH.div, tw(tf({
                    "aria-hidden": !0
                }, i), {
                    ref: t,
                    style: tf({
                        flexShrink: 0
                    }, i.style),
                    onPointerDown: uP(i.onPointerDown, function() {
                        null === a.current && (a.current = window.setInterval(r, 50))
                    }),
                    onPointerMove: uP(i.onPointerMove, function() {
                        var e;
                        null == (e = o.onItemLeave) || e.call(o), null === a.current && (a.current = window.setInterval(r, 50))
                    }),
                    onPointerLeave: uP(i.onPointerLeave, function() {
                        l()
                    })
                }))
            });
            tu.forwardRef(function(e, t) {
                e.__scopeSelect;
                var n = tG(e, ["__scopeSelect"]);
                return (0, e9.jsx)(uH.div, tw(tf({
                    "aria-hidden": !0
                }, n), {
                    ref: t
                }))
            }).displayName = "SelectSeparator";
            var hD = "SelectArrow";

            function hB(e) {
                return "" === e || void 0 === e
            }
            tu.forwardRef(function(e, t) {
                var n = e.__scopeSelect,
                    r = tG(e, ["__scopeSelect"]),
                    i = f2(n),
                    o = f4(hD, n),
                    a = hc(hD, n);
                return o.open && "popper" === a.position ? (0, e9.jsx)(d9, tw(tf({}, i, r), {
                    ref: t
                })) : null
            }).displayName = hD;
            var hj = tu.forwardRef(function(e, t) {
                var n, r = e.value,
                    i = tG(e, ["value"]),
                    o = tu.useRef(null),
                    a = ln(t, o),
                    s = (n = tu.useRef({
                        value: r,
                        previous: r
                    }), tu.useMemo(function() {
                        return n.current.value !== r && (n.current.previous = n.current.value, n.current.value = r), n.current.previous
                    }, [r]));
                return tu.useEffect(function() {
                    var e = o.current,
                        t = Object.getOwnPropertyDescriptor(window.HTMLSelectElement.prototype, "value").set;
                    if (s !== r && t) {
                        var n = new Event("change", {
                            bubbles: !0
                        });
                        t.call(e, r), e.dispatchEvent(n)
                    }
                }, [s, r]), (0, e9.jsx)(fq, {
                    asChild: !0,
                    children: (0, e9.jsx)("select", tw(tf({}, i), {
                        ref: a,
                        defaultValue: r
                    }))
                })
            });

            function hF(e) {
                var t = uM(e),
                    n = tu.useRef(""),
                    r = tu.useRef(0),
                    i = tu.useCallback(function(e) {
                        var i = n.current + e;
                        t(i),
                            function e(t) {
                                n.current = t, window.clearTimeout(r.current), "" !== t && (r.current = window.setTimeout(function() {
                                    return e("")
                                }, 1e3))
                            }(i)
                    }, [t]),
                    o = tu.useCallback(function() {
                        n.current = "", window.clearTimeout(r.current)
                    }, []);
                return tu.useEffect(function() {
                    return function() {
                        return window.clearTimeout(r.current)
                    }
                }, []), [n, i, o]
            }

            function hH(e, t, n) {
                var r, i, o = t.length > 1 && Array.from(t).every(function(e) {
                        return e === t[0]
                    }) ? t[0] : t,
                    a = n ? e.indexOf(n) : -1,
                    s = (r = e, i = Math.max(a, 0), r.map(function(e, t) {
                        return r[(i + t) % r.length]
                    }));
                1 === o.length && (s = s.filter(function(e) {
                    return e !== n
                }));
                var l = s.find(function(e) {
                    return e.textValue.toLowerCase().startsWith(o.toLowerCase())
                });
                return l !== n ? l : void 0
            }
            hj.displayName = "BubbleSelect";
            var hU = (0, tu.createContext)(null),
                hz = {
                    XSmall: "size-300",
                    Small: "size-400",
                    Medium: "size-500",
                    Large: "size-600"
                },
                hG = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                hV = {
                    XSmall: "text-title-small",
                    Small: "text-title-small",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                hW = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                hK = {
                    XSmall: "gap-xsmall",
                    Small: "gap-small",
                    Medium: "gap-small",
                    Large: "gap-small"
                },
                hq = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                hX = {
                    XSmall: "height-600",
                    Small: "height-800",
                    Medium: "height-1000",
                    Large: "height-1200"
                };

            function hZ(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }(0, tu.forwardRef)(function(e, t) {
                var n = e.label,
                    r = e.labelTooltip,
                    i = e.ariaLabelledBy,
                    o = e.ariaLabel,
                    a = e.className,
                    s = e.size,
                    l = e.variant,
                    u = void 0 === l ? "Standard" : l,
                    c = e.value,
                    d = e.placeholder,
                    f = e.isDisabled,
                    h = e.hasError,
                    p = e.hint,
                    v = e.onValueChange,
                    m = e.onOpenChange,
                    g = e.children,
                    y = fH(),
                    b = (0, tu.useMemo)(function() {
                        return {
                            size: s
                        }
                    }, [s]),
                    w = n ? tc().createElement("span", {
                        id: y,
                        className: iX(hV[s], "content-emphasis")
                    }, n) : null;
                return tc().createElement(hU.Provider, {
                    value: b
                }, tc().createElement("div", {
                    className: iX("flex flex-col", f && ["opacity-[0.5]", "pointer-events-none"], hK[s], a)
                }, w && (r ? tc().createElement("div", {
                    className: "flex items-center gap-xsmall"
                }, w, tc().createElement(fU, r)) : w), tc().createElement(f7, {
                    value: c,
                    disabled: f,
                    onValueChange: v,
                    onOpenChange: m
                }, tc().createElement(ht, {
                    className: iX("relative clip group/interactable outline-none", "foundation-web-input flex items-center justify-between width-full cursor-pointer", fz[u], fG[u], hq[s], hX[s], hG[s], hW[s], h ? "stroke-system-alert focus-within:stroke-system-alert" : "stroke-contrast-alpha focus-within:stroke-system-emphasis", void 0 === c ? "content-muted" : "content-default"),
                    ref: t,
                    "aria-labelledby": n ? y : i,
                    "aria-label": o
                }, tc().createElement(s4, null), tc().createElement("div", {
                    className: "grow-1 text-truncate-split text-align-x-left"
                }, tc().createElement(hr, {
                    placeholder: d
                })), tc().createElement(hi, {
                    className: iX(hz[s], "icon icon-regular-chevron-large-down content-default")
                })), tc().createElement(ho, null, tc().createElement(hs, {
                    position: "popper",
                    className: "padding-y-small foundation-web-portal-zindex",
                    style: {
                        maxHeight: "var(--radix-select-content-available-height)"
                    }
                }, g))), p && tc().createElement("span", {
                    className: iX("text-caption-small", {
                        "content-system-alert": h,
                        "content-default": !h
                    })
                }, p)))
            }).displayName = "Dropdown", "u" > typeof window && window.document && window.document.createElement;
            t_(Map);
            var hY = tu[" useInsertionEffect ".trim().toString()] || uN;
            Symbol("RADIX:SYNC_STATE");
            var h$ = "rovingFocusGroup.onEntryFocus",
                hQ = {
                    bubbles: !1,
                    cancelable: !0
                },
                hJ = "RovingFocusGroup",
                h0 = tl((e_ = (eA = tl(uA(eP = hJ + "CollectionProvider"), 2))[0], eN = eA[1], eO = (eR = tl(e_(eP, {
                    collectionRef: {
                        current: null
                    },
                    itemMap: new Map
                }), 2))[0], ek = eR[1], (eM = function(e) {
                    var t = e.scope,
                        n = e.children,
                        r = tc().useRef(null),
                        i = tc().useRef(new Map).current;
                    return (0, e9.jsx)(eO, {
                        scope: t,
                        itemMap: i,
                        collectionRef: r,
                        children: n
                    })
                }).displayName = eP, eD = c6(eL = hJ + "CollectionSlot"), (eB = tc().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = ln(t, ek(eL, n).collectionRef);
                    return (0, e9.jsx)(eD, {
                        ref: i,
                        children: r
                    })
                })).displayName = eL, eF = "data-radix-collection-item", eH = c6(ej = hJ + "CollectionItemSlot"), (eU = tc().forwardRef(function(e, t) {
                    var n = e.scope,
                        r = e.children,
                        i = tG(e, ["scope", "children"]),
                        o = tc().useRef(null),
                        a = ln(t, o),
                        s = ek(ej, n);
                    return tc().useEffect(function() {
                        return s.itemMap.set(o, tf({
                                ref: o
                            }, i)),
                            function() {
                                s.itemMap.delete(o)
                            }
                    }), (0, e9.jsx)(eH, tw(tf({}, td({}, eF, "")), {
                        ref: a,
                        children: r
                    }))
                })).displayName = ej, [{
                    Provider: eM,
                    Slot: eB,
                    ItemSlot: eU
                }, function(e) {
                    var t = ek(hJ + "CollectionConsumer", e);
                    return tc().useCallback(function() {
                        var e = t.collectionRef.current;
                        if (!e) return [];
                        var n = Array.from(e.querySelectorAll("[".concat(eF, "]")));
                        return Array.from(t.itemMap.values()).sort(function(e, t) {
                            return n.indexOf(e.ref.current) - n.indexOf(t.ref.current)
                        })
                    }, [t.collectionRef, t.itemMap])
                }, eN]), 3),
                h1 = h0[0],
                h2 = h0[1],
                h5 = tl(uA(hJ, [h0[2]]), 2),
                h3 = h5[0];
            h5[1];
            var h4 = tl(h3(hJ), 2),
                h6 = h4[0],
                h8 = h4[1],
                h9 = tu.forwardRef(function(e, t) {
                    return (0, e9.jsx)(h1.Provider, {
                        scope: e.__scopeRovingFocusGroup,
                        children: (0, e9.jsx)(h1.Slot, {
                            scope: e.__scopeRovingFocusGroup,
                            children: (0, e9.jsx)(h7, tw(tf({}, e), {
                                ref: t
                            }))
                        })
                    })
                });
            h9.displayName = hJ;
            var h7 = tu.forwardRef(function(e, t) {
                    var n, r, o, a, s, l, u, c, d, f, h, p, v, m, g, y, b, w, x, S, E = e.__scopeRovingFocusGroup,
                        I = e.orientation,
                        T = e.loop,
                        C = e.dir,
                        P = e.currentTabStopId,
                        A = e.defaultCurrentTabStopId,
                        _ = e.onCurrentTabStopIdChange,
                        N = e.onEntryFocus,
                        R = e.preventScrollOnEntryFocus,
                        O = void 0 !== R && R,
                        k = tG(e, ["__scopeRovingFocusGroup", "orientation", "loop", "dir", "currentTabStopId", "defaultCurrentTabStopId", "onCurrentTabStopIdChange", "onEntryFocus", "preventScrollOnEntryFocus"]),
                        M = tu.useRef(null),
                        L = ln(t, M),
                        D = fK(C),
                        B = tl((f = (d = {
                            prop: P,
                            defaultProp: null != A ? A : null,
                            onChange: _,
                            caller: hJ
                        }).prop, h = d.defaultProp, p = d.onChange, v = d.caller, g = (m = tl((r = (n = {
                            defaultProp: h,
                            onChange: void 0 === p ? function() {} : p
                        }).defaultProp, o = n.onChange, s = (a = tl(tu.useState(r), 2))[0], l = a[1], u = tu.useRef(s), c = tu.useRef(o), hY(function() {
                            c.current = o
                        }, [o]), tu.useEffect(function() {
                            if (u.current !== s) {
                                var e;
                                null == (e = c.current) || e.call(c, s), u.current = s
                            }
                        }, [s, u]), [s, l, c]), 3))[0], y = m[1], b = m[2], x = (w = void 0 !== f) ? f : g, S = tu.useRef(void 0 !== f), tu.useEffect(function() {
                            var e = S.current;
                            if (e !== w) {
                                var t = w ? "controlled" : "uncontrolled";
                                console.warn("".concat(v, " is changing from ").concat(e ? "controlled" : "uncontrolled", " to ").concat(t, ". Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component."))
                            }
                            S.current = w
                        }, [w, v]), [x, tu.useCallback(function(e) {
                            if (w) {
                                var t, n = "function" == typeof e ? e(f) : e;
                                n !== f && (null == (t = b.current) || t.call(b, n))
                            } else y(e)
                        }, [w, f, y, b])]), 2),
                        j = B[0],
                        F = B[1],
                        H = tl(tu.useState(!1), 2),
                        U = H[0],
                        z = H[1],
                        G = uM(N),
                        V = h2(E),
                        W = tu.useRef(!1),
                        K = tl(tu.useState(0), 2),
                        q = K[0],
                        X = K[1];
                    return tu.useEffect(function() {
                        var e = M.current;
                        if (e) return e.addEventListener(h$, G),
                            function() {
                                return e.removeEventListener(h$, G)
                            }
                    }, [G]), (0, e9.jsx)(h6, {
                        scope: E,
                        orientation: I,
                        dir: D,
                        loop: void 0 !== T && T,
                        currentTabStopId: j,
                        onItemFocus: tu.useCallback(function(e) {
                            return F(e)
                        }, [F]),
                        onItemShiftTab: tu.useCallback(function() {
                            return z(!0)
                        }, []),
                        onFocusableItemAdd: tu.useCallback(function() {
                            return X(function(e) {
                                return e + 1
                            })
                        }, []),
                        onFocusableItemRemove: tu.useCallback(function() {
                            return X(function(e) {
                                return e - 1
                            })
                        }, []),
                        children: (0, e9.jsx)(c7.div, tw(tf({
                            tabIndex: U || 0 === q ? -1 : 0,
                            "data-orientation": I
                        }, k), {
                            ref: L,
                            style: tf({
                                outline: "none"
                            }, e.style),
                            onMouseDown: hZ(e.onMouseDown, function() {
                                W.current = !0
                            }),
                            onFocus: hZ(e.onFocus, function(e) {
                                var t = !W.current;
                                if (e.target === e.currentTarget && t && !U) {
                                    var n = new CustomEvent(h$, hQ);
                                    if (e.currentTarget.dispatchEvent(n), !n.defaultPrevented) {
                                        var r = V().filter(function(e) {
                                            return e.focusable
                                        });
                                        pr([r.find(function(e) {
                                            return e.active
                                        }), r.find(function(e) {
                                            return e.id === j
                                        })].concat(i(r)).filter(Boolean).map(function(e) {
                                            return e.ref.current
                                        }), O)
                                    }
                                }
                                W.current = !1
                            }),
                            onBlur: hZ(e.onBlur, function() {
                                return z(!1)
                            })
                        }))
                    })
                }),
                pe = "RovingFocusGroupItem",
                pt = tu.forwardRef(function(e, t) {
                    var n = e.__scopeRovingFocusGroup,
                        r = e.focusable,
                        i = void 0 === r || r,
                        o = e.active,
                        a = e.tabStopId,
                        s = e.children,
                        l = tG(e, ["__scopeRovingFocusGroup", "focusable", "active", "tabStopId", "children"]),
                        u = uk(),
                        c = a || u,
                        d = h8(pe, n),
                        f = d.currentTabStopId === c,
                        h = h2(n),
                        p = d.onFocusableItemAdd,
                        v = d.onFocusableItemRemove,
                        m = d.currentTabStopId;
                    return tu.useEffect(function() {
                        if (i) return p(),
                            function() {
                                return v()
                            }
                    }, [i, p, v]), (0, e9.jsx)(h1.ItemSlot, {
                        scope: n,
                        id: c,
                        focusable: i,
                        active: void 0 !== o && o,
                        children: (0, e9.jsx)(c7.span, tw(tf({
                            tabIndex: f ? 0 : -1,
                            "data-orientation": d.orientation
                        }, l), {
                            ref: t,
                            onMouseDown: hZ(e.onMouseDown, function(e) {
                                i ? d.onItemFocus(c) : e.preventDefault()
                            }),
                            onFocus: hZ(e.onFocus, function() {
                                return d.onItemFocus(c)
                            }),
                            onKeyDown: hZ(e.onKeyDown, function(e) {
                                if ("Tab" === e.key && e.shiftKey) return void d.onItemShiftTab();
                                if (e.target === e.currentTarget) {
                                    var t = function(e, t, n) {
                                        var r, i = (r = e.key, "rtl" !== n ? r : "ArrowLeft" === r ? "ArrowRight" : "ArrowRight" === r ? "ArrowLeft" : r);
                                        if (!("vertical" === t && ["ArrowLeft", "ArrowRight"].includes(i)) && !("horizontal" === t && ["ArrowUp", "ArrowDown"].includes(i))) return pn[i]
                                    }(e, d.orientation, d.dir);
                                    if (void 0 !== t) {
                                        if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
                                        e.preventDefault();
                                        var n = h().filter(function(e) {
                                            return e.focusable
                                        }).map(function(e) {
                                            return e.ref.current
                                        });
                                        if ("last" === t) n.reverse();
                                        else if ("prev" === t || "next" === t) {
                                            "prev" === t && n.reverse();
                                            var r, i, o = n.indexOf(e.currentTarget);
                                            n = d.loop ? (r = n, i = o + 1, r.map(function(e, t) {
                                                return r[(i + t) % r.length]
                                            })) : n.slice(o + 1)
                                        }
                                        setTimeout(function() {
                                            return pr(n)
                                        })
                                    }
                                }
                            }),
                            children: "function" == typeof s ? s({
                                isCurrentTabStop: f,
                                hasTabStop: null != m
                            }) : s
                        }))
                    })
                });
            pt.displayName = pe;
            var pn = {
                ArrowLeft: "prev",
                ArrowUp: "prev",
                ArrowRight: "next",
                ArrowDown: "next",
                PageUp: "first",
                Home: "first",
                PageDown: "last",
                End: "last"
            };

            function pr(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = document.activeElement,
                    r = !0,
                    i = !1,
                    o = void 0;
                try {
                    for (var a, s = e[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) {
                        var l = a.value;
                        if (l === n || (l.focus({
                                preventScroll: t
                            }), document.activeElement !== n)) return
                    }
                } catch (e) {
                    i = !0, o = e
                } finally {
                    try {
                        r || null == s.return || s.return()
                    } finally {
                        if (i) throw o
                    }
                }
            }
            var pi = {
                    XSmall: "radius-medium",
                    Small: "radius-large",
                    Medium: "radius-large",
                    Large: "radius-large"
                },
                po = {
                    XSmall: "padding-x-medium",
                    Small: "padding-x-medium",
                    Medium: "padding-x-medium",
                    Large: "padding-x-large"
                },
                pa = {
                    XSmall: "padding-y-xsmall",
                    Small: "padding-y-small",
                    Medium: "padding-y-small",
                    Large: "padding-y-medium"
                },
                ps = {
                    XSmall: "gap-x-medium",
                    Small: "gap-x-medium",
                    Medium: "gap-x-medium",
                    Large: "gap-x-large"
                },
                pl = {
                    XSmall: "gap-y-xxsmall",
                    Small: "gap-y-xxsmall",
                    Medium: "gap-y-xsmall",
                    Large: "gap-y-xsmall"
                },
                pu = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                pc = {
                    XSmall: "radius-small",
                    Small: "radius-medium",
                    Medium: "radius-medium",
                    Large: "radius-medium"
                },
                pd = (0, tu.createContext)(null),
                pf = function() {
                    var e = (0, tu.useContext)(pd);
                    if (!e) throw Error("Menu components must be used within a Menu");
                    return e
                },
                ph = function(e) {
                    var t, n = e.children,
                        r = e.className,
                        i = e.size,
                        o = (0, tu.useContext)(hU),
                        a = o ? "dropdown" : "standalone",
                        s = null != (t = null != i ? i : null == o ? void 0 : o.size) ? t : "Medium",
                        l = (0, tu.useMemo)(function() {
                            return {
                                size: s,
                                mode: a
                            }
                        }, [s, a]),
                        u = iX("foundation-web-menu bg-surface-100 stroke-standard stroke-default shadow-transient-high", pi[s], r),
                        c = "standalone" === a ? tc().createElement(h9, {
                            asChild: !0,
                            orientation: "vertical",
                            loop: !0
                        }, tc().createElement("div", {
                            role: "menu",
                            tabIndex: -1,
                            className: u
                        }, n)) : tc().createElement("div", {
                            className: u
                        }, n);
                    return tc().createElement(pd.Provider, {
                        value: l
                    }, "dropdown" === a ? tc().createElement(hb, {
                        asChild: !0,
                        style: {
                            width: "var(--radix-popper-anchor-width)"
                        }
                    }, c) : c)
                },
                pp = function(e) {
                    var t, n = e.value,
                        r = e.leading,
                        i = e.title,
                        o = e.description,
                        a = e.trailing,
                        s = e.disabled,
                        l = e.className,
                        u = e.onSelect,
                        c = e.asChild,
                        d = e.children,
                        f = tG(e, ["value", "leading", "title", "description", "trailing", "disabled", "className", "onSelect", "asChild", "children"]),
                        h = pf(),
                        p = h.size,
                        v = h.mode,
                        m = iX(s3, "foundation-web-menu-item flex items-center content-default text-truncate-split focus-visible:hover:outline-none cursor-pointer stroke-none bg-none text-align-x-left width-full", pu[p], po[p], pa[p], ps[p], pc[p], s && "opacity-[0.5]", s && "pointer-events-none", l),
                        g = tc().createElement("span", {
                            className: "foundation-web-menu-item-title text-no-wrap text-truncate-split content-emphasis"
                        }, i);
                    switch (v) {
                        case "dropdown":
                            g = tc().createElement(hR, {
                                asChild: !0
                            }, g);
                            break;
                        case "standalone":
                            break;
                        default:
                            console.error("Invalid menu mode:", v)
                    }
                    var y = tc().createElement(tc().Fragment, null, !s && tc().createElement(s4, null), r, tc().createElement("div", {
                        className: iX("grow-1 text-truncate-split flex flex-col", pl[p])
                    }, g, o && tc().createElement("div", {
                        className: "foundation-web-menu-item-description content-muted"
                    }, o)), a);
                    if (c) {
                        f.as;
                        var b = tG(f, ["as"]),
                            w = tc().Children.only(d),
                            x = void 0 === i && w.props.children;
                        t = tc().createElement(la, tw(tf({}, b), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": s || void 0,
                            className: m,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: s ? void 0 : u
                        }), x ? tc().cloneElement(w, {}, tc().createElement(tc().Fragment, null, !s && tc().createElement(s4, null), w.props.children)) : tc().cloneElement(w, {}, y))
                    } else if ("a" === f.as) {
                        f.as;
                        var S = f.href,
                            E = tG(f, ["as", "href"]);
                        t = tc().createElement("a", tw(tf({}, E), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": s,
                            href: s ? void 0 : S,
                            className: m,
                            style: {
                                outlineOffset: 0,
                                textDecoration: "none"
                            },
                            onClick: s ? void 0 : u
                        }), y)
                    } else {
                        f.as;
                        var I = tG(f, ["as"]);
                        t = tc().createElement("button", tw(tf({
                            type: "button"
                        }, I), {
                            role: "standalone" === v ? "menuitem" : void 0,
                            "aria-disabled": s,
                            className: m,
                            style: {
                                outlineOffset: 0
                            },
                            onClick: s ? void 0 : u
                        }), y)
                    }
                    return "dropdown" === v ? tc().createElement(h_, {
                        value: n,
                        disabled: s,
                        asChild: !0
                    }, t) : tc().createElement(pt, {
                        asChild: !0,
                        focusable: !0,
                        tabStopId: n
                    }, t)
                },
                pv = function(e) {
                    null == rS || rS.location.assign("/my/account#!/personalized-recommendations")
                },
                pm = function(e) {
                    var t = e.surfaceKey,
                        n = e.className,
                        r = e.keepFocusOnOpen,
                        i = tl((0, tu.useState)(!1), 2),
                        o = i[0],
                        a = i[1],
                        s = rl("Feature.AccountSettings")("Heading.Tab.PersonalizedRecommendations", void 0, "Personalized recommendations");
                    return (0, e9.jsxs)(fP, {
                        open: o,
                        onOpenChange: a,
                        children: [(0, e9.jsx)(fA, {
                            asChild: !0,
                            children: (0, e9.jsx)(fj, {
                                className: iK()("bg-none shrink-0", n),
                                icon: "icon-regular-three-dots-horizontal",
                                ariaLabel: s,
                                variant: "Utility",
                                size: "Small"
                            })
                        }), (0, e9.jsx)(f_, {
                            side: "bottom",
                            align: "end",
                            ariaLabel: s,
                            onOpenAutoFocus: void 0 !== r && r ? function(e) {
                                e.preventDefault()
                            } : void 0,
                            children: (0, e9.jsx)(ph, {
                                size: "Medium",
                                children: (0, e9.jsx)(pp, {
                                    value: "personalized-recommendations",
                                    title: s,
                                    leading: (0, e9.jsx)(s7, {
                                        name: "icon-regular-gear"
                                    }),
                                    onSelect: function() {
                                        a(!1), pv({
                                            surfaceKey: t
                                        })
                                    }
                                })
                            })
                        })]
                    })
                },
                pg = (0, tu.forwardRef)(function(e, t) {
                    var n = tK([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = (r.componentType, tG(r, ["componentType"])),
                        a = tl(i, 1)[0];
                    return (0, e9.jsx)(dG, tf({
                        ref: a
                    }, o))
                });
            pg.displayName = "SearchLandingTile";
            var py = function(e) {
                var t, n, r = e.translate,
                    i = e.sort,
                    o = e.positionId,
                    a = e.itemsPerRow,
                    s = e.gameData,
                    l = e.friendsPresenceData,
                    u = (0, tu.useContext)(ij),
                    c = (0, tu.useRef)(null),
                    d = (0, tu.useCallback)(function(e, t) {
                        var n, r;
                        return tw(tf((td(n = {}, r0.PlaceId, e.placeId), td(n, r0.UniverseId, e.universeId), td(n, r0.IsAd, e.isSponsored), td(n, r0.NativeAdData, e.nativeAdData), td(n, r0.Position, t), td(n, r0.SortPos, o), td(n, r0.NumberOfLoadedTiles, s.length), n), iB(i)), (td(r = {}, r0.SortId, i.sortId), td(r, r0.Page, rG.SearchLandingPage), td(r, r2.SearchLandingPageSessionInfo, u), td(r, r0.PlayContext, rG.SearchLandingPage), r))
                    }, [o, s.length, i, u]),
                    f = (0, tu.useCallback)(function(e) {
                        var t, n, r, a, l, c = e.filter(function(e) {
                            return e < s.length
                        });
                        return tw(tf((td(a = {}, r0.RootPlaceIds, c.map(function(e) {
                            var t;
                            return null == (t = s[e]) ? void 0 : t.placeId
                        })), td(a, r0.UniverseIds, c.map(function(e) {
                            var t;
                            return null == (t = s[e]) ? void 0 : t.universeId
                        })), a), is(s, void 0, c), (t = s, n = void 0, r = c, td({}, r0.TileBadgeContexts, r.map(function(e) {
                            var r;
                            return null != (r = iu(t[e], null == n ? void 0 : n.toString())) ? r : "0"
                        }))), it(s, c), iB(i)), (td(l = {}, r0.SortId, i.sortId), td(l, r0.AbsPositions, c), td(l, r0.SortPos, o), td(l, r0.NumberOfLoadedTiles, s.length), td(l, r0.Page, rG.SearchLandingPage), td(l, r2.SearchLandingPageSessionInfo, u), l))
                    }, [s, i, o, u]);
                iV(c, s.length, f);
                var h = null == (t = i.topicLayoutData) ? void 0 : t.personalizedRecommendationsSurfaceKey;
                return (0, e9.jsxs)(tc().Fragment, {
                    children: [(0, e9.jsx)(sT, {
                        sortTitle: i.topic,
                        sortSubtitle: i.subtitle,
                        shouldShowSeparateSubtitleLink: !1,
                        isSortLinkOverrideEnabled: !1,
                        titleContainerClassName: "container-header",
                        hideSeeAll: !0,
                        translate: r,
                        seeAllLink: void 0,
                        subtitleLink: void 0,
                        shouldShowSponsoredTooltip: void 0,
                        trailingComponent: h ? (0, e9.jsx)(pm, {
                            surfaceKey: h,
                            keepFocusOnOpen: !0
                        }) : void 0
                    }), (0, e9.jsx)(sH, {
                        TileComponent: pg,
                        gameData: s,
                        sort: i,
                        positionId: o,
                        hideScrollBackWhenDisabled: !0,
                        sortIdStr: i.sortId,
                        page: rG.SearchLandingPage,
                        gamesContainerRef: c,
                        buildEventProperties: d,
                        isLoadingMoreGames: !1,
                        itemsPerRow: a,
                        friendData: l,
                        topicId: null == (n = i.topicId) ? void 0 : n.toString(),
                        isDynamicLayoutSizingEnabled: !1,
                        isCarouselHorizontalScrollEnabled: !0,
                        isNewScrollArrowsEnabled: !1,
                        translate: r
                    })]
                })
            };
            py.defaultProps = {
                itemsPerRow: void 0
            }, (0, tu.createContext)(null), (0, tu.createContext)(null);
            var pb = (0, tu.createContext)(null),
                pw = {
                    Small: "XSmall",
                    Medium: "Small",
                    Large: "Medium"
                },
                px = {
                    Small: ["height-600", "text-label-small"],
                    Medium: ["height-800", "text-label-medium"],
                    Large: ["height-1000", "text-label-medium"]
                },
                pS = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-large"
                },
                pE = {
                    Small: "padding-left-small",
                    Medium: "padding-left-medium",
                    Large: "padding-left-medium"
                },
                pI = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-large"
                },
                pT = {
                    Small: "padding-right-small",
                    Medium: "padding-right-medium",
                    Large: "padding-right-medium"
                },
                pC = {
                    Small: "padding-left-xsmall",
                    Medium: "padding-left-[var(--size-150)]",
                    Large: "padding-left-small"
                },
                pP = {
                    Small: "padding-right-[var(--size-150)]",
                    Medium: "padding-right-small",
                    Large: "padding-right-[var(--size-250)]"
                },
                pA = {
                    Standard: "bg-shift-300",
                    Utility: "bg-none"
                },
                p_ = {
                    Small: "size-[var(--icon-size-xsmall)]",
                    Medium: "size-[var(--icon-size-small)]",
                    Large: "size-[var(--icon-size-medium)]"
                },
                pN = function(e) {
                    var t = e.iconName,
                        n = e.node,
                        r = e.size;
                    return null != t ? tc().createElement(s7, {
                        name: t,
                        size: pw[r]
                    }) : null != n ? tc().createElement("span", {
                        className: iX("inline-flex items-center justify-center shrink-0", p_[r])
                    }, n) : null
                },
                pR = (0, tu.forwardRef)(function(e, t) {
                    var n, r = tK([e, t]),
                        i = r[0],
                        o = r.slice(1),
                        a = i.className,
                        s = i.style,
                        l = i.text,
                        u = i.isDisabled,
                        c = i.size,
                        d = i.variant,
                        f = void 0 === d ? "Standard" : d,
                        h = i.leadingIconName,
                        p = i.leadingIconNode,
                        v = i.trailingIconName,
                        m = i.trailingIconNode,
                        g = tG(i, ["className", "style", "text", "isDisabled", "size", "variant", "leadingIconName", "leadingIconNode", "trailingIconName", "trailingIconNode"]),
                        y = tl(o, 1)[0],
                        b = (0, tu.useContext)(pb),
                        w = null != (n = null == b ? void 0 : b.size) ? n : void 0 === c ? "Medium" : c,
                        x = void 0 !== u && u || (null == b ? void 0 : b.isDisabled) || !1,
                        S = null != h || null != p,
                        E = null != v || null != m,
                        I = iX(x ? s6 : [s3, "cursor-pointer"], "relative flex justify-center items-center radius-circle stroke-none", S ? pE[w] : pS[w], E ? pT[w] : pI[w], px[w], a),
                        T = tc().createElement(tc().Fragment, null, tc().createElement(s4, null), tc().createElement(pN, {
                            iconName: h,
                            node: p,
                            size: w
                        }), tc().createElement("span", {
                            className: iX("padding-y-xsmall text-no-wrap text-truncate-end", S && pC[w], E && pP[w])
                        }, l), tc().createElement(pN, {
                            iconName: v,
                            node: m,
                            size: w
                        })),
                        C = tf({
                            textDecoration: "none"
                        }, s);
                    if ("a" === g.as) {
                        g.as;
                        var P = g.href,
                            A = tG(g, ["as", "href"]);
                        return tc().createElement("a", tw(tf({
                            ref: y
                        }, A), {
                            "aria-disabled": x,
                            href: x ? void 0 : P,
                            className: iX(I, pA[f], "content-action-utility"),
                            style: C
                        }), T)
                    }
                    g.as;
                    var _ = g.isChecked,
                        N = g.onCheckedChange,
                        R = tG(g, ["as", "isChecked", "onCheckedChange"]);
                    return tc().createElement("button", tw(tf({
                        ref: y,
                        type: "button"
                    }, R), {
                        className: iX(_ ? "bg-inverse-surface-0" : pA[f], _ ? "content-inverse-emphasis" : "content-action-utility", I),
                        style: C,
                        "aria-pressed": _,
                        disabled: x,
                        onClick: null == N ? void 0 : function() {
                            return N(!_)
                        }
                    }), T)
                }),
                pO = function(e) {
                    var t = e.queryText,
                        n = e.index,
                        r = e.onClick,
                        i = (0, tu.useMemo)(function() {
                            return (0, rU.getAbsoluteUrl)("/discover/?Keyword=".concat(encodeURIComponent(t)))
                        }, [t]);
                    return (0, e9.jsx)("a", {
                        href: i,
                        onClick: function() {
                            r(t, n)
                        },
                        children: (0, e9.jsx)(pR, {
                            text: t,
                            isChecked: !1
                        })
                    })
                };

            function pk(e, t) {
                if ("function" == typeof e) return e(t);
                e && (e.current = t)
            }
            var pM = parseInt(tu.version.split(".")[0], 10) >= 19 ? function(e) {
                    return function(t) {
                        var n = [],
                            r = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, s = e[Symbol.iterator](); !(r = (a = s.next()).done); r = !0) ! function() {
                                var e = a.value,
                                    r = pk(e, t),
                                    i = "function" == typeof r;
                                n.push(i ? r : function() {
                                    return pk(e, null)
                                })
                            }()
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                r || null == s.return || s.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                        return function() {
                            var e = !0,
                                t = !1,
                                r = void 0;
                            try {
                                for (var i, o = n[Symbol.iterator](); !(e = (i = o.next()).done); e = !0)(0, i.value)()
                            } catch (e) {
                                t = !0, r = e
                            } finally {
                                try {
                                    e || null == o.return || o.return()
                                } finally {
                                    if (t) throw r
                                }
                            }
                        }
                    }
                } : function(e) {
                    return function(t) {
                        var n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                var s = o.value;
                                pk(s, t)
                            }
                        } catch (e) {
                            r = !0, i = e
                        } finally {
                            try {
                                n || null == a.return || a.return()
                            } finally {
                                if (r) throw i
                            }
                        }
                    }
                },
                pL = function(e) {
                    var t = e.headerComponent,
                        n = e.itemsContainerRef,
                        r = e.items,
                        i = e.renderItem,
                        o = e.getKey,
                        a = e.itemGapClassName,
                        s = e.isNewScrollArrowsEnabled,
                        l = e.scrollButtonsEnabled,
                        u = e.containerClassName,
                        c = e.scrollContainerStyle,
                        d = (0, tu.useRef)(null),
                        f = tl((0, tu.useState)(!0), 2),
                        h = f[0],
                        p = f[1],
                        v = tl((0, tu.useState)(!1), 2),
                        m = v[0],
                        g = v[1],
                        y = (0, tu.useCallback)(function() {
                            var e = d.current;
                            if (!e) {
                                p(!0), g(!0);
                                return
                            }
                            var t = e.scrollWidth - e.clientWidth,
                                n = e.scrollLeft;
                            p(n <= 0), g(n >= t)
                        }, []),
                        b = tl((0, tu.useMemo)(function() {
                            return iG(y, 100)
                        }, [y]), 2),
                        w = b[0],
                        x = b[1];
                    (0, tu.useEffect)(function() {
                        var e = d.current;
                        if (e) {
                            var t = new ResizeObserver(function() {
                                y()
                            });
                            return e.addEventListener("scroll", w), t.observe(e), y(),
                                function() {
                                    e && e.removeEventListener("scroll", w), t.disconnect(), x()
                                }
                        }
                    }, [y, w, x]);
                    var S = (0, tu.useMemo)(function() {
                        return function(e, t) {
                            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                                r = n.signal,
                                i = n.edges,
                                o = null,
                                a = function(e, t) {
                                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                                        r = n.signal,
                                        i = n.edges,
                                        o = void 0,
                                        a = null,
                                        s = null != i && i.includes("leading"),
                                        l = null == i || i.includes("trailing"),
                                        u = function() {
                                            null !== a && (e.apply(o, a), o = void 0, a = null)
                                        },
                                        c = function() {
                                            l && u(), p()
                                        },
                                        d = null,
                                        f = function() {
                                            null != d && clearTimeout(d), d = setTimeout(function() {
                                                d = null, c()
                                            }, t)
                                        },
                                        h = function() {
                                            null !== d && (clearTimeout(d), d = null)
                                        },
                                        p = function() {
                                            h(), o = void 0, a = null
                                        },
                                        v = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            if (null == r || !r.aborted) {
                                                o = this, a = t;
                                                var i = null == d;
                                                f(), s && i && u()
                                            }
                                        };
                                    return v.schedule = f, v.cancel = p, v.flush = function() {
                                        u()
                                    }, null == r || r.addEventListener("abort", p, {
                                        once: !0
                                    }), v
                                }(function() {
                                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                                    o = Date.now(), e.apply(this, n)
                                }, t, {
                                    signal: r,
                                    edges: void 0 === i ? ["leading", "trailing"] : i
                                }),
                                s = function() {
                                    for (var n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                                    if (null == o && (o = Date.now()), Date.now() - o >= t) {
                                        o = Date.now(), e.apply(this, r), a.cancel(), a.schedule();
                                        return
                                    }
                                    a.apply(this, r)
                                };
                            return s.cancel = a.cancel, s.flush = a.flush, s
                        }(function(e) {
                            var t = d.current;
                            t && t.scrollBy({
                                left: e * t.clientWidth,
                                behavior: "smooth"
                            })
                        }, 300, {
                            edges: ["leading"]
                        })
                    }, []);
                    (0, tu.useEffect)(function() {
                        return function() {
                            S.cancel()
                        }
                    }, [S]);
                    var E = (0, tu.useCallback)(function() {
                            S(-1)
                        }, [S]),
                        I = (0, tu.useCallback)(function() {
                            S(1)
                        }, [S]),
                        T = (0, tu.useMemo)(function() {
                            return r.map(function(e, t) {
                                return (0, e9.jsx)("div", {
                                    className: "shrink-0",
                                    style: {
                                        scrollSnapAlign: "start"
                                    },
                                    children: i(e, t)
                                }, o(e, t))
                            })
                        }, [r, i, o]),
                        C = (0, e9.jsxs)("div", {
                            className: iK()("relative", u),
                            children: [(0, e9.jsx)("div", {
                                ref: pM([d, n]),
                                "data-testid": "variable-item-width-scroll-container",
                                className: iK()(a, "flex scroll-x [scroll-snap-type:x_mandatory] [-webkit-overflow-scrolling:touch] [-ms-overflow-style:none] [&::-webkit-scrollbar]:hidden [@media(pointer:coarse)_and_(not_(any-pointer:fine))]:[scroll-snap-type:none] [scrollbar-width:none]"),
                                style: tf({
                                    scrollPaddingLeft: s ? "0px" : "".concat(rX.scrollerWidth, "px")
                                }, null != c ? c : {}),
                                children: T
                            }), void 0 === l || l ? (0, e9.jsx)(sA, {
                                hideScrollBackWhenDisabled: !0,
                                isScrollBackDisabled: h,
                                isScrollForwardDisabled: m,
                                onScrollBack: E,
                                onScrollForward: I,
                                isNewScrollArrowsEnabled: s
                            }) : null]
                        });
                    return t ? (0, e9.jsxs)("div", {
                        className: "flex flex-col",
                        children: [t, C]
                    }) : C
                },
                pD = function(e, t, n, r, i, o, a) {
                    var s, l = (0, tu.useCallback)(function(e) {
                            if (t && t.length > 0) {
                                var s, l = e.filter(function(e) {
                                        return e < t.length
                                    }),
                                    u = ic(a);
                                return tf((td(s = {}, r0.Context, rY(a)), td(s, r0.ComponentType, i), td(s, r0.SortId, n), td(s, r0.SortPos, r + 1), td(s, r0.QueryTexts, l.map(function(e) {
                                    var n, r;
                                    return null != (n = null == (r = t[e]) ? void 0 : r.query) ? n : "0"
                                })), td(s, r0.AbsPositions, l.map(function(e) {
                                    return e + 1
                                })), s), u && o && td({}, u, o))
                            }
                        }, [t, n, r, i, o, a]),
                        u = (0, tu.useCallback)(function(e) {
                            var t = l(e);
                            if (void 0 !== t) {
                                var n = tl(r6.queryImpressions(t), 2),
                                    r = n[0],
                                    i = n[1];
                                (0, rO.sendEvent)(r, i)
                            } else tb("SearchPillCarouselImpressionsUndefinedError")
                        }, [l]);
                    rN(e, null != (s = null == t ? void 0 : t.length) ? s : 0, u)
                },
                pB = function(e, t) {
                    return "".concat(e.query, "-").concat(t)
                },
                pj = function(e) {
                    var t, n, r, i, o, a = e.sort,
                        s = e.positionId,
                        l = e.isNewScrollArrowsEnabled,
                        u = e.isNewSortHeaderEnabled,
                        c = e.NewSortHeader,
                        d = e.translate,
                        f = (0, tu.useContext)(ij),
                        h = (0, tu.useRef)(null),
                        p = rG.SearchLandingPage;
                    pD(h, a.queries, a.sortId, s, null == (t = a.topicLayoutData) ? void 0 : t.componentType, f, p);
                    var v = (0, tu.useCallback)(function(e, t) {
                            var n, r, i = ic(p),
                                o = null == (n = a.topicLayoutData) ? void 0 : n.componentType,
                                l = tl(r6.querySuggestionClicked(tf((td(r = {}, r0.Pos, t + 1), td(r, r0.QueryText, e), td(r, r0.ComponentType, o), td(r, r0.SortPos, s + 1), td(r, r0.SortId, a.sortId), td(r, r0.Context, rY(p)), r), i && f && td({}, i, f))), 2),
                                u = l[0],
                                c = l[1];
                            (0, rO.sendEvent)(u, c)
                        }, [s, f, null == (n = a.topicLayoutData) ? void 0 : n.componentType, a.sortId, p]),
                        m = (0, tu.useCallback)(function(e, t) {
                            return (0, e9.jsx)(pO, {
                                queryText: e.query,
                                index: t,
                                onClick: v
                            })
                        }, [v]),
                        g = null == (i = a.topicLayoutData) || null == (r = i.personalizedRecommendationsSurfaceKey) ? void 0 : r.trim(),
                        y = (0, e9.jsx)(sT, {
                            sortTitle: a.topic,
                            isNewSortHeaderEnabled: u,
                            NewSortHeader: c,
                            hideSeeAll: !0,
                            titleContainerClassName: "padding-bottom-small",
                            seeAllLink: void 0,
                            subtitleLink: void 0,
                            shouldShowSeparateSubtitleLink: !1,
                            isSortLinkOverrideEnabled: !1,
                            shouldShowSponsoredTooltip: !1,
                            translate: d,
                            trailingComponent: (null == (o = a.topic) ? void 0 : o.trim()) && g ? (0, e9.jsx)(pm, {
                                surfaceKey: g,
                                keepFocusOnOpen: !0
                            }) : void 0
                        });
                    return (0, e9.jsx)(pL, {
                        items: a.queries,
                        renderItem: m,
                        getKey: pB,
                        itemGapClassName: "gap-small",
                        containerClassName: "search-pill-carousel-container padding-bottom-large",
                        isNewScrollArrowsEnabled: l,
                        headerComponent: y,
                        itemsContainerRef: h
                    })
                },
                pF = function(e) {
                    var t = e.sort,
                        n = e.positionId,
                        r = e.friendsPresenceData,
                        i = e.translate,
                        o = iH().contentMetadata,
                        a = t.treatmentType === rp.Carousel && "games" in t,
                        s = (0, tu.useMemo)(function() {
                            return a ? ik(t, o) : []
                        }, [a, t, o]);
                    return a ? 0 === s.length ? null : (0, e9.jsx)(py, {
                        sort: t,
                        gameData: s,
                        translate: i,
                        positionId: n,
                        itemsPerRow: 5,
                        friendsPresenceData: r
                    }, t.topic) : t.treatmentType === rp.SearchPillCarousel && t.queries.length > 0 ? (0, e9.jsx)(pj, {
                        sort: t,
                        positionId: n,
                        translate: i
                    }) : null
                },
                pH = window.Roblox["core-scripts"].meta.device,
                pU = function() {
                    return (0, e9.jsxs)("div", {
                        className: "grid-item-container game-card-container game-card-loading",
                        children: [(0, e9.jsx)("div", {
                            className: "game-card-thumb-container shimmer"
                        }), (0, e9.jsx)("div", {
                            className: "game-card-name game-name-title shimmer"
                        }), (0, e9.jsx)("div", {
                            className: "game-card-name game-name-title game-name-title-half shimmer"
                        })]
                    })
                },
                pz = function() {
                    var e, t, n, r, i, o = rl("Feature.Recommendations"),
                        a = (0, tu.useCallback)(function(e, t) {
                            return o.has(e) ? o.dynamic(e, t) : ""
                        }, [o]),
                        s = tl((0, tu.useState)(!1), 2),
                        l = s[0],
                        u = s[1],
                        c = tl((0, tu.useState)(), 2),
                        d = c[0],
                        f = c[1],
                        h = tl((0, tu.useState)(void 0), 2),
                        p = h[0],
                        v = h[1],
                        m = tl((0, tu.useState)(!1), 2),
                        g = m[0],
                        y = m[1],
                        b = tl((0, tu.useState)(!1), 2),
                        w = b[0],
                        x = b[1],
                        S = (0, tu.useRef)(!1),
                        E = (t = (e = tl((0, tu.useState)({}), 2))[0], n = e[1], r = (0, tu.useRef)(t), i = function(e) {
                            (e.detail || []).forEach(function(e) {
                                r.current[e.userId] && (r.current[e.userId] = tw(tf({}, r.current[e.userId]), {
                                    presence: e
                                }))
                            }), n(tf({}, r.current))
                        }, (0, tu.useEffect)(function() {
                            return nk(function() {
                                    var e, t, o, a, s;
                                    return nM(this, function(l) {
                                        switch (l.label) {
                                            case 0:
                                                if (!((null == (t = (0, pH.getDeviceMeta)()) ? void 0 : t.deviceType) === pH.DeviceTypes.computer && (null == (e = (0, rF.authenticatedUser)()) ? void 0 : e.isAuthenticated))) return [3, 5];
                                                l.label = 1;
                                            case 1:
                                                return l.trys.push([1, 4, , 5]), [4, s1()];
                                            case 2:
                                                var u;
                                                if (0 === (a = (o = l.sent().userData) ? o.map(function(e) {
                                                        return e.id
                                                    }) : []).length) return [2];
                                                return [4, (u = a, nk(function() {
                                                    var e, t;
                                                    return nM(this, function(n) {
                                                        switch (n.label) {
                                                            case 0:
                                                                return e = {
                                                                    url: "".concat(tp().apiGatewayUrl, "/user-profile-api/v1/user/profiles/get-profiles"),
                                                                    retryable: !0,
                                                                    withCredentials: !0
                                                                }, t = {
                                                                    userIds: u,
                                                                    fields: ["names.combinedName", "names.username"]
                                                                }, [4, ru.post(e, t)];
                                                            case 1:
                                                                return [2, n.sent().data]
                                                        }
                                                    })
                                                })())];
                                            case 3:
                                                return s = l.sent().profileDetails, r.current = (o || []).reduce(function(e, t) {
                                                    var n = s.find(function(e) {
                                                        return e.userId === t.id
                                                    });
                                                    return n && (e[t.id] = tw(tf({}, t), {
                                                        displayName: n.names.combinedName,
                                                        name: n.names.username
                                                    })), e
                                                }, {}), n(tf({}, r.current)), document.addEventListener("Roblox.Presence.Update", i), [3, 5];
                                            case 4:
                                                return console.error("useFriendsPresence failed to initialized with the error", l.sent()), [3, 5];
                                            case 5:
                                                return [2]
                                        }
                                    })
                                })(),
                                function() {
                                    document.removeEventListener("Roblox.Presence.Update", i)
                                }
                        }, []), Object.values(t));
                    (0, tu.useEffect)(function() {
                        var e = function(e) {
                                (0, to._)(e, CustomEvent) && e.type === tr.UpdateSearchSessionInfo && f(e.detail.sessionInfo)
                            },
                            t = function(e) {
                                (0, to._)(e, CustomEvent) && e.type === tr.ShowSearchLanding && (f(e.detail.sessionInfo), u(!0))
                            };
                        return window.addEventListener(tr.UpdateSearchSessionInfo, e), window.addEventListener(tr.ShowSearchLanding, t),
                            function() {
                                window.removeEventListener(tr.UpdateSearchSessionInfo, e), window.removeEventListener(tr.ShowSearchLanding, t)
                            }
                    }, []);
                    var I = (0, tu.useCallback)(function() {
                        var e, t;
                        d ? (x(!0), (e = d, t = ig(), nk(function() {
                            var n;
                            return nM(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        return n = tf({
                                            sessionId: e
                                        }, t), [4, ru.get(rh.url.getSearchLandingPage, n)];
                                    case 1:
                                        return [2, r.sent().data]
                                }
                            })
                        })()).then(function(e) {
                            tb("SearchLandingPageFetchRecommendationsSuccess");
                            var t = iL(e);
                            t.sorts.forEach(function(e) {
                                e.treatmentType !== rp.Carousel && e.treatmentType !== rp.SearchPillCarousel && tb("SearchLandingPageUnexpectedTreatmentTypeError")
                            }), v(t), y(function(e) {
                                var n, r = null != (n = null == t ? void 0 : t.sorts.some(function(e) {
                                    return e.treatmentType === rp.Carousel && e.games.length > 0 || e.treatmentType === rp.SearchPillCarousel && e.queries.length > 0
                                })) && n;
                                return e !== r && r ? (S.current = !0, !0) : e
                            })
                        }).catch(function() {
                            tb("SearchLandingPageFetchRecommendationsError"), v(void 0)
                        }).finally(function() {
                            x(!1)
                        })) : tb("SearchLandingPageMissingSessionInfoError")
                    }, [d]);
                    return ((0, tu.useEffect)(function() {
                        l && I()
                    }, [I, l]), (0, tu.useEffect)(function() {
                        S.current && (ti.setSearchLandingHasContent(), S.current = !1)
                    }, [g]), l) ? w && !p ? (0, e9.jsxs)("div", {
                        "data-testid": "SearchLandingPageLoadingTestId",
                        className: "search-landing-container",
                        role: "presentation",
                        onMouseDown: function(e) {
                            e.preventDefault()
                        },
                        children: [(0, e9.jsx)("div", {
                            className: "search-landing-loading-title shimmer"
                        }), (0, e9.jsx)("div", {
                            className: "search-landing-loading-carousel",
                            children: Array.from({
                                length: 5
                            }, function(e, t) {
                                return (0, e9.jsx)(pU, {}, t)
                            })
                        })]
                    }) : g && p ? (0, e9.jsx)(ij.Provider, {
                        value: d,
                        children: (0, e9.jsx)("section", {
                            "data-testid": "SearchLandingPageOmniFeedTestId",
                            className: "search-landing-container",
                            role: "presentation",
                            onMouseDown: function(e) {
                                e.preventDefault()
                            },
                            children: p.sorts.map(function(e, t) {
                                return (0, e9.jsx)(pF, {
                                    translate: a,
                                    sort: e,
                                    positionId: t,
                                    friendsPresenceData: E
                                }, t)
                            })
                        })
                    }) : null : null
                };
            i(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(i(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var pG = i(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(i(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                pV = i(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(i(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            i(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(i(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var pW = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                pK = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                pq = function(e) {
                    return e >= "0" && e <= "9"
                },
                pX = /^[0-9a-f]{4}$/i,
                pZ = ["number", "date", "time"],
                pY = ["plural", "selectordinal"],
                p$ = function() {
                    function e(t) {
                        tT(this, e), td(this, "source", void 0), td(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return tR(e, [{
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
                                    r = pX.test(n) ? us(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return pK(e) ? (this.position += 1, e) : null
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
                                for (; pq(this.peek());) this.position += 1;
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
                                var o = this.pattern();
                                if (this.whitespace(), null == o || !this.consume("}")) return null;
                                e.push({
                                    selector: r,
                                    elements: o
                                })
                            }
                        }
                    }, {
                        key: "format",
                        value: function(e) {
                            var t, n = this,
                                r = pZ.find(function(e) {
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
                            var o = pY.find(function(e) {
                                    return n.consume(e)
                                }),
                                a = null != o ? o : this.consume("select") ? "select" : null;
                            if (null == a || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== a && this.consume("offset:")) {
                                this.whitespace();
                                var s = this.number();
                                if (null == s) return null;
                                t = s
                            }
                            var l = this.options();
                            return null == l ? null : {
                                type: "argument",
                                id: e,
                                format: a,
                                offset: t,
                                options: l
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), pq(this.peek())) t = this.number();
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
                                        o = this.chars();
                                    if ("" === o) {
                                        this.position = r;
                                        break
                                    }
                                    n += i + o + this.whitespace()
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
                pQ = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var s, l = e[Symbol.iterator](); !(i = (s = l.next()).done); i = !0) {
                            var u = s.value;
                            "'" === u ? n += "''" : (("{}<".includes(u) || t && "#" === u) && (r || (n += "'", r = !0)), n += u)
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == l.return || l.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                pJ = function(e, t) {
                    return (t ? e.flatMap(function(e) {
                        if ("text" !== e.type) return [e];
                        for (var t = [], n = "", r = -2, i = 0; i < e.value.length; i += 1) {
                            var o = e.value.charAt(i);
                            "#" === o && (0 === i || "\\" !== e.value[i - 1] && r !== i - 1) ? (r = i, "" !== n && t.push({
                                type: "text",
                                value: n
                            }), t.push({
                                type: "pound"
                            }), n = "") : n += o
                        }
                        return "" !== n && t.push({
                            type: "text",
                            value: n
                        }), t
                    }) : e).map(function(e) {
                        if ("text" === e.type) return pQ(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = tl(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(pJ(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                p0 = function(e) {
                    var t = new p$(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? pQ(e, !1) : pJ(t, !1)
                },
                p1 = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                p2 = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = tl(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [nN(n), p0(r)]
                        ]
                    }))
                },
                p5 = function(e) {
                    var t = p1(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [nN(e), tf({}, p2(null == i ? void 0 : i[e]), p2(null == n ? void 0 : n[e]), p2(null == r ? void 0 : r[e]))]
                    }))
                },
                p3 = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        o = e.children,
                        a = r.join(","),
                        s = (0, tu.useMemo)(function() {
                            return p5(r)
                        }, [a]);
                    return (0, e9.jsx)(nx, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, iy.arrayIncludes)(pV, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if ((0, to._)(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = pW.get(n)) ? e : n;
                                    if ((0, iy.arrayIncludes)(pG, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: s,
                        children: o
                    })
                },
                p4 = JSON.parse('{"P":["Feature.Recommendations","Feature.RobloxSubscription","Feature.AccountSettings","Feature.ProfileBadges","Feature.PlacesList","CommonUI.Controls"]}'),
                p6 = i(p4.P).concat(i(["Feature.GameLaunchGuestMode", "Common.VisitGame", "CommonUI.Controls", "Feature.ExperienceDetails", "Feature.DownloadLanding", "Feature.Build", "Feature.Friends"]));
            window.Roblox.SearchLandingService = ti, te()(function() {
                window.addEventListener(ti.ModalEvent.MountSearchLanding, function() {
                    ! function() {
                        var e, t = document.getElementById("search-landing-root");
                        if (null === t) {
                            null == (e = window.EventTracker) || e.fireEvent("SearchLandingPageMountError");
                            return
                        }(0, tt.renderWithErrorBoundary)((0, e9.jsx)(p3, {
                            namespaces: p6,
                            children: (0, e9.jsx)(tt.TranslationProvider, {
                                config: p4.P,
                                children: (0, e9.jsx)(tn.QueryClientProvider, {
                                    client: tt.queryClient,
                                    children: (0, e9.jsx)(pz, {})
                                })
                            })
                        }), t)
                    }()
                })
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "SearchLandingPage");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/searchLandingPage-ed3d6bdf448756cb.js.map