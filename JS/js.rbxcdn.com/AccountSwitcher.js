! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "dfe2be8b5077e9681430d631b0fce29e74c893cd"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "d2836780-f7f1-428b-9845-6959f51f993f", e._sentryDebugIdIdentifier = "sentry-dbid-d2836780-f7f1-428b-9845-6959f51f993f")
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
                    var t, n, o = s(e),
                        a = o[0],
                        u = o[1],
                        c = new i((a + u) * 3 / 4 - u),
                        l = 0,
                        f = u > 0 ? a - 4 : a;
                    for (n = 0; n < f; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], c[l++] = t >> 16 & 255, c[l++] = t >> 8 & 255, c[l++] = 255 & t;
                    return 2 === u && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, c[l++] = 255 & t), 1 === u && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, c[l++] = t >> 8 & 255, c[l++] = 255 & t), c
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, i = r % 3, o = [], a = 0, u = r - i; a < u; a += 16383) o.push(function(e, t, r) {
                        for (var i, o = [], a = t; a < r; a += 3) i = (e[a] << 16 & 0xff0000) + (e[a + 1] << 8 & 65280) + (255 & e[a + 2]), o.push(n[i >> 18 & 63] + n[i >> 12 & 63] + n[i >> 6 & 63] + n[63 & i]);
                        return o.join("")
                    }(e, a, a + 16383 > u ? u : a + 16383));
                    return 1 === i ? o.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === i && o.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), o.join("")
                };
                for (var n = [], r = [], i = "u" > typeof Uint8Array ? Uint8Array : Array, o = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", a = 0, u = o.length; a < u; ++a) n[a] = o[a], r[o.charCodeAt(a)] = a;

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
                    i = n(844),
                    o = n(742),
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
                        return h(e)
                    }
                    return l(e, t, n)
                }

                function l(e, t, n) {
                    if ("string" == typeof e) {
                        var r = e,
                            o = t;
                        if (("string" != typeof o || "" === o) && (o = "utf8"), !c.isEncoding(o)) throw TypeError("Unknown encoding: " + o);
                        var a = 0 | m(r, o),
                            u = s(a),
                            l = u.write(r, o);
                        return l !== a && (u = u.slice(0, l)), u
                    }
                    if (ArrayBuffer.isView(e)) {
                        var f = e;
                        if (C(f, Uint8Array)) {
                            var h = new Uint8Array(f);
                            return p(h.buffer, h.byteOffset, h.byteLength)
                        }
                        return d(f)
                    }
                    if (null == e) throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)));
                    if (C(e, ArrayBuffer) || e && C(e.buffer, ArrayBuffer) || "u" > typeof SharedArrayBuffer && (C(e, SharedArrayBuffer) || e && C(e.buffer, SharedArrayBuffer))) return p(e, t, n);
                    if ("number" == typeof e) throw TypeError('The "value" argument must not be of type number. Received type number');
                    var g = e.valueOf && e.valueOf();
                    if (null != g && g !== e) return c.from(g, t, n);
                    var y = function(e) {
                        if (c.isBuffer(e)) {
                            var t = 0 | v(e.length),
                                n = s(t);
                            return 0 === n.length || e.copy(n, 0, 0, t), n
                        }
                        return void 0 !== e.length ? "number" != typeof e.length || function(e) {
                            return e != e
                        }(e.length) ? s(0) : d(e) : "Buffer" === e.type && Array.isArray(e.data) ? d(e.data) : void 0
                    }(e);
                    if (y) return y;
                    if ("u" > typeof Symbol && null != Symbol.toPrimitive && "function" == typeof e[Symbol.toPrimitive]) return c.from(e[Symbol.toPrimitive]("string"), t, n);
                    throw TypeError("The first argument must be one of type string, Buffer, ArrayBuffer, Array, or Array-like Object. Received type " + (void 0 === e ? "undefined" : i._(e)))
                }

                function f(e) {
                    if ("number" != typeof e) throw TypeError('"size" argument must be of type number');
                    if (e < 0) throw RangeError('The value "' + e + '" is invalid for option "size"')
                }

                function h(e) {
                    return f(e), s(e < 0 ? 0 : 0 | v(e))
                }

                function d(e) {
                    for (var t = e.length < 0 ? 0 : 0 | v(e.length), n = s(t), r = 0; r < t; r += 1) n[r] = 255 & e[r];
                    return n
                }

                function p(e, t, n) {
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
                    if (ArrayBuffer.isView(e) || C(e, ArrayBuffer)) return e.byteLength;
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
                            return N(e).length;
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return 2 * n;
                        case "hex":
                            return n >>> 1;
                        case "base64":
                            return O(e).length;
                        default:
                            if (o) return r ? -1 : N(e).length;
                            t = ("" + t).toLowerCase(), o = !0
                    }
                }

                function g(e, t, n) {
                    var r, i, a, u = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var i = "", o = t; o < n; ++o) i += I[e[o]];
                                return i
                            }(this, t, n);
                        case "utf8":
                        case "utf-8":
                            return w(this, t, n);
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
                            if (u) throw TypeError("Unknown encoding: " + e);
                            e = (e + "").toLowerCase(), u = !0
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
                    if ("string" == typeof t && (t = c.from(t, r)), c.isBuffer(t)) return 0 === t.length ? -1 : _(e, t, n, r, i);
                    if ("number" == typeof t) {
                        if (t &= 255, "function" == typeof Uint8Array.prototype.indexOf)
                            if (i) return Uint8Array.prototype.indexOf.call(e, t, n);
                            else return Uint8Array.prototype.lastIndexOf.call(e, t, n);
                        return _(e, [t], n, r, i)
                    }
                    throw TypeError("val must be string, number or Buffer")
                }

                function _(e, t, n, r, i) {
                    var o, a = 1,
                        u = e.length,
                        s = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        a = 2, u /= 2, s /= 2, n /= 2
                    }

                    function c(e, t) {
                        return 1 === a ? e[t] : e.readUInt16BE(t * a)
                    }
                    if (i) {
                        var l = -1;
                        for (o = n; o < u; o++)
                            if (c(e, o) === c(t, -1 === l ? 0 : o - l)) {
                                if (-1 === l && (l = o), o - l + 1 === s) return l * a
                            } else - 1 !== l && (o -= o - l), l = -1
                    } else
                        for (n + s > u && (n = u - s), o = n; o >= 0; o--) {
                            for (var f = !0, h = 0; h < s; h++)
                                if (c(e, o + h) !== c(t, h)) {
                                    f = !1;
                                    break
                                } if (f) return o
                        }
                    return -1
                }

                function w(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], i = t; i < n;) {
                        var o, a, u, s, c = e[i],
                            l = null,
                            f = c > 239 ? 4 : c > 223 ? 3 : c > 191 ? 2 : 1;
                        if (i + f <= n) switch (f) {
                            case 1:
                                c < 128 && (l = c);
                                break;
                            case 2:
                                (192 & (o = e[i + 1])) == 128 && (s = (31 & c) << 6 | 63 & o) > 127 && (l = s);
                                break;
                            case 3:
                                o = e[i + 1], a = e[i + 2], (192 & o) == 128 && (192 & a) == 128 && (s = (15 & c) << 12 | (63 & o) << 6 | 63 & a) > 2047 && (s < 55296 || s > 57343) && (l = s);
                                break;
                            case 4:
                                o = e[i + 1], a = e[i + 2], u = e[i + 3], (192 & o) == 128 && (192 & a) == 128 && (192 & u) == 128 && (s = (15 & c) << 18 | (63 & o) << 12 | (63 & a) << 6 | 63 & u) > 65535 && s < 1114112 && (l = s)
                        }
                        null === l ? (l = 65533, f = 1) : l > 65535 && (l -= 65536, r.push(l >>> 10 & 1023 | 55296), l = 56320 | 1023 & l), r.push(l), i += f
                    }
                    var h = r,
                        d = h.length;
                    if (d <= 4096) return String.fromCharCode.apply(String, h);
                    for (var p = "", v = 0; v < d;) p += String.fromCharCode.apply(String, h.slice(v, v += 4096));
                    return p
                }

                function E(e, t, n) {
                    if (e % 1 != 0 || e < 0) throw RangeError("offset is not uint");
                    if (e + t > n) throw RangeError("Trying to access beyond buffer length")
                }

                function x(e, t, n, r, i, o) {
                    if (!c.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > i || t < o) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function A(e, t, n, r, i, o) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function S(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || A(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), a.write(e, t, n, r, 23, 4), n + 4
                }

                function B(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || A(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), a.write(e, t, n, r, 52, 8), n + 8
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
                    return h(e)
                }, c.allocUnsafeSlow = function(e) {
                    return h(e)
                }, c.isBuffer = function(e) {
                    return null != e && !0 === e._isBuffer && e !== c.prototype
                }, c.compare = function(e, t) {
                    if (C(e, Uint8Array) && (e = c.from(e, e.offset, e.byteLength)), C(t, Uint8Array) && (t = c.from(t, t.offset, t.byteLength)), !c.isBuffer(e) || !c.isBuffer(t)) throw TypeError('The "buf1", "buf2" arguments must be one of type Buffer or Uint8Array');
                    if (e === t) return 0;
                    for (var n = e.length, r = t.length, i = 0, o = Math.min(n, r); i < o; ++i)
                        if (e[i] !== t[i]) {
                            n = e[i], r = t[i];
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
                        i = 0;
                    for (n = 0; n < e.length; ++n) {
                        var o = e[n];
                        if (C(o, Uint8Array)) i + o.length > r.length ? c.from(o).copy(r, i) : Uint8Array.prototype.set.call(r, o, i);
                        else if (c.isBuffer(o)) o.copy(r, i);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        i += o.length
                    }
                    return r
                }, c.byteLength = m, c.prototype._isBuffer = !0, c.prototype.swap16 = function() {
                    var e = this.length;
                    if (e % 2 != 0) throw RangeError("Buffer size must be a multiple of 16-bits");
                    for (var t = 0; t < e; t += 2) y(this, t, t + 1);
                    return this
                }, c.prototype.swap32 = function() {
                    var e = this.length;
                    if (e % 4 != 0) throw RangeError("Buffer size must be a multiple of 32-bits");
                    for (var t = 0; t < e; t += 4) y(this, t, t + 3), y(this, t + 1, t + 2);
                    return this
                }, c.prototype.swap64 = function() {
                    var e = this.length;
                    if (e % 8 != 0) throw RangeError("Buffer size must be a multiple of 64-bits");
                    for (var t = 0; t < e; t += 8) y(this, t, t + 7), y(this, t + 1, t + 6), y(this, t + 2, t + 5), y(this, t + 3, t + 4);
                    return this
                }, c.prototype.toString = function() {
                    var e = this.length;
                    return 0 === e ? "" : 0 == arguments.length ? w(this, 0, e) : g.apply(this, arguments)
                }, c.prototype.toLocaleString = c.prototype.toString, c.prototype.equals = function(e) {
                    if (!c.isBuffer(e)) throw TypeError("Argument must be a Buffer");
                    return this === e || 0 === c.compare(this, e)
                }, c.prototype.inspect = function() {
                    var e = "",
                        n = t.INSPECT_MAX_BYTES;
                    return e = this.toString("hex", 0, n).replace(/(.{2})/g, "$1 ").trim(), this.length > n && (e += " ... "), "<Buffer " + e + ">"
                }, u && (c.prototype[u] = c.prototype.inspect), c.prototype.compare = function(e, t, n, r, o) {
                    if (C(e, Uint8Array) && (e = c.from(e, e.offset, e.byteLength)), !c.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === o && (o = this.length), t < 0 || n > e.length || r < 0 || o > this.length) throw RangeError("out of range index");
                    if (r >= o && t >= n) return 0;
                    if (r >= o) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, o >>>= 0, this === e) return 0;
                    for (var a = o - r, u = n - t, s = Math.min(a, u), l = this.slice(r, o), f = e.slice(t, n), h = 0; h < s; ++h)
                        if (l[h] !== f[h]) {
                            a = l[h], u = f[h];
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
                    var i, o, a, u, s, c, l, f, h = this.length - t;
                    if ((void 0 === n || n > h) && (n = h), e.length > 0 && (n < 0 || t < 0) || t > this.length) throw RangeError("Attempt to write outside buffer bounds");
                    r || (r = "utf8");
                    for (var d = !1;;) switch (r) {
                        case "hex":
                            return function(e, t, n, r) {
                                n = Number(n) || 0;
                                var i = e.length - n;
                                r ? (r = Number(r)) > i && (r = i) : r = i;
                                var o = t.length;
                                r > o / 2 && (r = o / 2);
                                for (var a = 0; a < r; ++a) {
                                    var u, s = parseInt(t.substr(2 * a, 2), 16);
                                    if ((u = s) != u) break;
                                    e[n + a] = s
                                }
                                return a
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return i = t, o = n, k(N(e, this.length - i), this, i, o);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return a = t, u = n, k(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, a, u);
                        case "base64":
                            return s = t, c = n, k(O(e), this, s, c);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return l = t, f = n, k(function(e, t) {
                                for (var n, r, i = [], o = 0; o < e.length && !((t -= 2) < 0); ++o) r = (n = e.charCodeAt(o)) >> 8, i.push(n % 256), i.push(r);
                                return i
                            }(e, this.length - l), this, l, f);
                        default:
                            if (d) throw TypeError("Unknown encoding: " + r);
                            r = ("" + r).toLowerCase(), d = !0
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
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
                    return r
                }, c.prototype.readUintBE = c.prototype.readUIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = this[e + --t], i = 1; t > 0 && (i *= 256);) r += this[e + --t] * i;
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
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
                    return r >= (i *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, c.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || E(e, t, this.length);
                    for (var r = t, i = 1, o = this[e + --r]; r > 0 && (i *= 256);) o += this[e + --r] * i;
                    return o >= (i *= 128) && (o -= Math.pow(2, 8 * t)), o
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
                        var i = Math.pow(2, 8 * n) - 1;
                        x(this, e, t, n, i, 0)
                    }
                    var o = 1,
                        a = 0;
                    for (this[t] = 255 & e; ++a < n && (o *= 256);) this[t + a] = e / o & 255;
                    return t + n
                }, c.prototype.writeUintBE = c.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        x(this, e, t, n, i, 0)
                    }
                    var o = n - 1,
                        a = 1;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) this[t + o] = e / a & 255;
                    return t + n
                }, c.prototype.writeUint8 = c.prototype.writeUInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 1, 255, 0), this[t] = 255 & e, t + 1
                }, c.prototype.writeUint16LE = c.prototype.writeUInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 2, 65535, 0), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, c.prototype.writeUint16BE = c.prototype.writeUInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 2, 65535, 0), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, c.prototype.writeUint32LE = c.prototype.writeUInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 4, 0xffffffff, 0), this[t + 3] = e >>> 24, this[t + 2] = e >>> 16, this[t + 1] = e >>> 8, this[t] = 255 & e, t + 4
                }, c.prototype.writeUint32BE = c.prototype.writeUInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 4, 0xffffffff, 0), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, c.prototype.writeIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        x(this, e, t, n, i - 1, -i)
                    }
                    var o = 0,
                        a = 1,
                        u = 0;
                    for (this[t] = 255 & e; ++o < n && (a *= 256);) e < 0 && 0 === u && 0 !== this[t + o - 1] && (u = 1), this[t + o] = (e / a | 0) - u & 255;
                    return t + n
                }, c.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        x(this, e, t, n, i - 1, -i)
                    }
                    var o = n - 1,
                        a = 1,
                        u = 0;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) e < 0 && 0 === u && 0 !== this[t + o + 1] && (u = 1), this[t + o] = (e / a | 0) - u & 255;
                    return t + n
                }, c.prototype.writeInt8 = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 1, 127, -128), e < 0 && (e = 255 + e + 1), this[t] = 255 & e, t + 1
                }, c.prototype.writeInt16LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 2, 32767, -32768), this[t] = 255 & e, this[t + 1] = e >>> 8, t + 2
                }, c.prototype.writeInt16BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 2, 32767, -32768), this[t] = e >>> 8, this[t + 1] = 255 & e, t + 2
                }, c.prototype.writeInt32LE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 4, 0x7fffffff, -0x80000000), this[t] = 255 & e, this[t + 1] = e >>> 8, this[t + 2] = e >>> 16, this[t + 3] = e >>> 24, t + 4
                }, c.prototype.writeInt32BE = function(e, t, n) {
                    return e *= 1, t >>>= 0, n || x(this, e, t, 4, 0x7fffffff, -0x80000000), e < 0 && (e = 0xffffffff + e + 1), this[t] = e >>> 24, this[t + 1] = e >>> 16, this[t + 2] = e >>> 8, this[t + 3] = 255 & e, t + 4
                }, c.prototype.writeFloatLE = function(e, t, n) {
                    return S(this, e, t, !0, n)
                }, c.prototype.writeFloatBE = function(e, t, n) {
                    return S(this, e, t, !1, n)
                }, c.prototype.writeDoubleLE = function(e, t, n) {
                    return B(this, e, t, !0, n)
                }, c.prototype.writeDoubleBE = function(e, t, n) {
                    return B(this, e, t, !1, n)
                }, c.prototype.copy = function(e, t, n, r) {
                    if (!c.isBuffer(e)) throw TypeError("argument should be a Buffer");
                    if (n || (n = 0), r || 0 === r || (r = this.length), t >= e.length && (t = e.length), t || (t = 0), r > 0 && r < n && (r = n), r === n || 0 === e.length || 0 === this.length) return 0;
                    if (t < 0) throw RangeError("targetStart out of bounds");
                    if (n < 0 || n >= this.length) throw RangeError("Index out of range");
                    if (r < 0) throw RangeError("sourceEnd out of bounds");
                    r > this.length && (r = this.length), e.length - t < r - n && (r = e.length - t + n);
                    var i = r - n;
                    return this === e && "function" == typeof Uint8Array.prototype.copyWithin ? this.copyWithin(t, n, r) : Uint8Array.prototype.set.call(e, this.subarray(n, r), t), i
                }, c.prototype.fill = function(e, t, n, r) {
                    if ("string" == typeof e) {
                        if ("string" == typeof t ? (r = t, t = 0, n = this.length) : "string" == typeof n && (r = n, n = this.length), void 0 !== r && "string" != typeof r) throw TypeError("encoding must be a string");
                        if ("string" == typeof r && !c.isEncoding(r)) throw TypeError("Unknown encoding: " + r);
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
                        var a = c.isBuffer(e) ? e : c.from(e, r),
                            u = a.length;
                        if (0 === u) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (i = 0; i < n - t; ++i) this[i + t] = a[i % u]
                    }
                    return this
                };
                var T = /[^+/0-9A-Za-z-_]/g;

                function N(e, t) {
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

                function O(e) {
                    return o.toByteArray(function(e) {
                        if ((e = (e = e.split("=")[0]).trim().replace(T, "")).length < 2) return "";
                        for (; e.length % 4 != 0;) e += "=";
                        return e
                    }(e))
                }

                function k(e, t, n, r) {
                    for (var i = 0; i < r && !(i + n >= t.length) && !(i >= e.length); ++i) t[i + n] = e[i];
                    return i
                }

                function C(e, t) {
                    return r._(e, t) || null != e && null != e.constructor && null != e.constructor.name && e.constructor.name === t.name
                }
                var I = function() {
                    for (var e = "0123456789abcdef", t = Array(256), n = 0; n < 16; ++n)
                        for (var r = 16 * n, i = 0; i < 16; ++i) t[r + i] = e[n] + e[i];
                    return t
                }()
            },
            619: function(e, t) {
                /*! ieee754. BSD-3-Clause License. Feross Aboukhadijeh <https://feross.org/opensource> */
                t.read = function(e, t, n, r, i) {
                    var o, a, u = 8 * i - r - 1,
                        s = (1 << u) - 1,
                        c = s >> 1,
                        l = -7,
                        f = n ? i - 1 : 0,
                        h = n ? -1 : 1,
                        d = e[t + f];
                    for (f += h, o = d & (1 << -l) - 1, d >>= -l, l += u; l > 0; o = 256 * o + e[t + f], f += h, l -= 8);
                    for (a = o & (1 << -l) - 1, o >>= -l, l += r; l > 0; a = 256 * a + e[t + f], f += h, l -= 8);
                    if (0 === o) o = 1 - c;
                    else {
                        if (o === s) return a ? NaN : 1 / 0 * (d ? -1 : 1);
                        a += Math.pow(2, r), o -= c
                    }
                    return (d ? -1 : 1) * a * Math.pow(2, o - r)
                }, t.write = function(e, t, n, r, i, o) {
                    var a, u, s, c = 8 * o - i - 1,
                        l = (1 << c) - 1,
                        f = l >> 1,
                        h = 5960464477539062e-23 * (23 === i),
                        d = r ? 0 : o - 1,
                        p = r ? 1 : -1,
                        v = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (u = +!!isNaN(t), a = l) : (a = Math.floor(Math.log(t) / Math.LN2), t * (s = Math.pow(2, -a)) < 1 && (a--, s *= 2), a + f >= 1 ? t += h / s : t += h * Math.pow(2, 1 - f), t * s >= 2 && (a++, s /= 2), a + f >= l ? (u = 0, a = l) : a + f >= 1 ? (u = (t * s - 1) * Math.pow(2, i), a += f) : (u = t * Math.pow(2, f - 1) * Math.pow(2, i), a = 0)); i >= 8; e[n + d] = 255 & u, d += p, u /= 256, i -= 8);
                    for (a = a << i | u, c += i; c > 0; e[n + d] = 255 & a, d += p, a /= 256, c -= 8);
                    e[n + d - p] |= 128 * v
                }
            },
            977: function(e, t, n) {
                var r = n(844),
                    i = 0 / 0,
                    o = /^\s+|\s+$/g,
                    a = /^[-+]0x[0-9a-f]+$/i,
                    u = /^0b[01]+$/i,
                    s = /^0o[0-7]+$/i,
                    c = parseInt,
                    l = (void 0 === n.g ? "undefined" : r._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                    f = ("u" < typeof self ? "undefined" : r._(self)) == "object" && self && self.Object === Object && self,
                    h = l || f || Function("return this")(),
                    d = Object.prototype.toString,
                    p = Math.max,
                    v = Math.min,
                    m = function() {
                        return h.Date.now()
                    };

                function g(e) {
                    var t = void 0 === e ? "undefined" : r._(e);
                    return !!e && ("object" == t || "function" == t)
                }

                function y(e) {
                    if ("number" == typeof e) return e;
                    if ((void 0 === (t = e) ? "undefined" : r._(t)) == "symbol" || t && (void 0 === t ? "undefined" : r._(t)) == "object" && "[object Symbol]" == d.call(t)) return i;
                    if (g(e)) {
                        var t, n = "function" == typeof e.valueOf ? e.valueOf() : e;
                        e = g(n) ? n + "" : n
                    }
                    if ("string" != typeof e) return 0 === e ? e : +e;
                    e = e.replace(o, "");
                    var l = u.test(e);
                    return l || s.test(e) ? c(e.slice(2), l ? 2 : 8) : a.test(e) ? i : +e
                }
                e.exports = function(e, t, n) {
                    var r, i, o, a, u, s, c = 0,
                        l = !1,
                        f = !1,
                        h = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function d(t) {
                        var n = r,
                            o = i;
                        return r = i = void 0, c = t, a = e.apply(o, n)
                    }

                    function b(e) {
                        var n = e - s,
                            r = e - c;
                        return void 0 === s || n >= t || n < 0 || f && r >= o
                    }

                    function _() {
                        var e, n, r, i = m();
                        if (b(i)) return w(i);
                        u = setTimeout(_, (e = i - s, n = i - c, r = t - e, f ? v(r, o - n) : r))
                    }

                    function w(e) {
                        return (u = void 0, h && r) ? d(e) : (r = i = void 0, a)
                    }

                    function E() {
                        var e, n = m(),
                            o = b(n);
                        if (r = arguments, i = this, s = n, o) {
                            if (void 0 === u) return c = e = s, u = setTimeout(_, t), l ? d(e) : a;
                            if (f) return u = setTimeout(_, t), d(s)
                        }
                        return void 0 === u && (u = setTimeout(_, t)), a
                    }
                    return t = y(t) || 0, g(n) && (l = !!n.leading, o = (f = "maxWait" in n) ? p(y(n.maxWait) || 0, t) : o, h = "trailing" in n ? !!n.trailing : h), E.cancel = function() {
                        void 0 !== u && clearTimeout(u), c = 0, r = s = i = u = void 0
                    }, E.flush = function() {
                        return void 0 === u ? a : w(m())
                    }, E
                }
            },
            689: function(e, t, n) {
                e = n.nmd(e);
                var r = n(784),
                    i = n(844);
                (function() {
                    var o, a = "Expected a function",
                        u = "__lodash_hash_undefined__",
                        s = "__lodash_placeholder__",
                        c = 1 / 0,
                        l = 0 / 0,
                        f = [
                            ["ary", 128],
                            ["bind", 1],
                            ["bindKey", 2],
                            ["curry", 8],
                            ["curryRight", 16],
                            ["flip", 512],
                            ["partial", 32],
                            ["partialRight", 64],
                            ["rearg", 256]
                        ],
                        h = "[object Arguments]",
                        d = "[object Array]",
                        p = "[object Boolean]",
                        v = "[object Date]",
                        m = "[object Error]",
                        g = "[object Function]",
                        y = "[object GeneratorFunction]",
                        b = "[object Map]",
                        _ = "[object Number]",
                        w = "[object Object]",
                        E = "[object Promise]",
                        x = "[object RegExp]",
                        A = "[object Set]",
                        S = "[object String]",
                        B = "[object Symbol]",
                        T = "[object WeakMap]",
                        N = "[object ArrayBuffer]",
                        O = "[object DataView]",
                        k = "[object Float32Array]",
                        C = "[object Float64Array]",
                        I = "[object Int8Array]",
                        L = "[object Int16Array]",
                        R = "[object Int32Array]",
                        M = "[object Uint8Array]",
                        P = "[object Uint8ClampedArray]",
                        j = "[object Uint16Array]",
                        H = "[object Uint32Array]",
                        D = /\b__p \+= '';/g,
                        U = /\b(__p \+=) '' \+/g,
                        F = /(__e\(.*?\)|\b__t\)) \+\n'';/g,
                        z = /&(?:amp|lt|gt|quot|#39);/g,
                        G = /[&<>"']/g,
                        W = RegExp(z.source),
                        V = RegExp(G.source),
                        K = /<%-([\s\S]+?)%>/g,
                        X = /<%([\s\S]+?)%>/g,
                        Z = /<%=([\s\S]+?)%>/g,
                        q = /\.|\[(?:[^[\]]*|(["'])(?:(?!\1)[^\\]|\\.)*?\1)\]/,
                        Y = /^\w*$/,
                        $ = /[^.[\]]+|\[(?:(-?\d+(?:\.\d+)?)|(["'])((?:(?!\2)[^\\]|\\.)*?)\2)\]|(?=(?:\.|\[\])(?:\.|\[\]|$))/g,
                        J = /[\\^$.*+?()[\]{}|]/g,
                        Q = RegExp(J.source),
                        ee = /^\s+/,
                        et = /\s/,
                        en = /\{(?:\n\/\* \[wrapped with .+\] \*\/)?\n?/,
                        er = /\{\n\/\* \[wrapped with (.+)\] \*/,
                        ei = /,? & /,
                        eo = /[^\x00-\x2f\x3a-\x40\x5b-\x60\x7b-\x7f]+/g,
                        ea = /[()=,{}\[\]\/\s]/,
                        eu = /\\(\\)?/g,
                        es = /\$\{([^\\}]*(?:\\.[^\\}]*)*)\}/g,
                        ec = /\w*$/,
                        el = /^[-+]0x[0-9a-f]+$/i,
                        ef = /^0b[01]+$/i,
                        eh = /^\[object .+?Constructor\]$/,
                        ed = /^0o[0-7]+$/i,
                        ep = /^(?:0|[1-9]\d*)$/,
                        ev = /[\xc0-\xd6\xd8-\xf6\xf8-\xff\u0100-\u017f]/g,
                        em = /($^)/,
                        eg = /['\n\r\u2028\u2029\\]/g,
                        ey = "\\ud800-\\udfff",
                        eb = "\\u0300-\\u036f\\ufe20-\\ufe2f\\u20d0-\\u20ff",
                        e_ = "\\u2700-\\u27bf",
                        ew = "a-z\\xdf-\\xf6\\xf8-\\xff",
                        eE = "A-Z\\xc0-\\xd6\\xd8-\\xde",
                        ex = "\\ufe0e\\ufe0f",
                        eA = "\\xac\\xb1\\xd7\\xf7\\x00-\\x2f\\x3a-\\x40\\x5b-\\x60\\x7b-\\xbf\\u2000-\\u206f \\t\\x0b\\f\\xa0\\ufeff\\n\\r\\u2028\\u2029\\u1680\\u180e\\u2000\\u2001\\u2002\\u2003\\u2004\\u2005\\u2006\\u2007\\u2008\\u2009\\u200a\\u202f\\u205f\\u3000",
                        eS = "['’]",
                        eB = "[" + eA + "]",
                        eT = "[" + eb + "]",
                        eN = "[" + ew + "]",
                        eO = "[^" + ey + eA + "\\d+" + e_ + ew + eE + "]",
                        ek = "\\ud83c[\\udffb-\\udfff]",
                        eC = "[^" + ey + "]",
                        eI = "(?:\\ud83c[\\udde6-\\uddff]){2}",
                        eL = "[\\ud800-\\udbff][\\udc00-\\udfff]",
                        eR = "[" + eE + "]",
                        eM = "\\u200d",
                        eP = "(?:" + eN + "|" + eO + ")",
                        ej = "(?:" + eR + "|" + eO + ")",
                        eH = "(?:" + eS + "(?:d|ll|m|re|s|t|ve))?",
                        eD = "(?:" + eS + "(?:D|LL|M|RE|S|T|VE))?",
                        eU = "(?:" + eT + "|" + ek + ")?",
                        eF = "[" + ex + "]?",
                        ez = "(?:" + eM + "(?:" + [eC, eI, eL].join("|") + ")" + eF + eU + ")*",
                        eG = eF + eU + ez,
                        eW = "(?:" + ["[" + e_ + "]", eI, eL].join("|") + ")" + eG,
                        eV = "(?:" + [eC + eT + "?", eT, eI, eL, "[" + ey + "]"].join("|") + ")",
                        eK = RegExp(eS, "g"),
                        eX = RegExp(eT, "g"),
                        eZ = RegExp(ek + "(?=" + ek + ")|" + eV + eG, "g"),
                        eq = RegExp([eR + "?" + eN + "+" + eH + "(?=" + [eB, eR, "$"].join("|") + ")", ej + "+" + eD + "(?=" + [eB, eR + eP, "$"].join("|") + ")", eR + "?" + eP + "+" + eH, eR + "+" + eD, "\\d*(?:1ST|2ND|3RD|(?![123])\\dTH)(?=\\b|[a-z_])|\\d*(?:1st|2nd|3rd|(?![123])\\dth)(?=\\b|[A-Z_])|\\d+", eW].join("|"), "g"),
                        eY = RegExp("[" + eM + ey + eb + ex + "]"),
                        e$ = /[a-z][A-Z]|[A-Z]{2}[a-z]|[0-9][a-zA-Z]|[a-zA-Z][0-9]|[^a-zA-Z0-9 ]/,
                        eJ = ["Array", "Buffer", "DataView", "Date", "Error", "Float32Array", "Float64Array", "Function", "Int8Array", "Int16Array", "Int32Array", "Map", "Math", "Object", "Promise", "RegExp", "Set", "String", "Symbol", "TypeError", "Uint8Array", "Uint8ClampedArray", "Uint16Array", "Uint32Array", "WeakMap", "_", "clearTimeout", "isFinite", "parseInt", "setTimeout"],
                        eQ = -1,
                        e0 = {};
                    e0[k] = e0[C] = e0[I] = e0[L] = e0[R] = e0[M] = e0[P] = e0[j] = e0[H] = !0, e0[h] = e0[d] = e0[N] = e0[p] = e0[O] = e0[v] = e0[m] = e0[g] = e0[b] = e0[_] = e0[w] = e0[x] = e0[A] = e0[S] = e0[T] = !1;
                    var e1 = {};
                    e1[h] = e1[d] = e1[N] = e1[O] = e1[p] = e1[v] = e1[k] = e1[C] = e1[I] = e1[L] = e1[R] = e1[b] = e1[_] = e1[w] = e1[x] = e1[A] = e1[S] = e1[B] = e1[M] = e1[P] = e1[j] = e1[H] = !0, e1[m] = e1[g] = e1[T] = !1;
                    var e2 = {
                            "\\": "\\",
                            "'": "'",
                            "\n": "n",
                            "\r": "r",
                            "\u2028": "u2028",
                            "\u2029": "u2029"
                        },
                        e3 = parseFloat,
                        e5 = parseInt,
                        e8 = (void 0 === n.g ? "undefined" : i._(n.g)) == "object" && n.g && n.g.Object === Object && n.g,
                        e6 = ("u" < typeof self ? "undefined" : i._(self)) == "object" && self && self.Object === Object && self,
                        e4 = e8 || e6 || Function("return this")(),
                        e7 = "object" == i._(t) && t && !t.nodeType && t,
                        e9 = e7 && "object" == i._(e) && e && !e.nodeType && e,
                        te = e9 && e9.exports === e7,
                        tt = te && e8.process,
                        tn = function() {
                            try {
                                var e = e9 && e9.require && e9.require("util").types;
                                if (e) return e;
                                return tt && tt.binding && tt.binding("util")
                            } catch (e) {}
                        }(),
                        tr = tn && tn.isArrayBuffer,
                        ti = tn && tn.isDate,
                        to = tn && tn.isMap,
                        ta = tn && tn.isRegExp,
                        tu = tn && tn.isSet,
                        ts = tn && tn.isTypedArray;

                    function tc(e, t, n) {
                        switch (n.length) {
                            case 0:
                                return e.call(t);
                            case 1:
                                return e.call(t, n[0]);
                            case 2:
                                return e.call(t, n[0], n[1]);
                            case 3:
                                return e.call(t, n[0], n[1], n[2])
                        }
                        return e.apply(t, n)
                    }

                    function tl(e, t, n, r) {
                        for (var i = -1, o = null == e ? 0 : e.length; ++i < o;) {
                            var a = e[i];
                            t(r, a, n(a), e)
                        }
                        return r
                    }

                    function tf(e, t) {
                        for (var n = -1, r = null == e ? 0 : e.length; ++n < r && !1 !== t(e[n], n, e););
                        return e
                    }

                    function th(e, t) {
                        for (var n = -1, r = null == e ? 0 : e.length; ++n < r;)
                            if (!t(e[n], n, e)) return !1;
                        return !0
                    }

                    function td(e, t) {
                        for (var n = -1, r = null == e ? 0 : e.length, i = 0, o = []; ++n < r;) {
                            var a = e[n];
                            t(a, n, e) && (o[i++] = a)
                        }
                        return o
                    }

                    function tp(e, t) {
                        return !!(null == e ? 0 : e.length) && tA(e, t, 0) > -1
                    }

                    function tv(e, t, n) {
                        for (var r = -1, i = null == e ? 0 : e.length; ++r < i;)
                            if (n(t, e[r])) return !0;
                        return !1
                    }

                    function tm(e, t) {
                        for (var n = -1, r = null == e ? 0 : e.length, i = Array(r); ++n < r;) i[n] = t(e[n], n, e);
                        return i
                    }

                    function tg(e, t) {
                        for (var n = -1, r = t.length, i = e.length; ++n < r;) e[i + n] = t[n];
                        return e
                    }

                    function ty(e, t, n, r) {
                        var i = -1,
                            o = null == e ? 0 : e.length;
                        for (r && o && (n = e[++i]); ++i < o;) n = t(n, e[i], i, e);
                        return n
                    }

                    function tb(e, t, n, r) {
                        var i = null == e ? 0 : e.length;
                        for (r && i && (n = e[--i]); i--;) n = t(n, e[i], i, e);
                        return n
                    }

                    function t_(e, t) {
                        for (var n = -1, r = null == e ? 0 : e.length; ++n < r;)
                            if (t(e[n], n, e)) return !0;
                        return !1
                    }
                    var tw = tN("length");

                    function tE(e, t, n) {
                        var r;
                        return n(e, function(e, n, i) {
                            if (t(e, n, i)) return r = n, !1
                        }), r
                    }

                    function tx(e, t, n, r) {
                        for (var i = e.length, o = n + (r ? 1 : -1); r ? o-- : ++o < i;)
                            if (t(e[o], o, e)) return o;
                        return -1
                    }

                    function tA(e, t, n) {
                        return t == t ? function(e, t, n) {
                            for (var r = n - 1, i = e.length; ++r < i;)
                                if (e[r] === t) return r;
                            return -1
                        }(e, t, n) : tx(e, tB, n)
                    }

                    function tS(e, t, n, r) {
                        for (var i = n - 1, o = e.length; ++i < o;)
                            if (r(e[i], t)) return i;
                        return -1
                    }

                    function tB(e) {
                        return e != e
                    }

                    function tT(e, t) {
                        var n = null == e ? 0 : e.length;
                        return n ? tC(e, t) / n : l
                    }

                    function tN(e) {
                        return function(t) {
                            return null == t ? o : t[e]
                        }
                    }

                    function tO(e) {
                        return function(t) {
                            return null == e ? o : e[t]
                        }
                    }

                    function tk(e, t, n, r, i) {
                        return i(e, function(e, i, o) {
                            n = r ? (r = !1, e) : t(n, e, i, o)
                        }), n
                    }

                    function tC(e, t) {
                        for (var n, r = -1, i = e.length; ++r < i;) {
                            var a = t(e[r]);
                            o !== a && (n = o === n ? a : n + a)
                        }
                        return n
                    }

                    function tI(e, t) {
                        for (var n = -1, r = Array(e); ++n < e;) r[n] = t(n);
                        return r
                    }

                    function tL(e) {
                        return e ? e.slice(0, tq(e) + 1).replace(ee, "") : e
                    }

                    function tR(e) {
                        return function(t) {
                            return e(t)
                        }
                    }

                    function tM(e, t) {
                        return tm(t, function(t) {
                            return e[t]
                        })
                    }

                    function tP(e, t) {
                        return e.has(t)
                    }

                    function tj(e, t) {
                        for (var n = -1, r = e.length; ++n < r && tA(t, e[n], 0) > -1;);
                        return n
                    }

                    function tH(e, t) {
                        for (var n = e.length; n-- && tA(t, e[n], 0) > -1;);
                        return n
                    }
                    var tD = tO({
                            À: "A",
                            Á: "A",
                            Â: "A",
                            Ã: "A",
                            Ä: "A",
                            Å: "A",
                            à: "a",
                            á: "a",
                            â: "a",
                            ã: "a",
                            ä: "a",
                            å: "a",
                            Ç: "C",
                            ç: "c",
                            Ð: "D",
                            ð: "d",
                            È: "E",
                            É: "E",
                            Ê: "E",
                            Ë: "E",
                            è: "e",
                            é: "e",
                            ê: "e",
                            ë: "e",
                            Ì: "I",
                            Í: "I",
                            Î: "I",
                            Ï: "I",
                            ì: "i",
                            í: "i",
                            î: "i",
                            ï: "i",
                            Ñ: "N",
                            ñ: "n",
                            Ò: "O",
                            Ó: "O",
                            Ô: "O",
                            Õ: "O",
                            Ö: "O",
                            Ø: "O",
                            ò: "o",
                            ó: "o",
                            ô: "o",
                            õ: "o",
                            ö: "o",
                            ø: "o",
                            Ù: "U",
                            Ú: "U",
                            Û: "U",
                            Ü: "U",
                            ù: "u",
                            ú: "u",
                            û: "u",
                            ü: "u",
                            Ý: "Y",
                            ý: "y",
                            ÿ: "y",
                            Æ: "Ae",
                            æ: "ae",
                            Þ: "Th",
                            þ: "th",
                            ß: "ss",
                            Ā: "A",
                            Ă: "A",
                            Ą: "A",
                            ā: "a",
                            ă: "a",
                            ą: "a",
                            Ć: "C",
                            Ĉ: "C",
                            Ċ: "C",
                            Č: "C",
                            ć: "c",
                            ĉ: "c",
                            ċ: "c",
                            č: "c",
                            Ď: "D",
                            Đ: "D",
                            ď: "d",
                            đ: "d",
                            Ē: "E",
                            Ĕ: "E",
                            Ė: "E",
                            Ę: "E",
                            Ě: "E",
                            ē: "e",
                            ĕ: "e",
                            ė: "e",
                            ę: "e",
                            ě: "e",
                            Ĝ: "G",
                            Ğ: "G",
                            Ġ: "G",
                            Ģ: "G",
                            ĝ: "g",
                            ğ: "g",
                            ġ: "g",
                            ģ: "g",
                            Ĥ: "H",
                            Ħ: "H",
                            ĥ: "h",
                            ħ: "h",
                            Ĩ: "I",
                            Ī: "I",
                            Ĭ: "I",
                            Į: "I",
                            İ: "I",
                            ĩ: "i",
                            ī: "i",
                            ĭ: "i",
                            į: "i",
                            ı: "i",
                            Ĵ: "J",
                            ĵ: "j",
                            Ķ: "K",
                            ķ: "k",
                            ĸ: "k",
                            Ĺ: "L",
                            Ļ: "L",
                            Ľ: "L",
                            Ŀ: "L",
                            Ł: "L",
                            ĺ: "l",
                            ļ: "l",
                            ľ: "l",
                            ŀ: "l",
                            ł: "l",
                            Ń: "N",
                            Ņ: "N",
                            Ň: "N",
                            Ŋ: "N",
                            ń: "n",
                            ņ: "n",
                            ň: "n",
                            ŋ: "n",
                            Ō: "O",
                            Ŏ: "O",
                            Ő: "O",
                            ō: "o",
                            ŏ: "o",
                            ő: "o",
                            Ŕ: "R",
                            Ŗ: "R",
                            Ř: "R",
                            ŕ: "r",
                            ŗ: "r",
                            ř: "r",
                            Ś: "S",
                            Ŝ: "S",
                            Ş: "S",
                            Š: "S",
                            ś: "s",
                            ŝ: "s",
                            ş: "s",
                            š: "s",
                            Ţ: "T",
                            Ť: "T",
                            Ŧ: "T",
                            ţ: "t",
                            ť: "t",
                            ŧ: "t",
                            Ũ: "U",
                            Ū: "U",
                            Ŭ: "U",
                            Ů: "U",
                            Ű: "U",
                            Ų: "U",
                            ũ: "u",
                            ū: "u",
                            ŭ: "u",
                            ů: "u",
                            ű: "u",
                            ų: "u",
                            Ŵ: "W",
                            ŵ: "w",
                            Ŷ: "Y",
                            ŷ: "y",
                            Ÿ: "Y",
                            Ź: "Z",
                            Ż: "Z",
                            Ž: "Z",
                            ź: "z",
                            ż: "z",
                            ž: "z",
                            Ĳ: "IJ",
                            ĳ: "ij",
                            Œ: "Oe",
                            œ: "oe",
                            ŉ: "'n",
                            ſ: "s"
                        }),
                        tU = tO({
                            "&": "&amp;",
                            "<": "&lt;",
                            ">": "&gt;",
                            '"': "&quot;",
                            "'": "&#39;"
                        });

                    function tF(e) {
                        return "\\" + e2[e]
                    }

                    function tz(e) {
                        return eY.test(e)
                    }

                    function tG(e) {
                        var t = -1,
                            n = Array(e.size);
                        return e.forEach(function(e, r) {
                            n[++t] = [r, e]
                        }), n
                    }

                    function tW(e, t) {
                        return function(n) {
                            return e(t(n))
                        }
                    }

                    function tV(e, t) {
                        for (var n = -1, r = e.length, i = 0, o = []; ++n < r;) {
                            var a = e[n];
                            (a === t || a === s) && (e[n] = s, o[i++] = n)
                        }
                        return o
                    }

                    function tK(e) {
                        var t = -1,
                            n = Array(e.size);
                        return e.forEach(function(e) {
                            n[++t] = e
                        }), n
                    }

                    function tX(e) {
                        return tz(e) ? function(e) {
                            for (var t = eZ.lastIndex = 0; eZ.test(e);) ++t;
                            return t
                        }(e) : tw(e)
                    }

                    function tZ(e) {
                        return tz(e) ? e.match(eZ) || [] : e.split("")
                    }

                    function tq(e) {
                        for (var t = e.length; t-- && et.test(e.charAt(t)););
                        return t
                    }
                    var tY = tO({
                            "&amp;": "&",
                            "&lt;": "<",
                            "&gt;": ">",
                            "&quot;": '"',
                            "&#39;": "'"
                        }),
                        t$ = function e(t) {
                            var n, et, ey, eb, e_ = (t = null == t ? e4 : t$.defaults(e4.Object(), t, t$.pick(e4, eJ))).Array,
                                ew = t.Date,
                                eE = t.Error,
                                ex = t.Function,
                                eA = t.Math,
                                eS = t.Object,
                                eB = t.RegExp,
                                eT = t.String,
                                eN = t.TypeError,
                                eO = e_.prototype,
                                ek = ex.prototype,
                                eC = eS.prototype,
                                eI = t["__core-js_shared__"],
                                eL = ek.toString,
                                eR = eC.hasOwnProperty,
                                eM = 0,
                                eP = (n = /[^.]+$/.exec(eI && eI.keys && eI.keys.IE_PROTO || "")) ? "Symbol(src)_1." + n : "",
                                ej = eC.toString,
                                eH = eL.call(eS),
                                eD = e4._,
                                eU = eB("^" + eL.call(eR).replace(J, "\\$&").replace(/hasOwnProperty|(function).*?(?=\\\()| for .+?(?=\\\])/g, "$1.*?") + "$"),
                                eF = te ? t.Buffer : o,
                                ez = t.Symbol,
                                eG = t.Uint8Array,
                                eW = eF ? eF.allocUnsafe : o,
                                eV = tW(eS.getPrototypeOf, eS),
                                eZ = eS.create,
                                eY = eC.propertyIsEnumerable,
                                e2 = eO.splice,
                                e8 = ez ? ez.isConcatSpreadable : o,
                                e6 = ez ? ez.iterator : o,
                                e7 = ez ? ez.toStringTag : o,
                                e9 = function() {
                                    try {
                                        var e = im(eS, "defineProperty");
                                        return e({}, "", {}), e
                                    } catch (e) {}
                                }(),
                                tt = t.clearTimeout !== e4.clearTimeout && t.clearTimeout,
                                tn = ew && ew.now !== e4.Date.now && ew.now,
                                tw = t.setTimeout !== e4.setTimeout && t.setTimeout,
                                tO = eA.ceil,
                                tJ = eA.floor,
                                tQ = eS.getOwnPropertySymbols,
                                t0 = eF ? eF.isBuffer : o,
                                t1 = t.isFinite,
                                t2 = eO.join,
                                t3 = tW(eS.keys, eS),
                                t5 = eA.max,
                                t8 = eA.min,
                                t6 = ew.now,
                                t4 = t.parseInt,
                                t7 = eA.random,
                                t9 = eO.reverse,
                                ne = im(t, "DataView"),
                                nt = im(t, "Map"),
                                nn = im(t, "Promise"),
                                nr = im(t, "Set"),
                                ni = im(t, "WeakMap"),
                                no = im(eS, "create"),
                                na = ni && new ni,
                                nu = {},
                                ns = iF(ne),
                                nc = iF(nt),
                                nl = iF(nn),
                                nf = iF(nr),
                                nh = iF(ni),
                                nd = ez ? ez.prototype : o,
                                np = nd ? nd.valueOf : o,
                                nv = nd ? nd.toString : o;

                            function nm(e) {
                                if (oY(e) && !oD(e) && !r._(e, n_)) {
                                    if (r._(e, nb)) return e;
                                    if (eR.call(e, "__wrapped__")) return iz(e)
                                }
                                return new nb(e)
                            }
                            var ng = function() {
                                function e() {}
                                return function(t) {
                                    if (!oq(t)) return {};
                                    if (eZ) return eZ(t);
                                    e.prototype = t;
                                    var n = new e;
                                    return e.prototype = o, n
                                }
                            }();

                            function ny() {}

                            function nb(e, t) {
                                this.__wrapped__ = e, this.__actions__ = [], this.__chain__ = !!t, this.__index__ = 0, this.__values__ = o
                            }

                            function n_(e) {
                                this.__wrapped__ = e, this.__actions__ = [], this.__dir__ = 1, this.__filtered__ = !1, this.__iteratees__ = [], this.__takeCount__ = 0xffffffff, this.__views__ = []
                            }

                            function nw(e) {
                                var t = -1,
                                    n = null == e ? 0 : e.length;
                                for (this.clear(); ++t < n;) {
                                    var r = e[t];
                                    this.set(r[0], r[1])
                                }
                            }

                            function nE(e) {
                                var t = -1,
                                    n = null == e ? 0 : e.length;
                                for (this.clear(); ++t < n;) {
                                    var r = e[t];
                                    this.set(r[0], r[1])
                                }
                            }

                            function nx(e) {
                                var t = -1,
                                    n = null == e ? 0 : e.length;
                                for (this.clear(); ++t < n;) {
                                    var r = e[t];
                                    this.set(r[0], r[1])
                                }
                            }

                            function nA(e) {
                                var t = -1,
                                    n = null == e ? 0 : e.length;
                                for (this.__data__ = new nx; ++t < n;) this.add(e[t])
                            }

                            function nS(e) {
                                var t = this.__data__ = new nE(e);
                                this.size = t.size
                            }

                            function nB(e, t) {
                                var n = oD(e),
                                    r = !n && oH(e),
                                    i = !n && !r && oG(e),
                                    o = !n && !r && !i && o5(e),
                                    a = n || r || i || o,
                                    u = a ? tI(e.length, eT) : [],
                                    s = u.length;
                                for (var c in e)(t || eR.call(e, c)) && !(a && ("length" == c || i && ("offset" == c || "parent" == c) || o && ("buffer" == c || "byteLength" == c || "byteOffset" == c) || ix(c, s))) && u.push(c);
                                return u
                            }

                            function nT(e) {
                                var t = e.length;
                                return t ? e[rf(0, t - 1)] : o
                            }
                            nm.templateSettings = {
                                escape: K,
                                evaluate: X,
                                interpolate: Z,
                                variable: "",
                                imports: {
                                    _: nm
                                }
                            }, nm.prototype = ny.prototype, nm.prototype.constructor = nm, nb.prototype = ng(ny.prototype), nb.prototype.constructor = nb, n_.prototype = ng(ny.prototype), n_.prototype.constructor = n_, nw.prototype.clear = function() {
                                this.__data__ = no ? no(null) : {}, this.size = 0
                            }, nw.prototype.delete = function(e) {
                                var t = this.has(e) && delete this.__data__[e];
                                return this.size -= !!t, t
                            }, nw.prototype.get = function(e) {
                                var t = this.__data__;
                                if (no) {
                                    var n = t[e];
                                    return n === u ? o : n
                                }
                                return eR.call(t, e) ? t[e] : o
                            }, nw.prototype.has = function(e) {
                                var t = this.__data__;
                                return no ? t[e] !== o : eR.call(t, e)
                            }, nw.prototype.set = function(e, t) {
                                var n = this.__data__;
                                return this.size += +!this.has(e), n[e] = no && o === t ? u : t, this
                            }, nE.prototype.clear = function() {
                                this.__data__ = [], this.size = 0
                            }, nE.prototype.delete = function(e) {
                                var t = this.__data__,
                                    n = nk(t, e);
                                return !(n < 0) && (n == t.length - 1 ? t.pop() : e2.call(t, n, 1), --this.size, !0)
                            }, nE.prototype.get = function(e) {
                                var t = this.__data__,
                                    n = nk(t, e);
                                return n < 0 ? o : t[n][1]
                            }, nE.prototype.has = function(e) {
                                return nk(this.__data__, e) > -1
                            }, nE.prototype.set = function(e, t) {
                                var n = this.__data__,
                                    r = nk(n, e);
                                return r < 0 ? (++this.size, n.push([e, t])) : n[r][1] = t, this
                            }, nx.prototype.clear = function() {
                                this.size = 0, this.__data__ = {
                                    hash: new nw,
                                    map: new(nt || nE),
                                    string: new nw
                                }
                            }, nx.prototype.delete = function(e) {
                                var t = ip(this, e).delete(e);
                                return this.size -= !!t, t
                            }, nx.prototype.get = function(e) {
                                return ip(this, e).get(e)
                            }, nx.prototype.has = function(e) {
                                return ip(this, e).has(e)
                            }, nx.prototype.set = function(e, t) {
                                var n = ip(this, e),
                                    r = n.size;
                                return n.set(e, t), this.size += +(n.size != r), this
                            }, nA.prototype.add = nA.prototype.push = function(e) {
                                return this.__data__.set(e, u), this
                            }, nA.prototype.has = function(e) {
                                return this.__data__.has(e)
                            };

                            function nN(e, t, n) {
                                (o === n || oM(e[t], n)) && (o !== n || t in e) || nL(e, t, n)
                            }

                            function nO(e, t, n) {
                                var r = e[t];
                                eR.call(e, t) && oM(r, n) && (o !== n || t in e) || nL(e, t, n)
                            }

                            function nk(e, t) {
                                for (var n = e.length; n--;)
                                    if (oM(e[n][0], t)) return n;
                                return -1
                            }

                            function nC(e, t, n, r) {
                                return nU(e, function(e, i, o) {
                                    t(r, e, n(e), o)
                                }), r
                            }

                            function nI(e, t) {
                                return e && rG(t, am(t), e)
                            }

                            function nL(e, t, n) {
                                "__proto__" == t && e9 ? e9(e, t, {
                                    configurable: !0,
                                    enumerable: !0,
                                    value: n,
                                    writable: !0
                                }) : e[t] = n
                            }

                            function nR(e, t) {
                                for (var n = -1, r = t.length, i = e_(r), a = null == e; ++n < r;) i[n] = a ? o : af(e, t[n]);
                                return i
                            }

                            function nM(e, t, n) {
                                return e == e && (o !== n && (e = e <= n ? e : n), o !== t && (e = e >= t ? e : t)), e
                            }

                            function nP(e, t, n, r, i, a) {
                                var u, s = 1 & t,
                                    c = 2 & t,
                                    l = 4 & t;
                                if (n && (u = i ? n(e, r, i, a) : n(e)), o !== u) return u;
                                if (!oq(e)) return e;
                                var f = oD(e);
                                if (f) {
                                    if (m = (d = e).length, E = new d.constructor(m), m && "string" == typeof d[0] && eR.call(d, "index") && (E.index = d.index, E.input = d.input), u = E, !s) return rz(e, u)
                                } else {
                                    var d, m, E, T, D, U, F, z, G = ib(e),
                                        W = G == g || G == y;
                                    if (oG(e)) return rP(e, s);
                                    if (G == w || G == h || W && !i) {
                                        if (u = c || W ? {} : iw(e), !s) {
                                            return c ? (T = e, D = (z = u) && rG(e, ag(e), z), rG(T, iy(T), D)) : (U = e, F = nI(u, e), rG(U, ig(U), F))
                                        }
                                    } else {
                                        if (!e1[G]) return i ? e : {};
                                        u = function(e, t, n) {
                                            var r, i, o = e.constructor;
                                            switch (t) {
                                                case N:
                                                    return rj(e);
                                                case p:
                                                case v:
                                                    return new o(+e);
                                                case O:
                                                    return r = n ? rj(e.buffer) : e.buffer, new e.constructor(r, e.byteOffset, e.byteLength);
                                                case k:
                                                case C:
                                                case I:
                                                case L:
                                                case R:
                                                case M:
                                                case P:
                                                case j:
                                                case H:
                                                    return rH(e, n);
                                                case b:
                                                    return new o;
                                                case _:
                                                case S:
                                                    return new o(e);
                                                case x:
                                                    return (i = new e.constructor(e.source, ec.exec(e))).lastIndex = e.lastIndex, i;
                                                case A:
                                                    return new o;
                                                case B:
                                                    return np ? eS(np.call(e)) : {}
                                            }
                                        }(e, G, s)
                                    }
                                }
                                a || (a = new nS);
                                var V = a.get(e);
                                if (V) return V;
                                a.set(e, u), o1(e) ? e.forEach(function(r) {
                                    u.add(nP(r, t, n, r, e, a))
                                }) : o$(e) && e.forEach(function(r, i) {
                                    u.set(i, nP(r, t, n, i, e, a))
                                });
                                var K = l ? c ? is : iu : c ? ag : am,
                                    X = f ? o : K(e);
                                return tf(X || e, function(r, i) {
                                    X && (r = e[i = r]), nO(u, i, nP(r, t, n, i, e, a))
                                }), u
                            }

                            function nj(e, t, n) {
                                var r = n.length;
                                if (null == e) return !r;
                                for (e = eS(e); r--;) {
                                    var i = n[r],
                                        a = t[i],
                                        u = e[i];
                                    if (o === u && !(i in e) || !a(u)) return !1
                                }
                                return !0
                            }

                            function nH(e, t, n) {
                                if ("function" != typeof e) throw new eN(a);
                                return iR(function() {
                                    e.apply(o, n)
                                }, t)
                            }

                            function nD(e, t, n, r) {
                                var i = -1,
                                    o = tp,
                                    a = !0,
                                    u = e.length,
                                    s = [],
                                    c = t.length;
                                if (!u) return s;
                                n && (t = tm(t, tR(n))), r ? (o = tv, a = !1) : t.length >= 200 && (o = tP, a = !1, t = new nA(t));
                                e: for (; ++i < u;) {
                                    var l = e[i],
                                        f = null == n ? l : n(l);
                                    if (l = r || 0 !== l ? l : 0, a && f == f) {
                                        for (var h = c; h--;)
                                            if (t[h] === f) continue e;
                                        s.push(l)
                                    } else o(t, f, r) || s.push(l)
                                }
                                return s
                            }
                            nS.prototype.clear = function() {
                                this.__data__ = new nE, this.size = 0
                            }, nS.prototype.delete = function(e) {
                                var t = this.__data__,
                                    n = t.delete(e);
                                return this.size = t.size, n
                            }, nS.prototype.get = function(e) {
                                return this.__data__.get(e)
                            }, nS.prototype.has = function(e) {
                                return this.__data__.has(e)
                            }, nS.prototype.set = function(e, t) {
                                var n = this.__data__;
                                if (r._(n, nE)) {
                                    var i = n.__data__;
                                    if (!nt || i.length < 199) return i.push([e, t]), this.size = ++n.size, this;
                                    n = this.__data__ = new nx(i)
                                }
                                return n.set(e, t), this.size = n.size, this
                            };
                            var nU = rK(nZ),
                                nF = rK(nq, !0);

                            function nz(e, t) {
                                var n = !0;
                                return nU(e, function(e, r, i) {
                                    return n = !!t(e, r, i)
                                }), n
                            }

                            function nG(e, t, n) {
                                for (var r = -1, i = e.length; ++r < i;) {
                                    var a = e[r],
                                        u = t(a);
                                    if (null != u && (o === s ? u == u && !o3(u) : n(u, s))) var s = u,
                                        c = a
                                }
                                return c
                            }

                            function nW(e, t) {
                                var n = [];
                                return nU(e, function(e, r, i) {
                                    t(e, r, i) && n.push(e)
                                }), n
                            }

                            function nV(e, t, n, r, i) {
                                var o = -1,
                                    a = e.length;
                                for (n || (n = iE), i || (i = []); ++o < a;) {
                                    var u = e[o];
                                    t > 0 && n(u) ? t > 1 ? nV(u, t - 1, n, r, i) : tg(i, u) : r || (i[i.length] = u)
                                }
                                return i
                            }
                            var nK = rX(),
                                nX = rX(!0);

                            function nZ(e, t) {
                                return e && nK(e, t, am)
                            }

                            function nq(e, t) {
                                return e && nX(e, t, am)
                            }

                            function nY(e, t) {
                                return td(t, function(t) {
                                    return oK(e[t])
                                })
                            }

                            function n$(e, t) {
                                t = rL(t, e);
                                for (var n = 0, r = t.length; null != e && n < r;) e = e[iU(t[n++])];
                                return n && n == r ? e : o
                            }

                            function nJ(e, t, n) {
                                var r = t(e);
                                return oD(e) ? r : tg(r, n(e))
                            }

                            function nQ(e) {
                                var t;
                                return null == e ? o === e ? "[object Undefined]" : "[object Null]" : e7 && e7 in eS(e) ? function(e) {
                                    var t = eR.call(e, e7),
                                        n = e[e7];
                                    try {
                                        e[e7] = o;
                                        var r = !0
                                    } catch (e) {}
                                    var i = ej.call(e);
                                    return r && (t ? e[e7] = n : delete e[e7]), i
                                }(e) : (t = e, ej.call(t))
                            }

                            function n0(e, t) {
                                return e > t
                            }

                            function n1(e, t) {
                                return null != e && eR.call(e, t)
                            }

                            function n2(e, t) {
                                return null != e && t in eS(e)
                            }

                            function n3(e, t, n) {
                                for (var r = n ? tv : tp, i = e[0].length, a = e.length, u = a, s = e_(a), c = 1 / 0, l = []; u--;) {
                                    var f = e[u];
                                    u && t && (f = tm(f, tR(t))), c = t8(f.length, c), s[u] = !n && (t || i >= 120 && f.length >= 120) ? new nA(u && f) : o
                                }
                                f = e[0];
                                var h = -1,
                                    d = s[0];
                                e: for (; ++h < i && l.length < c;) {
                                    var p = f[h],
                                        v = t ? t(p) : p;
                                    if (p = n || 0 !== p ? p : 0, !(d ? tP(d, v) : r(l, v, n))) {
                                        for (u = a; --u;) {
                                            var m = s[u];
                                            if (!(m ? tP(m, v) : r(e[u], v, n))) continue e
                                        }
                                        d && d.push(v), l.push(p)
                                    }
                                }
                                return l
                            }

                            function n5(e, t, n) {
                                t = rL(t, e);
                                var r = null == (e = iC(e, t)) ? e : e[iU(iQ(t))];
                                return null == r ? o : tc(r, e, n)
                            }

                            function n8(e) {
                                return oY(e) && nQ(e) == h
                            }

                            function n6(e, t, n, i, a) {
                                return e === t || (null != e && null != t && (oY(e) || oY(t)) ? function(e, t, n, i, a, u) {
                                    var s = oD(e),
                                        c = oD(t),
                                        l = s ? d : ib(e),
                                        f = c ? d : ib(t);
                                    l = l == h ? w : l, f = f == h ? w : f;
                                    var g = l == w,
                                        y = f == w,
                                        E = l == f;
                                    if (E && oG(e)) {
                                        if (!oG(t)) return !1;
                                        s = !0, g = !1
                                    }
                                    if (E && !g) return u || (u = new nS), s || o5(e) ? io(e, t, n, i, a, u) : function(e, t, n, r, i, o, a) {
                                        switch (n) {
                                            case O:
                                                if (e.byteLength != t.byteLength || e.byteOffset != t.byteOffset) break;
                                                e = e.buffer, t = t.buffer;
                                            case N:
                                                if (e.byteLength != t.byteLength || !o(new eG(e), new eG(t))) break;
                                                return !0;
                                            case p:
                                            case v:
                                            case _:
                                                return oM(+e, +t);
                                            case m:
                                                return e.name == t.name && e.message == t.message;
                                            case x:
                                            case S:
                                                return e == t + "";
                                            case b:
                                                var u = tG;
                                            case A:
                                                var s = 1 & r;
                                                if (u || (u = tK), e.size != t.size && !s) break;
                                                var c = a.get(e);
                                                if (c) return c == t;
                                                r |= 2, a.set(e, t);
                                                var l = io(u(e), u(t), r, i, o, a);
                                                return a.delete(e), l;
                                            case B:
                                                if (np) return np.call(e) == np.call(t)
                                        }
                                        return !1
                                    }(e, t, l, n, i, a, u);
                                    if (!(1 & n)) {
                                        var T = g && eR.call(e, "__wrapped__"),
                                            k = y && eR.call(t, "__wrapped__");
                                        if (T || k) {
                                            var C = T ? e.value() : e,
                                                I = k ? t.value() : t;
                                            return u || (u = new nS), a(C, I, n, i, u)
                                        }
                                    }
                                    return !!E && (u || (u = new nS), function(e, t, n, i, a, u) {
                                        var s = 1 & n,
                                            c = iu(e),
                                            l = c.length;
                                        if (l != iu(t).length && !s) return !1;
                                        for (var f = l; f--;) {
                                            var h = c[f];
                                            if (!(s ? h in t : eR.call(t, h))) return !1
                                        }
                                        var d = u.get(e),
                                            p = u.get(t);
                                        if (d && p) return d == t && p == e;
                                        var v = !0;
                                        u.set(e, t), u.set(t, e);
                                        for (var m = s; ++f < l;) {
                                            var g = e[h = c[f]],
                                                y = t[h];
                                            if (i) var b = s ? i(y, g, h, t, e, u) : i(g, y, h, e, t, u);
                                            if (!(o === b ? g === y || a(g, y, n, i, u) : b)) {
                                                v = !1;
                                                break
                                            }
                                            m || (m = "constructor" == h)
                                        }
                                        if (v && !m) {
                                            var _ = e.constructor,
                                                w = t.constructor;
                                            _ != w && "constructor" in e && "constructor" in t && !("function" == typeof _ && r._(_, _) && "function" == typeof w && r._(w, w)) && (v = !1)
                                        }
                                        return u.delete(e), u.delete(t), v
                                    }(e, t, n, i, a, u))
                                }(e, t, n, i, n6, a) : e != e && t != t)
                            }

                            function n4(e, t, n, r) {
                                var i = n.length,
                                    a = i,
                                    u = !r;
                                if (null == e) return !a;
                                for (e = eS(e); i--;) {
                                    var s = n[i];
                                    if (u && s[2] ? s[1] !== e[s[0]] : !(s[0] in e)) return !1
                                }
                                for (; ++i < a;) {
                                    var c = (s = n[i])[0],
                                        l = e[c],
                                        f = s[1];
                                    if (u && s[2]) {
                                        if (o === l && !(c in e)) return !1
                                    } else {
                                        var h = new nS;
                                        if (r) var d = r(l, f, c, e, t, h);
                                        if (!(o === d ? n6(f, l, 3, r, h) : d)) return !1
                                    }
                                }
                                return !0
                            }

                            function n7(e) {
                                var t;
                                return !(!oq(e) || (t = e, eP && eP in t)) && (oK(e) ? eU : eh).test(iF(e))
                            }

                            function n9(e) {
                                return "function" == typeof e ? e : null == e ? az : (void 0 === e ? "undefined" : i._(e)) == "object" ? oD(e) ? ri(e[0], e[1]) : rr(e) : a$(e)
                            }

                            function re(e) {
                                if (!iN(e)) return t3(e);
                                var t = [];
                                for (var n in eS(e)) eR.call(e, n) && "constructor" != n && t.push(n);
                                return t
                            }

                            function rt(e, t) {
                                return e < t
                            }

                            function rn(e, t) {
                                var n = -1,
                                    r = oF(e) ? e_(e.length) : [];
                                return nU(e, function(e, i, o) {
                                    r[++n] = t(e, i, o)
                                }), r
                            }

                            function rr(e) {
                                var t = iv(e);
                                return 1 == t.length && t[0][2] ? iO(t[0][0], t[0][1]) : function(n) {
                                    return n === e || n4(n, e, t)
                                }
                            }

                            function ri(e, t) {
                                var n;
                                return iS(e) && (n = t) == n && !oq(n) ? iO(iU(e), t) : function(n) {
                                    var r = af(n, e);
                                    return o === r && r === t ? ah(n, e) : n6(t, r, 3)
                                }
                            }

                            function ro(e, t, n, r, i) {
                                e !== t && nK(t, function(a, u) {
                                    if (i || (i = new nS), oq(a)) ! function(e, t, n, r, i, a, u) {
                                        var s = iI(e, n),
                                            c = iI(t, n),
                                            l = u.get(c);
                                        if (l) return nN(e, n, l);
                                        var f = a ? a(s, c, n + "", e, t, u) : o,
                                            h = o === f;
                                        if (h) {
                                            var d = oD(c),
                                                p = !d && oG(c),
                                                v = !d && !p && o5(c);
                                            f = c, d || p || v ? oD(s) ? f = s : oz(s) ? f = rz(s) : p ? (h = !1, f = rP(c, !0)) : v ? (h = !1, f = rH(c, !0)) : f = [] : oQ(c) || oH(c) ? (f = s, oH(s) ? f = an(s) : (!oq(s) || oK(s)) && (f = iw(c))) : h = !1
                                        }
                                        h && (u.set(c, f), i(f, c, r, a, u), u.delete(c)), nN(e, n, f)
                                    }(e, t, u, n, ro, r, i);
                                    else {
                                        var s = r ? r(iI(e, u), a, u + "", e, t, i) : o;
                                        o === s && (s = a), nN(e, u, s)
                                    }
                                }, ag)
                            }

                            function ra(e, t) {
                                var n = e.length;
                                if (n) return ix(t += t < 0 ? n : 0, n) ? e[t] : o
                            }

                            function ru(e, t, n) {
                                t = t.length ? tm(t, function(e) {
                                    return oD(e) ? function(t) {
                                        return n$(t, 1 === e.length ? e[0] : e)
                                    } : e
                                }) : [az];
                                var r = -1;
                                t = tm(t, tR(id()));
                                var i = rn(e, function(e, n, i) {
                                        return {
                                            criteria: tm(t, function(t) {
                                                return t(e)
                                            }),
                                            index: ++r,
                                            value: e
                                        }
                                    }),
                                    o = i.length;
                                for (i.sort(function(e, t) {
                                        return function(e, t, n) {
                                            for (var r = -1, i = e.criteria, o = t.criteria, a = i.length, u = n.length; ++r < a;) {
                                                var s = rD(i[r], o[r]);
                                                if (s) {
                                                    if (r >= u) return s;
                                                    return s * ("desc" == n[r] ? -1 : 1)
                                                }
                                            }
                                            return e.index - t.index
                                        }(e, t, n)
                                    }); o--;) i[o] = i[o].value;
                                return i
                            }

                            function rs(e, t, n) {
                                for (var r = -1, i = t.length, o = {}; ++r < i;) {
                                    var a = t[r],
                                        u = n$(e, a);
                                    n(u, a) && rp(o, rL(a, e), u)
                                }
                                return o
                            }

                            function rc(e, t, n, r) {
                                var i = r ? tS : tA,
                                    o = -1,
                                    a = t.length,
                                    u = e;
                                for (e === t && (t = rz(t)), n && (u = tm(e, tR(n))); ++o < a;)
                                    for (var s = 0, c = t[o], l = n ? n(c) : c;
                                        (s = i(u, l, s, r)) > -1;) u !== e && e2.call(u, s, 1), e2.call(e, s, 1);
                                return e
                            }

                            function rl(e, t) {
                                for (var n = e ? t.length : 0, r = n - 1; n--;) {
                                    var i = t[n];
                                    if (n == r || i !== o) {
                                        var o = i;
                                        ix(i) ? e2.call(e, i, 1) : rS(e, i)
                                    }
                                }
                                return e
                            }

                            function rf(e, t) {
                                return e + tJ(t7() * (t - e + 1))
                            }

                            function rh(e, t) {
                                var n = "";
                                if (!e || t < 1 || t > 0x1fffffffffffff) return n;
                                do t % 2 && (n += e), (t = tJ(t / 2)) && (e += e); while (t);
                                return n
                            }

                            function rd(e, t) {
                                return iM(ik(e, t, az), e + "")
                            }

                            function rp(e, t, n, r) {
                                if (!oq(e)) return e;
                                t = rL(t, e);
                                for (var i = -1, a = t.length, u = a - 1, s = e; null != s && ++i < a;) {
                                    var c = iU(t[i]),
                                        l = n;
                                    if ("__proto__" === c || "constructor" === c || "prototype" === c) break;
                                    if (i != u) {
                                        var f = s[c];
                                        l = r ? r(f, c, s) : o, o === l && (l = oq(f) ? f : ix(t[i + 1]) ? [] : {})
                                    }
                                    nO(s, c, l), s = s[c]
                                }
                                return e
                            }
                            var rv = na ? function(e, t) {
                                    return na.set(e, t), e
                                } : az,
                                rm = e9 ? function(e, t) {
                                    return e9(e, "toString", {
                                        configurable: !0,
                                        enumerable: !1,
                                        value: aD(t),
                                        writable: !0
                                    })
                                } : az;

                            function rg(e, t, n) {
                                var r = -1,
                                    i = e.length;
                                t < 0 && (t = -t > i ? 0 : i + t), (n = n > i ? i : n) < 0 && (n += i), i = t > n ? 0 : n - t >>> 0, t >>>= 0;
                                for (var o = e_(i); ++r < i;) o[r] = e[r + t];
                                return o
                            }

                            function ry(e, t) {
                                var n;
                                return nU(e, function(e, r, i) {
                                    return !(n = t(e, r, i))
                                }), !!n
                            }

                            function rb(e, t, n) {
                                var r = 0,
                                    i = null == e ? r : e.length;
                                if ("number" == typeof t && t == t && i <= 0x7fffffff) {
                                    for (; r < i;) {
                                        var o = r + i >>> 1,
                                            a = e[o];
                                        null !== a && !o3(a) && (n ? a <= t : a < t) ? r = o + 1 : i = o
                                    }
                                    return i
                                }
                                return r_(e, t, az, n)
                            }

                            function r_(e, t, n, r) {
                                var i = 0,
                                    a = null == e ? 0 : e.length;
                                if (0 === a) return 0;
                                for (var u = (t = n(t)) != t, s = null === t, c = o3(t), l = o === t; i < a;) {
                                    var f = tJ((i + a) / 2),
                                        h = n(e[f]),
                                        d = o !== h,
                                        p = null === h,
                                        v = h == h,
                                        m = o3(h);
                                    if (u) var g = r || v;
                                    else g = l ? v && (r || d) : s ? v && d && (r || !p) : c ? v && d && !p && (r || !m) : !p && !m && (r ? h <= t : h < t);
                                    g ? i = f + 1 : a = f
                                }
                                return t8(a, 0xfffffffe)
                            }

                            function rw(e, t) {
                                for (var n = -1, r = e.length, i = 0, o = []; ++n < r;) {
                                    var a = e[n],
                                        u = t ? t(a) : a;
                                    if (!n || !oM(u, s)) {
                                        var s = u;
                                        o[i++] = 0 === a ? 0 : a
                                    }
                                }
                                return o
                            }

                            function rE(e) {
                                return "number" == typeof e ? e : o3(e) ? l : +e
                            }

                            function rx(e) {
                                if ("string" == typeof e) return e;
                                if (oD(e)) return tm(e, rx) + "";
                                if (o3(e)) return nv ? nv.call(e) : "";
                                var t = e + "";
                                return "0" == t && 1 / e == -c ? "-0" : t
                            }

                            function rA(e, t, n) {
                                var r = -1,
                                    i = tp,
                                    o = e.length,
                                    a = !0,
                                    u = [],
                                    s = u;
                                if (n) a = !1, i = tv;
                                else if (o >= 200) {
                                    var c = t ? null : r7(e);
                                    if (c) return tK(c);
                                    a = !1, i = tP, s = new nA
                                } else s = t ? [] : u;
                                e: for (; ++r < o;) {
                                    var l = e[r],
                                        f = t ? t(l) : l;
                                    if (l = n || 0 !== l ? l : 0, a && f == f) {
                                        for (var h = s.length; h--;)
                                            if (s[h] === f) continue e;
                                        t && s.push(f), u.push(l)
                                    } else i(s, f, n) || (s !== u && s.push(f), u.push(l))
                                }
                                return u
                            }

                            function rS(e, t) {
                                t = rL(t, e);
                                var n = -1,
                                    r = t.length;
                                if (!r) return !0;
                                for (var o = null == e || (void 0 === e ? "undefined" : i._(e)) !== "object" && "function" != typeof e; ++n < r;) {
                                    var a = t[n];
                                    if ("string" == typeof a) {
                                        if ("__proto__" === a && !eR.call(e, "__proto__")) return !1;
                                        if ("constructor" === a && n + 1 < r && "string" == typeof t[n + 1] && "prototype" === t[n + 1]) {
                                            if (o && 0 === n) continue;
                                            return !1
                                        }
                                    }
                                }
                                var u = iC(e, t);
                                return null == u || delete u[iU(iQ(t))]
                            }

                            function rB(e, t, n, r) {
                                return rp(e, t, n(n$(e, t)), r)
                            }

                            function rT(e, t, n, r) {
                                for (var i = e.length, o = r ? i : -1;
                                    (r ? o-- : ++o < i) && t(e[o], o, e););
                                return n ? rg(e, r ? 0 : o, r ? o + 1 : i) : rg(e, r ? o + 1 : 0, r ? i : o)
                            }

                            function rN(e, t) {
                                var n = e;
                                return r._(n, n_) && (n = n.value()), ty(t, function(e, t) {
                                    return t.func.apply(t.thisArg, tg([e], t.args))
                                }, n)
                            }

                            function rO(e, t, n) {
                                var r = e.length;
                                if (r < 2) return r ? rA(e[0]) : [];
                                for (var i = -1, o = e_(r); ++i < r;)
                                    for (var a = e[i], u = -1; ++u < r;) u != i && (o[i] = nD(o[i] || a, e[u], t, n));
                                return rA(nV(o, 1), t, n)
                            }

                            function rk(e, t, n) {
                                for (var r = -1, i = e.length, a = t.length, u = {}; ++r < i;) {
                                    var s = r < a ? t[r] : o;
                                    n(u, e[r], s)
                                }
                                return u
                            }

                            function rC(e) {
                                return oz(e) ? e : []
                            }

                            function rI(e) {
                                return "function" == typeof e ? e : az
                            }

                            function rL(e, t) {
                                return oD(e) ? e : iS(e, t) ? [e] : iD(ar(e))
                            }

                            function rR(e, t, n) {
                                var r = e.length;
                                return n = o === n ? r : n, !t && n >= r ? e : rg(e, t, n)
                            }
                            var rM = tt || function(e) {
                                return e4.clearTimeout(e)
                            };

                            function rP(e, t) {
                                if (t) return e.slice();
                                var n = e.length,
                                    r = eW ? eW(n) : new e.constructor(n);
                                return e.copy(r), r
                            }

                            function rj(e) {
                                var t = new e.constructor(e.byteLength);
                                return new eG(t).set(new eG(e)), t
                            }

                            function rH(e, t) {
                                var n = t ? rj(e.buffer) : e.buffer;
                                return new e.constructor(n, e.byteOffset, e.length)
                            }

                            function rD(e, t) {
                                if (e !== t) {
                                    var n = o !== e,
                                        r = null === e,
                                        i = e == e,
                                        a = o3(e),
                                        u = o !== t,
                                        s = null === t,
                                        c = t == t,
                                        l = o3(t);
                                    if (!s && !l && !a && e > t || a && u && c && !s && !l || r && u && c || !n && c || !i) return 1;
                                    if (!r && !a && !l && e < t || l && n && i && !r && !a || s && n && i || !u && i || !c) return -1
                                }
                                return 0
                            }

                            function rU(e, t, n, r) {
                                for (var i = -1, o = e.length, a = n.length, u = -1, s = t.length, c = t5(o - a, 0), l = e_(s + c), f = !r; ++u < s;) l[u] = t[u];
                                for (; ++i < a;)(f || i < o) && (l[n[i]] = e[i]);
                                for (; c--;) l[u++] = e[i++];
                                return l
                            }

                            function rF(e, t, n, r) {
                                for (var i = -1, o = e.length, a = -1, u = n.length, s = -1, c = t.length, l = t5(o - u, 0), f = e_(l + c), h = !r; ++i < l;) f[i] = e[i];
                                for (var d = i; ++s < c;) f[d + s] = t[s];
                                for (; ++a < u;)(h || i < o) && (f[d + n[a]] = e[i++]);
                                return f
                            }

                            function rz(e, t) {
                                var n = -1,
                                    r = e.length;
                                for (t || (t = e_(r)); ++n < r;) t[n] = e[n];
                                return t
                            }

                            function rG(e, t, n, r) {
                                var i = !n;
                                n || (n = {});
                                for (var a = -1, u = t.length; ++a < u;) {
                                    var s = t[a],
                                        c = r ? r(n[s], e[s], s, n, e) : o;
                                    o === c && (c = e[s]), i ? nL(n, s, c) : nO(n, s, c)
                                }
                                return n
                            }

                            function rW(e, t) {
                                return function(n, r) {
                                    var i = oD(n) ? tl : nC,
                                        o = t ? t() : {};
                                    return i(n, e, id(r, 2), o)
                                }
                            }

                            function rV(e) {
                                return rd(function(t, n) {
                                    var r = -1,
                                        i = n.length,
                                        a = i > 1 ? n[i - 1] : o,
                                        u = i > 2 ? n[2] : o;
                                    for (a = e.length > 3 && "function" == typeof a ? (i--, a) : o, u && iA(n[0], n[1], u) && (a = i < 3 ? o : a, i = 1), t = eS(t); ++r < i;) {
                                        var s = n[r];
                                        s && e(t, s, r, a)
                                    }
                                    return t
                                })
                            }

                            function rK(e, t) {
                                return function(n, r) {
                                    if (null == n) return n;
                                    if (!oF(n)) return e(n, r);
                                    for (var i = n.length, o = t ? i : -1, a = eS(n);
                                        (t ? o-- : ++o < i) && !1 !== r(a[o], o, a););
                                    return n
                                }
                            }

                            function rX(e) {
                                return function(t, n, r) {
                                    for (var i = -1, o = eS(t), a = r(t), u = a.length; u--;) {
                                        var s = a[e ? u : ++i];
                                        if (!1 === n(o[s], s, o)) break
                                    }
                                    return t
                                }
                            }

                            function rZ(e) {
                                return function(t) {
                                    var n = tz(t = ar(t)) ? tZ(t) : o,
                                        r = n ? n[0] : t.charAt(0),
                                        i = n ? rR(n, 1).join("") : t.slice(1);
                                    return r[e]() + i
                                }
                            }

                            function rq(e) {
                                return function(t) {
                                    return ty(aP(aN(t).replace(eK, "")), e, "")
                                }
                            }

                            function rY(e) {
                                return function() {
                                    var t = arguments;
                                    switch (t.length) {
                                        case 0:
                                            return new e;
                                        case 1:
                                            return new e(t[0]);
                                        case 2:
                                            return new e(t[0], t[1]);
                                        case 3:
                                            return new e(t[0], t[1], t[2]);
                                        case 4:
                                            return new e(t[0], t[1], t[2], t[3]);
                                        case 5:
                                            return new e(t[0], t[1], t[2], t[3], t[4]);
                                        case 6:
                                            return new e(t[0], t[1], t[2], t[3], t[4], t[5]);
                                        case 7:
                                            return new e(t[0], t[1], t[2], t[3], t[4], t[5], t[6])
                                    }
                                    var n = ng(e.prototype),
                                        r = e.apply(n, t);
                                    return oq(r) ? r : n
                                }
                            }

                            function r$(e) {
                                return function(t, n, r) {
                                    var i = eS(t);
                                    if (!oF(t)) {
                                        var a = id(n, 3);
                                        t = am(t), n = function(e) {
                                            return a(i[e], e, i)
                                        }
                                    }
                                    var u = e(t, n, r);
                                    return u > -1 ? i[a ? t[u] : u] : o
                                }
                            }

                            function rJ(e) {
                                return ia(function(t) {
                                    var n = t.length,
                                        r = n,
                                        i = nb.prototype.thru;
                                    for (e && t.reverse(); r--;) {
                                        var u = t[r];
                                        if ("function" != typeof u) throw new eN(a);
                                        if (i && !s && "wrapper" == il(u)) var s = new nb([], !0)
                                    }
                                    for (r = s ? r : n; ++r < n;) {
                                        var c = il(u = t[r]),
                                            l = "wrapper" == c ? ic(u) : o;
                                        s = l && iB(l[0]) && 424 == l[1] && !l[4].length && 1 == l[9] ? s[il(l[0])].apply(s, l[3]) : 1 == u.length && iB(u) ? s[c]() : s.thru(u)
                                    }
                                    return function() {
                                        var e = arguments,
                                            r = e[0];
                                        if (s && 1 == e.length && oD(r)) return s.plant(r).value();
                                        for (var i = 0, o = n ? t[i].apply(this, e) : r; ++i < n;) o = t[i].call(this, o);
                                        return o
                                    }
                                })
                            }

                            function rQ(e, t, n, i, a, u, s, c, l, f) {
                                var h = 128 & t,
                                    d = 1 & t,
                                    p = 2 & t,
                                    v = 24 & t,
                                    m = 512 & t,
                                    g = p ? o : rY(e);

                                function y() {
                                    for (var b = arguments.length, _ = e_(b), w = b; w--;) _[w] = arguments[w];
                                    if (v) var E = ih(y),
                                        x = function(e, t) {
                                            for (var n = e.length, r = 0; n--;) e[n] === t && ++r;
                                            return r
                                        }(_, E);
                                    if (i && (_ = rU(_, i, a, v)), u && (_ = rF(_, u, s, v)), b -= x, v && b < f) {
                                        var A = tV(_, E);
                                        return r6(e, t, rQ, y.placeholder, n, _, A, c, l, f - b)
                                    }
                                    var S = d ? n : this,
                                        B = p ? S[e] : e;
                                    return b = _.length, c ? _ = function(e, t) {
                                        for (var n = e.length, r = t8(t.length, n), i = rz(e); r--;) {
                                            var a = t[r];
                                            e[r] = ix(a, n) ? i[a] : o
                                        }
                                        return e
                                    }(_, c) : m && b > 1 && _.reverse(), h && l < b && (_.length = l), this && this !== e4 && r._(this, y) && (B = g || rY(B)), B.apply(S, _)
                                }
                                return y
                            }

                            function r0(e, t) {
                                return function(n, r) {
                                    var i, o;
                                    return i = t(r), o = {}, nZ(n, function(t, n, r) {
                                        e(o, i(t), n, r)
                                    }), o
                                }
                            }

                            function r1(e, t) {
                                return function(n, r) {
                                    var i;
                                    if (o === n && o === r) return t;
                                    if (o !== n && (i = n), o !== r) {
                                        if (o === i) return r;
                                        "string" == typeof n || "string" == typeof r ? (n = rx(n), r = rx(r)) : (n = rE(n), r = rE(r)), i = e(n, r)
                                    }
                                    return i
                                }
                            }

                            function r2(e) {
                                return ia(function(t) {
                                    return t = tm(t, tR(id())), rd(function(n) {
                                        var r = this;
                                        return e(t, function(e) {
                                            return tc(e, r, n)
                                        })
                                    })
                                })
                            }

                            function r3(e, t) {
                                var n = (t = o === t ? " " : rx(t)).length;
                                if (n < 2) return n ? rh(t, e) : t;
                                var r = rh(t, tO(e / tX(t)));
                                return tz(t) ? rR(tZ(r), 0, e).join("") : r.slice(0, e)
                            }

                            function r5(e) {
                                return function(t, n, r) {
                                    r && "number" != typeof r && iA(t, n, r) && (n = r = o), t = o7(t), o === n ? (n = t, t = 0) : n = o7(n), r = o === r ? t < n ? 1 : -1 : o7(r);
                                    for (var i = t, a = n, u = r, s = -1, c = t5(tO((a - i) / (u || 1)), 0), l = e_(c); c--;) l[e ? c : ++s] = i, i += u;
                                    return l
                                }
                            }

                            function r8(e) {
                                return function(t, n) {
                                    return ("string" != typeof t || "string" != typeof n) && (t = at(t), n = at(n)), e(t, n)
                                }
                            }

                            function r6(e, t, n, r, i, a, u, s, c, l) {
                                var f = 8 & t,
                                    h = f ? u : o,
                                    d = f ? o : u,
                                    p = f ? a : o,
                                    v = f ? o : a;
                                t |= f ? 32 : 64, 4 & (t &= ~(f ? 64 : 32)) || (t &= -4);
                                var m = [e, t, i, p, h, v, d, s, c, l],
                                    g = n.apply(o, m);
                                return iB(e) && iL(g, m), g.placeholder = r, iP(g, e, t)
                            }

                            function r4(e) {
                                var t = eA[e];
                                return function(e, n) {
                                    if (e = at(e), (n = null == n ? 0 : t8(o9(n), 292)) && t1(e)) {
                                        var r = (ar(e) + "e").split("e");
                                        return +((r = (ar(t(r[0] + "e" + (+r[1] + n))) + "e").split("e"))[0] + "e" + (r[1] - n))
                                    }
                                    return t(e)
                                }
                            }
                            var r7 = nr && 1 / tK(new nr([, -0]))[1] == c ? function(e) {
                                return new nr(e)
                            } : aX;

                            function r9(e) {
                                return function(t) {
                                    var n, r, i = ib(t);
                                    return i == b ? tG(t) : i == A ? (n = -1, r = Array(t.size), t.forEach(function(e) {
                                        r[++n] = [e, e]
                                    }), r) : tm(e(t), function(e) {
                                        return [e, t[e]]
                                    })
                                }
                            }

                            function ie(e, t, n, i, u, c, l, f) {
                                var h = 2 & t;
                                if (!h && "function" != typeof e) throw new eN(a);
                                var d = i ? i.length : 0;
                                if (d || (t &= -97, i = u = o), l = o === l ? l : t5(o9(l), 0), f = o === f ? f : o9(f), d -= u ? u.length : 0, 64 & t) {
                                    var p = i,
                                        v = u;
                                    i = u = o
                                }
                                var m = h ? o : ic(e),
                                    g = [e, t, n, i, u, p, v, c, l, f];
                                if (m && function(e, t) {
                                        var n = e[1],
                                            r = t[1],
                                            i = n | r,
                                            o = i < 131,
                                            a = 128 == r && 8 == n || 128 == r && 256 == n && e[7].length <= t[8] || 384 == r && t[7].length <= t[8] && 8 == n;
                                        if (o || a) {
                                            1 & r && (e[2] = t[2], i |= 1 & n ? 0 : 4);
                                            var u = t[3];
                                            if (u) {
                                                var c = e[3];
                                                e[3] = c ? rU(c, u, t[4]) : u, e[4] = c ? tV(e[3], s) : t[4]
                                            }(u = t[5]) && (c = e[5], e[5] = c ? rF(c, u, t[6]) : u, e[6] = c ? tV(e[5], s) : t[6]), (u = t[7]) && (e[7] = u), 128 & r && (e[8] = null == e[8] ? t[8] : t8(e[8], t[8])), null == e[9] && (e[9] = t[9]), e[0] = t[0], e[1] = i
                                        }
                                    }(g, m), e = g[0], t = g[1], n = g[2], i = g[3], u = g[4], (f = g[9] = g[9] === o ? h ? 0 : e.length : t5(g[9] - d, 0)) || !(24 & t) || (t &= -25), t && 1 != t) 8 == t || 16 == t ? O = function(e, t, n) {
                                    var i = rY(e);

                                    function a() {
                                        for (var u = arguments.length, s = e_(u), c = u, l = ih(a); c--;) s[c] = arguments[c];
                                        var f = u < 3 && s[0] !== l && s[u - 1] !== l ? [] : tV(s, l);
                                        return (u -= f.length) < n ? r6(e, t, rQ, a.placeholder, o, s, f, o, o, n - u) : tc(this && this !== e4 && r._(this, a) ? i : e, this, s)
                                    }
                                    return a
                                }(e, t, f) : 32 != t && 33 != t || u.length ? O = rQ.apply(o, g) : (y = e, b = t, _ = n, w = i, E = 1 & b, x = rY(y), O = function e() {
                                    for (var t = -1, n = arguments.length, i = -1, o = w.length, a = e_(o + n), u = this && this !== e4 && r._(this, e) ? x : y; ++i < o;) a[i] = w[i];
                                    for (; n--;) a[i++] = arguments[++t];
                                    return tc(u, E ? _ : this, a)
                                });
                                else var y, b, _, w, E, x, A, S, B, T, N, O = (A = e, S = t, B = n, T = 1 & S, N = rY(A), function e() {
                                    return (this && this !== e4 && r._(this, e) ? N : A).apply(T ? B : this, arguments)
                                });
                                return iP((m ? rv : iL)(O, g), e, t)
                            }

                            function it(e, t, n, r) {
                                return o === e || oM(e, eC[n]) && !eR.call(r, n) ? t : e
                            }

                            function ir(e, t, n, r, i, a) {
                                return oq(e) && oq(t) && (a.set(t, e), ro(e, t, o, ir, a), a.delete(t)), e
                            }

                            function ii(e) {
                                return oQ(e) ? o : e
                            }

                            function io(e, t, n, r, i, a) {
                                var u = 1 & n,
                                    s = e.length,
                                    c = t.length;
                                if (s != c && !(u && c > s)) return !1;
                                var l = a.get(e),
                                    f = a.get(t);
                                if (l && f) return l == t && f == e;
                                var h = -1,
                                    d = !0,
                                    p = 2 & n ? new nA : o;
                                for (a.set(e, t), a.set(t, e); ++h < s;) {
                                    var v = e[h],
                                        m = t[h];
                                    if (r) var g = u ? r(m, v, h, t, e, a) : r(v, m, h, e, t, a);
                                    if (o !== g) {
                                        if (g) continue;
                                        d = !1;
                                        break
                                    }
                                    if (p) {
                                        if (!t_(t, function(e, t) {
                                                if (!tP(p, t) && (v === e || i(v, e, n, r, a))) return p.push(t)
                                            })) {
                                            d = !1;
                                            break
                                        }
                                    } else if (!(v === m || i(v, m, n, r, a))) {
                                        d = !1;
                                        break
                                    }
                                }
                                return a.delete(e), a.delete(t), d
                            }

                            function ia(e) {
                                return iM(ik(e, o, iZ), e + "")
                            }

                            function iu(e) {
                                return nJ(e, am, ig)
                            }

                            function is(e) {
                                return nJ(e, ag, iy)
                            }
                            var ic = na ? function(e) {
                                return na.get(e)
                            } : aX;

                            function il(e) {
                                for (var t = e.name + "", n = nu[t], r = eR.call(nu, t) ? n.length : 0; r--;) {
                                    var i = n[r],
                                        o = i.func;
                                    if (null == o || o == e) return i.name
                                }
                                return t
                            }

                            function ih(e) {
                                return (eR.call(nm, "placeholder") ? nm : e).placeholder
                            }

                            function id() {
                                var e = nm.iteratee || aG;
                                return e = e === aG ? n9 : e, arguments.length ? e(arguments[0], arguments[1]) : e
                            }

                            function ip(e, t) {
                                var n, r, o = e.__data__;
                                return ("string" == (r = void 0 === (n = t) ? "undefined" : i._(n)) || "number" == r || "symbol" == r || "boolean" == r ? "__proto__" !== n : null === n) ? o["string" == typeof t ? "string" : "hash"] : o.map
                            }

                            function iv(e) {
                                for (var t = am(e), n = t.length; n--;) {
                                    var r, i = t[n],
                                        o = e[i];
                                    t[n] = [i, o, (r = o) == r && !oq(r)]
                                }
                                return t
                            }

                            function im(e, t) {
                                var n = null == e ? o : e[t];
                                return n7(n) ? n : o
                            }
                            var ig = tQ ? function(e) {
                                    return null == e ? [] : td(tQ(e = eS(e)), function(t) {
                                        return eY.call(e, t)
                                    })
                                } : a0,
                                iy = tQ ? function(e) {
                                    for (var t = []; e;) tg(t, ig(e)), e = eV(e);
                                    return t
                                } : a0,
                                ib = nQ;

                            function i_(e, t, n) {
                                t = rL(t, e);
                                for (var r = -1, i = t.length, o = !1; ++r < i;) {
                                    var a = iU(t[r]);
                                    if (!(o = null != e && n(e, a))) break;
                                    e = e[a]
                                }
                                return o || ++r != i ? o : !!(i = null == e ? 0 : e.length) && oZ(i) && ix(a, i) && (oD(e) || oH(e))
                            }

                            function iw(e) {
                                return "function" != typeof e.constructor || iN(e) ? {} : ng(eV(e))
                            }

                            function iE(e) {
                                return oD(e) || oH(e) || !!(e8 && e && e[e8])
                            }

                            function ix(e, t) {
                                var n = void 0 === e ? "undefined" : i._(e);
                                return !!(t = null == t ? 0x1fffffffffffff : t) && ("number" == n || "symbol" != n && ep.test(e)) && e > -1 && e % 1 == 0 && e < t
                            }

                            function iA(e, t, n) {
                                if (!oq(n)) return !1;
                                var r = void 0 === t ? "undefined" : i._(t);
                                return ("number" == r ? !!(oF(n) && ix(t, n.length)) : "string" == r && t in n) && oM(n[t], e)
                            }

                            function iS(e, t) {
                                if (oD(e)) return !1;
                                var n = void 0 === e ? "undefined" : i._(e);
                                return !!("number" == n || "symbol" == n || "boolean" == n || null == e || o3(e)) || Y.test(e) || !q.test(e) || null != t && e in eS(t)
                            }

                            function iB(e) {
                                var t = il(e),
                                    n = nm[t];
                                if ("function" != typeof n || !(t in n_.prototype)) return !1;
                                if (e === n) return !0;
                                var r = ic(n);
                                return !!r && e === r[0]
                            }(ne && ib(new ne(new ArrayBuffer(1))) != O || nt && ib(new nt) != b || nn && ib(nn.resolve()) != E || nr && ib(new nr) != A || ni && ib(new ni) != T) && (ib = function(e) {
                                var t = nQ(e),
                                    n = t == w ? e.constructor : o,
                                    r = n ? iF(n) : "";
                                if (r) switch (r) {
                                    case ns:
                                        return O;
                                    case nc:
                                        return b;
                                    case nl:
                                        return E;
                                    case nf:
                                        return A;
                                    case nh:
                                        return T
                                }
                                return t
                            });
                            var iT = eI ? oK : a1;

                            function iN(e) {
                                var t = e && e.constructor;
                                return e === ("function" == typeof t && t.prototype || eC)
                            }

                            function iO(e, t) {
                                return function(n) {
                                    return null != n && n[e] === t && (o !== t || e in eS(n))
                                }
                            }

                            function ik(e, t, n) {
                                return t = t5(o === t ? e.length - 1 : t, 0),
                                    function() {
                                        for (var r = arguments, i = -1, o = t5(r.length - t, 0), a = e_(o); ++i < o;) a[i] = r[t + i];
                                        i = -1;
                                        for (var u = e_(t + 1); ++i < t;) u[i] = r[i];
                                        return u[t] = n(a), tc(e, this, u)
                                    }
                            }

                            function iC(e, t) {
                                return t.length < 2 ? e : n$(e, rg(t, 0, -1))
                            }

                            function iI(e, t) {
                                if (("constructor" !== t || "function" != typeof e[t]) && "__proto__" != t) return e[t]
                            }
                            var iL = ij(rv),
                                iR = tw || function(e, t) {
                                    return e4.setTimeout(e, t)
                                },
                                iM = ij(rm);

                            function iP(e, t, n) {
                                var r, i, o, a = t + "";
                                return iM(e, function(e, t) {
                                    var n = t.length;
                                    if (!n) return e;
                                    var r = n - 1;
                                    return t[r] = (n > 1 ? "& " : "") + t[r], t = t.join(n > 2 ? ", " : " "), e.replace(en, "{\n/* [wrapped with " + t + "] */\n")
                                }(a, (r = (o = a.match(er)) ? o[1].split(ei) : [], i = n, tf(f, function(e) {
                                    var t = "_." + e[0];
                                    i & e[1] && !tp(r, t) && r.push(t)
                                }), r.sort())))
                            }

                            function ij(e) {
                                var t = 0,
                                    n = 0;
                                return function() {
                                    var r = t6(),
                                        i = 16 - (r - n);
                                    if (n = r, i > 0) {
                                        if (++t >= 800) return arguments[0]
                                    } else t = 0;
                                    return e.apply(o, arguments)
                                }
                            }

                            function iH(e, t) {
                                var n = -1,
                                    r = e.length,
                                    i = r - 1;
                                for (t = o === t ? r : t; ++n < t;) {
                                    var a = rf(n, i),
                                        u = e[a];
                                    e[a] = e[n], e[n] = u
                                }
                                return e.length = t, e
                            }
                            var iD = (ey = (et = oO(function(e) {
                                var t = [];
                                return 46 === e.charCodeAt(0) && t.push(""), e.replace($, function(e, n, r, i) {
                                    t.push(r ? i.replace(eu, "$1") : n || e)
                                }), t
                            }, function(e) {
                                return 500 === ey.size && ey.clear(), e
                            })).cache, et);

                            function iU(e) {
                                if ("string" == typeof e || o3(e)) return e;
                                var t = e + "";
                                return "0" == t && 1 / e == -c ? "-0" : t
                            }

                            function iF(e) {
                                if (null != e) {
                                    try {
                                        return eL.call(e)
                                    } catch (e) {}
                                    try {
                                        return e + ""
                                    } catch (e) {}
                                }
                                return ""
                            }

                            function iz(e) {
                                if (r._(e, n_)) return e.clone();
                                var t = new nb(e.__wrapped__, e.__chain__);
                                return t.__actions__ = rz(e.__actions__), t.__index__ = e.__index__, t.__values__ = e.__values__, t
                            }
                            var iG = rd(function(e, t) {
                                    return oz(e) ? nD(e, nV(t, 1, oz, !0)) : []
                                }),
                                iW = rd(function(e, t) {
                                    var n = iQ(t);
                                    return oz(n) && (n = o), oz(e) ? nD(e, nV(t, 1, oz, !0), id(n, 2)) : []
                                }),
                                iV = rd(function(e, t) {
                                    var n = iQ(t);
                                    return oz(n) && (n = o), oz(e) ? nD(e, nV(t, 1, oz, !0), o, n) : []
                                });

                            function iK(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                if (!r) return -1;
                                var i = null == n ? 0 : o9(n);
                                return i < 0 && (i = t5(r + i, 0)), tx(e, id(t, 3), i)
                            }

                            function iX(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                if (!r) return -1;
                                var i = r - 1;
                                return o !== n && (i = o9(n), i = n < 0 ? t5(r + i, 0) : t8(i, r - 1)), tx(e, id(t, 3), i, !0)
                            }

                            function iZ(e) {
                                return (null == e ? 0 : e.length) ? nV(e, 1) : []
                            }

                            function iq(e) {
                                return e && e.length ? e[0] : o
                            }
                            var iY = rd(function(e) {
                                    var t = tm(e, rC);
                                    return t.length && t[0] === e[0] ? n3(t) : []
                                }),
                                i$ = rd(function(e) {
                                    var t = iQ(e),
                                        n = tm(e, rC);
                                    return t === iQ(n) ? t = o : n.pop(), n.length && n[0] === e[0] ? n3(n, id(t, 2)) : []
                                }),
                                iJ = rd(function(e) {
                                    var t = iQ(e),
                                        n = tm(e, rC);
                                    return (t = "function" == typeof t ? t : o) && n.pop(), n.length && n[0] === e[0] ? n3(n, o, t) : []
                                });

                            function iQ(e) {
                                var t = null == e ? 0 : e.length;
                                return t ? e[t - 1] : o
                            }
                            var i0 = rd(i1);

                            function i1(e, t) {
                                return e && e.length && t && t.length ? rc(e, t) : e
                            }
                            var i2 = ia(function(e, t) {
                                var n = null == e ? 0 : e.length,
                                    r = nR(e, t);
                                return rl(e, tm(t, function(e) {
                                    return ix(e, n) ? +e : e
                                }).sort(rD)), r
                            });

                            function i3(e) {
                                return null == e ? e : t9.call(e)
                            }
                            var i5 = rd(function(e) {
                                    return rA(nV(e, 1, oz, !0))
                                }),
                                i8 = rd(function(e) {
                                    var t = iQ(e);
                                    return oz(t) && (t = o), rA(nV(e, 1, oz, !0), id(t, 2))
                                }),
                                i6 = rd(function(e) {
                                    var t = iQ(e);
                                    return t = "function" == typeof t ? t : o, rA(nV(e, 1, oz, !0), o, t)
                                });

                            function i4(e) {
                                if (!(e && e.length)) return [];
                                var t = 0;
                                return e = td(e, function(e) {
                                    if (oz(e)) return t = t5(e.length, t), !0
                                }), tI(t, function(t) {
                                    return tm(e, tN(t))
                                })
                            }

                            function i7(e, t) {
                                if (!(e && e.length)) return [];
                                var n = i4(e);
                                return null == t ? n : tm(n, function(e) {
                                    return tc(t, o, e)
                                })
                            }
                            var i9 = rd(function(e, t) {
                                    return oz(e) ? nD(e, t) : []
                                }),
                                oe = rd(function(e) {
                                    return rO(td(e, oz))
                                }),
                                ot = rd(function(e) {
                                    var t = iQ(e);
                                    return oz(t) && (t = o), rO(td(e, oz), id(t, 2))
                                }),
                                on = rd(function(e) {
                                    var t = iQ(e);
                                    return t = "function" == typeof t ? t : o, rO(td(e, oz), o, t)
                                }),
                                or = rd(i4),
                                oi = rd(function(e) {
                                    var t = e.length,
                                        n = t > 1 ? e[t - 1] : o;
                                    return n = "function" == typeof n ? (e.pop(), n) : o, i7(e, n)
                                });

                            function oo(e) {
                                var t = nm(e);
                                return t.__chain__ = !0, t
                            }

                            function oa(e, t) {
                                return t(e)
                            }
                            var ou = ia(function(e) {
                                    var t = e.length,
                                        n = t ? e[0] : 0,
                                        i = this.__wrapped__,
                                        a = function(t) {
                                            return nR(t, e)
                                        };
                                    return t > 1 || this.__actions__.length || !r._(i, n_) || !ix(n) ? this.thru(a) : ((i = i.slice(n, +n + +!!t)).__actions__.push({
                                        func: oa,
                                        args: [a],
                                        thisArg: o
                                    }), new nb(i, this.__chain__).thru(function(e) {
                                        return t && !e.length && e.push(o), e
                                    }))
                                }),
                                os = rW(function(e, t, n) {
                                    eR.call(e, n) ? ++e[n] : nL(e, n, 1)
                                }),
                                oc = r$(iK),
                                ol = r$(iX);

                            function of(e, t) {
                                return (oD(e) ? tf : nU)(e, id(t, 3))
                            }

                            function oh(e, t) {
                                return (oD(e) ? function(e, t) {
                                    for (var n = null == e ? 0 : e.length; n-- && !1 !== t(e[n], n, e););
                                    return e
                                } : nF)(e, id(t, 3))
                            }
                            var od = rW(function(e, t, n) {
                                    eR.call(e, n) ? e[n].push(t) : nL(e, n, [t])
                                }),
                                op = rd(function(e, t, n) {
                                    var r = -1,
                                        i = "function" == typeof t,
                                        o = oF(e) ? e_(e.length) : [];
                                    return nU(e, function(e) {
                                        o[++r] = i ? tc(t, e, n) : n5(e, t, n)
                                    }), o
                                }),
                                ov = rW(function(e, t, n) {
                                    nL(e, n, t)
                                });

                            function om(e, t) {
                                return (oD(e) ? tm : rn)(e, id(t, 3))
                            }
                            var og = rW(function(e, t, n) {
                                    e[+!n].push(t)
                                }, function() {
                                    return [
                                        [],
                                        []
                                    ]
                                }),
                                oy = rd(function(e, t) {
                                    if (null == e) return [];
                                    var n = t.length;
                                    return n > 1 && iA(e, t[0], t[1]) ? t = [] : n > 2 && iA(t[0], t[1], t[2]) && (t = [t[0]]), ru(e, nV(t, 1), [])
                                }),
                                ob = tn || function() {
                                    return e4.Date.now()
                                };

                            function o_(e, t, n) {
                                return t = n ? o : t, t = e && null == t ? e.length : t, ie(e, 128, o, o, o, o, t)
                            }

                            function ow(e, t) {
                                var n;
                                if ("function" != typeof t) throw new eN(a);
                                return e = o9(e),
                                    function() {
                                        return --e > 0 && (n = t.apply(this, arguments)), e <= 1 && (t = o), n
                                    }
                            }
                            var oE = rd(function(e, t, n) {
                                    var r = 1;
                                    if (n.length) {
                                        var i = tV(n, ih(oE));
                                        r |= 32
                                    }
                                    return ie(e, r, t, n, i)
                                }),
                                ox = rd(function(e, t, n) {
                                    var r = 3;
                                    if (n.length) {
                                        var i = tV(n, ih(ox));
                                        r |= 32
                                    }
                                    return ie(t, r, e, n, i)
                                });

                            function oA(e, t, n) {
                                t = n ? o : t;
                                var r = ie(e, 8, o, o, o, o, o, t);
                                return r.placeholder = oA.placeholder, r
                            }

                            function oS(e, t, n) {
                                t = n ? o : t;
                                var r = ie(e, 16, o, o, o, o, o, t);
                                return r.placeholder = oS.placeholder, r
                            }

                            function oB(e, t, n) {
                                var r, i, u, s, c, l, f = 0,
                                    h = !1,
                                    d = !1,
                                    p = !0;
                                if ("function" != typeof e) throw new eN(a);

                                function v(t) {
                                    var n = r,
                                        a = i;
                                    return r = i = o, f = t, s = e.apply(a, n)
                                }

                                function m(e) {
                                    var n = e - l,
                                        r = e - f;
                                    return o === l || n >= t || n < 0 || d && r >= u
                                }

                                function g() {
                                    var e, n, r, i = ob();
                                    if (m(i)) return y(i);
                                    c = iR(g, (e = i - l, n = i - f, r = t - e, d ? t8(r, u - n) : r))
                                }

                                function y(e) {
                                    return (c = o, p && r) ? v(e) : (r = i = o, s)
                                }

                                function b() {
                                    var e, n = ob(),
                                        a = m(n);
                                    if (r = arguments, i = this, l = n, a) {
                                        if (o === c) return f = e = l, c = iR(g, t), h ? v(e) : s;
                                        if (d) return rM(c), c = iR(g, t), v(l)
                                    }
                                    return o === c && (c = iR(g, t)), s
                                }
                                return t = at(t) || 0, oq(n) && (h = !!n.leading, u = (d = "maxWait" in n) ? t5(at(n.maxWait) || 0, t) : u, p = "trailing" in n ? !!n.trailing : p), b.cancel = function() {
                                    o !== c && rM(c), f = 0, r = l = i = c = o
                                }, b.flush = function() {
                                    return o === c ? s : y(ob())
                                }, b
                            }
                            var oT = rd(function(e, t) {
                                    return nH(e, 1, t)
                                }),
                                oN = rd(function(e, t, n) {
                                    return nH(e, at(t) || 0, n)
                                });

                            function oO(e, t) {
                                if ("function" != typeof e || null != t && "function" != typeof t) throw new eN(a);
                                var n = function() {
                                    var r = arguments,
                                        i = t ? t.apply(this, r) : r[0],
                                        o = n.cache;
                                    if (o.has(i)) return o.get(i);
                                    var a = e.apply(this, r);
                                    return n.cache = o.set(i, a) || o, a
                                };
                                return n.cache = new(oO.Cache || nx), n
                            }

                            function ok(e) {
                                if ("function" != typeof e) throw new eN(a);
                                return function() {
                                    var t = arguments;
                                    switch (t.length) {
                                        case 0:
                                            return !e.call(this);
                                        case 1:
                                            return !e.call(this, t[0]);
                                        case 2:
                                            return !e.call(this, t[0], t[1]);
                                        case 3:
                                            return !e.call(this, t[0], t[1], t[2])
                                    }
                                    return !e.apply(this, t)
                                }
                            }
                            oO.Cache = nx;
                            var oC = rd(function(e, t) {
                                    var n = (t = 1 == t.length && oD(t[0]) ? tm(t[0], tR(id())) : tm(nV(t, 1), tR(id()))).length;
                                    return rd(function(r) {
                                        for (var i = -1, o = t8(r.length, n); ++i < o;) r[i] = t[i].call(this, r[i]);
                                        return tc(e, this, r)
                                    })
                                }),
                                oI = rd(function(e, t) {
                                    var n = tV(t, ih(oI));
                                    return ie(e, 32, o, t, n)
                                }),
                                oL = rd(function(e, t) {
                                    var n = tV(t, ih(oL));
                                    return ie(e, 64, o, t, n)
                                }),
                                oR = ia(function(e, t) {
                                    return ie(e, 256, o, o, o, t)
                                });

                            function oM(e, t) {
                                return e === t || e != e && t != t
                            }
                            var oP = r8(n0),
                                oj = r8(function(e, t) {
                                    return e >= t
                                }),
                                oH = n8(function() {
                                    return arguments
                                }()) ? n8 : function(e) {
                                    return oY(e) && eR.call(e, "callee") && !eY.call(e, "callee")
                                },
                                oD = e_.isArray,
                                oU = tr ? tR(tr) : function(e) {
                                    return oY(e) && nQ(e) == N
                                };

                            function oF(e) {
                                return null != e && oZ(e.length) && !oK(e)
                            }

                            function oz(e) {
                                return oY(e) && oF(e)
                            }
                            var oG = t0 || a1,
                                oW = ti ? tR(ti) : function(e) {
                                    return oY(e) && nQ(e) == v
                                };

                            function oV(e) {
                                if (!oY(e)) return !1;
                                var t = nQ(e);
                                return t == m || "[object DOMException]" == t || "string" == typeof e.message && "string" == typeof e.name && !oQ(e)
                            }

                            function oK(e) {
                                if (!oq(e)) return !1;
                                var t = nQ(e);
                                return t == g || t == y || "[object AsyncFunction]" == t || "[object Proxy]" == t
                            }

                            function oX(e) {
                                return "number" == typeof e && e == o9(e)
                            }

                            function oZ(e) {
                                return "number" == typeof e && e > -1 && e % 1 == 0 && e <= 0x1fffffffffffff
                            }

                            function oq(e) {
                                var t = void 0 === e ? "undefined" : i._(e);
                                return null != e && ("object" == t || "function" == t)
                            }

                            function oY(e) {
                                return null != e && (void 0 === e ? "undefined" : i._(e)) == "object"
                            }
                            var o$ = to ? tR(to) : function(e) {
                                return oY(e) && ib(e) == b
                            };

                            function oJ(e) {
                                return "number" == typeof e || oY(e) && nQ(e) == _
                            }

                            function oQ(e) {
                                if (!oY(e) || nQ(e) != w) return !1;
                                var t = eV(e);
                                if (null === t) return !0;
                                var n = eR.call(t, "constructor") && t.constructor;
                                return "function" == typeof n && r._(n, n) && eL.call(n) == eH
                            }
                            var o0 = ta ? tR(ta) : function(e) {
                                    return oY(e) && nQ(e) == x
                                },
                                o1 = tu ? tR(tu) : function(e) {
                                    return oY(e) && ib(e) == A
                                };

                            function o2(e) {
                                return "string" == typeof e || !oD(e) && oY(e) && nQ(e) == S
                            }

                            function o3(e) {
                                return (void 0 === e ? "undefined" : i._(e)) == "symbol" || oY(e) && nQ(e) == B
                            }
                            var o5 = ts ? tR(ts) : function(e) {
                                    return oY(e) && oZ(e.length) && !!e0[nQ(e)]
                                },
                                o8 = r8(rt),
                                o6 = r8(function(e, t) {
                                    return e <= t
                                });

                            function o4(e) {
                                if (!e) return [];
                                if (oF(e)) return o2(e) ? tZ(e) : rz(e);
                                if (e6 && e[e6]) {
                                    for (var t, n = e[e6](), r = []; !(t = n.next()).done;) r.push(t.value);
                                    return r
                                }
                                var i = ib(e);
                                return (i == b ? tG : i == A ? tK : aS)(e)
                            }

                            function o7(e) {
                                return e ? (e = at(e)) === c || e === -c ? (e < 0 ? -1 : 1) * 17976931348623157e292 : e == e ? e : 0 : 0 === e ? e : 0
                            }

                            function o9(e) {
                                var t = o7(e),
                                    n = t % 1;
                                return t == t ? n ? t - n : t : 0
                            }

                            function ae(e) {
                                return e ? nM(o9(e), 0, 0xffffffff) : 0
                            }

                            function at(e) {
                                if ("number" == typeof e) return e;
                                if (o3(e)) return l;
                                if (oq(e)) {
                                    var t = "function" == typeof e.valueOf ? e.valueOf() : e;
                                    e = oq(t) ? t + "" : t
                                }
                                if ("string" != typeof e) return 0 === e ? e : +e;
                                e = tL(e);
                                var n = ef.test(e);
                                return n || ed.test(e) ? e5(e.slice(2), n ? 2 : 8) : el.test(e) ? l : +e
                            }

                            function an(e) {
                                return rG(e, ag(e))
                            }

                            function ar(e) {
                                return null == e ? "" : rx(e)
                            }
                            var ai = rV(function(e, t) {
                                    if (iN(t) || oF(t)) return void rG(t, am(t), e);
                                    for (var n in t) eR.call(t, n) && nO(e, n, t[n])
                                }),
                                ao = rV(function(e, t) {
                                    rG(t, ag(t), e)
                                }),
                                aa = rV(function(e, t, n, r) {
                                    rG(t, ag(t), e, r)
                                }),
                                au = rV(function(e, t, n, r) {
                                    rG(t, am(t), e, r)
                                }),
                                as = ia(nR),
                                ac = rd(function(e, t) {
                                    e = eS(e);
                                    var n = -1,
                                        r = t.length,
                                        i = r > 2 ? t[2] : o;
                                    for (i && iA(t[0], t[1], i) && (r = 1); ++n < r;)
                                        for (var a = t[n], u = ag(a), s = -1, c = u.length; ++s < c;) {
                                            var l = u[s],
                                                f = e[l];
                                            (o === f || oM(f, eC[l]) && !eR.call(e, l)) && (e[l] = a[l])
                                        }
                                    return e
                                }),
                                al = rd(function(e) {
                                    return e.push(o, ir), tc(ab, o, e)
                                });

                            function af(e, t, n) {
                                var r = null == e ? o : n$(e, t);
                                return o === r ? n : r
                            }

                            function ah(e, t) {
                                return null != e && i_(e, t, n2)
                            }
                            var ad = r0(function(e, t, n) {
                                    null != t && "function" != typeof t.toString && (t = ej.call(t)), e[t] = n
                                }, aD(az)),
                                ap = r0(function(e, t, n) {
                                    null != t && "function" != typeof t.toString && (t = ej.call(t)), eR.call(e, t) ? e[t].push(n) : e[t] = [n]
                                }, id),
                                av = rd(n5);

                            function am(e) {
                                return oF(e) ? nB(e) : re(e)
                            }

                            function ag(e) {
                                return oF(e) ? nB(e, !0) : function(e) {
                                    if (!oq(e)) {
                                        var t = e,
                                            n = [];
                                        if (null != t)
                                            for (var r in eS(t)) n.push(r);
                                        return n
                                    }
                                    var i = iN(e),
                                        o = [];
                                    for (var a in e) "constructor" == a && (i || !eR.call(e, a)) || o.push(a);
                                    return o
                                }(e)
                            }
                            var ay = rV(function(e, t, n) {
                                    ro(e, t, n)
                                }),
                                ab = rV(function(e, t, n, r) {
                                    ro(e, t, n, r)
                                }),
                                a_ = ia(function(e, t) {
                                    var n = {};
                                    if (null == e) return n;
                                    var r = !1;
                                    t = tm(t, function(t) {
                                        return t = rL(t, e), r || (r = t.length > 1), t
                                    }), rG(e, is(e), n), r && (n = nP(n, 7, ii));
                                    for (var i = t.length; i--;) rS(n, t[i]);
                                    return n
                                }),
                                aw = ia(function(e, t) {
                                    return null == e ? {} : rs(e, t, function(t, n) {
                                        return ah(e, n)
                                    })
                                });

                            function aE(e, t) {
                                if (null == e) return {};
                                var n = tm(is(e), function(e) {
                                    return [e]
                                });
                                return t = id(t), rs(e, n, function(e, n) {
                                    return t(e, n[0])
                                })
                            }
                            var ax = r9(am),
                                aA = r9(ag);

                            function aS(e) {
                                return null == e ? [] : tM(e, am(e))
                            }
                            var aB = rq(function(e, t, n) {
                                return t = t.toLowerCase(), e + (n ? aT(t) : t)
                            });

                            function aT(e) {
                                return aM(ar(e).toLowerCase())
                            }

                            function aN(e) {
                                return (e = ar(e)) && e.replace(ev, tD).replace(eX, "")
                            }
                            var aO = rq(function(e, t, n) {
                                    return e + (n ? "-" : "") + t.toLowerCase()
                                }),
                                ak = rq(function(e, t, n) {
                                    return e + (n ? " " : "") + t.toLowerCase()
                                }),
                                aC = rZ("toLowerCase"),
                                aI = rq(function(e, t, n) {
                                    return e + (n ? "_" : "") + t.toLowerCase()
                                }),
                                aL = rq(function(e, t, n) {
                                    return e + (n ? " " : "") + aM(t)
                                }),
                                aR = rq(function(e, t, n) {
                                    return e + (n ? " " : "") + t.toUpperCase()
                                }),
                                aM = rZ("toUpperCase");

                            function aP(e, t, n) {
                                if (e = ar(e), t = n ? o : t, o === t) {
                                    var r;
                                    return (r = e, e$.test(r)) ? e.match(eq) || [] : e.match(eo) || []
                                }
                                return e.match(t) || []
                            }
                            var aj = rd(function(e, t) {
                                    try {
                                        return tc(e, o, t)
                                    } catch (e) {
                                        return oV(e) ? e : new eE(e)
                                    }
                                }),
                                aH = ia(function(e, t) {
                                    return tf(t, function(t) {
                                        nL(e, t = iU(t), oE(e[t], e))
                                    }), e
                                });

                            function aD(e) {
                                return function() {
                                    return e
                                }
                            }
                            var aU = rJ(),
                                aF = rJ(!0);

                            function az(e) {
                                return e
                            }

                            function aG(e) {
                                return n9("function" == typeof e ? e : nP(e, 1))
                            }
                            var aW = rd(function(e, t) {
                                    return function(n) {
                                        return n5(n, e, t)
                                    }
                                }),
                                aV = rd(function(e, t) {
                                    return function(n) {
                                        return n5(e, n, t)
                                    }
                                });

                            function aK(e, t, n) {
                                var r = am(t),
                                    i = nY(t, r);
                                null != n || oq(t) && (i.length || !r.length) || (n = t, t = e, e = this, i = nY(t, am(t)));
                                var o = !(oq(n) && "chain" in n) || !!n.chain,
                                    a = oK(e);
                                return tf(i, function(n) {
                                    var r = t[n];
                                    e[n] = r, a && (e.prototype[n] = function() {
                                        var t = this.__chain__;
                                        if (o || t) {
                                            var n = e(this.__wrapped__);
                                            return (n.__actions__ = rz(this.__actions__)).push({
                                                func: r,
                                                args: arguments,
                                                thisArg: e
                                            }), n.__chain__ = t, n
                                        }
                                        return r.apply(e, tg([this.value()], arguments))
                                    })
                                }), e
                            }

                            function aX() {}
                            var aZ = r2(tm),
                                aq = r2(th),
                                aY = r2(t_);

                            function a$(e) {
                                return iS(e) ? tN(iU(e)) : function(t) {
                                    return n$(t, e)
                                }
                            }
                            var aJ = r5(),
                                aQ = r5(!0);

                            function a0() {
                                return []
                            }

                            function a1() {
                                return !1
                            }
                            var a2 = r1(function(e, t) {
                                    return e + t
                                }, 0),
                                a3 = r4("ceil"),
                                a5 = r1(function(e, t) {
                                    return e / t
                                }, 1),
                                a8 = r4("floor"),
                                a6 = r1(function(e, t) {
                                    return e * t
                                }, 1),
                                a4 = r4("round"),
                                a7 = r1(function(e, t) {
                                    return e - t
                                }, 0);
                            return nm.after = function(e, t) {
                                if ("function" != typeof t) throw new eN(a);
                                return e = o9(e),
                                    function() {
                                        if (--e < 1) return t.apply(this, arguments)
                                    }
                            }, nm.ary = o_, nm.assign = ai, nm.assignIn = ao, nm.assignInWith = aa, nm.assignWith = au, nm.at = as, nm.before = ow, nm.bind = oE, nm.bindAll = aH, nm.bindKey = ox, nm.castArray = function() {
                                if (!arguments.length) return [];
                                var e = arguments[0];
                                return oD(e) ? e : [e]
                            }, nm.chain = oo, nm.chunk = function(e, t, n) {
                                t = (n ? iA(e, t, n) : o === t) ? 1 : t5(o9(t), 0);
                                var r = null == e ? 0 : e.length;
                                if (!r || t < 1) return [];
                                for (var i = 0, a = 0, u = e_(tO(r / t)); i < r;) u[a++] = rg(e, i, i += t);
                                return u
                            }, nm.compact = function(e) {
                                for (var t = -1, n = null == e ? 0 : e.length, r = 0, i = []; ++t < n;) {
                                    var o = e[t];
                                    o && (i[r++] = o)
                                }
                                return i
                            }, nm.concat = function() {
                                var e = arguments.length;
                                if (!e) return [];
                                for (var t = e_(e - 1), n = arguments[0], r = e; r--;) t[r - 1] = arguments[r];
                                return tg(oD(n) ? rz(n) : [n], nV(t, 1))
                            }, nm.cond = function(e) {
                                var t = null == e ? 0 : e.length,
                                    n = id();
                                return e = t ? tm(e, function(e) {
                                    if ("function" != typeof e[1]) throw new eN(a);
                                    return [n(e[0]), e[1]]
                                }) : [], rd(function(n) {
                                    for (var r = -1; ++r < t;) {
                                        var i = e[r];
                                        if (tc(i[0], this, n)) return tc(i[1], this, n)
                                    }
                                })
                            }, nm.conforms = function(e) {
                                var t, n;
                                return n = am(t = nP(e, 1)),
                                    function(e) {
                                        return nj(e, t, n)
                                    }
                            }, nm.constant = aD, nm.countBy = os, nm.create = function(e, t) {
                                var n = ng(e);
                                return null == t ? n : nI(n, t)
                            }, nm.curry = oA, nm.curryRight = oS, nm.debounce = oB, nm.defaults = ac, nm.defaultsDeep = al, nm.defer = oT, nm.delay = oN, nm.difference = iG, nm.differenceBy = iW, nm.differenceWith = iV, nm.drop = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                return r ? rg(e, (t = n || o === t ? 1 : o9(t)) < 0 ? 0 : t, r) : []
                            }, nm.dropRight = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                return r ? rg(e, 0, (t = r - (t = n || o === t ? 1 : o9(t))) < 0 ? 0 : t) : []
                            }, nm.dropRightWhile = function(e, t) {
                                return e && e.length ? rT(e, id(t, 3), !0, !0) : []
                            }, nm.dropWhile = function(e, t) {
                                return e && e.length ? rT(e, id(t, 3), !0) : []
                            }, nm.fill = function(e, t, n, r) {
                                var i = null == e ? 0 : e.length;
                                if (!i) return [];
                                n && "number" != typeof n && iA(e, t, n) && (n = 0, r = i);
                                var a = n,
                                    u = r,
                                    s = e.length;
                                for ((a = o9(a)) < 0 && (a = -a > s ? 0 : s + a), (u = o === u || u > s ? s : o9(u)) < 0 && (u += s), u = a > u ? 0 : ae(u); a < u;) e[a++] = t;
                                return e
                            }, nm.filter = function(e, t) {
                                return (oD(e) ? td : nW)(e, id(t, 3))
                            }, nm.flatMap = function(e, t) {
                                return nV(om(e, t), 1)
                            }, nm.flatMapDeep = function(e, t) {
                                return nV(om(e, t), c)
                            }, nm.flatMapDepth = function(e, t, n) {
                                return n = o === n ? 1 : o9(n), nV(om(e, t), n)
                            }, nm.flatten = iZ, nm.flattenDeep = function(e) {
                                return (null == e ? 0 : e.length) ? nV(e, c) : []
                            }, nm.flattenDepth = function(e, t) {
                                return (null == e ? 0 : e.length) ? nV(e, t = o === t ? 1 : o9(t)) : []
                            }, nm.flip = function(e) {
                                return ie(e, 512)
                            }, nm.flow = aU, nm.flowRight = aF, nm.fromPairs = function(e) {
                                for (var t = -1, n = null == e ? 0 : e.length, r = {}; ++t < n;) {
                                    var i = e[t];
                                    r[i[0]] = i[1]
                                }
                                return r
                            }, nm.functions = function(e) {
                                return null == e ? [] : nY(e, am(e))
                            }, nm.functionsIn = function(e) {
                                return null == e ? [] : nY(e, ag(e))
                            }, nm.groupBy = od, nm.initial = function(e) {
                                return (null == e ? 0 : e.length) ? rg(e, 0, -1) : []
                            }, nm.intersection = iY, nm.intersectionBy = i$, nm.intersectionWith = iJ, nm.invert = ad, nm.invertBy = ap, nm.invokeMap = op, nm.iteratee = aG, nm.keyBy = ov, nm.keys = am, nm.keysIn = ag, nm.map = om, nm.mapKeys = function(e, t) {
                                var n = {};
                                return t = id(t, 3), nZ(e, function(e, r, i) {
                                    nL(n, t(e, r, i), e)
                                }), n
                            }, nm.mapValues = function(e, t) {
                                var n = {};
                                return t = id(t, 3), nZ(e, function(e, r, i) {
                                    nL(n, r, t(e, r, i))
                                }), n
                            }, nm.matches = function(e) {
                                return rr(nP(e, 1))
                            }, nm.matchesProperty = function(e, t) {
                                return ri(e, nP(t, 1))
                            }, nm.memoize = oO, nm.merge = ay, nm.mergeWith = ab, nm.method = aW, nm.methodOf = aV, nm.mixin = aK, nm.negate = ok, nm.nthArg = function(e) {
                                return e = o9(e), rd(function(t) {
                                    return ra(t, e)
                                })
                            }, nm.omit = a_, nm.omitBy = function(e, t) {
                                return aE(e, ok(id(t)))
                            }, nm.once = function(e) {
                                return ow(2, e)
                            }, nm.orderBy = function(e, t, n, r) {
                                return null == e ? [] : (oD(t) || (t = null == t ? [] : [t]), oD(n = r ? o : n) || (n = null == n ? [] : [n]), ru(e, t, n))
                            }, nm.over = aZ, nm.overArgs = oC, nm.overEvery = aq, nm.overSome = aY, nm.partial = oI, nm.partialRight = oL, nm.partition = og, nm.pick = aw, nm.pickBy = aE, nm.property = a$, nm.propertyOf = function(e) {
                                return function(t) {
                                    return null == e ? o : n$(e, t)
                                }
                            }, nm.pull = i0, nm.pullAll = i1, nm.pullAllBy = function(e, t, n) {
                                return e && e.length && t && t.length ? rc(e, t, id(n, 2)) : e
                            }, nm.pullAllWith = function(e, t, n) {
                                return e && e.length && t && t.length ? rc(e, t, o, n) : e
                            }, nm.pullAt = i2, nm.range = aJ, nm.rangeRight = aQ, nm.rearg = oR, nm.reject = function(e, t) {
                                return (oD(e) ? td : nW)(e, ok(id(t, 3)))
                            }, nm.remove = function(e, t) {
                                var n = [];
                                if (!(e && e.length)) return n;
                                var r = -1,
                                    i = [],
                                    o = e.length;
                                for (t = id(t, 3); ++r < o;) {
                                    var a = e[r];
                                    t(a, r, e) && (n.push(a), i.push(r))
                                }
                                return rl(e, i), n
                            }, nm.rest = function(e, t) {
                                if ("function" != typeof e) throw new eN(a);
                                return rd(e, t = o === t ? t : o9(t))
                            }, nm.reverse = i3, nm.sampleSize = function(e, t, n) {
                                return t = (n ? iA(e, t, n) : o === t) ? 1 : o9(t), (oD(e) ? function(e, t) {
                                    return iH(rz(e), nM(t, 0, e.length))
                                } : function(e, t) {
                                    var n = aS(e);
                                    return iH(n, nM(t, 0, n.length))
                                })(e, t)
                            }, nm.set = function(e, t, n) {
                                return null == e ? e : rp(e, t, n)
                            }, nm.setWith = function(e, t, n, r) {
                                return r = "function" == typeof r ? r : o, null == e ? e : rp(e, t, n, r)
                            }, nm.shuffle = function(e) {
                                return (oD(e) ? function(e) {
                                    return iH(rz(e))
                                } : function(e) {
                                    return iH(aS(e))
                                })(e)
                            }, nm.slice = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                return r ? (n && "number" != typeof n && iA(e, t, n) ? (t = 0, n = r) : (t = null == t ? 0 : o9(t), n = o === n ? r : o9(n)), rg(e, t, n)) : []
                            }, nm.sortBy = oy, nm.sortedUniq = function(e) {
                                return e && e.length ? rw(e) : []
                            }, nm.sortedUniqBy = function(e, t) {
                                return e && e.length ? rw(e, id(t, 2)) : []
                            }, nm.split = function(e, t, n) {
                                return (n && "number" != typeof n && iA(e, t, n) && (t = n = o), n = o === n ? 0xffffffff : n >>> 0) ? (e = ar(e)) && ("string" == typeof t || null != t && !o0(t)) && !(t = rx(t)) && tz(e) ? rR(tZ(e), 0, n) : e.split(t, n) : []
                            }, nm.spread = function(e, t) {
                                if ("function" != typeof e) throw new eN(a);
                                return t = null == t ? 0 : t5(o9(t), 0), rd(function(n) {
                                    var r = n[t],
                                        i = rR(n, 0, t);
                                    return r && tg(i, r), tc(e, this, i)
                                })
                            }, nm.tail = function(e) {
                                var t = null == e ? 0 : e.length;
                                return t ? rg(e, 1, t) : []
                            }, nm.take = function(e, t, n) {
                                return e && e.length ? rg(e, 0, (t = n || o === t ? 1 : o9(t)) < 0 ? 0 : t) : []
                            }, nm.takeRight = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                return r ? rg(e, (t = r - (t = n || o === t ? 1 : o9(t))) < 0 ? 0 : t, r) : []
                            }, nm.takeRightWhile = function(e, t) {
                                return e && e.length ? rT(e, id(t, 3), !1, !0) : []
                            }, nm.takeWhile = function(e, t) {
                                return e && e.length ? rT(e, id(t, 3)) : []
                            }, nm.tap = function(e, t) {
                                return t(e), e
                            }, nm.throttle = function(e, t, n) {
                                var r = !0,
                                    i = !0;
                                if ("function" != typeof e) throw new eN(a);
                                return oq(n) && (r = "leading" in n ? !!n.leading : r, i = "trailing" in n ? !!n.trailing : i), oB(e, t, {
                                    leading: r,
                                    maxWait: t,
                                    trailing: i
                                })
                            }, nm.thru = oa, nm.toArray = o4, nm.toPairs = ax, nm.toPairsIn = aA, nm.toPath = function(e) {
                                return oD(e) ? tm(e, iU) : o3(e) ? [e] : rz(iD(ar(e)))
                            }, nm.toPlainObject = an, nm.transform = function(e, t, n) {
                                var r = oD(e),
                                    i = r || oG(e) || o5(e);
                                if (t = id(t, 4), null == n) {
                                    var o = e && e.constructor;
                                    n = i ? r ? new o : [] : oq(e) && oK(o) ? ng(eV(e)) : {}
                                }
                                return (i ? tf : nZ)(e, function(e, r, i) {
                                    return t(n, e, r, i)
                                }), n
                            }, nm.unary = function(e) {
                                return o_(e, 1)
                            }, nm.union = i5, nm.unionBy = i8, nm.unionWith = i6, nm.uniq = function(e) {
                                return e && e.length ? rA(e) : []
                            }, nm.uniqBy = function(e, t) {
                                return e && e.length ? rA(e, id(t, 2)) : []
                            }, nm.uniqWith = function(e, t) {
                                return t = "function" == typeof t ? t : o, e && e.length ? rA(e, o, t) : []
                            }, nm.unset = function(e, t) {
                                return null == e || rS(e, t)
                            }, nm.unzip = i4, nm.unzipWith = i7, nm.update = function(e, t, n) {
                                return null == e ? e : rB(e, t, rI(n))
                            }, nm.updateWith = function(e, t, n, r) {
                                return r = "function" == typeof r ? r : o, null == e ? e : rB(e, t, rI(n), r)
                            }, nm.values = aS, nm.valuesIn = function(e) {
                                return null == e ? [] : tM(e, ag(e))
                            }, nm.without = i9, nm.words = aP, nm.wrap = function(e, t) {
                                return oI(rI(t), e)
                            }, nm.xor = oe, nm.xorBy = ot, nm.xorWith = on, nm.zip = or, nm.zipObject = function(e, t) {
                                return rk(e || [], t || [], nO)
                            }, nm.zipObjectDeep = function(e, t) {
                                return rk(e || [], t || [], rp)
                            }, nm.zipWith = oi, nm.entries = ax, nm.entriesIn = aA, nm.extend = ao, nm.extendWith = aa, aK(nm, nm), nm.add = a2, nm.attempt = aj, nm.camelCase = aB, nm.capitalize = aT, nm.ceil = a3, nm.clamp = function(e, t, n) {
                                return o === n && (n = t, t = o), o !== n && (n = (n = at(n)) == n ? n : 0), o !== t && (t = (t = at(t)) == t ? t : 0), nM(at(e), t, n)
                            }, nm.clone = function(e) {
                                return nP(e, 4)
                            }, nm.cloneDeep = function(e) {
                                return nP(e, 5)
                            }, nm.cloneDeepWith = function(e, t) {
                                return nP(e, 5, t = "function" == typeof t ? t : o)
                            }, nm.cloneWith = function(e, t) {
                                return nP(e, 4, t = "function" == typeof t ? t : o)
                            }, nm.conformsTo = function(e, t) {
                                return null == t || nj(e, t, am(t))
                            }, nm.deburr = aN, nm.defaultTo = function(e, t) {
                                return null == e || e != e ? t : e
                            }, nm.divide = a5, nm.endsWith = function(e, t, n) {
                                e = ar(e), t = rx(t);
                                var r = e.length,
                                    i = n = o === n ? r : nM(o9(n), 0, r);
                                return (n -= t.length) >= 0 && e.slice(n, i) == t
                            }, nm.eq = oM, nm.escape = function(e) {
                                return (e = ar(e)) && V.test(e) ? e.replace(G, tU) : e
                            }, nm.escapeRegExp = function(e) {
                                return (e = ar(e)) && Q.test(e) ? e.replace(J, "\\$&") : e
                            }, nm.every = function(e, t, n) {
                                var r = oD(e) ? th : nz;
                                return n && iA(e, t, n) && (t = o), r(e, id(t, 3))
                            }, nm.find = oc, nm.findIndex = iK, nm.findKey = function(e, t) {
                                return tE(e, id(t, 3), nZ)
                            }, nm.findLast = ol, nm.findLastIndex = iX, nm.findLastKey = function(e, t) {
                                return tE(e, id(t, 3), nq)
                            }, nm.floor = a8, nm.forEach = of, nm.forEachRight = oh, nm.forIn = function(e, t) {
                                return null == e ? e : nK(e, id(t, 3), ag)
                            }, nm.forInRight = function(e, t) {
                                return null == e ? e : nX(e, id(t, 3), ag)
                            }, nm.forOwn = function(e, t) {
                                return e && nZ(e, id(t, 3))
                            }, nm.forOwnRight = function(e, t) {
                                return e && nq(e, id(t, 3))
                            }, nm.get = af, nm.gt = oP, nm.gte = oj, nm.has = function(e, t) {
                                return null != e && i_(e, t, n1)
                            }, nm.hasIn = ah, nm.head = iq, nm.identity = az, nm.includes = function(e, t, n, r) {
                                e = oF(e) ? e : aS(e), n = n && !r ? o9(n) : 0;
                                var i = e.length;
                                return n < 0 && (n = t5(i + n, 0)), o2(e) ? n <= i && e.indexOf(t, n) > -1 : !!i && tA(e, t, n) > -1
                            }, nm.indexOf = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                if (!r) return -1;
                                var i = null == n ? 0 : o9(n);
                                return i < 0 && (i = t5(r + i, 0)), tA(e, t, i)
                            }, nm.inRange = function(e, t, n) {
                                var r, i, a;
                                return t = o7(t), o === n ? (n = t, t = 0) : n = o7(n), (r = e = at(e)) >= t8(i = t, a = n) && r < t5(i, a)
                            }, nm.invoke = av, nm.isArguments = oH, nm.isArray = oD, nm.isArrayBuffer = oU, nm.isArrayLike = oF, nm.isArrayLikeObject = oz, nm.isBoolean = function(e) {
                                return !0 === e || !1 === e || oY(e) && nQ(e) == p
                            }, nm.isBuffer = oG, nm.isDate = oW, nm.isElement = function(e) {
                                return oY(e) && 1 === e.nodeType && !oQ(e)
                            }, nm.isEmpty = function(e) {
                                if (null == e) return !0;
                                if (oF(e) && (oD(e) || "string" == typeof e || "function" == typeof e.splice || oG(e) || o5(e) || oH(e))) return !e.length;
                                var t = ib(e);
                                if (t == b || t == A) return !e.size;
                                if (iN(e)) return !re(e).length;
                                for (var n in e)
                                    if (eR.call(e, n)) return !1;
                                return !0
                            }, nm.isEqual = function(e, t) {
                                return n6(e, t)
                            }, nm.isEqualWith = function(e, t, n) {
                                var r = (n = "function" == typeof n ? n : o) ? n(e, t) : o;
                                return o === r ? n6(e, t, o, n) : !!r
                            }, nm.isError = oV, nm.isFinite = function(e) {
                                return "number" == typeof e && t1(e)
                            }, nm.isFunction = oK, nm.isInteger = oX, nm.isLength = oZ, nm.isMap = o$, nm.isMatch = function(e, t) {
                                return e === t || n4(e, t, iv(t))
                            }, nm.isMatchWith = function(e, t, n) {
                                return n = "function" == typeof n ? n : o, n4(e, t, iv(t), n)
                            }, nm.isNaN = function(e) {
                                return oJ(e) && e != +e
                            }, nm.isNative = function(e) {
                                if (iT(e)) throw new eE("Unsupported core-js use. Try https://npms.io/search?q=ponyfill.");
                                return n7(e)
                            }, nm.isNil = function(e) {
                                return null == e
                            }, nm.isNull = function(e) {
                                return null === e
                            }, nm.isNumber = oJ, nm.isObject = oq, nm.isObjectLike = oY, nm.isPlainObject = oQ, nm.isRegExp = o0, nm.isSafeInteger = function(e) {
                                return oX(e) && e >= -0x1fffffffffffff && e <= 0x1fffffffffffff
                            }, nm.isSet = o1, nm.isString = o2, nm.isSymbol = o3, nm.isTypedArray = o5, nm.isUndefined = function(e) {
                                return o === e
                            }, nm.isWeakMap = function(e) {
                                return oY(e) && ib(e) == T
                            }, nm.isWeakSet = function(e) {
                                return oY(e) && "[object WeakSet]" == nQ(e)
                            }, nm.join = function(e, t) {
                                return null == e ? "" : t2.call(e, t)
                            }, nm.kebabCase = aO, nm.last = iQ, nm.lastIndexOf = function(e, t, n) {
                                var r = null == e ? 0 : e.length;
                                if (!r) return -1;
                                var i = r;
                                return o !== n && (i = (i = o9(n)) < 0 ? t5(r + i, 0) : t8(i, r - 1)), t == t ? function(e, t, n) {
                                    for (var r = n + 1; r-- && e[r] !== t;);
                                    return r
                                }(e, t, i) : tx(e, tB, i, !0)
                            }, nm.lowerCase = ak, nm.lowerFirst = aC, nm.lt = o8, nm.lte = o6, nm.max = function(e) {
                                return e && e.length ? nG(e, az, n0) : o
                            }, nm.maxBy = function(e, t) {
                                return e && e.length ? nG(e, id(t, 2), n0) : o
                            }, nm.mean = function(e) {
                                return tT(e, az)
                            }, nm.meanBy = function(e, t) {
                                return tT(e, id(t, 2))
                            }, nm.min = function(e) {
                                return e && e.length ? nG(e, az, rt) : o
                            }, nm.minBy = function(e, t) {
                                return e && e.length ? nG(e, id(t, 2), rt) : o
                            }, nm.stubArray = a0, nm.stubFalse = a1, nm.stubObject = function() {
                                return {}
                            }, nm.stubString = function() {
                                return ""
                            }, nm.stubTrue = function() {
                                return !0
                            }, nm.multiply = a6, nm.nth = function(e, t) {
                                return e && e.length ? ra(e, o9(t)) : o
                            }, nm.noConflict = function() {
                                return e4._ === this && (e4._ = eD), this
                            }, nm.noop = aX, nm.now = ob, nm.pad = function(e, t, n) {
                                e = ar(e);
                                var r = (t = o9(t)) ? tX(e) : 0;
                                if (!t || r >= t) return e;
                                var i = (t - r) / 2;
                                return r3(tJ(i), n) + e + r3(tO(i), n)
                            }, nm.padEnd = function(e, t, n) {
                                e = ar(e);
                                var r = (t = o9(t)) ? tX(e) : 0;
                                return t && r < t ? e + r3(t - r, n) : e
                            }, nm.padStart = function(e, t, n) {
                                e = ar(e);
                                var r = (t = o9(t)) ? tX(e) : 0;
                                return t && r < t ? r3(t - r, n) + e : e
                            }, nm.parseInt = function(e, t, n) {
                                return n || null == t ? t = 0 : t && (t *= 1), t4(ar(e).replace(ee, ""), t || 0)
                            }, nm.random = function(e, t, n) {
                                if (n && "boolean" != typeof n && iA(e, t, n) && (t = n = o), o === n && ("boolean" == typeof t ? (n = t, t = o) : "boolean" == typeof e && (n = e, e = o)), o === e && o === t ? (e = 0, t = 1) : (e = o7(e), o === t ? (t = e, e = 0) : t = o7(t)), e > t) {
                                    var r = e;
                                    e = t, t = r
                                }
                                if (n || e % 1 || t % 1) {
                                    var i = t7();
                                    return t8(e + i * (t - e + e3("1e-" + ((i + "").length - 1))), t)
                                }
                                return rf(e, t)
                            }, nm.reduce = function(e, t, n) {
                                var r = oD(e) ? ty : tk,
                                    i = arguments.length < 3;
                                return r(e, id(t, 4), n, i, nU)
                            }, nm.reduceRight = function(e, t, n) {
                                var r = oD(e) ? tb : tk,
                                    i = arguments.length < 3;
                                return r(e, id(t, 4), n, i, nF)
                            }, nm.repeat = function(e, t, n) {
                                return t = (n ? iA(e, t, n) : o === t) ? 1 : o9(t), rh(ar(e), t)
                            }, nm.replace = function() {
                                var e = arguments,
                                    t = ar(e[0]);
                                return e.length < 3 ? t : t.replace(e[1], e[2])
                            }, nm.result = function(e, t, n) {
                                t = rL(t, e);
                                var r = -1,
                                    i = t.length;
                                for (i || (i = 1, e = o); ++r < i;) {
                                    var a = null == e ? o : e[iU(t[r])];
                                    o === a && (r = i, a = n), e = oK(a) ? a.call(e) : a
                                }
                                return e
                            }, nm.round = a4, nm.runInContext = e, nm.sample = function(e) {
                                return (oD(e) ? nT : function(e) {
                                    return nT(aS(e))
                                })(e)
                            }, nm.size = function(e) {
                                if (null == e) return 0;
                                if (oF(e)) return o2(e) ? tX(e) : e.length;
                                var t = ib(e);
                                return t == b || t == A ? e.size : re(e).length
                            }, nm.snakeCase = aI, nm.some = function(e, t, n) {
                                var r = oD(e) ? t_ : ry;
                                return n && iA(e, t, n) && (t = o), r(e, id(t, 3))
                            }, nm.sortedIndex = function(e, t) {
                                return rb(e, t)
                            }, nm.sortedIndexBy = function(e, t, n) {
                                return r_(e, t, id(n, 2))
                            }, nm.sortedIndexOf = function(e, t) {
                                var n = null == e ? 0 : e.length;
                                if (n) {
                                    var r = rb(e, t);
                                    if (r < n && oM(e[r], t)) return r
                                }
                                return -1
                            }, nm.sortedLastIndex = function(e, t) {
                                return rb(e, t, !0)
                            }, nm.sortedLastIndexBy = function(e, t, n) {
                                return r_(e, t, id(n, 2), !0)
                            }, nm.sortedLastIndexOf = function(e, t) {
                                if (null == e ? 0 : e.length) {
                                    var n = rb(e, t, !0) - 1;
                                    if (oM(e[n], t)) return n
                                }
                                return -1
                            }, nm.startCase = aL, nm.startsWith = function(e, t, n) {
                                return e = ar(e), n = null == n ? 0 : nM(o9(n), 0, e.length), t = rx(t), e.slice(n, n + t.length) == t
                            }, nm.subtract = a7, nm.sum = function(e) {
                                return e && e.length ? tC(e, az) : 0
                            }, nm.sumBy = function(e, t) {
                                return e && e.length ? tC(e, id(t, 2)) : 0
                            }, nm.template = function(e, t, n) {
                                var r = nm.templateSettings;
                                n && iA(e, t, n) && (t = o), e = ar(e), t = aa({}, t, r, it);
                                var i, a, u = aa({}, t.imports, r.imports, it),
                                    s = am(u),
                                    c = tM(u, s),
                                    l = 0,
                                    f = t.interpolate || em,
                                    h = "__p += '",
                                    d = eB((t.escape || em).source + "|" + f.source + "|" + (f === Z ? es : em).source + "|" + (t.evaluate || em).source + "|$", "g"),
                                    p = "//# sourceURL=" + (eR.call(t, "sourceURL") ? (t.sourceURL + "").replace(/\s/g, " ") : "lodash.templateSources[" + ++eQ + "]") + "\n";
                                e.replace(d, function(t, n, r, o, u, s) {
                                    return r || (r = o), h += e.slice(l, s).replace(eg, tF), n && (i = !0, h += "' +\n__e(" + n + ") +\n'"), u && (a = !0, h += "';\n" + u + ";\n__p += '"), r && (h += "' +\n((__t = (" + r + ")) == null ? '' : __t) +\n'"), l = s + t.length, t
                                }), h += "';\n";
                                var v = eR.call(t, "variable") && t.variable;
                                if (v) {
                                    if (ea.test(v)) throw new eE("Invalid `variable` option passed into `_.template`")
                                } else h = "with (obj) {\n" + h + "\n}\n";
                                h = (a ? h.replace(D, "") : h).replace(U, "$1").replace(F, "$1;"), h = "function(" + (v || "obj") + ") {\n" + (v ? "" : "obj || (obj = {});\n") + "var __t, __p = ''" + (i ? ", __e = _.escape" : "") + (a ? ", __j = Array.prototype.join;\nfunction print() { __p += __j.call(arguments, '') }\n" : ";\n") + h + "return __p\n}";
                                var m = aj(function() {
                                    return ex(s, p + "return " + h).apply(o, c)
                                });
                                if (m.source = h, oV(m)) throw m;
                                return m
                            }, nm.times = function(e, t) {
                                if ((e = o9(e)) < 1 || e > 0x1fffffffffffff) return [];
                                var n = 0xffffffff,
                                    r = t8(e, 0xffffffff);
                                t = id(t), e -= 0xffffffff;
                                for (var i = tI(r, t); ++n < e;) t(n);
                                return i
                            }, nm.toFinite = o7, nm.toInteger = o9, nm.toLength = ae, nm.toLower = function(e) {
                                return ar(e).toLowerCase()
                            }, nm.toNumber = at, nm.toSafeInteger = function(e) {
                                return e ? nM(o9(e), -0x1fffffffffffff, 0x1fffffffffffff) : 0 === e ? e : 0
                            }, nm.toString = ar, nm.toUpper = function(e) {
                                return ar(e).toUpperCase()
                            }, nm.trim = function(e, t, n) {
                                if ((e = ar(e)) && (n || o === t)) return tL(e);
                                if (!e || !(t = rx(t))) return e;
                                var r = tZ(e),
                                    i = tZ(t),
                                    a = tj(r, i),
                                    u = tH(r, i) + 1;
                                return rR(r, a, u).join("")
                            }, nm.trimEnd = function(e, t, n) {
                                if ((e = ar(e)) && (n || o === t)) return e.slice(0, tq(e) + 1);
                                if (!e || !(t = rx(t))) return e;
                                var r = tZ(e),
                                    i = tH(r, tZ(t)) + 1;
                                return rR(r, 0, i).join("")
                            }, nm.trimStart = function(e, t, n) {
                                if ((e = ar(e)) && (n || o === t)) return e.replace(ee, "");
                                if (!e || !(t = rx(t))) return e;
                                var r = tZ(e),
                                    i = tj(r, tZ(t));
                                return rR(r, i).join("")
                            }, nm.truncate = function(e, t) {
                                var n = 30,
                                    r = "...";
                                if (oq(t)) {
                                    var i = "separator" in t ? t.separator : i;
                                    n = "length" in t ? o9(t.length) : n, r = "omission" in t ? rx(t.omission) : r
                                }
                                var a = (e = ar(e)).length;
                                if (tz(e)) {
                                    var u = tZ(e);
                                    a = u.length
                                }
                                if (n >= a) return e;
                                var s = n - tX(r);
                                if (s < 1) return r;
                                var c = u ? rR(u, 0, s).join("") : e.slice(0, s);
                                if (o === i) return c + r;
                                if (u && (s += c.length - s), o0(i)) {
                                    if (e.slice(s).search(i)) {
                                        var l, f = c;
                                        for (i.global || (i = eB(i.source, ar(ec.exec(i)) + "g")), i.lastIndex = 0; l = i.exec(f);) var h = l.index;
                                        c = c.slice(0, o === h ? s : h)
                                    }
                                } else if (e.indexOf(rx(i), s) != s) {
                                    var d = c.lastIndexOf(i);
                                    d > -1 && (c = c.slice(0, d))
                                }
                                return c + r
                            }, nm.unescape = function(e) {
                                return (e = ar(e)) && W.test(e) ? e.replace(z, tY) : e
                            }, nm.uniqueId = function(e) {
                                var t = ++eM;
                                return ar(e) + t
                            }, nm.upperCase = aR, nm.upperFirst = aM, nm.each = of, nm.eachRight = oh, nm.first = iq, aK(nm, (eb = {}, nZ(nm, function(e, t) {
                                eR.call(nm.prototype, t) || (eb[t] = e)
                            }), eb), {
                                chain: !1
                            }), nm.VERSION = "4.17.23", tf(["bind", "bindKey", "curry", "curryRight", "partial", "partialRight"], function(e) {
                                nm[e].placeholder = nm
                            }), tf(["drop", "take"], function(e, t) {
                                n_.prototype[e] = function(n) {
                                    n = o === n ? 1 : t5(o9(n), 0);
                                    var r = this.__filtered__ && !t ? new n_(this) : this.clone();
                                    return r.__filtered__ ? r.__takeCount__ = t8(n, r.__takeCount__) : r.__views__.push({
                                        size: t8(n, 0xffffffff),
                                        type: e + (r.__dir__ < 0 ? "Right" : "")
                                    }), r
                                }, n_.prototype[e + "Right"] = function(t) {
                                    return this.reverse()[e](t).reverse()
                                }
                            }), tf(["filter", "map", "takeWhile"], function(e, t) {
                                var n = t + 1,
                                    r = 1 == n || 3 == n;
                                n_.prototype[e] = function(e) {
                                    var t = this.clone();
                                    return t.__iteratees__.push({
                                        iteratee: id(e, 3),
                                        type: n
                                    }), t.__filtered__ = t.__filtered__ || r, t
                                }
                            }), tf(["head", "last"], function(e, t) {
                                var n = "take" + (t ? "Right" : "");
                                n_.prototype[e] = function() {
                                    return this[n](1).value()[0]
                                }
                            }), tf(["initial", "tail"], function(e, t) {
                                var n = "drop" + (t ? "" : "Right");
                                n_.prototype[e] = function() {
                                    return this.__filtered__ ? new n_(this) : this[n](1)
                                }
                            }), n_.prototype.compact = function() {
                                return this.filter(az)
                            }, n_.prototype.find = function(e) {
                                return this.filter(e).head()
                            }, n_.prototype.findLast = function(e) {
                                return this.reverse().find(e)
                            }, n_.prototype.invokeMap = rd(function(e, t) {
                                return "function" == typeof e ? new n_(this) : this.map(function(n) {
                                    return n5(n, e, t)
                                })
                            }), n_.prototype.reject = function(e) {
                                return this.filter(ok(id(e)))
                            }, n_.prototype.slice = function(e, t) {
                                e = o9(e);
                                var n = this;
                                return n.__filtered__ && (e > 0 || t < 0) ? new n_(n) : (e < 0 ? n = n.takeRight(-e) : e && (n = n.drop(e)), o !== t && (n = (t = o9(t)) < 0 ? n.dropRight(-t) : n.take(t - e)), n)
                            }, n_.prototype.takeRightWhile = function(e) {
                                return this.reverse().takeWhile(e).reverse()
                            }, n_.prototype.toArray = function() {
                                return this.take(0xffffffff)
                            }, nZ(n_.prototype, function(e, t) {
                                var n = /^(?:filter|find|map|reject)|While$/.test(t),
                                    i = /^(?:head|last)$/.test(t),
                                    a = nm[i ? "take" + ("last" == t ? "Right" : "") : t],
                                    u = i || /^find/.test(t);
                                a && (nm.prototype[t] = function() {
                                    var t = this.__wrapped__,
                                        s = i ? [1] : arguments,
                                        c = r._(t, n_),
                                        l = s[0],
                                        f = c || oD(t),
                                        h = function(e) {
                                            var t = a.apply(nm, tg([e], s));
                                            return i && d ? t[0] : t
                                        };
                                    f && n && "function" == typeof l && 1 != l.length && (c = f = !1);
                                    var d = this.__chain__,
                                        p = !!this.__actions__.length,
                                        v = u && !d,
                                        m = c && !p;
                                    if (!u && f) {
                                        t = m ? t : new n_(this);
                                        var g = e.apply(t, s);
                                        return g.__actions__.push({
                                            func: oa,
                                            args: [h],
                                            thisArg: o
                                        }), new nb(g, d)
                                    }
                                    return v && m ? e.apply(this, s) : (g = this.thru(h), v ? i ? g.value()[0] : g.value() : g)
                                })
                            }), tf(["pop", "push", "shift", "sort", "splice", "unshift"], function(e) {
                                var t = eO[e],
                                    n = /^(?:push|sort|unshift)$/.test(e) ? "tap" : "thru",
                                    r = /^(?:pop|shift)$/.test(e);
                                nm.prototype[e] = function() {
                                    var e = arguments;
                                    if (r && !this.__chain__) {
                                        var i = this.value();
                                        return t.apply(oD(i) ? i : [], e)
                                    }
                                    return this[n](function(n) {
                                        return t.apply(oD(n) ? n : [], e)
                                    })
                                }
                            }), nZ(n_.prototype, function(e, t) {
                                var n = nm[t];
                                if (n) {
                                    var r = n.name + "";
                                    eR.call(nu, r) || (nu[r] = []), nu[r].push({
                                        name: t,
                                        func: n
                                    })
                                }
                            }), nu[rQ(o, 2).name] = [{
                                name: "wrapper",
                                func: o
                            }], n_.prototype.clone = function() {
                                var e = new n_(this.__wrapped__);
                                return e.__actions__ = rz(this.__actions__), e.__dir__ = this.__dir__, e.__filtered__ = this.__filtered__, e.__iteratees__ = rz(this.__iteratees__), e.__takeCount__ = this.__takeCount__, e.__views__ = rz(this.__views__), e
                            }, n_.prototype.reverse = function() {
                                if (this.__filtered__) {
                                    var e = new n_(this);
                                    e.__dir__ = -1, e.__filtered__ = !0
                                } else e = this.clone(), e.__dir__ *= -1;
                                return e
                            }, n_.prototype.value = function() {
                                var e = this.__wrapped__.value(),
                                    t = this.__dir__,
                                    n = oD(e),
                                    r = t < 0,
                                    i = n ? e.length : 0,
                                    o = function(e, t, n) {
                                        for (var r = -1, i = n.length; ++r < i;) {
                                            var o = n[r],
                                                a = o.size;
                                            switch (o.type) {
                                                case "drop":
                                                    e += a;
                                                    break;
                                                case "dropRight":
                                                    t -= a;
                                                    break;
                                                case "take":
                                                    t = t8(t, e + a);
                                                    break;
                                                case "takeRight":
                                                    e = t5(e, t - a)
                                            }
                                        }
                                        return {
                                            start: e,
                                            end: t
                                        }
                                    }(0, i, this.__views__),
                                    a = o.start,
                                    u = o.end,
                                    s = u - a,
                                    c = r ? u : a - 1,
                                    l = this.__iteratees__,
                                    f = l.length,
                                    h = 0,
                                    d = t8(s, this.__takeCount__);
                                if (!n || !r && i == s && d == s) return rN(e, this.__actions__);
                                var p = [];
                                e: for (; s-- && h < d;) {
                                    for (var v = -1, m = e[c += t]; ++v < f;) {
                                        var g = l[v],
                                            y = g.iteratee,
                                            b = g.type,
                                            _ = y(m);
                                        if (2 == b) m = _;
                                        else if (!_)
                                            if (1 == b) continue e;
                                            else break e
                                    }
                                    p[h++] = m
                                }
                                return p
                            }, nm.prototype.at = ou, nm.prototype.chain = function() {
                                return oo(this)
                            }, nm.prototype.commit = function() {
                                return new nb(this.value(), this.__chain__)
                            }, nm.prototype.next = function() {
                                this.__values__ === o && (this.__values__ = o4(this.value()));
                                var e = this.__index__ >= this.__values__.length,
                                    t = e ? o : this.__values__[this.__index__++];
                                return {
                                    done: e,
                                    value: t
                                }
                            }, nm.prototype.plant = function(e) {
                                for (var t, n = this; r._(n, ny);) {
                                    var i = iz(n);
                                    i.__index__ = 0, i.__values__ = o, t ? a.__wrapped__ = i : t = i;
                                    var a = i;
                                    n = n.__wrapped__
                                }
                                return a.__wrapped__ = e, t
                            }, nm.prototype.reverse = function() {
                                var e = this.__wrapped__;
                                if (r._(e, n_)) {
                                    var t = e;
                                    return this.__actions__.length && (t = new n_(this)), (t = t.reverse()).__actions__.push({
                                        func: oa,
                                        args: [i3],
                                        thisArg: o
                                    }), new nb(t, this.__chain__)
                                }
                                return this.thru(i3)
                            }, nm.prototype.toJSON = nm.prototype.valueOf = nm.prototype.value = function() {
                                return rN(this.__wrapped__, this.__actions__)
                            }, nm.prototype.first = nm.prototype.head, e6 && (nm.prototype[e6] = function() {
                                return this
                            }), nm
                        }();
                    "function" == typeof define && "object" == i._(define.amd) && define.amd ? (e4._ = t$, define(function() {
                        return t$
                    })) : e9 ? ((e9.exports = t$)._ = t$, e7._ = t$) : e4._ = t$
                }).call(this)
            },
            773: function(e, t) {
                "use strict";
                Object.defineProperty(t, "__esModule", {
                    value: !0
                });
                var n, r, i, o = {
                        exports: {}
                    },
                    a = o.exports = {};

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
                    h = -1;

                function d() {
                    f && i && (f = !1, i.length ? l = i.concat(l) : h = -1, l.length && p())
                }

                function p() {
                    if (!f) {
                        var e = c(d);
                        f = !0;
                        for (var t = l.length; t;) {
                            for (i = l, l = []; ++h < t;) i && i[h].run();
                            h = -1, t = l.length
                        }
                        i = null, f = !1,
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

                function g() {}
                a.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    l.push(new v(e, t)), 1 !== l.length || f || c(p)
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
                var y = o.exports.browser,
                    b = o.exports.binding,
                    _ = {},
                    w = "browser",
                    E = "browser",
                    x = "browser",
                    A = [],
                    S = {
                        nextTick: o.exports.nextTick,
                        title: o.exports.title,
                        browser: y,
                        env: o.exports.env,
                        argv: o.exports.argv,
                        version: o.exports.version,
                        versions: o.exports.versions,
                        on: o.exports.on,
                        addListener: o.exports.addListener,
                        once: o.exports.once,
                        off: o.exports.off,
                        removeListener: o.exports.removeListener,
                        removeAllListeners: o.exports.removeAllListeners,
                        emit: o.exports.emit,
                        emitWarning: g,
                        prependListener: o.exports.prependListener,
                        prependOnceListener: o.exports.prependOnceListener,
                        listeners: o.exports.listeners,
                        binding: b,
                        cwd: o.exports.cwd,
                        chdir: o.exports.chdir,
                        umask: o.exports.umask,
                        exit: g,
                        pid: 1,
                        features: _,
                        kill: g,
                        dlopen: g,
                        uptime: g,
                        memoryUsage: g,
                        uvCounters: g,
                        platform: w,
                        arch: E,
                        execPath: x,
                        execArgv: A
                    };
                t.addListener = o.exports.addListener, t.arch = E, t.argv = o.exports.argv, t.binding = b, t.browser = y, t.chdir = o.exports.chdir, t.cwd = o.exports.cwd, t.default = S, t.dlopen = g, t.emit = o.exports.emit, t.emitWarning = g, t.env = o.exports.env, t.execArgv = A, t.execPath = x, t.exit = g, t.features = _, t.kill = g, t.listeners = o.exports.listeners, t.memoryUsage = g, t.nextTick = o.exports.nextTick, t.off = o.exports.off, t.on = o.exports.on, t.once = o.exports.once, t.pid = 1, t.platform = w, t.prependListener = o.exports.prependListener, t.prependOnceListener = o.exports.prependOnceListener, t.removeAllListeners = o.exports.removeAllListeners, t.removeListener = o.exports.removeListener, t.title = o.exports.title, t.umask = o.exports.umask, t.uptime = g, t.uvCounters = g, t.version = o.exports.version, t.versions = o.exports.versions, e.exports = S
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    i = n(844),
                    o = void 0 !== r,
                    a = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    u = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function s(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : i._(t)) === "object" && (n = t, t = void 0), o && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var s = JSON.parse(e, t);
                    if (null === s || (void 0 === s ? "undefined" : i._(s)) !== "object") return s;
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
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, o = t.constructorAction, a = void 0 === o ? "error" : o, u = t.safe, s = [e]; s.length;) {
                        var c = s;
                        s = [];
                        var l = !0,
                            f = !1,
                            h = void 0;
                        try {
                            for (var d, p = c[Symbol.iterator](); !(l = (d = p.next()).done); l = !0) {
                                var v = d.value;
                                if ("ignore" !== r && Object.prototype.hasOwnProperty.call(v, "__proto__")) {
                                    if (!0 === u) return null;
                                    if ("error" === r) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.__proto__
                                }
                                if ("ignore" !== a && Object.prototype.hasOwnProperty.call(v, "constructor") && null !== v.constructor && "object" === i._(v.constructor) && Object.prototype.hasOwnProperty.call(v.constructor, "prototype")) {
                                    if (!0 === u) return null;
                                    if ("error" === a) throw SyntaxError("Object contains forbidden prototype property");
                                    delete v.constructor
                                }
                                for (var m in v) {
                                    var g = v[m];
                                    g && (void 0 === g ? "undefined" : i._(g)) === "object" && s.push(g)
                                }
                            }
                        } catch (e) {
                            f = !0, h = e
                        } finally {
                            try {
                                l || null == p.return || p.return()
                            } finally {
                                if (f) throw h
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
        var i = t[r];
        if (void 0 !== i) return i.exports;
        var o = t[r] = {
            id: r,
            loaded: !1,
            exports: {}
        };
        return e[r].call(o.exports, o, o.exports, n), o.loaded = !0, o.exports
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
        }, n.nmd = function(e) {
            return e.paths = [], e.children || (e.children = []), e
        }, n.nc = void 0, n.rv = function() {
            return "1.7.12"
        }, n.ruid = "bundler=rspack@1.7.12",
        function() {
            "use strict";

            function e(e, t, n, r, i, o, a) {
                try {
                    var u = e[o](a),
                        s = u.value
                } catch (e) {
                    n(e);
                    return
                }
                u.done ? t(s) : Promise.resolve(s).then(r, i)
            }

            function t(t) {
                return function() {
                    var n = this,
                        r = arguments;
                    return new Promise(function(i, o) {
                        var a = t.apply(n, r);

                        function u(t) {
                            e(a, i, o, u, s, "next", t)
                        }

                        function s(t) {
                            e(a, i, o, u, s, "throw", t)
                        }
                        u(void 0)
                    })
                }
            }

            function r(e, t) {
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
            var i, o, a, u, s, c, l, f, h, d, p, v, m, g, y, b, _, w, E, x = window.ReactJSX,
                A = window.Roblox,
                S = n.n(A),
                B = window.ReactDOM,
                T = n.n(B),
                N = window.Roblox["core-scripts"].react;

            function O(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function k(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        O(e, t, n[t])
                    })
                }
                return e
            }

            function C(e) {
                if (Array.isArray(e)) return e
            }

            function I() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function L(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function R(e, t) {
                if (e) {
                    if ("string" == typeof e) return L(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return L(e, t)
                }
            }

            function M(e, t) {
                return C(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var o = [],
                            a = !0,
                            u = !1;
                        try {
                            for (i = i.call(e); !(a = (n = i.next()).done) && (o.push(n.value), !t || o.length !== t); a = !0);
                        } catch (e) {
                            u = !0, r = e
                        } finally {
                            try {
                                a || null == i.return || i.return()
                            } finally {
                                if (u) throw r
                            }
                        }
                        return o
                    }
                }(e, t) || R(e, t) || I()
            }
            var P = window.React,
                j = n.n(P);

            function H(e, t) {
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

            function D(e) {
                return (D = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function U() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (U = function() {
                    return !!e
                })()
            }
            var F = n(844);

            function z(e, t, n) {
                t = D(t);
                var r = U() ? Reflect.construct(t, n || [], D(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, F._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }
            var G = n(784);

            function W(e, t) {
                if (!(0, G._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function V(e, t) {
                return (V = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function K(e, t, n) {
                return (K = U() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && V(i, n.prototype), i
                }).apply(null, arguments)
            }

            function X(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && V(e, t)
            }

            function Z(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function q(e) {
                return function(e) {
                    if (Array.isArray(e)) return L(e)
                }(e) || Z(e) || R(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }

            function Y(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (Y = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return K(e, arguments, D(this).constructor)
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

            function $(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function J(e, t, n) {
                return t && $(e.prototype, t), n && $(e, n), e
            }

            function Q(e, t) {
                var n = t && t.cache ? t.cache : ei,
                    r = t && t.serializer ? t.serializer : en;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? ee : et;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function ee(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
            }

            function et(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
            }
            var en = function() {
                    return JSON.stringify(arguments)
                },
                er = function() {
                    function e() {
                        W(this, e), this.cache = Object.create(null)
                    }
                    return J(e, [{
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
                ei = {
                    create: function() {
                        return new er
                    }
                },
                eo = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, et.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, ee.bind(this, e, n, r)
                    }
                },
                ea = function(e) {
                    function t(e, n) {
                        W(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = z(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return X(t, e), t
                }(Y(Error)),
                eu = ((o = eu || {}).MISSING_MESSAGE = "MISSING_MESSAGE", o.MISSING_FORMAT = "MISSING_FORMAT", o.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", o.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", o.INVALID_MESSAGE = "INVALID_MESSAGE", o.INVALID_KEY = "INVALID_KEY", o.FORMATTING_ERROR = "FORMATTING_ERROR", o);

            function es(e, t) {
                return Q(e, {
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
                    strategy: eo.variadic
                })
            }

            function ec(e, t) {
                return es(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return K(e, q(n))
                }, t)
            }

            function el(e, t) {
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

            function ef() {
                return (ef = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }

            function eh(e) {
                return C(e) || Z(e) || R(e) || I()
            }
            var ed = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                ep = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                ev = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                em = /^(@+)?(\+|#+)?[rs]?$/g,
                eg = /(\*)(0+)|(#+)(0+)|(0+)/g,
                ey = /^(0+)$/;

            function eb(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(em, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function e_(e) {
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

            function ew(e) {
                var t = e_(e);
                return t || {}
            }
            var eE = ((a = {})[a.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", a[a.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", a[a.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", a[a.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", a[a.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", a[a.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", a[a.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", a[a.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", a[a.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", a[a.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", a[a.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", a[a.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", a[a.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", a[a.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", a[a.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", a[a.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", a[a.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", a[a.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", a[a.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", a[a.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", a[a.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", a[a.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", a[a.INVALID_TAG = 23] = "INVALID_TAG", a[a.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", a[a.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", a[a.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", a);

            function ex(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, F._)(e)) === "object" && 0 === e.type)
            }

            function eA(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, F._)(e)) === "object" && 1 === e.type)
            }
            var eS = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                eB = {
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
                eT = new RegExp("^".concat(eS.source, "*")),
                eN = new RegExp("".concat(eS.source, "*$"));

            function eO(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var ek = !!Object.fromEntries,
                eC = !!String.prototype.trimStart,
                eI = !!String.prototype.trimEnd,
                eL = ek ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var u = M(o.value, 2),
                                s = u[0],
                                c = u[1];
                            t[s] = c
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
                eR = eC ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(eT, "")
                },
                eM = eI ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(eN, "")
                },
                eP = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                ej = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        W(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return J(e, [{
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
                                                location: eO(n, this.clonePosition())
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
                                        location: eO(a, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && eH(this.peek() || 0)) {
                                        var u = this.parseTag(e, t);
                                        if (u.err) return u;
                                        r.push(u.val)
                                    } else {
                                        var s = this.parseLiteral(e, t);
                                        if (s.err) return s;
                                        r.push(s.val)
                                    }
                                else if (!n) return this.error(26, eO(this.clonePosition(), this.clonePosition()));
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
                                    location: eO(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, eO(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var o = i.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, eO(n, this.clonePosition()));
                            if (this.isEOF() || !eH(this.char())) return this.error(23, eO(a, this.clonePosition()));
                            var u = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, eO(u, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: o,
                                    location: eO(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, eO(a, this.clonePosition()))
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
                                    location: eO(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (eH(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, q(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eO(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, eO(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, eO(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, eO(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: eO(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, eO(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, eO(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, eP.lastIndex = r, null != (t = eP.exec(e)[1]) ? t : ""),
                                o = r + i.length;
                            return this.bumpTo(o), {
                                value: i,
                                location: eO(n, this.clonePosition())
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
                                    return this.error(4, eO(i, a));
                                case "number":
                                case "date":
                                case "time":
                                    this.bumpSpace();
                                    var u, s = null;
                                    if (this.bumpIf(",")) {
                                        this.bumpSpace();
                                        var c = this.clonePosition(),
                                            l = this.parseSimpleArgStyleIfPossible();
                                        if (l.err) return l;
                                        var f = eM(l.val);
                                        if (0 === f.length) return this.error(6, eO(this.clonePosition(), this.clonePosition()));
                                        s = {
                                            style: f,
                                            styleLocation: eO(c, this.clonePosition())
                                        }
                                    }
                                    var h = this.tryParseArgumentClose(r);
                                    if (h.err) return h;
                                    var d = eO(r, this.clonePosition());
                                    if (s && s.style.startsWith("::")) {
                                        var p = eR(s.style.slice(2));
                                        if ("number" === o) {
                                            var v = this.parseNumberSkeletonFromString(p, s.styleLocation);
                                            if (v.err) return v;
                                            return {
                                                val: {
                                                    type: 2,
                                                    value: n,
                                                    location: d,
                                                    style: v.val
                                                },
                                                err: null
                                            }
                                        }
                                        if (0 === p.length) return this.error(10, d);
                                        var m, g = p;
                                        return this.locale && (g = function(e, t) {
                                            for (var n = "", r = 0; r < e.length; r++) {
                                                var i = e.charAt(r);
                                                if ("j" === i) {
                                                    for (var o = 0; r + 1 < e.length && e.charAt(r + 1) === i;) o++, r++;
                                                    var a = 1 + (1 & o),
                                                        u = o < 2 ? 1 : 3 + (o >> 1),
                                                        s = function(e) {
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
                                                            return "root" !== r && (t = e.maximize().region), (eB[t || ""] || eB[r || ""] || eB["".concat(r, "-001")] || eB["001"])[0]
                                                        }(t);
                                                    for (("H" == s || "k" == s) && (u = 0); u-- > 0;) n += "a";
                                                    for (; a-- > 0;) n = s + n
                                                } else "J" === i ? n += "H" : n += i
                                            }
                                            return n
                                        }(p, this.locale)), {
                                            val: {
                                                type: "date" === o ? 3 : 4,
                                                value: n,
                                                location: d,
                                                style: {
                                                    type: 1,
                                                    pattern: g,
                                                    location: s.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (m = {}, g.replace(ed, function(e) {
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
                                            location: d,
                                            style: null != (u = null == s ? void 0 : s.style) ? u : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var y = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, eO(y, k({}, y)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        _ = 0;
                                    if ("select" !== o && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, eO(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var w = this.tryParseDecimalInteger(13, 14);
                                        if (w.err) return w;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), _ = w.val
                                    }
                                    var E = this.tryParsePluralOrSelectOptions(e, o, t, b);
                                    if (E.err) return E;
                                    var x = this.tryParseArgumentClose(r);
                                    if (x.err) return x;
                                    var A = eO(r, this.clonePosition());
                                    if ("select" === o) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: eL(E.val),
                                            location: A
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: eL(E.val),
                                            offset: _,
                                            pluralType: "plural" === o ? "cardinal" : "ordinal",
                                            location: A
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, eO(i, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, eO(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, eO(n, this.clonePosition()));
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
                                    var t = e.split(ep).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        o = void 0;
                                    try {
                                        for (var a, u = t[Symbol.iterator](); !(r = (a = u.next()).done); r = !0) {
                                            var s = a.value.split("/");
                                            if (0 === s.length) throw Error("Invalid number skeleton");
                                            var c = eh(s),
                                                l = c[0],
                                                f = c.slice(1),
                                                h = !0,
                                                d = !1,
                                                p = void 0;
                                            try {
                                                for (var v, m = f[Symbol.iterator](); !(h = (v = m.next()).done); h = !0) {
                                                    var g = v.value;
                                                    if (0 === g.length) throw Error("Invalid number skeleton")
                                                }
                                            } catch (e) {
                                                d = !0, p = e
                                            } finally {
                                                try {
                                                    h || null == m.return || m.return()
                                                } finally {
                                                    if (d) throw p
                                                }
                                            }
                                            n.push({
                                                stem: l,
                                                options: f
                                            })
                                        }
                                    } catch (e) {
                                        i = !0, o = e
                                    } finally {
                                        try {
                                            r || null == u.return || u.return()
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
                                                var u = o.value;
                                                switch (u.stem) {
                                                    case "percent":
                                                    case "%":
                                                        t.style = "percent";
                                                        continue;
                                                    case "%x100":
                                                        t.style = "percent", t.scale = 100;
                                                        continue;
                                                    case "currency":
                                                        t.style = "currency", t.currency = u.options[0];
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
                                                        t.style = "unit", t.unit = u.options[0].replace(/^(.*?)-/, "");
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
                                                        t = k(H(k({}, t), {
                                                            notation: "scientific"
                                                        }), u.options.reduce(function(e, t) {
                                                            return k({}, e, ew(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = k(H(k({}, t), {
                                                            notation: "engineering"
                                                        }), u.options.reduce(function(e, t) {
                                                            return k({}, e, ew(t))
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
                                                        t.scale = parseFloat(u.options[0]);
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
                                                        if (u.options.length > 1) throw RangeError("integer-width stems only accept a single optional option");
                                                        u.options[0].replace(eg, function(e, n, r, i, o, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (ey.test(u.stem)) {
                                                    t.minimumIntegerDigits = u.stem.length;
                                                    continue
                                                }
                                                if (ev.test(u.stem)) {
                                                    if (u.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    u.stem.replace(ev, function(e, n, r, i, o, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var s = u.options[0];
                                                    "w" === s ? t = H(k({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : s && (t = k({}, t, eb(s)));
                                                    continue
                                                }
                                                if (em.test(u.stem)) {
                                                    t = k({}, t, eb(u.stem));
                                                    continue
                                                }
                                                var c = e_(u.stem);
                                                c && (t = k({}, t, c));
                                                var l = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !ey.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(u.stem);
                                                l && (t = k({}, t, l))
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
                            for (var i = !1, o = [], a = new Set, u = r.value, s = r.location;;) {
                                if (0 === u.length) {
                                    var c, l = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var f = this.tryParseDecimalInteger(16, 19);
                                        if (f.err) return f;
                                        s = eO(l, this.clonePosition()), u = this.message.slice(l.offset, this.offset())
                                    } else break
                                }
                                if (a.has(u)) return this.error("select" === t ? 21 : 20, s);
                                "other" === u && (i = !0), this.bumpSpace();
                                var h = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, eO(this.clonePosition(), this.clonePosition()));
                                var d = this.parseMessage(e + 1, t, n);
                                if (d.err) return d;
                                var p = this.tryParseArgumentClose(h);
                                if (p.err) return p;
                                o.push([u, {
                                    value: d.val,
                                    location: eO(h, this.clonePosition())
                                }]), a.add(u), this.bumpSpace(), u = (c = this.parseIdentifierIfPossible()).value, s = c.location
                            }
                            return 0 === o.length ? this.error("select" === t ? 15 : 16, eO(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, eO(this.clonePosition(), this.clonePosition())) : {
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
                            var u = eO(r, this.clonePosition());
                            return i ? Number.isSafeInteger(o *= n) ? {
                                val: o,
                                err: null
                            } : this.error(t, u) : this.error(e, u)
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

            function eH(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var eD = function(e) {
                    function t(e, n, r) {
                        var i;
                        return W(this, t), (i = z(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return X(t, e), J(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(Y(Error)),
                eU = function(e) {
                    function t(e, n, r, i) {
                        return W(this, t), z(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return X(t, e), t
                }(eD),
                eF = function(e) {
                    function t(e, n, r) {
                        return W(this, t), z(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return X(t, e), t
                }(eD),
                ez = function(e) {
                    function t(e, n) {
                        return W(this, t), z(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return X(t, e), t
                }(eD);

            function eG(e) {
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
            var eW = ((y = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        o = arguments.length > 2 ? arguments[2] : void 0,
                        a = arguments.length > 3 ? arguments[3] : void 0;
                    if (W(this, e), this.formatterCache = {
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
                            return function e(t, n, r, i, o, a, u) {
                                if (1 === t.length && 0 === t[0].type) return [{
                                    type: 0,
                                    value: t[0].value
                                }];
                                var s = [],
                                    c = !0,
                                    l = !1,
                                    f = void 0;
                                try {
                                    for (var h, d = t[Symbol.iterator](); !(c = (h = d.next()).done); c = !0) {
                                        var p = h.value;
                                        if (0 === p.type) {
                                            s.push({
                                                type: 0,
                                                value: p.value
                                            });
                                            continue
                                        }
                                        if (7 === p.type) {
                                            "number" == typeof a && s.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(a)
                                            });
                                            continue
                                        }
                                        var v = p.value;
                                        if (!(o && v in o)) throw new ez(v, u);
                                        var m = o[v];
                                        if (1 === p.type) {
                                            m && "string" != typeof m && "number" != typeof m && (void 0 === m ? "undefined" : (0, F._)(m)) !== "bigint" || (m = "string" == typeof m || "number" == typeof m || (void 0 === m ? "undefined" : (0, F._)(m)) === "bigint" ? String(m) : ""), s.push({
                                                type: +("string" != typeof m),
                                                value: m
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var g = "string" == typeof p.style ? i.date[p.style] : eA(p.style) ? p.style.parsedOptions : void 0;
                                            s.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(m)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var y = "string" == typeof p.style ? i.time[p.style] : eA(p.style) ? p.style.parsedOptions : i.time.medium;
                                            s.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(m)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : ex(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var _ = b.scale || 1;
                                                if ((void 0 === m ? "undefined" : (0, F._)(m)) === "bigint") {
                                                    if (!Number.isInteger(_)) throw TypeError("Cannot apply fractional scale ".concat(_, " to bigint value. Scale must be an integer when formatting bigint."));
                                                    m *= BigInt(_)
                                                } else m *= _
                                            }
                                            s.push({
                                                type: 0,
                                                value: r.getNumberFormat(n, b).format(m)
                                            });
                                            continue
                                        }
                                        if (8 === p.type) {
                                            var w = p.children,
                                                E = p.value,
                                                x = o[E];
                                            if ("function" != typeof x) throw new eF(E, "function", u);
                                            var A = x(e(w, n, r, i, o, a).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(A) || (A = [A]), s.push.apply(s, q(A.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var S = m,
                                                B = (Object.prototype.hasOwnProperty.call(p.options, S) ? p.options[S] : void 0) || p.options.other;
                                            if (!B) throw new eU(p.value, m, Object.keys(p.options), u);
                                            s.push.apply(s, q(e(B.value, n, r, i, o)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var T = "=".concat(m),
                                                N = Object.prototype.hasOwnProperty.call(p.options, T) ? p.options[T] : void 0;
                                            if (!N) {
                                                if (!Intl.PluralRules) throw new eD('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", u);
                                                var O = (void 0 === m ? "undefined" : (0, F._)(m)) === "bigint" ? Number(m) : m,
                                                    k = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(O - (p.offset || 0));
                                                N = (Object.prototype.hasOwnProperty.call(p.options, k) ? p.options[k] : void 0) || p.options.other
                                            }
                                            if (!N) throw new eU(p.value, m, Object.keys(p.options), u);
                                            var C = (void 0 === m ? "undefined" : (0, F._)(m)) === "bigint" ? Number(m) : m;
                                            s.push.apply(s, q(e(N.value, n, r, i, o, C - (p.offset || 0))));
                                            continue
                                        }
                                    }
                                } catch (e) {
                                    l = !0, f = e
                                } finally {
                                    try {
                                        c || null == d.return || d.return()
                                    } finally {
                                        if (l) throw f
                                    }
                                }
                                return s.length < 2 ? s : s.reduce(function(e, t) {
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
                        var u = a || {},
                            s = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(u), ef({}, u));
                        this.ast = e.__parse(t, H(k({}, s), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, o ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = o[t]) ? k({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = k({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, k({}, n)) : n), this.formatters = a && a.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: Q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return K(Intl.NumberFormat, q(t))
                            }, {
                                cache: eG(e.number),
                                strategy: eo.variadic
                            }),
                            getDateTimeFormat: Q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return K(Intl.DateTimeFormat, q(t))
                            }, {
                                cache: eG(e.dateTime),
                                strategy: eo.variadic
                            }),
                            getPluralRules: Q(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return K(Intl.PluralRules, q(t))
                            }, {
                                cache: eG(e.pluralRules),
                                strategy: eo.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return J(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, y.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, y.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new ej(e, t = k({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(eE[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && ex(t.style) || (3 === t.type || 4 === t.type) && eA(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, y.formats = {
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
            }, y);

            function eV() {
                for (var e, t, n, r, i, o = arguments.length, a = Array(o), u = 0; u < o; u++) a[u] = arguments[u];
                var s = M(a, 4),
                    c = (s[0], s[1]),
                    l = s[2],
                    f = s[3];
                if (Array.isArray(c)) throw new ea(eu.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === c ? "undefined" : (0, F._)(c))) throw new ea(eu.INSUFFICIENT_PATH, void 0);
                if ("string" == typeof c) {
                    var h = l || /'[{}<#|']/.test(c) ? void 0 : c;
                    if (h) return h
                }
                var d = f.cache,
                    p = f.formats,
                    v = f.formatters,
                    m = f.globalFormats,
                    g = f.locale,
                    y = f.timeZone;
                v.getMessageFormat || (v.getMessageFormat = es(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new eW(t[0], t[1], t[2], k({
                        formatters: v
                    }, t[3]))
                }, d.message));
                try {
                    i = v.getMessageFormat(c, g, (e = eW.formats.date, t = eW.formats.time, n = k({}, null == m ? void 0 : m.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: k({}, e, n),
                        time: k({}, t, n),
                        number: k({}, null == m ? void 0 : m.number, null == p ? void 0 : p.number)
                    }, y && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, u = Object.entries(t)[Symbol.iterator](); !(n = (a = u.next()).done); n = !0) {
                                var s = M(a.value, 2),
                                    c = s[0],
                                    l = s[1];
                                t[c] = k({
                                    timeZone: y
                                }, l)
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                n || null == u.return || u.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                    }), r), {
                        formatters: H(k({}, v), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return v.getDateTimeFormat(e, H(k({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : y
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new ea(eu.INVALID_MESSAGE, void 0)
                }
                var b = i.format(l);
                return (0, P.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function eK() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function eX(e) {
                return eK(e.namespace, e.key)
            }

            function eZ(e) {
                console.error(e)
            }

            function eq(e, t, n, r) {
                var i = eK(r, n);
                if (!t) throw Error(i);
                var o = t;
                return n.split(".").forEach(function(t) {
                    var n = o[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    o = n
                }), o
            }
            eV.raw = !0;
            var eY = (0, P.createContext)(void 0);

            function e$(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    o = e.messages,
                    a = e.now,
                    u = e.onError,
                    s = e.timeZone,
                    c = (0, P.useContext)(eY),
                    l = (0, P.useMemo)(function() {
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
                    f = (0, P.useMemo)(function() {
                        return (null == c ? void 0 : c.formatters) || {
                            getDateTimeFormat: ec(Intl.DateTimeFormat, l.dateTime),
                            getNumberFormat: ec(Intl.NumberFormat, l.number),
                            getPluralRules: ec(Intl.PluralRules, l.pluralRules),
                            getRelativeTimeFormat: ec(Intl.RelativeTimeFormat, l.relativeTime),
                            getListFormat: ec(Intl.ListFormat, l.list),
                            getDisplayNames: ec(Intl.DisplayNames, l.displayNames)
                        }
                    }, [l, null == c ? void 0 : c.formatters]),
                    h = (0, P.useMemo)(function() {
                        var e, t, h, d, p;
                        return H(k({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == c ? void 0 : c.formats : n,
                            getMessageFallback: r || (null == c ? void 0 : c.getMessageFallback),
                            messages: void 0 === o ? null == c ? void 0 : c.messages : o,
                            now: a || (null == c ? void 0 : c.now),
                            onError: u || (null == c ? void 0 : c.onError),
                            timeZone: s || (null == c ? void 0 : c.timeZone)
                        }).formats, h = e.getMessageFallback, d = e.messages, p = e.onError, H(k({}, el(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: d || void 0,
                            onError: p || eZ,
                            getMessageFallback: h || eX
                        }))), {
                            formatters: f,
                            cache: l
                        })
                    }, [l, n, f, r, i, o, a, u, c, s]);
                return (0, x.jsx)(eY.Provider, {
                    value: h,
                    children: t
                })
            }

            function eJ() {
                var e = (0, P.useContext)(eY);
                if (!e) throw Error(void 0);
                return e
            }
            var eQ = !1,
                e0 = "u" < typeof window,
                e1 = window.Roblox["core-lib"].index;
            q(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(q(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var e2 = q(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(q(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                e3 = q(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(q(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            q(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(q(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var e5 = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                e8 = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                e6 = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                e4 = function(e) {
                    return e >= "0" && e <= "9"
                },
                e7 = /^[0-9a-f]{4}$/i,
                e9 = ["number", "date", "time"],
                te = ["plural", "selectordinal"],
                tt = function() {
                    function e(t) {
                        W(this, e), O(this, "source", void 0), O(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return J(e, [{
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
                                    r = e7.test(n) ? e8(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return e6(e) ? (this.position += 1, e) : null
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
                                for (; e4(this.peek());) this.position += 1;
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
                                r = e9.find(function(e) {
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
                            var o = te.find(function(e) {
                                    return n.consume(e)
                                }),
                                a = null != o ? o : this.consume("select") ? "select" : null;
                            if (null == a || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== a && this.consume("offset:")) {
                                this.whitespace();
                                var u = this.number();
                                if (null == u) return null;
                                t = u
                            }
                            var s = this.options();
                            return null == s ? null : {
                                type: "argument",
                                id: e,
                                format: a,
                                offset: t,
                                options: s
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), e4(this.peek())) t = this.number();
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
                tn = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var u, s = e[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) {
                            var c = u.value;
                            "'" === c ? n += "''" : (("{}<".includes(c) || t && "#" === c) && (r || (n += "'", r = !0)), n += c)
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == s.return || s.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                tr = function(e, t) {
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
                        if ("text" === e.type) return tn(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = M(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(tr(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                ti = function(e) {
                    var t = new tt(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? tn(e, !1) : tr(t, !1)
                },
                to = function(e) {
                    return e.replaceAll(".", ":")
                },
                ta = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                tu = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = M(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [to(n), ti(r)]
                        ]
                    }))
                },
                ts = function(e) {
                    var t = ta(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [to(e), k({}, tu(null == i ? void 0 : i[e]), tu(null == n ? void 0 : n[e]), tu(null == r ? void 0 : r[e]))]
                    }))
                },
                tc = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        o = e.children,
                        a = r.join(","),
                        u = (0, P.useMemo)(function() {
                            return ts(r)
                        }, [a]);
                    return (0, x.jsx)(e$, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, e1.arrayIncludes)(e3, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if ((0, G._)(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = e5.get(n)) ? e : n;
                                    if ((0, e1.arrayIncludes)(e2, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: u,
                        children: o
                    })
                },
                tl = globalThis.window,
                tf = globalThis.document,
                th = void 0 === tl ? void 0 : tl,
                td = void 0 === tf ? void 0 : tf,
                tp = "__FN_nvfToKPAOuiV__",
                tv = "__FN_END_nvfToKPAOuiV__",
                tm = new RegExp("".concat(tp, "(\\d+)\\|")),
                tg = new RegExp("".concat(tv, "(\\d+)\\|")),
                ty = function(e, t, n) {
                    var r = k({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            o = "".concat(tp).concat(n, "|"),
                            a = "".concat(tv).concat(n, "|");
                        r[e.opening] = o, r[e.closing] = a, i[n] = {
                            start: o,
                            end: a,
                            render: e.render
                        }
                    });
                    var o = function(e) {
                            var t = [],
                                n = tm.exec(e),
                                r = tg.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var a = null == n[1] ? void 0 : i[n[1]];
                            if (null == a) return null;
                            var u = e.indexOf(a.end);
                            if (u < n.index + n[0].length) return null;
                            var s = o(e.slice(n.index + n[0].length, u));
                            if (null == s) return null;
                            t.push(a.render(s));
                            var c = e.slice(u + a.end.length);
                            if (c.length > 0) {
                                var l = o(c);
                                if (null == l) return null;
                                t.push.apply(t, q(l))
                            }
                            return t
                        },
                        a = o(e(r));
                    return null == a ? null : a.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, x.jsx)(P.Fragment, {
                            children: e
                        }, t)
                    })
                },
                tb = window.Roblox["core-scripts"].environmentUrls,
                t_ = n.n(tb);

            function tw() {
                return null != b || (b = "".concat(t_().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), b
            }
            var tE = function() {},
                tx = function(e, t) {
                    return e << 3 | t
                },
                tA = tx(1, 2),
                tS = tx(2, 2),
                tB = tx(5, 2),
                tT = tx(6, 2),
                tN = tx(8, 2),
                tO = tx(1, 2),
                tk = tx(2, 1),
                tC = tx(3, 0),
                tI = tx(5, 2);
            tx(1, 2), tx(2, 1), tx(3, 0), tx(4, 2), tx(5, 2), tx(6, 0), tx(8, 2);
            var tL = tx(4, 0),
                tR = tx(6, 2),
                tM = tx(7, 2);
            tx(1, 0), tx(2, 2);
            var tP = tx(1, 2),
                tj = tx(2, 2),
                tH = tx(1, 2);
            tx(1, 2), tx(2, 2), tx(1, 2);
            var tD = new TextEncoder,
                tU = function() {
                    function e() {
                        W(this, e), O(this, "buf", [])
                    }
                    return J(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            var t = (void 0 === e ? "undefined" : (0, F._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
                            for (t < BigInt(0) && (t += BigInt(1) << BigInt(64)); t > BigInt(127);) this.buf.push(128 | Number(t & BigInt(127))), t >>= BigInt(7);
                            this.buf.push(Number(t))
                        }
                    }, {
                        key: "writeString",
                        value: function(e) {
                            var t = tD.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = t[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var u = o.value;
                                    this.buf.push(u)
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

            function tF(e, t, n) {
                var r = new tU;
                return r.writeVarint(tx(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function tz(e) {
                var t = new tU;
                if (t.writeVarint(tO), t.writeString(e.name), t.writeVarint(tk), t.writeDouble(e.value), t.writeVarint(tC), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new tU,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                                var e = M(o.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = tF(n, tx(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(tB), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var a = tF(n, tx(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(tT), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : (0, F._)(r)) === "bigint") {
                                    var u = tF(n, tx(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(tS), t.writeBytes(u)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var s = tF(n, tx(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(tA), t.writeBytes(s)
                                        } else if (Number.isInteger(r)) {
                                    var c = tF(n, tx(2, 0), function(e) {
                                        e.writeVarint(BigInt(r))
                                    });
                                    t.writeVarint(tS), t.writeBytes(c)
                                } else {
                                    var l = tF(n, tx(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(tN), t.writeBytes(l)
                                } else {
                                    var f = tF(n, tx(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(tB), t.writeBytes(f)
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
                    t.writeVarint(tI), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function tG(e, t, n) {
                var r = new tU;
                r.writeVarint(tL), r.writeVarint(n);
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var u, s = e[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) {
                        var c = u.value;
                        r.writeVarint(tR), r.writeBytes(c)
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        i || null == s.return || s.return()
                    } finally {
                        if (o) throw a
                    }
                }
                var l = !0,
                    f = !1,
                    h = void 0;
                try {
                    for (var d, p = t[Symbol.iterator](); !(l = (d = p.next()).done); l = !0) {
                        var v = d.value;
                        r.writeVarint(tM), r.writeBytes(v)
                    }
                } catch (e) {
                    f = !0, h = e
                } finally {
                    try {
                        l || null == p.return || p.return()
                    } finally {
                        if (f) throw h
                    }
                }
                return r.toBytes()
            }

            function tW(e) {
                var t = new tU;
                t.writeVarint(tP), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(tj), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new tU;
                return r.writeVarint(tH), r.writeBytes(n), r.toBytes()
            }
            var tV = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function tK(e) {
                return tV.test(e)
            }
            var tX = [],
                tZ = !1,
                tq = !1;

            function tY(e, n) {
                var i, o, a = e.map(function(e) {
                        return {
                            name: e.name,
                            value: e.value,
                            timestampMs: e.timestampMs,
                            attributes: e.attributes
                        }
                    }),
                    u = BigInt(Date.now());
                !0 === n || tq || "u" > typeof document && "hidden" === document.visibilityState ? (i = tW(tG(a.map(tz), [], u)).buffer, fetch("".concat(tw()).concat("/v1/events/single"), {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-protobuf"
                    },
                    body: i,
                    credentials: "include",
                    keepalive: !0
                }).catch(tE)) : (o = tW(tG(a.map(tz), [], u)), t(function() {
                    var e, t, n, i, a, u, s, c, l, f, h, d, p;
                    return r(this, function(r) {
                        switch (r.label) {
                            case 0:
                                if ("u" < typeof CompressionStream) return [2, {
                                    body: o.buffer,
                                    compressed: !1
                                }];
                                return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(o).catch(tE), t.close().catch(tE), n = [], [4, (i = e.readable.getReader()).read()];
                            case 1:
                                a = r.sent(), r.label = 2;
                            case 2:
                                if (a.done) return [3, 4];
                                return n.push(a.value), [4, i.read()];
                            case 3:
                                return a = r.sent(), [3, 2];
                            case 4:
                                u = new Uint8Array(n.reduce(function(e, t) {
                                    return e + t.length
                                }, 0)), s = 0, c = !0, l = !1, f = void 0;
                                try {
                                    for (h = n[Symbol.iterator](); !(c = (d = h.next()).done); c = !0) p = d.value, u.set(p, s), s += p.length
                                } catch (e) {
                                    l = !0, f = e
                                } finally {
                                    try {
                                        c || null == h.return || h.return()
                                    } finally {
                                        if (l) throw f
                                    }
                                }
                                return [2, {
                                    body: u.buffer,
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
                    return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(tw()).concat("/v1/events/single"), {
                        method: "POST",
                        headers: r,
                        body: t,
                        credentials: "include",
                        keepalive: !0
                    })
                }).catch(tE)
            }

            function t$() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = tX[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var o = r.value.splice(0);
                        0 !== o.length && tY(o, !0)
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
            var tJ = "WwwCommon",
                tQ = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = (0, G._)(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return null == n || n(i, {
                                error_counter: a
                            }), H(k({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = M(n, 2);
                            t(i[0], i[1])
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = M(n, 3),
                                a = o[0],
                                u = o[1],
                                s = o[2],
                                c = i(a, H(k({}, null != u ? u : {}), {
                                    severity: "error"
                                }), s);
                            t(a, c)
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = M(n, 3),
                                a = o[0],
                                u = o[1],
                                s = o[2],
                                c = i(a, H(k({}, null != u ? u : {}), {
                                    severity: "critical"
                                }), s);
                            t(a, c)
                        }
                    }
                }({
                    publish: function(e) {
                        var t, n = Math.max(1, 10),
                            r = 250;

                        function i(e, t) {
                            console.error(e, t)
                        }
                        if (!tK(e)) return i('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                                name: e
                            }),
                            function() {};
                        var o = [];
                        return tX.push(o), tZ || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                                "hidden" === document.visibilityState && t$()
                            }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                                tq = !0, t$()
                            }), tZ = !0),
                            function(a, u, s) {
                                var c = "".concat(e, "_").concat(a);
                                if (! function(e, t) {
                                        if (!tK(e)) return !1;
                                        if (t) {
                                            var n = !0,
                                                r = !1,
                                                i = void 0;
                                            try {
                                                for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                                    var u = o.value;
                                                    if (!tK(u)) return !1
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
                                    }(c, u)) return void i("@rbx/web-telemetry: invalid event name or attribute key", {
                                    name: a,
                                    attributes: u
                                });
                                var l = null != s ? s : 1;
                                if (!Number.isFinite(l)) return void i("@rbx/web-telemetry: value must be a finite number", {
                                    name: a,
                                    attributes: u
                                });
                                var f = u && Object.keys(u).length > 0 ? u : void 0;
                                o.push({
                                    name: c,
                                    attributes: f,
                                    value: l,
                                    timestampMs: BigInt(Date.now())
                                }), o.length >= n ? (void 0 !== t && (clearTimeout(t), t = void 0), tY(o.splice(0, n))) : void 0 === t && (t = setTimeout(function() {
                                    for (t = void 0; o.length > 0;) tY(o.splice(0, n))
                                }, r))
                            }
                    }(tJ)
                });
            tQ.trackCounter;
            var t0 = tQ.trackError;
            tQ.trackCriticalError;
            var t1 = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                t2 = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                t3 = function(e, t, n) {
                    var r;
                    "u" > typeof window && t0(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = t1()) ? r : "unknown"
                    })
                },
                t5 = function(e) {
                    var t, n, r, i, o, a, u, s, c, l, f, h, d, p = (t = to(e), n = {
                        "!": eJ().messages
                    }, r = t ? "!.".concat(t) : "!", o = (i = eJ()).cache, a = i.formats, u = i.formatters, s = i.getMessageFallback, c = i.locale, l = i.onError, f = i.timeZone, h = n["!"], d = "!" === r ? void 0 : r.slice(2), f || eQ || !e0 || (eQ = !0, l(new ea(eu.ENVIRONMENT_FALLBACK, void 0))), (0, P.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? eq(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new ea(eu.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: o,
                                formatters: u,
                                getMessageFallback: s,
                                messages: h,
                                namespace: d,
                                onError: l,
                                formats: a,
                                locale: c,
                                timeZone: f
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    o = void 0 === i ? eX : i,
                                    a = e.locale,
                                    u = e.messagesOrError,
                                    s = e.namespace,
                                    c = e.onError,
                                    l = e.timeZone,
                                    f = (0, G._)(u, ea);

                                function h(e, t, n, r) {
                                    var i = new ea(t, n);
                                    return c(i), null != r ? r : o({
                                        error: i,
                                        key: e,
                                        namespace: s
                                    })
                                }

                                function d(e, i, d, p) {
                                    var v, m, g;
                                    if (f) {
                                        if (!p) return c(u), o({
                                            error: u,
                                            key: e,
                                            namespace: s
                                        });
                                        v = p
                                    } else try {
                                        v = eq(a, u, e, s)
                                    } catch (t) {
                                        if (!p) return h(e, eu.MISSING_MESSAGE, t.message, p);
                                        v = p
                                    }
                                    try {
                                        var y, b = eK(s, e);
                                        return eV(b, v, i ? (y = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, P.isValidElement)(i) ? (0, P.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, y[e] = t
                                        }), y) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: d,
                                            locale: a,
                                            timeZone: l
                                        })
                                    } catch (t) {
                                        return (0, G._)(t, ea) ? (m = t.code, g = t.originalMessage) : (m = eu.FORMATTING_ERROR, g = t.message), h(e, m, g, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = d(e, t, n, r);
                                    return "string" != typeof i ? h(e, eu.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = d, p.markup = function(e, t, n, r) {
                                    return d(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (f) return c(u), o({
                                        error: u,
                                        key: e,
                                        namespace: s
                                    });
                                    try {
                                        return eq(a, u, e, s)
                                    } catch (t) {
                                        return h(e, eu.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (f) return !1;
                                    try {
                                        return eq(a, u, e, s), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(H(k({}, e), {
                                messagesOrError: t
                            }))
                    }, [o, u, s, h, d, l, a, c, f]));
                    return (0, P.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = to(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (t3("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(to(e), t)
                            },
                            has: function(e) {
                                return t2(e) && p.has(to(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!t2(t)) return t3("TranslationKeyNotFound", e, String(t)), r;
                                var i = to(t),
                                    o = p.has(i);
                                return o || t3("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!t2(t)) return t3("TranslationKeyNotFound", e, String(t)), null;
                                var i = to(t);
                                if (!p.has(i)) return t3("TranslationKeyNotFound", e, i), null;
                                var o = ty(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == o && t3("TranslationMalformed", e, i), o
                            }
                        })
                    }, [p, e])
                },
                t8 = function(e) {
                    if (!e.trim()) return null;
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                },
                t6 = function(e) {
                    return e > 0 && e <= Number.MAX_SAFE_INTEGER ? e.toString() : null
                },
                t4 = function(e) {
                    var t = t8(e);
                    return null == t ? null : t6(t)
                },
                t7 = "blackbird",
                t9 = function(e) {
                    var t, n, r, i, o = null != (t = e.userid) ? t : e.user,
                        a = null == o ? void 0 : null != (n = t4(o)) ? n : void 0;
                    if ("string" == typeof a) return {
                        isAuthenticated: !0,
                        id: a,
                        userName: null != (r = e.name) ? r : e.userName,
                        displayName: null != (i = e.displayname) ? i : e.userDisplayName,
                        isPremiumUser: "true" === e.ispremiumuser || "true" === e.userIsPremium,
                        membership: e.membership === t7 || e.userMembership === t7 ? t7 : void 0,
                        isVerified: "true" === e.hasverifiedbadge || "true" === e.userHasVerifiedBadge,
                        isUnder13: "true" === e.isunder13 || "AgeUnder13" === e.userAgeBracket
                    }
                },
                ne = function() {
                    if ("u" > typeof document) {
                        var e, t;
                        return t9(null != (e = null == (t = document.querySelector('meta[name="user-data"]')) ? void 0 : t.dataset) ? e : document.documentElement.dataset)
                    }
                },
                nt = "authButtonClick",
                nn = "authModalShown",
                nr = "authClientError",
                ni = "authOperationTiming",
                no = "accountSwitcherConfirmation",
                na = "accountSwitcherModal",
                nu = "accountSwitcherLogin",
                ns = "accountSwitcherBackendRequestFailure",
                nc = "accountSwitcherLocalStorageFailure",
                nl = "accountSwitcher",
                nf = "dismiss",
                nh = "switch",
                nd = "addAccount",
                np = "primaryButton",
                nv = "secondaryButton",
                nm = "userInfoFetchFailed",
                ng = "localStorageSetFailure",
                ny = "localStorageGetFailure",
                nb = {
                    switchSuccess: "success",
                    invalidSession: "invalidSession",
                    requestFailed: "requestFailed",
                    switchError: "switchError"
                },
                n_ = "Header.SwitchAccountSentenceCase",
                nw = "unavailableError";
            tb.EnvironmentUrls.websiteUrl;
            var nE = "RBXASBlob",
                nx = "RBXASBlobSynced",
                nA = n(689),
                nS = function() {
                    function e(t) {
                        W(this, e), O(this, "value", void 0), this.value = t
                    }
                    return J(e, [{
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
                            return nT.fromResult(this.cast())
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
                nB = function() {
                    function e(t) {
                        W(this, e), O(this, "error", void 0), this.error = t
                    }
                    return J(e, [{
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
                            return nT.fromResult(this.cast())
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
            (_ || (_ = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new nS(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var nT = function() {
                    function e(t) {
                        W(this, e), O(this, "promise", void 0), this.promise = t
                    }
                    return J(e, [{
                        key: "map",
                        value: function(n) {
                            return new e(this.promise.then(function(e) {
                                return t(function() {
                                    var t, i;
                                    return r(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                if (!e.isOk()) return [3, 2];
                                                return i = nS.bind, [4, n(e.value)];
                                            case 1:
                                                return t = new(i.apply(nS, [void 0, r.sent()])), [3, 3];
                                            case 2:
                                                t = e.cast(), r.label = 3;
                                            case 3:
                                                return [2, t]
                                        }
                                    })
                                })()
                            }))
                        }
                    }, {
                        key: "mapErr",
                        value: function(n) {
                            return new e(this.promise.then(function(e) {
                                return t(function() {
                                    var t, i;
                                    return r(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                if (!e.isErr()) return [3, 2];
                                                return i = nB.bind, [4, n(e.error)];
                                            case 1:
                                                return t = new(i.apply(nB, [void 0, r.sent()])), [3, 3];
                                            case 2:
                                                t = e.cast(), r.label = 3;
                                            case 3:
                                                return [2, t]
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
                                return (0, G._)(r, e) ? r.promise : r
                            }))
                        }
                    }, {
                        key: "orElse",
                        value: function(t) {
                            return new e(this.promise.then(function(n) {
                                if (n.isOk()) return n.cast();
                                var r = t(n.error);
                                return (0, G._)(r, e) ? r.promise : r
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
                                return new nS(e)
                            }).catch(function(e) {
                                return new nB(n(e))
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
                            return (0, G._)(t, e) ? t : (0, G._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                        }
                    }, {
                        key: "fn",
                        value: function(t) {
                            return function() {
                                for (var n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                                return e.fromPromiseResult(t.apply(void 0, q(r)))
                            }
                        }
                    }, {
                        key: "all",
                        value: function(t) {
                            return new e(Promise.all(t).then(_.all))
                        }
                    }]), e
                }(),
                nN = function(e) {
                    return new nS(e)
                },
                nO = function(e) {
                    return new nB(e)
                },
                nk = n(848),
                nC = function(e) {
                    function t(e) {
                        var n;
                        return W(this, t), O(n = z(this, t, [e.error.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return X(t, e), t
                }(Y(Error)),
                nI = function(e) {
                    function t(e) {
                        var n;
                        return W(this, t), O(n = z(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return X(t, e), t
                }(Y(Error)),
                nL = function(e) {
                    var t;
                    try {
                        t = JSON.parse(e)
                    } catch (e) {
                        return nO(new nC({
                            code: "Syntax",
                            error: e
                        }))
                    }
                    if (null != t && (void 0 === t ? "undefined" : (0, F._)(t)) === "object") try {
                        (0, nk.scan)(t)
                    } catch (e) {
                        return nO(new nC({
                            code: "PrototypeProperty",
                            error: e
                        }))
                    }
                    return nN(t)
                },
                nR = function(e, t) {
                    try {
                        return nN(JSON.stringify(e, void 0, t))
                    } catch (e) {
                        return nO(new nI(e))
                    }
                },
                nM = function(e) {
                    try {
                        return null != localStorage.getItem(e)
                    } catch (e) {
                        return !1
                    }
                },
                nP = function(e) {
                    try {
                        localStorage.removeItem(e)
                    } catch (e) {}
                },
                nj = function(e) {
                    var t = null;
                    try {
                        t = localStorage.getItem(e)
                    } catch (e) {}
                    return null == t ? null : nL(t).getOrNull()
                },
                nH = function(e) {
                    function t(e) {
                        var n;
                        return W(this, t), O(n = z(this, t, [e.code, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return X(t, e), t
                }(Y(Error)),
                nD = function(e, t) {
                    var n = nR(t);
                    if (n.isErr()) return nO(new nH({
                        code: "JsonSerialization",
                        error: n.error
                    }));
                    try {
                        return localStorage.setItem(e, n.value), nN(null)
                    } catch (e) {
                        return nO(new nH({
                            code: "Unknown",
                            error: e
                        }))
                    }
                },
                nU = 0,
                nF = function(e) {
                    nU = Number.MAX_SAFE_INTEGER;
                    var t = nj("expiryList");
                    if (null != t && 0 !== t.version) return nO(new nH({
                        code: "PageRefreshNeeded"
                    }));
                    var n = Date.now(),
                        r = {},
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var u, s, c = Object.entries(null != (u = null == t ? void 0 : t.data) ? u : {})[Symbol.iterator](); !(i = (s = c.next()).done); i = !0) {
                            var l = M(s.value, 2),
                                f = l[0],
                                h = l[1];
                            if (f === (null == e ? void 0 : e.key)) {
                                var d = e.options.maxAge;
                                if (null != d) {
                                    var p = n + d;
                                    nU = Math.min(nU, p), r[f] = p
                                }
                            } else n >= h ? nP(f) : (nU = Math.min(nU, h), r[f] = h)
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == c.return || c.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return nD("expiryList", {
                        version: 0,
                        data: r
                    })
                },
                nz = function(e) {
                    return Date.now() >= nU && nF(), nj(e)
                },
                nG = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    return nF({
                        key: e,
                        options: n
                    }).andThen(function() {
                        return nD(e, t)
                    })
                },
                nW = window.Roblox.ExperimentationService,
                nV = n.n(nW),
                nK = window.Roblox["core-scripts"].eventStream,
                nX = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    (0, nK.sendEventWithTarget)(nn, na, k({
                        field: nl,
                        state: e
                    }, t))
                },
                nZ = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                    (0, nK.sendEventWithTarget)(nt, na, k({
                        btn: nf
                    }, e))
                },
                nq = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    (0, nK.sendEventWithTarget)(nt, e, k({
                        btn: nh,
                        state: t
                    }, n))
                },
                nY = function(e, t, n) {
                    var r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {};
                    (0, nK.sendEventWithTarget)(ni, e, k({
                        state: t,
                        elapsedTime: Math.round(n).toString()
                    }, r))
                },
                n$ = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    (0, nK.sendEventWithTarget)(nr, e, k({
                        state: t
                    }, n))
                },
                nJ = function(e) {
                    (0, nK.sendEventWithTarget)(nn, no, {
                        state: e
                    })
                },
                nQ = function(e, t) {
                    (0, nK.sendEventWithTarget)(nt, no, {
                        state: e,
                        btn: t
                    })
                },
                n0 = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {};
                    (0, nK.sendEventWithTarget)(nt, e, k({
                        btn: t
                    }, n))
                },
                n1 = n(773),
                n2 = function() {
                    if ("true" === n1.env.NEXT_PUBLIC_IS_NEXTJS) return !0;
                    var e, t = null == td ? void 0 : td.querySelector('meta[name="account-switching-data"]');
                    return "true" === (null != (e = null == t ? void 0 : t.dataset) ? e : {}).isAccountSwitchingEnabled
                },
                n3 = function() {
                    if (!n2()) return "";
                    try {
                        var e = nz(nE);
                        if (null == e && nM(nE) && (null == th ? void 0 : th.localStorage.getItem(nE)) !== "null") throw Error("Stored account switcher blob is not valid JSON");
                        return e
                    } catch (e) {
                        return console.warn(e), n$(nc, ny), ""
                    }
                },
                n5 = function(e) {
                    if (n2()) try {
                        nG(nE, e).getOrThrow(), nG(nx, !0).getOrThrow()
                    } catch (e) {
                        console.warn(e), n$(nc, ng)
                    }
                },
                n8 = window.Roblox["core-lib"].http.index,
                n6 = window.Roblox["core-lib"].url.index,
                n4 = function(e, n) {
                    return t(function() {
                        return r(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return [4, n8.postUntyped(n6.Url.parse(tb.EnvironmentUrls.apiGatewayUrl).getOrThrow().withPath(e), n, {
                                        credentials: "include"
                                    })];
                                case 1:
                                    return [2, t.sent().getOrThrow()]
                            }
                        })
                    })()
                },
                n7 = function(e) {
                    var t = e.errors;
                    return !!t && t.some(function(e) {
                        return 1 === e.code
                    })
                },
                n9 = (0, nA.memoize)(function() {
                    return t(function() {
                        var e;
                        return r(this, function(t) {
                            switch (t.label) {
                                case 0:
                                    return t.trys.push([0, 2, , 3]), [4, null === nV() || void 0 === nV() ? void 0 : nV().getAllValuesForLayer("Accounts.AccountSwitcher")];
                                case 1:
                                    return [2, !!(null == (e = t.sent()) ? void 0 : e.isAccountSwitcherEnabled)];
                                case 2:
                                    return console.info("Failed to get experiment parameter values for Account Switching", t.sent()), [2, !1];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                }),
                re = function() {
                    return t(function() {
                        var e, t;
                        return r(this, function(n) {
                            return !n2() || (null == (e = ne()) ? void 0 : e.isUnder13) ? [2, !1] : null !== (t = n3()) && "" !== t.trim() ? [2, !0] : null == e ? [2, !1] : [2, n9()]
                        })
                    })()
                },
                rt = function(e) {
                    var n = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1];
                    return t(function() {
                        var i, o, a, u, s, c, l, f, h, d;
                        return r(this, function(p) {
                            switch (p.label) {
                                case 0:
                                    return a = [], u = -1, [4, re()];
                                case 1:
                                    if (!p.sent()) return [2, {
                                        activeUser: o,
                                        usersAvailableForSwitching: a,
                                        isAccountLimitReached: !1,
                                        loggedOutUser: i
                                    }];
                                    return [4, t(function() {
                                        var t, n, i, o, a, u;
                                        return r(this, function(r) {
                                            switch (r.label) {
                                                case 0:
                                                    if (t = n3(), n = {}, i = !1, null == (o = ne()) && !t) return [2, [n, i]];
                                                    if (null == o ? void 0 : o.isUnder13) return [3, 4];
                                                    r.label = 1;
                                                case 1:
                                                    return r.trys.push([1, 3, , 4]), [4, n4("/account-switcher/v1/getLoggedInUsersMetadata", {
                                                        encrypted_users_data_blob: t,
                                                        remove_invalid_active_user: e
                                                    })];
                                                case 2:
                                                    return (n = r.sent()) && (n5(n.encrypted_users_data_blob), a = n.logged_in_users_metadata.length, n.active_user_id && null != o && n.active_user_id !== o.id && (a += 1), i = a >= 5), [3, 4];
                                                case 3:
                                                    throw console.warn("Parse user meta data failed!", u = r.sent()), u;
                                                case 4:
                                                    return [2, [n, i]]
                                            }
                                        })
                                    })()];
                                case 2:
                                    if (c = (s = M.apply(void 0, [p.sent(), 2]))[0], l = s[1], !c) return [3, 7];
                                    p.label = 3;
                                case 3:
                                    if (p.trys.push([3, 6, , 7]), f = [], c.removed_user_metadata && "" !== c.removed_user_metadata.user_id && (u = Number(c.removed_user_metadata.user_id), f.push(c.removed_user_metadata.user_id)), c.logged_in_users_metadata && c.logged_in_users_metadata.forEach(function(e) {
                                            f.push(e.user_id)
                                        }), h = [], !n) return [3, 5];
                                    return [4, t(function() {
                                        return r(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    var n;
                                                    return [4, (n = {
                                                        userIds: f
                                                    }, t(function() {
                                                        return r(this, function(e) {
                                                            switch (e.label) {
                                                                case 0:
                                                                    return [4, n8.postUntyped(n6.Url.parse(tb.EnvironmentUrls.usersApi).getOrThrow().withPath("/v1/users"), n, {
                                                                        credentials: "omit"
                                                                    })];
                                                                case 1:
                                                                    return [2, e.sent().getOrThrow()]
                                                            }
                                                        })
                                                    })())];
                                                case 1:
                                                    return [2, e.sent().data]
                                            }
                                        })
                                    })()];
                                case 4:
                                    (h = p.sent()) && ("" !== c.active_user_id && (o = h.find(function(e) {
                                        return e.id.toString() === c.active_user_id
                                    })), -1 !== u && (i = h.find(function(e) {
                                        return e.id === u
                                    })), a = h.filter(function(e) {
                                        return e.id !== u && e.id.toString() !== c.active_user_id
                                    })), p.label = 5;
                                case 5:
                                    return [3, 7];
                                case 6:
                                    throw console.warn("Getting user info failed!", d = p.sent()), n$(ns, nm), d;
                                case 7:
                                    return [2, {
                                        activeUser: o,
                                        usersAvailableForSwitching: a,
                                        isAccountLimitReached: l,
                                        loggedOutUser: i
                                    }]
                            }
                        })
                    })()
                },
                rn = (0, P.createContext)(null),
                rr = function(e) {
                    var t = e.userId,
                        n = e.altName,
                        r = e.containerClass,
                        i = (0, P.useContext)(rn);
                    return i ? (0, x.jsx)(i, {
                        userId: t,
                        altName: n,
                        containerClass: r
                    }) : null
                };

            function ri(e) {
                var t = e.userId,
                    n = e.displayName,
                    r = e.username,
                    i = e.onAccountSelection,
                    o = e.showIcon,
                    a = M((0, P.useState)(!1), 2),
                    u = a[0],
                    s = a[1],
                    c = function() {
                        if (!o && !u) {
                            s(!0);
                            try {
                                i(t)
                            } catch (e) {
                                s(!1)
                            }
                        }
                    };
                return (0, x.jsxs)("div", {
                    className: o ? "active-account" : "account-selection",
                    role: "button",
                    tabIndex: 0,
                    onClick: c,
                    onKeyDown: c,
                    children: [(0, x.jsx)("div", {
                        className: "account-selection-thumbnail",
                        children: (0, x.jsx)(rr, {
                            userId: t,
                            containerClass: "avatar-card-image"
                        })
                    }), (0, x.jsxs)("div", {
                        className: "account-selection-name-container",
                        children: [(0, x.jsx)("p", {
                            className: "account-selection-displayname",
                            children: n || r
                        }), (0, x.jsx)("p", {
                            className: "account-selection-username",
                            children: r ? "@" + r : ""
                        })]
                    }), o && (0, x.jsx)("div", {
                        className: "accept-icon-image"
                    }), u && (0, x.jsx)("div", {
                        className: "spinner spinner-sm spinner-no-margin spinner-block"
                    })]
                })
            }

            function ro(e) {
                var t = e.handleAddAccount,
                    n = t5("Authentication.AccountSwitch"),
                    r = M((0, P.useState)(!1), 2),
                    i = r[0],
                    o = r[1];
                return (0, x.jsxs)("div", {
                    className: "account-selection",
                    role: "button",
                    tabIndex: 0,
                    onClick: function() {
                        o(!0), t()
                    },
                    onKeyDown: function() {
                        o(!0), t()
                    },
                    children: [(0, x.jsx)("div", {
                        className: "account-switcher-icon-add",
                        children: (0, x.jsx)("span", {
                            className: "icon-plus"
                        })
                    }), (0, x.jsx)("div", {
                        className: "account-selection-name-container",
                        children: (0, x.jsx)("p", {
                            className: "account-selection-add-account",
                            children: n("Action.AddAccount")
                        })
                    }), i && (0, x.jsx)("div", {
                        className: "spinner spinner-sm spinner-block"
                    })]
                })
            }

            function ra(e) {
                var t = e.users,
                    n = e.titleText,
                    r = e.helpText,
                    i = e.onAccountSelection,
                    o = e.handleAddAccount,
                    a = e.suppressAddAccountRow,
                    u = M((0, P.useState)(!1), 2),
                    s = u[0],
                    c = u[1],
                    l = function(e) {
                        if (!s) {
                            c(!0);
                            try {
                                i(e)
                            } catch (e) {
                                c(!1)
                            }
                        }
                    };
                return (0, x.jsxs)("div", {
                    className: "section-content account-switcher-section",
                    children: [n && (0, x.jsx)("h1", {
                        className: "account-switcher-header",
                        children: n
                    }), r && (0, x.jsx)("h2", {
                        className: "account-switcher-help-text",
                        children: r
                    }), (0, x.jsxs)("ul", {
                        className: "account-switcher-list ",
                        children: [t.map(function(e) {
                            return (0, x.jsx)("li", {
                                children: (0, x.jsx)("div", {
                                    className: "account-selection-list-item",
                                    role: "button",
                                    tabIndex: 0,
                                    children: (0, x.jsx)(ri, {
                                        userId: e.id,
                                        username: e.name,
                                        displayName: e.displayName,
                                        onAccountSelection: l,
                                        showIcon: !1
                                    })
                                })
                            }, e.id)
                        }), !(void 0 !== a && a) && (0, x.jsx)("li", {
                            className: "account-selection-list-item",
                            children: (0, x.jsx)(ro, {
                                handleAddAccount: o
                            })
                        })]
                    })]
                })
            }
            var ru = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, F._)(t)))
                            if (Array.isArray(t)) {
                                var o = t.length;
                                for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                rs = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                rc = function(e) {
                    var t = e.className;
                    return j().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: ru("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                rl = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                rf = j().forwardRef(function(e, t) {
                    var n = eh([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        u = r.className,
                        s = (r.children, el(r, ["name", "size", "className", "children"])),
                        c = M(i, 1)[0];
                    return j().createElement("span", k({
                        ref: c,
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-icon",
                        className: ru("grow-0 shrink-0 basis-auto icon", o, rl[void 0 === a ? "Medium" : a], u)
                    }, s))
                });
            rf.displayName = "Icon";
            var rh = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                rd = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                rp = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        o = el(e, ["variant", "size", "isCircular", "className"]);
                    return j().createElement("button", k({
                        type: "button",
                        className: ru("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", rs, rd[t], rh[n], r && "radius-circle", i)
                    }, o), j().createElement(rc, null), j().createElement(rf, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function rv(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function rm(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function rg() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = rm(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : rm(t[e], null)
                        }
                    }
                }
            }

            function ry() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return P.useCallback(rg.apply(void 0, q(t)), t)
            }

            function rb() {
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
                            return k({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return P.useMemo(function() {
                            return O({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var r_ = (null == (w = globalThis) ? void 0 : w.document) ? P.useLayoutEffect : function() {},
                rw = P[" useId ".trim().toString()] || function() {},
                rE = 0;

            function rx(e) {
                var t = M(P.useState(rw()), 2),
                    n = t[0],
                    r = t[1];
                return r_(function() {
                    e || r(function(e) {
                        return null != e ? e : String(rE++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function rA(e) {
                var t = P.useRef(e);
                return P.useEffect(function() {
                    t.current = e
                }), P.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(q(r)))
                    }
                }, [])
            }
            var rS = window.RadixUI["react-dismissable-layer"],
                rB = window.RadixUI["react-focus-scope"];

            function rT(e) {
                var t, n, r = (t = e, (n = P.forwardRef(function(e, t) {
                        var n = e.children,
                            r = el(e, ["children"]);
                        if (P.isValidElement(n)) {
                            var i, o, a, u, s, c = (s = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                l = function(e, t) {
                                    var n = k({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            o = t[r];
                                        /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            o.apply(void 0, q(t)), i.apply(void 0, q(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = k({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                    }(r);
                                    return k({}, e, n)
                                }(r, n.props);
                            return n.type !== P.Fragment && (l.ref = t ? rg(t, c) : c), P.cloneElement(n, l)
                        }
                        return P.Children.count(n) > 1 ? P.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = P.forwardRef(function(e, t) {
                        var n = e.children,
                            i = el(e, ["children"]),
                            o = P.Children.toArray(n),
                            a = o.find(rO);
                        if (a) {
                            var u = a.props.children,
                                s = o.map(function(e) {
                                    return e !== a ? e : P.Children.count(u) > 1 ? P.Children.only(null) : P.isValidElement(u) ? u.props.children : null
                                });
                            return (0, x.jsx)(r, H(k({}, i), {
                                ref: t,
                                children: P.isValidElement(u) ? P.cloneElement(u, void 0, s) : null
                            }))
                        }
                        return (0, x.jsx)(r, H(k({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var rN = Symbol("radix.slottable");

            function rO(e) {
                return P.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === rN
            }
            var rk = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = rT("Primitive.".concat(t)),
                        r = P.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = el(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, x.jsx)(a, H(k({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), H(k({}, e), O({}, t, r))
                }, {}),
                rC = P.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        o = el(e, ["container"]),
                        a = M(P.useState(!1), 2),
                        u = a[0],
                        s = a[1];
                    r_(function() {
                        return s(!0)
                    }, []);
                    var c = i || u && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return c ? T().createPortal((0, x.jsx)(rk.div, H(k({}, o), {
                        ref: t
                    })), c) : null
                });
            rC.displayName = "Portal";
            var rI = function(e) {
                var t, n, r, i, o, a, u, s, c, l, f, h, d, p, v, m, g, y = e.present,
                    b = e.children,
                    _ = (t = y, o = (i = M(P.useState(), 2))[0], a = i[1], u = P.useRef({}), s = P.useRef(t), c = P.useRef("none"), f = (l = M((n = t ? "mounted" : "unmounted", r = {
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
                    }, P.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], h = l[1], P.useEffect(function() {
                        var e = rL(u.current);
                        c.current = "mounted" === f ? e : "none"
                    }, [f]), r_(function() {
                        var e = u.current,
                            n = s.current;
                        if (n !== t) {
                            var r = c.current,
                                i = rL(e);
                            t ? h("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? h("UNMOUNT") : n && r !== i ? h("ANIMATION_OUT") : h("UNMOUNT"), s.current = t
                        }
                    }, [t, h]), r_(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = rL(u.current).includes(e.animationName);
                                    if (e.target === o && r && (h("ANIMATION_END"), !s.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (c.current = rL(u.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        h("ANIMATION_END")
                    }, [o, h]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(f),
                        ref: P.useCallback(function(e) {
                            e && (u.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    w = "function" == typeof b ? b({
                        present: _.isPresent
                    }) : P.Children.only(b),
                    E = ry(_.ref, (g = (m = null == (p = Object.getOwnPropertyDescriptor((d = w).props, "ref")) ? void 0 : p.get) && "isReactWarning" in m && m.isReactWarning) ? d.ref : (g = (m = null == (v = Object.getOwnPropertyDescriptor(d, "ref")) ? void 0 : v.get) && "isReactWarning" in m && m.isReactWarning) ? d.props.ref : d.props.ref || d.ref);
                return "function" == typeof b || _.isPresent ? P.cloneElement(w, {
                    ref: E
                }) : null
            };

            function rL(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            rI.displayName = "Presence";
            var rR = window.RadixUI["react-focus-guards"],
                rM = function() {
                    return (rM = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function rP(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var rj = "right-scroll-bar-position",
                rH = "width-before-scroll-bar";

            function rD(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var rU = "u" > typeof window ? P.useLayoutEffect : P.useEffect,
                rF = new WeakMap,
                rz = (void 0 === u && (u = {}), (void 0 === s && (s = function(e) {
                    return e
                }), c = [], l = !1, f = {
                    read: function() {
                        if (l) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return c.length ? c[c.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = s(e, l);
                        return c.push(t),
                            function() {
                                c = c.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (l = !0; c.length;) {
                            var t = c;
                            c = [], t.forEach(e)
                        }
                        c = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return c
                            }
                        }
                    },
                    assignMedium: function(e) {
                        l = !0;
                        var t = [];
                        if (c.length) {
                            var n = c;
                            c = [], n.forEach(e), t = c
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), c = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), c
                            }
                        }
                    }
                }).options = rM({
                    async: !0,
                    ssr: !1
                }, u), f),
                rG = function() {},
                rW = P.forwardRef(function(e, t) {
                    var n, r, i, o, a = P.useRef(null),
                        u = P.useState({
                            onScrollCapture: rG,
                            onWheelCapture: rG,
                            onTouchMoveCapture: rG
                        }),
                        s = u[0],
                        c = u[1],
                        l = e.forwardProps,
                        f = e.children,
                        h = e.className,
                        d = e.removeScrollBar,
                        p = e.enabled,
                        v = e.shards,
                        m = e.sideCar,
                        g = e.noRelative,
                        y = e.noIsolation,
                        b = e.inert,
                        _ = e.allowPinchZoom,
                        w = e.as,
                        E = e.gapMode,
                        x = rP(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        A = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return rD(t, e)
                            })
                        }, (i = (0, P.useState)(function() {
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
                        })[0]).callback = r, o = i.facade, rU(function() {
                            var e = rF.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || rD(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || rD(e, i)
                                })
                            }
                            rF.set(o, n)
                        }, [n]), o),
                        S = rM(rM({}, x), s);
                    return P.createElement(P.Fragment, null, p && P.createElement(m, {
                        sideCar: rz,
                        removeScrollBar: d,
                        shards: v,
                        noRelative: g,
                        noIsolation: y,
                        inert: b,
                        setCallbacks: c,
                        allowPinchZoom: !!_,
                        lockRef: a,
                        gapMode: E
                    }), l ? P.cloneElement(P.Children.only(f), rM(rM({}, S), {
                        ref: A
                    })) : P.createElement(void 0 === w ? "div" : w, rM({}, S, {
                        className: h,
                        ref: A
                    }), f))
                });
            rW.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, rW.classNames = {
                fullWidth: rH,
                zeroRight: rj
            };
            var rV = function(e) {
                var t = e.sideCar,
                    n = rP(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return P.createElement(r, rM({}, n))
            };
            rV.isSideCarExport = !0;
            var rK = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = E || n.nc;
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
                rX = function() {
                    var e = rK();
                    return function(t, n) {
                        P.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                rZ = function() {
                    var e = rX();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                rq = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                rY = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                r$ = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [rY(n), rY(r), rY(i)]
                },
                rJ = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return rq;
                    var t = r$(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                rQ = rZ(),
                r0 = "data-scroll-locked",
                r1 = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        u = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(u, "px ").concat(r, ";\n  }\n  body[").concat(r0, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(u, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(u, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(rj, " {\n    right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rH, " {\n    margin-right: ").concat(u, "px ").concat(r, ";\n  }\n  \n  .").concat(rj, " .").concat(rj, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(rH, " .").concat(rH, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(r0, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(u, "px;\n  }\n")
                },
                r2 = function() {
                    var e = parseInt(document.body.getAttribute(r0) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                r3 = function() {
                    P.useEffect(function() {
                        return document.body.setAttribute(r0, (r2() + 1).toString()),
                            function() {
                                var e = r2() - 1;
                                e <= 0 ? document.body.removeAttribute(r0) : document.body.setAttribute(r0, e.toString())
                            }
                    }, [])
                },
                r5 = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    r3();
                    var o = P.useMemo(function() {
                        return rJ(i)
                    }, [i]);
                    return P.createElement(rQ, {
                        styles: r1(o, !t, i, n ? "" : "!important")
                    })
                },
                r8 = !1;
            if ("u" > typeof window) try {
                var r6 = Object.defineProperty({}, "passive", {
                    get: function() {
                        return r8 = !0, !0
                    }
                });
                window.addEventListener("test", r6, r6), window.removeEventListener("test", r6, r6)
            } catch (e) {
                r8 = !1
            }
            var r4 = !!r8 && {
                    passive: !1
                },
                r7 = function(e, t) {
                    if (!(0, G._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                r9 = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, G._)(r, ShadowRoot) && (r = r.host), ie(e, r)) {
                            var i = it(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                ie = function(e, t) {
                    return "v" === e ? r7(t, "overflowY") : r7(t, "overflowX")
                },
                it = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                ir = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        u = a * r,
                        s = n.target,
                        c = t.contains(s),
                        l = !1,
                        f = u > 0,
                        h = 0,
                        d = 0;
                    do {
                        if (!s) break;
                        var p = it(e, s),
                            v = p[0],
                            m = p[1] - p[2] - a * v;
                        (v || m) && ie(e, s) && (h += m, d += v);
                        var g = s.parentNode;
                        s = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g
                    } while (!c && s !== document.body || c && (t.contains(s) || t === s));
                    return f && (i && 1 > Math.abs(h) || !i && u > h) ? l = !0 : !f && (i && 1 > Math.abs(d) || !i && -u > d) && (l = !0), l
                },
                ii = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                io = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                ia = function(e) {
                    return e && "current" in e ? e.current : e
                },
                iu = 0,
                is = [],
                ic = (h = function(e) {
                    var t = P.useRef([]),
                        n = P.useRef([0, 0]),
                        r = P.useRef(),
                        i = P.useState(iu++)[0],
                        o = P.useState(rZ)[0],
                        a = P.useRef(e);
                    P.useEffect(function() {
                        a.current = e
                    }, [e]), P.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(ia), !0).filter(Boolean);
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
                    var u = P.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = ii(e),
                                u = n.current,
                                s = "deltaX" in e ? e.deltaX : u[0] - o[0],
                                c = "deltaY" in e ? e.deltaY : u[1] - o[1],
                                l = e.target,
                                f = Math.abs(s) > Math.abs(c) ? "h" : "v";
                            if ("touches" in e && "h" === f && "range" === l.type) return !1;
                            var h = r9(f, l);
                            if (!h) return !0;
                            if (h ? i = f : (i = "v" === f ? "h" : "v", h = r9(f, l)), !h) return !1;
                            if (!r.current && "changedTouches" in e && (s || c) && (r.current = i), !i) return !0;
                            var d = r.current || i;
                            return ir(d, t, e, "h" === d ? s : c, !0)
                        }, []),
                        s = P.useCallback(function(e) {
                            if (is.length && is[is.length - 1] === o) {
                                var n = "deltaY" in e ? io(e) : ii(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(ia).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? u(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        c = P.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, G._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        l = P.useCallback(function(e) {
                            n.current = ii(e), r.current = void 0
                        }, []),
                        f = P.useCallback(function(t) {
                            c(t.type, io(t), t.target, u(t, e.lockRef.current))
                        }, []),
                        h = P.useCallback(function(t) {
                            c(t.type, ii(t), t.target, u(t, e.lockRef.current))
                        }, []);
                    P.useEffect(function() {
                        return is.push(o), e.setCallbacks({
                                onScrollCapture: f,
                                onWheelCapture: f,
                                onTouchMoveCapture: h
                            }), document.addEventListener("wheel", s, r4), document.addEventListener("touchmove", s, r4), document.addEventListener("touchstart", l, r4),
                            function() {
                                is = is.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", s, r4), document.removeEventListener("touchmove", s, r4), document.removeEventListener("touchstart", l, r4)
                            }
                    }, []);
                    var d = e.removeScrollBar,
                        p = e.inert;
                    return P.createElement(P.Fragment, null, p ? P.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, d ? P.createElement(r5, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, rz.useMedium(h), rV),
                il = P.forwardRef(function(e, t) {
                    return P.createElement(rW, rM({}, e, {
                        ref: t,
                        sideCar: ic
                    }))
                });
            il.classNames = rW.classNames;
            var ih = new WeakMap,
                id = new WeakMap,
                ip = {},
                iv = 0,
                im = function(e) {
                    return e && (e.host || im(e.parentNode))
                },
                ig = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = im(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    ip[n] || (ip[n] = new WeakMap);
                    var o = ip[n],
                        a = [],
                        u = new Set,
                        s = new Set(i),
                        c = function(e) {
                            !e || u.has(e) || (u.add(e), c(e.parentNode))
                        };
                    i.forEach(c);
                    var l = function(e) {
                        !e || s.has(e) || Array.prototype.forEach.call(e.children, function(e) {
                            if (u.has(e)) l(e);
                            else try {
                                var t = e.getAttribute(r),
                                    i = null !== t && "false" !== t,
                                    s = (ih.get(e) || 0) + 1,
                                    c = (o.get(e) || 0) + 1;
                                ih.set(e, s), o.set(e, c), a.push(e), 1 === s && i && id.set(e, !0), 1 === c && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return l(t), u.clear(), iv++,
                        function() {
                            a.forEach(function(e) {
                                var t = ih.get(e) - 1,
                                    i = o.get(e) - 1;
                                ih.set(e, t), o.set(e, i), t || (id.has(e) || e.removeAttribute(r), id.delete(e)), i || e.removeAttribute(n)
                            }), --iv || (ih = new WeakMap, ih = new WeakMap, id = new WeakMap, ip = {})
                        }
                },
                iy = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), ig(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                ib = "Dialog",
                i_ = M(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return P.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return P.useMemo(function() {
                                    return O({}, "__scope".concat(e), H(k({}, n), O({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = P.createContext(r),
                            o = n.length;
                        n = q(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                u = el(t, ["scope", "children"]),
                                s = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                                c = P.useMemo(function() {
                                    return u
                                }, Object.values(u));
                            return (0, x.jsx)(s.Provider, {
                                value: c,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var u, s = (null == a || null == (u = a[e]) ? void 0 : u[o]) || i,
                                c = P.useContext(s);
                            if (c) return c;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, rb.apply(void 0, [r].concat(q(t)))]
                }(ib), 2),
                iw = i_[0];
            i_[1];
            var iE = M(iw(ib), 2),
                ix = iE[0],
                iA = iE[1],
                iS = function(e) {
                    var t, n, r, i, o, a, u, s, c, l, f, h, d, p, v, m, g, y = e.__scopeDialog,
                        b = e.children,
                        _ = e.open,
                        w = e.defaultOpen,
                        E = e.onOpenChange,
                        A = e.modal,
                        S = P.useRef(null),
                        B = P.useRef(null),
                        T = M((c = (s = {
                            prop: _,
                            defaultProp: w,
                            onChange: E
                        }).prop, d = (h = M((n = (t = {
                            defaultProp: s.defaultProp,
                            onChange: f = void 0 === (l = s.onChange) ? function() {} : l
                        }).defaultProp, r = t.onChange, o = M(i = P.useState(n), 1)[0], a = P.useRef(o), u = rA(r), P.useEffect(function() {
                            a.current !== o && (u(o), a.current = o)
                        }, [o, a, u]), i), 2))[0], p = h[1], m = (v = void 0 !== c) ? c : d, g = rA(f), [m, P.useCallback(function(e) {
                            if (v) {
                                var t = "function" == typeof e ? e(c) : e;
                                t !== c && g(t)
                            } else p(e)
                        }, [v, c, p, g])]), 2),
                        N = T[0],
                        O = T[1];
                    return (0, x.jsx)(ix, {
                        scope: y,
                        triggerRef: S,
                        contentRef: B,
                        contentId: rx(),
                        titleId: rx(),
                        descriptionId: rx(),
                        open: void 0 !== N && N,
                        onOpenChange: O,
                        onOpenToggle: P.useCallback(function() {
                            return O(function(e) {
                                return !e
                            })
                        }, [O]),
                        modal: void 0 === A || A,
                        children: b
                    })
                };
            iS.displayName = ib;
            var iB = "DialogTrigger",
                iT = P.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = el(e, ["__scopeDialog"]),
                        i = iA(iB, n),
                        o = ry(t, i.triggerRef);
                    return (0, x.jsx)(rk.button, H(k({
                        type: "button",
                        "aria-haspopup": "dialog",
                        "aria-expanded": i.open,
                        "aria-controls": i.contentId,
                        "data-state": iX(i.open)
                    }, r), {
                        ref: o,
                        onClick: rv(e.onClick, i.onOpenToggle)
                    }))
                });
            iT.displayName = iB;
            var iN = "DialogPortal",
                iO = M(iw(iN, {
                    forceMount: void 0
                }), 2),
                ik = iO[0],
                iC = iO[1],
                iI = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = iA(iN, t);
                    return (0, x.jsx)(ik, {
                        scope: t,
                        forceMount: n,
                        children: P.Children.map(r, function(e) {
                            return (0, x.jsx)(rI, {
                                present: n || o.open,
                                children: (0, x.jsx)(rC, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            iI.displayName = iN;
            var iL = "DialogOverlay",
                iR = P.forwardRef(function(e, t) {
                    var n = iC(iL, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = el(e, ["forceMount"]),
                        a = iA(iL, e.__scopeDialog);
                    return a.modal ? (0, x.jsx)(rI, {
                        present: i || a.open,
                        children: (0, x.jsx)(iP, H(k({}, o), {
                            ref: t
                        }))
                    }) : null
                });
            iR.displayName = iL;
            var iM = rT("DialogOverlay.RemoveScroll"),
                iP = P.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = el(e, ["__scopeDialog"]),
                        i = iA(iL, n);
                    return (0, x.jsx)(il, {
                        as: iM,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, x.jsx)(rk.div, H(k({
                            "data-state": iX(i.open)
                        }, r), {
                            ref: t,
                            style: k({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                ij = "DialogContent",
                iH = P.forwardRef(function(e, t) {
                    var n = iC(ij, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = el(e, ["forceMount"]),
                        a = iA(ij, e.__scopeDialog);
                    return (0, x.jsx)(rI, {
                        present: i || a.open,
                        children: a.modal ? (0, x.jsx)(iD, H(k({}, o), {
                            ref: t
                        })) : (0, x.jsx)(iU, H(k({}, o), {
                            ref: t
                        }))
                    })
                });
            iH.displayName = ij;
            var iD = P.forwardRef(function(e, t) {
                    var n = iA(ij, e.__scopeDialog),
                        r = P.useRef(null),
                        i = ry(t, n.contentRef, r);
                    return P.useEffect(function() {
                        var e = r.current;
                        if (e) return iy(e)
                    }, []), (0, x.jsx)(iF, H(k({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: rv(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: rv(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: rv(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                iU = P.forwardRef(function(e, t) {
                    var n = iA(ij, e.__scopeDialog),
                        r = P.useRef(!1),
                        i = P.useRef(!1);
                    return (0, x.jsx)(iF, H(k({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var o, a;
                            null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var o, a, u = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(u)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                iF = P.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = el(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        u = iA(ij, n),
                        s = P.useRef(null),
                        c = ry(t, s);
                    return (0, rR.useFocusGuards)(), (0, x.jsxs)(x.Fragment, {
                        children: [(0, x.jsx)(rB.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: o,
                            children: (0, x.jsx)(rS.DismissableLayer, H(k({
                                role: "dialog",
                                id: u.contentId,
                                "aria-describedby": u.descriptionId,
                                "aria-labelledby": u.titleId,
                                "data-state": iX(u.open)
                            }, a), {
                                ref: c,
                                onDismiss: function() {
                                    return u.onOpenChange(!1)
                                }
                            }))
                        }), (0, x.jsxs)(x.Fragment, {
                            children: [(0, x.jsx)(i$, {
                                titleId: u.titleId
                            }), (0, x.jsx)(iJ, {
                                contentRef: s,
                                descriptionId: u.descriptionId
                            })]
                        })]
                    })
                }),
                iz = "DialogTitle",
                iG = P.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = el(e, ["__scopeDialog"]),
                        i = iA(iz, n);
                    return (0, x.jsx)(rk.h2, H(k({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            iG.displayName = iz;
            var iW = "DialogDescription";
            P.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = el(e, ["__scopeDialog"]),
                    i = iA(iW, n);
                return (0, x.jsx)(rk.p, H(k({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = iW;
            var iV = "DialogClose",
                iK = P.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = el(e, ["__scopeDialog"]),
                        i = iA(iV, n);
                    return (0, x.jsx)(rk.button, H(k({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: rv(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function iX(e) {
                return e ? "open" : "closed"
            }
            iK.displayName = iV;
            var iZ = "DialogTitleWarning",
                iq = M((d = {
                    contentName: ij,
                    titleName: iz,
                    docsSlug: "dialog"
                }, p = P.createContext(d), (v = function(e) {
                    var t = e.children,
                        n = el(e, ["children"]),
                        r = P.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, x.jsx)(p.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = iZ + "Provider", [v, function(e) {
                    var t = P.useContext(p);
                    if (t) return t;
                    if (void 0 !== d) return d;
                    throw Error("`".concat(e, "` must be used within `").concat(iZ, "`"))
                }]), 2),
                iY = (iq[0], iq[1]),
                i$ = function(e) {
                    var t = e.titleId,
                        n = iY(iZ),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return P.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                iJ = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = iY("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return P.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                iQ = Symbol("radix.slottable");

            function i0(e) {
                return P.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === iQ
            }
            var i1 = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, o, a, u = (n = i = "Primitive.".concat(t), (r = P.forwardRef(function(e, t) {
                            var n = e.children,
                                r = el(e, ["children"]);
                            if (P.isValidElement(n)) {
                                var i, o, a, u, s, c = (s = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    l = function(e, t) {
                                        var n = k({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                o = t[r];
                                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = o.apply(void 0, q(t));
                                                return i.apply(void 0, q(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = k({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                        }(r);
                                        return k({}, e, n)
                                    }(r, n.props);
                                return n.type !== P.Fragment && (l.ref = t ? rg(t, c) : c), P.cloneElement(n, l)
                            }
                            return P.Children.count(n) > 1 ? P.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), o = r, (a = P.forwardRef(function(e, t) {
                            var n = e.children,
                                r = el(e, ["children"]),
                                i = P.Children.toArray(n),
                                a = i.find(i0);
                            if (a) {
                                var u = a.props.children,
                                    s = i.map(function(e) {
                                        return e !== a ? e : P.Children.count(u) > 1 ? P.Children.only(null) : P.isValidElement(u) ? u.props.children : null
                                    });
                                return (0, x.jsx)(o, H(k({}, r), {
                                    ref: t,
                                    children: P.isValidElement(u) ? P.cloneElement(u, void 0, s) : null
                                }))
                            }
                            return (0, x.jsx)(o, H(k({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), a),
                        s = P.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = el(e, ["asChild"]),
                                o = r ? u : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, x.jsx)(o, H(k({}, i), {
                                ref: n
                            }))
                        });
                    return s.displayName = "Primitive.".concat(t), H(k({}, e), O({}, t, s))
                }, {}),
                i2 = Object.freeze({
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
                i3 = P.forwardRef(function(e, t) {
                    return (0, x.jsx)(i1.span, H(k({}, e), {
                        ref: t,
                        style: k({}, i2, e.style)
                    }))
                });
            i3.displayName = "VisuallyHidden";
            var i5 = (0, P.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                i8 = function() {
                    var e = (0, P.useContext)(i5);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                i6 = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                i4 = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                i7 = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                i9 = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        o = e.type,
                        a = void 0 === o ? "Default" : o,
                        u = e.isModal,
                        s = e.hasCloseAffordance,
                        c = e.closeLabel,
                        l = e.hasMarginTop,
                        f = void 0 === l || l,
                        h = e.hasMarginBottom,
                        d = void 0 === h || h,
                        p = e.hasDescription,
                        v = void 0 !== p && p,
                        m = e.experimentalDisablePointerEventsStylingOnBody,
                        g = void 0 !== m && m,
                        y = (0, P.useMemo)(function() {
                            return {
                                size: i,
                                isModal: u,
                                type: a,
                                hasCloseAffordance: s,
                                closeLabel: c,
                                hasMarginTop: f,
                                hasMarginBottom: d,
                                hasDescription: v
                            }
                        }, [i, u, a, s, c, f, d, v]);
                    return (0, P.useEffect)(function() {
                        g && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [g, t]), j().createElement(i5.Provider, {
                        value: y
                    }, j().createElement(iS, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            i9.displayName = "Dialog";
            var oe = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    o = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    u = el(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    s = i8(),
                    c = s.size,
                    l = s.isModal,
                    f = s.hasCloseAffordance,
                    h = s.closeLabel,
                    d = s.hasDescription,
                    p = ru("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", l && "bg-common-backdrop", i),
                    v = ru("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return j().createElement(iI, null, j().createElement(iR, {
                    className: p,
                    style: o
                }, j().createElement(iH, k({
                    className: v,
                    "data-size": c,
                    style: r,
                    onOpenAutoFocus: a
                }, !d && {
                    "aria-describedby": void 0
                }, u), f && j().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, j().createElement(iK, {
                    asChild: !0
                }, j().createElement(rp, {
                    variant: "OverMedia",
                    size: c,
                    isCircular: !0,
                    "aria-label": h
                }))), t)))
            };
            oe.displayName = "DialogContent";
            var ot = function(e) {
                var t = e.children,
                    n = e.className,
                    r = el(e, ["children", "className"]),
                    i = i8(),
                    o = i.size,
                    a = i.hasMarginTop,
                    u = i.hasMarginBottom,
                    s = ru(i6[o], a && i4[o], u && i7[o], n);
                return j().createElement("div", k({
                    className: s
                }, r), t)
            };
            ot.displayName = "DialogBody";
            var on = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = el(e, ["children", "className", "hidden"]),
                    o = j().createElement(iG, k({
                        className: n
                    }, i), t);
                return r ? j().createElement(i3, null, o) : o
            };
            on.displayName = "DialogTitle";
            var or = function(e) {
                var t = e.children,
                    n = e.className,
                    r = el(e, ["children", "className"]),
                    i = i8().size,
                    o = ru(i6[i], i7[i], n);
                return j().createElement("div", k({
                    className: o
                }, r), t)
            };
            or.displayName = "DialogFooter";
            var oi = "opacity-[0.5]",
                oo = function(e) {
                    var t = e.width,
                        n = e.height;
                    return j().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, j().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                oa = Symbol.for("react.lazy"),
                ou = P[" use ".trim().toString()];

            function os(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, F._)(e)) === "object" && "$$typeof" in e && e.$$typeof === oa && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, F._)(t)) === "object" && null !== t && "then" in t
            }
            var oc = ((i = P.forwardRef(function(e, t) {
                    var n = e.children,
                        r = el(e, ["children"]);
                    if (os(n) && "function" == typeof ou && (n = ou(n._payload)), P.isValidElement(n)) {
                        var i, o, a, u, s, c = (s = (u = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in u && u.isReactWarning) ? i.ref : (s = (u = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in u && u.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            l = function(e, t) {
                                var n = k({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        o = t[r];
                                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = o.apply(void 0, q(t));
                                        return i.apply(void 0, q(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = k({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                }(r);
                                return k({}, e, n)
                            }(r, n.props);
                        return n.type !== P.Fragment && (l.ref = t ? rg(t, c) : c), P.cloneElement(n, l)
                    }
                    return P.Children.count(n) > 1 ? P.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), m = i, (g = P.forwardRef(function(e, t) {
                    var n = e.children,
                        r = el(e, ["children"]);
                    os(n) && "function" == typeof ou && (n = ou(n._payload));
                    var i = P.Children.toArray(n),
                        o = i.find(of);
                    if (o) {
                        var a = o.props.children,
                            u = i.map(function(e) {
                                return e !== o ? e : P.Children.count(a) > 1 ? P.Children.only(null) : P.isValidElement(a) ? a.props.children : null
                            });
                        return (0, x.jsx)(m, H(k({}, r), {
                            ref: t,
                            children: P.isValidElement(a) ? P.cloneElement(a, void 0, u) : null
                        }))
                    }
                    return (0, x.jsx)(m, H(k({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), g),
                ol = Symbol("radix.slottable");

            function of(e) {
                return P.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === ol
            }
            var oh = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                od = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                op = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                ov = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                om = (0, P.forwardRef)(function(e, t) {
                    var n = eh([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        u = r.style,
                        s = r.isDisabled,
                        c = void 0 !== s && s,
                        l = r.isLoading,
                        f = void 0 !== l && l,
                        h = r.icon,
                        d = r.size,
                        p = void 0 === d ? "Large" : d,
                        v = r.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        g = r.asChild,
                        y = el(r, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        b = M(i, 1)[0],
                        _ = ru("foundation-web-button", c ? oi : [rs, "cursor-pointer"], "relative flex items-center justify-center stroke-none padding-y-none select-none", od[p], c ? ov[m] : op[m], a),
                        w = k({
                            textDecoration: "none"
                        }, u),
                        E = function(e) {
                            return j().createElement(j().Fragment, null, j().createElement(rc, null), f && j().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, j().createElement(oo, {
                                width: oh[p],
                                height: oh[p]
                            })), j().createElement("span", {
                                className: ru("flex items-center min-width-0", "Large" === p || "Medium" === p ? "gap-small" : "gap-xsmall", f && "invisible")
                            }, h && j().createElement(rf, {
                                name: h,
                                size: p
                            }), j().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        y.as;
                        var x = el(y, ["as"]),
                            A = j().Children.only(o);
                        return j().createElement(oc, H(k({
                            ref: b
                        }, x), {
                            className: _,
                            style: w,
                            "aria-disabled": c || void 0
                        }), j().cloneElement(A, {}, E(A.props.children)))
                    }
                    if ("a" === y.as) {
                        y.as;
                        var S = y.href,
                            B = el(y, ["as", "href"]);
                        return j().createElement("a", H(k({
                            ref: b
                        }, B), {
                            "aria-disabled": c,
                            href: c ? void 0 : S,
                            className: _,
                            style: w
                        }), E(o))
                    }
                    y.as;
                    var T = el(y, ["as"]);
                    return j().createElement("button", H(k({
                        ref: b,
                        type: "button"
                    }, T), {
                        disabled: c,
                        className: _,
                        style: w
                    }), E(o))
                }),
                og = function(e) {
                    var t = e.origin,
                        n = e.localizedTitleText,
                        r = e.localizedBodyText,
                        i = e.primaryButtonCallback,
                        o = e.localizedPrimaryButtonText,
                        a = e.secondaryButtonCallback,
                        u = e.localizedSecondaryButtonText,
                        s = e.isTextLeftAligned;
                    (0, P.useEffect)(function() {
                        nJ(t)
                    }, [t]);
                    var c = !!(o && i),
                        l = !!(u && a);
                    return (0, x.jsxs)(P.Fragment, {
                        children: [(0, x.jsxs)(ot, {
                            className: void 0 !== s && s ? "flex flex-col gap-xsmall" : "flex flex-col gap-xsmall text-align-x-center",
                            children: [(0, x.jsx)(on, {
                                className: "text-heading-small content-emphasis",
                                children: n
                            }), (0, x.jsx)("p", {
                                className: "text-body-medium content-default",
                                children: r
                            })]
                        }), (c || l) && (0, x.jsxs)(or, {
                            className: "flex flex-col gap-small padding-top-medium",
                            children: [c && (0, x.jsx)(om, {
                                id: "account-switch-primary-button",
                                variant: "Emphasis",
                                size: "Medium",
                                onClick: function() {
                                    nQ(t, np), i && i()
                                },
                                children: o
                            }), l && (0, x.jsx)(om, {
                                id: "account-switch-secondary-button",
                                variant: "Standard",
                                size: "Medium",
                                onClick: function() {
                                    nQ(t, nv), a && a()
                                },
                                children: u
                            })]
                        })]
                    })
                },
                oy = {
                    invalidSession: "Description.StaleSessionSignInAgain",
                    switchError: "Description.SomethingWentWrongSignInAgain",
                    requestFailed: "Description.SomethingWentWrongSignInAgain"
                },
                ob = function(e) {
                    var t = e.failure,
                        n = e.onClose,
                        r = e.onSignIn,
                        i = t5("Authentication.AccountSwitch");
                    return (0, x.jsx)(i9, {
                        open: !0,
                        isModal: !0,
                        size: "Small",
                        type: "Default",
                        hasCloseAffordance: !1,
                        onOpenChange: function(e) {
                            e || n()
                        },
                        children: (0, x.jsx)(oe, {
                            children: (0, x.jsx)(og, {
                                origin: nw,
                                isTextLeftAligned: !0,
                                localizedTitleText: i("Header.CantSwitchAccountsSentenceCase"),
                                localizedBodyText: i(oy[t.reason]),
                                localizedPrimaryButtonText: i("Action.SignIn"),
                                primaryButtonCallback: function() {
                                    n(), r()
                                }
                            })
                        })
                    })
                },
                o_ = {
                    Large: "size-1200",
                    Medium: "size-1000",
                    Small: "size-800",
                    XSmall: "size-600"
                },
                ow = {
                    XSmall: "size-400",
                    Small: "size-500",
                    Medium: "size-600",
                    Large: "size-700"
                },
                oE = {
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
                ox = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-alert",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                oA = {
                    Emphasis: "bg-action-standard",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-0"
                },
                oS = {
                    Emphasis: "bg-action-emphasis",
                    Standard: "bg-action-standard",
                    Alert: "bg-action-standard",
                    Utility: "bg-shift-300",
                    OverMedia: "bg-over-media-0"
                },
                oB = {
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
                oT = {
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
                oN = (0, P.forwardRef)(function(e, t) {
                    var n, r = eh([e, t]),
                        i = r[0],
                        o = r.slice(1),
                        a = i.className,
                        u = i.icon,
                        s = i.ariaLabel,
                        c = i.isDisabled,
                        l = void 0 !== c && c,
                        f = i.isCircular,
                        h = i.isSelected,
                        d = i.size,
                        p = void 0 === d ? "Large" : d,
                        v = i.variant,
                        m = void 0 === v ? "Emphasis" : v,
                        g = i.iconColor,
                        y = void 0 === g ? "Default" : g,
                        b = i.asChild,
                        _ = i.children,
                        w = el(i, ["className", "icon", "ariaLabel", "isDisabled", "isCircular", "isSelected", "size", "variant", "iconColor", "asChild", "children"]),
                        E = M(o, 1)[0];
                    n = l ? oA[m] : void 0 !== h && h ? oS[m] : ox[m];
                    var x = ru("foundation-web-icon-button", l ? oi : [rs, "cursor-pointer"], "relative flex items-center justify-center padding-none stroke-none select-none", o_[p], oE[p][void 0 !== f && f ? "circular" : "square"], n, a),
                        A = j().createElement(j().Fragment, null, j().createElement(rc, null), j().createElement("span", {
                            className: ru("icon", u, ow[p], l ? oT[y][m] : oB[y][m])
                        }));
                    if (b) {
                        w.as;
                        var S = el(w, ["as"]),
                            B = j().Children.only(_);
                        return j().createElement(oc, H(k({
                            ref: E
                        }, S), {
                            className: x,
                            "aria-label": s,
                            "aria-disabled": l || void 0
                        }), j().cloneElement(B, {}, A))
                    }
                    if ("a" === w.as) {
                        w.as;
                        var T = w.href,
                            N = el(w, ["as", "href"]);
                        return j().createElement("a", H(k({
                            ref: E
                        }, N), {
                            "aria-label": s,
                            "aria-disabled": l,
                            href: l ? void 0 : T,
                            className: x
                        }), A)
                    }
                    w.as;
                    var O = el(w, ["as"]);
                    return j().createElement("button", H(k({
                        ref: E,
                        type: "button"
                    }, O), {
                        "aria-label": s,
                        disabled: l,
                        className: x
                    }), A)
                }),
                oO = function(e) {
                    var t = e.type,
                        n = e.sideSheetSide,
                        r = e.isSideSheetFlush,
                        i = e.centerSheetSize,
                        o = e.children,
                        a = e.overlayClassName,
                        u = e.contentClassName,
                        s = e.onOpenAutoFocus,
                        c = e.onCloseAutoFocus,
                        l = e.onPointerDownOutside,
                        f = e.onEscapeKeyDown,
                        h = e.onInteractOutside;
                    return j().createElement(iI, null, j().createElement(iR, {
                        "data-testid": "fui-base-sheet-overlay",
                        "data-type": t,
                        "data-side": "sideSheet" === t ? void 0 === n ? "right" : n : void 0,
                        "data-flush": "sideSheet" === t ? void 0 !== r && r : void 0,
                        "data-size": "centerSheet" === t ? void 0 === i ? "Medium" : i : void 0,
                        className: ru("fui-base-sheet-overlay", "foundation-web-portal-zindex fixed inset-[0] flex", a)
                    }, j().createElement(iH, {
                        "data-testid": "fui-base-sheet-content",
                        className: ru("fui-base-sheet-content relative bg-surface-100 stroke-muted stroke-standard shadow-transient-high", "flex flex-col clip", u),
                        onOpenAutoFocus: s,
                        onCloseAutoFocus: c,
                        onPointerDownOutside: l,
                        onEscapeKeyDown: f,
                        onInteractOutside: h
                    }, o)))
                },
                ok = function(e) {
                    return ("function" != typeof e.checkVisibility || e.checkVisibility()) && !("disabled" in e && e.disabled || "true" === e.getAttribute("aria-disabled"))
                },
                oC = function(e) {
                    (0, G._)(e, HTMLInputElement) && "function" == typeof e.select && e.select()
                },
                oI = function(e) {
                    var t = e.currentTarget;
                    if (t) {
                        var n = t.querySelectorAll("[data-autofocus-priority]");
                        if (0 !== n.length) {
                            var r = [];
                            n.forEach(function(e) {
                                var t = parseInt(e.getAttribute("data-autofocus-priority") || "", 10);
                                !Number.isNaN(t) && (0, G._)(e, HTMLElement) && r.push({
                                    element: e,
                                    priority: t
                                })
                            }), r.sort(function(e, t) {
                                return e.priority - t.priority
                            });
                            var i = r.find(function(e) {
                                return ok(e.element)
                            });
                            if (i) {
                                e.preventDefault();
                                var o = document.activeElement === i.element;
                                i.element.focus(), o || oC(i.element)
                            }
                        }
                    }
                };
            n(977);
            var oL = "u" > typeof window ? P.useLayoutEffect : P.useEffect,
                oR = "u" < typeof window;

            function oM(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = t.defaultValue,
                    r = void 0 !== n && n,
                    i = t.initializeWithValue,
                    o = void 0 === i || i,
                    a = function(e) {
                        return oR ? r : window.matchMedia(e).matches
                    },
                    u = M((0, P.useState)(function() {
                        return o ? a(e) : r
                    }), 2),
                    s = u[0],
                    c = u[1];

                function l() {
                    c(a(e))
                }
                return oL(function() {
                    var t = window.matchMedia(e);
                    return l(), t.addListener ? t.addListener(l) : t.addEventListener("change", l),
                        function() {
                            t.removeListener ? t.removeListener(l) : t.removeEventListener("change", l)
                        }
                }, [e]), s
            }
            var oP = (0, P.createContext)(null),
                oj = function() {
                    var e = (0, P.useContext)(oP);
                    if (!e) throw Error("Sheet components must be used within a Sheet");
                    return e
                },
                oH = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.defaultOpen,
                        i = e.children;
                    return j().createElement(iS, {
                        open: t,
                        onOpenChange: n,
                        defaultOpen: r,
                        modal: !0
                    }, i)
                },
                oD = function(e) {
                    var t, n = e.children,
                        r = e.centerSheetSize,
                        i = void 0 === r ? "Medium" : r,
                        o = e.largeScreenVariant,
                        a = void 0 === o ? "center" : o,
                        u = e.closeLabel,
                        s = e.className,
                        c = e.mobilePortraitClassName,
                        l = e.mobileLandscapeClassName,
                        f = e.largeScreenClassName,
                        h = e.onOpenAutoFocus,
                        d = e.onCloseAutoFocus,
                        p = e.onPointerDownOutside,
                        v = e.onEscapeKeyDown,
                        m = e.onInteractOutside,
                        g = oM("(orientation: portrait) and (max-width: 600px)"),
                        y = oM("(orientation: landscape) and (max-height: 600px)");
                    t = g ? "bottomSheet" : y || "side" === a ? "sideSheet" : "centerSheet";
                    var b = (0, P.useMemo)(function() {
                            return {
                                centerSheetSize: i,
                                largeScreenVariant: a,
                                closeLabel: u,
                                isPortraitMobile: g,
                                isLandscapeMobile: y,
                                type: t
                            }
                        }, [i, a, u, g, y, t]),
                        _ = ru(s, g && c, y && l, !g && !y && f);
                    return j().createElement(oP.Provider, {
                        value: b
                    }, j().createElement(oO, {
                        type: t,
                        sideSheetSide: "right",
                        isSideSheetFlush: y,
                        centerSheetSize: i,
                        contentClassName: _,
                        onOpenAutoFocus: null != h ? h : oI,
                        onCloseAutoFocus: d,
                        onPointerDownOutside: p,
                        onEscapeKeyDown: v,
                        onInteractOutside: m
                    }, n))
                },
                oU = (0, P.forwardRef)(function(e, t) {
                    var n = eh([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.children,
                        a = r.className,
                        u = r.hasPaddingX,
                        s = el(r, ["children", "className", "hasPaddingX"]),
                        c = M(i, 1)[0],
                        l = oj().type;
                    return j().createElement("div", k({
                        ref: c,
                        className: ru("scroll-y", (void 0 === u || u) && "padding-x-xlarge", "sideSheet" === l ? "grow-1" : "", a)
                    }, s), o)
                });
            oU.displayName = "SheetBody";
            var oF = function(e) {
                    var t = e.className,
                        n = e.children,
                        r = e.navigation,
                        i = e.utilities,
                        o = e.visuallyHideTitleText,
                        a = oj().closeLabel,
                        u = j().createElement(iG, {
                            className: "text-heading-small margin-none"
                        }, n);
                    return j().createElement("div", {
                        className: ru(t, r ? "padding-left-medium" : "padding-left-xlarge", "padding-right-small padding-y-small", "flex items-center justify-between")
                    }, j().createElement("div", {
                        className: ru("flex items-center", r && "gap-xsmall")
                    }, r, o ? j().createElement(i3, null, u) : u), j().createElement("div", {
                        className: ru("flex items-center", i && "gap-xxsmall")
                    }, i, j().createElement("div", {
                        className: "fui-sheet-close-affordance-container"
                    }, j().createElement(iK, {
                        asChild: !0
                    }, j().createElement(oN, {
                        variant: "Utility",
                        size: "Medium",
                        icon: "icon-regular-x",
                        ariaLabel: a || "",
                        "data-autofocus-priority": "1000"
                    })))))
                },
                oz = function(e) {
                    return j().createElement(iT, k({
                        asChild: !0
                    }, e))
                },
                oG = (0, P.createContext)(null),
                oW = {
                    XSmall: "text-body-small",
                    Small: "text-body-small",
                    Medium: "text-body-medium",
                    Large: "text-body-medium"
                },
                oV = {
                    XSmall: "text-title-small",
                    Small: "text-title-medium",
                    Medium: "text-title-medium",
                    Large: "text-title-large"
                },
                oK = {
                    XSmall: "text-body-small",
                    Small: "text-body-medium",
                    Medium: "text-body-medium",
                    Large: "text-body-large"
                },
                oX = (0, P.forwardRef)(function(e, t) {
                    var n = e.isContained,
                        r = e.size,
                        i = e.divider,
                        o = e.alignment,
                        a = e.title,
                        u = e.isTitleBold,
                        s = e.text,
                        c = e.isMultiline,
                        l = e.metadata,
                        f = e.description,
                        h = e.leading,
                        d = e.trailing,
                        p = e.onSelect,
                        v = e.className,
                        m = void 0 === l && void 0 === f && void 0 === o && void 0 === r;
                    if ((void 0 !== s || void 0 !== c) && !m) throw Error('ListItem: Cannot use deprecated "text" or "isMultiline" props with "metadata", "description", "alignment", or "size".');
                    var g = null != r ? r : "Large",
                        y = void 0 !== p,
                        b = y ? "button" : "div",
                        _ = !!m && c,
                        w = "Top" === o ? "justify-start" : "justify-center";
                    _ && (w = "justify-start");
                    var E = j().createElement(b, k({
                            className: ru("bg-none width-full flex gap-medium stroke-none foundation-web-list-item padding-y-none", n ? "padding-x-medium" : "padding-x-xlarge", "Full" === i && "foundation-web-list-item-bottom-divider", y && "relative clip group/interactable focus-visible:outline-focus disabled:outline-none", y && "cursor-pointer", v)
                        }, y && {
                            onClick: function() {
                                return p()
                            }
                        }), y && j().createElement(rc, null), h && j().createElement("div", {
                            className: ru("flex flex-col padding-y-large", w)
                        }, h), j().createElement("div", {
                            className: "flex fill clip-x padding-y-large gap-x-medium relative "
                        }, j().createElement("div", {
                            className: ru("flex flex-col fill clip-x justify-center", _ && "gap-xsmall")
                        }, a && j().createElement("div", {
                            className: ru("content-emphasis text-align-x-start", void 0 === u || u ? oV[g] : oK[g])
                        }, a), m && s && j().createElement("div", {
                            className: ru("content-default text-align-x-start", oW[g], !c && "text-truncate-split text-no-wrap")
                        }, s), !m && l && j().createElement("div", {
                            className: ru("content-default text-align-x-start text-truncate-split text-no-wrap", oW[g])
                        }, l), !m && f && j().createElement("div", {
                            className: ru("content-default text-align-x-start padding-top-xsmall", oW[g])
                        }, f)), d && j().createElement("div", {
                            className: ru("flex flex-col", w)
                        }, d), "Inset" === i && j().createElement("div", {
                            className: "foundation-web-list-item-inset-divider"
                        }))),
                        x = (0, P.useMemo)(function() {
                            return {
                                size: g
                            }
                        }, [g]);
                    return j().createElement("li", {
                        ref: t,
                        style: {
                            listStyle: "none"
                        }
                    }, j().createElement(oG.Provider, {
                        value: x
                    }, E))
                });
            oX.displayName = "ListItem";
            var oZ = (0, P.forwardRef)(function(e, t) {
                var n = eh([e, t]),
                    r = n[0],
                    i = n.slice(1),
                    o = r.children,
                    a = r.className,
                    u = r.as,
                    s = el(r, ["children", "className", "as"]),
                    c = M(i, 1)[0];
                return j().createElement(void 0 === u ? "ul" : u, k({
                    ref: c,
                    className: ru("foundation-web-list", a)
                }, s), o)
            });
            oZ.displayName = "List";
            var oq = {
                    Small: {
                        dimension: 16,
                        strokeWidth: 2,
                        textClass: "text-caption-small"
                    },
                    Medium: {
                        dimension: 32,
                        strokeWidth: 3,
                        textClass: "text-caption-small",
                        valueContainerSize: 36
                    },
                    Large: {
                        dimension: 48,
                        strokeWidth: 4,
                        textClass: "text-caption-medium",
                        valueContainerSize: 52
                    }
                },
                oY = j().forwardRef(function(e, t) {
                    var n = eh([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.size,
                        u = void 0 === a ? "Large" : a,
                        s = r.variant,
                        c = r.value,
                        l = r.showValue,
                        f = void 0 !== l && l,
                        h = r.ariaLabel,
                        d = el(r, ["className", "size", "variant", "value", "showValue", "ariaLabel"]),
                        p = M(i, 1)[0],
                        v = oq[u],
                        m = v.dimension,
                        g = v.strokeWidth,
                        y = v.textClass,
                        b = v.valueContainerSize,
                        _ = (m - g) / 2,
                        w = 2 * Math.PI * _,
                        E = m / 2,
                        x = Math.min(100, Math.max(0, void 0 === c ? 0 : c)),
                        A = f && void 0 !== b ? b : m,
                        S = "Determinate" === (void 0 === s ? "Determinate" : s);
                    return j().createElement("div", k({
                        ref: p,
                        className: ru("foundation-web-progress-circle inline-flex items-center justify-center", o),
                        role: "progressbar",
                        "aria-label": h,
                        "aria-valuemin": S ? 0 : void 0,
                        "aria-valuemax": S ? 100 : void 0,
                        "aria-valuenow": S ? x : void 0,
                        style: {
                            width: A,
                            height: A
                        }
                    }, d), j().createElement("svg", {
                        width: m,
                        height: m,
                        viewBox: "0 0 ".concat(m, " ").concat(m),
                        className: "relative"
                    }, j().createElement("circle", {
                        cx: E,
                        cy: E,
                        r: _,
                        fill: "none",
                        strokeWidth: g,
                        style: {
                            stroke: "var(--color-shift-200)"
                        }
                    }), j().createElement("circle", {
                        cx: E,
                        cy: E,
                        r: _,
                        fill: "none",
                        strokeWidth: g,
                        strokeDasharray: S ? w : "".concat(.75 * w, " ").concat(.25 * w),
                        strokeDashoffset: S ? w * (1 - x / 100) : 0,
                        strokeLinecap: "round",
                        className: ru(!S && "foundation-web-progress-circle-indeterminate"),
                        style: S ? {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transform: "rotate(-90deg)",
                            transformOrigin: "50% 50%",
                            transition: "stroke-dashoffset 0.3s ease-out"
                        } : {
                            stroke: "var(--fui-future-alpha-color-system-progress)",
                            transformOrigin: "50% 50%"
                        }
                    })), S && f && "Large" === u && j().createElement("div", {
                        className: ru("absolute content-emphasis flex items-center justify-center", y),
                        "aria-hidden": "true"
                    }, j().createElement("span", null, Math.round(x)), j().createElement("span", null, "%")))
                });
            oY.displayName = "ProgressCircle";
            var o$ = {
                    Neutral: "bg-shift-200",
                    Standard: "bg-shift-200",
                    Contrast: "bg-system-contrast",
                    Emphasis: "bg-system-emphasis",
                    Success: "bg-[rgb(from_var(--color-system-success)_r_g_b_/_0.2)]",
                    Warning: "bg-[rgb(from_var(--color-system-warning)_r_g_b_/_0.2)]",
                    Alert: "bg-[rgb(from_var(--color-system-alert)_r_g_b_/_0.2)]",
                    OverMediaLight: "bg-[var(--light-mode-over-media-0)]",
                    OverMedia: "bg-over-media-0"
                },
                oJ = {
                    Neutral: "content-emphasis",
                    Standard: "content-emphasis",
                    Contrast: "content-inverse-emphasis",
                    Emphasis: "content-[var(--dark-mode-content-emphasis)]",
                    Success: "content-emphasis",
                    Warning: "content-emphasis",
                    Alert: "content-emphasis",
                    OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
                    OverMedia: "content-emphasis"
                },
                oQ = {
                    Neutral: "content-emphasis",
                    Standard: "content-emphasis",
                    Contrast: "content-inverse-emphasis",
                    Emphasis: "content-[var(--dark-mode-content-emphasis)]",
                    Success: "content-system-success",
                    Warning: "content-system-warning",
                    Alert: "content-system-alert",
                    OverMediaLight: "content-[var(--light-mode-content-emphasis)]",
                    OverMedia: "content-emphasis"
                },
                o0 = {
                    Neutral: "stroke-none",
                    Standard: "stroke-none",
                    Contrast: "stroke-none",
                    Emphasis: "stroke-none",
                    Success: "stroke-none",
                    Warning: "stroke-none",
                    Alert: "stroke-none",
                    OverMediaLight: "stroke-none",
                    OverMedia: "stroke-none"
                },
                o1 = {
                    Small: "height-600",
                    XSmall: "height-400"
                },
                o2 = {
                    Small: "padding-x-small",
                    XSmall: "padding-x-xsmall"
                },
                o3 = {
                    Small: "width-600",
                    XSmall: "width-400"
                },
                o5 = {
                    Small: "text-label-small",
                    XSmall: "text-caption-small"
                },
                o8 = {
                    Small: "padding-y-xsmall",
                    XSmall: "padding-y-none"
                },
                o6 = {
                    Small: "XSmall",
                    XSmall: "XSmall"
                },
                o4 = {
                    Pill: "radius-circle",
                    Box: "radius-small"
                },
                o7 = j().forwardRef(function(e, t) {
                    var n = eh([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.label,
                        u = r.variant,
                        s = void 0 === u ? "Standard" : u,
                        c = r.icon,
                        l = r.iconPosition,
                        f = void 0 === l ? "Leading" : l,
                        h = r.size,
                        d = void 0 === h ? "Small" : h,
                        p = r.shape,
                        v = el(r, ["className", "label", "variant", "icon", "iconPosition", "size", "shape"]),
                        m = M(i, 1)[0],
                        g = c && !a,
                        y = "padding-x-xxsmall";
                    c && (y = "Leading" === f ? "padding-right-xxsmall" : "padding-left-xxsmall");
                    var b = c && j().createElement(rf, {
                        name: c,
                        size: o6[d],
                        className: oQ[s]
                    });
                    return j().createElement("div", H(k({
                        ref: m
                    }, v), {
                        className: ru("foundation-web-badge flex items-center select-none gap-[var(--size-150)]", o4[void 0 === p ? "Pill" : p], o1[d], g ? [o3[d], "justify-center"] : ["width-[fit-content]", o2[d]], o$[s], oJ[s], o0[s], o)
                    }), "Leading" === f && b, a && j().createElement("span", {
                        className: ru("text-no-wrap text-truncate-split", o5[d], o8[d], y, oJ[s])
                    }, a), "Trailing" === f && b)
                });
            o7.displayName = "Badge";
            var o9 = function(e) {
                var t = e.user,
                    n = el(e, ["user"]);
                return (0, P.createElement)(oX, H(k({}, n), {
                    key: t.id,
                    size: "Medium",
                    divider: "None",
                    isContained: !1,
                    title: t.displayName || t.name,
                    metadata: t.name ? "@".concat(t.name) : "",
                    leading: (0, x.jsx)(rr, {
                        userId: t.id,
                        altName: "",
                        containerClass: "!size-1000 grow-0 shrink-0 basis-auto radius-circle clip"
                    })
                }))
            };

            function ae(e) {
                var t = e.users,
                    n = e.pending,
                    r = e.currentUser,
                    i = e.loggedOutUser,
                    o = e.onSwitchAccount,
                    a = e.onSignIn,
                    u = t5("Authentication.AccountSwitch"),
                    s = t5("Authentication.AccountPicker");
                return (0, x.jsxs)(oZ, {
                    children: [r && (0, x.jsx)(o9, {
                        user: r,
                        trailing: (0, x.jsx)(rf, {
                            className: "content-emphasis",
                            name: "icon-filled-circle-check",
                            size: "Large"
                        }),
                        onSelect: e1.noop,
                        "aria-current": "true"
                    }, r.id), t.filter(function(e) {
                        return e.id !== (null == r ? void 0 : r.id) && e.id !== (null == i ? void 0 : i.id)
                    }).map(function(e) {
                        return (0, x.jsx)(o9, {
                            user: e,
                            trailing: (null == n ? void 0 : n.type) === "switching" && n.userId === e.id ? (0, x.jsx)(oY, {
                                ariaLabel: u(n_),
                                size: "Small",
                                variant: "Indeterminate"
                            }) : void 0,
                            onSelect: null == n ? function() {
                                o(e.id)
                            } : e1.noop
                        }, e.id)
                    }), i && i.id !== (null == r ? void 0 : r.id) && (0, x.jsx)(o9, {
                        user: i,
                        trailing: (0, x.jsx)(o7, {
                            label: s("Label.SignedOut"),
                            variant: "Neutral",
                            shape: "Box"
                        }),
                        onSelect: null == n ? a : e1.noop
                    })]
                })
            }

            function at(e) {
                var t = e.pending,
                    n = e.onClick,
                    r = t5("Authentication.AccountSwitch");
                return (0, x.jsx)(om, {
                    size: "Medium",
                    variant: "Standard",
                    className: "width-full",
                    isDisabled: null != t,
                    isLoading: (null == t ? void 0 : t.type) === "adding",
                    onClick: n,
                    children: r("Action.AddAnAccount")
                })
            }

            function an(e) {
                var t = e.open,
                    n = e.loggedInUsers,
                    r = e.pending,
                    i = e.hideAddAccount,
                    o = e.children,
                    a = e.onSwitchAccount,
                    u = e.onAddAccount,
                    s = e.onSignIn,
                    c = e.onOpenChange,
                    l = null != n ? n : {},
                    f = l.isAccountLimitReached,
                    h = l.usersAvailableForSwitching,
                    d = l.activeUser,
                    p = l.loggedOutUser,
                    v = t5("Authentication.AccountSwitch"),
                    m = t5("CommonUI.Controls"),
                    g = (0, P.useRef)(!1);
                return (0, P.useEffect)(function() {
                    t ? g.current || (nX(h.map(function(e) {
                        return e.id
                    }).join(","), {
                        accountSwitcherComponentVariant: "foundation",
                        hasActiveAccount: +(null != d),
                        switchableAccountCount: h.length
                    }), g.current = !0) : g.current = !1
                }, [t, d, h]), (0, x.jsxs)(oH, {
                    open: t,
                    onOpenChange: c,
                    children: [null == o ? null : (0, x.jsx)(oz, {
                        children: o
                    }), (0, x.jsxs)(oD, {
                        centerSheetSize: "Medium",
                        closeLabel: m("Action.Close"),
                        children: [(0, x.jsx)(oF, {
                            children: v(n_)
                        }), (0, x.jsxs)(oU, {
                            hasPaddingX: !1,
                            children: [f && (0, x.jsx)("p", {
                                className: "text-body-medium content-default padding-x-xlarge padding-y-medium margin-none",
                                "data-testid": "account-switcher-account-limit",
                                children: v("Description.AccountLimit")
                            }), (0, x.jsx)(ae, {
                                currentUser: d,
                                loggedOutUser: p,
                                pending: r,
                                users: h,
                                onSwitchAccount: a,
                                onSignIn: s
                            })]
                        }), !f && !(void 0 !== i && i) && (0, x.jsx)("div", {
                            className: "flex flex-col padding-xlarge",
                            children: (0, x.jsx)(at, {
                                onClick: u,
                                pending: r
                            })
                        })]
                    })]
                })
            }
            var ar = function(e) {
                    if (null == th) return !1;
                    var t, n, r, i = th.Roblox;
                    return null != (t = null == i || null == (r = i.AccountSwitcherService) || null == (n = r.renderBaseConfirmationModal) ? void 0 : n.call(r, e)) && t
                },
                ai = function(e) {
                    var n = e.titleText,
                        i = e.helpText,
                        o = e.onAccountSwitched,
                        a = e.handleAddAccount,
                        u = e.suppressAddAccountRow,
                        s = void 0 !== u && u,
                        c = e.removeInvalidActiveUser,
                        l = void 0 !== c && c,
                        f = e.isModal,
                        h = e.loggedInUsers,
                        d = t5("Authentication.AccountSwitch"),
                        p = t5("CommonUI.Controls"),
                        v = M((0, P.useState)(!0), 2),
                        m = v[0],
                        g = v[1],
                        y = (0, P.useRef)(!1),
                        b = M((0, P.useState)(null), 2),
                        _ = b[0],
                        w = b[1],
                        E = M((0, P.useState)(null), 2),
                        A = E[0],
                        S = E[1],
                        B = M((0, P.useState)(null), 2),
                        T = B[0],
                        N = B[1],
                        O = null != ne() && f,
                        k = O ? na : nu,
                        C = {
                            accountSwitcherComponentVariant: O ? "foundation" : void 0
                        },
                        I = function(e) {
                            null == A && (S({
                                type: "switching",
                                userId: e
                            }), t(function() {
                                var n;
                                return r(this, function(i) {
                                    switch (i.label) {
                                        case 0:
                                            if (y.current) return [2];
                                            y.current = !0, i.label = 1;
                                        case 1:
                                            var a, u;
                                            return i.trys.push([1, 3, 4, 5]), [4, (a = {
                                                id: e
                                            }, u = {
                                                context: k,
                                                eventParams: C
                                            }, t(function() {
                                                var e, t, n, i, o, s, c;
                                                return r(this, function(r) {
                                                    switch (r.label) {
                                                        case 0:
                                                            if (!(e = n3())) return [2, {
                                                                kind: "noBlob"
                                                            }];
                                                            t = Date.now(), nq(u.context, String(a.id), u.eventParams), r.label = 1;
                                                        case 1:
                                                            return r.trys.push([1, 3, , 4]), [4, n4("/account-switcher/v1/switch", {
                                                                switched_from_user_id: null == (i = ne()) ? void 0 : i.id,
                                                                switched_to_user_id: String(a.id),
                                                                encrypted_users_data_blob: e
                                                            })];
                                                        case 2:
                                                            return n5((o = r.sent()).encrypted_users_data_blob), n = n7(o) ? "invalidSession" : null != o.errors && o.errors.length > 0 ? "switchError" : "switched", [3, 4];
                                                        case 3:
                                                            return r.sent(), n = "requestFailed", [3, 4];
                                                        case 4:
                                                            if (s = Date.now() - t, c = function(e) {
                                                                    nY(u.context, e, s, u.eventParams)
                                                                }, "switched" === n) return c(nb.switchSuccess), [2, {
                                                                kind: "switched"
                                                            }];
                                                            return c(n), [2, {
                                                                kind: "signInRequired",
                                                                failure: {
                                                                    reason: n
                                                                }
                                                            }]
                                                    }
                                                })
                                            })())];
                                        case 2:
                                            switch ((n = i.sent()).kind) {
                                                case "switched":
                                                    o(e);
                                                    break;
                                                case "signInRequired":
                                                    w(n.failure), S(null);
                                                    break;
                                                case "noBlob":
                                                    S(null)
                                            }
                                            return [3, 5];
                                        case 3:
                                            return i.sent(), S(null), [3, 5];
                                        case 4:
                                            return y.current = !1, [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })())
                        },
                        L = function() {
                            null == A && (S({
                                type: "adding"
                            }), n0(k, nd, C), a())
                        },
                        R = function(e) {
                            N(e)
                        };
                    (0, P.useEffect)(function() {
                        t(function() {
                            var e, t, n;
                            return r(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        if (!h) return [3, 1];
                                        return R(h), [3, 5];
                                    case 1:
                                        return r.trys.push([1, 3, , 4]), [4, rt(l)];
                                    case 2:
                                        return e = r.sent(), [3, 4];
                                    case 3:
                                        return r.sent(), ar({
                                            containerId: "navigation-account-switcher-container",
                                            origin: nw,
                                            localizedTitleText: d("Header.AccountSwitchingUnavailable"),
                                            localizedBodyText: d("Description.AccountSwitchingNotWorking"),
                                            localizedPrimaryButtonText: p("Action.OK"),
                                            primaryButtonCallback: function() {}
                                        }), [2];
                                    case 4:
                                        t = e.activeUser, n = e.usersAvailableForSwitching, R({
                                            activeUser: t,
                                            usersAvailableForSwitching: n,
                                            isAccountLimitReached: e.isAccountLimitReached,
                                            loggedOutUser: e.loggedOutUser
                                        }), r.label = 5;
                                    case 5:
                                        return [2]
                                }
                            })
                        })().catch()
                    }, [h, l]);
                    var j = function() {
                        g(!1), nZ(C)
                    };
                    return null != _ ? (0, x.jsx)(ob, {
                        failure: _,
                        onClose: function() {
                            w(null), O && g(!1)
                        },
                        onSignIn: a
                    }) : O ? (0, x.jsx)(an, {
                        open: m && null != T,
                        loggedInUsers: null != T ? T : {
                            isAccountLimitReached: !1,
                            usersAvailableForSwitching: []
                        },
                        pending: A,
                        hideAddAccount: s,
                        onSwitchAccount: I,
                        onAddAccount: L,
                        onSignIn: function() {
                            null == A && (S({
                                type: "signing-in"
                            }), a())
                        },
                        onOpenChange: function(e) {
                            e || j()
                        }
                    }) : (0, x.jsx)("div", {
                        className: "account-switcher-container",
                        children: (null == T ? void 0 : T.usersAvailableForSwitching) != null && T.usersAvailableForSwitching.length > 0 && (0, x.jsx)(ra, {
                            users: T.usersAvailableForSwitching,
                            titleText: n,
                            helpText: i,
                            suppressAddAccountRow: s,
                            onAccountSelection: I,
                            handleAddAccount: L
                        })
                    })
                };

            function ao(e) {
                var t = e.AvatarHeadshot,
                    n = el(e, ["AvatarHeadshot"]);
                return (0, x.jsx)(rn.Provider, {
                    value: t,
                    children: (0, x.jsx)(ai, k({}, n))
                })
            }
            var aa = window.RobloxThumbnails,
                au = function(e) {
                    var t = e.userId,
                        n = e.altName,
                        r = e.containerClass;
                    return (0, x.jsx)(aa.Thumbnail2d, {
                        containerClass: r,
                        type: aa.ThumbnailTypes.avatarHeadshot,
                        targetId: t,
                        size: aa.ThumbnailAvatarHeadshotSize.size60,
                        altName: n,
                        includeProfileFrame: !0
                    })
                },
                as = function(e) {
                    var t = e.origin,
                        n = e.localizedTitleText,
                        r = e.localizedBodyText,
                        i = e.primaryButtonCallback,
                        o = e.localizedPrimaryButtonText,
                        a = e.secondaryButtonCallback,
                        u = e.localizedSecondaryButtonText,
                        s = e.isModalDismissable,
                        c = M((0, P.useState)(!0), 2),
                        l = c[0],
                        f = c[1],
                        h = function() {
                            s && f(!1)
                        };
                    return (0, x.jsx)(i9, {
                        open: l,
                        isModal: !0,
                        size: "Small",
                        type: "Default",
                        hasCloseAffordance: !1,
                        onOpenChange: function(e) {
                            e || h()
                        },
                        children: (0, x.jsx)(oe, {
                            children: (0, x.jsx)(og, {
                                origin: t,
                                localizedTitleText: n,
                                localizedBodyText: r,
                                primaryButtonCallback: function() {
                                    i && i(), f(!1)
                                },
                                localizedPrimaryButtonText: o,
                                secondaryButtonCallback: function() {
                                    a && a(), f(!1)
                                },
                                localizedSecondaryButtonText: u
                            })
                        })
                    })
                },
                ac = JSON.parse('{"P":["Authentication.AccountSwitch","Authentication.AccountPicker","CommonUI.Controls"]}').P;
            Object.assign(S(), {
                AccountSwitcherService: {
                    isAccountSwitcherAvailable: re,
                    renderAccountSwitcher: function(e) {
                        var n = e.containerId,
                            i = e.titleText,
                            o = e.helpText,
                            a = e.onAccountSwitched,
                            u = e.handleAddAccount,
                            s = e.suppressAddAccountRow,
                            c = e.removeInvalidActiveUser,
                            l = e.isModal,
                            f = void 0 === l || l,
                            h = e.loggedInUsers;
                        return t(function() {
                            var e;
                            return r(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        return e = document.getElementById(n), [4, re()];
                                    case 1:
                                        if (t.sent() && null != e) return (0, B.unmountComponentAtNode)(e), (0, N.renderWithErrorBoundary)((0, x.jsx)(tc, {
                                            namespaces: ac,
                                            children: (0, x.jsx)(ao, {
                                                AvatarHeadshot: au,
                                                titleText: i,
                                                helpText: o,
                                                onAccountSwitched: a,
                                                handleAddAccount: u,
                                                suppressAddAccountRow: s,
                                                removeInvalidActiveUser: c,
                                                isModal: f,
                                                loggedInUsers: h
                                            })
                                        }), e), [2, !0];
                                        return [2, !1]
                                }
                            })
                        })()
                    },
                    renderBaseConfirmationModal: function(e) {
                        var t = e.containerId,
                            n = e.origin,
                            r = e.localizedTitleText,
                            i = e.localizedBodyText,
                            o = e.primaryButtonCallback,
                            a = e.localizedPrimaryButtonText,
                            u = e.secondaryButtonCallback,
                            s = e.localizedSecondaryButtonText,
                            c = e.isModalDismissable,
                            l = document.getElementById(t);
                        return !!n2() && null != l && ((0, B.unmountComponentAtNode)(l), (0, N.renderWithErrorBoundary)((0, x.jsx)(as, {
                            origin: n,
                            localizedTitleText: r,
                            localizedBodyText: i,
                            primaryButtonCallback: o,
                            localizedPrimaryButtonText: a,
                            secondaryButtonCallback: u,
                            localizedSecondaryButtonText: s,
                            isModalDismissable: void 0 === c || c
                        }), l), !0)
                    },
                    getStoredAccountSwitcherBlob: n3,
                    storeAccountSwitcherBlob: n5,
                    useIsAccountSwitcherAvailableForBrowser: function() {
                        var e = M((0, P.useState)(!1), 2),
                            t = e[0],
                            n = e[1],
                            r = M((0, P.useState)(!1), 2),
                            i = r[0],
                            o = r[1];
                        return (0, P.useEffect)(function() {
                            re().then(function(e) {
                                n(e)
                            }).finally(function() {
                                o(!0)
                            })
                        }, []), [t, i]
                    },
                    parseLoggedInUsers: rt,
                    syncAccountSwitcherBlobIfNeeded: function() {
                        return t(function() {
                            var e;
                            return r(this, function(t) {
                                switch (t.label) {
                                    case 0:
                                        try {
                                            if (nz(nx)) return [2]
                                        } catch (e) {
                                            return console.warn(e), n$(nc, ny), [2]
                                        }
                                        if (null === (e = n3()) || "" === e.trim()) return [3, 2];
                                        return [4, rt(!1, !1)];
                                    case 1:
                                        t.sent(), t.label = 2;
                                    case 2:
                                        return [2]
                                }
                            })
                        })()
                    }
                }
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "AccountSwitcher");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/accountSwitcher-b63dd51e780a4e54.js.map