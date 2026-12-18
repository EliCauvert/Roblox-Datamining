! function() {
    try {
        var e = "u" > typeof window ? window : "u" > typeof global ? global : "u" > typeof globalThis ? globalThis : "u" > typeof self ? self : {};
        e.SENTRY_RELEASE = {
            id: "07a363c2cac43ec0a29b375c580ca80726511416"
        };
        var t = (new e.Error).stack;
        t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = "2a044cde-cbb0-42ec-8128-d9450b8e3b61", e._sentryDebugIdIdentifier = "sentry-dbid-2a044cde-cbb0-42ec-8128-d9450b8e3b61")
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
                    var t, n, o = u(e),
                        a = o[0],
                        l = o[1],
                        s = new i((a + l) * 3 / 4 - l),
                        c = 0,
                        d = l > 0 ? a - 4 : a;
                    for (n = 0; n < d; n += 4) t = r[e.charCodeAt(n)] << 18 | r[e.charCodeAt(n + 1)] << 12 | r[e.charCodeAt(n + 2)] << 6 | r[e.charCodeAt(n + 3)], s[c++] = t >> 16 & 255, s[c++] = t >> 8 & 255, s[c++] = 255 & t;
                    return 2 === l && (t = r[e.charCodeAt(n)] << 2 | r[e.charCodeAt(n + 1)] >> 4, s[c++] = 255 & t), 1 === l && (t = r[e.charCodeAt(n)] << 10 | r[e.charCodeAt(n + 1)] << 4 | r[e.charCodeAt(n + 2)] >> 2, s[c++] = t >> 8 & 255, s[c++] = 255 & t), s
                }, t.fromByteArray = function(e) {
                    for (var t, r = e.length, i = r % 3, o = [], a = 0, l = r - i; a < l; a += 16383) o.push(function(e, t, r) {
                        for (var i, o = [], a = t; a < r; a += 3) i = (e[a] << 16 & 0xff0000) + (e[a + 1] << 8 & 65280) + (255 & e[a + 2]), o.push(n[i >> 18 & 63] + n[i >> 12 & 63] + n[i >> 6 & 63] + n[63 & i]);
                        return o.join("")
                    }(e, a, a + 16383 > l ? l : a + 16383));
                    return 1 === i ? o.push(n[(t = e[r - 1]) >> 2] + n[t << 4 & 63] + "==") : 2 === i && o.push(n[(t = (e[r - 2] << 8) + e[r - 1]) >> 10] + n[t >> 4 & 63] + n[t << 2 & 63] + "="), o.join("")
                };
                for (var n = [], r = [], i = "u" > typeof Uint8Array ? Uint8Array : Array, o = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", a = 0, l = o.length; a < l; ++a) n[a] = o[a], r[o.charCodeAt(a)] = a;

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
                    o = n(742),
                    a = n(619),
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
                            o = t;
                        if (("string" != typeof o || "" === o) && (o = "utf8"), !s.isEncoding(o)) throw TypeError("Unknown encoding: " + o);
                        var a = 0 | v(r, o),
                            l = u(a),
                            c = l.write(r, o);
                        return c !== a && (l = l.slice(0, c)), l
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
                    for (var o = !1;;) switch (t) {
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
                            if (o) return r ? -1 : T(e).length;
                            t = ("" + t).toLowerCase(), o = !0
                    }
                }

                function y(e, t, n) {
                    var r, i, a, l = !1;
                    if ((void 0 === t || t < 0) && (t = 0), t > this.length || ((void 0 === n || n > this.length) && (n = this.length), n <= 0 || (n >>>= 0) <= (t >>>= 0))) return "";
                    for (e || (e = "utf8");;) switch (e) {
                        case "hex":
                            return function(e, t, n) {
                                var r = e.length;
                                (!t || t < 0) && (t = 0), (!n || n < 0 || n > r) && (n = r);
                                for (var i = "", o = t; o < n; ++o) i += R[e[o]];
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
                            if (l) throw TypeError("Unknown encoding: " + e);
                            e = (e + "").toLowerCase(), l = !0
                    }
                }

                function g(e, t, n) {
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
                    var o, a = 1,
                        l = e.length,
                        u = t.length;
                    if (void 0 !== r && ("ucs2" === (r = String(r).toLowerCase()) || "ucs-2" === r || "utf16le" === r || "utf-16le" === r)) {
                        if (e.length < 2 || t.length < 2) return -1;
                        a = 2, l /= 2, u /= 2, n /= 2
                    }

                    function s(e, t) {
                        return 1 === a ? e[t] : e.readUInt16BE(t * a)
                    }
                    if (i) {
                        var c = -1;
                        for (o = n; o < l; o++)
                            if (s(e, o) === s(t, -1 === c ? 0 : o - c)) {
                                if (-1 === c && (c = o), o - c + 1 === u) return c * a
                            } else - 1 !== c && (o -= o - c), c = -1
                    } else
                        for (n + u > l && (n = l - u), o = n; o >= 0; o--) {
                            for (var d = !0, f = 0; f < u; f++)
                                if (s(e, o + f) !== s(t, f)) {
                                    d = !1;
                                    break
                                } if (d) return o
                        }
                    return -1
                }

                function E(e, t, n) {
                    n = Math.min(e.length, n);
                    for (var r = [], i = t; i < n;) {
                        var o, a, l, u, s = e[i],
                            c = null,
                            d = s > 239 ? 4 : s > 223 ? 3 : s > 191 ? 2 : 1;
                        if (i + d <= n) switch (d) {
                            case 1:
                                s < 128 && (c = s);
                                break;
                            case 2:
                                (192 & (o = e[i + 1])) == 128 && (u = (31 & s) << 6 | 63 & o) > 127 && (c = u);
                                break;
                            case 3:
                                o = e[i + 1], a = e[i + 2], (192 & o) == 128 && (192 & a) == 128 && (u = (15 & s) << 12 | (63 & o) << 6 | 63 & a) > 2047 && (u < 55296 || u > 57343) && (c = u);
                                break;
                            case 4:
                                o = e[i + 1], a = e[i + 2], l = e[i + 3], (192 & o) == 128 && (192 & a) == 128 && (192 & l) == 128 && (u = (15 & s) << 18 | (63 & o) << 12 | (63 & a) << 6 | 63 & l) > 65535 && u < 1114112 && (c = u)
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

                function S(e, t, n, r, i, o) {
                    if (!s.isBuffer(e)) throw TypeError('"buffer" argument must be a Buffer instance');
                    if (t > i || t < o) throw RangeError('"value" argument is out of bounds');
                    if (n + r > e.length) throw RangeError("Index out of range")
                }

                function P(e, t, n, r, i, o) {
                    if (n + r > e.length || n < 0) throw RangeError("Index out of range")
                }

                function x(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || P(e, t, n, 4, 34028234663852886e22, -34028234663852886e22), a.write(e, t, n, r, 23, 4), n + 4
                }

                function A(e, t, n, r, i) {
                    return t *= 1, n >>>= 0, i || P(e, t, n, 8, 17976931348623157e292, -17976931348623157e292), a.write(e, t, n, r, 52, 8), n + 8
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
                    for (var n = e.length, r = t.length, i = 0, o = Math.min(n, r); i < o; ++i)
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
                        var o = e[n];
                        if (O(o, Uint8Array)) i + o.length > r.length ? s.from(o).copy(r, i) : Uint8Array.prototype.set.call(r, o, i);
                        else if (s.isBuffer(o)) o.copy(r, i);
                        else throw TypeError('"list" argument must be an Array of Buffers');
                        i += o.length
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
                }, l && (s.prototype[l] = s.prototype.inspect), s.prototype.compare = function(e, t, n, r, o) {
                    if (O(e, Uint8Array) && (e = s.from(e, e.offset, e.byteLength)), !s.isBuffer(e)) throw TypeError('The "target" argument must be one of type Buffer or Uint8Array. Received type ' + (void 0 === e ? "undefined" : i._(e)));
                    if (void 0 === t && (t = 0), void 0 === n && (n = e ? e.length : 0), void 0 === r && (r = 0), void 0 === o && (o = this.length), t < 0 || n > e.length || r < 0 || o > this.length) throw RangeError("out of range index");
                    if (r >= o && t >= n) return 0;
                    if (r >= o) return -1;
                    if (t >= n) return 1;
                    if (t >>>= 0, n >>>= 0, r >>>= 0, o >>>= 0, this === e) return 0;
                    for (var a = o - r, l = n - t, u = Math.min(a, l), c = this.slice(r, o), d = e.slice(t, n), f = 0; f < u; ++f)
                        if (c[f] !== d[f]) {
                            a = c[f], l = d[f];
                            break
                        } return a < l ? -1 : +(l < a)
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
                    var i, o, a, l, u, s, c, d, f = this.length - t;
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
                                    var l, u = parseInt(t.substr(2 * a, 2), 16);
                                    if ((l = u) != l) break;
                                    e[n + a] = u
                                }
                                return a
                            }(this, e, t, n);
                        case "utf8":
                        case "utf-8":
                            return i = t, o = n, _(T(e, this.length - i), this, i, o);
                        case "ascii":
                        case "latin1":
                        case "binary":
                            return a = t, l = n, _(function(e) {
                                for (var t = [], n = 0; n < e.length; ++n) t.push(255 & e.charCodeAt(n));
                                return t
                            }(e), this, a, l);
                        case "base64":
                            return u = t, s = n, _(k(e), this, u, s);
                        case "ucs2":
                        case "ucs-2":
                        case "utf16le":
                        case "utf-16le":
                            return c = t, d = n, _(function(e, t) {
                                for (var n, r, i = [], o = 0; o < e.length && !((t -= 2) < 0); ++o) r = (n = e.charCodeAt(o)) >> 8, i.push(n % 256), i.push(r);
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
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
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
                    for (var r = this[e], i = 1, o = 0; ++o < t && (i *= 256);) r += this[e + o] * i;
                    return r >= (i *= 128) && (r -= Math.pow(2, 8 * t)), r
                }, s.prototype.readIntBE = function(e, t, n) {
                    e >>>= 0, t >>>= 0, n || I(e, t, this.length);
                    for (var r = t, i = 1, o = this[e + --r]; r > 0 && (i *= 256);) o += this[e + --r] * i;
                    return o >= (i *= 128) && (o -= Math.pow(2, 8 * t)), o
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
                    return e >>>= 0, t || I(e, 4, this.length), a.read(this, e, !0, 23, 4)
                }, s.prototype.readFloatBE = function(e, t) {
                    return e >>>= 0, t || I(e, 4, this.length), a.read(this, e, !1, 23, 4)
                }, s.prototype.readDoubleLE = function(e, t) {
                    return e >>>= 0, t || I(e, 8, this.length), a.read(this, e, !0, 52, 8)
                }, s.prototype.readDoubleBE = function(e, t) {
                    return e >>>= 0, t || I(e, 8, this.length), a.read(this, e, !1, 52, 8)
                }, s.prototype.writeUintLE = s.prototype.writeUIntLE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        S(this, e, t, n, i, 0)
                    }
                    var o = 1,
                        a = 0;
                    for (this[t] = 255 & e; ++a < n && (o *= 256);) this[t + a] = e / o & 255;
                    return t + n
                }, s.prototype.writeUintBE = s.prototype.writeUIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, n >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n) - 1;
                        S(this, e, t, n, i, 0)
                    }
                    var o = n - 1,
                        a = 1;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) this[t + o] = e / a & 255;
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
                    var o = 0,
                        a = 1,
                        l = 0;
                    for (this[t] = 255 & e; ++o < n && (a *= 256);) e < 0 && 0 === l && 0 !== this[t + o - 1] && (l = 1), this[t + o] = (e / a | 0) - l & 255;
                    return t + n
                }, s.prototype.writeIntBE = function(e, t, n, r) {
                    if (e *= 1, t >>>= 0, !r) {
                        var i = Math.pow(2, 8 * n - 1);
                        S(this, e, t, n, i - 1, -i)
                    }
                    var o = n - 1,
                        a = 1,
                        l = 0;
                    for (this[t + o] = 255 & e; --o >= 0 && (a *= 256);) e < 0 && 0 === l && 0 !== this[t + o + 1] && (l = 1), this[t + o] = (e / a | 0) - l & 255;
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
                            var i, o = e.charCodeAt(0);
                            ("utf8" === r && o < 128 || "latin1" === r) && (e = o)
                        }
                    } else "number" == typeof e ? e &= 255 : "boolean" == typeof e && (e = Number(e));
                    if (t < 0 || this.length < t || this.length < n) throw RangeError("Out of range index");
                    if (n <= t) return this;
                    if (t >>>= 0, n = void 0 === n ? this.length : n >>> 0, e || (e = 0), "number" == typeof e)
                        for (i = t; i < n; ++i) this[i] = e;
                    else {
                        var a = s.isBuffer(e) ? e : s.from(e, r),
                            l = a.length;
                        if (0 === l) throw TypeError('The value "' + e + '" is invalid for argument "value"');
                        for (i = 0; i < n - t; ++i) this[i + t] = a[i % l]
                    }
                    return this
                };
                var C = /[^+/0-9A-Za-z-_]/g;

                function T(e, t) {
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

                function k(e) {
                    return o.toByteArray(function(e) {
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
                    var o, a, l = 8 * i - r - 1,
                        u = (1 << l) - 1,
                        s = u >> 1,
                        c = -7,
                        d = n ? i - 1 : 0,
                        f = n ? -1 : 1,
                        h = e[t + d];
                    for (d += f, o = h & (1 << -c) - 1, h >>= -c, c += l; c > 0; o = 256 * o + e[t + d], d += f, c -= 8);
                    for (a = o & (1 << -c) - 1, o >>= -c, c += r; c > 0; a = 256 * a + e[t + d], d += f, c -= 8);
                    if (0 === o) o = 1 - s;
                    else {
                        if (o === u) return a ? NaN : 1 / 0 * (h ? -1 : 1);
                        a += Math.pow(2, r), o -= s
                    }
                    return (h ? -1 : 1) * a * Math.pow(2, o - r)
                }, t.write = function(e, t, n, r, i, o) {
                    var a, l, u, s = 8 * o - i - 1,
                        c = (1 << s) - 1,
                        d = c >> 1,
                        f = 5960464477539062e-23 * (23 === i),
                        h = r ? 0 : o - 1,
                        p = r ? 1 : -1,
                        m = +(t < 0 || 0 === t && 1 / t < 0);
                    for (isNaN(t = Math.abs(t)) || t === 1 / 0 ? (l = +!!isNaN(t), a = c) : (a = Math.floor(Math.log(t) / Math.LN2), t * (u = Math.pow(2, -a)) < 1 && (a--, u *= 2), a + d >= 1 ? t += f / u : t += f * Math.pow(2, 1 - d), t * u >= 2 && (a++, u /= 2), a + d >= c ? (l = 0, a = c) : a + d >= 1 ? (l = (t * u - 1) * Math.pow(2, i), a += d) : (l = t * Math.pow(2, d - 1) * Math.pow(2, i), a = 0)); i >= 8; e[n + h] = 255 & l, h += p, l /= 256, i -= 8);
                    for (a = a << i | l, s += i; s > 0; e[n + h] = 255 & a, h += p, a /= 256, s -= 8);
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
                                for (var t = e, n = o(t); n;) n = o(t = n.ownerDocument);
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
                                    a = null;
                                if (this.POLL_INTERVAL ? i = n.setInterval(r, this.POLL_INTERVAL) : (u(n, "resize", r, !0), u(t, "scroll", r, !0), this.USE_MUTATION_OBSERVER && "MutationObserver" in n && (a = new n.MutationObserver(r)).observe(t, {
                                        attributes: !0,
                                        childList: !0,
                                        characterData: !0,
                                        subtree: !0
                                    })), this._monitoringDocuments.push(t), this._monitoringUnsubscribes.push(function() {
                                        var e = t.defaultView;
                                        e && (i && e.clearInterval(i), s(e, "resize", r, !0)), s(t, "scroll", r, !0), a && a.disconnect()
                                    }), t != (this.root && (this.root.ownerDocument || this.root) || e)) {
                                    var l = o(t);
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
                                        o = c(i),
                                        l = this._rootContainsTarget(i),
                                        u = r.entry,
                                        s = e && l && this._computeTargetAndRootIntersection(i, o, t),
                                        f = null;
                                    this._rootContainsTarget(i) ? (!n || this.root) && (f = t) : f = d();
                                    var h = r.entry = new a({
                                        time: window.performance && performance.now && performance.now(),
                                        target: i,
                                        boundingClientRect: o,
                                        rootBounds: f,
                                        intersectionRect: s
                                    });
                                    u ? e && l ? this._hasCrossedThreshold(u, h) && this._queuedEntries.push(h) : u && u.isIntersecting && this._queuedEntries.push(h) : this._queuedEntries.push(h)
                                }, this), this._queuedEntries.length && this._callback(this.takeRecords(), this)
                            }
                        }, l.prototype._computeTargetAndRootIntersection = function(t, r, o) {
                            if ("none" != window.getComputedStyle(t).display) {
                                for (var a = r, l = m(t), u = !1; !u && l;) {
                                    var s = null,
                                        d = 1 == l.nodeType ? window.getComputedStyle(l) : {};
                                    if ("none" == d.display) return null;
                                    if (l == this.root || 9 == l.nodeType)
                                        if (u = !0, l == this.root || l == e) n && !this.root ? i && (0 != i.width || 0 != i.height) ? s = i : (l = null, s = null, a = null) : s = o;
                                        else {
                                            var f = m(l),
                                                p = f && c(f),
                                                v = f && this._computeTargetAndRootIntersection(f, p, o);
                                            p && v ? (l = f, s = h(p, v)) : (l = null, a = null)
                                        }
                                    else {
                                        var y = l.ownerDocument;
                                        l != y.body && l != y.documentElement && "visible" != d.overflow && (s = c(l))
                                    }
                                    if (s && (a = function(e, t) {
                                            var n = Math.max(e.top, t.top),
                                                r = Math.min(e.bottom, t.bottom),
                                                i = Math.max(e.left, t.left),
                                                o = Math.min(e.right, t.right),
                                                a = o - i,
                                                l = r - n;
                                            return a >= 0 && l >= 0 && {
                                                top: n,
                                                bottom: r,
                                                left: i,
                                                right: o,
                                                width: a,
                                                height: l
                                            } || null
                                        }(s, a)), !a) break;
                                    l = l && m(l)
                                }
                                return a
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
                                    var o = this.thresholds[i];
                                    if (o == n || o == r || o < n != o < r) return !0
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
                        }, window.IntersectionObserver = l, window.IntersectionObserverEntry = a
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

                    function l(e, t) {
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
                    e = e.replace(o, "");
                    var c = l.test(e);
                    return c || u.test(e) ? s(e.slice(2), c ? 2 : 8) : a.test(e) ? i : +e
                }
                e.exports = function(e, t, n) {
                    var r, i, o, a, l, u, s = 0,
                        c = !1,
                        d = !1,
                        f = !0;
                    if ("function" != typeof e) throw TypeError("Expected a function");

                    function h(t) {
                        var n = r,
                            o = i;
                        return r = i = void 0, s = t, a = e.apply(o, n)
                    }

                    function b(e) {
                        var n = e - u,
                            r = e - s;
                        return void 0 === u || n >= t || n < 0 || d && r >= o
                    }

                    function w() {
                        var e, n, r, i = v();
                        if (b(i)) return E(i);
                        l = setTimeout(w, (e = i - u, n = i - s, r = t - e, d ? m(r, o - n) : r))
                    }

                    function E(e) {
                        return (l = void 0, f && r) ? h(e) : (r = i = void 0, a)
                    }

                    function I() {
                        var e, n = v(),
                            o = b(n);
                        if (r = arguments, i = this, u = n, o) {
                            if (void 0 === l) return s = e = u, l = setTimeout(w, t), c ? h(e) : a;
                            if (d) return l = setTimeout(w, t), h(u)
                        }
                        return void 0 === l && (l = setTimeout(w, t)), a
                    }
                    return t = g(t) || 0, y(n) && (c = !!n.leading, o = (d = "maxWait" in n) ? p(g(n.maxWait) || 0, t) : o, f = "trailing" in n ? !!n.trailing : f), I.cancel = function() {
                        void 0 !== l && clearTimeout(l), s = 0, r = u = i = l = void 0
                    }, I.flush = function() {
                        return void 0 === l ? a : E(v())
                    }, I
                }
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
                a.nextTick = function(e) {
                    var t = Array(arguments.length - 1);
                    if (arguments.length > 1)
                        for (var n = 1; n < arguments.length; n++) t[n - 1] = arguments[n];
                    c.push(new m(e, t)), 1 !== c.length || d || s(p)
                }, m.prototype.run = function() {
                    this.fun.apply(null, this.array)
                }, a.title = "browser", a.browser = !0, a.env = {}, a.argv = [], a.version = "", a.versions = {}, a.on = v, a.addListener = v, a.once = v, a.off = v, a.removeListener = v, a.removeAllListeners = v, a.emit = v, a.prependListener = v, a.prependOnceListener = v, a.listeners = function(e) {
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
                var g = o.exports.browser,
                    b = o.exports.binding,
                    w = {},
                    E = "browser",
                    I = "browser",
                    S = "browser",
                    P = [],
                    x = {
                        nextTick: o.exports.nextTick,
                        title: o.exports.title,
                        browser: g,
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
                        emitWarning: y,
                        prependListener: o.exports.prependListener,
                        prependOnceListener: o.exports.prependOnceListener,
                        listeners: o.exports.listeners,
                        binding: b,
                        cwd: o.exports.cwd,
                        chdir: o.exports.chdir,
                        umask: o.exports.umask,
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
                t.addListener = o.exports.addListener, t.arch = I, t.argv = o.exports.argv, t.binding = b, t.browser = g, t.chdir = o.exports.chdir, t.cwd = o.exports.cwd, t.default = x, t.dlopen = y, t.emit = o.exports.emit, t.emitWarning = y, t.env = o.exports.env, t.execArgv = P, t.execPath = S, t.exit = y, t.features = w, t.kill = y, t.listeners = o.exports.listeners, t.memoryUsage = y, t.nextTick = o.exports.nextTick, t.off = o.exports.off, t.on = o.exports.on, t.once = o.exports.once, t.pid = 1, t.platform = E, t.prependListener = o.exports.prependListener, t.prependOnceListener = o.exports.prependOnceListener, t.removeAllListeners = o.exports.removeAllListeners, t.removeListener = o.exports.removeListener, t.title = o.exports.title, t.umask = o.exports.umask, t.uptime = y, t.uvCounters = y, t.version = o.exports.version, t.versions = o.exports.versions, e.exports = x
            },
            848: function(e, t, n) {
                "use strict";
                var r = n(564).Buffer,
                    i = n(844),
                    o = void 0 !== r,
                    a = /"(?:_|\\u005[Ff])(?:_|\\u005[Ff])(?:p|\\u0070)(?:r|\\u0072)(?:o|\\u006[Ff])(?:t|\\u0074)(?:o|\\u006[Ff])(?:_|\\u005[Ff])(?:_|\\u005[Ff])"\s*:/,
                    l = /"(?:c|\\u0063)(?:o|\\u006[Ff])(?:n|\\u006[Ee])(?:s|\\u0073)(?:t|\\u0074)(?:r|\\u0072)(?:u|\\u0075)(?:c|\\u0063)(?:t|\\u0074)(?:o|\\u006[Ff])(?:r|\\u0072)"\s*:/;

                function u(e, t, n) {
                    null == n && null !== t && (void 0 === t ? "undefined" : i._(t)) === "object" && (n = t, t = void 0), o && r.isBuffer(e) && (e = e.toString()), e && 65279 === e.charCodeAt(0) && (e = e.slice(1));
                    var u = JSON.parse(e, t);
                    if (null === u || (void 0 === u ? "undefined" : i._(u)) !== "object") return u;
                    var c = n && n.protoAction || "error",
                        d = n && n.constructorAction || "error";
                    if ("ignore" === c && "ignore" === d) return u;
                    if ("ignore" !== c && "ignore" !== d) {
                        if (!1 === a.test(e) && !1 === l.test(e)) return u
                    } else if ("ignore" !== c && "ignore" === d) {
                        if (!1 === a.test(e)) return u
                    } else if (!1 === l.test(e)) return u;
                    return s(u, {
                        protoAction: c,
                        constructorAction: d,
                        safe: n && n.safe
                    })
                }

                function s(e) {
                    for (var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {}, n = t.protoAction, r = void 0 === n ? "error" : n, o = t.constructorAction, a = void 0 === o ? "error" : o, l = t.safe, u = [e]; u.length;) {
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
                                if ("ignore" !== a && Object.prototype.hasOwnProperty.call(m, "constructor") && null !== m.constructor && "object" === i._(m.constructor) && Object.prototype.hasOwnProperty.call(m.constructor, "prototype")) {
                                    if (!0 === l) return null;
                                    if ("error" === a) throw SyntaxError("Object contains forbidden prototype property");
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
            var e, t, r, i, o, a, l, u, s, c, d, f, h, p, m, v, y, g, b, w, E, I, S, P, x, A, C, T, k, _, O, R, N, L, B, U, D, M, j, F, H, G, z, W, V, q, K, Z, J, Y, X, $, Q, ee, et, en, er, ei, eo, ea, el, eu, es, ec, ed, ef, eh, ep, em, ev, ey, eg, eb, ew, eE, eI, eS, eP, ex, eA, eC, eT, ek, e_, eO, eR, eN, eL, eB, eU, eD, eM, ej, eF, eH, eG, ez, eW = window.jQuery,
                eV = n.n(eW),
                eq = window.Roblox;

            function eK(e, t, n, r, i, o, a) {
                try {
                    var l = e[o](a),
                        u = l.value
                } catch (e) {
                    n(e);
                    return
                }
                l.done ? t(u) : Promise.resolve(u).then(r, i)
            }

            function eZ(e) {
                return function() {
                    var t = this,
                        n = arguments;
                    return new Promise(function(r, i) {
                        var o = e.apply(t, n);

                        function a(e) {
                            eK(o, r, i, a, l, "next", e)
                        }

                        function l(e) {
                            eK(o, r, i, a, l, "throw", e)
                        }
                        a(void 0)
                    })
                }
            }

            function eJ(e, t) {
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
                    l = Object.defineProperty;
                return l(a, "next", {
                    value: u(0)
                }), l(a, "throw", {
                    value: u(1)
                }), l(a, "return", {
                    value: u(2)
                }), "function" == typeof Symbol && l(a, Symbol.iterator, {
                    value: function() {
                        return this
                    }
                }), a;

                function u(l) {
                    return function(u) {
                        var s = [l, u];
                        if (n) throw TypeError("Generator is already executing.");
                        for (; a && (a = 0, s[0] && (o = 0)), o;) try {
                            if (n = 1, r && (i = 2 & s[0] ? r.return : s[0] ? r.throw || ((i = r.return) && i.call(r), 0) : r.next) && !(i = i.call(r, s[1])).done) return i;
                            switch (r = 0, i && (s = [2 & s[0], i.value]), s[0]) {
                                case 0:
                                case 1:
                                    i = s;
                                    break;
                                case 4:
                                    return o.label++, {
                                        value: s[1],
                                        done: !1
                                    };
                                case 5:
                                    o.label++, r = s[1], s = [0];
                                    continue;
                                case 7:
                                    s = o.ops.pop(), o.trys.pop();
                                    continue;
                                default:
                                    if (!(i = (i = o.trys).length > 0 && i[i.length - 1]) && (6 === s[0] || 2 === s[0])) {
                                        o = 0;
                                        continue
                                    }
                                    if (3 === s[0] && (!i || s[1] > i[0] && s[1] < i[3])) {
                                        o.label = s[1];
                                        break
                                    }
                                    if (6 === s[0] && o.label < i[1]) {
                                        o.label = i[1], i = s;
                                        break
                                    }
                                    if (i && o.label < i[2]) {
                                        o.label = i[2], o.ops.push(s);
                                        break
                                    }
                                    i[2] && o.ops.pop(), o.trys.pop();
                                    continue
                            }
                            s = t.call(e, o)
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
            var eY = window.React,
                eX = n.n(eY),
                e$ = window.TanstackQuery;

            function eQ(e, t, n) {
                return t in e ? Object.defineProperty(e, t, {
                    value: n,
                    enumerable: !0,
                    configurable: !0,
                    writable: !0
                }) : e[t] = n, e
            }

            function e0(e) {
                for (var t = 1; t < arguments.length; t++) {
                    var n = null != arguments[t] ? arguments[t] : {},
                        r = Object.keys(n);
                    "function" == typeof Object.getOwnPropertySymbols && (r = r.concat(Object.getOwnPropertySymbols(n).filter(function(e) {
                        return Object.getOwnPropertyDescriptor(n, e).enumerable
                    }))), r.forEach(function(t) {
                        eQ(e, t, n[t])
                    })
                }
                return e
            }
            var e1 = window.Roblox["core-scripts"].environmentUrls,
                e2 = n.n(e1),
                e3 = window.Roblox["core-lib"].http.index,
                e4 = window.Roblox["core-lib"].url.index,
                e5 = function() {
                    return e4.Url.parse(e2().metricsApi).getOrThrow().withPath("/v1/games/report-event")
                },
                e6 = function(e, t, n) {
                    try {
                        e3.postUntyped(e().withSearchParams(e0({
                            name: t
                        }, n)), "", {
                            credentials: "include",
                            keepalive: !0,
                            signal: "u" > typeof AbortSignal && "function" == typeof AbortSignal.timeout ? AbortSignal.timeout(3e4) : void 0
                        })
                    } catch (e) {}
                },
                e8 = function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    t.forEach(function(e) {
                        e6(e5, e)
                    })
                },
                e7 = window.Roblox["core-scripts"].http.http,
                e9 = window.Roblox["core-scripts"].dataStore,
                te = n.n(e9),
                tt = window.Roblox["core-scripts"].guac,
                tn = te().gamesDataStore,
                tr = function() {
                    return eZ(function() {
                        return eJ(this, function(e) {
                            return [2, (0, tt.callBehaviour)("play-button-ui")]
                        })
                    })()
                },
                ti = function() {
                    var e = {
                        url: "".concat(e2().apiGatewayUrl, "/user-settings-api/v1/user-settings/settings-and-options"),
                        withCredentials: !0
                    };
                    return e7.get(e).then(function(e) {
                        return e.data
                    })
                },
                to = function(e) {
                    var t = {
                        url: "".concat(e2().apiGatewayUrl, "/experience-guidelines-api/experience-guidelines/get-age-recommendation"),
                        withCredentials: !0
                    };
                    return e7.post(t, {
                        universeId: e
                    }).then(function(e) {
                        return e.data
                    })
                },
                ta = function(e, t) {
                    var n = {
                        url: "".concat(e2().apiGatewayUrl, "/fiat-paid-access-service/v1/purchase"),
                        withCredentials: !0,
                        retryable: !0
                    };
                    return e7.post(n, {
                        rootPlaceId: e,
                        expectedBasePriceId: t
                    }).then(function(e) {
                        var t, n;
                        return null != (n = JSON.parse(null != (t = e.data.checkoutUrl) ? t : "").checkoutUrl) ? n : ""
                    })
                };

            function tl(e, t) {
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
            var tu = {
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
                ts = "PlayButton",
                tc = (eQ(eE = {}, tu.UnplayableOtherReason, "UnplayableError.UnplayableOther"), eQ(eE, tu.TemporarilyUnavailable, "UnplayableError.TemporarilyUnavailable"), eQ(eE, tu.GameUnapproved, "UnplayableError.GameUnapproved"), eQ(eE, tu.IncorrectConfiguration, "UnplayableError.IncorrectConfiguration"), eQ(eE, tu.UniverseRootPlaceIsPrivate, "UnplayableError.CreatorHasntMadeAvailable"), eQ(eE, tu.InsufficientPermissionFriendsOnly, "UnplayableError.CreatorHasntMadeAvailable"), eQ(eE, tu.InsufficientPermissionGroupOnly, "UnplayableError.CreatorHasntMadeAvailable"), eQ(eE, tu.InsufficientPermissionEditorsOnly, "UnplayableError.UnplayableOther"), eQ(eE, tu.InsufficientPermissionPlayTestersOnly, "UnplayableError.UnplayableOther"), eQ(eE, tu.DeviceRestricted, "UnplayableError.DeviceRestrictedDefault"), eQ(eE, tu.FiatPurchaseDeviceRestricted, "UnplayableError.FiatPurchaseDeviceRestricted"), eQ(eE, tu.UnderReview, "UnplayableError.Moderated"), eQ(eE, tu.AccountRestricted, "UnplayableError.AccountRestricted"), eQ(eE, tu.ComplianceBlocked, "UnplayableError.ComplianceBlocked"), eQ(eE, tu.ContextualPlayabilityRegionalAvailability, "UnplayableError.ContextualPlayabilityRegionalAvailability"), eQ(eE, tu.ContextualPlayabilityRegionalCompliance, "UnplayableError.ContextualPlayabilityRegionalCompliance"), eQ(eE, tu.ContextualPlayabilityAgeRecommendationParentalControls, "UnplayableError.ContextualPlayabilityAgeRecommendationParentalControls"), eQ(eE, tu.ContextualPlayabilityAgeGated, "UnplayableError.ContextualPlayabilityAgeGated"), eQ(eE, tu.PlaceHasNoPublishedVersion, "UnplayableError.CreatorHasntMadeAvailable"), eQ(eE, tu.ContextualPlayabilityUnrated, "UnplayableError.ContextualPlayabilityUnrated"), eQ(eE, tu.ContextualPlayabilityGeneral, "UnplayableError.UnplayableOther"), eQ(eE, tu.ContextualPlayabilityAgeGatedByDescriptor, "UnplayableError.ContextualPlayabilityAgeGatedByDescriptor"), eQ(eE, tu.ContextualPlayabilityExperienceBlockedParentalControls, "UnplayableError.ContextualPlayabilityExperienceBlockedParentalControls"), eQ(eE, tu.ContextualPlayabilityRequireParentApproval, "UnplayableError.ContextualPlayabilityRequireParentApproval"), eE),
                td = "PlayButtonMessage.AgreeToNotice",
                tf = {
                    Unlock: "PlayButtonText.Unlock",
                    Unplayable: "PlayButtonText.Unavailable",
                    Buy: "PlayButtonText.Buy",
                    PlayDemo: "PlayButtonText.PlayDemo",
                    PlayOnWeb: "PlayButtonText.PlayOnWeb",
                    PlayOnWebBetaNotice: "PlayButtonText.PlayOnWebBetaNotice",
                    Playtest: "PlayButtonText.Playtest"
                },
                th = function(e, t) {
                    return {
                        eventName: "playGameClicked",
                        ctx: "click",
                        properties: tl(e0({}, t), {
                            placeId: e
                        }),
                        gamePlayIntentEventCtx: ts
                    }
                },
                tp = {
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
                tm = {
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
                tv = "gameJoinAgeCheckRequired",
                ty = "gameJoinContentMaturityLock",
                tg = {
                    settingChange: "account_management/SettingsChange",
                    accountManagement: "account_management/AccountManagement"
                },
                tb = {
                    playabilityStatus: tu.TemporarilyUnavailable,
                    isPlayable: void 0,
                    unplayableDisplayText: void 0,
                    playableUxTreatment: void 0,
                    upsellUxTreatment: void 0,
                    demoModeAvailable: void 0,
                    privatePlaytestInfo: void 0
                },
                tw = function(e) {
                    var t = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
                        n = (0, e$.useQuery)({
                            queryKey: ["playabilityStatus", e],
                            queryFn: function() {
                                return eZ(function() {
                                    var t, n;
                                    return eJ(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                if (!e) throw e8(tp.PlayabilityStatusFetchInvalidUniverseId), Error("Invalid universe ID for playability status fetch");
                                                r.label = 1;
                                            case 1:
                                                var i;
                                                return r.trys.push([1, 3, , 4]), [4, (i = [e], eZ(function() {
                                                    var e;
                                                    return eJ(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, tn.getPlayabilityStatus(i)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })())];
                                            case 2:
                                                return n = r.sent(), [3, 4];
                                            case 3:
                                                throw r.sent(), e8(tp.PlayabilityStatusFetchFailed), Error("Playability status fetch failed");
                                            case 4:
                                                if (!(null == n ? void 0 : n.playabilityStatus) || void 0 === n.isPlayable) throw e8(tp.PlayabilityStatusFetchInvalidResponse), Error("Invalid playability status response");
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
                        o = n.isError,
                        a = n.refetch,
                        l = (0, eY.useCallback)(function() {
                            a()
                        }, [a]);
                    return (0, eY.useEffect)(function() {
                        var e = function(e) {
                            e.persisted && t && l()
                        };
                        return window.addEventListener("pageshow", e),
                            function() {
                                window.removeEventListener("pageshow", e)
                            }
                    }, [l, t]), (0, eY.useMemo)(function() {
                        return o ? {
                            playabilityStatus: tb.playabilityStatus,
                            isPlayable: tb.isPlayable,
                            unplayableDisplayText: tb.unplayableDisplayText,
                            playableUxTreatment: tb.playableUxTreatment,
                            upsellUxTreatment: tb.upsellUxTreatment,
                            demoModeAvailable: tb.demoModeAvailable,
                            privatePlaytestInfo: tb.privatePlaytestInfo,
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
                    }, [r, o, i, l])
                };

            function tE(e, t) {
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
            var tI = window.Roblox["core-scripts"].endpoints,
                tS = window.Roblox["core-scripts"].game,
                tP = window.Roblox["core-scripts"].eventStream,
                tx = window.Roblox["core-scripts"].util.url,
                tA = "function" == typeof crypto.randomUUID,
                tC = function() {
                    var e = new Uint8Array(16);
                    crypto.getRandomValues(e);
                    var t = Array.from(e, function(e, t) {
                        return (6 === t ? 15 & e | 64 : 8 === t ? 63 & e | 128 : e).toString(16).padStart(2, "0")
                    });
                    return "".concat(t.slice(0, 4).join(""), "-").concat(t.slice(4, 6).join(""), "-").concat(t.slice(6, 8).join(""), "-") + "".concat(t.slice(8, 10).join(""), "-").concat(t.slice(10, 16).join(""))
                },
                tT = function() {
                    return tA ? crypto.randomUUID() : tC()
                },
                tk = window.Roblox["core-scripts"].meta.device,
                t_ = function(e, t, n) {
                    return new Promise(function(r) {
                        var i = new CustomEvent(e, {
                            cancelable: !0,
                            detail: t(r)
                        });
                        window.dispatchEvent(i) && r(n)
                    })
                },
                tO = globalThis.window,
                tR = globalThis.document,
                tN = globalThis.navigator,
                tL = void 0 === tO ? void 0 : tO,
                tB = void 0 === tR ? void 0 : tR,
                tU = null == tL || void 0 === tN ? void 0 : tN,
                tD = function() {
                    return null
                },
                tM = function() {
                    var e;
                    return null == tL || null == (e = tL.Roblox) ? void 0 : e.GameLauncher
                },
                tj = function() {
                    var e, t;
                    return null != tD() || null != (e = null == (t = tM()) ? void 0 : t.isJoinAttemptIdEnabled()) && e
                };

            function tF(e) {
                if (Array.isArray(e)) return e
            }

            function tH() {
                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
            }

            function tG(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function tz(e, t) {
                if (e) {
                    if ("string" == typeof e) return tG(e, t);
                    var n = Object.prototype.toString.call(e).slice(8, -1);
                    if ("Object" === n && e.constructor && (n = e.constructor.name), "Map" === n || "Set" === n) return Array.from(n);
                    if ("Arguments" === n || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(n)) return tG(e, t)
                }
            }

            function tW(e, t) {
                return tF(e) || function(e, t) {
                    var n, r, i = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                    if (null != i) {
                        var o = [],
                            a = !0,
                            l = !1;
                        try {
                            for (i = i.call(e); !(a = (n = i.next()).done) && (o.push(n.value), !t || o.length !== t); a = !0);
                        } catch (e) {
                            l = !0, r = e
                        } finally {
                            try {
                                a || null == i.return || i.return()
                            } finally {
                                if (l) throw r
                            }
                        }
                        return o
                    }
                }(e, t) || tz(e, t) || tH()
            }
            var tV = ((_ = {}).Edge = "edge", _.IE = "ie", _.Chrome = "chrome", _.Opera = "opera", _.Safari = "safari", _.Firefox = "firefox", _.Unknown = "", _),
                tq = function() {
                    var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : null == tU ? void 0 : tU.userAgent;
                    if (void 0 !== e) {
                        if (null !== /Edge\/([0-9._]+)/.exec(e) || null !== /EdgA?\/([0-9.]+)/.exec(e)) return "edge";
                        if (null !== /(?!Chrom.*OPR)Chrom(?:e|ium)\/([0-9.]+)(:?\s|$)/.exec(e)) return "chrome";
                        if (null !== /Firefox\/([0-9.]+)(?:\s|$)/.exec(e)) return "firefox";
                        if (null !== /Opera\/([0-9.]+)(?:\s|$)/.exec(e) || null !== /OPR\/([0-9.]+)(:?\s|$)/.exec(e)) return "opera";
                        if (null !== /Trident\/7\.0.*rv:([0-9.]+).*\).*Gecko$/.exec(e) || null !== /MSIE\s([0-9.]+);.*Trident\/[4-7].0/.exec(e) || null !== /MSIE\s(7\.0)/.exec(e)) return "ie";
                        if (null !== /Version\/([0-9._]+).*Safari/.exec(e)) return "safari"
                    }
                    return ""
                },
                tK = n(844);

            function tZ(e) {
                return (tZ = Object.setPrototypeOf ? Object.getPrototypeOf : function(e) {
                    return e.__proto__ || Object.getPrototypeOf(e)
                })(e)
            }

            function tJ() {
                try {
                    var e = !Boolean.prototype.valueOf.call(Reflect.construct(Boolean, [], function() {}))
                } catch (e) {}
                return (tJ = function() {
                    return !!e
                })()
            }

            function tY(e, t, n) {
                t = tZ(t);
                var r = tJ() ? Reflect.construct(t, n || [], tZ(e).constructor) : t.apply(e, n);
                if (r && ("object" === (0, tK._)(r) || "function" == typeof r)) return r;
                if (void 0 === e) throw ReferenceError("this hasn't been initialised - super() hasn't been called");
                return e
            }
            var tX = n(784);

            function t$(e, t) {
                if (!(0, tX._)(e, t)) throw TypeError("Cannot call a class as a function")
            }

            function tQ(e, t) {
                for (var n = 0; n < t.length; n++) {
                    var r = t[n];
                    r.enumerable = r.enumerable || !1, r.configurable = !0, "value" in r && (r.writable = !0), Object.defineProperty(e, r.key, r)
                }
            }

            function t0(e, t, n) {
                return t && tQ(e.prototype, t), n && tQ(e, n), e
            }

            function t1(e, t) {
                return (t1 = Object.setPrototypeOf || function(e, t) {
                    return e.__proto__ = t, e
                })(e, t)
            }

            function t2(e, t) {
                if ("function" != typeof t && null !== t) throw TypeError("Super expression must either be null or a function");
                e.prototype = Object.create(t && t.prototype, {
                    constructor: {
                        value: e,
                        writable: !0,
                        configurable: !0
                    }
                }), t && t1(e, t)
            }

            function t3(e, t, n) {
                return (t3 = tJ() ? Reflect.construct : function(e, t, n) {
                    var r = [null];
                    r.push.apply(r, t);
                    var i = new(Function.bind.apply(e, r));
                    return n && t1(i, n.prototype), i
                }).apply(null, arguments)
            }

            function t4(e) {
                var t = "function" == typeof Map ? new Map : void 0;
                return (t4 = function(e) {
                    if (null === e || -1 === Function.toString.call(e).indexOf("[native code]")) return e;
                    if ("function" != typeof e) throw TypeError("Super expression must either be null or a function");
                    if (void 0 !== t) {
                        if (t.has(e)) return t.get(e);
                        t.set(e, n)
                    }

                    function n() {
                        return t3(e, arguments, tZ(this).constructor)
                    }
                    return n.prototype = Object.create(e.prototype, {
                        constructor: {
                            value: n,
                            enumerable: !1,
                            writable: !0,
                            configurable: !0
                        }
                    }), t1(n, e)
                })(e)
            }
            var t5 = function(e) {
                function t(e) {
                    var n;
                    return t$(this, t), eQ(n = tY(this, t, ["Reason" === e.code ? void 0 : e.message, {
                        cause: e
                    }]), "cause", void 0), n.cause = e, n
                }
                return t2(t, e), t0(t, null, [{
                    key: "fromError",
                    value: function(e) {
                        return (0, tX._)(e, DOMException) && ("AbortError" === e.name || "TimeoutError" === e.name) ? new t({
                            code: "AbortError" === e.name ? "Abort" : "Timeout",
                            message: e.message
                        }) : null
                    }
                }, {
                    key: "fromSignal",
                    value: function(e) {
                        var n;
                        return null != (n = t.fromError(e.reason)) ? n : new t({
                            code: "Reason",
                            reason: e.reason
                        })
                    }
                }, {
                    key: "tryFromSignal",
                    value: function(e) {
                        return e.aborted ? t.fromSignal(e) : null
                    }
                }]), t
            }(t4(Error));

            function t6(e) {
                if ("u" > typeof Symbol && null != e[Symbol.iterator] || null != e["@@iterator"]) return Array.from(e)
            }

            function t8(e) {
                return function(e) {
                    if (Array.isArray(e)) return tG(e)
                }(e) || t6(e) || tz(e) || function() {
                    throw TypeError("Invalid attempt to spread non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                }()
            }
            var t7 = function() {
                    function e(t) {
                        t$(this, e), eQ(this, "value", void 0), this.value = t
                    }
                    return t0(e, [{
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
                            return ne.fromResult(this.cast())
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
                t9 = function() {
                    function e(t) {
                        t$(this, e), eQ(this, "error", void 0), this.error = t
                    }
                    return t0(e, [{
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
                            return ne.fromResult(this.cast())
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
            (eI || (eI = {})).all = function(e) {
                var t = e.findIndex(function(e) {
                    return e.isErr()
                });
                return -1 === t ? new t7(e.map(function(e) {
                    return e.getOrNull()
                })) : e[t]
            };
            var ne = function() {
                    function e(t) {
                        t$(this, e), eQ(this, "promise", void 0), this.promise = t
                    }
                    return t0(e, [{
                        key: "map",
                        value: function(t) {
                            return new e(this.promise.then(function(e) {
                                return eZ(function() {
                                    var n, r;
                                    return eJ(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!e.isOk()) return [3, 2];
                                                return r = t7.bind, [4, t(e.value)];
                                            case 1:
                                                return n = new(r.apply(t7, [void 0, i.sent()])), [3, 3];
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
                                return eZ(function() {
                                    var n, r;
                                    return eJ(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!e.isErr()) return [3, 2];
                                                return r = t9.bind, [4, t(e.error)];
                                            case 1:
                                                return n = new(r.apply(t9, [void 0, i.sent()])), [3, 3];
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
                                return (0, tX._)(r, e) ? r.promise : r
                            }))
                        }
                    }, {
                        key: "orElse",
                        value: function(t) {
                            return new e(this.promise.then(function(n) {
                                if (n.isOk()) return n.cast();
                                var r = t(n.error);
                                return (0, tX._)(r, e) ? r.promise : r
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
                                return new t7(e)
                            }).catch(function(e) {
                                return new t9(n(e))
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
                            return (0, tX._)(t, e) ? t : (0, tX._)(t, Promise) ? e.fromPromiseResult(t) : e.fromResult(t)
                        }
                    }, {
                        key: "fn",
                        value: function(t) {
                            return function() {
                                for (var n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                                return e.fromPromiseResult(t.apply(void 0, t8(r)))
                            }
                        }
                    }, {
                        key: "all",
                        value: function(t) {
                            return new e(Promise.all(t).then(eI.all))
                        }
                    }]), e
                }(),
                nt = function(e) {
                    return new t7(e)
                },
                nn = function(e) {
                    return new t9(e)
                };

            function nr(e, t, n) {
                function r(n, r) {
                    var i, o;
                    for (var l in Object.defineProperty(n, "_zod", {
                            value: null != (i = n._zod) ? i : {},
                            enumerable: !1
                        }), null != (o = n._zod).traits || (o.traits = new Set), n._zod.traits.add(e), t(n, r), a.prototype) l in n || Object.defineProperty(n, l, {
                        value: a.prototype[l].bind(n)
                    });
                    n._zod.constr = a, n._zod.def = r
                }
                var i, o = function(e) {
                    function t() {
                        return t$(this, t), tY(this, t, arguments)
                    }
                    return t2(t, e), t
                }(null != (i = null == n ? void 0 : n.Parent) ? i : Object);

                function a(e) {
                    var t = (null == n ? void 0 : n.Parent) ? new o : this;
                    r(t, e), null != (s = t._zod).deferred || (s.deferred = []);
                    var i = !0,
                        a = !1,
                        l = void 0;
                    try {
                        for (var u, s, c, d = t._zod.deferred[Symbol.iterator](); !(i = (c = d.next()).done); i = !0)(0, c.value)()
                    } catch (e) {
                        a = !0, l = e
                    } finally {
                        try {
                            i || null == d.return || d.return()
                        } finally {
                            if (a) throw l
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
                        return !!((null == n ? void 0 : n.Parent) && (0, tX._)(t, n.Parent)) || (null == t || null == (i = t._zod) || null == (r = i.traits) ? void 0 : r.has(e))
                    }
                }), Object.defineProperty(a, "name", {
                    value: e
                }), a
            }
            Object.freeze({
                status: "aborted"
            }), Symbol("zod_brand");
            var ni = function(e) {
                    function t() {
                        return t$(this, t), tY(this, t, ["Encountered Promise during synchronous parse. Use .parseAsync() instead."])
                    }
                    return t2(t, e), t
                }(t4(Error)),
                no = function(e) {
                    function t(e) {
                        var n;
                        return t$(this, t), (n = tY(this, t, ["Encountered unidirectional transform during encode: ".concat(e)])).name = "ZodEncodeError", n
                    }
                    return t2(t, e), t
                }(t4(Error)),
                na = {};

            function nl(e) {
                return e && Object.assign(na, e), na
            }

            function nu(e, t) {
                return (void 0 === t ? "undefined" : (0, tK._)(t)) === "bigint" ? t.toString() : t
            }

            function ns(e) {
                return {
                    get value() {
                        var t = e();
                        return Object.defineProperty(this, "value", {
                            value: t
                        }), t
                    }
                }
            }

            function nc(e) {
                var t = +!!e.startsWith("^"),
                    n = e.endsWith("$") ? e.length - 1 : e.length;
                return e.slice(t, n)
            }
            var nd = Symbol("evaluating");

            function nf(e, t, n) {
                var r = void 0;
                Object.defineProperty(e, t, {
                    get: function() {
                        if (r !== nd) return void 0 === r && (r = nd, r = n()), r
                    },
                    set: function(n) {
                        Object.defineProperty(e, t, {
                            value: n
                        })
                    },
                    configurable: !0
                })
            }
            var nh = "captureStackTrace" in Error ? Error.captureStackTrace : function() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n]
            };

            function np(e) {
                return e.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")
            }

            function nm(e) {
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
                return (delete e.message, "string" == typeof e.error) ? tl(e0({}, e), {
                    error: function() {
                        return e.error
                    }
                }) : e
            }

            function nv(e) {
                var t, n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 0;
                if (!0 === e.aborted) return !0;
                for (var r = n; r < e.issues.length; r++)
                    if ((null == (t = e.issues[r]) ? void 0 : t.continue) !== !0) return !0;
                return !1
            }

            function ny(e, t) {
                return t.map(function(t) {
                    return null != t.path || (t.path = []), t.path.unshift(e), t
                })
            }

            function ng(e) {
                return "string" == typeof e ? e : null == e ? void 0 : e.message
            }

            function nb(e, t, n) {
                var r, i, o, a, l, u, s, c, d, f, h, p = tl(e0({}, e), {
                    path: null != (r = e.path) ? r : []
                });
                return e.message || (p.message = null != (i = null != (o = null != (a = null != (l = ng(null == (c = e.inst) || null == (s = c._zod.def) || null == (u = s.error) ? void 0 : u.call(s, e))) ? l : ng(null == t || null == (d = t.error) ? void 0 : d.call(t, e))) ? a : ng(null == (f = n.customError) ? void 0 : f.call(n, e))) ? o : ng(null == (h = n.localeError) ? void 0 : h.call(n, e))) ? i : "Invalid input"), delete p.inst, delete p.continue, (null == t ? void 0 : t.reportInput) || delete p.input, p
            }
            ns(function() {
                var e, t;
                if ("u" > typeof navigator && (null == (t = navigator) || null == (e = t.userAgent) ? void 0 : e.includes("Cloudflare"))) return !1;
                try {
                    return Function(""), !0
                } catch (e) {
                    return !1
                }
            });
            var nw = function(e, t) {
                    e.name = "$ZodError", Object.defineProperty(e, "_zod", {
                        value: e._zod,
                        enumerable: !1
                    }), Object.defineProperty(e, "issues", {
                        value: t,
                        enumerable: !1
                    }), e.message = JSON.stringify(t, nu, 2), Object.defineProperty(e, "toString", {
                        value: function() {
                            return e.message
                        },
                        enumerable: !1
                    })
                },
                nE = nr("$ZodError", nw),
                nI = nr("$ZodError", nw, {
                    Parent: Error
                }),
                nS = (e = nI, function(t, n, r, i) {
                    var o = r ? Object.assign(r, {
                            async: !1
                        }) : {
                            async: !1
                        },
                        a = t._zod.run({
                            value: n,
                            issues: []
                        }, o);
                    if ((0, tX._)(a, Promise)) throw new ni;
                    if (a.issues.length) {
                        var l, u = new(null != (l = null == i ? void 0 : i.Err) ? l : e)(a.issues.map(function(e) {
                            return nb(e, o, nl())
                        }));
                        throw nh(u, null == i ? void 0 : i.callee), u
                    }
                    return a.value
                }),
                nP = (t = nI, function(e, n, r, i) {
                    return eZ(function() {
                        var o, a, l, u;
                        return eJ(this, function(s) {
                            switch (s.label) {
                                case 0:
                                    if (o = r ? Object.assign(r, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, a = e._zod.run({
                                            value: n,
                                            issues: []
                                        }, o), !(0, tX._)(a, Promise)) return [3, 2];
                                    return [4, a];
                                case 1:
                                    a = s.sent(), s.label = 2;
                                case 2:
                                    if (a.issues.length) throw nh(u = new(null != (l = null == i ? void 0 : i.Err) ? l : t)(a.issues.map(function(e) {
                                        return nb(e, o, nl())
                                    })), null == i ? void 0 : i.callee), u;
                                    return [2, a.value]
                            }
                        })
                    })()
                }),
                nx = (r = nI, function(e, t, n) {
                    var i = n ? tl(e0({}, n), {
                            async: !1
                        }) : {
                            async: !1
                        },
                        o = e._zod.run({
                            value: t,
                            issues: []
                        }, i);
                    if ((0, tX._)(o, Promise)) throw new ni;
                    return o.issues.length ? {
                        success: !1,
                        error: new(null != r ? r : nE)(o.issues.map(function(e) {
                            return nb(e, i, nl())
                        }))
                    } : {
                        success: !0,
                        data: o.value
                    }
                }),
                nA = (i = nI, function(e, t, n) {
                    return eZ(function() {
                        var r, o;
                        return eJ(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    if (r = n ? Object.assign(n, {
                                            async: !0
                                        }) : {
                                            async: !0
                                        }, o = e._zod.run({
                                            value: t,
                                            issues: []
                                        }, r), !(0, tX._)(o, Promise)) return [3, 2];
                                    return [4, o];
                                case 1:
                                    o = a.sent(), a.label = 2;
                                case 2:
                                    return [2, o.issues.length ? {
                                        success: !1,
                                        error: new i(o.issues.map(function(e) {
                                            return nb(e, r, nl())
                                        }))
                                    } : {
                                        success: !0,
                                        data: o.value
                                    }]
                            }
                        })
                    })()
                });
            RegExp('^[^\\s@"]{1,64}@[^\\s@]{1,255}$', "u");
            var nC = function(e) {
                    var t, n, r = e ? "[\\s\\S]{".concat(null != (t = null == e ? void 0 : e.minimum) ? t : 0, ",").concat(null != (n = null == e ? void 0 : e.maximum) ? n : "", "}") : "[\\s\\S]*";
                    return new RegExp("^".concat(r, "$"))
                },
                nT = /^(?:true|false)$/i,
                nk = nr("$ZodCheck", function(e, t) {
                    var n;
                    null != e._zod || (e._zod = {}), e._zod.def = t, null != (n = e._zod).onattach || (n.onattach = [])
                }),
                n_ = nr("$ZodCheckOverwrite", function(e, t) {
                    nk.init(e, t), e._zod.check = function(e) {
                        e.value = t.tx(e.value)
                    }
                }),
                nO = {
                    major: 4,
                    minor: 1,
                    patch: 11
                },
                nR = nr("$ZodType", function(e, t) {
                    null != e || (e = {}), e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = nO;
                    var n, r = t8(null != (l = e._zod.def.checks) ? l : []);
                    e._zod.traits.has("$ZodCheck") && r.unshift(e);
                    var i = !0,
                        o = !1,
                        a = void 0;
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
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == c.return || c.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    if (0 === r.length) null != (u = e._zod).deferred || (u.deferred = []), null == (n = e._zod.deferred) || n.push(function() {
                        e._zod.run = e._zod.parse
                    });
                    else {
                        var y = function(e, t, n) {
                                var r = nv(e),
                                    i = !0,
                                    o = !1,
                                    a = void 0;
                                try {
                                    for (var l, u, s = t[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) ! function() {
                                        var t = u.value;
                                        if (t._zod.def.when) {
                                            if (!t._zod.def.when(e)) return
                                        } else if (r) return;
                                        var i = e.issues.length,
                                            o = t._zod.check(e);
                                        if ((0, tX._)(o, Promise) && (null == n ? void 0 : n.async) === !1) throw new ni;
                                        if (l || (0, tX._)(o, Promise)) l = (null != l ? l : Promise.resolve()).then(function() {
                                            return eZ(function() {
                                                return eJ(this, function(t) {
                                                    switch (t.label) {
                                                        case 0:
                                                            return [4, o];
                                                        case 1:
                                                            if (t.sent(), e.issues.length === i) return [2];
                                                            return r || (r = nv(e, i)), [2]
                                                    }
                                                })
                                            })()
                                        });
                                        else {
                                            if (e.issues.length === i) return;
                                            r || (r = nv(e, i))
                                        }
                                    }()
                                } catch (e) {
                                    o = !0, a = e
                                } finally {
                                    try {
                                        i || null == s.return || s.return()
                                    } finally {
                                        if (o) throw a
                                    }
                                }
                                return l ? l.then(function() {
                                    return e
                                }) : e
                            },
                            g = function(t, n, i) {
                                if (nv(t)) return t.aborted = !0, t;
                                var o = y(n, r, i);
                                if ((0, tX._)(o, Promise)) {
                                    if (!1 === i.async) throw new ni;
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
                                }, tl(e0({}, n), {
                                    skipChecks: !0
                                }));
                                return (0, tX._)(i, Promise) ? i.then(function(e) {
                                    return g(e, t, n)
                                }) : g(i, t, n)
                            }
                            var o = e._zod.parse(t, n);
                            if ((0, tX._)(o, Promise)) {
                                if (!1 === n.async) throw new ni;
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
                                var n, r = nx(e, t);
                                return r.success ? {
                                    value: r.data
                                } : {
                                    issues: null == (n = r.error) ? void 0 : n.issues
                                }
                            } catch (n) {
                                return nA(e, t).then(function(e) {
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
                nN = nr("$ZodString", function(e, t) {
                    var n, r, i;
                    nR.init(e, t), e._zod.pattern = null != (n = t8(null != (r = null == e || null == (i = e._zod.bag) ? void 0 : i.patterns) ? r : []).pop()) ? n : nC(e._zod.bag), e._zod.parse = function(n, r) {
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
                nL = nr("$ZodBoolean", function(e, t) {
                    nR.init(e, t), e._zod.pattern = nT, e._zod.parse = function(n, r) {
                        if (t.coerce) try {
                            n.value = !!n.value
                        } catch (e) {}
                        var i = n.value;
                        return "boolean" == typeof i || n.issues.push({
                            expected: "boolean",
                            code: "invalid_type",
                            input: i,
                            inst: e
                        }), n
                    }
                });

            function nB(e, t, n) {
                if (e.issues.length) {
                    var r;
                    (r = t.issues).push.apply(r, t8(ny(n, e.issues)))
                }
                t.value[n] = e.value
            }
            var nU = nr("$ZodArray", function(e, t) {
                nR.init(e, t), e._zod.parse = function(n, r) {
                    var i = function(e) {
                            var i = o[e],
                                l = t.element._zod.run({
                                    value: i,
                                    issues: []
                                }, r);
                            (0, tX._)(l, Promise) ? a.push(l.then(function(t) {
                                return nB(t, n, e)
                            })): nB(l, n, e)
                        },
                        o = n.value;
                    if (!Array.isArray(o)) return n.issues.push({
                        expected: "array",
                        code: "invalid_type",
                        input: o,
                        inst: e
                    }), n;
                    n.value = Array(o.length);
                    for (var a = [], l = 0; l < o.length; l++) i(l);
                    return a.length ? Promise.all(a).then(function() {
                        return n
                    }) : n
                }
            });

            function nD(e, t, n, r) {
                if (e.issues.length) {
                    var i;
                    (i = t.issues).push.apply(i, t8(ny(n, e.issues)))
                }
                void 0 === e.value ? n in r && (t.value[n] = void 0) : t.value[n] = e.value
            }
            var nM = nr("$ZodObject", function(e, t) {
                nR.init(e, t);
                var n, r = Object.getOwnPropertyDescriptor(t, "shape");
                if (!(null == r ? void 0 : r.get)) {
                    var i = t.shape;
                    Object.defineProperty(t, "shape", {
                        get: function() {
                            var e = e0({}, i);
                            return Object.defineProperty(t, "shape", {
                                value: e
                            }), e
                        }
                    })
                }
                var o = ns(function() {
                    return function(e) {
                        var t, n = Object.keys(e.shape),
                            r = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, l = n[Symbol.iterator](); !(r = (a = l.next()).done); r = !0) {
                                var u, s, c, d, f = a.value;
                                if (!(null == (d = e.shape) || null == (c = d[f]) || null == (s = c._zod) || null == (u = s.traits) ? void 0 : u.has("$ZodType"))) throw Error('Invalid element at key "'.concat(f, '": expected a Zod schema'))
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                r || null == l.return || l.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                        var h = Object.keys(t = e.shape).filter(function(e) {
                            return "optional" === t[e]._zod.optin && "optional" === t[e]._zod.optout
                        });
                        return tl(e0({}, e), {
                            keys: n,
                            keySet: new Set(n),
                            numKeys: n.length,
                            optionalKeys: new Set(h)
                        })
                    }(t)
                });
                nf(e._zod, "propValues", function() {
                    var e = t.shape,
                        n = {};
                    for (var r in e) {
                        var i = e[r]._zod;
                        if (i.values) {
                            null != n[r] || (n[r] = new Set);
                            var o = !0,
                                a = !1,
                                l = void 0;
                            try {
                                for (var u, s, c = i.values[Symbol.iterator](); !(o = (s = c.next()).done); o = !0) {
                                    var d = s.value;
                                    n[r].add(d)
                                }
                            } catch (e) {
                                a = !0, l = e
                            } finally {
                                try {
                                    o || null == c.return || c.return()
                                } finally {
                                    if (a) throw l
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
                    if (!((void 0 === (f = i) ? "undefined" : (0, tK._)(f)) === "object" && null !== f && !Array.isArray(f))) return t.issues.push({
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
                            (0, tX._)(n, Promise) ? l.push(n.then(function(n) {
                                return nD(n, t, e, i)
                            })): nD(n, t, e, i)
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
                    return a ? function(e, t, n, r, i, o) {
                        var a = [],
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
                                    if ("never" === s) return a.push(i);
                                    var o = u.run({
                                        value: t[i],
                                        issues: []
                                    }, r);
                                    (0, tX._)(o, Promise) ? e.push(o.then(function(e) {
                                        return nD(e, n, i, t)
                                    })): nD(o, n, i, t)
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
                    }(l, i, t, r, o.value, e) : l.length ? Promise.all(l).then(function() {
                        return t
                    }) : t
                }
            });

            function nj(e, t, n, r) {
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var l, u = e[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) {
                        var s = l.value;
                        if (0 === s.issues.length) return t.value = s.value, t
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        i || null == u.return || u.return()
                    } finally {
                        if (o) throw a
                    }
                }
                var c = e.filter(function(e) {
                    return !nv(e)
                });
                return 1 === c.length ? (t.value = c[0].value, c[0]) : (t.issues.push({
                    code: "invalid_union",
                    input: t.value,
                    inst: n,
                    errors: e.map(function(e) {
                        return e.issues.map(function(e) {
                            return nb(e, r, nl())
                        })
                    })
                }), t)
            }
            var nF = nr("$ZodUnion", function(e, t) {
                    nR.init(e, t), nf(e._zod, "optin", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optin
                        }) ? "optional" : void 0
                    }), nf(e._zod, "optout", function() {
                        return t.options.some(function(e) {
                            return "optional" === e._zod.optout
                        }) ? "optional" : void 0
                    }), nf(e._zod, "values", function() {
                        if (t.options.every(function(e) {
                                return e._zod.values
                            })) return new Set(t.options.flatMap(function(e) {
                            return Array.from(e._zod.values)
                        }))
                    }), nf(e._zod, "pattern", function() {
                        if (t.options.every(function(e) {
                                return e._zod.pattern
                            })) {
                            var e = t.options.map(function(e) {
                                return e._zod.pattern
                            });
                            return new RegExp("^(".concat(e.map(function(e) {
                                return nc(e.source)
                            }).join("|"), ")$"))
                        }
                    });
                    var n = 1 === t.options.length,
                        r = t.options[0]._zod.run;
                    e._zod.parse = function(i, o) {
                        if (n) return r(i, o);
                        var a = !1,
                            l = [],
                            u = !0,
                            s = !1,
                            c = void 0;
                        try {
                            for (var d, f = t.options[Symbol.iterator](); !(u = (d = f.next()).done); u = !0) {
                                var h = d.value._zod.run({
                                    value: i.value,
                                    issues: []
                                }, o);
                                if ((0, tX._)(h, Promise)) l.push(h), a = !0;
                                else {
                                    if (0 === h.issues.length) return h;
                                    l.push(h)
                                }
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
                        return a ? Promise.all(l).then(function(t) {
                            return nj(t, i, e, o)
                        }) : nj(l, i, e, o)
                    }
                }),
                nH = nr("$ZodLiteral", function(e, t) {
                    if (nR.init(e, t), 0 === t.values.length) throw Error("Cannot create literal schema with no valid values");
                    e._zod.values = new Set(t.values), e._zod.pattern = new RegExp("^(".concat(t.values.map(function(e) {
                        return "string" == typeof e ? np(e) : e ? np(e.toString()) : String(e)
                    }).join("|"), ")$")), e._zod.parse = function(n, r) {
                        var i = n.value;
                        return e._zod.values.has(i) || n.issues.push({
                            code: "invalid_value",
                            values: t.values,
                            input: i,
                            inst: e
                        }), n
                    }
                }),
                nG = nr("$ZodTransform", function(e, t) {
                    nR.init(e, t), e._zod.parse = function(n, r) {
                        if ("backward" === r.direction) throw new no(e.constructor.name);
                        var i = t.transform(n.value, n);
                        if (r.async) return ((0, tX._)(i, Promise) ? i : Promise.resolve(i)).then(function(e) {
                            return n.value = e, n
                        });
                        if ((0, tX._)(i, Promise)) throw new ni;
                        return n.value = i, n
                    }
                });

            function nz(e, t) {
                return e.issues.length && void 0 === t ? {
                    issues: [],
                    value: void 0
                } : e
            }
            var nW = nr("$ZodOptional", function(e, t) {
                    nR.init(e, t), e._zod.optin = "optional", e._zod.optout = "optional", nf(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(t8(t.innerType._zod.values).concat([void 0])) : void 0
                    }), nf(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(nc(e.source), ")?$")) : void 0
                    }), e._zod.parse = function(e, n) {
                        if ("optional" === t.innerType._zod.optin) {
                            var r = t.innerType._zod.run(e, n);
                            return (0, tX._)(r, Promise) ? r.then(function(t) {
                                return nz(t, e.value)
                            }) : nz(r, e.value)
                        }
                        return void 0 === e.value ? e : t.innerType._zod.run(e, n)
                    }
                }),
                nV = nr("$ZodNullable", function(e, t) {
                    nR.init(e, t), nf(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), nf(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), nf(e._zod, "pattern", function() {
                        var e = t.innerType._zod.pattern;
                        return e ? new RegExp("^(".concat(nc(e.source), "|null)$")) : void 0
                    }), nf(e._zod, "values", function() {
                        return t.innerType._zod.values ? new Set(t8(t.innerType._zod.values).concat([null])) : void 0
                    }), e._zod.parse = function(e, n) {
                        return null === e.value ? e : t.innerType._zod.run(e, n)
                    }
                }),
                nq = nr("$ZodCatch", function(e, t) {
                    nR.init(e, t), nf(e._zod, "optin", function() {
                        return t.innerType._zod.optin
                    }), nf(e._zod, "optout", function() {
                        return t.innerType._zod.optout
                    }), nf(e._zod, "values", function() {
                        return t.innerType._zod.values
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) return t.innerType._zod.run(e, n);
                        var r = t.innerType._zod.run(e, n);
                        return (0, tX._)(r, Promise) ? r.then(function(r) {
                            return e.value = r.value, r.issues.length && (e.value = t.catchValue(tl(e0({}, e), {
                                error: {
                                    issues: r.issues.map(function(e) {
                                        return nb(e, n, nl())
                                    })
                                },
                                input: e.value
                            })), e.issues = []), e
                        }) : (e.value = r.value, r.issues.length && (e.value = t.catchValue(tl(e0({}, e), {
                            error: {
                                issues: r.issues.map(function(e) {
                                    return nb(e, n, nl())
                                })
                            },
                            input: e.value
                        })), e.issues = []), e)
                    }
                }),
                nK = nr("$ZodPipe", function(e, t) {
                    nR.init(e, t), nf(e._zod, "values", function() {
                        return t.in._zod.values
                    }), nf(e._zod, "optin", function() {
                        return t.in._zod.optin
                    }), nf(e._zod, "optout", function() {
                        return t.out._zod.optout
                    }), nf(e._zod, "propValues", function() {
                        return t.in._zod.propValues
                    }), e._zod.parse = function(e, n) {
                        if ("backward" === n.direction) {
                            var r = t.out._zod.run(e, n);
                            return (0, tX._)(r, Promise) ? r.then(function(e) {
                                return nZ(e, t.in, n)
                            }) : nZ(r, t.in, n)
                        }
                        var i = t.in._zod.run(e, n);
                        return (0, tX._)(i, Promise) ? i.then(function(e) {
                            return nZ(e, t.out, n)
                        }) : nZ(i, t.out, n)
                    }
                });

            function nZ(e, t, n) {
                return e.issues.length ? (e.aborted = !0, e) : t._zod.run({
                    value: e.value,
                    issues: e.issues
                }, n)
            }
            var nJ = nr("$ZodCodec", function(e, t) {
                nR.init(e, t), nf(e._zod, "values", function() {
                    return t.in._zod.values
                }), nf(e._zod, "optin", function() {
                    return t.in._zod.optin
                }), nf(e._zod, "optout", function() {
                    return t.out._zod.optout
                }), nf(e._zod, "propValues", function() {
                    return t.in._zod.propValues
                }), e._zod.parse = function(e, n) {
                    if ("forward" === (n.direction || "forward")) {
                        var r = t.in._zod.run(e, n);
                        return (0, tX._)(r, Promise) ? r.then(function(e) {
                            return nY(e, t, n)
                        }) : nY(r, t, n)
                    }
                    var i = t.out._zod.run(e, n);
                    return (0, tX._)(i, Promise) ? i.then(function(e) {
                        return nY(e, t, n)
                    }) : nY(i, t, n)
                }
            });

            function nY(e, t, n) {
                if (e.issues.length) return e.aborted = !0, e;
                if ("forward" === (n.direction || "forward")) {
                    var r = t.transform(e.value, e);
                    return (0, tX._)(r, Promise) ? r.then(function(r) {
                        return nX(e, r, t.out, n)
                    }) : nX(e, r, t.out, n)
                }
                var i = t.reverseTransform(e.value, e);
                return (0, tX._)(i, Promise) ? i.then(function(r) {
                    return nX(e, r, t.in, n)
                }) : nX(e, i, t.in, n)
            }

            function nX(e, t, n, r) {
                return e.issues.length ? (e.aborted = !0, e) : n._zod.run({
                    value: t,
                    issues: e.issues
                }, r)
            }

            function n$(e, t) {
                var n, r, i, o, a, l = nm(t),
                    u = null != (n = l.truthy) ? n : ["true", "1", "yes", "on", "y", "enabled"],
                    s = null != (r = l.falsy) ? r : ["false", "0", "no", "off", "n", "disabled"];
                "sensitive" !== l.case && (u = u.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }), s = s.map(function(e) {
                    return "string" == typeof e ? e.toLowerCase() : e
                }));
                var c = new Set(u),
                    d = new Set(s),
                    f = null != (i = e.Codec) ? i : nJ,
                    h = null != (o = e.Boolean) ? o : nL,
                    p = new f({
                        type: "pipe",
                        in: new(null != (a = e.String) ? a : nN)({
                            type: "string",
                            error: l.error
                        }),
                        out: new h({
                            type: "boolean",
                            error: l.error
                        }),
                        transform: function(e, t) {
                            var n = e;
                            return "sensitive" !== l.case && (n = n.toLowerCase()), !!c.has(n) || !d.has(n) && (t.issues.push({
                                code: "invalid_value",
                                expected: "stringbool",
                                values: t8(c).concat(t8(d)),
                                input: t.value,
                                inst: p,
                                continue: !1
                            }), {})
                        },
                        reverseTransform: function(e, t) {
                            return !0 === e ? u[0] || "true" : s[0] || "false"
                        },
                        error: l.error
                    });
                return p
            }
            Symbol("ZodOutput"), Symbol("ZodInput");
            var nQ = nr("ZodMiniType", function(e, t) {
                    if (!e._zod) throw Error("Uninitialized schema in ZodMiniType.");
                    nR.init(e, t), e.def = t, e.type = t.type, e.parse = function(t, n) {
                        return nS(e, t, n, {
                            callee: e.parse
                        })
                    }, e.safeParse = function(t, n) {
                        return nx(e, t, n)
                    }, e.parseAsync = function(t, n) {
                        return eZ(function() {
                            return eJ(this, function(r) {
                                return [2, nP(e, t, n, {
                                    callee: e.parseAsync
                                })]
                            })
                        })()
                    }, e.safeParseAsync = function(t, n) {
                        return eZ(function() {
                            return eJ(this, function(r) {
                                return [2, nA(e, t, n)]
                            })
                        })()
                    }, e.check = function() {
                        for (var n, r = arguments.length, i = Array(r), o = 0; o < r; o++) i[o] = arguments[o];
                        return e.clone(tl(e0({}, t), {
                            checks: t8(null != (n = t.checks) ? n : []).concat(t8(i.map(function(e) {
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
                n0 = nr("ZodMiniString", function(e, t) {
                    nN.init(e, t), nQ.init(e, t)
                });

            function n1(e) {
                return new n0(e0({
                    type: "string"
                }, nm(e)))
            }
            var n2 = nr("ZodMiniBoolean", function(e, t) {
                    nL.init(e, t), nQ.init(e, t)
                }),
                n3 = nr("ZodMiniArray", function(e, t) {
                    nU.init(e, t), nQ.init(e, t)
                }),
                n4 = nr("ZodMiniObject", function(e, t) {
                    nM.init(e, t), nQ.init(e, t), nf(e, "shape", function() {
                        return t.shape
                    })
                });

            function n5(e, t) {
                return new n4(e0({
                    type: "object",
                    shape: null != e ? e : {}
                }, nm(t)))
            }
            var n6 = nr("ZodMiniUnion", function(e, t) {
                    nF.init(e, t), nQ.init(e, t)
                }),
                n8 = nr("ZodMiniLiteral", function(e, t) {
                    nH.init(e, t), nQ.init(e, t)
                }),
                n7 = nr("ZodMiniTransform", function(e, t) {
                    nG.init(e, t), nQ.init(e, t)
                });

            function n9(e) {
                return new n7({
                    type: "transform",
                    transform: e
                })
            }
            var re = nr("ZodMiniOptional", function(e, t) {
                    nW.init(e, t), nQ.init(e, t)
                }),
                rt = nr("ZodMiniNullable", function(e, t) {
                    nV.init(e, t), nQ.init(e, t)
                }),
                rn = nr("ZodMiniCatch", function(e, t) {
                    nq.init(e, t), nQ.init(e, t)
                });

            function rr(e, t) {
                return new rn({
                    type: "catch",
                    innerType: e,
                    catchValue: "function" == typeof t ? t : function() {
                        return t
                    }
                })
            }
            var ri = nr("ZodMiniPipe", function(e, t) {
                nK.init(e, t), nQ.init(e, t)
            });

            function ro(e, t) {
                return new ri({
                    type: "pipe",
                    in: e,
                    out: t
                })
            }
            var ra = nr("ZodMiniCodec", function(e, t) {
                    ri.init(e, t), nJ.init(e, t)
                }),
                rl = window.Roblox["core-lib"].index,
                ru = n(848),
                rs = function(e) {
                    function t(e) {
                        var n;
                        return t$(this, t), eQ(n = tY(this, t, [e.error.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return t2(t, e), t
                }(t4(Error)),
                rc = function(e) {
                    function t(e) {
                        var n;
                        return t$(this, t), eQ(n = tY(this, t, [e.message, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return t2(t, e), t
                }(t4(Error)),
                rd = function(e) {
                    var t;
                    try {
                        t = JSON.parse(e)
                    } catch (e) {
                        return nn(new rs({
                            code: "Syntax",
                            error: e
                        }))
                    }
                    if (null != t && (void 0 === t ? "undefined" : (0, tK._)(t)) === "object") try {
                        (0, ru.scan)(t)
                    } catch (e) {
                        return nn(new rs({
                            code: "PrototypeProperty",
                            error: e
                        }))
                    }
                    return nt(t)
                },
                rf = function(e, t) {
                    try {
                        return nt(JSON.stringify(e, void 0, t))
                    } catch (e) {
                        return nn(new rc(e))
                    }
                },
                rh = function(e, t) {
                    return e4.Url.parse("".concat(e.replace(/\/+$/, "")).concat(t)).getOrThrow()
                },
                rp = n5({
                    status: n1()
                }),
                rm = ["Unknown", "BootstrapperInstalling", "AppStarted", "AcquiringGame", "JoiningGame", "InGame", "LeftGame"],
                rv = function(e) {
                    return (0, rl.tryCatch)(function() {
                        return rh(e2().matchmakingApi, "/v1/client-status")
                    }, function(e) {
                        return (0, tX._)(e, Error) ? e : Error(String(e))
                    }).andThenAsync(function(t) {
                        return e3.get(t, rp, tl(e0({}, e), {
                            credentials: "include"
                        }))
                    }).map(function(e) {
                        var t, n = e.status;
                        return null != (t = rm.find(function(e) {
                            return e === n
                        })) ? t : "Unknown"
                    })
                },
                ry = function() {
                    return eZ(function() {
                        var e, t, n, r;
                        return eJ(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return [4, e3.getUntyped(rh(e2().authApi, "/v1/client-assertion/"), {
                                        credentials: "include"
                                    })];
                                case 1:
                                    return t = i.sent(), [4, e3.fetch(rh(e2().authApi, "/v1/authentication-ticket/"), {
                                        method: "POST",
                                        credentials: "include",
                                        headers: {
                                            "content-type": "application/json"
                                        },
                                        body: rf(null != (e = t.isOk() ? t.value : null) ? e : {}).getOrThrow()
                                    })];
                                case 2:
                                    if ((n = i.sent()).isErr() || !(r = n.value.headers.get("rbx-authentication-ticket"))) return [2, void 0];
                                    return [2, r]
                            }
                        })
                    })()
                },
                rg = ["android", "ios", "xbox", "uwp", "amazon", "win32", "universalApp", "unknown"],
                rb = new Map(rg.map(function(e) {
                    return [e.toLowerCase(), e]
                })),
                rw = function(e) {
                    var t, n;
                    return null != (t = rb.get(null != (n = null == e ? void 0 : e.trim().toLowerCase()) ? n : "")) ? t : "unknown"
                },
                rE = rr((O = [new n2(e0({
                    type: "boolean"
                }, nm(void 0))), function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return n$.apply(void 0, [{
                        Codec: ra,
                        Boolean: n2,
                        String: n0
                    }].concat(t8(t)))
                }({
                    truthy: ["true"],
                    falsy: ["false"]
                })], new n6(e0({
                    type: "union",
                    options: O
                }, nm(void 0)))), !1),
                rI = function(e, t) {
                    var n = new Map(e.map(function(e) {
                        return [e.toLowerCase(), e]
                    }));
                    return ro(rr(n1().check(new n_({
                        check: "overwrite",
                        tx: function(e) {
                            return e.toLowerCase()
                        }
                    })), t.toLowerCase()), n9(function(e) {
                        var r;
                        return null != (r = n.get(e)) ? r : t
                    }))
                },
                rS = {
                    isUwpApp: "isUWPApp",
                    isPcgdkApp: "isPcGdkApp"
                },
                rP = n5({
                    browser: rI(["chrome", "edge", "firefox", "safari", "unknown"], "unknown"),
                    operatingSystem: rI(["ios", "android", "osx", "windows", "windowsPhone", "xboxOne", "xboxOneSTx", "playStation", "chromeOS", "unknown"], "unknown"),
                    deviceType: rI(["computer", "tablet", "phone", "console", "vr", "unknown"], "unknown"),
                    appType: rI(rg, "unknown"),
                    isInApp: rE,
                    isDesktop: rE,
                    isPhone: rE,
                    isTablet: rE,
                    isConsole: rE,
                    isAndroidApp: rE,
                    isIosApp: rE,
                    isUWPApp: rE,
                    isXboxApp: rE,
                    isAmazonApp: rE,
                    isWin32App: rE,
                    isStudio: rE,
                    isIosDevice: rE,
                    isAndroidDevice: rE,
                    isUniversalApp: rE,
                    isChromeOs: rE,
                    isSamsungGalaxyStoreApp: rE,
                    isPcGdkApp: rE,
                    isMac: rE,
                    isWindows: rE
                }),
                rx = Object.assign(ro(n9(function(e) {
                    if (!((void 0 === e ? "undefined" : (0, tK._)(e)) === "object" && null != e && !Array.isArray(e))) return e;
                    var t = e0({}, e),
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = Object.entries(rS)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var l = tW(o.value, 2),
                                u = l[0],
                                s = l[1];
                            void 0 === t[s] && void 0 !== t[u] && (t[s] = t[u])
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
                }), rP), {
                    shape: rP.shape
                }),
                rA = {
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
                rC = function() {
                    if (null == tB) return rA;
                    var e = tB.querySelector('meta[name="device-meta"]');
                    if (null != e) {
                        var t, n, r = rx.safeParse(e.dataset);
                        if (r.success) return tl(e0({}, r.data), {
                            browser: "unknown" === r.data.browser ? (t = null != (n = null == tU ? void 0 : tU.userAgent) ? n : "", /Firefox\/|FxiOS\//i.test(t) ? "firefox" : /Edg(?:e|A|iOS)?\//i.test(t) ? "edge" : /Chrome\/|CriOS\//i.test(t) ? "chrome" : /Safari\//i.test(t) ? "safari" : "unknown") : r.data.browser
                        })
                    }
                    return rA
                },
                rT = function() {
                    try {
                        var e = rC(),
                            t = e.isDesktop,
                            n = e.isInApp,
                            r = e.operatingSystem,
                            i = tq();
                        return t && !n && ("windows" === r || "osx" === r) && (i === tV.Chrome || i === tV.Edge || i === tV.Firefox)
                    } catch (e) {
                        return !1
                    }
                },
                rk = ["none", "blur", "blurFocus", "blurFocusBlur"],
                r_ = function() {
                    try {
                        return (null == tB ? void 0 : tB.visibilityState) === "hidden" || (null == tB ? void 0 : tB.hasFocus()) === !1
                    } catch (e) {
                        return !1
                    }
                },
                rO = function() {
                    if (r_()) {
                        var e = {
                            focusSignal: "unfocusedAtStart"
                        };
                        return {
                            stop: function() {
                                return e
                            }
                        }
                    }
                    var t = Date.now(),
                        n = [],
                        r = function() {
                            (0 === n.length || 2 === n.length) && n.push(Date.now() - t)
                        },
                        i = function() {
                            1 === n.length && n.push(Date.now() - t)
                        },
                        o = function() {
                            (null == tB ? void 0 : tB.visibilityState) === "hidden" ? r(): i()
                        },
                        a = null;
                    try {
                        null == tL || tL.addEventListener("blur", r), null == tL || tL.addEventListener("focus", i), null == tB || tB.addEventListener("visibilitychange", o)
                    } catch (e) {}
                    return {
                        stop: function() {
                            if (null == a) {
                                try {
                                    null == tL || tL.removeEventListener("blur", r), null == tL || tL.removeEventListener("focus", i), null == tB || tB.removeEventListener("visibilitychange", o)
                                } catch (e) {}
                                var e, t = tW(n, 3),
                                    l = t[0],
                                    u = t[1],
                                    s = t[2];
                                a = e0({
                                    focusSignal: null != (e = rk[n.length]) ? e : "blurFocusBlur"
                                }, null == l ? {} : {
                                    firstBlurMs: l
                                }, null == u ? {} : {
                                    focusBackMs: u
                                }, null == s ? {} : {
                                    secondBlurMs: s
                                })
                            }
                            return a
                        }
                    }
                },
                rR = function(e) {
                    var t, n = "".concat(e, "="),
                        r = null == (t = document.cookie.split("; ").find(function(e) {
                            return e.startsWith(n)
                        })) ? void 0 : t.slice(n.length);
                    return null == r ? null : {
                        name: e,
                        value: decodeURIComponent(r)
                    }
                },
                rN = function(e, t, n) {
                    var r, i = null == n.sameSite ? "" : ";samesite=".concat(n.sameSite),
                        o = null == n.domain ? "" : ";domain=".concat(n.domain),
                        a = ";path=".concat(null != (r = n.path) ? r : "/"),
                        l = null == n.expires ? "" : ";expires=".concat(n.expires.toUTCString()),
                        u = null == n.maxAge ? "" : ";max-age=".concat(n.maxAge);
                    document.cookie = "".concat(e, "=").concat(encodeURIComponent(t), ";secure").concat(i).concat(o).concat(a).concat(l).concat(u)
                },
                rL = function(e, t, n) {
                    rN(e, t, n)
                },
                rB = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : 10,
                        n = Number.parseInt(e, t);
                    return Number.isNaN(n) ? null : n
                },
                rU = ["installed", "not-installed", "unknown"],
                rD = function(e) {
                    if (!/^\d+$/.test(e)) return null;
                    var t = rB(e);
                    return null != t && Number.isSafeInteger(t) ? t : null
                },
                rM = function(e) {
                    var t = e.state,
                        n = e.updatedAt;
                    return "".concat("v2", ".").concat(t, ".").concat(n)
                },
                rj = function(e) {
                    var t = e.split(".");
                    if (3 !== t.length) return null;
                    var n = tW(t, 3),
                        r = n[0],
                        i = n[1],
                        o = n[2],
                        a = rD(void 0 === o ? "" : o);
                    return (void 0 === r ? "" : r) === "v2" && (0, rl.arrayIncludes)(rU, i) && null != a ? {
                        state: i,
                        updatedAt: a
                    } : null
                },
                rF = {
                    writeEnabled: !0,
                    minTrustedUpdatedAt: 0,
                    notInstalledTtlSeconds: 1209600
                },
                rH = function() {
                    return rF
                },
                rG = "RBXAppInstallState",
                rz = function() {
                    return {
                        state: "unknown"
                    }
                },
                rW = function() {
                    return Math.floor(Date.now() / 1e3)
                },
                rV = function() {
                    try {
                        var e, t, n, r = null == (n = rR(rG)) ? void 0 : n.value,
                            i = null == r ? null : rj(r);
                        if (null == i || (e = rH(), t = rW(), !(i.updatedAt >= e.minTrustedUpdatedAt) || !(i.updatedAt <= t + 86400))) return rz();
                        return e0({}, i)
                    } catch (e) {
                        return rz()
                    }
                },
                rq = function(e, t) {
                    var n, r, i = rM(e);
                    try {
                        return rL(rG, i, {
                            domain: ".".concat(e2().domain),
                            path: "/",
                            sameSite: "lax",
                            maxAge: (n = e.state, "installed" === n ? 3456e4 : t.notInstalledTtlSeconds)
                        }), (null == (r = rR(rG)) ? void 0 : r.value) === i
                    } catch (e) {
                        return !1
                    }
                },
                rK = new Set,
                rZ = function() {
                    try {
                        var e = null == tL ? void 0 : tL.BroadcastChannel;
                        return null == e ? null : new e("rbx-install-prediction")
                    } catch (e) {
                        return null
                    }
                },
                rJ = function(e) {
                    var t = rZ();
                    return null == t || t.addEventListener("message", e),
                        function() {
                            null == t || t.close()
                        }
                },
                rY = function(e) {
                    var t = !0,
                        n = !1,
                        r = void 0;
                    try {
                        for (var i, o = rK[Symbol.iterator](); !(t = (i = o.next()).done); t = !0) {
                            var a = i.value;
                            try {
                                a(e)
                            } catch (e) {}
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
                    var l = rZ();
                    try {
                        null == l || l.postMessage(null)
                    } catch (e) {} finally {
                        null == l || l.close()
                    }
                },
                rX = function(e, t, n) {
                    var r = rH();
                    if (r.writeEnabled) {
                        var i = rV(),
                            o = {
                                state: e,
                                updatedAt: rW()
                            },
                            a = rq(o, r);
                        rY(tl(e0({
                            from: i.state,
                            to: o.state,
                            cause: t
                        }, (null == n ? void 0 : n.joinAttemptId) == null ? {} : {
                            joinAttemptId: n.joinAttemptId
                        }, (null == n ? void 0 : n.generation) == null ? {} : {
                            generation: n.generation
                        }), {
                            persisted: a
                        }))
                    }
                },
                r$ = function(e, t) {
                    rX("confirmed" === e ? "installed" : "not-installed", e, t)
                },
                rQ = function(e) {
                    rX("unknown", "handler-present", e)
                },
                r0 = {
                    onOutcome: function() {},
                    onClick: function() {},
                    onAppRunningCheck: function() {},
                    onFallbackDialogAction: function() {}
                },
                r1 = r0,
                r2 = function(e) {
                    r1 = null != e ? e : r0
                },
                r3 = function(e) {
                    return function(t) {
                        try {
                            e(r1, t)
                        } catch (e) {}
                    }
                },
                r4 = {
                    onOutcome: r3(function(e, t) {
                        e.onOutcome(t)
                    }),
                    onClick: r3(function(e, t) {
                        e.onClick(t)
                    }),
                    onAppRunningCheck: r3(function(e, t) {
                        e.onAppRunningCheck(t)
                    }),
                    onFallbackDialogAction: r3(function(e, t) {
                        e.onFallbackDialogAction(t)
                    })
                },
                r5 = 0,
                r6 = null,
                r8 = function(e) {
                    return null != e && !e.finished.aborted
                },
                r7 = function(e) {
                    return null == e.noLabelReason || e.hasDialog && "loading" === e.dialogStatus && (null == e.watch || null != e.watch.listener)
                },
                r9 = function(e, t) {
                    if (e.dialogStatus !== t) {
                        e.dialogStatus = t;
                        try {
                            var n, r;
                            null == (r = e.watch) || null == (n = r.listener) || n.call(r, t)
                        } catch (e) {}
                    }
                },
                ie = function(e, t) {
                    null != e.noLabelReason || (e.noLabelReason = t), r7(e) || e.stop(e.noLabelReason)
                },
                it = function(e) {
                    var t;
                    (void 0 === (t = e.data) ? "undefined" : (0, tK._)(t)) === "object" && null != t && "type" in t && ("launch" === t.type || "webPlay" === t.type) && r8(r6) && ie(r6, "webPlay" === e.data.type ? "webPlay" : "otherTab")
                },
                ir = function() {
                    if (void 0 === eS) try {
                        var e = null == tL ? void 0 : tL.BroadcastChannel;
                        null == (eS = null == e ? null : new e("rbx-install-status")) || eS.addEventListener("message", it)
                    } catch (e) {
                        eS = null
                    }
                    return eS
                },
                ii = function(e) {
                    try {
                        var t;
                        null == (t = ir()) || t.postMessage(e)
                    } catch (e) {}
                },
                io = function(e) {
                    return r5 += 1, r8(r6) && r6.stop("deepLink" === e ? "deepLink" : "superseded"), ii({
                        type: "launch"
                    }), r5
                },
                ia = function() {
                    r8(r6) && ie(r6, "webPlay"), ii({
                        type: "webPlay"
                    })
                },
                il = function(e) {
                    var t = e.generation,
                        n = e.joinAttemptId,
                        r = e.signal,
                        i = e.launched,
                        o = void 0 === i ? Promise.resolve() : i,
                        a = e.hasDialog,
                        l = void 0 !== a && a,
                        u = e.predictionAtClick,
                        s = Date.now(),
                        c = rT();
                    return new Promise(function(e) {
                        var i = new AbortController,
                            a = tl(e0({
                                generation: t
                            }, null == n ? {} : {
                                joinAttemptId: n
                            }), {
                                hasDialog: l,
                                dialogStatus: "loading",
                                finished: i.signal,
                                stop: function() {}
                            }),
                            d = function() {
                                return i.signal.aborted
                            },
                            f = null,
                            h = function() {
                                var e;
                                return c ? null != (e = null == f ? void 0 : f.stop()) ? e : {
                                    focusSignal: "notWatched"
                                } : {
                                    focusSignal: "unsupported"
                                }
                            },
                            p = function() {
                                a.stop("closed")
                            },
                            m = function() {
                                a.stop("aborted")
                            },
                            v = function(o, l) {
                                if (!d()) {
                                    i.abort();
                                    var s = h();
                                    null == tL || tL.removeEventListener("pagehide", p), null == r || r.removeEventListener("abort", m), "loading" === a.dialogStatus && r9(a, "notStarted");
                                    var c = e0({
                                        generation: t
                                    }, null == n ? {} : {
                                        joinAttemptId: n
                                    });
                                    "no-label" !== o.outcome ? r$(o.outcome, c) : "handlerPresent" === o.noLabelReason && rQ(c), r4.onOutcome(e0(tl(e0({}, o, l, s, null == u ? {} : {
                                        predictionAtClick: u
                                    }), {
                                        generation: t
                                    }), null == n ? {} : {
                                        joinAttemptId: n
                                    })), e(o.outcome)
                                }
                            };
                        a.stop = function(e) {
                            v({
                                outcome: "no-label",
                                noLabelReason: e
                            })
                        };
                        var y = function(e) {
                                return null == a.noLabelReason ? {
                                    outcome: e
                                } : {
                                    outcome: "no-label",
                                    noLabelReason: a.noLabelReason
                                }
                            },
                            g = function(e) {
                                var t;
                                return (t = i.signal, ne.fromExecutor(function(n) {
                                    if (t.aborted) return void n(nn(t5.fromSignal(t)));
                                    var r = setTimeout(function() {
                                        n(nt(null))
                                    }, e);
                                    t.addEventListener("abort", function() {
                                        clearTimeout(r), n(nn(t5.fromSignal(t)))
                                    }, {
                                        once: !0
                                    })
                                })).promise
                            };
                        t !== r5 ? v({
                            outcome: "no-label",
                            noLabelReason: "superseded"
                        }) : (null == r ? void 0 : r.aborted) === !0 ? v({
                            outcome: "no-label",
                            noLabelReason: "aborted"
                        }) : (r6 = a, null == tL || tL.addEventListener("pagehide", p), null == r || r.addEventListener("abort", m), eZ(function() {
                            var e, t, n, r, l;
                            return eJ(this, function(u) {
                                switch (u.label) {
                                    case 0:
                                        return [4, Promise.race([o.then(function() {
                                            return !0
                                        }, function() {
                                            return !1
                                        }), g(5e3).then(function() {
                                            return !1
                                        })])];
                                    case 1:
                                        if (e = u.sent(), d()) return [2];
                                        if (!e) return v({
                                            outcome: "no-label",
                                            noLabelReason: "error"
                                        }), [2];
                                        c && (f = rO()), t = 0, u.label = 2;
                                    case 2:
                                        if (!(t < 3)) return [3, 7];
                                        if (!(t > 0)) return [3, 4];
                                        return [4, g(2500)];
                                    case 3:
                                        u.sent(), u.label = 4;
                                    case 4:
                                        if (d()) return [2];
                                        if (!r7(a)) return [3, 7];
                                        return [4, rv({
                                            signal: i.signal
                                        })];
                                    case 5:
                                        if (n = u.sent(), d()) return [2];
                                        if (n.isErr()) return ie(a, "error"), [3, 6];
                                        if ("Unknown" !== (r = n.value)) return r9(a, "started"), v(y("confirmed"), {
                                            firstStatus: r,
                                            msToStatus: Date.now() - s
                                        }), [2];
                                        u.label = 6;
                                    case 6:
                                        return t += 1, [3, 2];
                                    case 7:
                                        return v("miss" === (l = y("miss")).outcome && null != h().firstBlurMs ? {
                                            outcome: "no-label",
                                            noLabelReason: "handlerPresent"
                                        } : l), [2]
                                }
                            })
                        })())
                    })
                },
                iu = function(e, t) {
                    return r8(e) && e.hasDialog && (null == e.watch || e.watch.watcher === t && null == e.watch.listener && "loading" === e.dialogStatus)
                },
                is = function(e, t) {
                    var n = r6;
                    if (!iu(n, t)) return null;
                    var r = {
                        watcher: t,
                        listener: e
                    };
                    n.watch = r;
                    try {
                        e(n.dialogStatus)
                    } catch (e) {}
                    return function() {
                        n.watch === r && (r.listener = null)
                    }
                },
                ic = function(e) {
                    var t = e.launchType,
                        n = e.generation,
                        r = e.joinAttemptId,
                        i = e.surface,
                        o = rV();
                    return r4.onClick(e0({
                        prediction: o,
                        routed: "native",
                        surface: null != i ? i : "unknown",
                        launchType: t,
                        generation: n
                    }, null == r ? {} : {
                        joinAttemptId: r
                    })), o.state
                },
                id = function(e) {
                    var t = (null == r6 ? void 0 : r6.watch) == null ? null : r6;
                    r4.onFallbackDialogAction(e0({
                        action: e
                    }, null == t ? {} : {
                        generation: t.generation
                    }, (null == t ? void 0 : t.joinAttemptId) == null ? {} : {
                        joinAttemptId: t.joinAttemptId
                    }))
                },
                ih = function(e) {
                    return "play" !== e
                },
                ip = ["sitetest1.robloxlabs.com", "sitetest2.robloxlabs.com", "sitetest3.robloxlabs.com"],
                im = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e2().domain;
                    return ip.includes(t) ? "".concat(e, "-").concat(t.split(".")[0]) : e
                },
                iv = function(e, t, n) {
                    var r = ["1", "launchmode:".concat(e.launchMode)];
                    return t && r.push("gameinfo:".concat(encodeURIComponent(t))), r.push("launchtime:".concat(String(e.launchTime))), n && (null != n.userId && r.push("distributorType:Global", "userId:".concat(String(n.userId))), r.push("browser:".concat(n.browser))), Object.entries(e.otherParams).forEach(function(e) {
                        var t = tW(e, 2),
                            n = t[0],
                            i = t[1];
                        r.push(n === i ? n : "".concat(n, ":").concat(encodeURIComponent(String(i))))
                    }), "".concat(e.protocolName, ":").concat(r.join("+"))
                },
                iy = function(e) {
                    return e0({}, "string" == typeof e.joinAttemptId ? {
                        joinAttemptId: e.joinAttemptId
                    } : {}, "string" == typeof e.joinAttemptOrigin ? {
                        surface: e.joinAttemptOrigin
                    } : {})
                },
                ig = function(e, t, n, r) {
                    var i = n.eventName,
                        o = n.ctx,
                        a = n.gamePlayIntentEventCtx,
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
                        var y = tT(),
                            g = function(e) {
                                return e0(tl(e0({}, e), {
                                    joinAttemptId: null != y ? y : tT()
                                }), a ? {
                                    joinAttemptOrigin: a
                                } : {})
                            },
                            b = function(e) {
                                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                                (0, tP.sendEventWithTarget)(i, o, e0(tl(e0({}, l), {
                                    joinAttemptId: y
                                }), t, null == r ? {} : {
                                    actionType: r
                                })), (0, tP.sendGamePlayEvent)(a, e, void 0, y, r)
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
                ib = function(e, t, n) {
                    var r = tD();
                    null == r ? (0, tS.launchGame)(e, t, n) : ig(r, e, t, n)
                },
                iw = function(e) {
                    var t = e.featureName,
                        n = e.redirectLink,
                        r = e.ampFeatureCheckData,
                        i = void 0 === r ? [] : r,
                        o = e.isAsyncCall,
                        a = void 0 === o || o,
                        l = e.usePrologue,
                        u = void 0 !== l && l,
                        s = e.ampRecourseData,
                        c = void 0 === s ? null : s,
                        d = e.featureSpecificData,
                        f = e.namespace,
                        h = e.wizardIntent;
                    return t_("StartAccessManagementUpsell", function(e) {
                        return {
                            featureName: t,
                            redirectLink: null != n ? n : null,
                            ampFeatureCheckData: i,
                            isAsyncCall: a,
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
                iE = "true" === n(773).env.NEXT_PUBLIC_IS_NEXTJS,
                iI = function() {
                    if (iE) return iw;
                    var e = null == tL ? void 0 : tL.Roblox.AccessManagementUpsellV2Service;
                    return e && function(t) {
                        return e.startAccessManagementUpsell(t)
                    }
                },
                iS = "AgeVerification",
                iP = "UpdatePlaytestSettings",
                ix = {
                    pid: "experiencestart_mobileweb",
                    is_retargeting: "false"
                };

            function iA(e) {
                if (!tj()) return {};
                var t = e.joinAttemptOrigin,
                    n = e.joinAttemptId;
                return {
                    joinAttemptId: n = "string" == typeof n ? n : tT(),
                    joinAttemptOrigin: t
                }
            }

            function iC(e, t, n, r) {
                var i = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : "click";
                n.getPlayOnWeb, n.offersDownload;
                var o = tE(n, ["getPlayOnWeb", "offersDownload"]),
                    a = e0({
                        placeId: t
                    }, e, iA(e), o, null == r ? {} : {
                        actionType: r
                    });
                return (0, tP.sendEventWithTarget)("playGameClicked", i, a), a
            }

            function iT(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = "";
                if (tj()) {
                    var i = iA(e),
                        o = i.joinAttemptId,
                        a = i.joinAttemptOrigin;
                    "string" == typeof o && o.length > 0 && (r += "&joinAttemptId=".concat(o), "string" == typeof a && a.length > 0 && (r += "&joinAttemptOrigin=".concat(a)))
                }
                var l = e.launchData,
                    u = e.eventId;
                return "string" == typeof l && l.length > 0 && (r += "&launchData=".concat(l)), "string" == typeof u && u.length > 0 && (r += "&eventId=".concat(u)), t && (r += "&isEarlyTesting=true"), n && (r += "&showedMaturityRating=true"), r
            }

            function ik(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                return encodeURIComponent("".concat(e2().websiteUrl, "/games/start?placeid=").concat(e).concat(iT(t, n, r)))
            }

            function i_(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                    r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3];
                return encodeURIComponent("roblox://experiences/start?placeId=".concat(e).concat(iT(t, n, r)))
            }
            var iO = function(e, t, n, r) {
                    var i = arguments.length > 4 && void 0 !== arguments[4] ? arguments[4] : {},
                        o = arguments.length > 5 && void 0 !== arguments[5] ? arguments[5] : {},
                        a = arguments.length > 6 && void 0 !== arguments[6] ? arguments[6] : {},
                        l = arguments.length > 7 ? arguments[7] : void 0,
                        u = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                        s = arguments.length > 9 && void 0 !== arguments[9] && arguments[9],
                        c = (0, tk.getDeviceMeta)();
                    if ((null == c ? void 0 : c.isIosDevice) || (null == c ? void 0 : c.isAndroidDevice) || (0, tk.isIos13Ipad)() || (null == c ? void 0 : c.isChromeOs)) {
                        var d = iC(i, e, o, l),
                            f = ik(e, d, u, s),
                            h = i_(e, d, u, s),
                            p = (0, tx.composeQueryString)(e0({}, ix, a));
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
                        }()[e]), ib((0, tS.buildPlayGameProperties)(t, e, r, void 0, n, m, o, u, s), th(e, i), l), window.localStorage.getItem("ref_info") && window.localStorage.removeItem("ref_info")
                    }
                },
                iR = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2],
                        r = (0, tk.getDeviceMeta)();
                    if ((null == r ? void 0 : r.isIosDevice) || (null == r ? void 0 : r.isAndroidDevice) || (0, tk.isIos13Ipad)() || (null == r ? void 0 : r.isChromeOs)) {
                        var i = iC({}, e, {}),
                            o = ik(e, i, !1, n),
                            a = i_(e, i, !1, n),
                            l = (0, tx.composeQueryString)(e0({}, ix, t));
                        window.open("https://ro.blox.com/Ebh5?".concat(l, "&af_dp=").concat(a, "&af_web_dp=").concat(o, "&deep_link_value=").concat(o), "_self")
                    } else ib((0, tS.buildPlayGameProperties)(void 0, e, void 0, void 0, void 0, void 0, void 0, !1, n), th(e, {}))
                },
                iN = /^(\/[a-z]{2}(-[a-z]{2})?)?\/games\/[0-9]+(\/|$)/i,
                iL = function(e) {
                    iC({}, e, {});
                    var t = iN.test(window.location.pathname) ? window.location.href : (0, tI.getAbsoluteUrl)("/games/".concat(e)),
                        n = (0, tx.composeQueryString)(eQ({
                            returnUrl: t
                        }, "signupEntry", "play"));
                    window.location.assign("".concat((0, tI.getAbsoluteUrl)("/CreateAccount"), "?").concat(n))
                },
                iB = function() {
                    var e;
                    return null == (e = window.Roblox) ? void 0 : e.IdentityVerificationService
                },
                iU = function(e) {
                    var t = e.context,
                        n = e.pageContext;
                    return eZ(function() {
                        var e, r, i, o;
                        return eJ(this, function(a) {
                            switch (a.label) {
                                case 0:
                                    return a.trys.push([0, 2, , 3]), i = {
                                        featureName: "TriggerAgeCheckUpsellIncludingVPC",
                                        isAsyncCall: !1,
                                        usePrologue: !1,
                                        namespace: "core_content/CoreContent",
                                        featureSpecificData: {
                                            context: "".concat(t, "-").concat(n)
                                        }
                                    }, [4, null == (r = iI()) ? void 0 : r(i)];
                                case 1:
                                    return [2, null != (e = a.sent()) && e];
                                case 2:
                                    throw o = a.sent(), e8(tp.PlayButtonUpsellAgeRestrictionVerificationError), o;
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                iD = function(e, t) {
                    try {
                        var n = e4.UrlSearchParams.parse(window.location.search).get("shareLinkSourceType");
                        if ((null == n ? void 0 : n.toLowerCase()) !== "experiencedetails") return;
                        (0, tP.sendEventWithTarget)("shareLinkGameJoin", "GamePlayButtonWeb", {
                            placeId: e,
                            universeId: t
                        }, tP.targetTypes.WWW)
                    } catch (e) {}
                },
                iM = function(e, t) {
                    return void 0 !== e && e !== tu.Playable && e !== tu.GuestProhibited && e !== tu.PurchaseRequired && e !== tu.ContextualPlayabilityUnverifiedSeventeenPlusUser && e !== tu.FiatPurchaseRequired && e !== tu.ContextualPlayabilityAgeCheckRequired && (e !== tu.ContextualPlayabilityAgeRecommendationParentalControls && e !== tu.ContextualPlayabilityRequireParentApproval || !t) && !0
                },
                ij = function(e, t, n, r) {
                    (0, tP.sendEvent)({
                        name: tm.eventName,
                        type: tm.eventName,
                        context: tP.eventTypes.formInteraction
                    }, {
                        universeId: e,
                        upsellName: t,
                        playabilityStatus: n,
                        pg: r
                    })
                },
                iF = function(e) {
                    return e === tu.ContextualPlayabilityUnverifiedSeventeenPlusUser || e === tu.ContextualPlayabilityAgeCheckRequired ? iS : e === tu.ContextualPlayabilityRequireParentApproval || e === tu.ContextualPlayabilityPlaytestDisabled ? iP : e === tu.ContextualPlayabilityTrustedFriendRequired ? "AddTrustedFriend" : void 0
                },
                iH = function() {
                    window.location.assign((0, tI.getAbsoluteUrl)("/my/account#!/privacy/ContentRestrictions/PrivatePlaytest"))
                },
                iG = function(e) {
                    window.location.assign((0, tI.getAbsoluteUrl)("/users/".concat(e, "/profile")))
                },
                iz = function(e) {
                    var t, n;
                    return {
                        launchData: null != (t = new URLSearchParams(window.location.search).get("launchData")) ? t : e,
                        eventId: null != (n = new URLSearchParams(window.location.search).get("eventId")) ? n : void 0
                    }
                },
                iW = function(e, t) {
                    var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                        r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                        i = arguments.length > 4 ? arguments[4] : void 0;
                    iD(e, t);
                    var o = iC(n, e, r, "PlayOnWebButtonClick", i),
                        a = o.joinAttemptId,
                        l = o.joinAttemptOrigin;
                    return tj() && "string" == typeof a && "" !== a ? {
                        joinAttemptId: a,
                        joinAttemptOrigin: "string" == typeof l && l.length > 0 ? l : void 0
                    } : {}
                },
                iV = window.ReactJSX,
                iq = n(611),
                iK = n.n(iq),
                iZ = function(e) {
                    return e
                },
                iJ = function(e) {
                    if (!e.trim()) return null;
                    try {
                        return BigInt(e)
                    } catch (e) {
                        return null
                    }
                },
                iY = function(e) {
                    return e > 0 && e <= Number.MAX_SAFE_INTEGER ? iZ(e.toString()) : null
                },
                iX = function(e) {
                    if ("function" != typeof BigInt) {
                        var t = e.trim(),
                            n = /^\d+$/.test(t) ? rB(t) : null;
                        return null == n ? null : Number.isSafeInteger(n) && n > 0 ? iZ(n.toString()) : null
                    }
                    var r = iJ(e);
                    return null == r ? null : iY(r)
                },
                i$ = "blackbird",
                iQ = function(e) {
                    var t = e.userid,
                        n = null == t ? null : iX(t);
                    return null == n ? null : {
                        id: n,
                        userName: e.name,
                        displayName: e.displayname,
                        isVerified: "true" === e.hasverifiedbadge,
                        membership: e.membership === i$ ? i$ : void 0,
                        isPremiumUser: "true" === e.ispremiumuser,
                        isUnder13: "true" === e.isunder13,
                        isAuthenticated: !0
                    }
                },
                i0 = function() {
                    if (void 0 === eP) {
                        var e, t = null == tB || null == (e = tB.querySelector('meta[name="user-data"]')) ? void 0 : e.dataset;
                        null != t && (eP = iQ(t))
                    }
                    return null != eP ? eP : void 0
                };

            function i1(e) {
                return tF(e) || t6(e) || tz(e) || tH()
            }
            var i2 = function() {
                    for (var e, t, n = 0, r = "", i = arguments.length; n < i; n++)(e = arguments[n]) && (t = function e(t) {
                        var n, r, i = "";
                        if ("string" == typeof t || "number" == typeof t) i += t;
                        else if ("object" == (void 0 === t ? "undefined" : (0, tK._)(t)))
                            if (Array.isArray(t)) {
                                var o = t.length;
                                for (n = 0; n < o; n++) t[n] && (r = e(t[n])) && (i && (i += " "), i += r)
                            } else
                                for (r in t) t[r] && (i && (i += " "), i += r);
                        return i
                    }(e)) && (r && (r += " "), r += t);
                    return r
                },
                i3 = "relative clip group/interactable focus-visible:outline-focus disabled:outline-none",
                i4 = function(e) {
                    var t = e.className;
                    return eX().createElement("div", {
                        "aria-hidden": !0,
                        "data-testid": "foundation-web-state-layer",
                        className: i2("absolute inset-[0] transition-colors group-hover/interactable:bg-[var(--color-state-hover)] group-active/interactable:bg-[var(--color-state-press)] group-disabled/interactable:bg-none", t)
                    })
                },
                i5 = function(e) {
                    var t = e.width,
                        n = e.height;
                    return eX().createElement("svg", {
                        className: "foundation-web-loading-spinner",
                        width: t,
                        height: n,
                        viewBox: "0 0 20 20",
                        fill: "none",
                        xmlns: "http://www.w3.org/2000/svg"
                    }, eX().createElement("path", {
                        fillRule: "evenodd",
                        clipRule: "evenodd",
                        fill: "currentColor",
                        d: "M10 2.75C8.56609 2.75 7.16438 3.1752 5.97212 3.97185C4.77986 4.76849 3.85061 5.90078 3.30188 7.22554C2.75314 8.55031 2.60957 10.008 2.88931 11.4144C3.16905 12.8208 3.85955 14.1126 4.87348 15.1265C5.88741 16.1405 7.17924 16.831 8.5856 17.1107C9.99196 17.3904 11.4497 17.2469 12.7745 16.6981C14.0992 16.1494 15.2315 15.2201 16.0282 14.0279C16.8248 12.8356 17.25 11.4339 17.25 10C17.25 9.58579 17.5858 9.25 18 9.25C18.4142 9.25 18.75 9.58579 18.75 10C18.75 11.7306 18.2368 13.4223 17.2754 14.8612C16.3139 16.3002 14.9473 17.4217 13.3485 18.0839C11.7496 18.7462 9.9903 18.9195 8.29296 18.5819C6.59563 18.2443 5.03653 17.4109 3.81282 16.1872C2.58911 14.9635 1.75575 13.4044 1.41813 11.707C1.08051 10.0097 1.25379 8.25037 1.91606 6.65152C2.57832 5.05267 3.69983 3.6861 5.13876 2.72464C6.57769 1.76318 8.26942 1.25 10 1.25C10.4142 1.25 10.75 1.58579 10.75 2C10.75 2.41421 10.4142 2.75 10 2.75Z"
                    }))
                },
                i6 = {
                    XSmall: "size-[var(--icon-size-xsmall)]",
                    Small: "size-[var(--icon-size-small)]",
                    Medium: "size-[var(--icon-size-medium)]",
                    Large: "size-[var(--icon-size-large)]",
                    XLarge: "size-[var(--icon-size-xlarge)]",
                    XXLarge: "size-[var(--icon-size-xxlarge)]"
                },
                i8 = eX().forwardRef(function(e, t) {
                    var n = i1([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.name,
                        a = r.size,
                        l = r.className,
                        u = (r.children, tE(r, ["name", "size", "className", "children"])),
                        s = tW(i, 1)[0];
                    return eX().createElement("span", e0({
                        ref: s,
                        "aria-hidden": "true",
                        "data-testid": "foundation-web-icon",
                        className: i2("grow-0 shrink-0 basis-auto icon", o, i6[void 0 === a ? "Medium" : a], l)
                    }, u))
                });
            i8.displayName = "Icon";
            var i7 = (0, eY.createContext)(null);

            function i9(e, t) {
                if ("function" == typeof e) return e(t);
                null != e && (e.current = t)
            }

            function oe() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return function(e) {
                    var n = !1,
                        r = t.map(function(t) {
                            var r = i9(t, e);
                            return n || "function" != typeof r || (n = !0), r
                        });
                    if (n) return function() {
                        for (var e = 0; e < r.length; e++) {
                            var n = r[e];
                            "function" == typeof n ? n() : i9(t[e], null)
                        }
                    }
                }
            }

            function ot() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return eY.useCallback(oe.apply(void 0, t8(t)), t)
            }(0, eY.forwardRef)(function(e, t) {
                var n = i1([e, t]),
                    r = n[0],
                    i = n.slice(1),
                    o = r.size,
                    a = void 0 === o ? "Medium" : o,
                    l = r.orientation,
                    u = r.fillBehavior,
                    s = void 0 === u ? "Hug" : u,
                    c = r.className,
                    d = r.children,
                    f = tE(r, ["size", "orientation", "fillBehavior", "className", "children"]),
                    h = tW(i, 1)[0],
                    p = "Vertical" === (void 0 === l ? "Horizontal" : l),
                    m = !p && "Fill" === s,
                    v = (0, eY.useMemo)(function() {
                        return {
                            size: a,
                            fill: m
                        }
                    }, [a, m]);
                return eX().createElement("div", tl(e0({}, f), {
                    ref: h,
                    role: "group",
                    className: i2("foundation-web-button-group flex gap-small min-width-0 max-width-full", p || "Fill" === s ? "width-full" : null, p ? "flex-col items-stretch" : null, c)
                }), eX().createElement(i7.Provider, {
                    value: v
                }, d))
            }).displayName = "ButtonGroup";
            var on = Symbol.for("react.lazy"),
                or = eY[" use ".trim().toString()];

            function oi(e) {
                var t;
                return null != e && (void 0 === e ? "undefined" : (0, tK._)(e)) === "object" && "$$typeof" in e && e.$$typeof === on && "_payload" in e && (void 0 === (t = e._payload) ? "undefined" : (0, tK._)(t)) === "object" && null !== t && "then" in t
            }
            var oo = ((o = eY.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tE(e, ["children"]);
                    if (oi(n) && "function" == typeof or && (n = or(n._payload)), eY.isValidElement(n)) {
                        var i, o, a, l, u, s = (u = (l = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                            c = function(e, t) {
                                var n = e0({}, t);
                                for (var r in t) ! function(r) {
                                    var i = e[r],
                                        o = t[r];
                                    /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                        for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                        var r = o.apply(void 0, t8(t));
                                        return i.apply(void 0, t8(t)), r
                                    } : i && (n[r] = i) : "style" === r ? n[r] = e0({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                }(r);
                                return e0({}, e, n)
                            }(r, n.props);
                        return n.type !== eY.Fragment && (c.ref = t ? oe(t, s) : s), eY.cloneElement(n, c)
                    }
                    return eY.Children.count(n) > 1 ? eY.Children.only(null) : null
                })).displayName = "".concat("Slot", ".SlotClone"), R = o, (N = eY.forwardRef(function(e, t) {
                    var n = e.children,
                        r = tE(e, ["children"]);
                    oi(n) && "function" == typeof or && (n = or(n._payload));
                    var i = eY.Children.toArray(n),
                        o = i.find(ol);
                    if (o) {
                        var a = o.props.children,
                            l = i.map(function(e) {
                                return e !== o ? e : eY.Children.count(a) > 1 ? eY.Children.only(null) : eY.isValidElement(a) ? a.props.children : null
                            });
                        return (0, iV.jsx)(R, tl(e0({}, r), {
                            ref: t,
                            children: eY.isValidElement(a) ? eY.cloneElement(a, void 0, l) : null
                        }))
                    }
                    return (0, iV.jsx)(R, tl(e0({}, r), {
                        ref: t,
                        children: n
                    }))
                })).displayName = "".concat("Slot", ".Slot"), N),
                oa = Symbol("radix.slottable");

            function ol(e) {
                return eY.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === oa
            }
            var ou = {
                    Large: 24,
                    Medium: 20,
                    Small: 16,
                    XSmall: 12
                },
                os = {
                    Large: ["radius-medium", "text-label-large", "height-1200", "padding-x-medium"],
                    Medium: ["radius-medium", "text-label-medium", "height-1000", "padding-x-medium"],
                    Small: ["radius-medium", "text-label-small", "height-800", "padding-x-small"],
                    XSmall: ["radius-small", "text-label-small", "height-600", "padding-x-small"]
                },
                oc = {
                    Emphasis: ["bg-action-emphasis", "content-action-emphasis"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-soft-emphasis", "content-action-soft-emphasis"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-alert", "content-action-alert"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                od = {
                    Emphasis: ["bg-action-standard", "content-action-standard"],
                    Standard: ["bg-action-standard", "content-action-standard"],
                    SoftEmphasis: ["bg-action-standard", "content-action-standard"],
                    Utility: ["bg-action-subtle", "content-action-standard"],
                    Link: ["bg-action-link", "content-system-emphasis"],
                    Alert: ["bg-action-standard", "content-action-standard"],
                    ActionUtility: ["bg-action-subtle", "content-action-standard"]
                },
                of = (0, eY.forwardRef)(function(e, t) {
                    var n, r, i = i1([e, t]),
                        o = i[0],
                        a = i.slice(1),
                        l = o.children,
                        u = o.className,
                        s = o.style,
                        c = o.isDisabled,
                        d = void 0 !== c && c,
                        f = o.isLoading,
                        h = void 0 !== f && f,
                        p = o.icon,
                        m = o.size,
                        v = o.variant,
                        y = void 0 === v ? "Emphasis" : v,
                        g = o.asChild,
                        b = tE(o, ["children", "className", "style", "isDisabled", "isLoading", "icon", "size", "variant", "asChild"]),
                        w = tW(a, 1)[0],
                        E = (0, eY.useContext)(i7),
                        I = null != (n = null != (r = null == E ? void 0 : E.size) ? r : m) ? n : "Large",
                        S = i2("foundation-web-button", d ? "opacity-[0.5]" : [i3, "cursor-pointer"], "relative clip flex items-center justify-center stroke-none padding-y-none select-none", os[I], d ? od[y] : oc[y], (null == E ? void 0 : E.fill) ? "fill basis-0" : null, u),
                        P = e0({
                            textDecoration: "none"
                        }, s),
                        x = function(e) {
                            return eX().createElement(eX().Fragment, null, eX().createElement(i4, null), h && eX().createElement("div", {
                                "aria-hidden": "true",
                                className: "absolute flex"
                            }, eX().createElement(i5, {
                                width: ou[I],
                                height: ou[I]
                            })), eX().createElement("span", {
                                className: i2("flex items-center min-width-0", "Large" === I || "Medium" === I ? "gap-small" : "gap-xsmall", h && "invisible")
                            }, p && eX().createElement(i8, {
                                name: p,
                                size: I
                            }), eX().createElement("span", {
                                className: "padding-y-xsmall text-truncate-end text-no-wrap"
                            }, e)))
                        };
                    if (g) {
                        b.as;
                        var A = tE(b, ["as"]),
                            C = eX().Children.only(l);
                        return eX().createElement(oo, tl(e0({
                            ref: w
                        }, A), {
                            className: S,
                            style: P,
                            "aria-disabled": d || void 0
                        }), eX().cloneElement(C, {}, x(C.props.children)))
                    }
                    if ("a" === b.as) {
                        b.as;
                        var T = b.href,
                            k = tE(b, ["as", "href"]);
                        return eX().createElement("a", tl(e0({
                            ref: w
                        }, k), {
                            "aria-disabled": d,
                            href: d ? void 0 : T,
                            className: S,
                            style: P
                        }), x(l))
                    }
                    b.as;
                    var _ = tE(b, ["as"]);
                    return eX().createElement("button", tl(e0({
                        ref: w,
                        type: "button"
                    }, _), {
                        disabled: d,
                        className: S,
                        style: P
                    }), x(l))
                }),
                oh = window.Roblox.NavigationService,
                op = window.Roblox.ExperimentationService,
                om = n.n(op),
                ov = "full",
                oy = function(e) {
                    return e === ov && "btn-full-width"
                },
                og = {
                    display: "flex"
                },
                ob = "OneButton",
                ow = "TwoButton";

            function oE(e, t) {
                var n = t && t.cache ? t.cache : oA,
                    r = t && t.serializer ? t.serializer : oP;
                return (t && t.strategy ? t.strategy : function(e, t) {
                    var n, r, i = 1 === e.length ? oI : oS;
                    return n = t.cache.create(), r = t.serializer, i.bind(this, e, n, r)
                })(e, {
                    cache: n,
                    serializer: r
                })
            }

            function oI(e, t, n, r) {
                var i = null == r || "number" == typeof r || "boolean" == typeof r ? r : n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.call(this, r), t.set(i, o)), o
            }

            function oS(e, t, n) {
                var r = Array.prototype.slice.call(arguments, 3),
                    i = n(r),
                    o = t.get(i);
                return void 0 === o && (o = e.apply(this, r), t.set(i, o)), o
            }
            var oP = function() {
                    return JSON.stringify(arguments)
                },
                ox = function() {
                    function e() {
                        t$(this, e), this.cache = Object.create(null)
                    }
                    return t0(e, [{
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
                oA = {
                    create: function() {
                        return new ox
                    }
                },
                oC = {
                    variadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, oS.bind(this, e, n, r)
                    },
                    monadic: function(e, t) {
                        var n, r;
                        return n = t.cache.create(), r = t.serializer, oI.bind(this, e, n, r)
                    }
                },
                oT = function(e) {
                    function t(e, n) {
                        t$(this, t);
                        var r, i = e;
                        return n && (i += ": " + n), (r = tY(this, t, [i])).code = e, n && (r.originalMessage = n), r
                    }
                    return t2(t, e), t
                }(t4(Error)),
                ok = ((L = ok || {}).MISSING_MESSAGE = "MISSING_MESSAGE", L.MISSING_FORMAT = "MISSING_FORMAT", L.ENVIRONMENT_FALLBACK = "ENVIRONMENT_FALLBACK", L.INSUFFICIENT_PATH = "INSUFFICIENT_PATH", L.INVALID_MESSAGE = "INVALID_MESSAGE", L.INVALID_KEY = "INVALID_KEY", L.FORMATTING_ERROR = "FORMATTING_ERROR", L);

            function o_(e, t) {
                return oE(e, {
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
                    strategy: oC.variadic
                })
            }

            function oO(e, t) {
                return o_(function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return t3(e, t8(n))
                }, t)
            }

            function oR() {
                return (oR = Object.assign || function(e) {
                    for (var t = 1; t < arguments.length; t++) {
                        var n = arguments[t];
                        for (var r in n) Object.prototype.hasOwnProperty.call(n, r) && (e[r] = n[r])
                    }
                    return e
                }).apply(this, arguments)
            }
            var oN = /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g,
                oL = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i,
                oB = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g,
                oU = /^(@+)?(\+|#+)?[rs]?$/g,
                oD = /(\*)(0+)|(#+)(0+)|(0+)/g,
                oM = /^(0+)$/;

            function oj(e) {
                var t = {};
                return "r" === e[e.length - 1] ? t.roundingPriority = "morePrecision" : "s" === e[e.length - 1] && (t.roundingPriority = "lessPrecision"), e.replace(oU, function(e, n, r) {
                    return "string" != typeof r ? (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length) : "+" === r ? t.minimumSignificantDigits = n.length : "#" === n[0] ? t.maximumSignificantDigits = n.length : (t.minimumSignificantDigits = n.length, t.maximumSignificantDigits = n.length + ("string" == typeof r ? r.length : 0)), ""
                }), t
            }

            function oF(e) {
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

            function oH(e) {
                var t = oF(e);
                return t || {}
            }
            var oG = ((B = {})[B.EXPECT_ARGUMENT_CLOSING_BRACE = 1] = "EXPECT_ARGUMENT_CLOSING_BRACE", B[B.EMPTY_ARGUMENT = 2] = "EMPTY_ARGUMENT", B[B.MALFORMED_ARGUMENT = 3] = "MALFORMED_ARGUMENT", B[B.EXPECT_ARGUMENT_TYPE = 4] = "EXPECT_ARGUMENT_TYPE", B[B.INVALID_ARGUMENT_TYPE = 5] = "INVALID_ARGUMENT_TYPE", B[B.EXPECT_ARGUMENT_STYLE = 6] = "EXPECT_ARGUMENT_STYLE", B[B.INVALID_NUMBER_SKELETON = 7] = "INVALID_NUMBER_SKELETON", B[B.INVALID_DATE_TIME_SKELETON = 8] = "INVALID_DATE_TIME_SKELETON", B[B.EXPECT_NUMBER_SKELETON = 9] = "EXPECT_NUMBER_SKELETON", B[B.EXPECT_DATE_TIME_SKELETON = 10] = "EXPECT_DATE_TIME_SKELETON", B[B.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11] = "UNCLOSED_QUOTE_IN_ARGUMENT_STYLE", B[B.EXPECT_SELECT_ARGUMENT_OPTIONS = 12] = "EXPECT_SELECT_ARGUMENT_OPTIONS", B[B.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13] = "EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE", B[B.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14] = "INVALID_PLURAL_ARGUMENT_OFFSET_VALUE", B[B.EXPECT_SELECT_ARGUMENT_SELECTOR = 15] = "EXPECT_SELECT_ARGUMENT_SELECTOR", B[B.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16] = "EXPECT_PLURAL_ARGUMENT_SELECTOR", B[B.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17] = "EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT", B[B.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18] = "EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT", B[B.INVALID_PLURAL_ARGUMENT_SELECTOR = 19] = "INVALID_PLURAL_ARGUMENT_SELECTOR", B[B.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20] = "DUPLICATE_PLURAL_ARGUMENT_SELECTOR", B[B.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21] = "DUPLICATE_SELECT_ARGUMENT_SELECTOR", B[B.MISSING_OTHER_CLAUSE = 22] = "MISSING_OTHER_CLAUSE", B[B.INVALID_TAG = 23] = "INVALID_TAG", B[B.INVALID_TAG_NAME = 25] = "INVALID_TAG_NAME", B[B.UNMATCHED_CLOSING_TAG = 26] = "UNMATCHED_CLOSING_TAG", B[B.UNCLOSED_TAG = 27] = "UNCLOSED_TAG", B);

            function oz(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tK._)(e)) === "object" && 0 === e.type)
            }

            function oW(e) {
                return !!(e && (void 0 === e ? "undefined" : (0, tK._)(e)) === "object" && 1 === e.type)
            }
            var oV = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/,
                oq = {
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
                oK = new RegExp("^".concat(oV.source, "*")),
                oZ = new RegExp("".concat(oV.source, "*$"));

            function oJ(e, t) {
                return {
                    start: e,
                    end: t
                }
            }
            var oY = !!Object.fromEntries,
                oX = !!String.prototype.trimStart,
                o$ = !!String.prototype.trimEnd,
                oQ = oY ? Object.fromEntries : function(e) {
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = e[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var l = tW(o.value, 2),
                                u = l[0],
                                s = l[1];
                            t[u] = s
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
                o0 = oX ? function(e) {
                    return e.trimStart()
                } : function(e) {
                    return e.replace(oK, "")
                },
                o1 = o$ ? function(e) {
                    return e.trimEnd()
                } : function(e) {
                    return e.replace(oZ, "")
                },
                o2 = RegExp("([^\\u0009-\\u000D\\u0020\\u0085\\u00A0\\u1680\\u2000-\\u200A\\u2028-\\u2029\\u202F\\u205F\\u3000\\u0021-\\u002F\\u003A-\\u0040\\u005B-\\u005E\\u0060\\u007B-\\u007E\\u00A1-\\u00A7\\u00A9\\u00AB-\\u00AC\\u00AE\\u00B0-\\u00B1\\u00B6\\u00BB\\u00BF\\u00D7\\u00F7\\u2010-\\u2027\\u2030-\\u203E\\u2041-\\u2053\\u2055-\\u205E\\u2190-\\u245F\\u2500-\\u2775\\u2794-\\u2BFF\\u2E00-\\u2E7F\\u3001-\\u3003\\u3008-\\u3020\\u3030\\uFD3E-\\uFD3F\\uFE45-\\uFE46]*)", "yu"),
                o3 = function() {
                    function e(t) {
                        var n = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                        t$(this, e), this.message = t, this.position = {
                            offset: 0,
                            line: 1,
                            column: 1
                        }, this.ignoreTag = !!n.ignoreTag, this.locale = n.locale, this.requiresOtherClause = !!n.requiresOtherClause, this.shouldParseSkeletons = !!n.shouldParseSkeletons
                    }
                    return t0(e, [{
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
                                                location: oJ(n, this.clonePosition())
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
                                        location: oJ(a, this.clonePosition())
                                    })
                                } else if (60 !== i || this.ignoreTag || 47 !== this.peek())
                                    if (60 === i && !this.ignoreTag && o4(this.peek() || 0)) {
                                        var l = this.parseTag(e, t);
                                        if (l.err) return l;
                                        r.push(l.val)
                                    } else {
                                        var u = this.parseLiteral(e, t);
                                        if (u.err) return u;
                                        r.push(u.val)
                                    }
                                else if (!n) return this.error(26, oJ(this.clonePosition(), this.clonePosition()));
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
                                    location: oJ(n, this.clonePosition())
                                },
                                err: null
                            };
                            if (!this.bumpIf(">")) return this.error(23, oJ(n, this.clonePosition()));
                            var i = this.parseMessage(e + 1, t, !0);
                            if (i.err) return i;
                            var o = i.val,
                                a = this.clonePosition();
                            if (!this.bumpIf("</")) return this.error(27, oJ(n, this.clonePosition()));
                            if (this.isEOF() || !o4(this.char())) return this.error(23, oJ(a, this.clonePosition()));
                            var l = this.clonePosition();
                            return r !== this.parseTagName() ? this.error(26, oJ(l, this.clonePosition())) : (this.bumpSpace(), this.bumpIf(">")) ? {
                                val: {
                                    type: 8,
                                    value: r,
                                    children: o,
                                    location: oJ(n, this.clonePosition())
                                },
                                err: null
                            } : this.error(23, oJ(a, this.clonePosition()))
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
                                    location: oJ(n, this.clonePosition())
                                },
                                err: null
                            }
                        }
                    }, {
                        key: "tryParseLeftAngleBracket",
                        value: function() {
                            var e;
                            return this.isEOF() || 60 !== this.char() || !this.ignoreTag && (o4(e = this.peek() || 0) || 47 === e) ? null : (this.bump(), "<")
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
                            return (t = String).fromCodePoint.apply(t, t8(n))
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
                            if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oJ(n, this.clonePosition()));
                            if (125 === this.char()) return this.bump(), this.error(2, oJ(n, this.clonePosition()));
                            var r = this.parseIdentifierIfPossible().value;
                            if (!r) return this.error(3, oJ(n, this.clonePosition()));
                            if (this.bumpSpace(), this.isEOF()) return this.error(1, oJ(n, this.clonePosition()));
                            switch (this.char()) {
                                case 125:
                                    return this.bump(), {
                                        val: {
                                            type: 1,
                                            value: r,
                                            location: oJ(n, this.clonePosition())
                                        },
                                        err: null
                                    };
                                case 44:
                                    if (this.bump(), this.bumpSpace(), this.isEOF()) return this.error(1, oJ(n, this.clonePosition()));
                                    return this.parseArgumentOptions(e, t, r, n);
                                default:
                                    return this.error(3, oJ(n, this.clonePosition()))
                            }
                        }
                    }, {
                        key: "parseIdentifierIfPossible",
                        value: function() {
                            var e, t, n = this.clonePosition(),
                                r = this.offset(),
                                i = (e = this.message, o2.lastIndex = r, null != (t = o2.exec(e)[1]) ? t : ""),
                                o = r + i.length;
                            return this.bumpTo(o), {
                                value: i,
                                location: oJ(n, this.clonePosition())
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
                                    return this.error(4, oJ(i, a));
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
                                        var d = o1(c.val);
                                        if (0 === d.length) return this.error(6, oJ(this.clonePosition(), this.clonePosition()));
                                        u = {
                                            style: d,
                                            styleLocation: oJ(s, this.clonePosition())
                                        }
                                    }
                                    var f = this.tryParseArgumentClose(r);
                                    if (f.err) return f;
                                    var h = oJ(r, this.clonePosition());
                                    if (u && u.style.startsWith("::")) {
                                        var p = o0(u.style.slice(2));
                                        if ("number" === o) {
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
                                                    for (var o = 0; r + 1 < e.length && e.charAt(r + 1) === i;) o++, r++;
                                                    var a = 1 + (1 & o),
                                                        l = o < 2 ? 1 : 3 + (o >> 1),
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
                                                            return "root" !== r && (t = e.maximize().region), (oq[t || ""] || oq[r || ""] || oq["".concat(r, "-001")] || oq["001"])[0]
                                                        }(t);
                                                    for (("H" == u || "k" == u) && (l = 0); l-- > 0;) n += "a";
                                                    for (; a-- > 0;) n = u + n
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
                                                    pattern: y,
                                                    location: u.styleLocation,
                                                    parsedOptions: this.shouldParseSkeletons ? (v = {}, y.replace(oN, function(e) {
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
                                            type: "number" === o ? 2 : "date" === o ? 3 : 4,
                                            value: n,
                                            location: h,
                                            style: null != (l = null == u ? void 0 : u.style) ? l : null
                                        }, err: null
                                    };
                                case "plural":
                                case "selectordinal":
                                case "select":
                                    var g = this.clonePosition();
                                    if (this.bumpSpace(), !this.bumpIf(",")) return this.error(12, oJ(g, e0({}, g)));
                                    this.bumpSpace();
                                    var b = this.parseIdentifierIfPossible(),
                                        w = 0;
                                    if ("select" !== o && "offset" === b.value) {
                                        if (!this.bumpIf(":")) return this.error(13, oJ(this.clonePosition(), this.clonePosition()));
                                        this.bumpSpace();
                                        var E = this.tryParseDecimalInteger(13, 14);
                                        if (E.err) return E;
                                        this.bumpSpace(), b = this.parseIdentifierIfPossible(), w = E.val
                                    }
                                    var I = this.tryParsePluralOrSelectOptions(e, o, t, b);
                                    if (I.err) return I;
                                    var S = this.tryParseArgumentClose(r);
                                    if (S.err) return S;
                                    var P = oJ(r, this.clonePosition());
                                    if ("select" === o) return {
                                        val: {
                                            type: 5,
                                            value: n,
                                            options: oQ(I.val),
                                            location: P
                                        },
                                        err: null
                                    };
                                    return {
                                        val: {
                                            type: 6,
                                            value: n,
                                            options: oQ(I.val),
                                            offset: w,
                                            pluralType: "plural" === o ? "cardinal" : "ordinal",
                                            location: P
                                        }, err: null
                                    };
                                default:
                                    return this.error(5, oJ(i, a))
                            }
                        }
                    }, {
                        key: "tryParseArgumentClose",
                        value: function(e) {
                            return this.isEOF() || 125 !== this.char() ? this.error(1, oJ(e, this.clonePosition())) : (this.bump(), {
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
                                    if (!this.bumpUntil("'")) return this.error(11, oJ(n, this.clonePosition()));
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
                                    var t = e.split(oL).filter(function(e) {
                                            return e.length > 0
                                        }),
                                        n = [],
                                        r = !0,
                                        i = !1,
                                        o = void 0;
                                    try {
                                        for (var a, l = t[Symbol.iterator](); !(r = (a = l.next()).done); r = !0) {
                                            var u = a.value.split("/");
                                            if (0 === u.length) throw Error("Invalid number skeleton");
                                            var s = i1(u),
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
                                        i = !0, o = e
                                    } finally {
                                        try {
                                            r || null == l.return || l.return()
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
                                                var l = o.value;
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
                                                        t = e0(tl(e0({}, t), {
                                                            notation: "scientific"
                                                        }), l.options.reduce(function(e, t) {
                                                            return e0({}, e, oH(t))
                                                        }, {}));
                                                        continue;
                                                    case "engineering":
                                                        t = e0(tl(e0({}, t), {
                                                            notation: "engineering"
                                                        }), l.options.reduce(function(e, t) {
                                                            return e0({}, e, oH(t))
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
                                                        l.options[0].replace(oD, function(e, n, r, i, o, a) {
                                                            if (n) t.minimumIntegerDigits = r.length;
                                                            else if (i && o) throw Error("We currently do not support maximum integer digits");
                                                            else if (a) throw Error("We currently do not support exact integer digits");
                                                            return ""
                                                        });
                                                        continue
                                                }
                                                if (oM.test(l.stem)) {
                                                    t.minimumIntegerDigits = l.stem.length;
                                                    continue
                                                }
                                                if (oB.test(l.stem)) {
                                                    if (l.options.length > 1) throw RangeError("Fraction-precision stems only accept a single optional option");
                                                    l.stem.replace(oB, function(e, n, r, i, o, a) {
                                                        return "*" === r ? t.minimumFractionDigits = n.length : i && "#" === i[0] ? t.maximumFractionDigits = i.length : o && a ? (t.minimumFractionDigits = o.length, t.maximumFractionDigits = o.length + a.length) : (t.minimumFractionDigits = n.length, t.maximumFractionDigits = n.length), ""
                                                    });
                                                    var u = l.options[0];
                                                    "w" === u ? t = tl(e0({}, t), {
                                                        trailingZeroDisplay: "stripIfInteger"
                                                    }) : u && (t = e0({}, t, oj(u)));
                                                    continue
                                                }
                                                if (oU.test(l.stem)) {
                                                    t = e0({}, t, oj(l.stem));
                                                    continue
                                                }
                                                var s = oF(l.stem);
                                                s && (t = e0({}, t, s));
                                                var c = function(e) {
                                                    var t;
                                                    if ("E" === e[0] && "E" === e[1] ? (t = {
                                                            notation: "engineering"
                                                        }, e = e.slice(2)) : "E" === e[0] && (t = {
                                                            notation: "scientific"
                                                        }, e = e.slice(1)), t) {
                                                        var n = e.slice(0, 2);
                                                        if ("+!" === n ? (t.signDisplay = "always", e = e.slice(2)) : "+?" === n && (t.signDisplay = "exceptZero", e = e.slice(2)), !oM.test(e)) throw Error("Malformed concise eng/scientific notation");
                                                        t.minimumIntegerDigits = e.length
                                                    }
                                                    return t
                                                }(l.stem);
                                                c && (t = e0({}, t, c))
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
                            for (var i = !1, o = [], a = new Set, l = r.value, u = r.location;;) {
                                if (0 === l.length) {
                                    var s, c = this.clonePosition();
                                    if ("select" !== t && this.bumpIf("=")) {
                                        var d = this.tryParseDecimalInteger(16, 19);
                                        if (d.err) return d;
                                        u = oJ(c, this.clonePosition()), l = this.message.slice(c.offset, this.offset())
                                    } else break
                                }
                                if (a.has(l)) return this.error("select" === t ? 21 : 20, u);
                                "other" === l && (i = !0), this.bumpSpace();
                                var f = this.clonePosition();
                                if (!this.bumpIf("{")) return this.error("select" === t ? 17 : 18, oJ(this.clonePosition(), this.clonePosition()));
                                var h = this.parseMessage(e + 1, t, n);
                                if (h.err) return h;
                                var p = this.tryParseArgumentClose(f);
                                if (p.err) return p;
                                o.push([l, {
                                    value: h.val,
                                    location: oJ(f, this.clonePosition())
                                }]), a.add(l), this.bumpSpace(), l = (s = this.parseIdentifierIfPossible()).value, u = s.location
                            }
                            return 0 === o.length ? this.error("select" === t ? 15 : 16, oJ(this.clonePosition(), this.clonePosition())) : this.requiresOtherClause && !i ? this.error(22, oJ(this.clonePosition(), this.clonePosition())) : {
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
                            var l = oJ(r, this.clonePosition());
                            return i ? Number.isSafeInteger(o *= n) ? {
                                val: o,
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

            function o4(e) {
                return e >= 97 && e <= 122 || e >= 65 && e <= 90
            }
            var o5 = function(e) {
                    function t(e, n, r) {
                        var i;
                        return t$(this, t), (i = tY(this, t, [e])).code = n, i.originalMessage = r, i
                    }
                    return t2(t, e), t0(t, [{
                        key: "toString",
                        value: function() {
                            return "[formatjs Error: ".concat(this.code, "] ").concat(this.message)
                        }
                    }]), t
                }(t4(Error)),
                o6 = function(e) {
                    function t(e, n, r, i) {
                        return t$(this, t), tY(this, t, ['Invalid values for "'.concat(e, '": "').concat(n, '". Options are "').concat(Object.keys(r).join('", "'), '"'), "INVALID_VALUE", i])
                    }
                    return t2(t, e), t
                }(o5),
                o8 = function(e) {
                    function t(e, n, r) {
                        return t$(this, t), tY(this, t, ['Value for "'.concat(e, '" must be of type ').concat(n), "INVALID_VALUE", r])
                    }
                    return t2(t, e), t
                }(o5),
                o7 = function(e) {
                    function t(e, n) {
                        return t$(this, t), tY(this, t, ['The intl string context variable "'.concat(e, '" was not provided to the string "').concat(n, '"'), "MISSING_VALUE", n])
                    }
                    return t2(t, e), t
                }(o5);

            function o9(e) {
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
            var ae = ((ex = function() {
                function e(t) {
                    var n, r = this,
                        i = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : e.defaultLocale,
                        o = arguments.length > 2 ? arguments[2] : void 0,
                        a = arguments.length > 3 ? arguments[3] : void 0;
                    if (t$(this, e), this.formatterCache = {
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
                            return function e(t, n, r, i, o, a, l) {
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
                                            "number" == typeof a && u.push({
                                                type: 0,
                                                value: r.getNumberFormat(n).format(a)
                                            });
                                            continue
                                        }
                                        var m = p.value;
                                        if (!(o && m in o)) throw new o7(m, l);
                                        var v = o[m];
                                        if (1 === p.type) {
                                            v && "string" != typeof v && "number" != typeof v && (void 0 === v ? "undefined" : (0, tK._)(v)) !== "bigint" || (v = "string" == typeof v || "number" == typeof v || (void 0 === v ? "undefined" : (0, tK._)(v)) === "bigint" ? String(v) : ""), u.push({
                                                type: +("string" != typeof v),
                                                value: v
                                            });
                                            continue
                                        }
                                        if (3 === p.type) {
                                            var y = "string" == typeof p.style ? i.date[p.style] : oW(p.style) ? p.style.parsedOptions : void 0;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, y).format(v)
                                            });
                                            continue
                                        }
                                        if (4 === p.type) {
                                            var g = "string" == typeof p.style ? i.time[p.style] : oW(p.style) ? p.style.parsedOptions : i.time.medium;
                                            u.push({
                                                type: 0,
                                                value: r.getDateTimeFormat(n, g).format(v)
                                            });
                                            continue
                                        }
                                        if (2 === p.type) {
                                            var b = "string" == typeof p.style ? i.number[p.style] : oz(p.style) ? p.style.parsedOptions : void 0;
                                            if (b && b.scale) {
                                                var w = b.scale || 1;
                                                if ((void 0 === v ? "undefined" : (0, tK._)(v)) === "bigint") {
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
                                                S = o[I];
                                            if ("function" != typeof S) throw new o8(I, "function", l);
                                            var P = S(e(E, n, r, i, o, a).map(function(e) {
                                                return e.value
                                            }));
                                            Array.isArray(P) || (P = [P]), u.push.apply(u, t8(P.map(function(e) {
                                                return {
                                                    type: +("string" != typeof e),
                                                    value: e
                                                }
                                            })))
                                        }
                                        if (5 === p.type) {
                                            var x = v,
                                                A = (Object.prototype.hasOwnProperty.call(p.options, x) ? p.options[x] : void 0) || p.options.other;
                                            if (!A) throw new o6(p.value, v, Object.keys(p.options), l);
                                            u.push.apply(u, t8(e(A.value, n, r, i, o)));
                                            continue
                                        }
                                        if (6 === p.type) {
                                            var C = "=".concat(v),
                                                T = Object.prototype.hasOwnProperty.call(p.options, C) ? p.options[C] : void 0;
                                            if (!T) {
                                                if (!Intl.PluralRules) throw new o5('Intl.PluralRules is not available in this environment.\nTry polyfilling it using "@formatjs/intl-pluralrules"\n', "MISSING_INTL_API", l);
                                                var k = (void 0 === v ? "undefined" : (0, tK._)(v)) === "bigint" ? Number(v) : v,
                                                    _ = r.getPluralRules(n, {
                                                        type: p.pluralType
                                                    }).select(k - (p.offset || 0));
                                                T = (Object.prototype.hasOwnProperty.call(p.options, _) ? p.options[_] : void 0) || p.options.other
                                            }
                                            if (!T) throw new o6(p.value, v, Object.keys(p.options), l);
                                            var O = (void 0 === v ? "undefined" : (0, tK._)(v)) === "bigint" ? Number(v) : v;
                                            u.push.apply(u, t8(e(T.value, n, r, i, o, O - (p.offset || 0))));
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
                        var l = a || {},
                            u = (function(e) {
                                if (null == e) throw TypeError("Cannot destructure " + e)
                            }(l), oR({}, l));
                        this.ast = e.__parse(t, tl(e0({}, u), {
                            locale: this.resolvedLocale
                        }))
                    } else this.ast = t;
                    if (!Array.isArray(this.ast)) throw TypeError("A message must be provided as a String or AST.");
                    this.formats = (n = e.formats, o ? Object.keys(n).reduce(function(e, t) {
                        var r, i;
                        return e[t] = (r = n[t], (i = o[t]) ? e0({}, r, i, Object.keys(r).reduce(function(e, t) {
                            return e[t] = e0({}, r[t], i[t]), e
                        }, {})) : r), e
                    }, e0({}, n)) : n), this.formatters = a && a.formatters || function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                            number: {},
                            dateTime: {},
                            pluralRules: {}
                        };
                        return {
                            getNumberFormat: oE(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return t3(Intl.NumberFormat, t8(t))
                            }, {
                                cache: o9(e.number),
                                strategy: oC.variadic
                            }),
                            getDateTimeFormat: oE(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return t3(Intl.DateTimeFormat, t8(t))
                            }, {
                                cache: o9(e.dateTime),
                                strategy: oC.variadic
                            }),
                            getPluralRules: oE(function() {
                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                return t3(Intl.PluralRules, t8(t))
                            }, {
                                cache: o9(e.pluralRules),
                                strategy: oC.variadic
                            })
                        }
                    }(this.formatterCache)
                }
                return t0(e, null, [{
                    key: "defaultLocale",
                    get: function() {
                        return e.memoizedDefaultLocale || (e.memoizedDefaultLocale = new Intl.NumberFormat().resolvedOptions().locale), e.memoizedDefaultLocale
                    }
                }]), e
            }()).memoizedDefaultLocale = null, ex.resolveLocale = function(e) {
                if (void 0 !== Intl.Locale) {
                    var t = Intl.NumberFormat.supportedLocalesOf(e);
                    return new Intl.Locale(t.length > 0 ? t[0] : "string" == typeof e ? e : e[0])
                }
            }, ex.__parse = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                    n = new o3(e, t = e0({
                        shouldParseSkeletons: !0,
                        requiresOtherClause: !0
                    }, t)).parse();
                if (n.err) {
                    var r = SyntaxError(oG[n.err.kind]);
                    throw r.location = n.err.location, r.originalMessage = n.err.message, r
                }
                return (null == t ? void 0 : t.captureLocation) || function e(t) {
                    t.forEach(function(t) {
                        if (delete t.location, 5 === t.type || 6 === t.type)
                            for (var n in t.options) delete t.options[n].location, e(t.options[n].value);
                        else 2 === t.type && oz(t.style) || (3 === t.type || 4 === t.type) && oW(t.style) ? delete t.style.location : 8 === t.type && e(t.children)
                    })
                }(n.val), n.val
            }, ex.formats = {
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
            }, ex);

            function at() {
                for (var e, t, n, r, i, o = arguments.length, a = Array(o), l = 0; l < o; l++) a[l] = arguments[l];
                var u = tW(a, 4),
                    s = (u[0], u[1]),
                    c = u[2],
                    d = u[3];
                if (Array.isArray(s)) throw new oT(ok.INVALID_MESSAGE, void 0);
                if ("object" == (void 0 === s ? "undefined" : (0, tK._)(s))) throw new oT(ok.INSUFFICIENT_PATH, void 0);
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
                m.getMessageFormat || (m.getMessageFormat = o_(function() {
                    for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                    return new ae(t[0], t[1], t[2], e0({
                        formatters: m
                    }, t[3]))
                }, h.message));
                try {
                    i = m.getMessageFormat(s, y, (e = ae.formats.date, t = ae.formats.time, n = e0({}, null == v ? void 0 : v.dateTime, null == p ? void 0 : p.dateTime), r = {
                        date: e0({}, e, n),
                        time: e0({}, t, n),
                        number: e0({}, null == v ? void 0 : v.number, null == p ? void 0 : p.number)
                    }, g && ["date", "time"].forEach(function(e) {
                        var t = r[e],
                            n = !0,
                            i = !1,
                            o = void 0;
                        try {
                            for (var a, l = Object.entries(t)[Symbol.iterator](); !(n = (a = l.next()).done); n = !0) {
                                var u = tW(a.value, 2),
                                    s = u[0],
                                    c = u[1];
                                t[s] = e0({
                                    timeZone: g
                                }, c)
                            }
                        } catch (e) {
                            i = !0, o = e
                        } finally {
                            try {
                                n || null == l.return || l.return()
                            } finally {
                                if (i) throw o
                            }
                        }
                    }), r), {
                        formatters: tl(e0({}, m), {
                            getDateTimeFormat: function(e, t) {
                                var n;
                                return m.getDateTimeFormat(e, tl(e0({}, t), {
                                    timeZone: null != (n = null == t ? void 0 : t.timeZone) ? n : g
                                }))
                            }
                        })
                    })
                } catch (e) {
                    throw new oT(ok.INVALID_MESSAGE, void 0)
                }
                var b = i.format(c);
                return (0, eY.isValidElement)(b) || Array.isArray(b) || "string" == typeof b ? b : String(b)
            }

            function an() {
                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                return t.filter(Boolean).join(".")
            }

            function ar(e) {
                return an(e.namespace, e.key)
            }

            function ai(e) {
                console.error(e)
            }

            function ao(e, t, n, r) {
                var i = an(r, n);
                if (!t) throw Error(i);
                var o = t;
                return n.split(".").forEach(function(t) {
                    var n = o[t];
                    if (null == t || null == n) throw Error(i + " (".concat(e, ")"));
                    o = n
                }), o
            }
            at.raw = !0;
            var aa = (0, eY.createContext)(void 0);

            function al(e) {
                var t = e.children,
                    n = e.formats,
                    r = e.getMessageFallback,
                    i = e.locale,
                    o = e.messages,
                    a = e.now,
                    l = e.onError,
                    u = e.timeZone,
                    s = (0, eY.useContext)(aa),
                    c = (0, eY.useMemo)(function() {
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
                    d = (0, eY.useMemo)(function() {
                        return (null == s ? void 0 : s.formatters) || {
                            getDateTimeFormat: oO(Intl.DateTimeFormat, c.dateTime),
                            getNumberFormat: oO(Intl.NumberFormat, c.number),
                            getPluralRules: oO(Intl.PluralRules, c.pluralRules),
                            getRelativeTimeFormat: oO(Intl.RelativeTimeFormat, c.relativeTime),
                            getListFormat: oO(Intl.ListFormat, c.list),
                            getDisplayNames: oO(Intl.DisplayNames, c.displayNames)
                        }
                    }, [c, null == s ? void 0 : s.formatters]),
                    f = (0, eY.useMemo)(function() {
                        var e, t, f, h, p;
                        return tl(e0({}, (t = (e = {
                            locale: i,
                            formats: void 0 === n ? null == s ? void 0 : s.formats : n,
                            getMessageFallback: r || (null == s ? void 0 : s.getMessageFallback),
                            messages: void 0 === o ? null == s ? void 0 : s.messages : o,
                            now: a || (null == s ? void 0 : s.now),
                            onError: l || (null == s ? void 0 : s.onError),
                            timeZone: u || (null == s ? void 0 : s.timeZone)
                        }).formats, f = e.getMessageFallback, h = e.messages, p = e.onError, tl(e0({}, tE(e, ["formats", "getMessageFallback", "messages", "onError"])), {
                            formats: t || void 0,
                            messages: h || void 0,
                            onError: p || ai,
                            getMessageFallback: f || ar
                        }))), {
                            formatters: d,
                            cache: c
                        })
                    }, [c, n, d, r, i, o, a, l, s, u]);
                return (0, iV.jsx)(aa.Provider, {
                    value: f,
                    children: t
                })
            }

            function au() {
                var e = (0, eY.useContext)(aa);
                if (!e) throw Error(void 0);
                return e
            }
            var as = !1,
                ac = "u" < typeof window,
                ad = "__FN_nvfToKPAOuiV__",
                af = "__FN_END_nvfToKPAOuiV__",
                ah = new RegExp("".concat(ad, "(\\d+)\\|")),
                ap = new RegExp("".concat(af, "(\\d+)\\|")),
                am = function(e, t, n) {
                    var r = e0({}, n),
                        i = {};
                    t.forEach(function(e, t) {
                        var n = t.toString(),
                            o = "".concat(ad).concat(n, "|"),
                            a = "".concat(af).concat(n, "|");
                        r[e.opening] = o, r[e.closing] = a, i[n] = {
                            start: o,
                            end: a,
                            render: e.render
                        }
                    });
                    var o = function(e) {
                            var t = [],
                                n = ah.exec(e),
                                r = ap.exec(e);
                            if (r && (!n || r.index < n.index)) return null;
                            if (!n) return [e];
                            n.index > 0 && t.push(e.slice(0, n.index));
                            var a = null == n[1] ? void 0 : i[n[1]];
                            if (null == a) return null;
                            var l = e.indexOf(a.end);
                            if (l < n.index + n[0].length) return null;
                            var u = o(e.slice(n.index + n[0].length, l));
                            if (null == u) return null;
                            t.push(a.render(u));
                            var s = e.slice(l + a.end.length);
                            if (s.length > 0) {
                                var c = o(s);
                                if (null == c) return null;
                                t.push.apply(t, t8(c))
                            }
                            return t
                        },
                        a = o(e(r));
                    return null == a ? null : a.filter(function(e) {
                        return "" !== e
                    }).map(function(e, t) {
                        return (0, iV.jsx)(eY.Fragment, {
                            children: e
                        }, t)
                    })
                },
                av = function(e) {
                    return e.replaceAll(".", ":")
                };

            function ay(e, t) {
                try {
                    t()
                } catch (t) {
                    try {
                        console.error("@rbx/observability-framework: ".concat(e, " threw"), t)
                    } catch (e) {}
                }
            }

            function ag() {
                return null != eA || (eA = "".concat(e2().apiGatewayUrl.replace(/\/$/, ""), "/experience-signals-ingest/public")), eA
            }
            var ab = function() {},
                aw = function(e, t) {
                    return e << 3 | t
                },
                aE = aw(1, 2),
                aI = aw(2, 2),
                aS = aw(5, 2),
                aP = aw(6, 2),
                ax = aw(8, 2),
                aA = aw(1, 2),
                aC = aw(2, 1),
                aT = aw(3, 0),
                ak = aw(5, 2);
            aw(1, 2), aw(2, 1), aw(3, 0), aw(4, 2), aw(5, 2), aw(6, 0), aw(8, 2);
            var a_ = aw(4, 0),
                aO = aw(6, 2),
                aR = aw(7, 2);
            aw(1, 0), aw(2, 2);
            var aN = aw(1, 2),
                aL = aw(2, 2),
                aB = aw(1, 2);
            aw(1, 2), aw(2, 2), aw(1, 2);
            var aU = new TextEncoder,
                aD = function() {
                    function e() {
                        t$(this, e), eQ(this, "buf", [])
                    }
                    return t0(e, [{
                        key: "writeVarint",
                        value: function(e) {
                            if ("number" == typeof e && Number.isInteger(t = Math.trunc(e)) && t >= -0x8000000000000000 && t < 0xffffffffffffffff) return void this.writeNumberVarint(Math.trunc(e));
                            var t, n = (void 0 === e ? "undefined" : (0, tK._)(e)) === "bigint" ? e : BigInt(Math.trunc(e));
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
                            var t = aU.encode(e);
                            this.writeVarint(t.length);
                            var n = !0,
                                r = !1,
                                i = void 0;
                            try {
                                for (var o, a = t[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                    var l = o.value;
                                    this.buf.push(l)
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

            function aM(e, t, n) {
                var r = new aD;
                return r.writeVarint(aw(1, 2)), r.writeString(e), r.writeVarint(t), n(r), r.toBytes()
            }

            function aj(e) {
                var t = new aD;
                if (t.writeVarint(aA), t.writeString(e.name), t.writeVarint(aC), t.writeDouble(e.value), t.writeVarint(aT), t.writeVarint(e.timestampMs), e.attributes && Object.keys(e.attributes).length > 0) {
                    var n = function(e) {
                        var t = new aD,
                            n = !0,
                            r = !1,
                            i = void 0;
                        try {
                            for (var o, a = Object.entries(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) ! function() {
                                var e = tW(o.value, 2),
                                    n = e[0],
                                    r = e[1];
                                if ("string" == typeof r) {
                                    var i = aM(n, aw(2, 2), function(e) {
                                        e.writeString(r)
                                    });
                                    t.writeVarint(aS), t.writeBytes(i)
                                } else if ("boolean" == typeof r) {
                                    var a = aM(n, aw(2, 0), function(e) {
                                        e.writeVarint(+!!r)
                                    });
                                    t.writeVarint(aP), t.writeBytes(a)
                                } else if ((void 0 === r ? "undefined" : (0, tK._)(r)) === "bigint") {
                                    var l = aM(n, aw(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(aI), t.writeBytes(l)
                                } else if ("number" == typeof r)
                                    if (Number.isFinite(r))
                                        if (Number.isInteger(r) && r >= -0x80000000 && r <= 0x7fffffff) {
                                            var u = aM(n, aw(2, 0), function(e) {
                                                e.writeVarint(r)
                                            });
                                            t.writeVarint(aE), t.writeBytes(u)
                                        } else if (Number.isInteger(r) && r >= -0x8000000000000000 && r < 0x8000000000000000) {
                                    var s = aM(n, aw(2, 0), function(e) {
                                        e.writeVarint(r)
                                    });
                                    t.writeVarint(aI), t.writeBytes(s)
                                } else {
                                    var c = aM(n, aw(2, 1), function(e) {
                                        e.writeDouble(r)
                                    });
                                    t.writeVarint(ax), t.writeBytes(c)
                                } else {
                                    var d = aM(n, aw(2, 2), function(e) {
                                        e.writeString(String(r))
                                    });
                                    t.writeVarint(aS), t.writeBytes(d)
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
                    t.writeVarint(ak), t.writeBytes(n)
                }
                return t.toBytes()
            }

            function aF(e, t, n) {
                var r = new aD;
                r.writeVarint(a_), r.writeVarint(n);
                var i = !0,
                    o = !1,
                    a = void 0;
                try {
                    for (var l, u = e[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) {
                        var s = l.value;
                        r.writeVarint(aO), r.writeBytes(s)
                    }
                } catch (e) {
                    o = !0, a = e
                } finally {
                    try {
                        i || null == u.return || u.return()
                    } finally {
                        if (o) throw a
                    }
                }
                var c = !0,
                    d = !1,
                    f = void 0;
                try {
                    for (var h, p = t[Symbol.iterator](); !(c = (h = p.next()).done); c = !0) {
                        var m = h.value;
                        r.writeVarint(aR), r.writeBytes(m)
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

            function aH(e) {
                var t = new aD;
                t.writeVarint(aN), t.writeString("eventstream.enginetelemetry.EngineTelemetryBatchEvent"), t.writeVarint(aL), t.writeBytes(e);
                var n = t.toBytes(),
                    r = new aD;
                return r.writeVarint(aB), r.writeBytes(n), r.toBytes()
            }
            var aG = /^[a-zA-Z_][a-zA-Z0-9_]*$/;

            function az(e) {
                return aG.test(e)
            }
            var aW = [],
                aV = !1,
                aq = !1;

            function aK(e, t, n) {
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
                            o = Date.now();
                        !0 === t || aq || "u" > typeof document && "hidden" === document.visibilityState ? (n = aH(aF(i.map(aj), [], o)).buffer, fetch("".concat(ag()).concat("/v1/events/single"), {
                            method: "POST",
                            headers: {
                                "Content-Type": "application/x-protobuf"
                            },
                            body: n,
                            credentials: "include",
                            keepalive: !0
                        }).catch(ab)) : (r = aH(aF(i.map(aj), [], o)), eZ(function() {
                            var e, t, n, i, o, a, l, u, s, c, d, f, h;
                            return eJ(this, function(p) {
                                switch (p.label) {
                                    case 0:
                                        if ("u" < typeof CompressionStream) return [2, {
                                            body: r.buffer,
                                            compressed: !1
                                        }];
                                        return (t = (e = new CompressionStream("gzip")).writable.getWriter()).write(r).catch(ab), t.close().catch(ab), n = [], [4, (i = e.readable.getReader()).read()];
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
                                        }, 0)), l = 0, u = !0, s = !1, c = void 0;
                                        try {
                                            for (d = n[Symbol.iterator](); !(u = (f = d.next()).done); u = !0) h = f.value, a.set(h, l), l += h.length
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
                            return n && (r["Content-Encoding"] = "gzip"), fetch("".concat(ag()).concat("/v1/events/single"), {
                                method: "POST",
                                headers: r,
                                body: t,
                                credentials: "include",
                                keepalive: !0
                            })
                        }).catch(ab)
                    }(e, n)
                } catch (e) {
                    t(e)
                }
            }

            function aZ() {
                var e = !0,
                    t = !1,
                    n = void 0;
                try {
                    for (var r, i = aW[Symbol.iterator](); !(e = (r = i.next()).done); e = !0) {
                        var o = r.value,
                            a = o.items,
                            l = o.onFlushError,
                            u = a.splice(0);
                        0 !== u.length && aK(u, l, !0)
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

            function aJ(e, t) {
                var n, r, i, o = Math.max(1, null != (n = null == t ? void 0 : t.batchSize) ? n : 10),
                    a = null != (r = null == t ? void 0 : t.batchIntervalMs) ? r : 250;

                function l(e, n) {
                    if (null == t ? void 0 : t.onError) try {
                        t.onError(e, n)
                    } catch (t) {
                        console.error(e, n, t)
                    } else console.error(e, n)
                }
                if (!az(e)) return l('@rbx/web-telemetry: invalid featureName "'.concat(e, '"'), {
                        name: e
                    }),
                    function() {};

                function u(t) {
                    l("@rbx/web-telemetry: failed to send counters: ".concat(String(t)), {
                        name: e
                    })
                }
                var s = [];
                return aW.push({
                        items: s,
                        onFlushError: u
                    }), aV || ("u" > typeof document && document.addEventListener("visibilitychange", function() {
                        "hidden" === document.visibilityState && aZ()
                    }), "u" > typeof window && window.addEventListener("beforeunload", function() {
                        aq = !0, aZ()
                    }), aV = !0),
                    function(t, n, r) {
                        var c = "".concat(e, "_").concat(t);
                        if (! function(e, t) {
                                if (!az(e)) return !1;
                                if (t) {
                                    var n = !0,
                                        r = !1,
                                        i = void 0;
                                    try {
                                        for (var o, a = Object.keys(t)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                                            var l = o.value;
                                            if (!az(l)) return !1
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
                            timestampMs: Date.now()
                        }), s.length >= o ? (void 0 !== i && (clearTimeout(i), i = void 0), aK(s.splice(0, o), u)) : void 0 === i && (i = setTimeout(function() {
                            for (i = void 0; s.length > 0;) aK(s.splice(0, o), u)
                        }, a))
                    }
            }
            var aY = "WwwCommon",
                aX = function(e) {
                    var t = e.publish,
                        n = e.captureException,
                        r = e.featureName;

                    function i(e, t, i) {
                        if (null != i) {
                            var o = (0, tX._)(i, Error) ? i.name || "Error" : "UnknownError",
                                a = r ? "".concat(r, "_").concat(e) : e;
                            return ay("captureException", function() {
                                null == n || n(i, {
                                    error_counter: a
                                })
                            }), tl(e0({}, t), {
                                errorType: o
                            })
                        }
                        return t
                    }
                    return {
                        trackCounter: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var i = tW(n, 2),
                                o = i[0],
                                a = i[1];
                            ay("publish", function() {
                                t(o, a)
                            })
                        },
                        trackError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = tW(n, 3),
                                a = o[0],
                                l = o[1],
                                u = o[2],
                                s = i(a, tl(e0({}, null != l ? l : {}), {
                                    severity: "error"
                                }), u);
                            ay("publish", function() {
                                t(a, s)
                            })
                        },
                        trackCriticalError: function() {
                            for (var e = arguments.length, n = Array(e), r = 0; r < e; r++) n[r] = arguments[r];
                            var o = tW(n, 3),
                                a = o[0],
                                l = o[1],
                                u = o[2],
                                s = i(a, tl(e0({}, null != l ? l : {}), {
                                    severity: "critical"
                                }), u);
                            ay("publish", function() {
                                t(a, s)
                            })
                        }
                    }
                }({
                    publish: aJ(aY)
                });
            aX.trackCounter;
            var a$ = aX.trackError;
            aX.trackCriticalError;
            var aQ = function() {
                    if ("u" > typeof document) {
                        var e = document.querySelector('meta[name="page-meta"]');
                        return null == e ? void 0 : e.dataset.internalPageName
                    }
                },
                a0 = function(e) {
                    return "string" == typeof e && e.length > 0
                },
                a1 = function(e, t, n) {
                    var r;
                    "u" > typeof window && a$(e, {
                        key: n,
                        namespace: t,
                        internalPageName: null != (r = aQ()) ? r : "unknown"
                    })
                },
                a2 = function(e) {
                    var t, n, r, i, o, a, l, u, s, c, d, f, h, p = (t = av(e), n = {
                        "!": au().messages
                    }, r = t ? "!.".concat(t) : "!", o = (i = au()).cache, a = i.formats, l = i.formatters, u = i.getMessageFallback, s = i.locale, c = i.onError, d = i.timeZone, f = n["!"], h = "!" === r ? void 0 : r.slice(2), d || as || !ac || (as = !0, c(new oT(ok.ENVIRONMENT_FALLBACK, void 0))), (0, eY.useMemo)(function() {
                        var e, t;
                        return t = function(e, t, n) {
                                try {
                                    if (!t) throw Error(void 0);
                                    var r = n ? ao(e, t, n) : t;
                                    if (!r) throw Error(n);
                                    return r
                                } catch (e) {
                                    return new oT(ok.MISSING_MESSAGE, e.message)
                                }
                            }((e = {
                                cache: o,
                                formatters: l,
                                getMessageFallback: u,
                                messages: f,
                                namespace: h,
                                onError: c,
                                formats: a,
                                locale: s,
                                timeZone: d
                            }).locale, e.messages, e.namespace),
                            function(e) {
                                var t = e.cache,
                                    n = e.formats,
                                    r = e.formatters,
                                    i = e.getMessageFallback,
                                    o = void 0 === i ? ar : i,
                                    a = e.locale,
                                    l = e.messagesOrError,
                                    u = e.namespace,
                                    s = e.onError,
                                    c = e.timeZone,
                                    d = (0, tX._)(l, oT);

                                function f(e, t, n, r) {
                                    var i = new oT(t, n);
                                    return s(i), null != r ? r : o({
                                        error: i,
                                        key: e,
                                        namespace: u
                                    })
                                }

                                function h(e, i, h, p) {
                                    var m, v, y;
                                    if (d) {
                                        if (!p) return s(l), o({
                                            error: l,
                                            key: e,
                                            namespace: u
                                        });
                                        m = p
                                    } else try {
                                        m = ao(a, l, e, u)
                                    } catch (t) {
                                        if (!p) return f(e, ok.MISSING_MESSAGE, t.message, p);
                                        m = p
                                    }
                                    try {
                                        var g, b = an(u, e);
                                        return at(b, m, i ? (g = {}, Object.keys(i).forEach(function(e) {
                                            var t, n = 0,
                                                r = i[e];
                                            t = "function" == typeof r ? function(t) {
                                                var i = r(t);
                                                return (0, eY.isValidElement)(i) ? (0, eY.cloneElement)(i, {
                                                    key: e + n++
                                                }) : i
                                            } : r, g[e] = t
                                        }), g) : i, {
                                            cache: t,
                                            formatters: r,
                                            globalFormats: n,
                                            formats: h,
                                            locale: a,
                                            timeZone: c
                                        })
                                    } catch (t) {
                                        return (0, tX._)(t, oT) ? (v = t.code, y = t.originalMessage) : (v = ok.FORMATTING_ERROR, y = t.message), f(e, v, y, p)
                                    }
                                }

                                function p(e, t, n, r) {
                                    var i = h(e, t, n, r);
                                    return "string" != typeof i ? f(e, ok.INVALID_MESSAGE, void 0) : i
                                }
                                return p.rich = h, p.markup = function(e, t, n, r) {
                                    return h(e, t, n, r)
                                }, p.raw = function(e) {
                                    if (d) return s(l), o({
                                        error: l,
                                        key: e,
                                        namespace: u
                                    });
                                    try {
                                        return ao(a, l, e, u)
                                    } catch (t) {
                                        return f(e, ok.MISSING_MESSAGE, t.message)
                                    }
                                }, p.has = function(e) {
                                    if (d) return !1;
                                    try {
                                        return ao(a, l, e, u), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }, p
                            }(tl(e0({}, e), {
                                messagesOrError: t
                            }))
                    }, [o, l, u, f, h, c, a, s, d]));
                    return (0, eY.useMemo)(function() {
                        return Object.assign(function(t, n, r) {
                            var i = av(t);
                            return void 0 === r || p.has(i) ? p(i, n) : (a1("TranslationKeyNotFound", e, i), r)
                        }, {
                            rich: function(e, t) {
                                return p.rich(av(e), t)
                            },
                            has: function(e) {
                                return a0(e) && p.has(av(e))
                            },
                            dynamic: function(t, n) {
                                var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
                                if (!a0(t)) return a1("TranslationKeyNotFound", e, String(t)), r;
                                var i = av(t),
                                    o = p.has(i);
                                return o || a1("TranslationKeyNotFound", e, i), o ? p(i, n) : r
                            },
                            html: function(t, n, r) {
                                if (!a0(t)) return a1("TranslationKeyNotFound", e, String(t)), null;
                                var i = av(t);
                                if (!p.has(i)) return a1("TranslationKeyNotFound", e, i), null;
                                var o = am(function(e) {
                                    return p(i, e)
                                }, n, r);
                                return null == o && a1("TranslationMalformed", e, i), o
                            }
                        })
                    }, [p, e])
                },
                a3 = function(e) {
                    return function(t, n, r) {
                        var i = e.find(function(e) {
                            return e.has(t)
                        });
                        return i ? i.dynamic(t, n && Object.fromEntries(Object.entries(n).filter(function(e) {
                            return "string" == typeof e[1] || "number" == typeof e[1] || (0, tX._)(e[1], Date)
                        }))) : null != r ? r : ""
                    }
                },
                a4 = ["Feature.GameLaunchGuestMode", "Common.VisitGame", "CommonUI.Controls", "Feature.ExperienceDetails", "Feature.DownloadLanding", "Feature.Build", "Feature.Friends"],
                a5 = function() {
                    var e = tW(a4, 7),
                        t = e[0],
                        n = e[1],
                        r = e[2],
                        i = e[3],
                        o = e[4],
                        a = e[5],
                        l = e[6],
                        u = a2(t),
                        s = a2(n),
                        c = a2(r),
                        d = a2(i),
                        f = a2(o),
                        h = a2(a),
                        p = a2(l);
                    return (0, eY.useMemo)(function() {
                        return a3([p, h, f, d, c, s, u])
                    }, [u, s, c, d, f, h, p])
                },
                a6 = function(e) {
                    var t = e.onButtonClick,
                        n = e.buttonWidth,
                        r = e.buttonClassName,
                        i = a5();
                    return (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)(of, {
                            "data-testid": "play-action-needed-button",
                            variant: "Emphasis",
                            style: og,
                            className: iK()(oy(void 0 === n ? ov : n), void 0 === r ? "game-play-button-action-needed-lg" : r),
                            onClick: t,
                            children: i(tf.Unlock)
                        }), (0, iV.jsx)("div", {
                            id: "access-management-upsell-container-v1"
                        })]
                    })
                },
                a8 = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.pageContext,
                        i = (0, eY.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), e8(tp.PlayButtonUpsellExperienceApprovalTriggered), ij(t, tm.experienceApprovalUpsellName, tu.ContextualPlayabilityRequireParentApproval, r);
                            var n = iI();
                            n ? n({
                                featureName: "CanApproveExperience",
                                namespace: tg.accountManagement,
                                isAsyncCall: !1,
                                usePrologue: !0,
                                ampRecourseData: {
                                    universeId: t,
                                    experienceManagementAction: "Approve"
                                }
                            }).catch(function() {
                                e8(tp.PlayButtonUpsellExperienceApprovalError)
                            }) : e8(tp.PlayButtonUpsellExperienceApprovalError)
                        }, [t, r]);
                    return (0, iV.jsx)(a6, {
                        onButtonClick: i,
                        buttonClassName: n
                    })
                };
            a8.defaultProps = {
                buttonClassName: void 0
            };
            var a7 = function(e) {
                    var t = e.buttonClassName,
                        n = e.buttonWidth;
                    return (0, iV.jsx)(of, {
                        "data-testid": "play-button-loading",
                        variant: "Emphasis",
                        isLoading: !0,
                        "aria-label": "Loading",
                        style: og,
                        className: iK()(oy(void 0 === n ? ov : n), void 0 === t ? "game-play-button-lg" : t)
                    })
                },
                a9 = {
                    Small: "padding-xsmall",
                    Medium: "padding-small",
                    Large: "padding-small"
                },
                le = {
                    Utility: "bg-action-link",
                    OverMedia: "bg-over-media-100"
                },
                lt = function(e) {
                    var t = e.variant,
                        n = e.size,
                        r = e.isCircular,
                        i = e.className,
                        o = tE(e, ["variant", "size", "isCircular", "className"]);
                    return eX().createElement("button", e0({
                        type: "button",
                        className: i2("foundation-web-close-affordance flex stroke-none bg-none cursor-pointer", i3, le[t], a9[n], r && "radius-circle", i)
                    }, o), eX().createElement(i4, null), eX().createElement(i8, {
                        name: "icon-regular-x",
                        size: n
                    }))
                };

            function ln(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = n.checkForDefaultPrevented,
                    i = void 0 === r || r;
                return function(n) {
                    if (null == e || e(n), !1 === i || !n.defaultPrevented) return null == t ? void 0 : t(n)
                }
            }

            function lr() {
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
                            return e0({}, e, r(t)["__scope".concat(i)])
                        }, {});
                        return eY.useMemo(function() {
                            return eQ({}, "__scope".concat(r.scopeName), n)
                        }, [n])
                    }
                };
                return i.scopeName = r.scopeName, i
            }
            var li = (null == (eC = globalThis) ? void 0 : eC.document) ? eY.useLayoutEffect : function() {},
                lo = eY[" useId ".trim().toString()] || function() {},
                la = 0;

            function ll(e) {
                var t = tW(eY.useState(lo()), 2),
                    n = t[0],
                    r = t[1];
                return li(function() {
                    e || r(function(e) {
                        return null != e ? e : String(la++)
                    })
                }, [e]), e || (n ? "radix-".concat(n) : "")
            }

            function lu(e) {
                var t = eY.useRef(e);
                return eY.useEffect(function() {
                    t.current = e
                }), eY.useMemo(function() {
                    return function() {
                        for (var e, n = arguments.length, r = Array(n), i = 0; i < n; i++) r[i] = arguments[i];
                        return null == (e = t.current) ? void 0 : e.call.apply(e, [t].concat(t8(r)))
                    }
                }, [])
            }
            var ls = window.RadixUI["react-dismissable-layer"],
                lc = window.RadixUI["react-focus-scope"],
                ld = window.ReactDOM,
                lf = n.n(ld);

            function lh(e) {
                var t, n, r = (t = e, (n = eY.forwardRef(function(e, t) {
                        var n = e.children,
                            r = tE(e, ["children"]);
                        if (eY.isValidElement(n)) {
                            var i, o, a, l, u, s = (u = (l = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                c = function(e, t) {
                                    var n = e0({}, t);
                                    for (var r in t) ! function(r) {
                                        var i = e[r],
                                            o = t[r];
                                        /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                            for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                            o.apply(void 0, t8(t)), i.apply(void 0, t8(t))
                                        } : i && (n[r] = i) : "style" === r ? n[r] = e0({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                    }(r);
                                    return e0({}, e, n)
                                }(r, n.props);
                            return n.type !== eY.Fragment && (c.ref = t ? oe(t, s) : s), eY.cloneElement(n, c)
                        }
                        return eY.Children.count(n) > 1 ? eY.Children.only(null) : null
                    })).displayName = "".concat(t, ".SlotClone"), n),
                    i = eY.forwardRef(function(e, t) {
                        var n = e.children,
                            i = tE(e, ["children"]),
                            o = eY.Children.toArray(n),
                            a = o.find(lm);
                        if (a) {
                            var l = a.props.children,
                                u = o.map(function(e) {
                                    return e !== a ? e : eY.Children.count(l) > 1 ? eY.Children.only(null) : eY.isValidElement(l) ? l.props.children : null
                                });
                            return (0, iV.jsx)(r, tl(e0({}, i), {
                                ref: t,
                                children: eY.isValidElement(l) ? eY.cloneElement(l, void 0, u) : null
                            }))
                        }
                        return (0, iV.jsx)(r, tl(e0({}, i), {
                            ref: t,
                            children: n
                        }))
                    });
                return i.displayName = "".concat(e, ".Slot"), i
            }
            var lp = Symbol("radix.slottable");

            function lm(e) {
                return eY.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === lp
            }
            var lv = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "span", "svg", "ul"].reduce(function(e, t) {
                    var n = lh("Primitive.".concat(t)),
                        r = eY.forwardRef(function(e, r) {
                            var i = e.asChild,
                                o = tE(e, ["asChild"]),
                                a = i ? n : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, iV.jsx)(a, tl(e0({}, o), {
                                ref: r
                            }))
                        });
                    return r.displayName = "Primitive.".concat(t), tl(e0({}, e), eQ({}, t, r))
                }, {}),
                ly = eY.forwardRef(function(e, t) {
                    var n, r, i = e.container,
                        o = tE(e, ["container"]),
                        a = tW(eY.useState(!1), 2),
                        l = a[0],
                        u = a[1];
                    li(function() {
                        return u(!0)
                    }, []);
                    var s = i || l && (null == (r = globalThis) || null == (n = r.document) ? void 0 : n.body);
                    return s ? lf().createPortal((0, iV.jsx)(lv.div, tl(e0({}, o), {
                        ref: t
                    })), s) : null
                });
            ly.displayName = "Portal";
            var lg = function(e) {
                var t, n, r, i, o, a, l, u, s, c, d, f, h, p, m, v, y, g = e.present,
                    b = e.children,
                    w = (t = g, o = (i = tW(eY.useState(), 2))[0], a = i[1], l = eY.useRef({}), u = eY.useRef(t), s = eY.useRef("none"), d = (c = tW((n = t ? "mounted" : "unmounted", r = {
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
                    }, eY.useReducer(function(e, t) {
                        var n = r[e][t];
                        return null != n ? n : e
                    }, n)), 2))[0], f = c[1], eY.useEffect(function() {
                        var e = lb(l.current);
                        s.current = "mounted" === d ? e : "none"
                    }, [d]), li(function() {
                        var e = l.current,
                            n = u.current;
                        if (n !== t) {
                            var r = s.current,
                                i = lb(e);
                            t ? f("MOUNT") : "none" === i || (null == e ? void 0 : e.display) === "none" ? f("UNMOUNT") : n && r !== i ? f("ANIMATION_OUT") : f("UNMOUNT"), u.current = t
                        }
                    }, [t, f]), li(function() {
                        if (o) {
                            var e, t, n = null != (e = o.ownerDocument.defaultView) ? e : window,
                                r = function(e) {
                                    var r = lb(l.current).includes(e.animationName);
                                    if (e.target === o && r && (f("ANIMATION_END"), !u.current)) {
                                        var i = o.style.animationFillMode;
                                        o.style.animationFillMode = "forwards", t = n.setTimeout(function() {
                                            "forwards" === o.style.animationFillMode && (o.style.animationFillMode = i)
                                        })
                                    }
                                },
                                i = function(e) {
                                    e.target === o && (s.current = lb(l.current))
                                };
                            return o.addEventListener("animationstart", i), o.addEventListener("animationcancel", r), o.addEventListener("animationend", r),
                                function() {
                                    n.clearTimeout(t), o.removeEventListener("animationstart", i), o.removeEventListener("animationcancel", r), o.removeEventListener("animationend", r)
                                }
                        }
                        f("ANIMATION_END")
                    }, [o, f]), {
                        isPresent: ["mounted", "unmountSuspended"].includes(d),
                        ref: eY.useCallback(function(e) {
                            e && (l.current = getComputedStyle(e)), a(e)
                        }, [])
                    }),
                    E = "function" == typeof b ? b({
                        present: w.isPresent
                    }) : eY.Children.only(b),
                    I = ot(w.ref, (y = (v = null == (p = Object.getOwnPropertyDescriptor((h = E).props, "ref")) ? void 0 : p.get) && "isReactWarning" in v && v.isReactWarning) ? h.ref : (y = (v = null == (m = Object.getOwnPropertyDescriptor(h, "ref")) ? void 0 : m.get) && "isReactWarning" in v && v.isReactWarning) ? h.props.ref : h.props.ref || h.ref);
                return "function" == typeof b || w.isPresent ? eY.cloneElement(E, {
                    ref: I
                }) : null
            };

            function lb(e) {
                return (null == e ? void 0 : e.animationName) || "none"
            }
            lg.displayName = "Presence";
            var lw = window.RadixUI["react-focus-guards"],
                lE = function() {
                    return (lE = Object.assign || function(e) {
                        for (var t, n = 1, r = arguments.length; n < r; n++)
                            for (var i in t = arguments[n]) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
                        return e
                    }).apply(this, arguments)
                };

            function lI(e, t) {
                var n = {};
                for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && 0 > t.indexOf(r) && (n[r] = e[r]);
                if (null != e && "function" == typeof Object.getOwnPropertySymbols)
                    for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) 0 > t.indexOf(r[i]) && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
                return n
            }
            var lS = "right-scroll-bar-position",
                lP = "width-before-scroll-bar";

            function lx(e, t) {
                return "function" == typeof e ? e(t) : e && (e.current = t), e
            }
            var lA = "u" > typeof window ? eY.useLayoutEffect : eY.useEffect,
                lC = new WeakMap,
                lT = (void 0 === U && (U = {}), (void 0 === D && (D = function(e) {
                    return e
                }), M = [], j = !1, F = {
                    read: function() {
                        if (j) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
                        return M.length ? M[M.length - 1] : null
                    },
                    useMedium: function(e) {
                        var t = D(e, j);
                        return M.push(t),
                            function() {
                                M = M.filter(function(e) {
                                    return e !== t
                                })
                            }
                    },
                    assignSyncMedium: function(e) {
                        for (j = !0; M.length;) {
                            var t = M;
                            M = [], t.forEach(e)
                        }
                        M = {
                            push: function(t) {
                                return e(t)
                            },
                            filter: function() {
                                return M
                            }
                        }
                    },
                    assignMedium: function(e) {
                        j = !0;
                        var t = [];
                        if (M.length) {
                            var n = M;
                            M = [], n.forEach(e), t = M
                        }
                        var r = function() {
                                var n = t;
                                t = [], n.forEach(e)
                            },
                            i = function() {
                                return Promise.resolve().then(r)
                            };
                        i(), M = {
                            push: function(e) {
                                t.push(e), i()
                            },
                            filter: function(e) {
                                return t = t.filter(e), M
                            }
                        }
                    }
                }).options = lE({
                    async: !0,
                    ssr: !1
                }, U), F),
                lk = function() {},
                l_ = eY.forwardRef(function(e, t) {
                    var n, r, i, o, a = eY.useRef(null),
                        l = eY.useState({
                            onScrollCapture: lk,
                            onWheelCapture: lk,
                            onTouchMoveCapture: lk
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
                        S = lI(e, ["forwardProps", "children", "className", "removeScrollBar", "enabled", "shards", "sideCar", "noRelative", "noIsolation", "inert", "allowPinchZoom", "as", "gapMode"]),
                        P = (n = [a, t], r = function(e) {
                            return n.forEach(function(t) {
                                return lx(t, e)
                            })
                        }, (i = (0, eY.useState)(function() {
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
                        })[0]).callback = r, o = i.facade, lA(function() {
                            var e = lC.get(o);
                            if (e) {
                                var t = new Set(e),
                                    r = new Set(n),
                                    i = o.current;
                                t.forEach(function(e) {
                                    r.has(e) || lx(e, null)
                                }), r.forEach(function(e) {
                                    t.has(e) || lx(e, i)
                                })
                            }
                            lC.set(o, n)
                        }, [n]), o),
                        x = lE(lE({}, S), u);
                    return eY.createElement(eY.Fragment, null, p && eY.createElement(v, {
                        sideCar: lT,
                        removeScrollBar: h,
                        shards: m,
                        noRelative: y,
                        noIsolation: g,
                        inert: b,
                        setCallbacks: s,
                        allowPinchZoom: !!w,
                        lockRef: a,
                        gapMode: I
                    }), c ? eY.cloneElement(eY.Children.only(d), lE(lE({}, x), {
                        ref: P
                    })) : eY.createElement(void 0 === E ? "div" : E, lE({}, x, {
                        className: f,
                        ref: P
                    }), d))
                });
            l_.defaultProps = {
                enabled: !0,
                removeScrollBar: !0,
                inert: !1
            }, l_.classNames = {
                fullWidth: lP,
                zeroRight: lS
            };
            var lO = function(e) {
                var t = e.sideCar,
                    n = lI(e, ["sideCar"]);
                if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
                var r = t.read();
                if (!r) throw Error("Sidecar medium not found");
                return eY.createElement(r, lE({}, n))
            };
            lO.isSideCarExport = !0;
            var lR = function() {
                    var e = 0,
                        t = null;
                    return {
                        add: function(r) {
                            if (0 == e && (t = function() {
                                    if (!document) return null;
                                    var e = document.createElement("style");
                                    e.type = "text/css";
                                    var t = eT || n.nc;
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
                lN = function() {
                    var e = lR();
                    return function(t, n) {
                        eY.useEffect(function() {
                            return e.add(t),
                                function() {
                                    e.remove()
                                }
                        }, [t && n])
                    }
                },
                lL = function() {
                    var e = lN();
                    return function(t) {
                        return e(t.styles, t.dynamic), null
                    }
                },
                lB = {
                    left: 0,
                    top: 0,
                    right: 0,
                    gap: 0
                },
                lU = function(e) {
                    return parseInt(e || "", 10) || 0
                },
                lD = function(e) {
                    var t = window.getComputedStyle(document.body),
                        n = t["padding" === e ? "paddingLeft" : "marginLeft"],
                        r = t["padding" === e ? "paddingTop" : "marginTop"],
                        i = t["padding" === e ? "paddingRight" : "marginRight"];
                    return [lU(n), lU(r), lU(i)]
                },
                lM = function(e) {
                    if (void 0 === e && (e = "margin"), "u" < typeof window) return lB;
                    var t = lD(e),
                        n = document.documentElement.clientWidth,
                        r = window.innerWidth;
                    return {
                        left: t[0],
                        top: t[1],
                        right: t[2],
                        gap: Math.max(0, r - n + t[2] - t[0])
                    }
                },
                lj = lL(),
                lF = "data-scroll-locked",
                lH = function(e, t, n, r) {
                    var i = e.left,
                        o = e.top,
                        a = e.right,
                        l = e.gap;
                    return void 0 === n && (n = "margin"), "\n  .".concat("with-scroll-bars-hidden", " {\n   overflow: hidden ").concat(r, ";\n   padding-right: ").concat(l, "px ").concat(r, ";\n  }\n  body[").concat(lF, "] {\n    overflow: hidden ").concat(r, ";\n    overscroll-behavior: contain;\n    ").concat([t && "position: relative ".concat(r, ";"), "margin" === n && "\n    padding-left: ".concat(i, "px;\n    padding-top: ").concat(o, "px;\n    padding-right: ").concat(a, "px;\n    margin-left:0;\n    margin-top:0;\n    margin-right: ").concat(l, "px ").concat(r, ";\n    "), "padding" === n && "padding-right: ".concat(l, "px ").concat(r, ";")].filter(Boolean).join(""), "\n  }\n  \n  .").concat(lS, " {\n    right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(lP, " {\n    margin-right: ").concat(l, "px ").concat(r, ";\n  }\n  \n  .").concat(lS, " .").concat(lS, " {\n    right: 0 ").concat(r, ";\n  }\n  \n  .").concat(lP, " .").concat(lP, " {\n    margin-right: 0 ").concat(r, ";\n  }\n  \n  body[").concat(lF, "] {\n    ").concat("--removed-body-scroll-bar-size", ": ").concat(l, "px;\n  }\n")
                },
                lG = function() {
                    var e = parseInt(document.body.getAttribute(lF) || "0", 10);
                    return isFinite(e) ? e : 0
                },
                lz = function() {
                    eY.useEffect(function() {
                        return document.body.setAttribute(lF, (lG() + 1).toString()),
                            function() {
                                var e = lG() - 1;
                                e <= 0 ? document.body.removeAttribute(lF) : document.body.setAttribute(lF, e.toString())
                            }
                    }, [])
                },
                lW = function(e) {
                    var t = e.noRelative,
                        n = e.noImportant,
                        r = e.gapMode,
                        i = void 0 === r ? "margin" : r;
                    lz();
                    var o = eY.useMemo(function() {
                        return lM(i)
                    }, [i]);
                    return eY.createElement(lj, {
                        styles: lH(o, !t, i, n ? "" : "!important")
                    })
                },
                lV = !1;
            if ("u" > typeof window) try {
                var lq = Object.defineProperty({}, "passive", {
                    get: function() {
                        return lV = !0, !0
                    }
                });
                window.addEventListener("test", lq, lq), window.removeEventListener("test", lq, lq)
            } catch (e) {
                lV = !1
            }
            var lK = !!lV && {
                    passive: !1
                },
                lZ = function(e, t) {
                    if (!(0, tX._)(e, Element)) return !1;
                    var n = window.getComputedStyle(e);
                    return "hidden" !== n[t] && (n.overflowY !== n.overflowX || "TEXTAREA" === e.tagName || "visible" !== n[t])
                },
                lJ = function(e, t) {
                    var n = t.ownerDocument,
                        r = t;
                    do {
                        if ("u" > typeof ShadowRoot && (0, tX._)(r, ShadowRoot) && (r = r.host), lY(e, r)) {
                            var i = lX(e, r);
                            if (i[1] > i[2]) return !0
                        }
                        r = r.parentNode
                    } while (r && r !== n.body);
                    return !1
                },
                lY = function(e, t) {
                    return "v" === e ? lZ(t, "overflowY") : lZ(t, "overflowX")
                },
                lX = function(e, t) {
                    return "v" === e ? [t.scrollTop, t.scrollHeight, t.clientHeight] : [t.scrollLeft, t.scrollWidth, t.clientWidth]
                },
                l$ = function(e, t, n, r, i) {
                    var o, a = (o = window.getComputedStyle(t).direction, "h" === e && "rtl" === o ? -1 : 1),
                        l = a * r,
                        u = n.target,
                        s = t.contains(u),
                        c = !1,
                        d = l > 0,
                        f = 0,
                        h = 0;
                    do {
                        if (!u) break;
                        var p = lX(e, u),
                            m = p[0],
                            v = p[1] - p[2] - a * m;
                        (m || v) && lY(e, u) && (f += v, h += m);
                        var y = u.parentNode;
                        u = y && y.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? y.host : y
                    } while (!s && u !== document.body || s && (t.contains(u) || t === u));
                    return d && (i && 1 > Math.abs(f) || !i && l > f) ? c = !0 : !d && (i && 1 > Math.abs(h) || !i && -l > h) && (c = !0), c
                },
                lQ = function(e) {
                    return "changedTouches" in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0]
                },
                l0 = function(e) {
                    return [e.deltaX, e.deltaY]
                },
                l1 = function(e) {
                    return e && "current" in e ? e.current : e
                },
                l2 = 0,
                l3 = [],
                l4 = (H = function(e) {
                    var t = eY.useRef([]),
                        n = eY.useRef([0, 0]),
                        r = eY.useRef(),
                        i = eY.useState(l2++)[0],
                        o = eY.useState(lL)[0],
                        a = eY.useRef(e);
                    eY.useEffect(function() {
                        a.current = e
                    }, [e]), eY.useEffect(function() {
                        if (e.inert) {
                            document.body.classList.add("block-interactivity-".concat(i));
                            var t = (function(e, t, n) {
                                if (n || 2 == arguments.length)
                                    for (var r, i = 0, o = t.length; i < o; i++) !r && i in t || (r || (r = Array.prototype.slice.call(t, 0, i)), r[i] = t[i]);
                                return e.concat(r || Array.prototype.slice.call(t))
                            })([e.lockRef.current], (e.shards || []).map(l1), !0).filter(Boolean);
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
                    var l = eY.useCallback(function(e, t) {
                            if ("touches" in e && 2 === e.touches.length || "wheel" === e.type && e.ctrlKey) return !a.current.allowPinchZoom;
                            var i, o = lQ(e),
                                l = n.current,
                                u = "deltaX" in e ? e.deltaX : l[0] - o[0],
                                s = "deltaY" in e ? e.deltaY : l[1] - o[1],
                                c = e.target,
                                d = Math.abs(u) > Math.abs(s) ? "h" : "v";
                            if ("touches" in e && "h" === d && "range" === c.type) return !1;
                            var f = lJ(d, c);
                            if (!f) return !0;
                            if (f ? i = d : (i = "v" === d ? "h" : "v", f = lJ(d, c)), !f) return !1;
                            if (!r.current && "changedTouches" in e && (u || s) && (r.current = i), !i) return !0;
                            var h = r.current || i;
                            return l$(h, t, e, "h" === h ? u : s, !0)
                        }, []),
                        u = eY.useCallback(function(e) {
                            if (l3.length && l3[l3.length - 1] === o) {
                                var n = "deltaY" in e ? l0(e) : lQ(e),
                                    r = t.current.filter(function(t) {
                                        var r;
                                        return t.name === e.type && (t.target === e.target || e.target === t.shadowParent) && (r = t.delta, r[0] === n[0] && r[1] === n[1])
                                    })[0];
                                if (r && r.should) {
                                    e.cancelable && e.preventDefault();
                                    return
                                }
                                if (!r) {
                                    var i = (a.current.shards || []).map(l1).filter(Boolean).filter(function(t) {
                                        return t.contains(e.target)
                                    });
                                    (i.length > 0 ? l(e, i[0]) : !a.current.noIsolation) && e.cancelable && e.preventDefault()
                                }
                            }
                        }, []),
                        s = eY.useCallback(function(e, n, r, i) {
                            var o = {
                                name: e,
                                delta: n,
                                target: r,
                                should: i,
                                shadowParent: function(e) {
                                    for (var t = null; null !== e;)(0, tX._)(e, ShadowRoot) && (t = e.host, e = e.host), e = e.parentNode;
                                    return t
                                }(r)
                            };
                            t.current.push(o), setTimeout(function() {
                                t.current = t.current.filter(function(e) {
                                    return e !== o
                                })
                            }, 1)
                        }, []),
                        c = eY.useCallback(function(e) {
                            n.current = lQ(e), r.current = void 0
                        }, []),
                        d = eY.useCallback(function(t) {
                            s(t.type, l0(t), t.target, l(t, e.lockRef.current))
                        }, []),
                        f = eY.useCallback(function(t) {
                            s(t.type, lQ(t), t.target, l(t, e.lockRef.current))
                        }, []);
                    eY.useEffect(function() {
                        return l3.push(o), e.setCallbacks({
                                onScrollCapture: d,
                                onWheelCapture: d,
                                onTouchMoveCapture: f
                            }), document.addEventListener("wheel", u, lK), document.addEventListener("touchmove", u, lK), document.addEventListener("touchstart", c, lK),
                            function() {
                                l3 = l3.filter(function(e) {
                                    return e !== o
                                }), document.removeEventListener("wheel", u, lK), document.removeEventListener("touchmove", u, lK), document.removeEventListener("touchstart", c, lK)
                            }
                    }, []);
                    var h = e.removeScrollBar,
                        p = e.inert;
                    return eY.createElement(eY.Fragment, null, p ? eY.createElement(o, {
                        styles: "\n  .block-interactivity-".concat(i, " {pointer-events: none;}\n  .allow-interactivity-").concat(i, " {pointer-events: all;}\n")
                    }) : null, h ? eY.createElement(lW, {
                        noRelative: e.noRelative,
                        gapMode: e.gapMode
                    }) : null)
                }, lT.useMedium(H), lO),
                l5 = eY.forwardRef(function(e, t) {
                    return eY.createElement(l_, lE({}, e, {
                        ref: t,
                        sideCar: l4
                    }))
                });
            l5.classNames = l_.classNames;
            var l6 = new WeakMap,
                l8 = new WeakMap,
                l7 = {},
                l9 = 0,
                ue = function(e) {
                    return e && (e.host || ue(e.parentNode))
                },
                ut = function(e, t, n, r) {
                    var i = (Array.isArray(e) ? e : [e]).map(function(e) {
                        if (t.contains(e)) return e;
                        var n = ue(e);
                        return n && t.contains(n) ? n : (console.error("aria-hidden", e, "in not contained inside", t, ". Doing nothing"), null)
                    }).filter(function(e) {
                        return !!e
                    });
                    l7[n] || (l7[n] = new WeakMap);
                    var o = l7[n],
                        a = [],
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
                                    u = (l6.get(e) || 0) + 1,
                                    s = (o.get(e) || 0) + 1;
                                l6.set(e, u), o.set(e, s), a.push(e), 1 === u && i && l8.set(e, !0), 1 === s && e.setAttribute(n, "true"), i || e.setAttribute(r, "true")
                            } catch (t) {
                                console.error("aria-hidden: cannot operate on ", e, t)
                            }
                        })
                    };
                    return c(t), l.clear(), l9++,
                        function() {
                            a.forEach(function(e) {
                                var t = l6.get(e) - 1,
                                    i = o.get(e) - 1;
                                l6.set(e, t), o.set(e, i), t || (l8.has(e) || e.removeAttribute(r), l8.delete(e)), i || e.removeAttribute(n)
                            }), --l9 || (l6 = new WeakMap, l6 = new WeakMap, l8 = new WeakMap, l7 = {})
                        }
                },
                un = function(e, t, n) {
                    void 0 === n && (n = "data-aria-hidden");
                    var r = Array.from(Array.isArray(e) ? e : [e]),
                        i = t || ("u" < typeof document ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body);
                    return i ? (r.push.apply(r, Array.from(i.querySelectorAll("[aria-live], script"))), ut(r, i, n, "aria-hidden")) : function() {
                        return null
                    }
                },
                ur = "Dialog",
                ui = tW(function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : [],
                        n = [],
                        r = function() {
                            var t = n.map(function(e) {
                                return eY.createContext(e)
                            });
                            return function(n) {
                                var r = (null == n ? void 0 : n[e]) || t;
                                return eY.useMemo(function() {
                                    return eQ({}, "__scope".concat(e), tl(e0({}, n), eQ({}, e, r)))
                                }, [n, r])
                            }
                        };
                    return r.scopeName = e, [function(t, r) {
                        var i = eY.createContext(r),
                            o = n.length;
                        n = t8(n).concat([r]);
                        var a = function(t) {
                            var n, r = t.scope,
                                a = t.children,
                                l = tE(t, ["scope", "children"]),
                                u = (null == r || null == (n = r[e]) ? void 0 : n[o]) || i,
                                s = eY.useMemo(function() {
                                    return l
                                }, Object.values(l));
                            return (0, iV.jsx)(u.Provider, {
                                value: s,
                                children: a
                            })
                        };
                        return a.displayName = t + "Provider", [a, function(n, a) {
                            var l, u = (null == a || null == (l = a[e]) ? void 0 : l[o]) || i,
                                s = eY.useContext(u);
                            if (s) return s;
                            if (void 0 !== r) return r;
                            throw Error("`".concat(n, "` must be used within `").concat(t, "`"))
                        }]
                    }, lr.apply(void 0, [r].concat(t8(t)))]
                }(ur), 2),
                uo = ui[0];
            ui[1];
            var ua = tW(uo(ur), 2),
                ul = ua[0],
                uu = ua[1],
                us = function(e) {
                    var t, n, r, i, o, a, l, u, s, c, d, f, h, p, m, v, y, g = e.__scopeDialog,
                        b = e.children,
                        w = e.open,
                        E = e.defaultOpen,
                        I = e.onOpenChange,
                        S = e.modal,
                        P = eY.useRef(null),
                        x = eY.useRef(null),
                        A = tW((s = (u = {
                            prop: w,
                            defaultProp: E,
                            onChange: I
                        }).prop, h = (f = tW((n = (t = {
                            defaultProp: u.defaultProp,
                            onChange: d = void 0 === (c = u.onChange) ? function() {} : c
                        }).defaultProp, r = t.onChange, o = tW(i = eY.useState(n), 1)[0], a = eY.useRef(o), l = lu(r), eY.useEffect(function() {
                            a.current !== o && (l(o), a.current = o)
                        }, [o, a, l]), i), 2))[0], p = f[1], v = (m = void 0 !== s) ? s : h, y = lu(d), [v, eY.useCallback(function(e) {
                            if (m) {
                                var t = "function" == typeof e ? e(s) : e;
                                t !== s && y(t)
                            } else p(e)
                        }, [m, s, p, y])]), 2),
                        C = A[0],
                        T = A[1];
                    return (0, iV.jsx)(ul, {
                        scope: g,
                        triggerRef: P,
                        contentRef: x,
                        contentId: ll(),
                        titleId: ll(),
                        descriptionId: ll(),
                        open: void 0 !== C && C,
                        onOpenChange: T,
                        onOpenToggle: eY.useCallback(function() {
                            return T(function(e) {
                                return !e
                            })
                        }, [T]),
                        modal: void 0 === S || S,
                        children: b
                    })
                };
            us.displayName = ur;
            var uc = "DialogTrigger";
            eY.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = tE(e, ["__scopeDialog"]),
                    i = uu(uc, n),
                    o = ot(t, i.triggerRef);
                return (0, iV.jsx)(lv.button, tl(e0({
                    type: "button",
                    "aria-haspopup": "dialog",
                    "aria-expanded": i.open,
                    "aria-controls": i.contentId,
                    "data-state": u_(i.open)
                }, r), {
                    ref: o,
                    onClick: ln(e.onClick, i.onOpenToggle)
                }))
            }).displayName = uc;
            var ud = "DialogPortal",
                uf = tW(uo(ud, {
                    forceMount: void 0
                }), 2),
                uh = uf[0],
                up = uf[1],
                um = function(e) {
                    var t = e.__scopeDialog,
                        n = e.forceMount,
                        r = e.children,
                        i = e.container,
                        o = uu(ud, t);
                    return (0, iV.jsx)(uh, {
                        scope: t,
                        forceMount: n,
                        children: eY.Children.map(r, function(e) {
                            return (0, iV.jsx)(lg, {
                                present: n || o.open,
                                children: (0, iV.jsx)(ly, {
                                    asChild: !0,
                                    container: i,
                                    children: e
                                })
                            })
                        })
                    })
                };
            um.displayName = ud;
            var uv = "DialogOverlay",
                uy = eY.forwardRef(function(e, t) {
                    var n = up(uv, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = tE(e, ["forceMount"]),
                        a = uu(uv, e.__scopeDialog);
                    return a.modal ? (0, iV.jsx)(lg, {
                        present: i || a.open,
                        children: (0, iV.jsx)(ub, tl(e0({}, o), {
                            ref: t
                        }))
                    }) : null
                });
            uy.displayName = uv;
            var ug = lh("DialogOverlay.RemoveScroll"),
                ub = eY.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tE(e, ["__scopeDialog"]),
                        i = uu(uv, n);
                    return (0, iV.jsx)(l5, {
                        as: ug,
                        allowPinchZoom: !0,
                        shards: [i.contentRef],
                        children: (0, iV.jsx)(lv.div, tl(e0({
                            "data-state": u_(i.open)
                        }, r), {
                            ref: t,
                            style: e0({
                                pointerEvents: "auto"
                            }, r.style)
                        }))
                    })
                }),
                uw = "DialogContent",
                uE = eY.forwardRef(function(e, t) {
                    var n = up(uw, e.__scopeDialog),
                        r = e.forceMount,
                        i = void 0 === r ? n.forceMount : r,
                        o = tE(e, ["forceMount"]),
                        a = uu(uw, e.__scopeDialog);
                    return (0, iV.jsx)(lg, {
                        present: i || a.open,
                        children: a.modal ? (0, iV.jsx)(uI, tl(e0({}, o), {
                            ref: t
                        })) : (0, iV.jsx)(uS, tl(e0({}, o), {
                            ref: t
                        }))
                    })
                });
            uE.displayName = uw;
            var uI = eY.forwardRef(function(e, t) {
                    var n = uu(uw, e.__scopeDialog),
                        r = eY.useRef(null),
                        i = ot(t, n.contentRef, r);
                    return eY.useEffect(function() {
                        var e = r.current;
                        if (e) return un(e)
                    }, []), (0, iV.jsx)(uP, tl(e0({}, e), {
                        ref: i,
                        trapFocus: n.open,
                        disableOutsidePointerEvents: !0,
                        onCloseAutoFocus: ln(e.onCloseAutoFocus, function(e) {
                            var t;
                            e.preventDefault(), null == (t = n.triggerRef.current) || t.focus()
                        }),
                        onPointerDownOutside: ln(e.onPointerDownOutside, function(e) {
                            var t = e.detail.originalEvent,
                                n = 0 === t.button && !0 === t.ctrlKey;
                            (2 === t.button || n) && e.preventDefault()
                        }),
                        onFocusOutside: ln(e.onFocusOutside, function(e) {
                            return e.preventDefault()
                        })
                    }))
                }),
                uS = eY.forwardRef(function(e, t) {
                    var n = uu(uw, e.__scopeDialog),
                        r = eY.useRef(!1),
                        i = eY.useRef(!1);
                    return (0, iV.jsx)(uP, tl(e0({}, e), {
                        ref: t,
                        trapFocus: !1,
                        disableOutsidePointerEvents: !1,
                        onCloseAutoFocus: function(t) {
                            var o, a;
                            null == (o = e.onCloseAutoFocus) || o.call(e, t), t.defaultPrevented || (r.current || null == (a = n.triggerRef.current) || a.focus(), t.preventDefault()), r.current = !1, i.current = !1
                        },
                        onInteractOutside: function(t) {
                            null == (o = e.onInteractOutside) || o.call(e, t), t.defaultPrevented || (r.current = !0, "pointerdown" === t.detail.originalEvent.type && (i.current = !0));
                            var o, a, l = t.target;
                            (null == (a = n.triggerRef.current) ? void 0 : a.contains(l)) && t.preventDefault(), "focusin" === t.detail.originalEvent.type && i.current && t.preventDefault()
                        }
                    }))
                }),
                uP = eY.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = e.trapFocus,
                        i = e.onOpenAutoFocus,
                        o = e.onCloseAutoFocus,
                        a = tE(e, ["__scopeDialog", "trapFocus", "onOpenAutoFocus", "onCloseAutoFocus"]),
                        l = uu(uw, n),
                        u = eY.useRef(null),
                        s = ot(t, u);
                    return (0, lw.useFocusGuards)(), (0, iV.jsxs)(iV.Fragment, {
                        children: [(0, iV.jsx)(lc.FocusScope, {
                            asChild: !0,
                            loop: !0,
                            trapped: r,
                            onMountAutoFocus: i,
                            onUnmountAutoFocus: o,
                            children: (0, iV.jsx)(ls.DismissableLayer, tl(e0({
                                role: "dialog",
                                id: l.contentId,
                                "aria-describedby": l.descriptionId,
                                "aria-labelledby": l.titleId,
                                "data-state": u_(l.open)
                            }, a), {
                                ref: s,
                                onDismiss: function() {
                                    return l.onOpenChange(!1)
                                }
                            }))
                        }), (0, iV.jsxs)(iV.Fragment, {
                            children: [(0, iV.jsx)(uL, {
                                titleId: l.titleId
                            }), (0, iV.jsx)(uB, {
                                contentRef: u,
                                descriptionId: l.descriptionId
                            })]
                        })]
                    })
                }),
                ux = "DialogTitle",
                uA = eY.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tE(e, ["__scopeDialog"]),
                        i = uu(ux, n);
                    return (0, iV.jsx)(lv.h2, tl(e0({
                        id: i.titleId
                    }, r), {
                        ref: t
                    }))
                });
            uA.displayName = ux;
            var uC = "DialogDescription";
            eY.forwardRef(function(e, t) {
                var n = e.__scopeDialog,
                    r = tE(e, ["__scopeDialog"]),
                    i = uu(uC, n);
                return (0, iV.jsx)(lv.p, tl(e0({
                    id: i.descriptionId
                }, r), {
                    ref: t
                }))
            }).displayName = uC;
            var uT = "DialogClose",
                uk = eY.forwardRef(function(e, t) {
                    var n = e.__scopeDialog,
                        r = tE(e, ["__scopeDialog"]),
                        i = uu(uT, n);
                    return (0, iV.jsx)(lv.button, tl(e0({
                        type: "button"
                    }, r), {
                        ref: t,
                        onClick: ln(e.onClick, function() {
                            return i.onOpenChange(!1)
                        })
                    }))
                });

            function u_(e) {
                return e ? "open" : "closed"
            }
            uk.displayName = uT;
            var uO = "DialogTitleWarning",
                uR = tW((G = {
                    contentName: uw,
                    titleName: ux,
                    docsSlug: "dialog"
                }, z = eY.createContext(G), (W = function(e) {
                    var t = e.children,
                        n = tE(e, ["children"]),
                        r = eY.useMemo(function() {
                            return n
                        }, Object.values(n));
                    return (0, iV.jsx)(z.Provider, {
                        value: r,
                        children: t
                    })
                }).displayName = uO + "Provider", [W, function(e) {
                    var t = eY.useContext(z);
                    if (t) return t;
                    if (void 0 !== G) return G;
                    throw Error("`".concat(e, "` must be used within `").concat(uO, "`"))
                }]), 2),
                uN = (uR[0], uR[1]),
                uL = function(e) {
                    var t = e.titleId,
                        n = uN(uO),
                        r = "`".concat(n.contentName, "` requires a `").concat(n.titleName, "` for the component to be accessible for screen reader users.\n\nIf you want to hide the `").concat(n.titleName, "`, you can wrap it with our VisuallyHidden component.\n\nFor more information, see https://radix-ui.com/primitives/docs/components/").concat(n.docsSlug);
                    return eY.useEffect(function() {
                        t && (document.getElementById(t) || console.error(r))
                    }, [r, t]), null
                },
                uB = function(e) {
                    var t = e.contentRef,
                        n = e.descriptionId,
                        r = uN("DialogDescriptionWarning"),
                        i = "Warning: Missing `Description` or `aria-describedby={undefined}` for {".concat(r.contentName, "}.");
                    return eY.useEffect(function() {
                        var e, r = null == (e = t.current) ? void 0 : e.getAttribute("aria-describedby");
                        n && r && (document.getElementById(n) || console.warn(i))
                    }, [i, t, n]), null
                },
                uU = Symbol("radix.slottable");

            function uD(e) {
                return eY.isValidElement(e) && "function" == typeof e.type && "__radixId" in e.type && e.type.__radixId === uU
            }
            var uM = ["a", "button", "div", "form", "h2", "h3", "img", "input", "label", "li", "nav", "ol", "p", "select", "span", "svg", "ul"].reduce(function(e, t) {
                    var n, r, i, o, a, l = (n = i = "Primitive.".concat(t), (r = eY.forwardRef(function(e, t) {
                            var n = e.children,
                                r = tE(e, ["children"]);
                            if (eY.isValidElement(n)) {
                                var i, o, a, l, u, s = (u = (l = null == (o = Object.getOwnPropertyDescriptor((i = n).props, "ref")) ? void 0 : o.get) && "isReactWarning" in l && l.isReactWarning) ? i.ref : (u = (l = null == (a = Object.getOwnPropertyDescriptor(i, "ref")) ? void 0 : a.get) && "isReactWarning" in l && l.isReactWarning) ? i.props.ref : i.props.ref || i.ref,
                                    c = function(e, t) {
                                        var n = e0({}, t);
                                        for (var r in t) ! function(r) {
                                            var i = e[r],
                                                o = t[r];
                                            /^on[A-Z]/.test(r) ? i && o ? n[r] = function() {
                                                for (var e = arguments.length, t = Array(e), n = 0; n < e; n++) t[n] = arguments[n];
                                                var r = o.apply(void 0, t8(t));
                                                return i.apply(void 0, t8(t)), r
                                            } : i && (n[r] = i) : "style" === r ? n[r] = e0({}, i, o) : "className" === r && (n[r] = [i, o].filter(Boolean).join(" "))
                                        }(r);
                                        return e0({}, e, n)
                                    }(r, n.props);
                                return n.type !== eY.Fragment && (c.ref = t ? oe(t, s) : s), eY.cloneElement(n, c)
                            }
                            return eY.Children.count(n) > 1 ? eY.Children.only(null) : null
                        })).displayName = "".concat(n, ".SlotClone"), o = r, (a = eY.forwardRef(function(e, t) {
                            var n = e.children,
                                r = tE(e, ["children"]),
                                i = eY.Children.toArray(n),
                                a = i.find(uD);
                            if (a) {
                                var l = a.props.children,
                                    u = i.map(function(e) {
                                        return e !== a ? e : eY.Children.count(l) > 1 ? eY.Children.only(null) : eY.isValidElement(l) ? l.props.children : null
                                    });
                                return (0, iV.jsx)(o, tl(e0({}, r), {
                                    ref: t,
                                    children: eY.isValidElement(l) ? eY.cloneElement(l, void 0, u) : null
                                }))
                            }
                            return (0, iV.jsx)(o, tl(e0({}, r), {
                                ref: t,
                                children: n
                            }))
                        })).displayName = "".concat(i, ".Slot"), a),
                        u = eY.forwardRef(function(e, n) {
                            var r = e.asChild,
                                i = tE(e, ["asChild"]),
                                o = r ? l : t;
                            return "u" > typeof window && (window[Symbol.for("radix-ui")] = !0), (0, iV.jsx)(o, tl(e0({}, i), {
                                ref: n
                            }))
                        });
                    return u.displayName = "Primitive.".concat(t), tl(e0({}, e), eQ({}, t, u))
                }, {}),
                uj = Object.freeze({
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
                uF = eY.forwardRef(function(e, t) {
                    return (0, iV.jsx)(uM.span, tl(e0({}, e), {
                        ref: t,
                        style: e0({}, uj, e.style)
                    }))
                });
            uF.displayName = "VisuallyHidden";
            var uH = (0, eY.createContext)({
                    size: "Medium",
                    isModal: !0,
                    hasCloseAffordance: !1,
                    hasMarginTop: !0,
                    hasMarginBottom: !0,
                    hasDescription: !1,
                    type: "Default"
                }),
                uG = function() {
                    var e = (0, eY.useContext)(uH);
                    if (!e) throw Error("Dialog components must be used within a Dialog");
                    return e
                },
                uz = {
                    Small: "padding-x-large",
                    Medium: "padding-x-xlarge",
                    Large: "padding-x-xlarge"
                },
                uW = {
                    Small: "padding-top-large",
                    Medium: "padding-top-xlarge",
                    Large: "padding-top-xlarge"
                },
                uV = {
                    Small: "padding-bottom-large",
                    Medium: "padding-bottom-xlarge",
                    Large: "padding-bottom-xlarge"
                },
                uq = function(e) {
                    var t = e.open,
                        n = e.onOpenChange,
                        r = e.children,
                        i = e.size,
                        o = e.type,
                        a = void 0 === o ? "Default" : o,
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
                        g = (0, eY.useMemo)(function() {
                            return {
                                size: i,
                                isModal: l,
                                type: a,
                                hasCloseAffordance: u,
                                closeLabel: s,
                                hasMarginTop: d,
                                hasMarginBottom: h,
                                hasDescription: m
                            }
                        }, [i, l, a, u, s, d, h, m]);
                    return (0, eY.useEffect)(function() {
                        y && setTimeout(function() {
                            Object.assign(document.body.style, {
                                pointerEvents: "unset"
                            })
                        }, 0)
                    }, [y, t]), eX().createElement(uH.Provider, {
                        value: g
                    }, eX().createElement(us, {
                        open: t,
                        onOpenChange: n
                    }, r))
                };
            uq.displayName = "Dialog";
            var uK = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.style,
                    i = e.overlayClassName,
                    o = e.overlayStyle,
                    a = e.onOpenAutoFocus,
                    l = tE(e, ["children", "className", "style", "overlayClassName", "overlayStyle", "onOpenAutoFocus"]),
                    u = uG(),
                    s = u.size,
                    c = u.isModal,
                    d = u.hasCloseAffordance,
                    f = u.closeLabel,
                    h = u.hasDescription,
                    p = i2("foundation-web-dialog-overlay padding-medium foundation-web-portal-zindex", c && "bg-common-backdrop", i),
                    m = i2("relative radius-large bg-surface-100 stroke-muted stroke-standard foundation-web-dialog-content shadow-transient-high", n);
                return eX().createElement(i7.Provider, {
                    value: null
                }, eX().createElement(um, null, eX().createElement(uy, {
                    className: p,
                    style: o
                }, eX().createElement(uE, e0({
                    className: m,
                    "data-size": s,
                    style: r,
                    onOpenAutoFocus: a
                }, !h && {
                    "aria-describedby": void 0
                }, l), d && eX().createElement("div", {
                    className: "absolute foundation-web-dialog-close-container"
                }, eX().createElement(uk, {
                    asChild: !0
                }, eX().createElement(lt, {
                    variant: "OverMedia",
                    size: s,
                    isCircular: !0,
                    "aria-label": f
                }))), t))))
            };
            uK.displayName = "DialogContent";
            var uZ = function(e) {
                var t = e.children,
                    n = e.className,
                    r = tE(e, ["children", "className"]),
                    i = uG(),
                    o = i.size,
                    a = i.hasMarginTop,
                    l = i.hasMarginBottom,
                    u = i2(uz[o], a && uW[o], l && uV[o], n);
                return eX().createElement("div", e0({
                    className: u
                }, r), t)
            };
            uZ.displayName = "DialogBody";
            var uJ = function(e) {
                var t = e.children,
                    n = e.className,
                    r = e.hidden,
                    i = tE(e, ["children", "className", "hidden"]),
                    o = eX().createElement(uA, e0({
                        className: i2("content-emphasis", n)
                    }, i), t);
                return r ? eX().createElement(uF, null, o) : o
            };
            uJ.displayName = "DialogTitle";
            var uY = function(e) {
                var t = e.children,
                    n = e.className,
                    r = tE(e, ["children", "className"]),
                    i = uG().size,
                    o = i2(uz[i], uV[i], n);
                return eX().createElement("div", e0({
                    className: o
                }, r), t)
            }; /*! @license DOMPurify 3.4.17 | (c) Cure53 and other contributors | Released under the Apache license 2.0 and Mozilla Public License 2.0 | github.com/cure53/DOMPurify/blob/3.4.17/LICENSE */
            function uX(e, t) {
                this.v = e, this.k = t
            }

            function u$(e, t) {
                (null == t || t > e.length) && (t = e.length);
                for (var n = 0, r = Array(t); n < t; n++) r[n] = e[n];
                return r
            }

            function uQ(e) {
                var t, n;

                function r(t, n) {
                    try {
                        var o = e[t](n),
                            a = o.value,
                            l = (0, tX._)(a, uX);
                        Promise.resolve(l ? a.v : a).then(function(n) {
                            if (l) {
                                var u = "return" === t && a.k ? t : "next";
                                if (!a.k || n.done) return r(u, n);
                                n = e[u](n).value
                            }
                            i(!!o.done, n)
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
                    return new Promise(function(o, a) {
                        var l = {
                            key: e,
                            arg: i,
                            resolve: o,
                            reject: a,
                            next: null
                        };
                        n ? n = n.next = l : (t = n = l, r(e, i))
                    })
                }, "function" != typeof e.return && (this.return = void 0)
            }
            uY.displayName = "DialogFooter", uQ.prototype["function" == typeof Symbol && Symbol.asyncIterator || "@@asyncIterator"] = function() {
                return this
            }, uQ.prototype.next = function(e) {
                return this._invoke("next", e)
            }, uQ.prototype.throw = function(e) {
                return this._invoke("throw", e)
            }, uQ.prototype.return = function(e) {
                return this._invoke("return", e)
            };
            var u0 = Object.entries,
                u1 = Object.setPrototypeOf,
                u2 = Object.isFrozen,
                u3 = Object.getPrototypeOf,
                u4 = Object.getOwnPropertyDescriptor,
                u5 = Object.freeze,
                u6 = Object.seal,
                u8 = Object.create,
                u7 = "u" > typeof Reflect && Reflect,
                u9 = u7.apply,
                se = u7.construct;
            u5 || (u5 = function(e) {
                return e
            }), u6 || (u6 = function(e) {
                return e
            }), u9 || (u9 = function(e, t) {
                for (var n = arguments.length, r = Array(n > 2 ? n - 2 : 0), i = 2; i < n; i++) r[i - 2] = arguments[i];
                return e.apply(t, r)
            }), se || (se = function(e) {
                for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; r < t; r++) n[r - 1] = arguments[r];
                return t3(e, t8(n))
            });
            var st = sx(Array.prototype.forEach);
            Array.prototype.indexOf;
            var sn = sx(Array.prototype.lastIndexOf),
                sr = sx(Array.prototype.pop),
                si = sx(Array.prototype.push),
                so = sx(Array.prototype.slice),
                sa = sx(Array.prototype.splice),
                sl = Array.isArray,
                su = sA(Set),
                ss = sx(Set.prototype.add),
                sc = sx(Set.prototype.has),
                sd = sx(String.prototype.toLowerCase),
                sf = sx(String.prototype.toString),
                sh = sx(String.prototype.match),
                sp = sx(String.prototype.replace),
                sm = sx(String.prototype.indexOf),
                sv = sx(String.prototype.trim),
                sy = sx(Number.prototype.toString),
                sg = sx(Boolean.prototype.toString),
                sb = "u" < typeof BigInt ? null : sx(BigInt.prototype.toString),
                sw = "u" < typeof Symbol ? null : sx(Symbol.prototype.toString),
                sE = sx(Object.prototype.hasOwnProperty),
                sI = sx(Object.prototype.toString),
                sS = sx(RegExp.prototype.test),
                sP = sA(TypeError);

            function sx(e) {
                return function(t) {
                    (0, tX._)(t, RegExp) && (t.lastIndex = 0);
                    for (var n = arguments.length, r = Array(n > 1 ? n - 1 : 0), i = 1; i < n; i++) r[i - 1] = arguments[i];
                    return u9(e, t, r)
                }
            }

            function sA(e) {
                return function() {
                    for (var t = arguments.length, n = Array(t), r = 0; r < t; r++) n[r] = arguments[r];
                    return se(e, n)
                }
            }

            function sC(e, t) {
                var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : sd;
                if (u1 && u1(e, null), !sl(t)) return e;
                for (var r = t.length; r--;) {
                    var i = t[r];
                    if ("string" == typeof i) {
                        var o = n(i);
                        o !== i && (u2(t) || (t[r] = o), i = o)
                    }
                    e[i] = !0
                }
                return e
            }

            function sT(e) {
                var t = u8(null),
                    n = !0,
                    r = !1,
                    i = void 0;
                try {
                    for (var o, a = u0(e)[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                        var l, u = (l = o.value, function(e) {
                                if (Array.isArray(e)) return e
                            }(l) || function(e) {
                                var t = null == e ? null : "u" > typeof Symbol && e[Symbol.iterator] || e["@@iterator"];
                                if (null != t) {
                                    var n, r, i, o, a = [],
                                        l = !0,
                                        u = !1;
                                    try {
                                        i = (t = t.call(e)).next, !1;
                                        for (; !(l = (n = i.call(t)).done) && (a.push(n.value), 2 !== a.length); l = !0);
                                    } catch (e) {
                                        u = !0, r = e
                                    } finally {
                                        try {
                                            if (!l && null != t.return && (o = t.return(), Object(o) !== o)) return
                                        } finally {
                                            if (u) throw r
                                        }
                                    }
                                    return a
                                }
                            }(l) || function(e) {
                                if (e) {
                                    if ("string" == typeof e) return u$(e, 2);
                                    var t = ({}).toString.call(e).slice(8, -1);
                                    return "Object" === t && e.constructor && (t = e.constructor.name), "Map" === t || "Set" === t ? Array.from(e) : "Arguments" === t || /^(?:Ui|I)nt(?:8|16|32)(?:Clamped)?Array$/.test(t) ? u$(e, 2) : void 0
                                }
                            }(l) || function() {
                                throw TypeError("Invalid attempt to destructure non-iterable instance.\nIn order to be iterable, non-array objects must have a [Symbol.iterator]() method.")
                            }()),
                            s = u[0],
                            c = u[1];
                        sE(e, s) && (sl(c) ? t[s] = function(e) {
                            for (var t = 0; t < e.length; t++) sE(e, t) || (e[t] = null);
                            return e
                        }(c) : c && (void 0 === c ? "undefined" : (0, tK._)(c)) === "object" && c.constructor === Object ? t[s] = sT(c) : t[s] = c)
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
            }

            function sk(e, t) {
                for (; null !== e;) {
                    var n = u4(e, t);
                    if (n) {
                        if (n.get) return sx(n.get);
                        if ("function" == typeof n.value) return sx(n.value)
                    }
                    e = u3(e)
                }
                return function() {
                    return null
                }
            }
            var s_ = u5(["a", "abbr", "acronym", "address", "area", "article", "aside", "audio", "b", "bdi", "bdo", "big", "blink", "blockquote", "body", "br", "button", "canvas", "caption", "center", "cite", "code", "col", "colgroup", "content", "data", "datalist", "dd", "decorator", "del", "details", "dfn", "dialog", "dir", "div", "dl", "dt", "element", "em", "fieldset", "figcaption", "figure", "font", "footer", "form", "h1", "h2", "h3", "h4", "h5", "h6", "head", "header", "hgroup", "hr", "html", "i", "img", "input", "ins", "kbd", "label", "legend", "li", "main", "map", "mark", "marquee", "menu", "menuitem", "meter", "nav", "nobr", "ol", "optgroup", "option", "output", "p", "picture", "pre", "progress", "q", "rp", "rt", "ruby", "s", "samp", "search", "section", "select", "shadow", "slot", "small", "source", "spacer", "span", "strike", "strong", "style", "sub", "summary", "sup", "table", "tbody", "td", "template", "textarea", "tfoot", "th", "thead", "time", "tr", "track", "tt", "u", "ul", "var", "video", "wbr"]),
                sO = u5(["svg", "a", "altglyph", "altglyphdef", "altglyphitem", "animatecolor", "animatemotion", "animatetransform", "circle", "clippath", "defs", "desc", "ellipse", "enterkeyhint", "exportparts", "filter", "font", "g", "glyph", "glyphref", "hkern", "image", "inputmode", "line", "lineargradient", "marker", "mask", "metadata", "mpath", "part", "path", "pattern", "polygon", "polyline", "radialgradient", "rect", "stop", "style", "switch", "symbol", "text", "textpath", "title", "tref", "tspan", "view", "vkern"]),
                sR = u5(["feBlend", "feColorMatrix", "feComponentTransfer", "feComposite", "feConvolveMatrix", "feDiffuseLighting", "feDisplacementMap", "feDistantLight", "feDropShadow", "feFlood", "feFuncA", "feFuncB", "feFuncG", "feFuncR", "feGaussianBlur", "feImage", "feMerge", "feMergeNode", "feMorphology", "feOffset", "fePointLight", "feSpecularLighting", "feSpotLight", "feTile", "feTurbulence"]),
                sN = u5(["animate", "color-profile", "cursor", "discard", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "foreignobject", "hatch", "hatchpath", "mesh", "meshgradient", "meshpatch", "meshrow", "missing-glyph", "script", "set", "solidcolor", "unknown", "use"]),
                sL = u5(["math", "menclose", "merror", "mfenced", "mfrac", "mglyph", "mi", "mlabeledtr", "mmultiscripts", "mn", "mo", "mover", "mpadded", "mphantom", "mroot", "mrow", "ms", "mspace", "msqrt", "mstyle", "msub", "msup", "msubsup", "mtable", "mtd", "mtext", "mtr", "munder", "munderover", "mprescripts"]),
                sB = u5(["maction", "maligngroup", "malignmark", "mlongdiv", "mscarries", "mscarry", "msgroup", "mstack", "msline", "msrow", "semantics", "annotation", "annotation-xml", "mprescripts", "none"]),
                sU = u5(["#text"]),
                sD = u5(["accept", "action", "align", "alt", "autocapitalize", "autocomplete", "autopictureinpicture", "autoplay", "background", "bgcolor", "border", "capture", "cellpadding", "cellspacing", "checked", "cite", "class", "clear", "color", "cols", "colspan", "command", "commandfor", "controls", "controlslist", "coords", "crossorigin", "datetime", "decoding", "default", "dir", "disabled", "disablepictureinpicture", "disableremoteplayback", "download", "draggable", "enctype", "enterkeyhint", "exportparts", "face", "for", "headers", "height", "hidden", "high", "href", "hreflang", "id", "inert", "inputmode", "integrity", "ismap", "kind", "label", "lang", "list", "loading", "loop", "low", "max", "maxlength", "media", "method", "min", "minlength", "multiple", "muted", "name", "nonce", "noshade", "novalidate", "nowrap", "open", "optimum", "part", "pattern", "placeholder", "playsinline", "popover", "popovertarget", "popovertargetaction", "poster", "preload", "pubdate", "radiogroup", "readonly", "rel", "required", "rev", "reversed", "role", "rows", "rowspan", "spellcheck", "scope", "selected", "shape", "size", "sizes", "slot", "span", "srclang", "start", "src", "srcset", "step", "style", "summary", "tabindex", "title", "translate", "type", "usemap", "valign", "value", "width", "wrap", "xmlns"]),
                sM = u5(["accent-height", "accumulate", "additive", "alignment-baseline", "amplitude", "ascent", "attributename", "attributetype", "azimuth", "basefrequency", "baseline-shift", "begin", "bias", "by", "class", "clip", "clippathunits", "clip-path", "clip-rule", "color", "color-interpolation", "color-interpolation-filters", "color-profile", "color-rendering", "cx", "cy", "d", "dx", "dy", "diffuseconstant", "direction", "display", "divisor", "dominant-baseline", "dur", "edgemode", "elevation", "end", "exponent", "fill", "fill-opacity", "fill-rule", "filter", "filterunits", "flood-color", "flood-opacity", "font-family", "font-size", "font-size-adjust", "font-stretch", "font-style", "font-variant", "font-weight", "fx", "fy", "g1", "g2", "glyph-name", "glyphref", "gradientunits", "gradienttransform", "height", "href", "id", "image-rendering", "in", "in2", "intercept", "k", "k1", "k2", "k3", "k4", "kerning", "keypoints", "keysplines", "keytimes", "lang", "lengthadjust", "letter-spacing", "kernelmatrix", "kernelunitlength", "lighting-color", "local", "marker-end", "marker-mid", "marker-start", "markerheight", "markerunits", "markerwidth", "maskcontentunits", "maskunits", "max", "mask", "mask-type", "media", "method", "mode", "min", "name", "numoctaves", "offset", "operator", "opacity", "order", "orient", "orientation", "origin", "overflow", "paint-order", "path", "pathlength", "patterncontentunits", "patterntransform", "patternunits", "pointer-events", "points", "preservealpha", "preserveaspectratio", "primitiveunits", "r", "rx", "ry", "radius", "refx", "refy", "repeatcount", "repeatdur", "restart", "result", "rotate", "scale", "seed", "shape-rendering", "slope", "specularconstant", "specularexponent", "spreadmethod", "startoffset", "stddeviation", "stitchtiles", "stop-color", "stop-opacity", "stroke-dasharray", "stroke-dashoffset", "stroke-linecap", "stroke-linejoin", "stroke-miterlimit", "stroke-opacity", "stroke", "stroke-width", "style", "surfacescale", "systemlanguage", "tabindex", "tablevalues", "targetx", "targety", "transform", "transform-origin", "text-anchor", "text-decoration", "text-orientation", "text-rendering", "textlength", "type", "u1", "u2", "unicode", "values", "vector-effect", "viewbox", "visibility", "version", "vert-adv-y", "vert-origin-x", "vert-origin-y", "width", "word-spacing", "wrap", "writing-mode", "xchannelselector", "ychannelselector", "x", "x1", "x2", "xmlns", "y", "y1", "y2", "z", "zoomandpan"]),
                sj = u5(["accent", "accentunder", "align", "bevelled", "close", "columnalign", "columnlines", "columnspacing", "columnspan", "denomalign", "depth", "dir", "display", "displaystyle", "encoding", "fence", "frame", "height", "href", "id", "largeop", "length", "linethickness", "lquote", "lspace", "mathbackground", "mathcolor", "mathsize", "mathvariant", "maxsize", "minsize", "movablelimits", "notation", "numalign", "open", "rowalign", "rowlines", "rowspacing", "rowspan", "rspace", "rquote", "scriptlevel", "scriptminsize", "scriptsizemultiplier", "selection", "separator", "separators", "stretchy", "subscriptshift", "supscriptshift", "symmetric", "voffset", "width", "xmlns"]),
                sF = u5(["xlink:href", "xml:id", "xlink:title", "xml:space", "xmlns:xlink"]),
                sH = u6(/{{[\w\W]*|^[\w\W]*}}/g),
                sG = u6(/<%[\w\W]*|^[\w\W]*%>/g),
                sz = u6(/\${[\w\W]*/g),
                sW = u6(/^data-[\-\w.\u00B7-\uFFFF]+$/),
                sV = u6(/^aria-[\-\w]+$/),
                sq = u6(/^(?:(?:(?:f|ht)tps?|mailto|tel|callto|sms|cid|xmpp|matrix):|[^a-z]|[a-z+.\-]+(?:[^a-z+.\-:]|$))/i),
                sK = u6(/^(?:\w+script|data):/i),
                sZ = u6(/[\u0000-\u0020\u00A0\u1680\u180E\u2000-\u2029\u205F\u3000]/g),
                sJ = u6(/^html$/i),
                sY = u6(/^[a-z][.\w]*(-[.\w]+)+$/i),
                sX = u6(/<[/\w!]/g),
                s$ = u6(/<[/\w]/g),
                sQ = u6(/<\/no(script|embed|frames)/i),
                s0 = u6(/\/>/i),
                s1 = u5(sC({}, ["style", "script", "xmp", "iframe", "noembed", "noframes", "plaintext", "noscript"])),
                s2 = function(e, t) {
                    if ((void 0 === e ? "undefined" : (0, tK._)(e)) !== "object" || "function" != typeof e.createPolicy) return null;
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
                s3 = function() {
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
                s4 = function(e, t, n, r) {
                    return sE(e, t) && sl(e[t]) ? sC(r.base ? sT(r.base) : {}, e[t], r.transform) : n
                },
                s5 = function(e, t, n) {
                    var r = sE(e, t) ? e[t] : void 0;
                    return r && (void 0 === r ? "undefined" : (0, tK._)(r)) === "object" ? sT(r) : n()
                },
                s6 = function e() {
                    var t, n, r = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "u" < typeof window ? null : window,
                        i = function(t) {
                            return e(t)
                        };
                    if (i.version = "3.4.17", i.removed = [], !r || !r.document || 9 !== r.document.nodeType || !r.Element) return i.isSupported = !1, i;
                    var o = r.document,
                        a = o,
                        l = a.currentScript;
                    r.DocumentFragment;
                    var u = r.HTMLTemplateElement,
                        s = r.Node,
                        c = r.Element,
                        d = r.NodeFilter;
                    void 0 === r.NamedNodeMap && (r.NamedNodeMap || r.MozNamedAttrMap), r.HTMLFormElement;
                    var f = r.DOMParser,
                        h = r.trustedTypes,
                        p = c.prototype,
                        m = sk(p, "cloneNode"),
                        v = sk(p, "remove"),
                        y = sk(p, "removeAttributeNode"),
                        g = sk(p, "nextSibling"),
                        b = sk(p, "childNodes"),
                        w = sk(p, "parentNode"),
                        E = sk(p, "shadowRoot"),
                        I = sk(p, "attributes"),
                        S = s && s.prototype ? sk(s.prototype, "nodeType") : null,
                        P = s && s.prototype ? sk(s.prototype, "nodeName") : null,
                        x = s && s.prototype ? sk(s.prototype, "ownerDocument") : null,
                        A = function(e) {
                            return S ? S(e) : e.nodeType
                        },
                        C = function(e) {
                            return P ? P(e) : e.nodeName
                        },
                        T = function(e, t) {
                            for (; null !== e;) {
                                var n = u4(e, t);
                                if (n) return n.get ? sx(n.get) : null;
                                e = u3(e)
                            }
                            return null
                        }(p, "namespaceURI"),
                        k = function(e) {
                            return T ? T(e) : e.namespaceURI
                        };
                    if ("function" == typeof u) {
                        var _ = o.createElement("template");
                        _.content && _.content.ownerDocument && (o = _.content.ownerDocument)
                    }
                    var O = "",
                        R = !1,
                        N = 0,
                        L = function() {
                            if (N > 0) throw sP('A configured TRUSTED_TYPES_POLICY callback (createHTML or createScriptURL) must not call DOMPurify.sanitize, as that causes infinite recursion. Do not pass a policy whose callbacks wrap DOMPurify as TRUSTED_TYPES_POLICY; see the "DOMPurify and Trusted Types" section of the README.')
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
                        D = o,
                        M = D.implementation,
                        j = D.createNodeIterator,
                        F = D.createDocumentFragment,
                        H = D.getElementsByTagName,
                        G = a.importNode,
                        z = s3();
                    i.isSupported = "function" == typeof u0 && "function" == typeof w && M && void 0 !== M.createHTMLDocument;
                    var W = sq,
                        V = null,
                        q = sC({}, t8(s_).concat(t8(sO), t8(sR), t8(sL), t8(sU))),
                        K = null,
                        Z = sC({}, t8(sD).concat(t8(sM), t8(sj), t8(sF))),
                        J = Object.seal(u8(null, {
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
                        Y = null,
                        X = null,
                        $ = Object.seal(u8(null, {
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
                        eo = !1,
                        ea = !1,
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
                        eE = sC({}, ["annotation-xml", "audio", "colgroup", "desc", "foreignobject", "head", "iframe", "math", "mi", "mn", "mo", "ms", "mtext", "noembed", "noframes", "noscript", "plaintext", "script", "selectedcontent", "style", "svg", "template", "thead", "title", "video", "xmp"]),
                        eI = null,
                        eS = sC({}, ["audio", "video", "img", "source", "image", "track"]),
                        eP = null,
                        ex = sC({}, ["alt", "class", "for", "id", "label", "name", "pattern", "placeholder", "role", "summary", "title", "value", "style", "xmlns"]),
                        eA = "http://www.w3.org/1998/Math/MathML",
                        eC = "http://www.w3.org/2000/svg",
                        eT = "http://www.w3.org/1999/xhtml",
                        ek = eT,
                        e_ = !1,
                        eO = null,
                        eR = sC({}, [eA, eC, eT], sf),
                        eN = u5(["mi", "mo", "mn", "ms", "mtext"]),
                        eL = sC({}, eN),
                        eB = u5(["annotation-xml"]),
                        eU = sC({}, eB),
                        eD = sC({}, ["title", "style", "font", "a", "script"]),
                        eM = null,
                        ej = ["application/xhtml+xml", "text/html"],
                        eF = null,
                        eH = null,
                        eG = o.createElement("form"),
                        ez = function(e) {
                            return (0, tX._)(e, RegExp) || (0, tX._)(e, Function)
                        },
                        eW = function() {
                            var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                            if (!eH || eH !== e) {
                                e && (void 0 === e ? "undefined" : (0, tK._)(e)) === "object" || (e = {}), e = sT(e), eF = "application/xhtml+xml" === (eM = -1 === ej.indexOf(e.PARSER_MEDIA_TYPE) ? "text/html" : e.PARSER_MEDIA_TYPE) ? sf : sd, V = s4(e, "ALLOWED_TAGS", q, {
                                    transform: eF
                                }), K = s4(e, "ALLOWED_ATTR", Z, {
                                    transform: eF
                                }), eO = s4(e, "ALLOWED_NAMESPACES", eR, {
                                    transform: sf
                                }), eP = s4(e, "ADD_URI_SAFE_ATTR", ex, {
                                    transform: eF,
                                    base: ex
                                }), eI = s4(e, "ADD_DATA_URI_TAGS", eS, {
                                    transform: eF,
                                    base: eS
                                }), ew = s4(e, "FORBID_CONTENTS", eE, {
                                    transform: eF
                                }), Y = s4(e, "FORBID_TAGS", sT({}), {
                                    transform: eF
                                }), X = s4(e, "FORBID_ATTR", sT({}), {
                                    transform: eF
                                }), eb = !!sE(e, "USE_PROFILES") && (e.USE_PROFILES && "object" === (0, tK._)(e.USE_PROFILES) ? sT(e.USE_PROFILES) : e.USE_PROFILES), Q = !1 !== e.ALLOW_ARIA_ATTR, ee = !1 !== e.ALLOW_DATA_ATTR, et = e.ALLOW_UNKNOWN_PROTOCOLS || !1, en = !1 !== e.ALLOW_SELF_CLOSE_IN_ATTR, er = e.SAFE_FOR_TEMPLATES || !1, ei = !1 !== e.SAFE_FOR_XML, eo = e.WHOLE_DOCUMENT || !1, ec = e.RETURN_DOM || !1, ed = e.RETURN_DOM_FRAGMENT || !1, ef = e.RETURN_TRUSTED_TYPE || !1, es = e.FORCE_BODY || !1, eh = !1 !== e.SANITIZE_DOM, ep = e.SANITIZE_NAMED_PROPS || !1, ev = !1 !== e.KEEP_CONTENT, ey = e.IN_PLACE || !1, W = ! function(e) {
                                    try {
                                        return sS(e, ""), !0
                                    } catch (e) {
                                        return !1
                                    }
                                }(e.ALLOWED_URI_REGEXP) ? sq : e.ALLOWED_URI_REGEXP, ek = "string" == typeof e.NAMESPACE ? e.NAMESPACE : eT, eL = s5(e, "MATHML_TEXT_INTEGRATION_POINTS", function() {
                                    return sC({}, eN)
                                }), eU = s5(e, "HTML_INTEGRATION_POINTS", function() {
                                    return sC({}, eB)
                                });
                                var r = s5(e, "CUSTOM_ELEMENT_HANDLING", function() {
                                    return u8(null)
                                });
                                if (J = u8(null), sE(r, "tagNameCheck") && ez(r.tagNameCheck) && (J.tagNameCheck = r.tagNameCheck), sE(r, "attributeNameCheck") && ez(r.attributeNameCheck) && (J.attributeNameCheck = r.attributeNameCheck), sE(r, "allowCustomizedBuiltInElements") && "boolean" == typeof r.allowCustomizedBuiltInElements && (J.allowCustomizedBuiltInElements = r.allowCustomizedBuiltInElements), u6(J), er && (ee = !1), ed && (ec = !0), eb && (V = sC({}, sU), K = u8(null), !0 === eb.html && (sC(V, s_), sC(K, sD)), !0 === eb.svg && (sC(V, sO), sC(K, sM), sC(K, sF)), !0 === eb.svgFilters && (sC(V, sR), sC(K, sM), sC(K, sF)), !0 === eb.mathMl && (sC(V, sL), sC(K, sj), sC(K, sF))), $.tagCheck = null, $.attributeCheck = null, sE(e, "ADD_TAGS") && ("function" == typeof e.ADD_TAGS ? $.tagCheck = e.ADD_TAGS : sl(e.ADD_TAGS) && (V === q && (V = sT(V)), sC(V, e.ADD_TAGS, eF))), sE(e, "ADD_ATTR") && ("function" == typeof e.ADD_ATTR ? $.attributeCheck = e.ADD_ATTR : sl(e.ADD_ATTR) && (K === Z && (K = sT(K)), sC(K, e.ADD_ATTR, eF))), sE(e, "ADD_FORBID_CONTENTS") && sl(e.ADD_FORBID_CONTENTS) && (ew === eE && (ew = sT(ew)), sC(ew, e.ADD_FORBID_CONTENTS, eF)), ev && (V["#text"] = !0), eo && sC(V, ["html", "head", "body"]), V.table && (sC(V, ["tbody"]), delete Y.tbody), e.TRUSTED_TYPES_POLICY) {
                                    if ("function" != typeof e.TRUSTED_TYPES_POLICY.createHTML) throw sP('TRUSTED_TYPES_POLICY configuration option must provide a "createHTML" hook.');
                                    if ("function" != typeof e.TRUSTED_TYPES_POLICY.createScriptURL) throw sP('TRUSTED_TYPES_POLICY configuration option must provide a "createScriptURL" hook.');
                                    var i = t;
                                    t = e.TRUSTED_TYPES_POLICY;
                                    try {
                                        O = B("")
                                    } catch (e) {
                                        throw t = i, e
                                    }
                                } else null === e.TRUSTED_TYPES_POLICY ? (t = void 0, O = "") : (void 0 === t && (R || (n = s2(h, l), R = !0), t = n), t && "string" == typeof O && (O = B("")));
                                u5 && u5(e), eH = e
                            }
                        },
                        eV = sC({}, t8(sO).concat(t8(sR), t8(sN))),
                        eq = sC({}, t8(sL).concat(t8(sB))),
                        eK = function(e) {
                            var t, n, r, i, o, a, l, u, s = k(e),
                                c = sd(C(e)),
                                d = w(e);
                            return d && 1 === A(d) ? (l = {
                                namespaceURI: k(d)
                            }, u = sd(C(d))) : (l = {
                                namespaceURI: ek
                            }, u = "template"), !!eO[s] && (s === eC ? (t = l, n = u, t.namespaceURI === eT ? "svg" === c : t.namespaceURI === eA ? "svg" === c && ("annotation-xml" === n || eL[n]) : !!eV[c]) : s === eA ? (r = l, i = u, r.namespaceURI === eT ? "math" === c : r.namespaceURI === eC ? "math" === c && eU[i] : !!eq[c]) : s === eT ? (o = l, a = u, (o.namespaceURI !== eC || !!eU[a]) && (o.namespaceURI !== eA || !!eL[a]) && !eq[c] && (eD[c] || !eV[c])) : "application/xhtml+xml" === eM && !!eO[s])
                        },
                        eZ = function(e) {
                            si(i.removed, {
                                element: e
                            });
                            try {
                                w(e).removeChild(e)
                            } catch (t) {
                                if (v(e), !w(e)) throw sP("a node selected for removal could not be detached from its tree and cannot be safely returned; refusing to sanitize in place")
                            }
                        },
                        eJ = function(e, t, n) {
                            try {
                                y(e, t)
                            } catch (t) {
                                try {
                                    e.removeAttribute(n)
                                } catch (e) {}
                            }
                        },
                        eY = function(e) {
                            e0(e);
                            var t = b(e);
                            t && st(so(t), function(e) {
                                try {
                                    v(e)
                                } catch (e) {}
                            });
                            var n = 1 === A(e) ? I(e) : null;
                            if (n)
                                for (var r = n.length - 1; r >= 0; --r) {
                                    var i = n[r],
                                        o = i && i.name;
                                    "string" == typeof o && eJ(e, i, o)
                                }
                        },
                        eX = function(e, t, n) {
                            if (!n) try {
                                n = t.getAttributeNode(e)
                            } catch (e) {
                                n = null
                            }
                            si(i.removed, {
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
                                    "string" != typeof i || K[eF(i)] || eJ(e, r, i)
                                }
                        },
                        eQ = function(e, t) {
                            for (var n = arguments.length > 2 && void 0 !== arguments[2] && arguments[2], r = [e]; r.length > 0;) {
                                var i = r.pop();
                                if (!1 !== t(i)) {
                                    if (n && 1 === A(i)) {
                                        var o = E(i);
                                        to(o) && r.push(o)
                                    }
                                    var a = b(i);
                                    if (a)
                                        for (var l = a.length - 1; l >= 0; --l) r.push(a[l])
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
                            var n = su();
                            st(e1(e), function(e) {
                                1 === A(e) && ss(n, e)
                            }), st(t, function(e) {
                                1 !== A(e) || sc(n, e) || e$(e)
                            })
                        },
                        e3 = function(e, t) {
                            var n = !1;
                            return st(i.removed, function(t) {
                                t.element && (n = n || t.element === e, e0(t.element))
                            }), e2(e, t), n
                        },
                        e4 = function(e, t) {
                            for (var n = eg, r = null, i = function() {
                                    return r || (r = su(), st(t, function(e) {
                                        ss(r, e)
                                    })), r
                                }, o = 0;; o++) {
                                var a = function(t) {
                                    var r = e1(e),
                                        o = [e],
                                        a = !1;
                                    if (st(r, function(e) {
                                            11 === A(e) ? si(o, e) : a || sc(n, e) || (a = sc(i(), e))
                                        }), !a) return {
                                        v: void 0
                                    };
                                    if (t >= 8) throw sP("the tree kept changing during in-place sanitization; refusing to return it");
                                    st(o, function(t, n) {
                                        e5(t, n > 0, e, i())
                                    })
                                }(o);
                                if ("object" === (0, tK._)(a)) return a.v
                            }
                        },
                        e5 = function(e, t, n, r) {
                            for (var i, o = te(e); i = o.nextNode();) !(!sc(r, i) || sc(eg, i)) && (t && tl(z.uponSanitizeShadowNode, i, null), tf(i, n), tb(i, n), to(i.content) && tw(i.content))
                        },
                        e6 = function(e) {
                            eg && ss(eg, e)
                        },
                        e8 = function(e, t) {
                            return !!ei && ("patchsrc" === e || "for" === e && "label" !== t && "output" !== t)
                        },
                        e7 = function(e) {
                            ei && eQ(e, function(e) {
                                var t = A(e);
                                if (7 === t || 8 === t && sS(s$, e.data)) {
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
                                var i = sh(e, /^[\r\n\t ]+/);
                                r = i && i[0]
                            }
                            "application/xhtml+xml" === eM && ek === eT && (e = '<html xmlns="http://www.w3.org/1999/xhtml"><head></head><body>' + e + "</body></html>");
                            var a = t ? B(e) : e;
                            if (ek === eT) try {
                                n = new f().parseFromString(a, eM)
                            } catch (e) {}
                            if (!n || !n.documentElement) {
                                n = M.createDocument(ek, "template", null);
                                try {
                                    n.documentElement.innerHTML = e_ ? O : a
                                } catch (e) {}
                            }
                            var l = n.body || n.documentElement;
                            return (e && r && l.insertBefore(o.createTextNode(r), l.childNodes[0] || null), ek === eT) ? H.call(n, eo ? "html" : "body")[0] : eo ? n.documentElement : l
                        },
                        te = function(e) {
                            var t = x ? x(e) : e.ownerDocument;
                            return j.call(t || e, e, d.SHOW_ELEMENT | d.SHOW_COMMENT | d.SHOW_TEXT | d.SHOW_PROCESSING_INSTRUCTION | d.SHOW_CDATA_SECTION, null)
                        },
                        tt = function(e) {
                            return e = sp(e, sH, " "), e = sp(e, sG, " "), e = sp(e, sz, " ")
                        },
                        tn = function(e) {
                            tr(e);
                            var t, n = null == (t = e.querySelectorAll) ? void 0 : t.call(e, "template");
                            n && st(n, function(e) {
                                to(e.content) && tn(e.content)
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
                        to = function(e) {
                            if (!S || (void 0 === e ? "undefined" : (0, tK._)(e)) !== "object" || null === e) return !1;
                            try {
                                return 11 === S(e)
                            } catch (e) {
                                return !1
                            }
                        },
                        ta = function(e) {
                            if (!S || (void 0 === e ? "undefined" : (0, tK._)(e)) !== "object" || null === e) return !1;
                            try {
                                return "number" == typeof S(e)
                            } catch (e) {
                                return !1
                            }
                        };

                    function tl(e, t, n) {
                        0 !== e.length && st(e, function(e) {
                            e.call(i, t, n, eH)
                        })
                    }
                    var tu = function(e, t) {
                            if ((0, tX._)(e, RegExp)) return sS(e, t);
                            if ((0, tX._)(e, Function)) {
                                for (var n = arguments.length, r = Array(n > 2 ? n - 2 : 0), i = 2; i < n; i++) r[i - 2] = arguments[i];
                                return !!e.apply(void 0, [t].concat(t8(r)))
                            }
                            return !1
                        },
                        ts = function(e, t, n) {
                            if (!Y[t] && tm(t) && tu(J.tagNameCheck, t)) return !1;
                            if (ev && !ew[t] && !ew[sd(t)]) {
                                var r = w(e),
                                    i = b(e);
                                if (i && r)
                                    for (var o = i.length, a = o - 1; a >= 0; --a) {
                                        var l = e === n ? m(i[a], !0) : i[a];
                                        r.insertBefore(l, g(e))
                                    }
                            }
                            return eZ(e), !0
                        },
                        tc = function(e, t, n, r) {
                            return 0 === e.length ? t : t === n || t === r ? sT(t) : t
                        },
                        td = function(e, t) {
                            return e !== t && null === w(e) && (ey && e0(e), !0)
                        },
                        tf = function(e, t) {
                            if (e6(e), tl(z.beforeSanitizeElements, e, null), td(e, t)) return !0;
                            if (ti(e)) return eZ(e), !0;
                            var n = eF(C(e));
                            if (V = tc(z.uponSanitizeElement, V, q, el), tl(z.uponSanitizeElement, e, {
                                    tagName: n,
                                    allowedTags: V
                                }), td(e, t)) return !0;
                            if (ei && e.hasChildNodes() && !ta(e.firstElementChild) && sS(sX, e.textContent) && sS(sX, e.innerHTML) || ei && s1[n] && 1 === A(e) && k(e) === eT && (ta(e.firstElementChild) || "string" == typeof e.textContent && sS(sX, e.textContent)) || 7 === e.nodeType || ei && 8 === e.nodeType && sS(s$, e.data)) return eZ(e), !0;
                            if (Y[n] || !((0, tX._)($.tagCheck, Function) && $.tagCheck(n)) && !V[n]) {
                                var r = ts(e, n, t);
                                return !!(!1 === r && (tl(z.afterSanitizeElements, e, null), td(e, t))) || r
                            }
                            if (1 === A(e) && !eK(e) || ("noscript" === n || "noembed" === n || "noframes" === n) && sS(sQ, e.innerHTML)) return eZ(e), !0;
                            if (er && 3 === e.nodeType) {
                                var o = tt(e.textContent);
                                e.textContent !== o && (si(i.removed, {
                                    element: e.cloneNode()
                                }), e.textContent = o)
                            }
                            return tl(z.afterSanitizeElements, e, null), td(e, t)
                        },
                        th = function(e, t, n) {
                            if (X[t] || e8(t, e) || eh && ("id" === t || "name" === t) && (n in o || n in eG)) return !1;
                            var r = K[t] || (0, tX._)($.attributeCheck, Function) && $.attributeCheck(t, e);
                            return !!(ee && sS(sW, t) || Q && sS(sV, t)) || (r ? !(!(eP[t] || sS(W, sp(n, sZ, ""))) && ("src" !== t && "xlink:href" !== t && "href" !== t || "script" === e || 0 !== sm(n, "data:") || !eI[e]) && (!et || sS(sK, sp(n, sZ, "")))) || !n : tm(e) && tu(J.tagNameCheck, e) && tu(J.attributeNameCheck, t, e) || "is" === t && J.allowCustomizedBuiltInElements && tu(J.tagNameCheck, n))
                        },
                        tp = sC({}, ["annotation-xml", "color-profile", "font-face", "font-face-format", "font-face-name", "font-face-src", "font-face-uri", "missing-glyph"]),
                        tm = function(e) {
                            return !tp[sd(e)] && sS(sY, e)
                        },
                        tv = function(e, n, r, i) {
                            if (t && (void 0 === h ? "undefined" : (0, tK._)(h)) === "object" && "function" == typeof h.getAttributeType && !r) switch (h.getAttributeType(e, n)) {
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
                            return !!(ei && sS(/((--!?|])>)|<\/(style|script|title|xmp|textarea|noscript|iframe|noembed|noframes)/i, t)) || "attributename" === sd(e) && null !== sh(t, "href")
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
                                        }, o = n.length, a = eF(e.nodeName); o--;) {
                                        var l = n[o],
                                            u = l.name,
                                            s = l.namespaceURI,
                                            c = l.value,
                                            d = eF(u),
                                            f = "value" === u ? c : sv(c),
                                            h = !1;
                                        if (r.attrName = d, r.attrValue = f, r.keepAttr = !0, r.forceKeepAttr = void 0, tl(z.uponSanitizeAttribute, e, r), f = r.attrValue, ep && ("id" === d || "name" === d) && 0 !== sm(f, em) && (eX(u, e, l), f = em + f, h = !0), tg(u, f)) {
                                            eX(u, e, l);
                                            continue
                                        }
                                        if (!r.forceKeepAttr) {
                                            if (!r.keepAttr || !en && sS(s0, f) || (er && (f = tt(f)), !th(a, d, f))) {
                                                eX(u, e, l);
                                                continue
                                            }(f = tv(a, d, s, f)) !== c && ty(e, u, s, f) && h && sr(i.removed)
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
                                if (tl(z.uponSanitizeShadowNode, t, null), tf(t, e), tb(t, e), to(t.content) && tw(t.content), 1 === A(t)) {
                                    var r = E(t);
                                    to(r) && (tE(r), tw(r))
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
                                    o = b(r);
                                if (o)
                                    for (var a = o.length - 1; a >= 0; --a) t.push({
                                        node: o[a],
                                        shadow: null
                                    });
                                if (i) {
                                    var l = P ? P(r) : null;
                                    if ("string" == typeof l && "template" === eF(l)) {
                                        var u = r.content;
                                        to(u) && t.push({
                                            node: u,
                                            shadow: null
                                        })
                                    }
                                }
                                if (i) {
                                    var s = E(r);
                                    to(s) && t.push({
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
                            o = null,
                            l = null,
                            u = null;
                        if ((e_ = !e) && (e = "\x3c!--\x3e"), "string" != typeof e && !ta(e) && "string" != typeof(e = function(e) {
                                switch (void 0 === e ? "undefined" : (0, tK._)(e)) {
                                    case "string":
                                        return e;
                                    case "number":
                                        return sy(e);
                                    case "boolean":
                                        return sg(e);
                                    case "bigint":
                                        return sb ? sb(e) : "0";
                                    case "symbol":
                                        return sw ? sw(e) : "Symbol()";
                                    case "undefined":
                                    default:
                                        return sI(e);
                                    case "function":
                                    case "object":
                                        if (null === e) return sI(e);
                                        var t = sk(e, "toString");
                                        if ("function" == typeof t) {
                                            var n = t(e);
                                            return "string" == typeof n ? n : sI(n)
                                        }
                                        return sI(e)
                                }
                            }(e))) throw sP("dirty is not a string, aborting");
                        if (!i.isSupported) return e;
                        ea ? (V = el, K = eu) : eW(n), (z.uponSanitizeElement.length > 0 || z.uponSanitizeAttribute.length > 0) && (V = sT(V)), z.uponSanitizeAttribute.length > 0 && (K = sT(K)), i.removed = [];
                        var s = ey && "string" != typeof e && ta(e),
                            c = [],
                            d = eg;
                        if (s) {
                            e7(e);
                            var f = C(e);
                            if ("string" == typeof f) {
                                var h = eF(f);
                                if (!V[h] || Y[h]) throw eY(e), sP("root node is forbidden and cannot be sanitized in-place")
                            }
                            if (ti(e)) throw eY(e), sP("root node is clobbered and cannot be sanitized in-place");
                            c = e1(e), eg = su()
                        } else if (ta(e)) 1 === (o = (r = e9("\x3c!----\x3e")).ownerDocument.importNode(e, !0)).nodeType && "BODY" === o.nodeName || "HTML" === o.nodeName ? r = o : r.appendChild(o), tE(r);
                        else {
                            if (!ec && !er && !eo && -1 === e.indexOf("<")) return t && ef ? B(e) : e;
                            if (!(r = e9(e))) return ec ? null : ef ? O : ""
                        }
                        r && es && eZ(r.firstChild);
                        var p = s ? e : r;
                        try {
                            s && tE(e);
                            for (var m = te(p); l = m.nextNode();) tf(l, p), tb(l, p), to(l.content) && tw(l.content);
                            s && e4(e, c)
                        } catch (t) {
                            throw s && (eY(e), e3(e, c)), t
                        } finally {
                            eg = d
                        }
                        if (s) {
                            if (e3(e, c)) throw sP("a node selected for removal could not be safely returned; refusing to sanitize in place");
                            return er && tn(e), e
                        }
                        if (ec) {
                            if (er && tn(r), ed)
                                for (u = F.call(r.ownerDocument); r.firstChild;) u.appendChild(r.firstChild);
                            else u = r;
                            return (K.shadowroot || K.shadowrootmode) && (u = G.call(a, u, !0)), u
                        }
                        var v = eo ? r.outerHTML : r.innerHTML;
                        return eo && V["!doctype"] && r.ownerDocument && r.ownerDocument.doctype && r.ownerDocument.doctype.name && sS(sJ, r.ownerDocument.doctype.name) && (v = "<!DOCTYPE " + r.ownerDocument.doctype.name + ">\n" + v), er && (v = tt(v)), t && ef ? B(v) : v
                    }, i.setConfig = function() {
                        var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {};
                        eW(e), ea = !0, el = V, eu = K
                    }, i.clearConfig = function() {
                        eH = null, ea = !1, el = null, eu = null, t = n, O = ""
                    }, i.isValidAttribute = function(e, t, n) {
                        eH || eW({});
                        var r = eF(e),
                            i = eF(t);
                        return !("string" == typeof n && (tg(t, n) || !en && sS(s0, n))) && th(r, i, n)
                    }, i.addHook = function(e, t) {
                        "function" != typeof t || sE(z, e) && si(z[e], t)
                    }, i.removeHook = function(e, t) {
                        if (sE(z, e)) {
                            if (void 0 !== t) {
                                var n = sn(z[e], t);
                                return -1 === n ? void 0 : sa(z[e], n, 1)[0]
                            }
                            return sr(z[e])
                        }
                    }, i.removeHooks = function(e) {
                        sE(z, e) && (z[e] = [])
                    }, i.removeAllHooks = function() {
                        z = s3()
                    }, i
                }(),
                s8 = s6.sanitize.bind(s6),
                s7 = s6.isSupported;
            s6.addHook.bind(s6), s6.removeHook.bind(s6), s6.removeHooks.bind(s6), s6.removeAllHooks.bind(s6), s6.setConfig.bind(s6), s6.clearConfig.bind(s6), s6.isValidAttribute.bind(s6), s6.version, s6.removed;
            var s9 = {
                    ADD_ATTR: ["target"]
                },
                ce = tl(e0({}, s9), {
                    RETURN_DOM_FRAGMENT: !0
                }),
                ct = function(e) {
                    e.setAttribute("target", "_blank"), e.setAttribute("rel", "noopener noreferrer")
                },
                cn = function(e, t) {
                    if (!t || !s7) return s8(e, s9);
                    var n = s8(e, ce);
                    if ("string" == typeof n) return n;
                    n.querySelectorAll("a").forEach(ct);
                    var r = n.ownerDocument.createElement("div");
                    return r.appendChild(n), r.innerHTML
                },
                cr = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                        n = t.shouldOpenLinksInNewTab;
                    return (0, eY.useMemo)(function() {
                        return cn(e, null != n && n)
                    }, [e, n])
                },
                ci = function(e) {
                    var t = e.titleText,
                        n = e.bodyText,
                        r = e.primaryButtonText,
                        i = e.secondaryButtonText,
                        o = e.closeLabelText,
                        a = e.onPrimaryButtonClick,
                        l = e.onSecondaryButtonClick,
                        u = e.isModalOpen,
                        s = e.onCloseModal,
                        c = e.hasCloseAffordance,
                        d = e.orientButtonsVertically,
                        f = void 0 !== d && d,
                        h = cr(n, {
                            shouldOpenLinksInNewTab: !0
                        }),
                        p = r && a ? (0, iV.jsx)(of, {
                            variant: "Emphasis",
                            size: "Medium",
                            onClick: a,
                            className: "grow basis-0",
                            children: r
                        }) : null,
                        m = i && l ? (0, iV.jsx)(of, {
                            variant: "Standard",
                            size: "Medium",
                            onClick: l,
                            className: "grow basis-0",
                            children: i
                        }) : null;
                    return (0, iV.jsx)(uq, {
                        open: u,
                        onOpenChange: function(e) {
                            e || s()
                        },
                        size: "Medium",
                        isModal: !0,
                        hasCloseAffordance: void 0 === c || c,
                        closeLabel: o,
                        children: (0, iV.jsxs)(uK, {
                            children: [(0, iV.jsxs)(uZ, {
                                className: "flex flex-col gap-large",
                                children: [(0, iV.jsx)(uJ, {
                                    children: t
                                }), (0, iV.jsx)("span", {
                                    className: "[&_a]:[font-weight:700] [&_a]:underline",
                                    dangerouslySetInnerHTML: {
                                        __html: h
                                    }
                                })]
                            }), (0, iV.jsx)(uY, {
                                className: f ? "flex flex-col gap-small" : "flex gap-x-medium",
                                children: f ? (0, iV.jsxs)(eY.Fragment, {
                                    children: [p, m]
                                }) : (0, iV.jsxs)(eY.Fragment, {
                                    children: [m, p]
                                })
                            })]
                        })
                    })
                },
                co = function(e) {
                    var t = e.isModalOpen,
                        n = e.navigateToAccountSettings,
                        r = e.closeModal,
                        i = e.translate;
                    return (0, iV.jsx)(ci, {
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
                ca = function(e) {
                    var t = e.isModalOpen,
                        n = e.closeModal,
                        r = e.translate;
                    return (0, iV.jsx)(ci, {
                        titleText: r("RestrictedUnplayableModal.Label.Title"),
                        bodyText: r("RestrictedUnplayableModal.Label.Body"),
                        secondaryButtonText: r("RestrictedUnplayableModal.Action.Ok"),
                        closeLabelText: r("Action.Close"),
                        onSecondaryButtonClick: n,
                        isModalOpen: t,
                        onCloseModal: n
                    })
                },
                cl = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                        n = !!e && !t,
                        r = (0, e$.useQuery)({
                            queryKey: ["ageRecommendation", e],
                            queryFn: function() {
                                return to(e)
                            },
                            enabled: n
                        }),
                        i = r.data,
                        o = r.isError,
                        a = r.isLoading;
                    return {
                        ageRecommendationData: i,
                        hasError: o,
                        isLoading: n && a
                    }
                },
                cu = function(e) {
                    var t, n, r = tW((0, eY.useState)(void 0), 2),
                        i = r[0],
                        o = r[1],
                        a = tW((0, eY.useState)(!1), 2),
                        l = a[0],
                        u = a[1],
                        s = tW((0, eY.useState)(!1), 2),
                        c = s[0],
                        d = s[1];
                    (0, eY.useEffect)(function() {
                        d(!1), u(!0), ti().then(function(e) {
                            o(e.contentAgeRestriction)
                        }).catch(function() {
                            d(!0)
                        }).finally(function() {
                            u(!1)
                        })
                    }, []);
                    var f = cl(e),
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
                cs = function(e, t, n, r, i, o, a, l) {
                    var u = arguments.length > 8 && void 0 !== arguments[8] && arguments[8],
                        s = (0, e$.useQuery)({
                            queryKey: ["guacPlayButtonUI"],
                            queryFn: function() {
                                return tr()
                            },
                            staleTime: 6e4
                        }).data,
                        c = tW((0, eY.useState)(!1), 2),
                        d = c[0],
                        f = c[1],
                        h = tW((0, eY.useState)(!1), 2),
                        p = h[0],
                        m = h[1],
                        v = (0, eY.useCallback)(function() {
                            iO(e, r, i, o, a, void 0, l, void 0, !1, u)
                        }, [a, o, e, i, r, l, u]),
                        y = (0, eY.useCallback)(function(e, r, i) {
                            return eZ(function() {
                                var o, a, l, u, c, d;
                                return eJ(this, function(h) {
                                    switch (h.label) {
                                        case 0:
                                            if (o = function(e) {
                                                    ij(t, e, tu.ContextualPlayabilityAgeRecommendationParentalControls, n)
                                                }, i || void 0 === e || void 0 === r) return v(), e8(tp.PlayButtonUpsellUnknownSettingOrAge), o(tm.gameLaunchFallbackUpsellName), [2];
                                            if ("minimal" === r) return v(), e8(tp.PlayButtonUpsellMinimalMaturityRating), o(tm.gameLaunchFallbackUpsellName), [2];
                                            if (!(a = ({
                                                    mild: "NinePlus",
                                                    moderate: "ThirteenPlus",
                                                    restricted: "SeventeenPlus",
                                                    unrated: "ThirteenPlus"
                                                })[r])) return v(), e8(tp.PlayButtonUpsellAgeNotInMapping), o(tm.gameLaunchFallbackUpsellName), [2];
                                            if (!(l = e.options.find(function(e) {
                                                    return e.option.optionValue === a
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
                                            return f(!0), e8(tp.PlayButtonUpsellSelfUpdateSettingTriggered), o(u), [3, 12];
                                        case 2:
                                            if (e8(tp.PlayButtonUpsellAskYourParentTriggered), o(u), !(c = iI())) return e8(tp.PlayButtonUpsellParentalConsentError), [3, 12];
                                            h.label = 3;
                                        case 3:
                                            return h.trys.push([3, 5, , 6]), d = (null == s ? void 0 : s.useExperienceApprovalForParentalConsent) ? {
                                                featureName: "CanApproveExperience",
                                                namespace: tg.accountManagement,
                                                isAsyncCall: !1,
                                                usePrologue: !0,
                                                ampRecourseData: {
                                                    universeId: t,
                                                    experienceManagementAction: "Approve"
                                                }
                                            } : {
                                                featureName: "CanChangeSetting",
                                                namespace: tg.settingChange,
                                                isAsyncCall: !1,
                                                usePrologue: !0,
                                                ampRecourseData: {
                                                    contentAgeRestriction: l.option.optionValue
                                                }
                                            }, [4, c(d)];
                                        case 4:
                                            return h.sent(), [3, 6];
                                        case 5:
                                            return h.sent(), v(), e8(tp.PlayButtonUpsellParentalConsentError), o(tm.gameLaunchFallbackUpsellName), [3, 6];
                                        case 6:
                                        case 10:
                                            return [3, 12];
                                        case 7:
                                            return h.trys.push([7, 9, , 10]), e8(tp.PlayButtonUpsellAgeRestrictionVerificationTriggered), o(u), [4, iU({
                                                context: ty,
                                                pageContext: n
                                            })];
                                        case 8:
                                            return h.sent() && window.location.reload(), [3, 10];
                                        case 9:
                                            return h.sent(), v(), o(tm.gameLaunchFallbackUpsellName), [3, 10];
                                        case 11:
                                            v(), e8(tp.PlayButtonUpsellUnknownRequirement), o(tm.gameLaunchFallbackUpsellName), h.label = 12;
                                        case 12:
                                            return [3, 14];
                                        case 13:
                                            m(!0), e8(tp.PlayButtonUpsellRestrictedUnplayableTriggered), o(tm.restrictedUnplayableUpsellName), h.label = 14;
                                        case 14:
                                            return [2]
                                    }
                                })
                            })()
                        }, [s, v, t, n]),
                        g = (0, eY.useCallback)(function() {
                            f(!1)
                        }, []),
                        b = (0, eY.useCallback)(function() {
                            m(!1)
                        }, []);
                    return {
                        launchPlayButtonUpsell: y,
                        isSelfUpdateSettingModalOpen: d,
                        navigateToAccountSettings: (0, eY.useCallback)(function() {
                            var e = (0, tI.getAbsoluteUrl)("/my/account#!/privacy");
                            "u" > typeof window && (window.location.href = e, f(!1))
                        }, []),
                        closeSelfUpdateSettingModal: g,
                        isRestrictedUnplayableModalOpen: p,
                        closeRestrictedUnplayableModal: b
                    }
                },
                cc = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.placeId,
                        i = e.rootPlaceId,
                        o = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        l = e.eventProperties,
                        u = e.appsFlyerReferralProperties,
                        s = e.pageContext,
                        c = e.hasShownCompleteIarcRating,
                        d = a5(),
                        f = cu(t),
                        h = f.contentAgeRestriction,
                        p = f.contentMaturityRating,
                        m = f.isFetching,
                        v = f.hasError,
                        y = cs(r, t, s, i, o, a, l, u, void 0 !== c && c),
                        g = y.launchPlayButtonUpsell,
                        b = y.isSelfUpdateSettingModalOpen,
                        w = y.navigateToAccountSettings,
                        E = y.closeSelfUpdateSettingModal,
                        I = y.isRestrictedUnplayableModalOpen,
                        S = y.closeRestrictedUnplayableModal,
                        P = (0, eY.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), g(h, p, v)
                        }, [g, h, p, v]);
                    return !v && m ? (0, iV.jsx)(a7, {
                        buttonClassName: null != n ? n : "game-play-button-action-needed-lg"
                    }) : (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)(a6, {
                            onButtonClick: P,
                            buttonClassName: n
                        }), b && (0, iV.jsx)(co, {
                            isModalOpen: b,
                            navigateToAccountSettings: w,
                            closeModal: E,
                            translate: d
                        }), I && (0, iV.jsx)(ca, {
                            isModalOpen: I,
                            closeModal: S,
                            translate: d
                        })]
                    })
                };
            cc.defaultProps = {
                buttonClassName: void 0,
                rootPlaceId: void 0,
                privateServerLinkCode: void 0,
                gameInstanceId: void 0,
                eventProperties: {},
                appsFlyerReferralProperties: {},
                hasShownCompleteIarcRating: !1
            };
            var cd = function(e, t) {
                    var n = !(arguments.length > 2) || void 0 === arguments[2] || arguments[2],
                        r = (0, e$.useQuery)({
                            queryKey: ["purchaseProductData", e, t],
                            queryFn: function() {
                                return eZ(function() {
                                    var n;
                                    return eJ(this, function(r) {
                                        switch (r.label) {
                                            case 0:
                                                var i, o;
                                                return [4, Promise.all([(i = [e], eZ(function() {
                                                    var e;
                                                    return eJ(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, tn.getProductInfo(i)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data.data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })()), (o = [t], eZ(function() {
                                                    var e;
                                                    return eJ(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                return [4, tn.getPlaceDetails(o)];
                                                            case 1:
                                                                return [2, (void 0 === (e = t.sent().data) ? [] : e)[0]]
                                                        }
                                                    })
                                                })())])];
                                            case 1:
                                                return [2, {
                                                    productInfo: (n = tW.apply(void 0, [r.sent(), 2]))[0],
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
                        o = null == r ? void 0 : r.productDetails;
                    return void 0 === i || void 0 === o ? {
                        isLoading: !0,
                        productInfo: void 0,
                        productDetails: void 0
                    } : {
                        isLoading: !1,
                        productInfo: i,
                        productDetails: o
                    }
                },
                cf = function(e) {
                    var t = e.buttonWidth,
                        n = e.buttonClassName,
                        r = e.iconClassName,
                        i = e.hideButtonText,
                        o = e.hideButtonIcon,
                        a = e.buttonContent,
                        l = e.onClick,
                        u = e.isPurchasing,
                        s = e.redirectUrl;
                    return s ? (0, iV.jsx)("a", {
                        href: s,
                        className: "purchase-button-link",
                        children: (0, iV.jsxs)(of, {
                            "data-testid": "play-purchase-button",
                            variant: "Emphasis",
                            style: og,
                            className: iK()(oy(t), n),
                            onClick: function() {
                                return null
                            },
                            isDisabled: u,
                            children: [!o && (0, iV.jsx)("span", {
                                className: r
                            }), !i && (0, iV.jsx)("span", {
                                className: "btn-text",
                                children: a
                            })]
                        })
                    }) : (0, iV.jsxs)(of, {
                        "data-testid": "play-purchase-button",
                        variant: "Emphasis",
                        style: og,
                        className: iK()(oy(t), n),
                        onClick: function(e) {
                            l && !u && l(e)
                        },
                        isDisabled: u,
                        children: [!o && (0, iV.jsx)("span", {
                            className: r
                        }), !i && (0, iV.jsx)("span", {
                            className: "btn-text",
                            children: a
                        })]
                    })
                };
            cf.defaultProps = {
                hideButtonText: !1,
                buttonWidth: ov,
                buttonClassName: "game-play-button-purchase-lg",
                iconClassName: "icon icon-regular-robux size-400",
                hideButtonIcon: !1,
                isPurchasing: !1,
                onClick: void 0,
                redirectUrl: void 0
            };
            var ch = function(e) {
                    var t, n, r = e.universeId,
                        i = e.placeId,
                        o = e.productDetails,
                        a = e.translate,
                        l = e.iconClassName,
                        u = e.buttonWidth,
                        s = e.buttonClassName,
                        c = e.hideButtonText,
                        d = e.redirectPurchaseUrl,
                        f = e.showDefaultPurchaseText,
                        h = e.pageContext,
                        p = tW((0, eY.useState)(!1), 2),
                        m = p[0],
                        v = p[1],
                        y = (0, eY.useCallback)(function(e) {
                            return eZ(function() {
                                var t, n, a;
                                return eJ(this, function(l) {
                                    switch (l.label) {
                                        case 0:
                                            if (e.preventDefault(), e.stopPropagation(), n = null == (t = o.fiatPurchaseData) ? void 0 : t.basePriceId, !i || !n) return [2];
                                            v(!0), l.label = 1;
                                        case 1:
                                            return l.trys.push([1, 3, 4, 5]), ij(r, tm.fiatPurchaseUpsellName, tu.FiatPurchaseRequired, h), [4, ta(i, n)];
                                        case 2:
                                            return (a = l.sent()) && (0, tx.isValidStripeCheckoutUrl)(a) && (window.location.href = a), [3, 5];
                                        case 3:
                                            return l.sent(), e8(tp.PreparePurchaseUrlError), console.error("Error preparing purchase url"), [3, 5];
                                        case 4:
                                            return v(!1), [7];
                                        case 5:
                                            return [2]
                                    }
                                })
                            })()
                        }, [i, o, r, h]);
                    return (0, iV.jsx)(cf, {
                        buttonWidth: u,
                        buttonClassName: s,
                        iconClassName: l,
                        hideButtonText: c,
                        hideButtonIcon: !0,
                        buttonContent: void 0 !== f && f ? a(tf.Buy) : null != (t = null == (n = o.fiatPurchaseData) ? void 0 : n.localizedFiatPrice) ? t : "",
                        onClick: d ? void 0 : y,
                        redirectUrl: d,
                        isPurchasing: m
                    })
                },
                cp = window.RobloxItemPurchase,
                cm = ["[&::after]:[content:'']", "[&::after]:absolute", "[&::after]:inset-[0]", "[&::after]:[background:linear-gradient(90deg,var(--color-extended-white-0)_0%,var(--color-extended-white-20)_50%,var(--color-extended-white-0)_100%)]", "[&::after]:[animation:foundation-web-skeleton-shimmer_1.5s_linear_infinite]", "motion-reduce:[&::after]:[content:none]"],
                cv = (0, eY.forwardRef)(function(e, t) {
                    var n = i1([e, t]),
                        r = n[0],
                        i = n.slice(1),
                        o = r.className,
                        a = r.style,
                        l = r.variant,
                        u = void 0 === l ? "Rectangle" : l,
                        s = r.isAnimated,
                        c = r.width,
                        d = r.height,
                        f = tE(r, ["className", "style", "variant", "isAnimated", "width", "height"]),
                        h = tW(i, 1)[0],
                        p = "Text" === u,
                        m = "Circle" === u,
                        v = {};
                    return p ? (v.height = null != d ? d : "1em", v.width = null != c ? c : "100%") : (void 0 !== c && (v.width = c), void 0 !== d && (v.height = d)), eX().createElement("div", tl(e0({
                        ref: h,
                        "aria-hidden": "true",
                        "data-variant": u
                    }, f), {
                        className: i2("relative clip block bg-[var(--color-common-shimmer)]", p && "radius-xsmall", m && "radius-circle", !p && !m && "radius-small", (void 0 === s || s) && cm, o),
                        style: e0({}, v, a)
                    }))
                });
            cv.displayName = "Skeleton";
            var cy = Error("thumbnail pending"),
                cg = function(e, t) {
                    return t === cy && e < 5
                },
                cb = function(e, t) {
                    return null != t ? t : (null == e ? void 0 : e.toLowerCase()) === "avatarheadshot"
                },
                cw = function() {
                    if (void 0 === tB) return {
                        batchSize: 100,
                        waitMs: 1e3
                    };
                    var e, t, n, r, i, o = tB.getElementsByName("performance")[0],
                        a = rB(null != (e = null == o ? void 0 : o.getAttribute("data-ui-performance-metrics-batch-size")) ? e : ""),
                        l = tW((null != (t = null == o ? void 0 : o.getAttribute("data-ui-performance-metrics-batch-wait-time")) ? t : "").split(":"), 3),
                        u = l[0],
                        s = l[1],
                        c = l[2],
                        d = ((null != (n = rB(null != u ? u : "")) ? n : 0) * 3600 + (null != (r = rB(null != s ? s : "")) ? r : 0) * 60 + (null != (i = rB(null != c ? c : "")) ? i : 0)) * 1e3;
                    return {
                        batchSize: null != a ? a : 100,
                        waitMs: 0 === d ? 1e3 : d
                    }
                },
                cE = [],
                cI = !1,
                cS = function() {
                    if (cI = !1, 0 !== cE.length) {
                        var e = cE;
                        cE = [];
                        try {
                            e3.postUntyped(e4.Url.parse("".concat(e2().beaconApi, "/v1/measurements")).getOrThrow(), e, {
                                credentials: "include",
                                keepalive: !0,
                                signal: AbortSignal.timeout(3e3)
                            })
                        } catch (e) {}
                    }
                },
                cP = function() {
                    var e, t = null == tB ? void 0 : tB.getElementsByName("thumbnail-meta-data")[0],
                        n = void 0 === t ? 10 : rB(null != (e = t.dataset.thumbnailMetricsSampleSize) ? e : "");
                    return null !== n && Math.floor(100 * Math.random()) <= n
                },
                cx = function(e) {
                    return "".concat("AvatarHeadShot" === e ? "AvatarHeadshot" : e, "_2d")
                },
                cA = function(e, t) {
                    var n = rf(t);
                    cE.push({
                        metricName: e,
                        jsonData: n.isOk() ? n.value : "{}"
                    });
                    var r = cw(),
                        i = r.batchSize,
                        o = r.waitMs;
                    cE.length >= i ? cS() : cI || (cI = !0, setTimeout(cS, o))
                },
                cC = function() {
                    var e, t;
                    return {
                        promise: new Promise(function(n, r) {
                            e = n, t = r
                        }),
                        resolve: e,
                        reject: t
                    }
                },
                cT = "150x150",
                ck = "webp",
                c_ = function(e) {
                    var t, n, r, i;
                    return "".concat(e.type, ":").concat(e.targetId, ":").concat(null != (t = e.size) ? t : cT, ":").concat(null != (n = e.format) ? n : ck, ":").concat(null != (r = e.version) ? r : "", ":").concat(null != (i = e.headShape) ? i : "", ":").concat(e.includeBackground ? "bg" : "", ":").concat(e.includeProfileFrame ? "frame" : "")
                },
                cO = n5({
                    data: (q = n5({
                        requestId: n1(),
                        state: new n8(e0({
                            type: "literal",
                            values: Array.isArray(V = ["Completed", "Pending", "Blocked", "Error", "InReview"]) ? V : [V]
                        }, nm(void 0))),
                        imageUrl: new re({
                            type: "optional",
                            innerType: new rt({
                                type: "nullable",
                                innerType: n1()
                            })
                        })
                    }), new n3(e0({
                        type: "array",
                        element: q
                    }, nm(void 0))))
                }),
                cR = function(e, t) {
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
                cN = (K = {
                    delay: 50,
                    maxSize: 100
                }, Z = function(e) {
                    return eZ(function() {
                        var t, n, r;
                        return eJ(this, function(i) {
                            switch (i.label) {
                                case 0:
                                    return t = e4.Url.parse(e2().thumbnailsApi).getOrThrow().withPath("/v1/batch"), n = e.map(function(e) {
                                        var t, n;
                                        return e0({
                                            requestId: c_(e),
                                            type: e.type,
                                            targetId: e.targetId,
                                            size: null != (t = e.size) ? t : cT,
                                            format: null != (n = e.format) ? n : ck
                                        }, null != e.version ? {
                                            version: e.version
                                        } : {}, e.headShape ? {
                                            headShape: e.headShape
                                        } : {}, e.includeBackground ? {
                                            includeBackground: !0
                                        } : {}, e.includeProfileFrame && "AvatarHeadShot" === e.type ? {
                                            includeProfileFrame: !0
                                        } : {})
                                    }), r = 0, [4, e3.post(t, n, cO, {
                                        credentials: "include",
                                        headers: {
                                            Accept: "application/json"
                                        },
                                        retry: function(e, t) {
                                            var n = e3.defaultBrowserRetryDelay(e, t);
                                            return Number.isNaN(n) || (r += 1), n
                                        }
                                    })];
                                case 1:
                                    return [2, cR(i.sent().getOrThrow(), r)]
                            }
                        })
                    })()
                }, J = function(e, t) {
                    var n;
                    return null != (n = e.get(c_(t))) ? n : {
                        state: "Error"
                    }
                }, a = K, l = Z, s = a.delay, c = a.maxSize, d = [], f = cC(), h = function() {
                    var e = f.resolve,
                        t = f.reject,
                        n = d;
                    d = [], f = cC(), l(n).then(e).catch(t)
                }, Y = function(e) {
                    0 === d.length && (u = setTimeout(h, s)), d.push(e);
                    var t = f.promise;
                    return null != c && d.length >= c && (clearTimeout(u), h()), t
                }, function(e) {
                    return Y(e).then(function(t) {
                        return J(t, e)
                    })
                }),
                cL = new Set(["GameIcon", "GameThumbnail"]),
                cB = function(e) {
                    var t = e.type,
                        n = e.format;
                    return eZ(function() {
                        var e;
                        return eJ(this, function(r) {
                            switch (r.label) {
                                case 0:
                                    if ("webp" !== (e = cL.has(t) ? "webp" : null != n ? n : ck)) return [2, e];
                                    return [4, (null != ek || (ek = new Promise(function(e) {
                                        if (void 0 === tL) return void e(!0);
                                        var t = new tL.Image;
                                        t.onload = function() {
                                            e(t.width > 0 && t.height > 0)
                                        }, t.onerror = function() {
                                            e(!1)
                                        }, t.src = "data:image/webp;base64,UklGRkoAAABXRUJQVlA4WAoAAAAQAAAAAAAAAAAAQUxQSAwAAAARBxAR/Q9ERP8DAABWUDggGAAAABQBAJ0BKgEAAQAAAP4AAA3AAP7mtQAAAA=="
                                    })), ek)];
                                case 1:
                                    return [2, r.sent() ? "webp" : "png"]
                            }
                        })
                    })()
                },
                cU = function(e) {
                    var t, n = e.targetId,
                        r = e.type,
                        i = e.size,
                        o = e.format,
                        a = e.version,
                        l = e.headShape,
                        u = e.includeBackground,
                        s = e.includeProfileFrame,
                        c = e.altName,
                        d = e.imgClassName,
                        f = e.containerClassName,
                        h = e.onLoad,
                        p = (0, eY.useRef)(Date.now()),
                        m = (0, eY.useRef)(!1),
                        v = (0, eY.useRef)(!1),
                        y = cb(r, u),
                        g = (0, eY.useRef)(!1),
                        b = (0, eY.useRef)(0),
                        w = (0, eY.useRef)(void 0),
                        E = (0, e$.useQuery)(function(e) {
                            var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {},
                                n = t.prefetch,
                                r = void 0 !== n && n,
                                i = e.targetId,
                                o = e.type,
                                a = e.size,
                                l = e.format,
                                u = e.version,
                                s = e.headShape,
                                c = e.includeProfileFrame,
                                d = cb(o, e.includeBackground);
                            return {
                                queryKey: ["thumbnail-2d", o, i, a, l, u, s, d, c],
                                staleTime: 1 / 0,
                                retry: cg,
                                queryFn: function() {
                                    return eZ(function() {
                                        var e;
                                        return eJ(this, function(t) {
                                            switch (t.label) {
                                                case 0:
                                                    var n;
                                                    return [4, (n = {
                                                        type: o,
                                                        targetId: i,
                                                        size: a,
                                                        format: l,
                                                        version: u,
                                                        headShape: s,
                                                        includeBackground: d,
                                                        includeProfileFrame: c
                                                    }, eZ(function() {
                                                        var e, t;
                                                        return eJ(this, function(r) {
                                                            switch (r.label) {
                                                                case 0:
                                                                    return e = [e0({}, n)], t = {}, [4, cB(n)];
                                                                case 1:
                                                                    return [2, cN.apply(void 0, [tl.apply(void 0, e.concat([(t.format = r.sent(), t)]))])]
                                                            }
                                                        })
                                                    })())];
                                                case 1:
                                                    if ("Pending" === (e = t.sent()).state) throw cy;
                                                    if (r) return [2, tl(e0({}, e), {
                                                        prefetched: !0
                                                    })];
                                                    return cP() && cA("ThumbnailStatusCountWebapp", {
                                                        Status: e.state,
                                                        ThumbnailType: cx(o)
                                                    }), [2, e]
                                            }
                                        })
                                    })()
                                }
                            }
                        }({
                            type: r,
                            targetId: n,
                            size: i,
                            format: o,
                            version: a,
                            headShape: l,
                            includeBackground: y,
                            includeProfileFrame: s
                        })),
                        I = E.data,
                        S = E.isError,
                        P = E.error,
                        x = E.isPending,
                        A = E.isLoading,
                        C = E.failureCount,
                        T = void 0 !== I;
                    (0, eY.useEffect)(function() {
                        p.current = Date.now(), m.current = !1, v.current = !1, g.current = !1, b.current = 0, w.current = void 0
                    }, [r, n, i, o, a, l, y, s]), (0, eY.useEffect)(function() {
                        T || (g.current = !0);
                        var e = w.current;
                        void 0 !== e && C > e && (b.current += C - e), w.current = C
                    }, [T, C, r, n, i, o, a, l, y, s]), (0, eY.useEffect)(function() {
                        !m.current && S && P === cy && (m.current = !0, cP() && cA("ThumbnailTimeoutWebapp", {
                            ThumbnailType: cx(r)
                        }))
                    }, [S, P, r]);
                    var k = null != (t = null == I ? void 0 : I.imageUrl) ? t : null,
                        _ = (null == I ? void 0 : I.state) === "Blocked" ? "icon-blocked" : (null == I ? void 0 : I.state) === "InReview" ? "icon-in-review" : (null == I ? void 0 : I.state) === "Error" ? "icon-broken" : S ? P === cy ? "icon-pending" : "icon-broken" : "",
                        O = null != x ? x : A,
                        R = ["thumbnail-2d-container float-left overflow-hidden", void 0 === f ? "" : f, _, O && "thumbnail-2d-loading"].filter(Boolean).join(" ");
                    return (0, iV.jsxs)("span", {
                        className: R,
                        children: [O && (0, iV.jsx)(cv, {
                            className: "thumbnail-2d-skeleton",
                            variant: "Rectangle",
                            width: "100%",
                            height: "100%"
                        }), null != k && "" !== k && (0, iV.jsx)("img", {
                            className: ["size-full", void 0 === d ? "" : d].filter(Boolean).join(" "),
                            src: k,
                            alt: void 0 === c ? "" : c,
                            onLoad: function() {
                                if (!v.current && (null == I ? void 0 : I.state) === "Completed" && (v.current = !0, !(!0 === I.prefetched && !g.current))) {
                                    var e, t = cx(r),
                                        n = g.current ? b.current + (null != (e = I.transportRetries) ? e : 0) : 0;
                                    cA("ThumbnailLoadDurationWebapp", {
                                        Status: "Success",
                                        ThumbnailType: t,
                                        Value: String(Date.now() - p.current)
                                    }), cA(0 === n ? "ThumbnailNoRetrySuccessWebapp" : "ThumbnailRetryWebapp", 0 === n ? {
                                        ThumbnailType: t
                                    } : {
                                        ThumbnailType: t,
                                        Value: String(n)
                                    })
                                }
                                null == h || h()
                            }
                        })]
                    })
                },
                cD = function(e) {
                    var t;
                    return null != (t = null == e ? void 0 : e.price.toString()) ? t : ""
                },
                cM = function(e) {
                    var t = e.universeId,
                        n = e.iconClassName,
                        r = e.buttonWidth,
                        i = e.buttonClassName,
                        o = e.hideButtonText,
                        a = e.redirectPurchaseUrl,
                        l = e.productDetails,
                        u = e.productInfo,
                        s = e.translate,
                        c = e.refetchPlayabilityStatus,
                        d = (0, eY.useRef)(void 0);
                    null != d.current || (d.current = (0, cp.createItemPurchase)());
                    var f = tW(d.current, 2),
                        h = f[0],
                        p = f[1],
                        m = (0, eY.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), p.start()
                        }, [p]);
                    return (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)(cf, {
                            buttonWidth: r,
                            buttonClassName: i,
                            iconClassName: n,
                            hideButtonText: o,
                            buttonContent: cD(u),
                            onClick: a ? void 0 : m,
                            redirectUrl: a
                        }), (0, iV.jsx)(h, {
                            translate: s,
                            productId: u.productId,
                            expectedPrice: u.price,
                            thumbnail: (0, iV.jsx)(cU, {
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
                cj = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.iconClassName,
                        i = void 0 === r ? "icon icon-regular-robux size-400" : r,
                        o = e.buttonWidth,
                        a = void 0 === o ? ov : o,
                        l = e.buttonClassName,
                        u = void 0 === l ? "game-play-button-purchase-lg" : l,
                        s = e.refetchPlayabilityStatus,
                        c = e.hideButtonText,
                        d = void 0 !== c && c,
                        f = e.redirectPurchaseUrl,
                        h = e.playabilityStatus,
                        p = e.showDefaultPurchaseText,
                        m = e.pageContext,
                        v = a5(),
                        y = cd(t, n),
                        g = y.productInfo,
                        b = y.productDetails;
                    return y.isLoading ? (0, iV.jsx)(a7, {
                        buttonClassName: u,
                        buttonWidth: a
                    }) : "Fiat" == (h === tu.FiatPurchaseRequired && (null == b ? void 0 : b.fiatPurchaseData) ? "Fiat" : "Robux") ? (0, iV.jsx)(ch, {
                        universeId: t,
                        placeId: n,
                        iconClassName: i,
                        buttonWidth: a,
                        buttonClassName: u,
                        hideButtonText: d,
                        redirectPurchaseUrl: f,
                        productDetails: b,
                        translate: v,
                        showDefaultPurchaseText: void 0 !== p && p,
                        pageContext: m
                    }) : (0, iV.jsx)(cM, {
                        universeId: t,
                        iconClassName: i,
                        buttonWidth: a,
                        buttonClassName: u,
                        hideButtonText: d,
                        redirectPurchaseUrl: f,
                        productDetails: b,
                        productInfo: g,
                        translate: v,
                        refetchPlayabilityStatus: s
                    })
                },
                cF = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        a = e.eventProperties,
                        l = e.appsFlyerReferralProperties,
                        u = e.hasShownCompleteIarcRating,
                        s = void 0 !== u && u,
                        c = a5(),
                        d = (0, eY.useCallback)(function(e) {
                            e.preventDefault(), e.stopPropagation(), iD(n, t);
                            var u = iz((null == a ? void 0 : a.launchData) != null ? String(a.launchData) : void 0);
                            iO(n, r, i, o, a, u, l, "DemoPlayButtonClick", !1, s)
                        }, [t, n, r, i, o, a, l, s]),
                        f = c(tf.PlayDemo) || "Play Demo";
                    return (0, iV.jsx)("button", {
                        type: "button",
                        "data-testid": "demo-play-button",
                        className: "btn-control-lg btn-full-width demo-play-button",
                        onClick: d,
                        children: f
                    })
                },
                cH = function(e, t) {
                    var n = null == tL ? void 0 : tL.IntersectionObserver;
                    if ("function" != typeof n) return function() {};
                    var r = e.element,
                        i = tE(e, ["element"]);
                    try {
                        var o = new n(function(e, n) {
                            var r, i = tW(e, 1)[0];
                            t(null != (r = null == i ? void 0 : i.isIntersecting) && r, n)
                        }, i);
                        return o.observe(r),
                            function() {
                                o.disconnect()
                            }
                    } catch (e) {}
                    return function() {}
                },
                cG = function(e, t, n) {
                    var r = (0, eY.useRef)(!1);
                    (0, eY.useEffect)(function() {
                        r.current = !1
                    }, [t]), (0, eY.useEffect)(function() {
                        if (e && !r.current) return cH({
                            element: e,
                            threshold: .5
                        }, function(e, t) {
                            e && !r.current && (r.current = !0, n(), t.disconnect())
                        })
                    }, [e, t, n])
                },
                cz = {
                    create: function(e) {
                        var t = e.userId;
                        return eZ(function() {
                            return eJ(this, function(e) {
                                switch (e.label) {
                                    case 0:
                                        var n;
                                        return [4, (n = "wasm-hash-v1:".concat(t), eZ(function() {
                                            var e, t;
                                            return eJ(this, function(r) {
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
                        return eZ(function() {
                            return eJ(this, function(n) {
                                switch (n.label) {
                                    case 0:
                                        return [4, cz.create(t)];
                                    case 1:
                                        return [2, e === n.sent()]
                                }
                            })
                        })()
                    }
                },
                cW = new Map([
                    ["3f", cz]
                ]),
                cV = aJ("PlayButton"),
                cq = function(e) {
                    cV("PlayOnWebImpression", {
                        source: e
                    })
                },
                cK = function(e) {
                    cV("PlayOnWebClick", {
                        source: e
                    })
                },
                cZ = function(e) {
                    var t = e.placeId,
                        n = e.rootPlaceId,
                        r = e.universeId,
                        i = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        a = e.eventProperties,
                        l = e.wasmJoinId,
                        u = e.joinData,
                        s = void 0 === u ? iz((null == a ? void 0 : a.launchData) != null ? String(a.launchData) : void 0) : u,
                        c = e.eventContext,
                        d = e.source,
                        f = e.onOpened,
                        h = e.showedMaturityRating;
                    cK(d), ia();
                    var p = iW(t, r, a, s, c),
                        m = p.joinAttemptId,
                        v = p.joinAttemptOrigin,
                        y = new URL("".concat(e2().playWebsite, "/games/start?placeId=").concat(t));
                    s.launchData && y.searchParams.set("launchData", s.launchData), s.eventId && y.searchParams.set("eventId", s.eventId), o && t === n ? y.searchParams.set("gameInstanceId", o) : i && y.searchParams.set("privateServerLinkCode", i), m && y.searchParams.set("joinAttemptId", m), null != v && y.searchParams.set("joinAttemptOrigin", String(v)), l && y.searchParams.set("wasmJoinId", l), void 0 !== h && h && y.searchParams.set("showedMaturityRating", "true"), window.open(y.toString(), "_blank", "noopener"), null == f || f(null == m ? {} : {
                        joinAttemptId: m
                    })
                },
                cJ = function(e) {
                    var t = e.treatmentData,
                        n = e.isModalOpen,
                        r = e.onConfirm,
                        i = e.onDismiss,
                        o = a5();
                    return (0, iV.jsx)(ci, {
                        titleText: t.titleText,
                        bodyText: t.bodyText,
                        primaryButtonText: t.primaryActionText,
                        secondaryButtonText: t.secondaryActionText,
                        closeLabelText: o("Action.Close"),
                        onPrimaryButtonClick: r,
                        onSecondaryButtonClick: i,
                        isModalOpen: n,
                        onCloseModal: i
                    })
                },
                cY = function(e) {
                    return !!e && "string" == typeof e.titleText && e.titleText.length > 0 && "string" == typeof e.bodyText && e.bodyText.length > 0 && "string" == typeof e.primaryActionText && e.primaryActionText.length > 0 && "string" == typeof e.secondaryActionText && e.secondaryActionText.length > 0
                },
                cX = function(e, t, n) {
                    var r = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                        i = tW((0, eY.useState)(!1), 2),
                        o = i[0],
                        a = i[1],
                        l = tw(e, !r),
                        u = l.playabilityStatus,
                        s = l.playableUxTreatment,
                        c = l.isFetchingPlayability,
                        d = (0, eY.useCallback)(function(t) {
                            ij(e, t, tu.Playable, n)
                        }, [e, n]);
                    return {
                        doGameLaunchWithPlayableUxTreatment: (0, eY.useCallback)(function() {
                            if (r) return void t();
                            if (c) {
                                t(), e8(tp.PlayableUxTreatmentPlayabilityStatusStillLoading), d(tm.gameLaunchFallbackUpsellName);
                                return
                            }
                            if (u !== tu.Playable || !(null == s ? void 0 : s.treatment)) return void t();
                            if ("reconfirmLaunchModal" !== s.treatment) {
                                t(), e8(tp.PlayableUxTreatmentUnknownTreatment), d(tm.gameLaunchFallbackUpsellName);
                                return
                            }
                            if (!cY(s.data)) {
                                t(), e8(tp.PlayableUxTreatmentMalformedData), d(tm.gameLaunchFallbackUpsellName);
                                return
                            }
                            a(!0), d(tm.reconfirmLaunchModalUpsellName)
                        }, [c, u, s, r, t, d]),
                        playableUxTreatmentModal: (0, eY.useMemo)(function() {
                            return o && s && cY(s.data) ? (0, iV.jsx)(cJ, {
                                treatmentData: s.data,
                                isModalOpen: o,
                                onConfirm: function() {
                                    a(!1), t()
                                },
                                onDismiss: function() {
                                    a(!1)
                                }
                            }) : null
                        }, [s, o, t])
                    }
                },
                c$ = function(e, t) {
                    var n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.universeId,
                        o = e.privateServerLinkCode,
                        a = e.gameInstanceId,
                        l = e.eventProperties,
                        u = e.wasmJoinId,
                        s = e.joinData,
                        c = e.eventContext,
                        d = e.source,
                        f = e.onOpened,
                        h = e.showedMaturityRating,
                        p = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                        m = p.skipPlayabilityFetch,
                        v = (0, eY.useCallback)(function() {
                            cZ({
                                placeId: n,
                                rootPlaceId: r,
                                universeId: i,
                                privateServerLinkCode: o,
                                gameInstanceId: a,
                                eventProperties: l,
                                wasmJoinId: u,
                                joinData: s,
                                eventContext: c,
                                source: d,
                                onOpened: f,
                                showedMaturityRating: h
                            })
                        }, [n, r, i, o, a, l, u, s, c, d, f, h]),
                        y = cX(i, v, t, void 0 !== m && m);
                    return {
                        playOnWeb: y.doGameLaunchWithPlayableUxTreatment,
                        playableUxTreatmentModal: y.playableUxTreatmentModal,
                        reportImpression: (0, eY.useCallback)(function() {
                            cq(d)
                        }, [d])
                    }
                },
                cQ = function(e) {
                    var t = e.placeId,
                        n = e.rootPlaceId,
                        r = e.universeId,
                        i = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        a = e.eventProperties,
                        l = e.wasmJoinId,
                        u = e.playOnWebVariant,
                        s = e.pageContext,
                        c = e.hasShownCompleteIarcRating,
                        d = a2("Feature.ExperienceDetails"),
                        f = tW((0, eY.useState)(null), 2),
                        h = f[0],
                        p = f[1],
                        m = !!l,
                        v = c$({
                            placeId: t,
                            rootPlaceId: n,
                            universeId: r,
                            privateServerLinkCode: i,
                            gameInstanceId: o,
                            eventProperties: a,
                            wasmJoinId: l,
                            source: u === ob ? "playOnWebOneButton" : "playOnWebTwoButton",
                            showedMaturityRating: void 0 !== c && c
                        }, s),
                        y = v.playOnWeb,
                        g = v.playableUxTreatmentModal;
                    cG(h, r, v.reportImpression);
                    var b = (0, eY.useCallback)(function(e) {
                        e.preventDefault(), e.stopPropagation(), y()
                    }, [y]);
                    if (!m) return null;
                    var w = d.dynamic(tf.PlayOnWeb, void 0, "Play in browser"),
                        E = u === ob;
                    return (0, iV.jsxs)("div", {
                        className: "play-on-web-button-container",
                        children: [(0, iV.jsx)(of, {
                            ref: p,
                            "data-testid": "play-on-web-button",
                            variant: E ? "Emphasis" : "Standard",
                            size: "Large",
                            style: og,
                            className: iK()("btn-full-width play-on-web-button", E ? "game-play-button-lg" : "btn-control-lg"),
                            "aria-label": E ? w : void 0,
                            onClick: b,
                            children: E ? (0, iV.jsx)("span", {
                                className: "icon icon-filled-play-large size-700"
                            }) : w
                        }), (0, iV.jsx)("span", {
                            "data-testid": "play-on-web-beta-notice",
                            className: "text-caption-medium content-muted play-on-web-beta-notice",
                            children: d.dynamic(tf.PlayOnWebBetaNotice, void 0, "Play in browser is in beta")
                        }), g]
                    })
                },
                c0 = function(e) {
                    var t = e.activeUpsell,
                        n = e.closeUpsell,
                        r = e.creatorId,
                        i = a5(),
                        o = i("Action.Cancel") || "Cancel",
                        a = i("Action.OK") || "OK",
                        l = i("Action.Close") || "Close";
                    return (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)(ci, {
                            titleText: i("Action.Settings") || "Settings",
                            bodyText: i("Message.UpdateSettingsToPlaytest") || "Update your settings to join this Playtest.",
                            primaryButtonText: i("Action.OpenSettings") || "Open Settings",
                            secondaryButtonText: o,
                            closeLabelText: l,
                            onPrimaryButtonClick: function() {
                                n(), iH()
                            },
                            onSecondaryButtonClick: n,
                            isModalOpen: "settings" === t,
                            onCloseModal: n,
                            hasCloseAffordance: !1,
                            orientButtonsVertically: !0
                        }), (0, iV.jsx)(ci, {
                            titleText: i("TrustedFriend.Label.AddTrustedFriend") || "Add trusted friend",
                            bodyText: i("Message.TrustedFriendsRequiredForPlaytest") || "Add this creator as a trusted friend to join the Playtest.",
                            primaryButtonText: void 0 !== r ? i("Action.Add") || "Add" : void 0,
                            secondaryButtonText: void 0 !== r ? o : a,
                            closeLabelText: l,
                            onPrimaryButtonClick: void 0 !== r ? function() {
                                n(), iG(r)
                            } : void 0,
                            onSecondaryButtonClick: n,
                            isModalOpen: "trustedFriends" === t,
                            onCloseModal: n,
                            hasCloseAffordance: !1,
                            orientButtonsVertically: !0
                        })]
                    })
                },
                c1 = function(e) {
                    var t = e.creatorId,
                        n = tW((0, eY.useState)(null), 2),
                        r = n[0],
                        i = n[1],
                        o = (0, eY.useCallback)(function() {
                            i(null)
                        }, []);
                    return {
                        openUpdatePlaytestSettingsUpsell: (0, eY.useCallback)(function() {
                            i("settings")
                        }, []),
                        openTrustedFriendsPlaytestUpsell: (0, eY.useCallback)(function() {
                            i("trustedFriends")
                        }, []),
                        playtestUpsellModals: (0, iV.jsx)(c0, {
                            activeUpsell: r,
                            closeUpsell: o,
                            creatorId: t
                        })
                    }
                },
                c2 = {},
                c3 = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.creatorId,
                        o = e.privatePlaytestInfo,
                        a = e.refetchPlayabilityStatus,
                        l = e.pageContext,
                        u = e.eventProperties,
                        s = void 0 === u ? c2 : u,
                        c = e.appsFlyerReferralProperties,
                        d = void 0 === c ? c2 : c,
                        f = e.hasShownCompleteIarcRating,
                        h = void 0 !== f && f,
                        p = a5(),
                        m = c1({
                            creatorId: i
                        }),
                        v = m.openUpdatePlaytestSettingsUpsell,
                        y = m.openTrustedFriendsPlaytestUpsell,
                        g = m.playtestUpsellModals,
                        b = (0, eY.useCallback)(function() {
                            var e = iz(null != s.launchData ? String(s.launchData) : void 0);
                            iO(n, r, void 0, void 0, s, e, d, "PlaytestPlayButtonClick", !0, h)
                        }, [d, s, h, n, r]),
                        w = (0, eY.useCallback)(function(e) {
                            if (e.preventDefault(), e.stopPropagation(), o.isPlayable) return void b();
                            var n = o.playabilityStatus,
                                r = iF(n);
                            if (void 0 !== n && void 0 !== r) {
                                if (r === iS) {
                                    ij(t, tm.ageCheckUpsellName, n, l), eZ(function() {
                                        return eJ(this, function(e) {
                                            switch (e.label) {
                                                case 0:
                                                    return e.trys.push([0, 2, , 3]), [4, iU({
                                                        context: tv,
                                                        pageContext: l
                                                    })];
                                                case 1:
                                                    return e.sent() && a(), [3, 3];
                                                case 2:
                                                    return e.sent(), [3, 3];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })();
                                    return
                                }
                                if (r === iP) {
                                    v(), ij(t, tm.updatePlaytestSettingsUpsellName, n, l);
                                    return
                                }
                                y(), ij(t, tm.trustedFriendRequiredUpsellName, n, l)
                            }
                        }, [b, y, v, l, o, a, t]),
                        E = p(tf.Playtest) || "Preview";
                    return (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)("button", {
                            type: "button",
                            "data-testid": "playtest-play-button",
                            className: "btn-control-lg btn-full-width playtest-play-button",
                            onClick: w,
                            children: E
                        }), g]
                    })
                },
                c4 = function(e, t) {
                    if (void 0 === t) return null;
                    var n, r = e.find(function(e) {
                        var n = e.isEnabled,
                            r = e.primaryStatuses;
                        return n && r.has(t)
                    });
                    return null != (n = null == r ? void 0 : r.render()) ? n : null
                },
                c5 = function(e) {
                    var t = e.primaryButton,
                        n = e.secondaryButton,
                        r = e.isPrimaryButtonLoading;
                    return n ? (0, iV.jsxs)("div", {
                        className: "stacked-play-buttons-container",
                        children: [(0, iV.jsx)("div", {
                            className: "stacked-play-button-primary",
                            "data-testid": "stacked-play-button-primary",
                            children: t
                        }), !(void 0 !== r && r) && n]
                    }) : t
                },
                c6 = function(e) {
                    var t = e.iconClassName,
                        n = e.buttonWidth,
                        r = e.buttonClassName,
                        i = e.hideButtonText,
                        o = a5();
                    return (0, iV.jsxs)(of, {
                        "data-testid": "play-unplayable-button",
                        variant: "Utility",
                        style: og,
                        className: iK()(oy(void 0 === n ? ov : n), "game-play-button-unplayable", void 0 === r ? "game-play-button-unplayable-lg" : r),
                        isDisabled: !0,
                        onClick: function() {
                            return null
                        },
                        children: [(0, iV.jsx)("span", {
                            className: void 0 === t ? "icon icon-filled-circle-slash size-400" : t
                        }), !(void 0 !== i && i) && (0, iV.jsx)("span", {
                            className: "btn-text",
                            children: o(tf.Unplayable)
                        })]
                    })
                };
            n(977), n(818);
            (X = e_ || (e_ = {})).ItemImpressions = "itemImpressions", X.ItemAction = "itemAction", ($ = eO || (eO = {})).Games = "Games", $.Home = "Home", $.SearchLanding = "SearchLanding", $.Spotlight = "Spotlight", $.UserProfile = "UserProfile", $.GameDetail = "GameDetail", $.SongList = "SongList", $.SearchPage = "SearchPage", $.PreAuthLanding = "PreAuthLanding", (Q = eR || (eR = {})).HomePageSessionInfo = "homePageSessionInfo", Q.DiscoverPageSessionInfo = "discoverPageSessionInfo", Q.GameSearchSessionInfo = "gameSearchSessionInfo", Q.SpotlightPageSessionInfo = "spotlightPageSessionInfo", Q.PreAuthLandingPageSessionInfo = "preAuthLandingPageSessionInfo", (ee = eN || (eN = {})).ContentType = "contentType", ee.Context = "context", ee.CollectionId = "collectionId", ee.CollectionPosition = "collectionPosition", ee.CollectionComponentType = "collectionComponentType", ee.InteractionUuid = "interactionUuid", (et = eL || (eL = {})).User = "User", et.Game = "Game", et.Song = "Song", et.Look = "Look", et.Description = "Description", (en = eB || (eB = {})).Online = "online", en.InGame = "inGame", en.InStudio = "inStudio", en.Offline = "offline", (er = eU || (eU = {})).Friend = "friend", er.NotFriend = "notFriend", (ei = eD || (eD = {})).ItemIds = "itemIds", ei.ItemPositions = "itemPositions", ei.RowNumbers = "rowNumbers", ei.FeedRowNumbers = "feedRowNumbers", ei.PositionsInRow = "positionsInRow", ei.PositionsInTopic = "positionsInTopic", ei.TotalNumberOfItems = "totalNumberOfItems", (eo = eM || (eM = {})).Presences = "presences", eo.PresenceUniverseIds = "presenceUniverseIds", eo.FriendStatuses = "friendStatuses", eo.SourceCarousel = "sourceCarousel", (ea = ej || (ej = {})).ItemId = "itemId", ea.ItemPosition = "itemPosition", ea.ItemComponentType = "itemComponentType", ea.RowNumber = "rowNumber", ea.FeedRowNumber = "feedRowNumber", ea.PositionInRow = "positionInRow", ea.PositionInTopic = "positionInTopic", ea.TotalNumberOfItems = "totalNumberOfItems", ea.ActionType = "actionType", (el = eF || (eF = {})).Presence = "presence", el.PresenceUniverseId = "presenceUniverseId", el.FriendStatus = "friendStatus", el.SourceCarousel = "sourceCarousel";
            var c8 = function(e) {
                    try {
                        localStorage.removeItem(e)
                    } catch (e) {}
                },
                c7 = function(e) {
                    var t = null;
                    try {
                        t = localStorage.getItem(e)
                    } catch (e) {}
                    return null == t ? null : rd(t).getOrNull()
                },
                c9 = function(e) {
                    function t(e) {
                        var n;
                        return t$(this, t), eQ(n = tY(this, t, [e.code, {
                            cause: e
                        }]), "cause", void 0), n.cause = e, n
                    }
                    return t2(t, e), t
                }(t4(Error)),
                de = function(e, t) {
                    var n = rf(t);
                    if (n.isErr()) return nn(new c9({
                        code: "JsonSerialization",
                        error: n.error
                    }));
                    try {
                        return localStorage.setItem(e, n.value), nt(null)
                    } catch (e) {
                        return nn(new c9({
                            code: "Unknown",
                            error: e
                        }))
                    }
                },
                dt = 0,
                dn = function(e) {
                    dt = Number.MAX_SAFE_INTEGER;
                    var t = c7("expiryList");
                    if (null != t && 0 !== t.version) return nn(new c9({
                        code: "PageRefreshNeeded"
                    }));
                    var n = Date.now(),
                        r = {},
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var l, u, s = Object.entries(null != (l = null == t ? void 0 : t.data) ? l : {})[Symbol.iterator](); !(i = (u = s.next()).done); i = !0) {
                            var c = tW(u.value, 2),
                                d = c[0],
                                f = c[1];
                            if (d === (null == e ? void 0 : e.key)) {
                                var h = e.options.maxAge;
                                if (null != h) {
                                    var p = n + h;
                                    dt = Math.min(dt, p), r[d] = p
                                }
                            } else n >= f ? c8(d) : (dt = Math.min(dt, f), r[d] = f)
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
                    return de("expiryList", {
                        version: 0,
                        data: r
                    })
                },
                dr = function(e) {
                    return Date.now() >= dt && dn(), c7(e)
                },
                di = "RBX_WASM_DEVICE_PROBE_V".concat(1, "_P").concat(4),
                da = ["wasmSimd", "wasmExceptions", "jspi", "bulkMemory", "bigInt", "sharedArrayBuffer", "crossOriginIsolated", "atomics", "webWorkers", "webgpu", "webSocket", "fetch", "audioContext", "audioWorklet", "opfs", "textDecoder", "can2GBAlloc", "can4GBAlloc"],
                dl = [
                    ["Edge", /\bEdg(?:e|A|iOS)?\/(\d+)/],
                    ["Opera", /\bOPR\/(\d+)/],
                    ["SamsungBrowser", /\bSamsungBrowser\/(\d+)/],
                    ["Firefox", /\b(?:Firefox|FxiOS)\/(\d+)/],
                    ["Chrome", /\b(?:Chrome|CriOS)\/(\d+)/],
                    ["Safari", /\bVersion\/(\d+)\b.*\bSafari\//]
                ],
                du = function() {
                    var e = null != (i = null == tU ? void 0 : tU.userAgent) ? i : "",
                        t = !0,
                        n = !1,
                        r = void 0;
                    try {
                        for (var i, o, a = dl[Symbol.iterator](); !(t = (o = a.next()).done); t = !0) {
                            var l, u = tW(o.value, 2),
                                s = u[0],
                                c = null == (l = u[1].exec(e)) ? void 0 : l[1];
                            if (null != c) return "".concat(s, "/").concat(c)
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
                    return "unknown"
                },
                ds = function(e) {
                    return (void 0 === e ? "undefined" : (0, tK._)(e)) === "object" && null !== e && !Array.isArray(e)
                },
                dc = function(e) {
                    return "number" == typeof e && Number.isFinite(e)
                },
                dd = function(e) {
                    if (!ds(e)) return null;
                    var t = {},
                        n = !0,
                        r = !1,
                        i = void 0;
                    try {
                        for (var o, a = da[Symbol.iterator](); !(n = (o = a.next()).done); n = !0) {
                            var l = o.value,
                                u = e[l];
                            if ("boolean" != typeof u) return null;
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
                df = function(e) {
                    var t = e.isolated,
                        n = e.cpu,
                        r = e.gpu,
                        i = e.memory,
                        o = dd(e.features);
                    return "boolean" == typeof t && null != o && ds(n) && dc(n.effectiveCores) && dc(n.singleThreadScore) && ds(r) && "boolean" == typeof r.webgpuRenders && dc(r.webgpuScore) && ds(i) && (null === i.deviceMemoryGiB || dc(i.deviceMemoryGiB)) && dc(i.maxSharedAllocMiB) ? {
                        isolated: t,
                        features: o,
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
            da.map(function(e) {
                return "feature:".concat(e)
            });
            var dh = function(e) {
                    var t = dr(di);
                    if (!ds(t) || t.browser !== du() || !dc(t.measuredAt)) return null;
                    var n = t.measuredAt,
                        r = Math.min(dc(t.expiresAt) ? t.expiresAt : n + 1728e5, n + 6048e5);
                    return e >= n && e < r ? df(t) : null
                },
                dp = new Set(["error", "timeout", "crashed"]),
                dm = function() {
                    var e = dr(di);
                    return ds(e) && e.browser === du() && dc(e.failedAt) && dc(e.failureCount) && !(e.failureCount < 1) && dp.has(e.reason) ? e0({
                        browser: e.browser,
                        failedAt: e.failedAt,
                        failureCount: e.failureCount,
                        reason: e.reason
                    }, !0 === e.crashReported && {
                        crashReported: !0
                    }) : null
                },
                dv = function(e, t) {
                    var n = dm();
                    if (null == n) return null;
                    var r = e - n.failedAt,
                        i = n.failureCount >= 2 ? 6048e5 : 36e5;
                    return r >= 0 && r < i && !("crashed" === n.reason && r < t) ? n : null
                },
                dy = function(e, t) {
                    var n, r, i = (n = e.features, t.requiredFeatures.filter(function(e) {
                        return !Object.hasOwn(n, e) || !n[e]
                    }).map(function(e) {
                        return "feature:".concat(e)
                    }));
                    return r = e.memory.deviceMemoryGiB, null != r && r < t.minDeviceMemoryGiB && i.push("minDeviceMemoryGiB"), e.cpu.effectiveCores < t.minEffectiveCores && i.push("minEffectiveCores"), e.cpu.singleThreadScore < t.minSingleThreadScore && i.push("minSingleThreadScore"), e.gpu.webgpuScore < t.minWebgpuScore && i.push("minWebgpuScore"), t.requireWebgpuRenders && !e.gpu.webgpuRenders && i.push("requireWebgpuRenders"), i
                },
                dg = {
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
                db = function() {
                    return dg
                },
                dw = function() {
                    try {
                        return !0
                    } catch (e) {
                        return !1
                    }
                },
                dE = function() {
                    try {
                        if (!dw()) return !1;
                        var e = Date.now(),
                            t = dh(e);
                        if (null == t) return null == dv(e, db().timeoutMs) && null;
                        return 0 === dy(t, db().requiredSpec).length
                    } catch (e) {
                        return null
                    }
                },
                dI = window.Roblox["core-scripts"].util.currentBrowser,
                dS = "Website.LandingPage",
                dP = function() {
                    var e = (0, tk.getDeviceMeta)();
                    return (null == e ? void 0 : e.isAndroidDevice) === !0 && e.isPhone && !e.isInApp && (0, dI.currentBrowser)() === dI.Browser.Chrome
                },
                dx = function() {
                    return eZ(function() {
                        return eJ(this, function(e) {
                            switch (e.label) {
                                case 0:
                                    return e.trys.push([0, 2, , 3]), [4, om().getAllValuesForLayer(dS)];
                                case 1:
                                    var t;
                                    return [2, !0 === (t = e.sent().IsDownloadPageHidden) || "string" == typeof t && "true" === t.trim().toLowerCase()];
                                case 2:
                                    return e.sent(), e8(tp.MobileWebSignupLayerReadFailed), [2, !1];
                                case 3:
                                    return [2]
                            }
                        })
                    })()
                },
                dA = function(e, t, n) {
                    var r = tW((0, eY.useState)(function() {
                            return !0 === dE()
                        }), 1)[0],
                        i = e === tu.GuestProhibited && t === eO.GameDetail && !1 === n && dP() && r,
                        o = (0, e$.useQuery)({
                            queryKey: ["mobileWebSignupForPlay"],
                            queryFn: dx,
                            enabled: i,
                            staleTime: 1 / 0,
                            retry: !1
                        }).data,
                        a = i && void 0 !== o;
                    return {
                        isMobileWebSignupEnabled: i && null != o && o,
                        logMobileWebSignupExposure: (0, eY.useCallback)(function() {
                            if (a) try {
                                om().logLayerExposure(dS)
                            } catch (e) {
                                e8(tp.MobileWebSignupExposureLogFailed)
                            }
                        }, [a])
                    }
                },
                dC = function() {
                    var e, t = null == (e = i0()) ? void 0 : e.id,
                        n = (0, e$.useQuery)({
                            queryKey: ["wasmJoinId", t],
                            queryFn: function() {
                                var e;
                                return null == t ? Promise.resolve(null) : (e = {
                                    userId: t
                                }, eZ(function() {
                                    var t, n, r;
                                    return eJ(this, function(i) {
                                        switch (i.label) {
                                            case 0:
                                                if (!(t = cW.get("3f"))) throw Error("No scheme registered for CURRENT_SCHEME_ID 3f");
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
                dT = function(e) {
                    var t = e.universeId,
                        n = e.buttonClassName,
                        r = e.playabilityStatus,
                        i = e.pageContext;
                    return (0, iV.jsx)(a6, {
                        onButtonClick: function(e) {
                            return eZ(function() {
                                return eJ(this, function(n) {
                                    switch (n.label) {
                                        case 0:
                                            e.preventDefault(), e.stopPropagation(), n.label = 1;
                                        case 1:
                                            return n.trys.push([1, 3, , 4]), ij(t, tm.ageCheckUpsellName, r, i), [4, iU({
                                                context: tv,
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
                dk = {},
                d_ = new Set([tu.PurchaseRequired, tu.FiatPurchaseRequired, tu.FiatPurchaseDeviceRestricted, tu.ContextualPlayabilityRegionalAvailability]),
                dO = new Set(Object.values(tu).filter(function(e) {
                    return e !== tu.GuestProhibited
                })),
                dR = new Set([tu.Playable]),
                dN = function(e) {
                    var t = e.universeId,
                        n = e.placeId,
                        r = e.rootPlaceId,
                        i = e.privateServerLinkCode,
                        o = e.gameInstanceId,
                        a = e.status,
                        l = e.eventProperties,
                        u = void 0 === l ? dk : l,
                        s = e.appsFlyerReferralProperties,
                        c = void 0 === s ? dk : s,
                        d = e.iconClassName,
                        f = e.buttonWidth,
                        h = void 0 === f ? ov : f,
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
                        P = e.getPlayOnWeb,
                        x = e.offersDownload,
                        A = void 0 !== x && x,
                        C = e.playOnWebInstead,
                        T = e.hasShownCompleteIarcRating,
                        k = void 0 !== T && T,
                        _ = e.buttonRef,
                        O = tW((0, eY.useState)(void 0), 2),
                        R = O[0],
                        N = O[1],
                        L = tW((0, eY.useState)(void 0), 2),
                        B = L[0],
                        U = L[1],
                        D = tW((0, eY.useState)(void 0), 2),
                        M = D[0],
                        j = D[1],
                        F = tW((0, eY.useState)(void 0), 2),
                        H = F[0],
                        G = F[1],
                        z = tW((0, eY.useState)(void 0), 2),
                        W = z[0],
                        V = z[1],
                        q = tW((0, eY.useState)(void 0), 2),
                        K = q[0],
                        Z = q[1],
                        J = tW((0, eY.useState)(void 0), 2),
                        Y = J[0],
                        X = J[1],
                        $ = tW((0, eY.useState)(void 0), 2),
                        Q = $[0],
                        ee = $[1],
                        et = (0, e$.useQuery)({
                            queryKey: ["tryGetIsVNGLandingRedirectEnabled"],
                            queryFn: oh.tryGetIsVNGLandingRedirectEnabled,
                            retry: !1
                        }).data;
                    (0, eY.useEffect)(function() {
                        eZ(function() {
                            var e, n;
                            return eJ(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        return r.trys.push([0, 2, , 3]), [4, eZ(function() {
                                            var e, n, r, i, o, a, l, u, s, c, d, f, h, p, m, v, y;
                                            return eJ(this, function(g) {
                                                switch (g.label) {
                                                    case 0:
                                                        if (e = {
                                                                isUniverseEnabledForVoice: !1,
                                                                isUniverseEnabledForAvatarVideo: !1
                                                            }, void 0 === i0()) return [2, {
                                                            elegibleToSeeVoiceUpsell: !1,
                                                            universePlaceVoiceEnabledSettings: e,
                                                            showAgeVerificationOverlay: !1,
                                                            showVoiceOptInOverlay: !1,
                                                            showAvatarVideoOptInOverlay: !1,
                                                            requireExplicitVoiceConsent: !0,
                                                            useCameraU13Design: !1,
                                                            useVoiceUpsellV2Design: !1
                                                        }];
                                                        return [4, tr()];
                                                    case 1:
                                                        var b;
                                                        if (r = (n = g.sent()).playButtonOverlayWebFlag, i = n.voiceOptInWebFlag, o = n.cameraOptInWebFlag, a = n.cameraOptInWebFlagU13, l = n.requireExplicitVoiceConsent, u = n.useCameraU13Design, s = n.useVoiceUpsellV2Design, !r && !(i || o)) return [2, {
                                                            elegibleToSeeVoiceUpsell: !1,
                                                            universePlaceVoiceEnabledSettings: e,
                                                            showAgeVerificationOverlay: !1,
                                                            showVoiceOptInOverlay: !1,
                                                            showAvatarVideoOptInOverlay: !1,
                                                            requireExplicitVoiceConsent: l,
                                                            useCameraU13Design: u,
                                                            useVoiceUpsellV2Design: s
                                                        }];
                                                        return [4, (b = t, eZ(function() {
                                                            var e;
                                                            return eJ(this, function(t) {
                                                                switch (t.label) {
                                                                    case 0:
                                                                        return e = {
                                                                            withCredentials: !0,
                                                                            url: "".concat(e2().voiceApi, "/v1/settings/verify/show-age-verification-overlay/").concat(b)
                                                                        }, [4, e7.get(e)];
                                                                    case 1:
                                                                        return [2, t.sent().data]
                                                                }
                                                            })
                                                        })())];
                                                    case 2:
                                                        if (d = (c = g.sent()).showAgeVerificationOverlay, f = c.showVoiceOptInOverlay, h = c.showAvatarVideoOptInOverlay, p = c.elegibleToSeeVoiceUpsell, m = c.universePlaceVoiceEnabledSettings, v = !1, y = !1, !om().getAllValuesForLayer) return [3, 5];
                                                        return [4, om().getAllValuesForLayer("Voice.AvatarChat.Upsell")];
                                                    case 3:
                                                        return v = Boolean.apply(void 0, [g.sent().ShouldShowUpsell]), [4, om().getAllValuesForLayer("Voice.AvatarChat.U13Upsell")];
                                                    case 4:
                                                        y = Boolean.apply(void 0, [g.sent().ShouldShowUpsell]), g.label = 5;
                                                    case 5:
                                                        return [2, {
                                                            elegibleToSeeVoiceUpsell: p,
                                                            universePlaceVoiceEnabledSettings: m,
                                                            showAgeVerificationOverlay: r && d,
                                                            showVoiceOptInOverlay: i && f,
                                                            showAvatarVideoOptInOverlay: h && (o && v || a && y),
                                                            requireExplicitVoiceConsent: l,
                                                            useCameraU13Design: u,
                                                            useVoiceUpsellV2Design: s
                                                        }]
                                                }
                                            })
                                        })()];
                                    case 1:
                                        return N(null != (e = (n = r.sent()).universePlaceVoiceEnabledSettings.isUniverseEnabledForVoice) && e), j(n.elegibleToSeeVoiceUpsell), U(n.showAgeVerificationOverlay), G(n.showVoiceOptInOverlay), V(n.showAvatarVideoOptInOverlay), Z(n.requireExplicitVoiceConsent), X(n.useCameraU13Design), ee(n.useVoiceUpsellV2Design), [3, 3];
                                    case 2:
                                        return r.sent(), e8(tp.PlayButtonShowIdentificationError), j(!1), N(!1), U(!1), G(!1), V(!1), Z(!0), X(!1), ee(!1), [3, 3];
                                    case 3:
                                        return [2]
                                }
                            })
                        })()
                    }, []);
                    var en = (0, eY.useCallback)(function() {
                            iD(n, t);
                            var e = e0({}, iz(null != u.launchData ? String(u.launchData) : void 0), null == P ? {} : e0({
                                getPlayOnWeb: P
                            }, A ? {
                                offersDownload: A
                            } : {}));
                            iO(n, r, i, o, u, e, c, void 0, !1, k)
                        }, [n, t, u, c, r, i, o, P, A, k]),
                        er = cX(t, en, S, void 0 !== y && y),
                        ei = er.doGameLaunchWithPlayableUxTreatment,
                        eo = er.playableUxTreatmentModal,
                        ea = dA(a, S, et),
                        el = ea.isMobileWebSignupEnabled,
                        eu = ea.logMobileWebSignupExposure;
                    return void 0 !== B || void 0 !== v && v ? (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsxs)(of, {
                            ref: _,
                            "data-testid": "play-button",
                            variant: "Emphasis",
                            style: og,
                            className: iK()(oy(h), m),
                            onClick: function(e) {
                                return eZ(function() {
                                    var t;
                                    return eJ(this, function(r) {
                                        var i, o, l, u;
                                        switch (r.label) {
                                            case 0:
                                                if (e.preventDefault(), e.stopPropagation(), a === tu.Playable && (null == C ? void 0 : C()) === !0) return null == I || I(), [2];
                                                if (a !== tu.Playable) return [3, 7];
                                                if (M && R && om().getAllValuesForLayer("SocialVoice.VoiceUpsell").then(function() {
                                                        om().logLayerExposure("SocialVoice.VoiceUpsell")
                                                    }).catch(function() {
                                                        console.error("error logging exposure event in play-join")
                                                    }), !B) return [3, 2];
                                                return [4, eZ(function() {
                                                    var e, t;
                                                    return eJ(this, function(n) {
                                                        try {
                                                            return t = (e = iB()) ? e.startVerificationFlow() : t_("OpenIdentityVerificationModal", function(e) {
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
                                                return (t = tW.apply(void 0, [r.sent(), 2]))[0], t[1] && U(!1), [3, 6];
                                            case 2:
                                                if (!H) return [3, 4];
                                                return [4, (i = null == K || K, o = null != Q && Q, eZ(function() {
                                                    var e, t;
                                                    return eJ(this, function(n) {
                                                        try {
                                                            return t = (e = iB()) ? e.showVoiceOptInOverlay(i, o) : t_("OpenVoiceOptInOverlay", function(e) {
                                                                return {
                                                                    closeCallback: function(t) {
                                                                        e(t)
                                                                    },
                                                                    requireExplicitVoiceConsent: i,
                                                                    useVoiceUpsellV2Design: o
                                                                }
                                                            }, !1), [2, t]
                                                        } catch (e) {
                                                            return [2, !1]
                                                        }
                                                    })
                                                })())];
                                            case 3:
                                                return r.sent() && G(!1), [3, 6];
                                            case 4:
                                                if (!W) return [3, 6];
                                                return [4, (l = null == K || K, u = null == Y || Y, eZ(function() {
                                                    var e, t;
                                                    return eJ(this, function(n) {
                                                        try {
                                                            return t = (e = iB()) ? e.showAvatarVideoOptInOverlay(l, u) : t_("OpenCameraOptInOverlay", function(e) {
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
                                                r.sent() && V(!1), r.label = 6;
                                            case 6:
                                                return ei(), [3, 8];
                                            case 7:
                                                a === tu.GuestProhibited && (et ? oh.navigateToLoginWithRedirect() : (eu(), el ? iL(n) : iR(n, c, k))), r.label = 8;
                                            case 8:
                                                return I && I(), [2]
                                        }
                                    })
                                })()
                            },
                            children: [!(void 0 !== w && w) && (0, iV.jsx)("span", {
                                className: void 0 === d ? "icon icon-filled-play-large size-700" : d
                            }), b && (0, iV.jsx)("span", {
                                className: "play-button-text",
                                children: b
                            })]
                        }), (0, iV.jsx)("div", {
                            id: "id-verification-container"
                        }), eo]
                    }) : (0, iV.jsx)(a7, {
                        buttonClassName: m,
                        buttonWidth: h
                    })
                },
                dL = function(e) {
                    var t = e.wasmJoinId,
                        n = e.renderOverflowMenu,
                        r = tE(e, ["wasmJoinId", "renderOverflowMenu"]),
                        i = r.placeId,
                        o = r.rootPlaceId,
                        a = r.universeId,
                        l = r.privateServerLinkCode,
                        u = r.gameInstanceId,
                        s = r.eventProperties,
                        c = r.hasShownCompleteIarcRating,
                        d = c$({
                            placeId: i,
                            rootPlaceId: o,
                            universeId: a,
                            privateServerLinkCode: l,
                            gameInstanceId: u,
                            eventProperties: s,
                            wasmJoinId: t,
                            eventContext: "playOnWebFallbackDialogClick",
                            source: "playOnWebFallbackDialog",
                            showedMaturityRating: c
                        }, r.pageContext, {
                            skipPlayabilityFetch: !0
                        }),
                        f = d.playOnWeb,
                        h = d.reportImpression,
                        p = (0, eY.useRef)(void 0);
                    (0, eY.useEffect)(function() {
                        p.current = t ? {
                            playOnWeb: f,
                            reportImpression: h
                        } : void 0
                    }, [t, f, h]);
                    var m = (0, eY.useCallback)(function() {
                            return p.current
                        }, []),
                        v = (0, eY.useRef)(null),
                        y = c$({
                            placeId: i,
                            rootPlaceId: o,
                            universeId: a,
                            privateServerLinkCode: l,
                            gameInstanceId: u,
                            eventProperties: s,
                            wasmJoinId: t,
                            onOpened: (0, eY.useCallback)(function(e) {
                                var t = e.joinAttemptId,
                                    n = v.current;
                                null != n && (v.current = null, r4.onClick(e0({
                                    prediction: n,
                                    routed: "wasm",
                                    surface: ts,
                                    launchType: "startGame"
                                }, null == t ? {} : {
                                    joinAttemptId: t
                                })))
                            }, []),
                            source: "magicPlayButton",
                            showedMaturityRating: c
                        }, r.pageContext),
                        g = y.playOnWeb,
                        b = y.playableUxTreatmentModal,
                        w = y.reportImpression,
                        E = (0, eY.useCallback)(function() {
                            if (!t) return !1;
                            var e = rV();
                            return "not-installed" === e.state && (v.current = e, g(), !0)
                        }, [t, g]),
                        I = c$({
                            placeId: i,
                            rootPlaceId: o,
                            universeId: a,
                            privateServerLinkCode: l,
                            gameInstanceId: u,
                            eventProperties: s,
                            wasmJoinId: t,
                            eventContext: "playOnWebOverflowMenuClick",
                            source: "playOnWebOverflowMenu",
                            showedMaturityRating: c
                        }, r.pageContext),
                        S = I.playOnWeb,
                        P = I.playableUxTreatmentModal,
                        x = I.reportImpression,
                        A = tW((0, eY.useState)(function() {
                            return "not-installed" === rV().state
                        }), 2),
                        C = A[0],
                        T = A[1];
                    (0, eY.useEffect)(function() {
                        return rJ(function() {
                            T("not-installed" === rV().state)
                        })
                    }, []);
                    var k = tW((0, eY.useState)(null), 2),
                        _ = k[0],
                        O = k[1];
                    return cG(t && C ? _ : null, a, w), (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)(dN, tl(e0({}, r), {
                            buttonRef: O,
                            status: tu.Playable,
                            getPlayOnWeb: m,
                            offersDownload: !0,
                            playOnWebInstead: E
                        })), b, P, t && (null == n ? void 0 : n({
                            universeId: a,
                            onPlayOnWeb: S,
                            onPlayOnWebImpression: x
                        }))]
                    })
                },
                dB = function(e, t) {
                    var n = t.playabilityStatus,
                        r = t.shouldShowVpcPlayButtonUpsells,
                        i = t.shouldShowNoticeAgreementIfPlayable,
                        o = t.unplayableDisplayText;
                    if (void 0 !== n) {
                        if (n === tu.Playable && i) return {
                            message: e(td),
                            testId: "play-contextual-message"
                        };
                        if (o) return {
                            message: o,
                            testId: "play-server-message"
                        };
                        if (n !== tu.ContextualPlayabilityCoreGated && iM(n, r)) return {
                            message: e(Object.hasOwn(tc, n) ? tc[n] : tc[tu.UnplayableOtherReason]),
                            testId: "play-error"
                        }
                    }
                },
                dU = window.Roblox["core-scripts"].util.elementVisibility,
                dD = function(e, t) {
                    var n = t.universeId,
                        r = t.playabilityStatus,
                        i = t.pageContext,
                        o = t.attributionId,
                        a = t.contextualMessage,
                        l = (0, eY.useRef)(!1);
                    (0, eY.useEffect)(function() {
                        l.current = !1
                    }, [n, r, i, o, a]), (0, eY.useEffect)(function() {
                        if (e.current && !l.current && a) {
                            var t = null;
                            return t = (0, dU.observeVisibility)({
                                    element: e.current,
                                    threshold: .5
                                }, function(e) {
                                    e && !l.current && (l.current = !0, (0, tP.sendEventWithTarget)("playButtonContextualMessageImpression", i, {
                                        universeId: n,
                                        playabilityStatus: r,
                                        contextualMessage: a,
                                        attributionId: o
                                    }), null == t || t(), t = null)
                                }),
                                function() {
                                    null == t || t()
                                }
                        }
                    }, [e, n, r, i, o, a])
                };

            function dM(e) {
                var t = new(eV()).Deferred;
                return eq.Hybrid.Game.launchGame(e, function() {
                    t.resolve(e)
                }), t
            }
            var dj = {
                isJoinAttemptIdEnabled: !1,
                joinMultiplayerGame: function(e) {
                    var t = !0 === e.isPlayTogetherGame,
                        n = {
                            requestType: eq.Hybrid.Game.LAUNCH_MODES.SIMPLE_GAME,
                            placeId: e.placeId.toString(),
                            isPlayTogetherGame: t,
                            browserTrackerId: eq.Cookies.getBrowserTrackerId()
                        };
                    return e.joinAttemptId && (n.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (n.joinAttemptOrigin = e.joinAttemptOrigin), dM(n)
                },
                followPlayerIntoGame: function(e) {
                    var t = {
                        requestType: eq.Hybrid.Game.LAUNCH_MODES.FOLLOW_USER,
                        userId: e.userId.toString(),
                        browserTrackerId: eq.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), dM(t)
                },
                joinGameInstance: function(e) {
                    var t = !0 === e.isPlayTogetherGame,
                        n = {
                            requestType: eq.Hybrid.Game.LAUNCH_MODES.GAME_INSTANCE,
                            placeId: e.placeId.toString(),
                            instanceId: e.gameId,
                            isPlayTogetherGame: t,
                            browserTrackerId: eq.Cookies.getBrowserTrackerId()
                        };
                    return e.joinAttemptId && (n.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (n.joinAttemptOrigin = e.joinAttemptOrigin), dM(n)
                },
                joinPrivateGame: function(e) {
                    var t = {
                        requestType: eq.Hybrid.Game.LAUNCH_MODES.PRIVATE_SERVER,
                        placeId: e.placeId.toString(),
                        accessCode: e.accessCode,
                        browserTrackerId: eq.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), dM(t)
                },
                playTogetherGame: function(e) {
                    var t = {
                        requestType: eq.Hybrid.Game.LAUNCH_MODES.SIMPLE_GAME,
                        placeId: e.placeId.toString(),
                        conversationId: e.conversationId.toString(),
                        browserTrackerId: eq.Cookies.getBrowserTrackerId()
                    };
                    return e.joinAttemptId && (t.joinAttemptId = e.joinAttemptId), e.joinAttemptOrigin && (t.joinAttemptOrigin = e.joinAttemptOrigin), dM(t)
                }
            };
            eV()(document).ready(function() {
                eH = new eq.TranslationResourceProvider().getTranslationResource("Feature.GameLaunchGuestMode")
            });
            var dF = {
                    restrictGuests: function(e) {
                        var t = new(eV()).Deferred;
                        return eq.CurrentUser.isAuthenticated ? t.resolve(e) : eq.Dialog.open({
                            titleText: eH.get("Heading.Dialog.SignUpOrLogin"),
                            bodyContent: eH.get("Description.Dialog.ConnectionsSignUpOrLogin"),
                            cssClass: "soli-modal",
                            acceptColor: eq.Dialog.green,
                            acceptText: eH.get("Action.Dialog.SignUp"),
                            declineText: eH.get("Action.Dialog.Login"),
                            onDecline: function() {
                                eq.FormEvents && eq.FormEvents.SendInteractionClick("gameDetails", "gameLaunch_login");
                                var e = "/login?returnurl=" + encodeURIComponent(window.location.origin + window.location.pathname + window.location.search);
                                window.location.href = eq.Endpoints ? eq.Endpoints.getAbsoluteUrl(e) : e
                            },
                            onAccept: function() {
                                var e;
                                eq.FormEvents && eq.FormEvents.SendInteractionClick("gameDetails", "gameLaunch_signup"), e = "/CreateAccount?returnurl=" + encodeURIComponent(window.location.origin + window.location.pathname + window.location.search), window.location.href = eq.Endpoints ? eq.Endpoints.getAbsoluteUrl(e) : e
                            }
                        }), t
                    }
                },
                dH = window.CoreUtilities,
                dG = {
                    gameLaunchInterface: null,
                    gameLaunchLogger: null,
                    initialized: new Promise(function(e) {
                        eG = e
                    })
                };

            function dz(e, t, n) {
                var r = tl(e0({}, e), {
                    joinAttemptId: null != t ? t : dH.uuidService.generateRandomUuid()
                });
                return n && (r.joinAttemptOrigin = n), r
            }

            function dW(e, t, n) {
                var r, i, o = arguments.length > 3 && void 0 !== arguments[3] && arguments[3],
                    a = arguments.length > 4 && void 0 !== arguments[4] && arguments[4],
                    l = arguments.length > 5 && void 0 !== arguments[5] && arguments[5],
                    u = arguments.length > 6 && void 0 !== arguments[6] ? arguments[6] : "",
                    s = arguments.length > 7 && void 0 !== arguments[7] ? arguments[7] : "";
                o && a && (r = {
                    url: "".concat(eq.EnvironmentUrls.gameJoinApi, "/v1/team-create-preemptive"),
                    withCredentials: !0,
                    headers: {
                        Accept: "application/json",
                        "Content-Type": "application/json"
                    }
                }, i = {
                    gameJoinAttemptId: dH.uuidService.generateRandomUuid(),
                    placeId: e
                }, dH.httpService.post(r, i)), dG.gameLaunchInterface.editGameInStudio(e, t, n, o && l, u, s)
            }

            function dV(e, t, n, r, i, o, a, l, u) {
                var s = {
                    placeId: e,
                    launchData: null == o ? void 0 : o.launchData,
                    eventId: null == o ? void 0 : o.eventId,
                    isPlayTogetherGame: !0 === n,
                    referredByPlayerId: a
                };
                return !0 === l && (s.isEarlyTesting = "true"), !0 === u && (s.showedMaturityRating = "true"), dG.gameLaunchInterface.isJoinAttemptIdEnabled && (s = dz(s, r, i)), dF.restrictGuests(s).then(function(e) {
                    return dG.gameLaunchInterface.joinMultiplayerGame(e, null == o ? void 0 : o.getPlayOnWeb, null == o ? void 0 : o.offersDownload)
                })
            }
            eV().fn.bindGameLaunch = function() {
                return this.find(".VisitButtonPlayGLI").click(function() {
                    var e = eV()(this);
                    dV(e.attr("placeid"), e.data("is-membership-level-ok"))
                }), this.find(".VisitButtonEditGLI").click(function() {
                    var e = eV()(this);
                    dW(e.attr("placeid"), e.data("universeid"), !!e.data("allowupload"))
                }), this
            }, eV()(document).ready(function() {
                eV()("body").bindGameLaunch()
            }), Object.assign(dG, {
                authenticationChecker: dF,
                joinMultiplayerGame: dV,
                openStudio: function() {
                    dG.gameLaunchInterface.openStudio()
                },
                openPluginInStudio: function(e) {
                    dG.gameLaunchInterface.openPluginInStudio(e)
                },
                editGameInStudio: dW,
                followPlayerIntoGame: function(e, t, n) {
                    var r = {
                        userId: e
                    };
                    return dG.gameLaunchInterface.isJoinAttemptIdEnabled && (r = dz(r, t, n)), dF.restrictGuests(r).then(dG.gameLaunchInterface.followPlayerIntoGame)
                },
                joinGameInstance: function(e, t, n, r, i, o, a, l, u) {
                    var s = {
                        placeId: e,
                        gameId: t,
                        isPlayTogetherGame: !0 === r,
                        referredByPlayerId: a
                    };
                    return dG.gameLaunchInterface.isJoinAttemptIdEnabled && (s = dz(s, i, o)), dF.restrictGuests(s).then(function(e) {
                        return dG.gameLaunchInterface.joinGameInstance(e, l, u)
                    })
                },
                joinPrivateGame: function(e, t, n, r, i, o, a) {
                    return eZ(function() {
                        var l;
                        return eJ(this, function(u) {
                            switch (u.label) {
                                case 0:
                                    return [4, dG.initialized];
                                case 1:
                                    return u.sent(), l = {
                                        placeId: e,
                                        accessCode: t,
                                        linkCode: n
                                    }, dG.gameLaunchInterface.isJoinAttemptIdEnabled && (l = dz(l, r, i)), [2, dG.gameLaunchInterface.joinPrivateGame(l, o, a)]
                            }
                        })
                    })()
                },
                playTogetherGame: function(e, t, n, r) {
                    var i = {
                        placeId: e,
                        conversationId: t
                    };
                    return dG.gameLaunchInterface.isJoinAttemptIdEnabled && (i = dz(i, n, r)), dF.restrictGuests(i).then(dG.gameLaunchInterface.playTogetherGame)
                },
                setGameLaunchInterface: function(e) {
                    dG.gameLaunchInterface = e, eG()
                },
                setGameLaunchLogger: function(e) {
                    dG.gameLaunchLogger = e
                },
                tryAssetInStudio: function(e) {
                    dG.gameLaunchInterface.tryAssetInStudio(e)
                },
                isJoinAttemptIdEnabled: function() {
                    var e;
                    return null == (e = dG.gameLaunchInterface) ? void 0 : e.isJoinAttemptIdEnabled
                },
                startClientAttemptedEvent: "startClientAttempted",
                startClientFailedEvent: "startClientFailed",
                startClientSucceededEvent: "startClientSucceeded",
                beginInstallEvent: "beginInstall",
                successfulInstallEvent: "successfulInstall",
                manualDownloadEvent: "manualDownload"
            });
            var dq = function() {
                    var e = rR("RBXcb");
                    if (null == e || "" === e.value) return !1;
                    var t = e.value.split("&").find(function(e) {
                        return "GoogleAnalytics" === e.split("=")[0]
                    });
                    return "true" === (null == t ? void 0 : t.split("=")[1])
                },
                dK = {
                    lastContext: "unknown",
                    contextCategories: {
                        joinUser: "JoinUser"
                    }
                };

            function dZ(e, t, n, r, i, o) {
                var a, l, u;
                null !== t && "" !== t && "unknown" !== t && (dK.lastContext = t), eq.EventStream.SendEvent(e, dK.lastContext, e0({
                    lType: "protocol",
                    pid: n,
                    refuid: r,
                    pg: (a = window.location.pathname.toLowerCase(), l = "profile", -1 !== (u = a.lastIndexOf(l)) && a.length === u + l.length ? l : 0 === a.indexOf("/develop") ? "develop" : 0 === a.indexOf("/discover") ? "games" : "gameDetail"),
                    joinAttemptId: i
                }, null != o && {
                    actionType: o
                }))
            }
            Object.assign(dK, {
                SendGamePlayIntent: function(e, t, n, r, i) {
                    dZ("gamePlayIntent", e, t, n, r, i), eV()(document).trigger("playButton:gamePlayIntent")
                },
                SendDevelopIntent: function(e, t) {
                    dZ("developIntent", e, t)
                },
                SendInstallBegin: function(e, t) {
                    dZ("installBegin", e, t)
                },
                SendInstallSuccess: function(e, t) {
                    dZ("installSuccess", e, t)
                },
                SendClientStartAttempt: function(e, t) {
                    dZ("clientStartAttempt", e, t)
                },
                SendClientStartSuccessWeb: function(e, t) {
                    dZ("clientStartSuccessWeb", e, t)
                },
                SendManualDownloadClick: function(e, t) {
                    dZ("manualDownload", e, t)
                }
            });
            var dJ = {
                    logToConsoleEnabled: !1,
                    logToGAEnabled: !0,
                    logToEphemeralCountersEnabled: !0
                },
                dY = {};
            dY[dG.startClientAttemptedEvent] = ["GameLaunchAttempt_<os>", "GameLaunchAttempt_<os>_<launchmethod>"], dY[dG.startClientSucceededEvent] = ["GameLaunchSuccessWeb_<os>", "GameLaunchSuccessWeb_<os>_<launchmethod>"];
            var dX = {};
            eq.GaEventSettings.gaLaunchAttemptAndLaunchSuccessEnabled && (dX[dG.startClientAttemptedEvent] = "Launch Attempt", dX[dG.startClientSucceededEvent] = "Launch Success"), dX[dG.beginInstallEvent] = "Install Begin", dX[dG.successfulInstallEvent] = "Install Success", dX[dG.manualDownloadEvent] = "Manual Download";
            var d$ = {};

            function dQ(e) {
                dJ.logToConsoleEnabled && console.log(e)
            }

            function d0(e, t) {
                if (dJ.logToEphemeralCountersEnabled) {
                    var n, r = eV()("#PlaceLauncherStatusPanel").data("os-name");
                    "Windows" === r && (r = "Win32");
                    var i = e;
                    i = (i = i.replace("<os>", r)).replace("<launchmethod>", t), (null == (n = window.EventTracker) ? void 0 : n.fireEvent) && window.EventTracker.fireEvent(i)
                }
            }

            function d1(e, t, n, r) {
                dq() && void 0 !== window.GoogleAnalyticsEvents && dJ.logToGAEnabled && window.GoogleAnalyticsEvents.FireEvent && window.GoogleAnalyticsEvents.FireEvent([e, t, n, r])
            }

            function d2(e, t) {
                dQ("".concat(e.type, ": ").concat(JSON.stringify(t))), dY[e.type] && eV().each(dY[e.type], function(e, n) {
                    d0(n, t.launchMethod)
                }), dX[e.type] && d1(t.launchMethod, dX[e.type], t.params.launchMode, 0), d$[e.type] && d$[e.type](null, t.params.placeId)
            }
            d$[dG.startClientAttemptedEvent] = dK.SendClientStartAttempt, d$[dG.startClientSucceededEvent] = dK.SendClientStartSuccessWeb, d$[dG.beginInstallEvent] = dK.SendInstallBegin, d$[dG.successfulInstallEvent] = dK.SendInstallSuccess, d$[dG.manualDownloadEvent] = dK.SendManualDownloadClick, Object.assign(dJ, {
                logToConsole: dQ,
                logToEphemeralCounters: d0,
                logToGA: d1
            }), eV()(document).ready(function() {
                var e = [dG.startClientAttemptedEvent, dG.startClientFailedEvent, dG.startClientSucceededEvent, dG.beginInstallEvent, dG.successfulInstallEvent, dG.manualDownloadEvent];
                eV()(dG).on(e.join(" "), d2)
            });
            var d3 = function() {
                    var e = "click";
                    eV()("body").on(e, ".VisitButtonPlay, .VisitButtonPlayGLI", function() {
                        var e, t = eV()(this);
                        if ((t.hasClass("VisitButtonPlay") || t.hasClass("VisitButtonPlayGLI")) && (e = "PlayButton"), e) {
                            var n = eV()(this).attr("placeid"),
                                r = eq.UrlParser ? eq.UrlParser.getParameterValueByName("rbxp") : null;
                            dK.SendGamePlayIntent(e, n, r)
                        }
                    }), eV()("body").on(e, ".VisitButtonEdit, .VisitButtonEditGLI", function() {
                        var e = eV()(this).attr("placeid");
                        dK.SendDevelopIntent("Edit", e)
                    }), eV()("#rbx-running-games").on(e, ".rbx-game-server-item .rbx-game-server-join", function() {
                        var e = eV()(this).data("placeid");
                        e && dK.SendGamePlayIntent("JoinInstance", e)
                    }), eV()("#rbx-friends-running-games").on(e, ".rbx-friends-game-server-item .rbx-friends-game-server-join", function() {
                        var e = eV()(this).data("placeid");
                        e && dK.SendGamePlayIntent("JoinInstance", e)
                    }), eV()("#game-instances").on(e, "#rbx-vip-servers .rbx-vip-server-item .rbx-vip-server-join", function() {
                        var e = eV()(this).data("placeid");
                        e && dK.SendGamePlayIntent("PrivateServer", e)
                    })
                },
                d4 = window.Roblox["core-scripts"].react,
                d5 = "u" > typeof window ? window.navigator.userAgent : "",
                d6 = /Mac OS X/i.test(d5),
                d8 = /Windows NT/i.test(d5);
            /Linux/i.test(d5) && /Android/i.test(d5);
            var d7 = /Android/i.test(d5),
                d9 = /iPhone|iPad|iPod/i.test(d5),
                fe = function(e) {
                    var t = e.alt,
                        n = void 0 === t ? "App Icon" : t,
                        r = e.className,
                        i = e.title,
                        o = e.style;
                    return eX().createElement("div", {
                        className: "app-icon-bluebg app-icon-".concat(d6 ? "mac" : d8 ? "windows" : d9 ? "ios" : d7 ? "android" : "windows", " ").concat(void 0 === r ? "" : r),
                        role: "img",
                        "aria-label": n,
                        title: (void 0 === i ? "" : i) || n,
                        style: void 0 === o ? {} : o
                    })
                },
                ft = ["Feature.GameLaunchGuestMode", "Common.VisitGame", "CommonUI.Controls", "Feature.ExperienceDetails", "Feature.DownloadLanding"],
                fn = ["Common.VisitGame", "CommonUI.Controls"],
                fr = {
                    Unknown: 1,
                    WindowsDirectDownload: 2,
                    WindowsStore: 3,
                    MacDirectDownload: 4,
                    AppleAppStore: 5,
                    GooglePlayStore: 6,
                    AmazonAppStore: 7
                },
                fi = {
                    downloadPageHeader: "Heading.DownloadPage",
                    appStoreLinksHeader: "Heading.AppStoreLinks",
                    windowsDownloadLabel: "Action.DownloadWindowsApp",
                    windowsDownloadLink: (0, tI.getAbsoluteUrl)("/download/client?os=win"),
                    macDownloadLabel: "Action.DownloadMacApp",
                    macDownloadLink: (0, tI.getAbsoluteUrl)("/download/client?os=mac"),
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
                fo = (eQ(ez = {}, fr.WindowsDirectDownload, {
                    href: fi.windowsDownloadLink,
                    title: fi.windowsDownloadLabel,
                    name: "windows",
                    icon: "icon-filled-microsoft",
                    legacyIcon: "icon-logo-win",
                    isDirectDownload: !0
                }), eQ(ez, fr.MacDirectDownload, {
                    href: fi.macDownloadLink,
                    title: fi.macDownloadLabel,
                    name: "mac",
                    icon: "icon-filled-apple",
                    legacyIcon: "icon-logo-apple",
                    isDirectDownload: !0
                }), eQ(ez, fr.AmazonAppStore, {
                    href: fi.amazonStoreLink,
                    title: fi.androidAppDownloadLabel,
                    name: "amazonStore",
                    icon: "icon-filled-amazon",
                    legacyIcon: "icon-logo-android",
                    isDirectDownload: !1
                }), eQ(ez, fr.GooglePlayStore, {
                    href: fi.googlePlayStoreLink,
                    title: fi.androidAppDownloadLabel,
                    name: "android",
                    icon: "icon-filled-android",
                    legacyIcon: "icon-logo-android",
                    isDirectDownload: !1
                }), eQ(ez, fr.AppleAppStore, {
                    href: fi.appleAppStoreLink,
                    title: fi.iOSDownloadLabel,
                    name: "iOS",
                    icon: "icon-filled-apple",
                    legacyIcon: "icon-logo-apple",
                    isDirectDownload: !1
                }), ez),
                fa = window.Roblox["core-scripts"].meta.user,
                fl = function() {
                    var e, t, n;
                    return null != (e = null == (n = rR("RBXEventTrackerV2")) || null == (t = n.value.match(/browserid=([^&]*)/i)) ? void 0 : t[1]) && e
                },
                fu = function() {
                    var e, t, n;
                    return null != (e = null == (n = rR("RBXSessionTracker")) || null == (t = n.value.match(/sessionid=([^&]*)/i)) ? void 0 : t[1]) && e
                },
                fs = function() {
                    var e, t, n;
                    return null != (e = null == (n = rR("GuestData")) || null == (t = n.value.match(/userid=([^&]*)/i)) ? void 0 : t[1]) && e
                };
            ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(function(e) {
                return new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))
            });
            var fc = function(e) {
                    var t = new URLSearchParams(e).get("token");
                    return t ? "RobloxPlayerInstaller-".concat(t, ".exe") : "RobloxPlayerInstaller.exe"
                },
                fd = function(e) {
                    var t, n = e.translate;
                    return (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsxs)("div", {
                            className: "flex flex-col gap-small",
                            children: [(0, iV.jsx)("h3", {
                                className: "text-label-large content-emphasis padding-none",
                                children: n("Heading.MobileAppDownloadOption")
                            }), (0, iV.jsx)("p", {
                                className: "text-body-medium",
                                children: n("Label.MobileAppQrCode")
                            })]
                        }), (0, iV.jsx)("div", {
                            className: "flex grow justify-center items-center bg-shift-100 radius-medium padding-x-large",
                            children: (0, iV.jsx)("div", {
                                className: "radius-medium padding-small bg-[white]",
                                children: (0, iV.jsx)("img", {
                                    className: "size-2100",
                                    src: "string" == typeof(t = "https://images.rbxcdn.com/6674b8e189bf79c6.png") ? t : t.src,
                                    alt: ""
                                })
                            })
                        })]
                    })
                },
                ff = function() {
                    function e(t, n) {
                        t$(this, e), eQ(this, "url", void 0), eQ(this, "searchParams", void 0), this.url = t, this.searchParams = n
                    }
                    return t0(e, [{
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
                fh = function(e) {
                    return iZ(new URLSearchParams(e))
                },
                fp = function(e) {
                    return Array.isArray(e)
                },
                fm = function(e) {
                    return String(e)
                },
                fv = ["__proto__", "prototype", "constructor"],
                fy = function(e) {
                    return fh(t8(e.entries()).filter(function(e) {
                        var t = tW(e, 2),
                            n = t[0],
                            r = t[1];
                        return !fv.includes(n) && !fv.includes(r)
                    }))
                },
                fg = function() {
                    function e(t) {
                        t$(this, e), eQ(this, "searchParams", void 0), this.searchParams = t
                    }
                    return t0(e, [{
                        key: "resolveName",
                        value: function(e, t) {
                            if ("caseSensitive" === t || this.searchParams.has(e)) return e;
                            var n = e.toLowerCase(),
                                r = !0,
                                i = !1,
                                o = void 0;
                            try {
                                for (var a, l = this.searchParams.keys()[Symbol.iterator](); !(r = (a = l.next()).done); r = !0) {
                                    var u = a.value;
                                    if (u.toLowerCase() === n) return u
                                }
                            } catch (e) {
                                i = !0, o = e
                            } finally {
                                try {
                                    r || null == l.return || l.return()
                                } finally {
                                    if (i) throw o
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
                            return t8(this.searchParams.entries()).filter(function(e) {
                                return tW(e, 1)[0].toLowerCase() === n
                            }).map(function(e) {
                                return tW(e, 2)[1]
                            })
                        }
                    }, {
                        key: "has",
                        value: function(e, t) {
                            var n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive";
                            return this.searchParams.has(this.resolveName(e, n), void 0 === t ? void 0 : fm(t))
                        }
                    }, {
                        key: "copyAndAppend",
                        value: function(t, n) {
                            var r = fh(this.searchParams);
                            return r.append(t, fm(n)), e.fromUnique(r)
                        }
                    }, {
                        key: "copyAndAppendAll",
                        value: function(t) {
                            var n = (0, tX._)(t, URLSearchParams) || (0, tX._)(t, e) || fp(t) ? t : Object.entries(t);
                            return e.new(t8(this.searchParams).concat(t8(n)))
                        }
                    }, {
                        key: "copyAndSet",
                        value: function(t, n) {
                            var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive";
                            if ("caseSensitive" === r) {
                                var i = fh(this.searchParams);
                                return i.set(t, fm(n)), e.fromUnique(i)
                            }
                            var o = t.toLowerCase(),
                                a = [],
                                l = !1,
                                u = !0,
                                s = !1,
                                c = void 0;
                            try {
                                for (var d, f = this.searchParams.entries()[Symbol.iterator](); !(u = (d = f.next()).done); u = !0) {
                                    var h = tW(d.value, 2),
                                        p = h[0],
                                        m = h[1];
                                    p.toLowerCase() !== o ? a.push([p, m]) : l || (a.push([t, fm(n)]), l = !0)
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
                            return l || a.push([t, fm(n)]), e.fromUnique(fh(a))
                        }
                    }, {
                        key: "copyAndDelete",
                        value: function(t, n) {
                            var r = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "caseInsensitive",
                                i = t.toLowerCase(),
                                o = void 0 === n ? void 0 : fm(n),
                                a = function(e) {
                                    var n = tW(e, 2),
                                        a = n[0],
                                        l = n[1];
                                    return ("caseSensitive" === r ? a === t : a.toLowerCase() === i) && (void 0 === o || l === o)
                                },
                                l = t8(this.searchParams.entries());
                            return l.some(a) ? e.fromUnique(fh(l.filter(function(e) {
                                return !a(e)
                            }))) : this
                        }
                    }, {
                        key: "toSorted",
                        value: function() {
                            var t = fh(this.searchParams);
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
                            if ((0, tX._)(t, e)) return t;
                            var r = fh((fp(t) ? t : Object.entries(t)).map(function(e) {
                                var t = tW(e, 2);
                                return [t[0], fm(t[1])]
                            }));
                            return e.fromUnique(n ? fy(r) : r)
                        }
                    }, {
                        key: "fromURLSearchParams",
                        value: function(t) {
                            var n = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1];
                            return e.fromUnique(n ? fy(t) : fh(t))
                        }
                    }, {
                        key: "parse",
                        value: function(t) {
                            var n = !(arguments.length > 1) || void 0 === arguments[1] || arguments[1],
                                r = fh(t);
                            return e.fromUnique(n ? fy(r) : r)
                        }
                    }]), e
                }();
            eQ(fg, "empty", fg.fromUnique(fh(""))), t4(Error), t4(Error);
            var fb = function(e) {
                    return iZ(new URL(e))
                },
                fw = function(e) {
                    function t(e, n) {
                        return t$(this, t), tY(this, t, [e, n])
                    }
                    return t2(t, e), t0(t, [{
                        key: "with",
                        value: function(e) {
                            var n = e.scheme,
                                r = e.host,
                                i = e.port,
                                o = e.path,
                                a = e.searchParams,
                                l = e.fragment;
                            if (null == n && null == r && null == i && null == o && null == a && null == l) return this;
                            var u = fb(this.url);
                            if (null != n && (u.protocol = n), null != r && (u.hostname = r), null != i && (u.port = "number" == typeof i ? i.toString() : i), null != o && (u.pathname = o), null != l && (u.hash = l), null != a) {
                                var s = fg.new(a);
                                return u.search = s.toString(), new t(u, s)
                            }
                            return new t(u, this.searchParams)
                        }
                    }, {
                        key: "withScheme",
                        value: function(e) {
                            var n = fb(this.url);
                            return n.protocol = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withHost",
                        value: function(e) {
                            var n = fb(this.url);
                            return n.hostname = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withPort",
                        value: function(e) {
                            var n = fb(this.url);
                            return n.port = "number" == typeof e ? e.toString() : e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withPath",
                        value: function(e) {
                            var n = fb(this.url);
                            return n.pathname = e, new t(n, this.searchParams)
                        }
                    }, {
                        key: "withSearchParams",
                        value: function(e) {
                            var n = fg.new(e),
                                r = fb(this.url);
                            return r.search = n.toString(), new t(r, n)
                        }
                    }, {
                        key: "withSearchParamsAppended",
                        value: function(e) {
                            var n = this.searchParams.copyAndAppendAll(e),
                                r = fb(this.url);
                            return r.search = n.toString(), new t(r, n)
                        }
                    }, {
                        key: "withFragment",
                        value: function(e) {
                            var n = fb(this.url);
                            return n.hash = e, new t(n, this.searchParams)
                        }
                    }], [{
                        key: "new",
                        value: function(e) {
                            e.password = "", e.username = "";
                            var n = fg.internalFromUniqueURLSearchParams(iZ(e.searchParams));
                            return new t(e, n)
                        }
                    }, {
                        key: "fromURL",
                        value: function(e) {
                            return t.new(fb(e))
                        }
                    }, {
                        key: "parse",
                        value: function(e) {
                            try {
                                return nt(t.new(iZ(new URL(e))))
                            } catch (e) {
                                return nn(e)
                            }
                        }
                    }]), t
                }(ff),
                fE = function(e) {
                    var t, n = new URLSearchParams(document.location.search).get("downloadType");
                    if (null != n) {
                        var r = fr[n];
                        if (null != r) return r
                    }
                    if (!e) return fr.Unknown;
                    var i = tk.getDeviceMeta();
                    return (null == i ? void 0 : i.isIosDevice) ? fr.AppleAppStore : (t = e, /Kindle|Silk|KFAPW|KFARWI|KFASWI|KFFOWI|KFJW|KFMEWI|KFOT|KFSAW|KFSOWI|KFTBW|KFTHW|KFTT|WFFOWI|KFAPWI/i.test(t)) ? fr.AmazonAppStore : (null == i ? void 0 : i.isAndroidDevice) ? fr.GooglePlayStore : tk.isMac() ? fr.MacDirectDownload : tk.isWindows() ? fr.WindowsDirectDownload : fr.Unknown
                },
                fI = function(e, t) {
                    (0, tP.sendEventWithTarget)(tP.eventTypes.formInteraction, "downloadV2", e0({
                        field: "".concat(e, "DownloadLink"),
                        aType: "click"
                    }, t ? {
                        source: t
                    } : {}))
                },
                fS = function(e) {
                    return Object.values(fr).some(function(t) {
                        return t === e
                    })
                },
                fP = function(e) {
                    if (null != e) {
                        if ("number" == typeof e) return fS(e) && fo[e] ? e : void 0;
                        var t = fr[e];
                        if (null != t && fo[t]) return t;
                        var n = Number(e);
                        if (Number.isInteger(n) && fS(n) && fo[n]) return n
                    }
                },
                fx = function(e) {
                    var t;
                    return null != (t = fP(e)) ? t : fE(navigator.userAgent)
                },
                fA = function() {
                    var e, t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {},
                        n = t.downloadTypeOverride,
                        r = t.translate,
                        i = fx(n),
                        o = fo[i];
                    if (o) {
                        var a = o.isDirectDownload ? o.href : null != (e = null == r ? void 0 : r(o.href)) ? e : o.href,
                            l = fw.parse(a);
                        if (!l.isErr()) return {
                            downloadType: i,
                            link: o,
                            isDirectDownload: o.isDirectDownload,
                            href: l.value,
                            icon: o.icon,
                            legacyIcon: o.legacyIcon
                        }
                    }
                },
                fC = function(e) {
                    var t = e.indexOf(".");
                    return t >= 0 ? (0, iV.jsxs)(eX().Fragment, {
                        children: [(0, iV.jsx)("span", {
                            children: e.substring(0, t + 1)
                        }), (0, iV.jsx)("span", {
                            children: e.substring(t + 1)
                        })]
                    }) : e
                },
                fT = "\x01LINK_START\x01",
                fk = "\x01LINK_END\x01",
                f_ = new RegExp("".concat(fT, "|").concat(fk)),
                fO = function() {
                    var e = tW(ft, 5),
                        t = e[0],
                        n = e[1],
                        r = e[2],
                        i = e[3],
                        o = e[4],
                        a = a2(t),
                        l = a2(n),
                        u = a2(r),
                        s = a2(i),
                        c = a2(o);
                    return (0, eY.useMemo)(function() {
                        return a3([c, s, u, l, a])
                    }, [c, s, u, l, a])
                },
                fR = Error("client not started"),
                fN = 0,
                fL = function(e) {
                    var t = tW((0, eY.useState)(function() {
                            return fN += 1
                        }), 1)[0],
                        n = (0, eY.useRef)(e);
                    n.current = e;
                    var r = tW((0, eY.useState)(function() {
                            return iu(r6, t)
                        }), 2),
                        i = r[0],
                        o = r[1],
                        a = tW((0, eY.useState)("loading"), 2),
                        l = a[0],
                        u = a[1];
                    (0, eY.useEffect)(function() {
                        if (i) {
                            var e = is(function(e) {
                                u(e), "started" === e && n.current()
                            }, t);
                            return null == e ? void o(!1) : e
                        }
                    }, [i, t]);
                    var s = (0, e$.useQuery)({
                            queryKey: ["client-status", t],
                            queryFn: function() {
                                return eZ(function() {
                                    return eJ(this, function(t) {
                                        switch (t.label) {
                                            case 0:
                                                return [4, rv().getOrThrow()];
                                            case 1:
                                                if ("Unknown" === t.sent()) throw fR;
                                                return e(), [2, !0]
                                        }
                                    })
                                })()
                            },
                            retry: 2,
                            retryDelay: 2500,
                            enabled: !i
                        }),
                        c = s.data,
                        d = s.isError;
                    return i ? "loading" === l : void 0 === c && !d
                },
                fB = function(e) {
                    var t = e.closeLabel,
                        n = e.title,
                        r = e.description,
                        i = e.button,
                        o = e.unmount;
                    return (0, iV.jsx)(uq, {
                        hasCloseAffordance: !0,
                        closeLabel: t,
                        isModal: !0,
                        open: !0,
                        size: "Medium",
                        onOpenChange: o,
                        children: (0, iV.jsxs)(uK, {
                            className: "download-dialog",
                            children: [(0, iV.jsxs)(uZ, {
                                className: "flex flex-col items-center gap-xlarge",
                                children: [(0, iV.jsx)(fe, {
                                    className: "size-1600"
                                }), (0, iV.jsx)(uJ, {
                                    className: "text-heading-small padding-x-xxlarge padding-y-none text-align-x-center",
                                    children: n
                                }), r && (0, iV.jsx)("p", {
                                    className: "text-body-medium text-align-x-center",
                                    children: r
                                })]
                            }), (0, iV.jsx)(uY, {
                                className: "flex",
                                children: i
                            })]
                        })
                    })
                },
                fU = function(e) {
                    var t = e.download,
                        n = e.launchGame,
                        r = e.getPlayOnWeb,
                        i = e.offersDownload,
                        o = void 0 !== i && i,
                        a = e.unmount,
                        l = tW((0, eY.useState)(!1), 2),
                        u = l[0],
                        s = l[1],
                        c = tW((0, eY.useState)(function() {
                            return fc("")
                        }), 2),
                        d = c[0],
                        f = c[1],
                        h = fO(),
                        p = a2("Common.VisitGame"),
                        m = fL(a),
                        v = u || m || null == r ? void 0 : r(),
                        y = "function" == typeof v ? v : null == v ? void 0 : v.playOnWeb,
                        g = (0, eY.useRef)(!1);
                    (0, eY.useEffect)(function() {
                        v && !g.current && (g.current = !0, "function" != typeof v && v.reportImpression())
                    }, [v]);
                    var b = function() {
                        return eZ(function() {
                            var e, n;
                            return eJ(this, function(r) {
                                switch (r.label) {
                                    case 0:
                                        try {
                                            (e = fA()) && fI(e.link.name)
                                        } catch (e) {}
                                        return s(!0), [4, t()];
                                    case 1:
                                        return (n = r.sent()) && f(n), [2]
                                }
                            })
                        })()
                    };
                    if (!u) {
                        var w = o ? y : void 0;
                        if (w) return (0, iV.jsx)(fB, {
                            closeLabel: h("Action.Close"),
                            title: h("PlayOnWebModal.Label.RobloxDidNotOpen", void 0, "Roblox didn't open?"),
                            description: h("PlayOnWebModal.Label.PlayInBrowserInstead", void 0, "You can play this game in your browser instead."),
                            button: (0, iV.jsxs)("div", {
                                className: "flex flex-col gap-medium grow",
                                children: [(0, iV.jsx)(of, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    onClick: function() {
                                        id("playInBrowser"), w(), a()
                                    },
                                    children: h("PlayButtonText.PlayOnWeb")
                                }), (0, iV.jsx)(of, {
                                    variant: "Standard",
                                    size: "Medium",
                                    onClick: function() {
                                        return eZ(function() {
                                            return eJ(this, function(e) {
                                                switch (e.label) {
                                                    case 0:
                                                        return id("download"), [4, b()];
                                                    case 1:
                                                        return e.sent(), [2]
                                                }
                                            })
                                        })()
                                    },
                                    children: h("Title.DownloadPage")
                                })]
                            }),
                            unmount: function() {
                                id("closed"), a()
                            }
                        });
                        if (r && !o) {
                            var E = h("Action.Close");
                            return m ? (0, iV.jsx)(fB, {
                                closeLabel: E,
                                title: h("PlayOnWebModal.Label.CheckingForRoblox", void 0, "Checking for Roblox..."),
                                button: (0, iV.jsx)(of, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    isLoading: !0
                                }),
                                unmount: a
                            }) : y ? (0, iV.jsx)(fB, {
                                closeLabel: E,
                                title: h("PlayOnWebModal.Label.RobloxDidNotOpen", void 0, "Roblox didn't open?"),
                                description: h("PlayOnWebModal.Label.PlayInBrowserInstead", void 0, "You can play this game in your browser instead."),
                                button: (0, iV.jsx)(of, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: function() {
                                        y(), a()
                                    },
                                    children: h("PlayButtonText.PlayOnWeb")
                                }),
                                unmount: a
                            }) : (0, iV.jsx)(fB, {
                                closeLabel: E,
                                title: h("Label.RobloxExciteToDownload"),
                                button: (0, iV.jsx)(of, {
                                    variant: "Emphasis",
                                    size: "Medium",
                                    className: "grow",
                                    onClick: b,
                                    children: h("PlayOnWebModal.Action.Get", void 0, "Get")
                                }),
                                unmount: a
                            })
                        }
                        var I = h(m ? "Label.RobloxLoadingToPlay" : "Label.RobloxExciteToDownload");
                        return (0, iV.jsx)(uq, {
                            hasCloseAffordance: !0,
                            closeLabel: h("Action.Close"),
                            isModal: !0,
                            open: !0,
                            size: "Medium",
                            onOpenChange: a,
                            children: (0, iV.jsxs)(uK, {
                                className: "download-dialog",
                                children: [(0, iV.jsxs)(uZ, {
                                    className: "flex flex-col items-center gap-xlarge",
                                    children: [(0, iV.jsx)(fe, {
                                        className: "size-1600"
                                    }), (0, iV.jsx)(uJ, {
                                        className: "text-heading-small padding-x-xxlarge padding-y-none text-align-x-center flex flex-col",
                                        "aria-hidden": !0,
                                        children: m ? fC(I) : I
                                    })]
                                }), (0, iV.jsx)(uY, {
                                    className: "flex",
                                    children: m ? (0, iV.jsx)(of, {
                                        variant: "Emphasis",
                                        size: "Medium",
                                        className: "grow",
                                        isLoading: !0
                                    }) : (0, iV.jsx)(of, {
                                        variant: "Emphasis",
                                        size: "Medium",
                                        className: "grow",
                                        onClick: b,
                                        children: h("Title.DownloadPage")
                                    })
                                })]
                            })
                        })
                    }
                    var S = (0, tk.isMac)(),
                        P = S ? (0, tI.getAbsoluteUrl)("/download/client?os=mac") : (0, tI.getAbsoluteUrl)("/download/client?os=win");
                    return (0, iV.jsx)(uq, {
                        hasCloseAffordance: !0,
                        closeLabel: h("Action.Close"),
                        isModal: !0,
                        open: !0,
                        size: "Large",
                        onOpenChange: a,
                        children: (0, iV.jsx)(uK, {
                            className: "install-dialog",
                            children: (0, iV.jsx)(uZ, {
                                className: "content-default",
                                children: (0, iV.jsxs)("div", {
                                    className: "flex flex-col gap-xlarge padding-xlarge",
                                    children: [(0, iV.jsxs)("div", {
                                        className: "flex flex-col gap-xsmall",
                                        children: [(0, iV.jsx)(uJ, {
                                            className: "text-heading-medium content-emphasis padding-none",
                                            children: h("Heading.DownloadConfirmation")
                                        }), (0, iV.jsx)("p", {
                                            className: "text-body-large",
                                            dangerouslySetInnerHTML: {
                                                __html: "".concat(h("Label.FollowInstallSteps"), " ").concat(h("Label.RetryDownload", {
                                                    startLink: '<a href="'.concat(P, '" class="download-link-underline">'),
                                                    endLink: "</a>"
                                                }))
                                            }
                                        })]
                                    }), (0, iV.jsx)("div", {}), " ", (0, iV.jsxs)("div", {
                                        className: "flex gap-xxlarge",
                                        children: [(0, iV.jsxs)("section", {
                                            className: "flex flex-col fill basis-0 gap-large",
                                            children: [(0, iV.jsx)("h3", {
                                                className: "text-title-large content-emphasis padding-none",
                                                children: h("Heading.InstallInstructions")
                                            }), (0, iV.jsxs)("ol", {
                                                className: "download-instructions-list flex flex-col gap-xlarge margin-none padding-left-large text-body-medium",
                                                children: [(0, iV.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    children: p.html(S ? "Response.Dialog.MacFirstInstruction" : "Response.Dialog.WindowsFirstInstructionV2", [{
                                                        opening: "startBold",
                                                        closing: "endBold",
                                                        render: function(e) {
                                                            return (0, iV.jsx)("b", {
                                                                children: e
                                                            })
                                                        }
                                                    }], {
                                                        installerFileName: d
                                                    })
                                                }), (0, iV.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    dangerouslySetInnerHTML: {
                                                        __html: h("Response.Dialog.SecondInstruction", {
                                                            startBold: "<b>",
                                                            endBold: "</b>"
                                                        })
                                                    }
                                                }), (0, iV.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    children: h("Response.Dialog.ThirdInstruction")
                                                }), (0, iV.jsx)("li", {
                                                    className: "padding-left-medium",
                                                    children: function() {
                                                        var e = h("Response.Dialog.FourthInstruction", {
                                                                startLink: fT,
                                                                endLink: fk
                                                            }),
                                                            t = e.split(f_);
                                                        if (t.length < 3) return e;
                                                        var r = tW(t, 3),
                                                            i = r[0],
                                                            o = r[1],
                                                            a = r[2];
                                                        return (0, iV.jsxs)(eX().Fragment, {
                                                            children: [i, (0, iV.jsx)("button", {
                                                                type: "button",
                                                                className: "download-link-underline",
                                                                onClick: function() {
                                                                    return null == n ? void 0 : n()
                                                                },
                                                                children: o
                                                            }), a]
                                                        })
                                                    }()
                                                })]
                                            })]
                                        }), (0, iV.jsx)("div", {}), " ", (0, iV.jsx)("div", {
                                            className: "stroke-standard stroke-default"
                                        }), (0, iV.jsx)("div", {}), " ", (0, iV.jsx)("section", {
                                            className: "flex flex-col fill basis-0 gap-xxlarge",
                                            children: (0, iV.jsx)(fd, {
                                                translate: h
                                            })
                                        })]
                                    })]
                                })
                            })
                        })
                    })
                },
                fD = function(e) {
                    var t = e.unmount,
                        n = tW(fn, 2),
                        r = n[0],
                        i = n[1],
                        o = a2(r),
                        a = a2(i);
                    return (0, iV.jsx)(uq, {
                        hasCloseAffordance: !1,
                        isModal: !0,
                        open: !0,
                        size: "Small",
                        onOpenChange: function(e) {
                            e || t()
                        },
                        children: (0, iV.jsxs)(uK, {
                            children: [(0, iV.jsxs)(uZ, {
                                className: "flex flex-col gap-small",
                                children: [(0, iV.jsx)(uJ, {
                                    className: "text-heading-small content-emphasis padding-none",
                                    children: o("Heading.ErrorStartingGame")
                                }), (0, iV.jsx)("p", {
                                    className: "text-body-medium content-default",
                                    children: o("Response.Dialog.ErrorLaunching")
                                })]
                            }), (0, iV.jsx)(uY, {
                                className: "flex",
                                children: (0, iV.jsx)(of, {
                                    className: "grow",
                                    variant: "Emphasis",
                                    size: "Medium",
                                    onClick: t,
                                    children: a.has("Action.OK") ? a("Action.OK") : "OK"
                                })
                            })]
                        })
                    })
                };
            t8(["ar-001", "de-de", "en-us", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn", "zh-cn", "zh-tw"]).concat(t8(["bg-bg", "bn-bd", "bs-ba", "cs-cz", "da-dk", "el-gr", "en-gb", "es-mx", "et-ee", "fi-fi", "fil-ph", "fr-ca", "hr-hr", "hu-hu", "ka-ge", "kk-kz", "km-kh", "lt-lt", "lv-lv", "ms-my", "my-mm", "nb-no", "pt-pt", "ro-ro", "ru-ru", "si-lk", "sk-sk", "sl-sl", "sq-al", "sr-rs", "sv-se", "uk-ua"]));
            var fM = t8(["ar_001", "de_de", "en_us", "es_es", "fr_fr", "hi_in", "id_id", "it_it", "ja_jp", "ko_kr", "nl_nl", "pl_pl", "pt_br", "th_th", "tr_tr", "vi_vn", "zh_cn", "zh_tw"]).concat(t8(["bg_bg", "bn_bd", "bs_ba", "cs_cz", "da_dk", "el_gr", "en_gb", "es_mx", "et_ee", "fi_fi", "fil_ph", "fr_ca", "hr_hr", "hu_hu", "ka_ge", "kk_kz", "km_kh", "lt_lt", "lv_lv", "ms_my", "my_mm", "nb_no", "pt_pt", "ro_ro", "ru_ru", "si_lk", "sk_sk", "sl_sl", "sq_al", "sr_rs", "sv_se", "uk_ua"])),
                fj = t8(["ar-001", "de-DE", "en-US", "es-ES", "fr-FR", "hi-IN", "id-ID", "it-IT", "ja-JP", "ko-KR", "nl-NL", "pl-PL", "pt-BR", "th-TH", "tr-TR", "vi-VN", "zh-CN", "zh-TW"]).concat(t8(["bg-BG", "bn-BD", "bs-BA", "cs-CZ", "da-DK", "el-GR", "en-GB", "es-MX", "et-EE", "fi-FI", "fil-PH", "fr-CA", "hr-HR", "hu-HU", "ka-GE", "kk-KZ", "km-KH", "lt-LT", "lv-LV", "ms-MY", "my-MM", "nb-NO", "pt-PT", "ro-RO", "ru-RU", "si-LK", "sk-SK", "sl-SL", "sq-AL", "sr-RS", "sv-SE", "uk-UA"]));
            t8(["ar", "de", "es", "fr", "hi", "id", "it", "ja", "ko", "nl", "pl", "pt", "th", "tr", "vi"]).concat(t8(["ar-001", "de-de", "es-es", "fr-fr", "hi-in", "id-id", "it-it", "ja-jp", "ko-kr", "nl-nl", "pl-pl", "pt-br", "th-th", "tr-tr", "vi-vn"]));
            var fF = new Map([
                    ["zh_cjv", "zh_cn"]
                ]),
                fH = function(e) {
                    var t = e.charCodeAt(0);
                    return "" !== e && t > 31 && 127 !== t && !" {}\\".includes(e)
                },
                fG = function(e) {
                    return e >= "0" && e <= "9"
                },
                fz = /^[0-9a-f]{4}$/i,
                fW = ["number", "date", "time"],
                fV = ["plural", "selectordinal"],
                fq = function() {
                    function e(t) {
                        t$(this, e), eQ(this, "source", void 0), eQ(this, "position", void 0), this.source = t, this.position = 0
                    }
                    return t0(e, [{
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
                                    r = fz.test(n) ? rB(n, 16) : null;
                                return null != r ? (this.position += 6, String.fromCharCode(r)) : null
                            }
                            return fH(e) ? (this.position += 1, e) : null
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
                                for (; fG(this.peek());) this.position += 1;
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
                                r = fW.find(function(e) {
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
                            var o = fV.find(function(e) {
                                    return n.consume(e)
                                }),
                                a = null != o ? o : this.consume("select") ? "select" : null;
                            if (null == a || (this.whitespace(), !this.consume(","))) return null;
                            if (this.whitespace(), "select" !== a && this.consume("offset:")) {
                                this.whitespace();
                                var l = this.number();
                                if (null == l) return null;
                                t = l
                            }
                            var u = this.options();
                            return null == u ? null : {
                                type: "argument",
                                id: e,
                                format: a,
                                offset: t,
                                options: u
                            }
                        }
                    }, {
                        key: "argument",
                        value: function() {
                            if (this.consume("{"), this.whitespace(), fG(this.peek())) t = this.number();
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
                fK = function(e, t) {
                    var n = "",
                        r = !1,
                        i = !0,
                        o = !1,
                        a = void 0;
                    try {
                        for (var l, u = e[Symbol.iterator](); !(i = (l = u.next()).done); i = !0) {
                            var s = l.value;
                            "'" === s ? n += "''" : (("{}<".includes(s) || t && "#" === s) && (r || (n += "'", r = !0)), n += s)
                        }
                    } catch (e) {
                        o = !0, a = e
                    } finally {
                        try {
                            i || null == u.return || u.return()
                        } finally {
                            if (o) throw a
                        }
                    }
                    return r ? "".concat(n, "'") : n
                },
                fZ = function(e, t) {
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
                        if ("text" === e.type) return fK(e.value.replaceAll("\\#", "#"), t);
                        if ("pound" === e.type) return "#";
                        if (null == e.format) return "{".concat(e.id, "}");
                        if (null == e.options) return "{".concat(e.id, ", ").concat(e.format, "}");
                        var n = "select" !== e.format,
                            r = Array.from(new Map(e.options.map(function(e) {
                                return [e.selector, e.elements]
                            })), function(e) {
                                var t = tW(e, 2),
                                    r = t[0],
                                    i = t[1];
                                return "".concat(r, " {").concat(fZ(i, n), "}")
                            }).join(" "),
                            i = null == e.offset ? "" : "offset:".concat(e.offset, " ");
                        return "{".concat(e.id, ", ").concat(e.format, ", ").concat(i).concat(r, "}")
                    }).join("")
                },
                fJ = function(e) {
                    var t = new fq(e).parse();
                    return null == t || t.every(function(e) {
                        return "text" === e.type
                    }) ? fK(e, !1) : fZ(t, !1)
                },
                fY = function() {
                    if ("u" < typeof window) return {};
                    var e = window.Roblox;
                    return null != e ? e : {}
                },
                fX = function(e) {
                    return Object.fromEntries(Object.entries(null != e ? e : {}).flatMap(function(e) {
                        var t = tW(e, 2),
                            n = t[0],
                            r = t[1];
                        return null == r ? [] : [
                            [av(n), fJ(r)]
                        ]
                    }))
                },
                f$ = function(e) {
                    var t = fY(),
                        n = t.Lang,
                        r = t.LangDynamic,
                        i = t.LangDynamicDefault;
                    return Object.fromEntries(e.map(function(e) {
                        return [av(e), e0({}, fX(null == i ? void 0 : i[e]), fX(null == n ? void 0 : n[e]), fX(null == r ? void 0 : r[e]))]
                    }))
                },
                fQ = function(e) {
                    var t, n, r = e.namespaces,
                        i = e.locale,
                        o = e.children,
                        a = r.join(","),
                        l = (0, eY.useMemo)(function() {
                            return f$(r)
                        }, [a]);
                    return (0, iV.jsx)(al, {
                        locale: null != i ? i : null != (t = null != (n = function() {
                            if (!("u" < typeof document)) {
                                var e = document.documentElement.lang;
                                if (e) return (0, rl.arrayIncludes)(fj, e) ? e.toLowerCase() : void 0
                            }
                        }()) ? n : function() {
                            if ("u" < typeof document) return;
                            var e, t = document.querySelector('meta[name="locale-data"]');
                            if ((0, tX._)(t, HTMLMetaElement)) {
                                var n = t.dataset.languageCode;
                                if (n) {
                                    var r = null != (e = fF.get(n)) ? e : n;
                                    if ((0, rl.arrayIncludes)(fM, r)) return r.replace("_", "-")
                                }
                            }
                        }()) ? t : "en-us",
                        messages: l,
                        children: o
                    })
                },
                f0 = JSON.parse('{"P":["Feature.GameLaunchGuestMode","Common.VisitGame","CommonUI.Controls","Feature.ExperienceDetails","Feature.DownloadLanding"]}'),
                f1 = "Website.DownloadFunnel",
                f2 = "deeplink",
                f3 = ["/games/{placeId}/{placeName}", "/share-links?code={linkId}&type=ExperienceInvite"].map(function(e) {
                    return new RegExp(e.replace(/\{.*?\}/g, "([^/]+)"))
                }),
                f4 = ["/share-links"],
                f5 = ["ExperienceAffiliate"],
                f6 = function(e) {
                    var t;
                    return f4.includes(e.pathname) && f5.includes(null != (t = e.searchParams.get("type")) ? t : "")
                },
                f8 = function(e) {
                    try {
                        var t = new URL(e).searchParams.get("referralUrl");
                        if (!t) return null;
                        var n = new URL(decodeURIComponent(t));
                        if (f6(n)) return n.href;
                        return null
                    } catch (e) {
                        return null
                    }
                },
                f7 = function(e, t, n) {
                    var r;
                    try {
                        null == (r = window.Roblox.EventStream) || r.SendEventWithTarget("tokenAction", "EdpDownloadRobloxInstaller", {
                            link_url: t,
                            group: f2,
                            action: "create-token-attempt",
                            status_code: n,
                            token: null != e ? e : ""
                        }, window.Roblox.EventStream.TargetTypes.WWW)
                    } catch (e) {}
                },
                f9 = "".concat(e2().apiGatewayUrl, "/deferred-deep-link/token-api"),
                he = function(e) {
                    var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : {};
                    return eZ(function() {
                        var n, r, i, o, a, l, u, s, c;
                        return eJ(this, function(d) {
                            switch (d.label) {
                                case 0:
                                    n = t.authTicket, r = t.btId, i = t.downloadSource, o = t.launchContext, a = {
                                        linkId: e,
                                        group: f2
                                    }, n && (a.authTicket = n), r && (a.btId = r), i && (a.downloadSource = i), o && (a.launchContext = o), l = {
                                        withCredentials: !0,
                                        url: "".concat(f9, "/create-token")
                                    }, d.label = 1;
                                case 1:
                                    return d.trys.push([1, 3, , 4]), [4, e7.post(l, a)];
                                case 2:
                                    return f7(c = null != (u = (s = d.sent()).data.token) ? u : null, e, s.status), [2, c];
                                case 3:
                                    return d.sent(), [2, null];
                                case 4:
                                    return [2]
                            }
                        })
                    })()
                },
                ht = aJ("Download"),
                hn = function(e) {
                    ht("GameJoinDeeplinkToken", {
                        outcome: e
                    })
                },
                hr = new TextEncoder,
                hi = function(e) {
                    var t;
                    return iZ((t = e, iZ(btoa(Array.from(hr.encode(t), function(e) {
                        return String.fromCodePoint(e)
                    }).join("")))).replace(/\+/g, "-").replace(/\//g, "_").replace(/=/g, ""))
                };
            new TextDecoder;
            var ho = ["joinAttemptOrigin", "accessCode", "linkCode", "gameId", "launchData", "eventId", "conversationId"],
                ha = function(e, t, n) {
                    var r = null == (p = fw.parse(e).getOrNull()) ? void 0 : p.searchParams;
                    if (null == r) return null;
                    var i = rB(null != (d = r.get("placeId")) ? d : "");
                    if (null == i || i <= 0) return null;
                    var o = rB(String(null != n ? n : "")),
                        a = {
                            v: 1,
                            joinType: "GameJoin",
                            placeId: i,
                            isPlayTogetherGame: "true" === r.get("isPlayTogetherGame"),
                            referredByPlayerId: null != o && o > 0 ? o : null != (f = rB(null != (h = r.get("referredByPlayerId")) ? h : "0")) ? f : 0
                        },
                        l = r.get("request");
                    l && (a.requestType = l);
                    var u = !0,
                        s = !1,
                        c = void 0;
                    try {
                        for (var d, f, h, p, m, v = ho[Symbol.iterator](); !(u = (m = v.next()).done); u = !0) {
                            var y = m.value,
                                g = r.get(y);
                            g && (a[y] = g)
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
                    return t && (a.launchExp = t), hi(rf(a).value)
                },
                hl = ["Messages", "Avatar"],
                hu = function(e) {
                    var t;
                    return null != (t = hl.find(function(t) {
                        return t === e
                    })) ? t : "other"
                },
                hs = function() {
                    var e;
                    return rw(null == tB || null == (e = tB.querySelector('meta[name="device-meta"]')) ? void 0 : e.dataset.appType)
                },
                hc = function(e, t, n) {
                    var r = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : {},
                        i = r.appType,
                        o = void 0 !== i && i;
                    return function(r, i) {
                        var a = Object.values(e.features).some(function(e) {
                            var t;
                            return null == (t = e.counters) ? void 0 : t.some(function(e) {
                                var t;
                                return "string" != typeof e && e.name === r && (null == (t = e.dimensions) ? void 0 : t.includes("page")) === !0
                            })
                        });
                        t(r, e0(tl(e0({}, a && null == i.page ? {
                            page: hu(aQ())
                        } : {}, i), {
                            host: n
                        }), o ? {
                            appType: hs()
                        } : {}))
                    }
                },
                hd = {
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
                        },
                        installStatus: {
                            counters: [{
                                name: "InstallPrediction",
                                title: "Prediction state",
                                dimensions: ["host", "state"]
                            }, {
                                name: "InstallObservation",
                                title: "Observation outcome",
                                dimensions: ["host", "outcome", "reason", "state"]
                            }, {
                                name: "InstallWrite",
                                title: "Cookie writes",
                                dimensions: ["host", "to"]
                            }, {
                                name: "AppRunningCheck",
                                title: "App-running checks",
                                dimensions: ["host", "result"]
                            }]
                        }
                    }
                },
                hf = hc(hd, aJ(hd.featureName), "dotnet", {
                    appType: !0
                }),
                hh = function e() {
                    var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : {
                        baseUrl: ""
                    };
                    t$(this, e), eQ(this, "configuration", void 0), eQ(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                },
                hp = function() {
                    function e() {
                        var t = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : new hh;
                        t$(this, e), eQ(this, "configuration", void 0), eQ(this, "baseUrl", void 0), this.configuration = t, this.baseUrl = t.baseUrl
                    }
                    return t0(e, [{
                        key: "sendEvent",
                        value: function(e) {
                            var t = e.localTime,
                                n = e.target,
                                r = e.eventType,
                                i = e.context,
                                o = e.additionalProperties,
                                a = e.currentUrl,
                                l = e.guestId,
                                u = e.sessionId,
                                s = t.toISOString(),
                                c = new URL("".concat(this.baseUrl, "/pe"));
                            return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", a || window.location.href), void 0 !== l && c.searchParams.append("gid", l), void 0 !== u && c.searchParams.append("sid", u), void 0 !== o && Object.keys(o).forEach(function(e) {
                                var t;
                                c.searchParams.append(e, (null != (t = o[e]) ? t : "").toString())
                            }), fetch(c.href, {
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
                            return eZ(function() {
                                var n;
                                return eJ(this, function(r) {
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
                                i = e.context,
                                o = e.additionalProperties,
                                a = e.currentUrl,
                                l = e.guestId,
                                u = e.sessionId,
                                s = t.toISOString(),
                                c = new URL("".concat(this.baseUrl, "/e.png"));
                            return c.searchParams.append("t", n), c.searchParams.append("evt", r), c.searchParams.append("ctx", i), c.searchParams.append("lt", s), c.searchParams.append("url", a || window.location.href), void 0 !== l && c.searchParams.append("gid", l), void 0 !== u && c.searchParams.append("sid", u), void 0 !== o && Object.keys(o).forEach(function(e) {
                                var t;
                                c.searchParams.append(e, (null != (t = o[e]) ? t : "").toString())
                            }), c
                        }
                    }]), e
                }(),
                hm = null,
                hv = function(e) {
                    var t = fl();
                    return !1 === t ? e : tl(e0({}, e), {
                        btid: t
                    })
                },
                hy = function(e) {
                    try {
                        var t = rC(),
                            n = t.operatingSystem,
                            r = t.deviceType;
                        return tl(e0({}, e), {
                            os: n,
                            deviceType: r
                        })
                    } catch (t) {
                        return e
                    }
                },
                hg = function(e, t) {
                    try {
                        if (null == tL) return;
                        var n = fs(),
                            r = fu();
                        (null != hm || (hm = new hp(new hh({
                            baseUrl: "https://ecsv2.".concat(e2().domain, "/www")
                        }))), hm).sendEventViaFetch(tl(e0({
                            target: "www",
                            localTime: new Date,
                            eventType: e,
                            context: "installStatus"
                        }, !1 === n ? {} : {
                            guestId: n
                        }, !1 === r ? {} : {
                            sessionId: r
                        }), {
                            additionalProperties: hy(hv(t))
                        })).catch(function() {})
                    } catch (e) {}
                },
                hb = function(e) {
                    var t = e.generation,
                        n = e.joinAttemptId;
                    return e0({}, null == t ? {} : {
                        generation: t
                    }, null == n ? {} : {
                        joinAttemptId: n
                    })
                },
                hw = null,
                hE = {
                    isInstalling: !1,
                    robloxLocale: "",
                    gameLocale: "",
                    isDuarAutoOptInEnabled: !1,
                    isDuarOptOutDisabled: !1,
                    isJoinAttemptIdEnabled: !1
                },
                hI = ["edit", "plugin", "asset"];

            function hS() {
                var e = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "react-dialog-container",
                    t = document.getElementById(e);
                return t ? (lf().unmountComponentAtNode(t), t.innerHTML = "") : ((t = document.createElement("div")).id = e, document.body.appendChild(t)), t
            }

            function hP() {
                eV().modal.close();
                var e = hS("react-launch-failure-dialog-container");
                (0, d4.renderWithErrorBoundary)((0, iV.jsx)(fQ, {
                    namespaces: f0.P,
                    children: (0, iV.jsx)(fD, {
                        unmount: function() {
                            return lf().unmountComponentAtNode(e)
                        }
                    })
                }), e)
            }

            function hx(e) {
                var t = eV()("iframe#gamelaunch");
                t.length > 0 && t.remove(), t = eV()("<iframe id='gamelaunch' class='hidden'></iframe>").attr("src", e), eV()("body").append(t);
                var n = new Event("ProtocolLaunchStartSelenium");
                window.dispatchEvent(n)
            }

            function hA(e) {
                return eZ(function() {
                    var t, n, r;
                    return eJ(this, function(i) {
                        switch (i.label) {
                            case 0:
                                var o;
                                return t = document.getElementById("downloadInstallerIFrame"), n = "/download/client", t.referrerPolicy = "no-referrer", [4, (o = window.location.toString(), eZ(function() {
                                    var t, n, r, i, a;
                                    return eJ(this, function(l) {
                                        switch (l.label) {
                                            case 0:
                                                if (t = "", !(n = function(e) {
                                                        var t = f8(e);
                                                        if (t) return t;
                                                        var n = new URL(e);
                                                        return (n.search = "", n.hash = "", f3.some(function(e) {
                                                            return e.test(n.pathname)
                                                        })) ? n.toString() : null
                                                    }(o))) return e && hn("unsupportedPage"), [2, t];
                                                return i = [n], a = [{}], [4, eZ(function() {
                                                    var e;
                                                    return eJ(this, function(t) {
                                                        switch (t.label) {
                                                            case 0:
                                                                if (null == (0, fa.authenticatedUser)()) return [3, 2];
                                                                return [4, ry()];
                                                            case 1:
                                                                return e = t.sent(), [3, 3];
                                                            case 2:
                                                                e = void 0, t.label = 3;
                                                            case 3:
                                                                return [2, {
                                                                    authTicket: e,
                                                                    btId: fl() || void 0
                                                                }]
                                                        }
                                                    })
                                                })()];
                                            case 1:
                                                return [4, he.apply(void 0, i.concat([e0.apply(void 0, [tl.apply(void 0, [e0.apply(void 0, a.concat([l.sent()])), {
                                                    downloadSource: "installer"
                                                }]), e ? {
                                                    launchContext: e
                                                } : {}])]))];
                                            case 2:
                                                return r = l.sent(), e && hn(r ? "minted" : "tokenFailed"), r && (t = "?".concat("token", "=").concat(r)), [2, t]
                                        }
                                    })
                                })())];
                            case 1:
                                return r = i.sent(), t.src = "".concat(n).concat(r), [2, fc(r)]
                        }
                    })
                })()
            }

            function hC() {
                return eZ(function() {
                    return eJ(this, function(e) {
                        switch (e.label) {
                            case 0:
                                return eV()(dG).trigger(dG.manualDownloadEvent, {
                                    launchMethod: "Protocol",
                                    params: {}
                                }), [4, hA()];
                            case 1:
                                return e.sent(), [2]
                        }
                    })
                })()
            }
            var hT = (ef = null != (ec = (eu = {
                state: hE,
                getPlaceLauncherBaseUrl: function() {
                    var e = " ";
                    return eq.Endpoints && eq.Endpoints.Urls && (e = eq.Endpoints.getAbsoluteUrl("/Game/PlaceLauncher.ashx")), "h" !== e[0] && (e = "http://".concat(window.location.host, "/Game/PlaceLauncher.ashx")), e.replace("placelauncher", "PlaceLauncher")
                },
                triggerEvent: function(e, t) {
                    return eV()(dG).trigger(dG["".concat(e, "Event")], t)
                },
                logToConsole: function(e) {
                    var t, n;
                    return null == (n = dG.gameLaunchLogger) || null == (t = n.logToConsole) ? void 0 : t.call(n, e)
                },
                showDialog: function(e, t) {
                    return hE.showDialog(e, t)
                },
                closeDialog: function() {
                    return eV().modal.close()
                },
                showLaunchFailureDialog: hP,
                openProtocolUrl: hx
            }, p = "dotnet", null == hw || hw(), r2(y = (m = hc(hd, aJ(hd.featureName), p), {
                onClick: function(e) {
                    var t;
                    hg("installPredictionAtClick", e0(tl(e0({}, e0({
                        state: (t = e.prediction).state
                    }, null == t.updatedAt ? {} : {
                        ageSeconds: Math.max(0, Math.floor(Date.now() / 1e3) - t.updatedAt)
                    })), {
                        routed: e.routed,
                        surface: e.surface,
                        launchType: e.launchType
                    }), hb(e))), "startGame" === e.launchType && m("InstallPrediction", {
                        state: e.prediction.state
                    })
                },
                onOutcome: function(e) {
                    var t, n;
                    hg("appLaunchOutcome", e0(tl(e0({
                        outcome: e.outcome
                    }, null == e.noLabelReason ? {} : {
                        reason: e.noLabelReason
                    }, null == e.firstStatus ? {} : {
                        firstStatus: e.firstStatus
                    }, null == e.msToStatus ? {} : {
                        msToStatus: e.msToStatus
                    }, null == e.predictionAtClick ? {} : {
                        predictionAtClick: e.predictionAtClick
                    }), {
                        focusSignal: e.focusSignal
                    }), null == e.firstBlurMs ? {} : {
                        firstBlurMs: e.firstBlurMs
                    }, null == e.focusBackMs ? {} : {
                        focusBackMs: e.focusBackMs
                    }, null == e.secondBlurMs ? {} : {
                        secondBlurMs: e.secondBlurMs
                    }, hb(e))), m("InstallObservation", {
                        outcome: e.outcome,
                        reason: null != (t = e.noLabelReason) ? t : "none",
                        state: null != (n = e.predictionAtClick) ? n : "unknown"
                    })
                },
                onAppRunningCheck: function(e) {
                    hg("appRunningCheck", e0({}, e)), m("AppRunningCheck", {
                        result: e.result
                    })
                },
                onFallbackDialogAction: function(e) {
                    hg("fallbackDialogAction", e0({
                        action: e.action
                    }, hb(e)))
                },
                onWritten: function(e) {
                    m("InstallWrite", {
                        to: e.to
                    }), e.from !== e.to && hg("installPredictionChanged", e0({
                        from: e.from,
                        to: e.to,
                        cause: e.cause,
                        persisted: e.persisted
                    }, hb(e)))
                }
            })), g = (v = y.onWritten, rK.add(v), function() {
                rK.delete(v)
            }), hw = b = function() {
                hw === b && (hw = null, g(), r2(null))
            }, E = (w = eu).state, I = w.getPlaceLauncherBaseUrl, S = w.triggerEvent, P = w.logToConsole, x = w.showDialog, A = w.closeDialog, C = w.showLaunchFailureDialog, T = w.openProtocolUrl, es = {
                getConfig: function() {
                    return {
                        placeLauncherUrl: I(),
                        robloxLocale: E.robloxLocale,
                        gameLocale: E.gameLocale,
                        isDuarAutoOptInEnabled: !!E.isDuarAutoOptInEnabled,
                        isDuarOptOutDisabled: !!E.isDuarOptOutDisabled
                    }
                },
                getBrowserTrackerId: fl,
                isAuthenticated: fa.isAuthenticated,
                getUserId: fa.userId,
                onEvent: function(e, t) {
                    "startClientAttempted" === e && hf("GameLaunch", {
                        outcome: "attempted"
                    }), S(e, t)
                },
                installState: {
                    get: function() {
                        return E.isInstalling
                    },
                    set: function(e) {
                        E.isInstalling = e
                    }
                },
                onLaunchStarted: x,
                onLaunchSucceeded: function() {
                    hf("GameLaunch", {
                        outcome: "succeeded"
                    }), A()
                },
                onLaunchFailed: function(e) {
                    hf("GameLaunch", {
                        outcome: "failed"
                    }), console.error(e), C()
                },
                openProtocolUrl: function(e) {
                    P("launchProtocolUrl: ".concat(JSON.stringify({
                        url: e
                    }))), T(e)
                }
            }).installState) ? ec : (k = !1, {
                get: function() {
                    return k
                },
                set: function(e) {
                    k = e
                }
            }), eh = null != (ed = es.openProtocolUrl) ? ed : function(e) {
                null == (t = document.querySelector("iframe#gamelaunch")) || t.remove();
                var t, n = document.createElement("iframe");
                n.id = "gamelaunch", n.className = "hidden", n.src = e, document.body.appendChild(n), window.dispatchEvent(new Event("ProtocolLaunchStartSelenium"))
            }, ep = function(e) {
                return {
                    launchMethod: "Protocol",
                    params: e
                }
            }, em = function(e, t) {
                var n = t.hasDialog,
                    r = t.joinAttempt;
                return eZ(function() {
                    var t, i, o, a, l, u;
                    return eJ(this, function(s) {
                        switch (s.label) {
                            case 0:
                                i = io((t = ih(e.launchMode)) ? "studio" : "startGame"), o = eZ(function() {
                                    var n, r, i;
                                    return eJ(this, function(o) {
                                        switch (o.label) {
                                            case 0:
                                                if (n = eZ(function() {
                                                        return eJ(this, function(e) {
                                                            switch (e.label) {
                                                                case 0:
                                                                    return [4, e3.fetch(rh(e2().matchmakingApi, "/v1/client-status"), {
                                                                        method: "POST",
                                                                        credentials: "include",
                                                                        headers: {
                                                                            "content-type": "application/json"
                                                                        },
                                                                        body: rf({
                                                                            status: "Unknown"
                                                                        }).value
                                                                    })];
                                                                case 1:
                                                                    return e.sent().getOrThrow(), [2]
                                                            }
                                                        })
                                                    })(), !(es.isAuthenticated() && !t)) return [3, 2];
                                                return [4, Promise.all([ry(), n])];
                                            case 1:
                                                return r = tW.apply(void 0, [o.sent(), 1])[0], [3, 4];
                                            case 2:
                                                return [4, n];
                                            case 3:
                                                o.sent(), o.label = 4;
                                            case 4:
                                                return i = t ? {
                                                    userId: es.isAuthenticated() ? es.getUserId() : null,
                                                    browser: tq()
                                                } : void 0, eh(iv(e, r, i)), [2]
                                        }
                                    })
                                })(), !t && es.isAuthenticated() && (a = ic(e0({
                                    launchType: "startGame",
                                    generation: i
                                }, r)), "string" == typeof(l = e.otherParams.browsertrackerid) && "" !== l && il(e0({
                                    generation: i,
                                    launched: o,
                                    hasDialog: n,
                                    predictionAtClick: a
                                }, null == r.joinAttemptId ? {} : {
                                    joinAttemptId: r.joinAttemptId
                                }))), s.label = 1;
                            case 1:
                                return s.trys.push([1, 3, , 4]), [4, o];
                            case 2:
                                return s.sent(), es.onLaunchSucceeded(), es.onEvent("startClientSucceeded", ep(e)), ef.get() && (es.onEvent("successfulInstall", ep(e)), ef.set(!1)), [3, 4];
                            case 3:
                                return u = s.sent(), es.onLaunchFailed(u), [3, 4];
                            case 4:
                                return [2]
                        }
                    })
                })()
            }, ev = function(e) {
                var t = arguments.length > 1 && void 0 !== arguments[1] ? arguments[1] : "play",
                    n = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                    r = es.getConfig(),
                    i = ih(t),
                    o = tl(e0({}, e), {
                        protocolName: im(i ? "roblox-studio" : "roblox-player"),
                        launchMode: t,
                        launchTime: Date.now()
                    }),
                    a = o.otherParams;
                a.browsertrackerid = es.getBrowserTrackerId(), a.robloxLocale = r.robloxLocale, a.gameLocale = r.gameLocale, i || !r.isDuarAutoOptInEnabled || a.LaunchExp || (a.LaunchExp = r.isDuarOptOutDisabled ? "InApp" : "PreferInApp"), es.onEvent("startClientAttempted", ep(o));
                var l = em(o, {
                    hasDialog: !0,
                    joinAttempt: n
                });
                return es.onLaunchStarted(o, function() {
                    return em(o, {
                        hasDialog: !1,
                        joinAttempt: n
                    })
                }), l
            }, ey = function(e, t) {
                var n = function() {
                    var t = io("deepLink");
                    es.isAuthenticated() && ic({
                        launchType: "deepLink",
                        generation: t
                    }), eh(e)
                };
                es.onLaunchStarted(t, function() {
                    return n(), Promise.resolve()
                }), n()
            }, eg = function(e, t) {
                var n, r, i, o;
                return n = es.getConfig().placeLauncherUrl, r = e, i = es.getBrowserTrackerId(), o = t, "".concat(n, "?").concat(Object.entries(e0({
                    request: r,
                    browserTrackerId: i
                }, Object.fromEntries(Object.entries(o).filter(function(e) {
                    return void 0 !== tW(e, 2)[1]
                })))).map(function(e) {
                    var t = tW(e, 2),
                        n = t[0],
                        r = t[1];
                    return "".concat(encodeURIComponent(n), "=").concat(encodeURIComponent(null != r ? r : ""))
                }).join("&").replace(/%20/g, "+"))
            }, eb = function(e) {
                return null == es.onGuestLaunch || es.isAuthenticated() ? e() : (es.onGuestLaunch(), Promise.resolve())
            }, ew = function(e, t, n) {
                var r, i = null == (r = es.launchInApp) ? void 0 : r.call(es, e0(tl(e0({}, e), {
                    browserTrackerId: es.getBrowserTrackerId()
                }), "string" == typeof t.joinAttemptId ? {
                    joinAttemptId: t.joinAttemptId
                } : {}, "string" == typeof t.joinAttemptOrigin ? {
                    joinAttemptOrigin: t.joinAttemptOrigin
                } : {}));
                return null != i ? i : n()
            }, {
                joinMultiplayerGame: function(e, t, n) {
                    return eb(function() {
                        return ew({
                            requestType: "RequestGame",
                            placeId: String(e.placeId),
                            isPlayTogetherGame: !0 === e.isPlayTogetherGame
                        }, e, function() {
                            return ev({
                                otherParams: {
                                    placelauncherurl: eg("RequestGame", e)
                                },
                                placeId: e.placeId,
                                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                                launchData: e.launchData,
                                eventId: e.eventId,
                                getPlayOnWeb: t,
                                offersDownload: n
                            }, "play", iy(e))
                        })
                    })
                },
                followPlayerIntoGame: function(e) {
                    return eb(function() {
                        return ew({
                            requestType: "RequestFollowUser",
                            userId: String(e.userId)
                        }, e, function() {
                            return ev({
                                otherParams: {
                                    placelauncherurl: eg("RequestFollowUser", e)
                                }
                            }, "play", iy(e))
                        })
                    })
                },
                joinGameInstance: function(e, t, n) {
                    return eb(function() {
                        return ew({
                            requestType: "RequestGameJob",
                            placeId: String(e.placeId),
                            instanceId: e.gameId,
                            isPlayTogetherGame: !0 === e.isPlayTogetherGame
                        }, e, function() {
                            return ev({
                                otherParams: {
                                    placelauncherurl: eg("RequestGameJob", e)
                                },
                                placeId: e.placeId,
                                isPlayTogetherGame: !0 === e.isPlayTogetherGame,
                                getPlayOnWeb: t,
                                offersDownload: n
                            }, "play", iy(e))
                        })
                    })
                },
                joinPrivateGame: function(e, t, n) {
                    return ew(e0({
                        requestType: "RequestPrivateGame",
                        placeId: String(e.placeId)
                    }, null == e.accessCode ? {} : {
                        accessCode: e.accessCode
                    }, null == e.linkCode ? {} : {
                        linkCode: e.linkCode
                    }), e, function() {
                        return ev({
                            otherParams: {
                                placelauncherurl: eg("RequestPrivateGame", e)
                            },
                            placeId: e.placeId,
                            getPlayOnWeb: t,
                            offersDownload: n
                        }, "play", iy(e))
                    })
                },
                playTogetherGame: function(e) {
                    return eb(function() {
                        return ew({
                            requestType: "RequestGame",
                            placeId: String(e.placeId),
                            conversationId: String(e.conversationId)
                        }, e, function() {
                            return ev({
                                otherParams: {
                                    placelauncherurl: eg("RequestPlayTogetherGame", e)
                                },
                                placeId: e.placeId,
                                conversationId: e.conversationId
                            }, "play", iy(e))
                        })
                    })
                },
                openStudio: function() {
                    return ev({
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
                        o = e.instanceId,
                        a = e.annotationId;
                    return ev({
                        otherParams: tl(e0({
                            task: i ? "StartTeamTest" : "EditPlace",
                            placeId: t,
                            universeId: n
                        }, !i && o ? {
                            targetInstanceId: o
                        } : {}, !i && a ? {
                            annotationId: a
                        } : {}), {
                            avatar: "avatar"
                        }),
                        placeId: t
                    }, "edit")
                },
                tryAssetInStudio: function(e) {
                    return ev({
                        otherParams: {
                            assetid: e.assetId,
                            avatar: "avatar"
                        }
                    }, "asset")
                },
                openPluginInStudio: function(e) {
                    return ev({
                        otherParams: {
                            pluginid: e.pluginId,
                            avatar: "avatar"
                        }
                    }, "plugin")
                },
                startDeepLinkFlow: function(e) {
                    ey(e, {})
                },
                startGameWithDeepLinkUrl: function(e, t) {
                    ey(e, {
                        protocolName: im("roblox-player"),
                        launchMode: "play",
                        otherParams: {},
                        placeId: t
                    })
                },
                beginInstall: function(e) {
                    es.onEvent("beginInstall", ep(e)), ef.set(!0)
                },
                manualDownload: function() {
                    es.onEvent("manualDownload", ep({}))
                }
            });
            Object.assign(hE, {
                joinMultiplayerGame: hT.joinMultiplayerGame,
                followPlayerIntoGame: hT.followPlayerIntoGame,
                joinGameInstance: hT.joinGameInstance,
                joinPrivateGame: hT.joinPrivateGame,
                playTogetherGame: hT.playTogetherGame,
                openStudio: hT.openStudio,
                tryAssetInStudio: function(e) {
                    return hT.tryAssetInStudio({
                        assetId: e
                    })
                },
                openPluginInStudio: function(e) {
                    return hT.openPluginInStudio({
                        pluginId: e
                    })
                },
                editGameInStudio: function(e, t, n, r, i, o) {
                    return hT.editGameInStudio({
                        placeId: e,
                        universeId: t,
                        startTeamTest: r,
                        instanceId: i,
                        annotationId: o
                    })
                },
                startDeepLinkFlow: hT.startDeepLinkFlow,
                startGameWithDeepLinkUrl: hT.startGameWithDeepLinkUrl,
                manualDownload: hC,
                attachManualDownloadToLink: function() {
                    return eZ(function() {
                        return eJ(this, function(e) {
                            return eV()("body #GameLaunchManualInstallLink").click(function() {
                                return eZ(function() {
                                    return eJ(this, function(e) {
                                        switch (e.label) {
                                            case 0:
                                                return [4, hC()];
                                            case 1:
                                                return e.sent(), [2, !1]
                                        }
                                    })
                                })()
                            }), [2]
                        })
                    })()
                },
                startDownload: hA,
                setLocationHref: hx,
                showDialog: function(e, t) {
                    var n = hS(),
                        r = function() {
                            return lf().unmountComponentAtNode(n)
                        },
                        i = hI.includes(null == e ? void 0 : e.launchMode);
                    (0, d4.renderWithErrorBoundary)((0, iV.jsx)(fQ, {
                        namespaces: f0.P,
                        children: (0, iV.jsx)(e$.QueryClientProvider, {
                            client: d4.queryClient,
                            children: (0, iV.jsx)(fU, {
                                download: function() {
                                    return eZ(function() {
                                        var t, n, o, a;
                                        return eJ(this, function(l) {
                                            switch (l.label) {
                                                case 0:
                                                    if (e.placeId && null != (t = window.localStorage.getItem("ref_info"))) {
                                                        window.localStorage.removeItem("ref_info"), n = {};
                                                        try {
                                                            n = JSON.parse(atob(t))
                                                        } catch (e) {}
                                                        e.referredByPlayerId = n[e.placeId]
                                                    }
                                                    if (eV()(dG).trigger(dG.beginInstallEvent, {
                                                            launchMethod: "Protocol",
                                                            params: e
                                                        }), hE.isInstalling = !0, !i) return [3, 1];
                                                    return document.getElementById("downloadInstallerIFrame").src = "/download/studio", r(), [2, void 0];
                                                case 1:
                                                    var u, s, c;
                                                    return [4, (u = null == e || null == (o = e.otherParams) ? void 0 : o.placelauncherurl, s = null == e || null == (a = e.otherParams) ? void 0 : a.LaunchExp, c = null == e ? void 0 : e.referredByPlayerId, eZ(function() {
                                                        var e;
                                                        return eJ(this, function(t) {
                                                            switch (t.label) {
                                                                case 0:
                                                                    if (null == (e = ha(null != u ? u : "", s, c))) return hn("noLaunchContext"), [2, void 0];
                                                                    return [4, eZ(function() {
                                                                        var e;
                                                                        return eJ(this, function(t) {
                                                                            switch (t.label) {
                                                                                case 0:
                                                                                    return t.trys.push([0, 2, , 3]), [4, om().getAllValuesForLayer(f1)];
                                                                                case 1:
                                                                                    return e = t.sent(), om().logLayerExposure(f1), [2, !0 === e.IsGameJoinDeeplinkEnabled];
                                                                                case 2:
                                                                                    return t.sent(), [2, !1];
                                                                                case 3:
                                                                                    return [2]
                                                                            }
                                                                        })
                                                                    })()];
                                                                case 1:
                                                                    if (!t.sent()) return hn("ixpOff"), [2, void 0];
                                                                    return [2, e]
                                                            }
                                                        })
                                                    })())];
                                                case 2:
                                                    return [2, hA(l.sent())];
                                                case 3:
                                                    return [2]
                                            }
                                        })
                                    })()
                                },
                                launchGame: function() {
                                    return eZ(function() {
                                        return eJ(this, function(e) {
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
                                offersDownload: (null == e ? void 0 : e.offersDownload) === !0,
                                unmount: r
                            })
                        })
                    }), n)
                },
                showLaunchFailureDialog: hP
            }), eV()(document).ready(function() {
                dG.setGameLaunchInterface(hE);
                var e = eV()("#PlaceLauncherStatusPanel");
                hE.isJoinAttemptIdEnabled = !0, hE.robloxLocale = e.data("protocol-roblox-locale"), hE.gameLocale = e.data("protocol-game-locale"), hE.isDuarAutoOptInEnabled = e.data("is-duar-auto-opt-in-enabled"), hE.isDuarOptOutDisabled = e.data("is-duar-opt-out-disabled")
            }), Object.assign(window.Roblox, {
                AuthenticationChecker: dF,
                GameLauncher: dG,
                GameLaunchLogger: dJ,
                GamePlayEvents: dK,
                ProtocolHandlerClientInterface: hE,
                PlayButton: {
                    usePlayabilityStatus: tw,
                    PlayabilityStatuses: tu,
                    launchGame: iO,
                    launchLogin: iR,
                    shouldShowUnplayableButton: iM,
                    DefaultPlayButton: function(e) {
                        var t, n = e.placeId,
                            r = e.rootPlaceId,
                            i = e.universeId,
                            o = e.privateServerLinkCode,
                            a = e.gameInstanceId,
                            l = e.refetchPlayabilityStatus,
                            u = e.playabilityStatus,
                            s = e.demoModeAvailable,
                            c = e.privatePlaytestInfo,
                            d = e.creatorId,
                            f = e.hideButtonText,
                            h = e.eventProperties,
                            p = void 0 === h ? dk : h,
                            m = e.appsFlyerReferralProperties,
                            v = void 0 === m ? dk : m,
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
                            R = e.renderOverflowMenu,
                            N = cd(i, n, u === tu.PurchaseRequired || u === tu.FiatPurchaseRequired),
                            L = N.isLoading,
                            B = N.productInfo,
                            U = N.productDetails,
                            D = void 0 !== c && (c.isPlayable || void 0 !== iF(c.playabilityStatus)),
                            M = dC(),
                            j = M.wasmJoinId,
                            F = M.isLoading,
                            H = [{
                                isEnabled: D,
                                primaryStatuses: dO,
                                render: function() {
                                    return (0, iV.jsx)(c3, {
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
                                primaryStatuses: d_,
                                render: function() {
                                    return (0, iV.jsx)(cF, {
                                        universeId: i,
                                        placeId: n,
                                        rootPlaceId: r,
                                        privateServerLinkCode: o,
                                        gameInstanceId: a,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        hasShownCompleteIarcRating: O
                                    })
                                }
                            }, {
                                isEnabled: k === ow,
                                primaryStatuses: dR,
                                render: function() {
                                    return (0, iV.jsx)(cQ, {
                                        placeId: n,
                                        rootPlaceId: r,
                                        universeId: i,
                                        privateServerLinkCode: o,
                                        gameInstanceId: a,
                                        eventProperties: p,
                                        wasmJoinId: j,
                                        playOnWebVariant: ow,
                                        pageContext: C,
                                        hasShownCompleteIarcRating: O
                                    })
                                }
                            }],
                            G = !1;
                        switch (u) {
                            case void 0:
                                if (!y) {
                                    t = (0, iV.jsx)(a7, {
                                        buttonClassName: b
                                    });
                                    break
                                }
                                t = (0, iV.jsx)(dN, {
                                    universeId: i,
                                    placeId: n,
                                    rootPlaceId: r,
                                    privateServerLinkCode: o,
                                    gameInstanceId: a,
                                    status: tu.Playable,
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
                            case tu.GuestProhibited:
                            case tu.Playable:
                                var z = null == A ? void 0 : A[u];
                                if (void 0 !== z) {
                                    t = z;
                                    break
                                }
                                if (u === tu.Playable && "MagicButton" === k) {
                                    t = (0, iV.jsx)(dL, {
                                        universeId: i,
                                        placeId: n,
                                        rootPlaceId: r,
                                        privateServerLinkCode: o,
                                        gameInstanceId: a,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        disableLoadingState: y,
                                        skipPlayabilityFetch: g,
                                        buttonClassName: b,
                                        iconClassName: w,
                                        pageContext: C,
                                        hasShownCompleteIarcRating: O,
                                        wasmJoinId: j,
                                        renderOverflowMenu: R
                                    });
                                    break
                                }
                                if (u === tu.Playable && k === ob) {
                                    if (F && !y) {
                                        t = (0, iV.jsx)(a7, {
                                            buttonClassName: b
                                        }), G = !0;
                                        break
                                    }
                                    if (j) {
                                        t = (0, iV.jsx)(cQ, {
                                            placeId: n,
                                            rootPlaceId: r,
                                            universeId: i,
                                            privateServerLinkCode: o,
                                            gameInstanceId: a,
                                            eventProperties: p,
                                            wasmJoinId: j,
                                            playOnWebVariant: ob,
                                            pageContext: C,
                                            hasShownCompleteIarcRating: O
                                        });
                                        break
                                    }
                                }
                                t = (0, iV.jsx)(dN, {
                                    universeId: i,
                                    placeId: n,
                                    rootPlaceId: r,
                                    privateServerLinkCode: o,
                                    gameInstanceId: a,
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
                            case tu.ContextualPlayabilityUnverifiedSeventeenPlusUser:
                            case tu.ContextualPlayabilityAgeCheckRequired:
                                e8(tp.ActionNeeded), t = (0, iV.jsx)(dT, {
                                    universeId: i,
                                    buttonClassName: b,
                                    playabilityStatus: u,
                                    pageContext: C
                                });
                                break;
                            case tu.PurchaseRequired:
                            case tu.FiatPurchaseRequired:
                                var W = u === tu.FiatPurchaseRequired ? !!(null == U ? void 0 : U.fiatPurchaseData) : !!(null == B ? void 0 : B.isForSale);
                                if (!L && !W) {
                                    e8(tp.Unplayable), t = (0, iV.jsx)(c6, {
                                        hideButtonText: f,
                                        buttonClassName: b,
                                        iconClassName: I
                                    });
                                    break
                                }
                                t = (0, iV.jsx)(cj, {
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
                                }), G = L;
                                break;
                            case tu.FiatPurchaseDeviceRestricted:
                            case tu.ContextualPlayabilityRegionalAvailability:
                                e8(tp.Unplayable), t = (0, iV.jsx)(c6, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case tu.ContextualPlayabilityAgeRecommendationParentalControls:
                                if (x) {
                                    e8(tp.ActionNeeded), t = (0, iV.jsx)(cc, {
                                        universeId: i,
                                        buttonClassName: b,
                                        placeId: n,
                                        rootPlaceId: r,
                                        privateServerLinkCode: o,
                                        gameInstanceId: a,
                                        eventProperties: p,
                                        appsFlyerReferralProperties: v,
                                        pageContext: C,
                                        hasShownCompleteIarcRating: O
                                    });
                                    break
                                }
                                e8(tp.Unplayable), t = (0, iV.jsx)(c6, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case tu.ContextualPlayabilityRequireParentApproval:
                                if (x) {
                                    e8(tp.ActionNeeded), t = (0, iV.jsx)(a8, {
                                        universeId: i,
                                        buttonClassName: b,
                                        pageContext: C
                                    });
                                    break
                                }
                                e8(tp.Unplayable), t = (0, iV.jsx)(c6, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                });
                                break;
                            case tu.UnplayableOtherReason:
                            case tu.GameUnapproved:
                            case tu.IncorrectConfiguration:
                            case tu.UniverseRootPlaceIsPrivate:
                            case tu.InsufficientPermissionFriendsOnly:
                            case tu.InsufficientPermissionGroupOnly:
                            case tu.InsufficientPermissionEditorsOnly:
                            case tu.InsufficientPermissionPlayTestersOnly:
                            case tu.DeviceRestricted:
                            case tu.UnderReview:
                            case tu.AccountRestricted:
                            case tu.TemporarilyUnavailable:
                            case tu.ComplianceBlocked:
                            case tu.ContextualPlayabilityRegionalCompliance:
                            case tu.ContextualPlayabilityAgeGated:
                            case tu.PlaceHasNoPublishedVersion:
                            case tu.ContextualPlayabilityUnrated:
                            case tu.ContextualPlayabilityGeneral:
                            case tu.ContextualPlayabilityAgeGatedByDescriptor:
                            case tu.ContextualPlayabilityExperienceBlockedParentalControls:
                            case tu.ContextualPlayabilityCoreGated:
                            case tu.ContextualPlayabilityPlaytestDisabled:
                            case tu.ContextualPlayabilityTrustedFriendRequired:
                            default:
                                e8(tp.Unplayable), t = (0, iV.jsx)(c6, {
                                    hideButtonText: f,
                                    buttonClassName: b,
                                    iconClassName: I
                                })
                        }
                        return (0, iV.jsx)(c5, {
                            primaryButton: t,
                            secondaryButton: c4(H, u),
                            isPrimaryButtonLoading: G
                        })
                    },
                    PlayButton: dN,
                    PurchaseButton: cj,
                    Error: function(e) {
                        var t = e.playabilityStatus,
                            n = e.errorClassName,
                            r = e.containerRef,
                            i = a5()(Object.hasOwn(tc, t) ? tc[t] : tc[tu.UnplayableOtherReason]);
                        return (0, iV.jsx)("span", {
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
                            o = e.contextualMessageClassName,
                            a = e.analyticsConfig,
                            l = a5(),
                            u = (0, eY.useRef)(null),
                            s = dB(l, {
                                playabilityStatus: t,
                                shouldShowVpcPlayButtonUpsells: n,
                                shouldShowNoticeAgreementIfPlayable: i,
                                unplayableDisplayText: r
                            });
                        return (dD(u, {
                            universeId: a.universeId,
                            playabilityStatus: t,
                            pageContext: a.pageContext,
                            attributionId: a.attributionId,
                            contextualMessage: null == s ? void 0 : s.message
                        }), s) ? (0, iV.jsx)("span", {
                            ref: u,
                            "data-testid": s.testId,
                            className: void 0 === o ? "contextual-message" : o,
                            children: s.message
                        }) : null
                    }
                }
            }), eV()(document).ready(function() {
                d3();
                var e = (0, eq.DeviceMeta)();
                (e.isUWPApp || e.isUniversalApp) && (dj.isJoinAttemptIdEnabled = !0, window.Roblox.AppHybridClientInterface = dj, dG.setGameLaunchInterface(dj)), dG.setGameLaunchLogger(dJ)
            })
        }()
}(), window.Roblox && window.Roblox.BundleDetector && window.Roblox.BundleDetector.bundleDetected(document.currentScript && document.currentScript.getAttribute("data-bundlename") || "GameLaunch");
//# sourceMappingURL=https://sourcemaps.rbxcdn.com/gameLaunch-68e88b625c88f135.js.map