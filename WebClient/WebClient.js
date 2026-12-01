var Tm = Object.defineProperty;
var Am = (ne, oe, d) => oe in ne ? Tm(ne, oe, {
    enumerable: !0,
    configurable: !0,
    writable: !0,
    value: d
}) : ne[oe] = d;
var vr = (ne, oe, d) => Am(ne, typeof oe != "symbol" ? oe + "" : oe, d);
var createWebClient = (() => {
    var ne = globalThis.document?.currentScript?.src;
    return async function(oe = {}) {
        var d = oe,
            je = !!globalThis.window,
            fe = !!globalThis.WorkerGlobalScope,
            br = globalThis.process?.versions?.node && globalThis.process?.type != "renderer",
            hr = !je && !br && !fe,
            E = fe && globalThis.name == "em-pthread",
            Ue = [],
            Pe = "./this.program",
            Ge = (e, r) => {
                throw r
            };
        fe && (ne = self.location.href);
        var Ve = "";

        function Xe(e) {
            return d.locateFile ? d.locateFile(e, Ve) : Ve + e
        }
        var dn, wr;
        if (je || fe) {
            try {
                Ve = new URL(".", ne).href
            } catch {}
            fe && (wr = e => {
                var r = new XMLHttpRequest;
                return r.open("GET", e, !1), r.responseType = "arraybuffer", r.send(null), new Uint8Array(r.response)
            }), dn = async e => {
                var r = await fetch(e, {
                    credentials: "same-origin"
                });
                if (r.ok) return r.arrayBuffer();
                throw new Error(r.status + " : " + r.url)
            }
        }
        var Ke = console.log.bind(console),
            K = console.error.bind(console),
            _n, xe, Ee = !1,
            Fe;

        function no(e, r) {
            e || De(r)
        }
        var Bm = e => e.startsWith("file://"),
            mn;
        if (E) {
            var yr = !1;
            self.onunhandledrejection = r => {
                throw r.reason || r
            };
            async function e(r) {
                try {
                    var n = r.data,
                        t = n.cmd;
                    if (t == 1) {
                        let a = [];
                        self.onmessage = i => a.push(i), mn = () => {
                            postMessage({
                                cmd: 3
                            });
                            for (let i of a) e(i);
                            self.onmessage = e
                        };
                        for (const i of n.handlers)(!d[i] || d[i].proxy) && (d[i] = (...o) => {
                            postMessage({
                                cmd: 9,
                                handler: i,
                                args: o
                            })
                        }, i == "print" && (Ke = d[i]), i == "printErr" && (K = d[i]));
                        Oe = n.wasmMemory, pn(), xe = n.wasmModule, hn(), eo(), mn()
                    } else if (t == 2) {
                        _o(n.pthread_ptr), sn(n.pthread_ptr, 0, 0, 1, 0, 0), U.threadInitTLS(), Fr(n.pthread_ptr), yr || (Fi(), yr = !0);
                        try {
                            await mo(n.start_routine, n.arg)
                        } catch (a) {
                            if (a != "unwind") throw a
                        }
                    } else t == 4 ? yr && nr() : t && (K(`worker: received unknown command ${t}`), K(n))
                } catch (a) {
                    throw xr && Ni(), a
                }
            }
            self.onmessage = e
        }
        var xr = !1;

        function pn() {
            var e = Oe.buffer;
            L = new Int8Array(e), te = new Int16Array(e), d.HEAPU8 = W = new Uint8Array(e), Te = new Uint16Array(e), d.HEAP32 = m = new Int32Array(e), d.HEAPU32 = p = new Uint32Array(e), ee = new Float32Array(e), N = new Float64Array(e), Z = new BigInt64Array(e), Mn = new BigUint64Array(e)
        }

        function to() {
            if (!E) {
                if (d.wasmMemory) Oe = d.wasmMemory;
                else {
                    var e = d.INITIAL_MEMORY || 4294967296;
                    Oe = new WebAssembly.Memory({
                        initial: e / 65536,
                        maximum: e / 65536,
                        shared: !0
                    })
                }
                pn()
            }
        }

        function ao() {
            var e = d.preRun;
            e && (typeof e == "function" && (e = [e]), Cr.push(...e)), uo(Cr)
        }
        async function gn() {
            xr = !0, !E && await pe.__wasm_call_ctors()
        }

        function Em() {}

        function De(e) {
            d.onAbort?.(e), e = `Aborted(${e})`, K(e), Ee = !0, e += ". Build with -sASSERTIONS for more info.", xr && Xi();
            var r = new WebAssembly.RuntimeError(e);
            throw r
        }
        var vn;

        function io() {
            return Xe("WebClient.wasm")
        }

        function oo(e) {
            if (wr) return wr(e);
            throw "both async and sync fetching of the wasm failed"
        }
        async function so(e) {
            if (!_n) try {
                var r = await dn(e);
                return new Uint8Array(r)
            } catch {}
            return oo(e)
        }
        async function co(e, r) {
            try {
                var n = await so(e),
                    t = await WebAssembly.instantiate(n, r);
                return t
            } catch (a) {
                K(`failed to asynchronously prepare wasm: ${a}`), De(a)
            }
        }
        async function lo(e, r, n) {
            if (!e) try {
                var t = fetch(r, {
                        credentials: "same-origin"
                    }),
                    a = await WebAssembly.instantiateStreaming(t, n);
                return a
            } catch (i) {
                K(`wasm streaming compile failed: ${i}`), K("falling back to ArrayBuffer instantiation")
            }
            return co(r, n)
        }

        function bn() {
            xm(), We.__instrumented || (We.__instrumented = !0, H.instrumentWasmImports(We));
            var e = {
                env: We,
                wasi_snapshot_preview1: We
            };
            return e
        }
        async function hn() {
            function e(s, c) {
                return pe = s.exports, pe = H.instrumentWasmExports(pe), pe = Cm(pe), po(pe._emscripten_tls_init), ym(pe), xe = c, pe
            }

            function r(s) {
                return e(s.instance, s.module)
            }
            var n = bn(),
                t = d.instantiateWasm;
            if (t) return new Promise(s => {
                t(n, (c, l) => s(e(c, l)))
            });
            if (E) {
                var a = new WebAssembly.Instance(xe, bn());
                return e(a, xe)
            }
            vn ?? (vn = io());
            var i = await lo(_n, vn, n),
                o = r(i);
            return o
        }
        class wn {
            constructor(r) {
                vr(this, "name", "ExitStatus");
                this.message = `Program terminated with exit(${r})`, this.status = r
            }
        }
        var yn = e => {
                e.terminate(), e.onmessage = r => {}
            },
            xn = e => {
                var r = U.pthreads[e];
                U.returnWorkerToPool(r)
            },
            uo = e => {
                for (; e.length > 0;) e.shift()(d)
            },
            Cr = [],
            fo = e => Cr.push(e),
            Cn = e => {
                var r = U.getNewWorker();
                if (!r) return 6;
                U.pthreads[e.pthread_ptr] = r, r.pthread_ptr = e.pthread_ptr;
                var n = {
                    cmd: 2,
                    start_routine: e.startRoutine,
                    arg: e.arg,
                    pthread_ptr: e.pthread_ptr
                };
                return r.postMessage(n, e.transferList), 0
            },
            Ne = 0,
            Sr = () => Ne > 0,
            Ye = () => Qi(),
            Qe = e => Ki(e),
            Ze = e => Yi(e),
            N, Z, M = (e, r, n, ...t) => {
                var a = 8 * t.length * 2,
                    i = Ye(),
                    o = Ze(a),
                    s = o >>> 3;
                for (var c of t) typeof c == "bigint" ? (Z[s++ >>> 0] = 1n, Z[s++ >>> 0] = c) : (Z[s++ >>> 0] = 0n, N[s++ >>> 0] = c);
                var l = Hi(e, r, a, o, n);
                return Qe(i), l
            };

        function kr(e) {
            if (E) return M(0, 0, 1, e);
            Fe = e, Sr() || (U.terminateAllThreads(), Ee = !0), Ge(e, new wn(e))
        }

        function Sn(e) {
            if (E) return M(1, 0, 0, e);
            Tr(e)
        }
        var kn = (e, r) => {
                if (Fe = e, E) throw Sn(e), "unwind";
                kr(e)
            },
            Tr = kn,
            Tn = !Atomics.waitAsync || globalThis.navigator?.userAgent && Number((navigator.userAgent.match(/Chrom(e|ium)\/([0-9]+)\./) || [])[2]) < 91,
            m, U = {
                unusedWorkers: [],
                tlsInitFunctions: [],
                pthreads: {},
                init() {
                    E || U.initMainThread()
                },
                initMainThread() {
                    for (var e = 8; e--;) U.allocateUnusedWorker();
                    fo(async () => {
                        var r = U.loadWasmModuleToAllWorkers()
                    })
                },
                terminateAllThreads: () => {
                    for (var e of Object.values(U.pthreads)) yn(e);
                    for (var e of U.unusedWorkers) yn(e);
                    U.unusedWorkers = [], U.pthreads = {}
                },
                clearMailboxAwait: e => {
                    Tn || Atomics.notify(m, e >>> 2)
                },
                terminateRuntime: () => {
                    U.terminateAllThreads();
                    var e = he();
                    Vi(0, 0, 0, 1), U.clearMailboxAwait(e)
                },
                returnWorkerToPool: e => {
                    var r = e.pthread_ptr;
                    delete U.pthreads[r], e.pthread_ptr = 0, U.clearMailboxAwait(r), Promise.resolve(zi(r)).then(() => {
                        U.unusedWorkers.push(e)
                    }).catch(rr)
                },
                threadInitTLS() {
                    U.tlsInitFunctions.forEach(e => e())
                },
                loadWasmModuleToWorker: e => new Promise(r => {
                    e.onmessage = i => {
                        var o = i.data,
                            s = o.cmd;
                        if (o.targetThread && o.targetThread != he()) {
                            var c = U.pthreads[o.targetThread];
                            c?.postMessage(o);
                            return
                        }
                        if (o === "setimmediate" || o === "_si") {
                            e.postMessage(o);
                            return
                        }
                        switch (s) {
                            case 4:
                                nr();
                                break;
                            case 5:
                                Cn(o);
                                break;
                            case 6:
                                ge(() => xn(o.thread));
                                break;
                            case 3:
                                r(e);
                                break;
                            case 9:
                                d[o.handler](...o.args);
                                break;
                            default:
                                s && K(`worker sent an unknown command ${s}`)
                        }
                    }, e.onerror = i => {
                        var o = "worker sent an error!";
                        throw K(`${o} ${i.filename}:${i.lineno}: ${i.message}`), i
                    };
                    var n = [],
                        t = ["onAbort", "print"];
                    for (var a of t) d.propertyIsEnumerable(a) && n.push(a);
                    e.postMessage({
                        cmd: 1,
                        handlers: n,
                        wasmMemory: Oe,
                        wasmModule: xe
                    })
                }),
                async loadWasmModuleToAllWorkers() {
                    if (E) return;
                    let e = Promise.all(U.unusedWorkers.map(U.loadWasmModuleToWorker));
                    d.pthreadPoolReady = e
                },
                allocateUnusedWorker() {
                    var e, r = ne;
                    return d.mainScriptUrlOrBlob && (r = d.mainScriptUrlOrBlob, typeof r != "string" && (r = URL.createObjectURL(r))), e = new Worker(r, {
                        name: "em-pthread"
                    }), U.unusedWorkers.push(e), e
                },
                getNewWorker() {
                    if (U.unusedWorkers.length == 0) {
                        var e = U.allocateUnusedWorker();
                        U.loadWasmModuleToWorker(e)
                    }
                    return U.unusedWorkers.pop()
                }
            },
            p;

        function _o(e) {
            var r = p[e + 48 >>> 2 >>> 0],
                n = p[e + 52 >>> 2 >>> 0],
                t = r - n;
            Oi(r, t), Qe(r)
        }
        var Ar = [],
            $ = e => {
                var r = Ar[e];
                return r || (Ar[e] = r = Zi.get(e), H.isAsyncExport(r) && (Ar[e] = r = H.makeAsyncFunction(r))), r
            },
            mo = async (e, r) => {
                Ne = 0;
                var n = WebAssembly.promising($(e))(r);

                function t(a) {
                    if (Sr()) {
                        Fe = a;
                        return
                    }
                    cn(a)
                }
                n = await n, t(n)
            }, po = e => U.tlsInitFunctions.push(e), Oe, go = 9007199254740992, vo = -9007199254740992, Q = e => e < vo || e > go ? NaN : Number(e), An = globalThis.TextDecoder && new TextDecoder, Bn = (e, r, n, t) => {
                var a = r + n;
                if (t) return a;
                for (; e[r] && !(r >= a);) ++r;
                return r
            }, bo = (e, r = 0, n, t) => {
                r >>>= 0;
                var a = Bn(e, r, n, t);
                if (a - r > 16 && e.buffer && An) return An.decode(e.buffer instanceof ArrayBuffer ? e.subarray(r, a) : e.slice(r, a));
                for (var i = ""; r < a;) {
                    var o = e[r++];
                    if (!(o & 128)) {
                        i += String.fromCharCode(o);
                        continue
                    }
                    var s = e[r++] & 63;
                    if ((o & 224) == 192) {
                        i += String.fromCharCode((o & 31) << 6 | s);
                        continue
                    }
                    var c = e[r++] & 63;
                    if ((o & 240) == 224 ? o = (o & 15) << 12 | s << 6 | c : o = (o & 7) << 18 | s << 12 | c << 6 | e[r++] & 63, o < 65536) i += String.fromCharCode(o);
                    else {
                        var l = o - 65536;
                        i += String.fromCharCode(55296 | l >> 10, 56320 | l & 1023)
                    }
                }
                return i
            }, W, S = (e, r, n) => (e >>>= 0, e ? bo(W, e, r, n) : "");

        function ho(e, r, n, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, De(`Assertion failed: ${S(e)}, at: ` + [r ? S(r) : "unknown filename", n, t ? S(t) : "unknown function"])
        }

        function wo(e, r) {
            return e >>>= 0, $(e)(r)
        }

        function En(e, r, n, t) {
            return E ? M(2, 0, 1, e, r, n, t) : Fn(e, r, n, t)
        }
        var yo = () => !!globalThis.SharedArrayBuffer;

        function Fn(e, r, n, t) {
            if (e >>>= 0, r >>>= 0, n >>>= 0, t >>>= 0, !yo()) return 6;
            var a = [],
                i = 0;
            if (E && (!a.length || i)) return En(e, r, n, t);
            if (i) return i;
            var o = {
                startRoutine: n,
                pthread_ptr: e,
                arg: t,
                transferList: a
            };
            return E ? (o.cmd = 5, postMessage(o, a), 0) : Cn(o)
        }

        function Dn() {
            return E ? M(3, 0, 1) : 0
        }

        function On() {
            return E ? M(4, 0, 1) : 0
        }

        function In() {
            return E ? M(5, 0, 1) : 0
        }

        function Rn() {
            return E ? M(6, 0, 1) : 0
        }
        var xo = () => De(""),
            se = e => {
                e >>>= 0;
                for (var r = "";;) {
                    var n = W[e++ >>> 0];
                    if (!n) return r;
                    r += String.fromCharCode(n)
                }
            },
            Ie = {},
            Re = {},
            er = {};
        class Co extends Error {
            constructor(r) {
                super(r), this.name = "BindingError"
            }
        }
        var ce = e => {
            throw new Co(e)
        };

        function So(e, r, n = {}) {
            var t = r.name;
            if (e || ce(`type "${t}" must have a positive integer typeid pointer`), Re.hasOwnProperty(e)) {
                if (n.ignoreDuplicateRegistrations) return;
                ce(`Cannot register type '${t}' twice`)
            }
            if (Re[e] = r, delete er[e], Ie.hasOwnProperty(e)) {
                var a = Ie[e];
                delete Ie[e], a.forEach(i => i())
            }
        }

        function de(e, r, n = {}) {
            return So(e, r, n)
        }
        var L, te, Te, Mn, Ln = (e, r, n) => {
                switch (r) {
                    case 1:
                        return n ? t => L[t >>> 0] : t => W[t >>> 0];
                    case 2:
                        return n ? t => te[t >>> 1 >>> 0] : t => Te[t >>> 1 >>> 0];
                    case 4:
                        return n ? t => m[t >>> 2 >>> 0] : t => p[t >>> 2 >>> 0];
                    case 8:
                        return n ? t => Z[t >>> 3 >>> 0] : t => Mn[t >>> 3 >>> 0];
                    default:
                        throw new TypeError(`invalid integer width (${r}): ${e}`)
                }
            },
            ko = function(e, r, n, t, a) {
                e >>>= 0, r >>>= 0, n >>>= 0, r = se(r);
                const i = t === 0n;
                let o = s => s;
                if (i) {
                    const s = n * 8;
                    o = c => BigInt.asUintN(s, c), a = o(a)
                }
                de(e, {
                    name: r,
                    fromWireType: o,
                    toWireType: (s, c) => (typeof c == "number" && (c = BigInt(c)), c),
                    readValueFromPointer: Ln(r, n, !i),
                    destructorFunction: null
                })
            };

        function To(e, r, n, t) {
            e >>>= 0, r >>>= 0, r = se(r), de(e, {
                name: r,
                fromWireType: function(a) {
                    return !!a
                },
                toWireType: function(a, i) {
                    return i ? n : t
                },
                readValueFromPointer: function(a) {
                    return this.fromWireType(W[a >>> 0])
                },
                destructorFunction: null
            })
        }
        var Wn = [],
            Ae = [0, 1, , 1, null, 1, !0, 1, !1, 1],
            jn = [];

        function Ao(e) {
            if (e >>>= 0, e > 9 && --Ae[e + 1] === 0) {
                var r = Ae[e];
                Ae[e] = void 0;
                var n = jn[e];
                n && (jn[e] = void 0, n(r)), Wn.push(e)
            }
        }
        var Un = {
            toValue: e => (e || ce(`Cannot use deleted val. handle = ${e}`), Ae[e]),
            toHandle: e => {
                switch (e) {
                    case void 0:
                        return 2;
                    case null:
                        return 4;
                    case !0:
                        return 6;
                    case !1:
                        return 8;
                    default: {
                        const r = Wn.pop() || Ae.length;
                        return Ae[r] = e, Ae[r + 1] = 1, r
                    }
                }
            }
        };

        function Br(e) {
            return this.fromWireType(p[e >>> 2 >>> 0])
        }
        var Bo = {
            name: "emscripten::val",
            fromWireType: e => {
                var r = Un.toValue(e);
                return Ao(e), r
            },
            toWireType: (e, r) => Un.toHandle(r),
            readValueFromPointer: Br,
            destructorFunction: null
        };

        function Eo(e) {
            return e >>>= 0, de(e, Bo)
        }
        var ee, Fo = (e, r) => {
                switch (r) {
                    case 4:
                        return function(n) {
                            return this.fromWireType(ee[n >>> 2 >>> 0])
                        };
                    case 8:
                        return function(n) {
                            return this.fromWireType(N[n >>> 3 >>> 0])
                        };
                    default:
                        throw new TypeError(`invalid float width (${r}): ${e}`)
                }
            },
            Do = function(e, r, n) {
                e >>>= 0, r >>>= 0, n >>>= 0, r = se(r), de(e, {
                    name: r,
                    fromWireType: t => t,
                    toWireType: (t, a) => a,
                    readValueFromPointer: Fo(r, n),
                    destructorFunction: null
                })
            },
            Oo = (e, r) => Object.defineProperty(r, "name", {
                value: e
            }),
            Io = e => {
                for (; e.length;) {
                    var r = e.pop(),
                        n = e.pop();
                    n(r)
                }
            };

        function Ro(e) {
            for (var r = 1; r < e.length; ++r)
                if (e[r] !== null && e[r].destructorFunction === void 0) return !0;
            return !1
        }

        function Mo(e, r, n, t, a, i) {
            var o = r.length;
            o < 2 && ce("argTypes array size mismatch! Must at least get return value and receiver (this) types!");
            var s = r[1] !== null && n !== null,
                c = Ro(r),
                l = !r[0].isVoid,
                f = o - 2,
                _ = new Array(f),
                h = [],
                T = [],
                x = function(...D) {
                    T.length = 0;
                    var b;
                    h.length = s ? 2 : 1, h[0] = a, s && (b = r[1].toWireType(T, this), h[1] = b);
                    for (var O = 0; O < f; ++O) _[O] = r[O + 2].toWireType(T, D[O]), h.push(_[O]);
                    var A = t(...h);

                    function I(z) {
                        if (c) Io(T);
                        else
                            for (var P = s ? 1 : 2; P < r.length; P++) {
                                var R = P === 1 ? b : _[P - 2];
                                r[P].destructorFunction !== null && r[P].destructorFunction(R)
                            }
                        if (l) return r[0].fromWireType(z)
                    }
                    return i ? A.then(I) : I(A)
                };
            return Oo(e, x)
        }
        var Lo = (e, r, n) => {
                if (e[r].overloadTable === void 0) {
                    var t = e[r];
                    e[r] = function(...a) {
                        return e[r].overloadTable.hasOwnProperty(a.length) || ce(`Function '${n}' called with an invalid number of arguments (${a.length}) - expects one of (${e[r].overloadTable})!`), e[r].overloadTable[a.length].apply(this, a)
                    }, e[r].overloadTable = [], e[r].overloadTable[t.argCount] = t
                }
            },
            Wo = (e, r, n) => {
                d.hasOwnProperty(e) ? ((n === void 0 || d[e].overloadTable !== void 0 && d[e].overloadTable[n] !== void 0) && ce(`Cannot register public name '${e}' twice`), Lo(d, e, e), d[e].overloadTable.hasOwnProperty(n) && ce(`Cannot register multiple overloads of a function with the same number of arguments (${n})!`), d[e].overloadTable[n] = r) : (d[e] = r, d[e].argCount = n)
            },
            jo = (e, r) => {
                for (var n = [], t = 0; t < e; t++) n.push(p[r + t * 4 >>> 2 >>> 0]);
                return n
            };
        class Uo extends Error {
            constructor(r) {
                super(r), this.name = "InternalError"
            }
        }
        var Pn = e => {
                throw new Uo(e)
            },
            Po = (e, r, n) => {
                d.hasOwnProperty(e) || Pn("Replacing nonexistent public symbol"), d[e].overloadTable !== void 0 && n !== void 0 ? d[e].overloadTable[n] = r : (d[e] = r, d[e].argCount = n)
            },
            Go = (e, r, n = [], t = !1) => {
                var a = $(r);
                t && (a = WebAssembly.promising(a));
                var i = a(...n);

                function o(s) {
                    return e[0] == "p" ? s >>> 0 : s
                }
                return t ? i.then(o) : o(i)
            },
            Vo = (e, r, n = !1) => (...t) => Go(e, r, t, n),
            No = (e, r, n = !1) => {
                e = se(e);

                function t() {
                    if (e.includes("p")) return Vo(e, r, n);
                    var i = $(r);
                    return n && (i = WebAssembly.promising(i)), i
                }
                var a = t();
                return typeof a != "function" && ce(`unknown function pointer with signature ${e}: ${r}`), a
            };
        class Jo extends Error {}
        var Ho = e => {
                var r = Ei(e),
                    n = se(r);
                return q(r), n
            },
            zo = (e, r) => {
                var n = [],
                    t = {};

                function a(i) {
                    if (!t[i] && !Re[i]) {
                        if (er[i]) {
                            er[i].forEach(a);
                            return
                        }
                        n.push(i), t[i] = !0
                    }
                }
                throw r.forEach(a), new Jo(`${e}: ` + n.map(Ho).join([", "]))
            },
            $o = (e, r, n) => {
                e.forEach(s => er[s] = r);

                function t(s) {
                    var c = n(s);
                    c.length !== e.length && Pn("Mismatched type converter count");
                    for (var l = 0; l < e.length; ++l) de(e[l], c[l])
                }
                var a = new Array(r.length),
                    i = [],
                    o = 0;
                for (let [s, c] of r.entries()) Re.hasOwnProperty(c) ? a[s] = Re[c] : (i.push(c), Ie.hasOwnProperty(c) || (Ie[c] = []), Ie[c].push(() => {
                    a[s] = Re[c], ++o, o === i.length && t(a)
                }));
                i.length === 0 && t(a)
            },
            qo = e => {
                e = e.trim();
                const r = e.indexOf("(");
                return r === -1 ? e : e.slice(0, r)
            };

        function Xo(e, r, n, t, a, i, o, s) {
            e >>>= 0, n >>>= 0, t >>>= 0, a >>>= 0, i >>>= 0;
            var c = jo(r, n);
            e = se(e), e = qo(e), a = No(t, a, o), Wo(e, function() {
                zo(`Cannot call ${e} due to unbound types`, c)
            }, r - 1), $o([], c, l => {
                var f = [l[0], null].concat(l.slice(1));
                return Po(e, Mo(e, f, null, a, i, o), r - 1), []
            })
        }
        var Ko = function(e, r, n, t, a) {
            e >>>= 0, r >>>= 0, n >>>= 0, r = se(r);
            const i = t === 0;
            let o = c => c;
            if (i) {
                var s = 32 - 8 * n;
                o = c => c << s >>> s, a = o(a)
            }
            de(e, {
                name: r,
                fromWireType: o,
                toWireType: (c, l) => l,
                readValueFromPointer: Ln(r, n, t !== 0),
                destructorFunction: null
            })
        };

        function Yo(e, r, n) {
            e >>>= 0, n >>>= 0;
            var t = [Int8Array, Uint8Array, Int16Array, Uint16Array, Int32Array, Uint32Array, Float32Array, Float64Array, BigInt64Array, BigUint64Array],
                a = t[r];

            function i(o) {
                var s = p[o >>> 2 >>> 0],
                    c = p[o + 4 >>> 2 >>> 0];
                return new a(L.buffer, c, s)
            }
            n = se(n), de(e, {
                name: n,
                fromWireType: i,
                readValueFromPointer: i
            }, {
                ignoreDuplicateRegistrations: !0
            })
        }
        var Qo = (e, r, n, t) => {
                if (n >>>= 0, !(t > 0)) return 0;
                for (var a = n, i = n + t - 1, o = 0; o < e.length; ++o) {
                    var s = e.codePointAt(o);
                    if (s <= 127) {
                        if (n >= i) break;
                        r[n++ >>> 0] = s
                    } else if (s <= 2047) {
                        if (n + 1 >= i) break;
                        r[n++ >>> 0] = 192 | s >> 6, r[n++ >>> 0] = 128 | s & 63
                    } else if (s <= 65535) {
                        if (n + 2 >= i) break;
                        r[n++ >>> 0] = 224 | s >> 12, r[n++ >>> 0] = 128 | s >> 6 & 63, r[n++ >>> 0] = 128 | s & 63
                    } else {
                        if (n + 3 >= i) break;
                        r[n++ >>> 0] = 240 | s >> 18, r[n++ >>> 0] = 128 | s >> 12 & 63, r[n++ >>> 0] = 128 | s >> 6 & 63, r[n++ >>> 0] = 128 | s & 63, o++
                    }
                }
                return r[n >>> 0] = 0, n - a
            },
            G = (e, r, n) => Qo(e, W, r, n),
            re = e => {
                for (var r = 0, n = 0; n < e.length; ++n) {
                    var t = e.charCodeAt(n);
                    t <= 127 ? r++ : t <= 2047 ? r += 2 : t >= 55296 && t <= 57343 ? (r += 4, ++n) : r += 3
                }
                return r
            };

        function Zo(e, r) {
            e >>>= 0, r >>>= 0, r = se(r);
            var n = !0;
            de(e, {
                name: r,
                fromWireType(t) {
                    var a = p[t >>> 2 >>> 0],
                        i = t + 4,
                        o;
                    if (n) o = S(i, a, !0);
                    else {
                        o = "";
                        for (var s = 0; s < a; ++s) o += String.fromCharCode(W[i + s >>> 0])
                    }
                    return q(t), o
                },
                toWireType(t, a) {
                    a instanceof ArrayBuffer && (a = new Uint8Array(a));
                    var i, o = typeof a == "string";
                    o || ArrayBuffer.isView(a) && a.BYTES_PER_ELEMENT == 1 || ce("Cannot pass non-string to std::string"), n && o ? i = re(a) : i = a.length;
                    var s = J(4 + i + 1),
                        c = s + 4;
                    if (p[s >>> 2 >>> 0] = i, o)
                        if (n) G(a, c, i + 1);
                        else
                            for (var l = 0; l < i; ++l) {
                                var f = a.charCodeAt(l);
                                f > 255 && (q(s), ce("String has UTF-16 code units that do not fit in 8 bits")), W[c + l >>> 0] = f
                            } else W.set(a, c >>> 0);
                    return t !== null && t.push(q, s), s
                },
                readValueFromPointer: Br,
                destructorFunction(t) {
                    q(t)
                }
            })
        }
        var Gn = globalThis.TextDecoder ? new TextDecoder("utf-16le") : void 0,
            es = (e, r, n) => {
                var t = e >>> 1,
                    a = Bn(Te, t, r / 2, n);
                if (a - t > 16 && Gn) return Gn.decode(Te.slice(t, a));
                for (var i = "", o = t; o < a; ++o) {
                    var s = Te[o >>> 0];
                    i += String.fromCharCode(s)
                }
                return i
            },
            rs = (e, r, n = 2147483647) => {
                if (n < 2) return 0;
                n -= 2;
                for (var t = r, a = n < e.length * 2 ? n / 2 : e.length, i = 0; i < a; ++i) {
                    var o = e.charCodeAt(i);
                    te[r >>> 1 >>> 0] = o, r += 2
                }
                return te[r >>> 1 >>> 0] = 0, r - t
            },
            ns = e => e.length * 2,
            ts = (e, r, n) => {
                for (var t = "", a = e >>> 2, i = 0; !(i >= r / 4); i++) {
                    var o = p[a + i >>> 0];
                    if (!o && !n) break;
                    t += String.fromCodePoint(o)
                }
                return t
            },
            as = (e, r, n = 2147483647) => {
                if (r >>>= 0, n < 4) return 0;
                for (var t = r, a = t + n - 4, i = 0; i < e.length; ++i) {
                    var o = e.codePointAt(i);
                    if (o > 65535 && i++, m[r >>> 2 >>> 0] = o, r += 4, r + 4 > a) break
                }
                return m[r >>> 2 >>> 0] = 0, r - t
            },
            is = e => {
                for (var r = 0, n = 0; n < e.length; ++n) {
                    var t = e.codePointAt(n);
                    t > 65535 && n++, r += 4
                }
                return r
            };

        function os(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0, n = se(n);
            var t, a, i;
            r === 2 ? (t = es, a = rs, i = ns) : (t = ts, a = as, i = is), de(e, {
                name: n,
                fromWireType: o => {
                    var s = p[o >>> 2 >>> 0],
                        c = t(o + 4, s * r, !0);
                    return q(o), c
                },
                toWireType: (o, s) => {
                    typeof s != "string" && ce(`Cannot pass non-string to C++ string type ${n}`);
                    var c = i(s),
                        l = J(4 + c + r);
                    return p[l >>> 2 >>> 0] = c / r, a(s, l + 4, c + r), o !== null && o.push(q, l), l
                },
                readValueFromPointer: Br,
                destructorFunction(o) {
                    q(o)
                }
            })
        }
        var ss = function(e, r) {
            e >>>= 0, r >>>= 0, r = se(r), de(e, {
                isVoid: !0,
                name: r,
                fromWireType: () => {},
                toWireType: (n, t) => {}
            })
        };

        function cs(e, r, n) {
            r >>>= 0, n >>>= 0;
            var t = ae.xhrs.get(e).getAllResponseHeaders();
            return G(t, r, n) + 1
        }

        function ls(e) {
            return re(ae.xhrs.get(e).getAllResponseHeaders())
        }

        function us(e) {
            e >>>= 0;
            var r = !je;
            try {
                Atomics.wait(m, 0, 0, 0), r = !0
            } catch {}
            sn(e, !fe, 1, r, 262144, !1), U.threadInitTLS()
        }
        var Er = () => new Error().stack.toString(),
            fs = e => {
                var r = Er(),
                    n = r.split(`
`);
                r = "";
                var t = new RegExp("\\s*(.*?)@(.*?):([0-9]+):([0-9]+)"),
                    a = new RegExp("\\s*at (.*?) \\((.*):(.*):(.*)\\)");
                for (var i of n) {
                    var o = "",
                        s = "",
                        c = 0,
                        l = 0,
                        f = a.exec(i);
                    if (f?.length == 5) o = f[1], s = f[2], c = f[3], l = f[4];
                    else if (f = t.exec(i), f?.length >= 4) o = f[1], s = f[2], c = f[3], l = f[4] | 0;
                    else {
                        r += i + `
`;
                        continue
                    }
                    if (o == "_emscripten_log" || o == "_emscripten_get_callstack") {
                        r = "";
                        continue
                    }
                    e & 24 && (e & 64 && (s = s.substring(s.replace(/\\/g, "/").lastIndexOf("/") + 1)), r += `    at ${o} (${s}:${c}:${l})
`)
                }
                return r = r.replace(/\s+$/, ""), r
            };

        function ds(e, r) {
            r >>>= 0, r = S(r), e & 24 && (r = r.replace(/\s+$/, ""), r += (r.length > 0 ? `
` : "") + fs(e)), e & 1 ? e & 4 ? console.error(r) : e & 2 ? console.warn(r) : e & 512 ? console.info(r) : e & 256 ? console.debug(r) : console.log(r) : e & 6 ? K(r) : Ke(r)
        }
        var rr = e => {
                if (e instanceof wn || e == "unwind") return Fe;
                Ge(1, e)
            },
            Vn = () => {
                if (!Sr()) try {
                    if (E) {
                        he() && cn(Fe);
                        return
                    }
                    Tr(Fe)
                } catch (e) {
                    rr(e)
                }
            },
            ge = e => {
                if (!Ee) try {
                    return e()
                } catch (r) {
                    rr(r)
                } finally {
                    Vn()
                }
            };

        function Fr(e) {
            if (e >>>= 0, !Tn) {
                var r = Atomics.waitAsync(m, e >>> 2, e);
                r.value.then(nr);
                var n = e + 112;
                Atomics.store(m, n >>> 2, 1)
            }
        }
        var nr = () => {
            var e = he();
            e && ge(() => {
                Fr(e), $i()
            })
        };

        function _s(e, r) {
            if (e >>>= 0, r >>>= 0, e == r) setTimeout(nr);
            else if (E) postMessage({
                targetThread: e,
                cmd: 4
            });
            else {
                var n = U.pthreads[e];
                if (!n) return;
                n.postMessage({
                    cmd: 4
                })
            }
        }
        var Dr = [];

        function ms(e, r, n, t, a, i, o) {
            r >>>= 0, n >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, Dr.length = 0;
            for (var s = a >>> 3, c = a + t >>> 3; s < c;) {
                var l;
                Z[s++ >>> 0] ? l = Z[s++ >>> 0] : l = N[s++ >>> 0], Dr.push(l)
            }
            var f = r ? Gr[r] : U_[e];
            U.currentProxiedOperationCallerThread = n;
            var _ = f(...Dr);
            if (U.currentProxiedOperationCallerThread = 0, i) {
                _.then(h => Ji(i, o, h));
                return
            }
            return _
        }
        var ps = () => {
            Ne = 0
        };

        function gs(e) {
            e >>>= 0, E ? postMessage({
                cmd: 6,
                thread: e
            }) : xn(e)
        }

        function vs(e) {
            e >>>= 0
        }

        function bs(e, r) {
            e = Q(e), r >>>= 0;
            var n = new Date(e * 1e3);
            if (isNaN(n.getTime())) return 1;
            m[r >>> 2 >>> 0] = n.getUTCSeconds(), m[r + 4 >>> 2 >>> 0] = n.getUTCMinutes(), m[r + 8 >>> 2 >>> 0] = n.getUTCHours(), m[r + 12 >>> 2 >>> 0] = n.getUTCDate(), m[r + 16 >>> 2 >>> 0] = n.getUTCMonth(), m[r + 20 >>> 2 >>> 0] = n.getUTCFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = n.getUTCDay();
            var t = Date.UTC(n.getUTCFullYear(), 0, 1, 0, 0, 0, 0),
                a = (n.getTime() - t) / (1e3 * 60 * 60 * 24) | 0;
            return m[r + 28 >>> 2 >>> 0] = a, 0
        }
        var hs = e => e % 4 === 0 && (e % 100 !== 0 || e % 400 === 0),
            ws = [0, 31, 60, 91, 121, 152, 182, 213, 244, 274, 305, 335],
            ys = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334],
            Nn = e => {
                var r = hs(e.getFullYear()),
                    n = r ? ws : ys,
                    t = n[e.getMonth()] + e.getDate() - 1;
                return t
            };

        function xs(e, r) {
            e = Q(e), r >>>= 0;
            var n = new Date(e * 1e3);
            if (isNaN(n.getTime())) return 1;
            m[r >>> 2 >>> 0] = n.getSeconds(), m[r + 4 >>> 2 >>> 0] = n.getMinutes(), m[r + 8 >>> 2 >>> 0] = n.getHours(), m[r + 12 >>> 2 >>> 0] = n.getDate(), m[r + 16 >>> 2 >>> 0] = n.getMonth(), m[r + 20 >>> 2 >>> 0] = n.getFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = n.getDay();
            var t = Nn(n) | 0;
            m[r + 28 >>> 2 >>> 0] = t, m[r + 36 >>> 2 >>> 0] = -(n.getTimezoneOffset() * 60);
            var a = new Date(n.getFullYear(), 0, 1),
                i = new Date(n.getFullYear(), 6, 1).getTimezoneOffset(),
                o = a.getTimezoneOffset(),
                s = (i != o && n.getTimezoneOffset() == Math.min(o, i)) | 0;
            return m[r + 32 >>> 2 >>> 0] = s, 0
        }
        var Cs = function(e) {
                e >>>= 0;
                var r = (() => {
                    var n = new Date(m[e + 20 >>> 2 >>> 0] + 1900, m[e + 16 >>> 2 >>> 0], m[e + 12 >>> 2 >>> 0], m[e + 8 >>> 2 >>> 0], m[e + 4 >>> 2 >>> 0], m[e >>> 2 >>> 0], 0);
                    if (isNaN(n.getTime())) return -1;
                    var t = m[e + 32 >>> 2 >>> 0],
                        a = n.getTimezoneOffset(),
                        i = new Date(n.getFullYear(), 0, 1),
                        o = new Date(n.getFullYear(), 6, 1).getTimezoneOffset(),
                        s = i.getTimezoneOffset(),
                        c = Math.min(s, o);
                    if (t < 0) t = +(o != s && c == a);
                    else if (t > 0 != (c == a)) {
                        var l = Math.max(s, o),
                            f = t > 0 ? c : l;
                        if (n.setTime(n.getTime() + (f - a) * 6e4), isNaN(n.getTime())) return -1
                    }
                    m[e + 32 >>> 2 >>> 0] = t, m[e + 24 >>> 2 >>> 0] = n.getDay();
                    var _ = Nn(n) | 0;
                    return m[e + 28 >>> 2 >>> 0] = _, m[e >>> 2 >>> 0] = n.getSeconds(), m[e + 4 >>> 2 >>> 0] = n.getMinutes(), m[e + 8 >>> 2 >>> 0] = n.getHours(), m[e + 12 >>> 2 >>> 0] = n.getDate(), m[e + 16 >>> 2 >>> 0] = n.getMonth(), m[e + 20 >>> 2 >>> 0] = n.getYear(), n.getTime() / 1e3
                })();
                return BigInt(r)
            },
            Jn = {
                varargs: void 0,
                getStr(e) {
                    var r = S(e);
                    return r
                }
            };

        function Hn(e, r, n, t, a, i) {
            return E ? M(7, 0, 1, e, r, n, t, a, i) : (e >>>= 0, r >>>= 0, i = Q(i), isNaN(i) ? -22 : (Jn.doMsync(e, Jn.getStreamFromFD(a), r, t, i), 0))
        }
        var Ss = function(e, r, n, t) {
                e >>>= 0, r >>>= 0, n >>>= 0, t >>>= 0;
                var a = new Date().getFullYear(),
                    i = new Date(a, 0, 1),
                    o = new Date(a, 6, 1),
                    s = i.getTimezoneOffset(),
                    c = o.getTimezoneOffset(),
                    l = Math.max(s, c);
                p[e >>> 2 >>> 0] = l * 60, m[r >>> 2 >>> 0] = +(s != c);
                var f = T => {
                        var x = T >= 0 ? "-" : "+",
                            D = Math.abs(T),
                            b = String(Math.floor(D / 60)).padStart(2, "0"),
                            O = String(D % 60).padStart(2, "0");
                        return `UTC${x}${b}${O}`
                    },
                    _ = f(s),
                    h = f(c);
                c < s ? (G(_, n, 17), G(h, t, 17)) : (G(_, t, 17), G(h, n, 17))
            },
            Ce = {
                application: "RobloxWasmPlayer",
                "application.version": "1.0.0",
                "uname.sysname": "Web"
            };

        function ks(e) {
            delete Ce[S(e)]
        }
        var tr = () => performance.timeOrigin + performance.now(),
            zn = () => Date.now(),
            Ts = 1,
            As = e => e >= 0 && e <= 3;

        function Bs(e, r, n) {
            if (r = Q(r), n >>>= 0, !As(e)) return 28;
            var t;
            if (e === 0) t = zn();
            else if (Ts) t = tr();
            else return 52;
            var a = Math.round(t * 1e3 * 1e3);
            return Z[n >>> 3 >>> 0] = BigInt(a), 0
        }
        var Or = [],
            $n = (e, r) => {
                Or.length = 0;
                for (var n; n = W[e++ >>> 0];) {
                    var t = n != 105;
                    t &= n != 112, r += t && r % 8 ? 4 : 0, Or.push(n == 112 ? p[r >>> 2 >>> 0] : n == 106 ? Z[r >>> 3 >>> 0] : n == 105 ? m[r >>> 2 >>> 0] : N[r >>> 3 >>> 0]), r += t ? 8 : 4
                }
                return Or
            },
            qn = (e, r, n, t) => {
                var a = $n(r, n);
                return E ? M(0, e, t, ...a) : Gr[e](...a)
            };

        function Es(e, r, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, qn(e, r, n, 0)
        }
        var Xn = (e, r, n) => {
            var t = $n(r, n);
            return Gr[e](...t)
        };

        function Fs(e, r, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, Xn(e, r, n)
        }

        function Ds(e, r, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, Xn(e, r, n)
        }

        function Os(e, r, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, qn(e, r, n, 1)
        }
        var ve = () => {
                Ne += 1
            },
            _e = () => {
                Ne -= 1
            },
            Is = (e, r) => (ve(), setTimeout(() => {
                _e(), ge(e)
            }, r)),
            Ir = (e, r) => {
                if (F.timingMode = e, F.timingValue = r, !F.func) return 1;
                if (F.scheduler || ve(), e == 0) F.scheduler = function() {
                    var o = Math.max(0, F.tickStartTime + r - tr()) | 0;
                    setTimeout(F.runner, o)
                };
                else if (e == 1) F.scheduler = function() {
                    F.requestAnimationFrame(F.runner)
                };
                else {
                    if (!F.setImmediate)
                        if (globalThis.scheduler) F.setImmediate = scheduler.postTask.bind(scheduler);
                        else {
                            var n = [],
                                t = "setimmediate",
                                a = i => {
                                    i.data === t && (i.stopPropagation(), n.shift()())
                                };
                            addEventListener("message", a, !0), F.setImmediate = i => {
                                n.push(i), fe ? postMessage(t) : postMessage(t, "*")
                            }
                        } F.scheduler = function() {
                        F.setImmediate(F.runner)
                    }
                }
                return 0
            },
            Rs = (e, r, n, t, a) => {
                F.func = e, F.arg = t;
                var i = F.currentlyRunningMainloop;

                function o() {
                    return i < F.currentlyRunningMainloop ? (Vn(), !1) : !0
                }
                if (F.runner = function() {
                        if (!Ee) {
                            if (F.queue.length > 0) {
                                var c = Date.now(),
                                    l = F.queue.shift();
                                if (l.func(l.arg), F.remainingBlockers) {
                                    var f = F.remainingBlockers,
                                        _ = f % 1 == 0 ? f - 1 : Math.floor(f);
                                    l.counted ? F.remainingBlockers = _ : (_ = _ + .5, F.remainingBlockers = (8 * f + _) / 9)
                                }
                                if (F.updateStatus(), !o()) return;
                                setTimeout(F.runner, 0);
                                return
                            }
                            if (o()) {
                                if (F.currentFrameNumber = F.currentFrameNumber + 1 | 0, F.timingMode == 1 && F.timingValue > 1 && F.currentFrameNumber % F.timingValue != 0) {
                                    F.scheduler();
                                    return
                                } else F.timingMode == 0 && (F.tickStartTime = tr());
                                F.runIter(e), o() && F.scheduler()
                            }
                        }
                    }, a || (r > 0 ? Ir(0, 1e3 / r) : Ir(1, 1), F.scheduler()), n) throw "unwind"
            },
            F = {
                func: null,
                scheduler: null,
                currentlyRunningMainloop: 0,
                arg: 0,
                timingMode: 0,
                timingValue: 0,
                currentFrameNumber: 0,
                queue: [],
                preMainLoop: [],
                postMainLoop: [],
                pause() {
                    F.scheduler && (F.scheduler = null, F.currentlyRunningMainloop++, _e())
                },
                resume() {
                    F.currentlyRunningMainloop++;
                    var e = F.timingMode,
                        r = F.timingValue,
                        n = F.func;
                    F.func = null, Rs(n, 0, !1, F.arg, !0), Ir(e, r), F.scheduler()
                },
                updateStatus() {
                    if (d.setStatus) {
                        var e = d.statusMessage || "Please wait...",
                            r = F.remainingBlockers ?? 0,
                            n = F.expectedBlockers ?? 0;
                        r ? r < n ? d.setStatus("{message} ({expected - remaining}/{expected})") : d.setStatus(e) : d.setStatus("")
                    }
                },
                init() {},
                runIter(e) {
                    if (!Ee) {
                        for (var r of F.preMainLoop)
                            if (r() === !1) return;
                        ge(e);
                        for (var n of F.postMainLoop) n()
                    }
                },
                nextRAF: 0,
                fakeRequestAnimationFrame(e) {
                    var r = Date.now();
                    if (!F.nextRAF) F.nextRAF = r + 1e3 / 60;
                    else
                        for (; r + 2 >= F.nextRAF;) F.nextRAF += 1e3 / 60;
                    var n = Math.max(F.nextRAF - r, 0);
                    setTimeout(e, n)
                },
                requestAnimationFrame(e) {
                    globalThis.requestAnimationFrame ? requestAnimationFrame(e) : F.fakeRequestAnimationFrame(e)
                }
            },
            Ms = e => (ve(), F.requestAnimationFrame(() => {
                _e(), ge(e)
            })),
            Ls = function(e, r, n) {
                e >>>= 0, r >>>= 0;
                var t = () => $(e)(r);
                n >= 0 ? Is(t, n) : Ms(t)
            },
            Ws = () => {};

        function js(e) {
            e >>>= 0, console.error(S(e))
        }

        function Us(e) {
            e >>>= 0, console.log(S(e))
        }

        function Ps(e) {
            e >>>= 0, console.warn(S(e))
        }

        function Gs(e, r) {
            return e >>>= 0, r >>>= 0, K(S(e, r))
        }
        var Vs = [],
            Fm = e => Vs.push(e),
            C = {
                removeAllEventListeners() {
                    for (; C.eventHandlers.length;) C._removeHandler(C.eventHandlers.length - 1);
                    C.deferredCalls = []
                },
                inEventHandler: 0,
                deferredCalls: [],
                deferCall(e, r, n) {
                    function t(i, o) {
                        if (i.length != o.length) return !1;
                        for (var s = 0; s < i.length; s++)
                            if (i[s] != o[s]) return !1;
                        return !0
                    }
                    for (var a of C.deferredCalls)
                        if (a.targetFunction == e && t(a.argsList, n)) return;
                    C.deferredCalls.push({
                        targetFunction: e,
                        precedence: r,
                        argsList: n
                    }), C.deferredCalls.sort((i, o) => i.precedence - o.precedence)
                },
                removeDeferredCalls(e) {
                    C.deferredCalls = C.deferredCalls.filter(r => r.targetFunction != e)
                },
                canPerformEventHandlerRequests() {
                    return navigator.userActivation.isActive
                },
                runDeferredCalls() {
                    if (C.canPerformEventHandlerRequests()) {
                        var e = C.deferredCalls;
                        C.deferredCalls = [];
                        for (var r of e) r.targetFunction(...r.argsList)
                    }
                },
                eventHandlers: [],
                removeAllHandlersOnTarget: (e, r) => {
                    for (var n = 0; n < C.eventHandlers.length; ++n) C.eventHandlers[n].target == e && (!r || r == C.eventHandlers[n].eventTypeString) && C._removeHandler(n--)
                },
                _removeHandler(e) {
                    var r = C.eventHandlers[e];
                    r.target.removeEventListener(r.eventTypeString, r.eventListenerFunc, r.useCapture), C.eventHandlers.splice(e, 1)
                },
                registerOrRemoveHandler(e) {
                    if (!e.target) return -4;
                    if (e.callbackfunc) e.eventListenerFunc = function(n) {
                        ++C.inEventHandler, C.currentEventHandler = e, C.runDeferredCalls(), e.handlerFunc(n), C.runDeferredCalls(), --C.inEventHandler
                    }, e.target.addEventListener(e.eventTypeString, e.eventListenerFunc, e.useCapture), C.eventHandlers.push(e);
                    else
                        for (var r = 0; r < C.eventHandlers.length; ++r) C.eventHandlers[r].target == e.target && C.eventHandlers[r].eventTypeString == e.eventTypeString && C._removeHandler(r--);
                    return 0
                },
                removeSingleHandler(e) {
                    let r = !1;
                    for (let n = 0; n < C.eventHandlers.length; ++n) {
                        const t = C.eventHandlers[n];
                        t.target === e.target && t.eventTypeId === e.eventTypeId && t.callbackfunc === e.callbackfunc && t.userData === e.userData && (C._removeHandler(n--), r = !0)
                    }
                    return r ? 0 : -5
                },
                getTargetThreadForEventCallback(e) {
                    switch (e) {
                        case 1:
                            return 0;
                        case 2:
                            return U.currentProxiedOperationCallerThread;
                        default:
                            return e
                    }
                },
                getNodeNameForTarget(e) {
                    return e == window ? "#window" : e == screen ? "#screen" : e?.nodeName ?? ""
                },
                fullscreenEnabled() {
                    return document.fullscreenEnabled
                }
            },
            Rr = e => {
                if (e.requestPointerLock) e.requestPointerLock();
                else return document.body.requestPointerLock ? -3 : -1;
                return 0
            };

        function Kn() {
            return E ? M(8, 0, 1) : (C.removeDeferredCalls(Rr), document.exitPointerLock ? (document.exitPointerLock(), 0) : -1)
        }
        var Ns = () => {
            throw ve(), "unwind"
        };

        function Js(e) {
            if (ae.xhrs.has(e)) {
                var r = ae.xhrs.get(e);
                ae.xhrs.free(e), r.readyState > 0 && r.readyState < 4 && r.abort()
            }
        }
        var Hs = e => e > 2 ? S(e) : e,
            ar = [0, globalThis.document ?? 0, globalThis.window ?? 0],
            me = e => {
                e = Hs(e);
                var r = ar[e] || globalThis.document?.querySelector(e);
                return r
            },
            Me = me,
            Yn = (e, r, n) => {
                var t = Me(e);
                if (!t) return -4;
                if (!t.controlTransferredOffscreen) m[r >>> 2 >>> 0] = t.width, m[n >>> 2 >>> 0] = t.height;
                else return -4;
                return 0
            };

        function Qn(e, r, n) {
            return E ? M(9, 0, 1, e, r, n) : Yn(e, r, n)
        }

        function zs(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0;
            var t = Me(e);
            return t ? Yn(e, r, n) : Qn(e, r, n)
        }

        function Zn() {
            return E ? M(10, 0, 1) : devicePixelRatio
        }
        var Mr = e => ar.indexOf(e) < 0 ? e.getBoundingClientRect() : {
            left: 0,
            top: 0
        };

        function et(e, r, n) {
            if (E) return M(11, 0, 1, e, r, n);
            if (e >>>= 0, r >>>= 0, n >>>= 0, e = me(e), !e) return -4;
            var t = Mr(e);
            return N[r >>> 3 >>> 0] = t.width, N[n >>> 3 >>> 0] = t.height, 0
        }
        var rt = (e, r) => {
            N[e >>> 3 >>> 0] = r.timestamp;
            for (var n = 0; n < r.axes.length; ++n) N[e + n * 8 + 16 >>> 3 >>> 0] = r.axes[n];
            for (var n = 0; n < r.buttons.length; ++n) L[e + n + 1040 >>> 0] = r.buttons[n].pressed, N[e + n * 8 + 528 >>> 3 >>> 0] = r.buttons[n].value;
            L[e + 1104 >>> 0] = r.connected, m[e + 1108 >>> 2 >>> 0] = r.index, m[e + 8 >>> 2 >>> 0] = r.axes.length, m[e + 12 >>> 2 >>> 0] = r.buttons.length, G(r.id, e + 1112, 64), G(r.mapping, e + 1176, 64)
        };

        function nt(e, r) {
            return E ? M(12, 0, 1, e, r) : (r >>>= 0, e < 0 || e >= C.lastGamepadState.length ? -5 : C.lastGamepadState[e] ? (rt(r, C.lastGamepadState[e]), 0) : -7)
        }
        var $s = () => W.length;

        function qs() {
            return $s()
        }

        function tt() {
            return E ? M(13, 0, 1) : C.lastGamepadState.length
        }
        var at = e => {
            var r = ["hidden", "visible", "prerender", "unloaded"],
                n = r.indexOf(document.visibilityState);
            L[e >>> 0] = document.hidden, m[e + 4 >>> 2 >>> 0] = n
        };

        function it(e) {
            return E ? M(14, 0, 1, e) : (e >>>= 0, typeof document.visibilityState > "u" && typeof document.hidden > "u" ? -1 : (at(e), 0))
        }
        var Xs = () => 2,
            Ks = () => navigator.hardwareConcurrency;

        function Ys(e, r) {
            return e >>>= 0, r >>>= 0, Ke(S(e, r))
        }
        var Be = {},
            be = e => {
                var r = re(e) + 1,
                    n = J(r);
                return n && G(e, n, r), n
            },
            ir = e => {
                var r;
                return (r = /\bwasm-function\[\d+\]:(0x[0-9a-f]+)/.exec(e)) ? +r[1] : (r = /:(\d+):\d+(?:\)|$)/.exec(e)) ? 2147483648 | +r[1] : 0
            },
            ot = e => {
                for (var r of e) {
                    var n = ir(r);
                    n && (Be[n] = r)
                }
            };

        function Qs() {
            var e = Er().split(`
`);
            return e[0] == "Error" && e.shift(), ot(e), Be.last_addr = ir(e[3]), Be.last_stack = e, Be.last_addr
        }

        function or(e) {
            e >>>= 0;
            var r = Be[e];
            if (!r) return 0;
            var n, t;
            if (t = /^\s+at .*\.wasm\.(.*) \(.*\)$/.exec(r)) n = t[1];
            else if (t = /^\s+at (.*) \(.*\)$/.exec(r)) n = t[1];
            else if (t = /^(.+?)@/.exec(r)) n = t[1];
            else return 0;
            return q(or.ret ?? 0), or.ret = be(n), or.ret
        }

        function st(e, r) {
            return E ? M(15, 0, 1, e, r) : (e >>>= 0, e = me(e), e ? e.requestPointerLock ? C.canPerformEventHandlerRequests() ? Rr(e) : r ? (C.deferCall(Rr, 2, [e]), 1) : -2 : -1 : -4)
        }

        function Zs(e) {
            e >>>= 0;
            var r = W.length;
            return !1
        }
        var ec = ve;

        function sr() {
            if (E) return M(16, 0, 1);
            try {
                if (navigator.getGamepads) return (C.lastGamepadState = navigator.getGamepads()) ? 0 : -1
            } catch {
                navigator.getGamepads = null
            }
            return -1
        }
        var ct = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 256;
            C.focusEvent || (C.focusEvent = J(s));
            var c = f => {
                    var _ = C.getNodeNameForTarget(f.target),
                        h = f.target.id ?? "",
                        T = C.focusEvent;
                    G(_, T + 0, 128), G(h, T + 128, 128), o ? we(o, t, a, T, s, r) : $(t)(a, T, r) && f.preventDefault()
                },
                l = {
                    target: me(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function lt(e, r, n, t, a) {
            return E ? M(17, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, ct(e, r, n, t, 12, "blur", a))
        }
        var ut = (e, r, n) => {
            var t = Me(e);
            if (!t || t.controlTransferredOffscreen) return -4;
            var a = !1;
            if (t.GLctxObject?.GLctx) {
                var i = t.GLctxObject.GLctx.getParameter(2978);
                a = !i[0] && !i[1] && i[2] === t.width && i[3] === t.height
            }
            return t.width = r, t.height = n, a && t.GLctxObject.GLctx.viewport(0, 0, r, n), 0
        };

        function ft(e, r, n) {
            return E ? M(18, 0, 1, e, r, n) : ut(e, r, n)
        }

        function rc(e, r, n) {
            e >>>= 0;
            var t = Me(e);
            return t ? ut(e, r, n) : ft(e, r, n)
        }

        function dt(e, r, n, t, a) {
            return E ? M(19, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, ct(e, r, n, t, 13, "focus", a))
        }
        var _t = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 1240;
            C.gamepadEvent || (C.gamepadEvent = J(s));
            var c = f => {
                    var _ = C.gamepadEvent;
                    rt(_, f.gamepad), o ? we(o, t, a, _, s, r) : $(t)(a, _, r) && f.preventDefault()
                },
                l = {
                    target: me(e),
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function mt(e, r, n, t) {
            return E ? M(20, 0, 1, e, r, n, t) : (e >>>= 0, n >>>= 0, t >>>= 0, sr() ? -1 : _t(2, e, r, n, 26, "gamepadconnected", t))
        }

        function pt(e, r, n, t) {
            return E ? M(21, 0, 1, e, r, n, t) : (e >>>= 0, n >>>= 0, t >>>= 0, sr() ? -1 : _t(2, e, r, n, 27, "gamepaddisconnected", t))
        }
        var gt = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 160;
            C.keyEvent || (C.keyEvent = J(s));
            var c = f => {
                    var _ = C.keyEvent;
                    N[_ >>> 3 >>> 0] = f.timeStamp;
                    var h = _ >>> 2;
                    m[h + 2 >>> 0] = f.location, L[_ + 12 >>> 0] = f.ctrlKey, L[_ + 13 >>> 0] = f.shiftKey, L[_ + 14 >>> 0] = f.altKey, L[_ + 15 >>> 0] = f.metaKey, L[_ + 16 >>> 0] = f.repeat, m[h + 5 >>> 0] = f.charCode, m[h + 6 >>> 0] = f.keyCode, m[h + 7 >>> 0] = f.which, G(f.key ?? "", _ + 32, 32), G(f.code ?? "", _ + 64, 32), G(f.char ?? "", _ + 96, 32), G(f.locale ?? "", _ + 128, 32), o ? we(o, t, a, _, s, r) : $(t)(a, _, r) && f.preventDefault()
                },
                l = {
                    target: me(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function vt(e, r, n, t, a) {
            return E ? M(22, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, gt(e, r, n, t, 2, "keydown", a))
        }

        function bt(e, r, n, t, a) {
            return E ? M(23, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, gt(e, r, n, t, 3, "keyup", a))
        }
        var ht = (e, r, n) => {
                N[e >>> 3 >>> 0] = r.timeStamp;
                var t = e >>> 2;
                m[t + 2 >>> 0] = r.screenX, m[t + 3 >>> 0] = r.screenY, m[t + 4 >>> 0] = r.clientX, m[t + 5 >>> 0] = r.clientY, L[e + 24 >>> 0] = r.ctrlKey, L[e + 25 >>> 0] = r.shiftKey, L[e + 26 >>> 0] = r.altKey, L[e + 27 >>> 0] = r.metaKey, te[t * 2 + 14 >>> 0] = r.button, te[t * 2 + 15 >>> 0] = r.buttons, m[t + 8 >>> 0] = r.movementX, m[t + 9 >>> 0] = r.movementY;
                var a = Mr(n);
                m[t + 10 >>> 0] = r.clientX - (a.left | 0), m[t + 11 >>> 0] = r.clientY - (a.top | 0)
            },
            Je = (e, r, n, t, a, i, o) => {
                o = C.getTargetThreadForEventCallback(o);
                var s = 64;
                C.mouseEvent || (C.mouseEvent = J(s)), e = me(e);
                var c = f => {
                        ht(C.mouseEvent, f, e), o ? we(o, t, a, C.mouseEvent, s, r) : $(t)(a, C.mouseEvent, r) && f.preventDefault()
                    },
                    l = {
                        target: e,
                        allowsDeferredCalls: i != "mousemove" && i != "mouseenter" && i != "mouseleave",
                        eventTypeString: i,
                        eventTypeId: a,
                        userData: r,
                        callbackfunc: t,
                        handlerFunc: c,
                        useCapture: n
                    };
                return C.registerOrRemoveHandler(l)
            };

        function wt(e, r, n, t, a) {
            return E ? M(24, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, Je(e, r, n, t, 5, "mousedown", a))
        }

        function yt(e, r, n, t, a) {
            return E ? M(25, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, Je(e, r, n, t, 33, "mouseenter", a))
        }

        function xt(e, r, n, t, a) {
            return E ? M(26, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, Je(e, r, n, t, 34, "mouseleave", a))
        }

        function Ct(e, r, n, t, a) {
            return E ? M(27, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, Je(e, r, n, t, 8, "mousemove", a))
        }

        function St(e, r, n, t, a) {
            return E ? M(28, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, Je(e, r, n, t, 6, "mouseup", a))
        }
        var nc = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = l => {
                    o ? we(o, t, a, 0, 0, r) : $(t)(a, 0, r) && l.preventDefault()
                },
                c = {
                    target: e,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: s,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(c)
        };

        function kt(e, r, n, t, a) {
            return E ? M(29, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, document.body?.requestPointerLock ? (e = me(e), e ? nc(e, r, n, t, 38, "pointerlockerror", a) : -4) : -1)
        }
        var cr = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 1552;
            C.touchEvent || (C.touchEvent = J(s)), e = me(e);
            var c = f => {
                    var _, h = {},
                        T = f.touches;
                    for (let I of T) I.isChanged = I.onTarget = 0, h[I.identifier] = I;
                    for (let I of f.changedTouches) I.isChanged = 1, h[I.identifier] = I;
                    for (let I of f.targetTouches) h[I.identifier].onTarget = 1;
                    var x = C.touchEvent;
                    N[x >>> 3 >>> 0] = f.timeStamp, L[x + 12 >>> 0] = f.ctrlKey, L[x + 13 >>> 0] = f.shiftKey, L[x + 14 >>> 0] = f.altKey, L[x + 15 >>> 0] = f.metaKey;
                    var D = x + 16,
                        b = Mr(e),
                        O = 0;
                    for (let I of Object.values(h)) {
                        var A = D >>> 2;
                        if (m[A + 0 >>> 0] = I.identifier, m[A + 1 >>> 0] = I.screenX, m[A + 2 >>> 0] = I.screenY, m[A + 3 >>> 0] = I.clientX, m[A + 4 >>> 0] = I.clientY, m[A + 5 >>> 0] = I.pageX, m[A + 6 >>> 0] = I.pageY, L[D + 28 >>> 0] = I.isChanged, L[D + 29 >>> 0] = I.onTarget, m[A + 8 >>> 0] = I.clientX - (b.left | 0), m[A + 9 >>> 0] = I.clientY - (b.top | 0), D += 48, ++O > 31) break
                    }
                    m[x + 8 >>> 2 >>> 0] = O, o ? we(o, t, a, x, s, r) : $(t)(a, x, r) && f.preventDefault()
                },
                l = {
                    target: e,
                    allowsDeferredCalls: i == "touchstart" || i == "touchend",
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function Tt(e, r, n, t, a) {
            return E ? M(30, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, cr(e, r, n, t, 25, "touchcancel", a))
        }

        function At(e, r, n, t, a) {
            return E ? M(31, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, cr(e, r, n, t, 23, "touchend", a))
        }

        function Bt(e, r, n, t, a) {
            return E ? M(32, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, cr(e, r, n, t, 24, "touchmove", a))
        }

        function Et(e, r, n, t, a) {
            return E ? M(33, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, cr(e, r, n, t, 22, "touchstart", a))
        }
        var tc = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 8;
            C.visibilityChangeEvent || (C.visibilityChangeEvent = J(s));
            var c = f => {
                    var _ = C.visibilityChangeEvent;
                    at(_), o ? we(o, t, a, _, s, r) : $(t)(a, _, r) && f.preventDefault()
                },
                l = {
                    target: e,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function Ft(e, r, n, t) {
            return E ? M(34, 0, 1, e, r, n, t) : (e >>>= 0, n >>>= 0, t >>>= 0, ar[1] ? tc(ar[1], e, r, n, 21, "visibilitychange", t) : -4)
        }
        var ac = (e, r, n, t, a, i, o) => {
            o = C.getTargetThreadForEventCallback(o);
            var s = 96;
            C.wheelEvent || (C.wheelEvent = J(s));
            var c = f => {
                    var _ = C.wheelEvent;
                    ht(_, f, e), N[_ + 64 >>> 3 >>> 0] = f.deltaX, N[_ + 72 >>> 3 >>> 0] = f.deltaY, N[_ + 80 >>> 3 >>> 0] = f.deltaZ, m[_ + 88 >>> 2 >>> 0] = f.deltaMode, o ? we(o, t, a, _, s, r) : $(t)(a, _, r) && f.preventDefault()
                },
                l = {
                    target: e,
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: t,
                    handlerFunc: c,
                    useCapture: n
                };
            return C.registerOrRemoveHandler(l)
        };

        function Dt(e, r, n, t, a) {
            return E ? M(35, 0, 1, e, r, n, t, a) : (e >>>= 0, r >>>= 0, t >>>= 0, a >>>= 0, e = me(e), e ? typeof e.onwheel < "u" ? ac(e, r, n, t, 9, "wheel", a) : -1 : -4)
        }

        function ic(e, r, n) {
            e >>>= 0, r >>>= 0;
            var t;
            Be.last_addr == e ? t = Be.last_stack : (t = Er().split(`
`), t[0] == "Error" && t.shift(), ot(t));
            for (var a = 3; t[a] && ir(t[a]) != e;) ++a;
            for (var i = 0; i < n && t[i + a]; ++i) p[r + i * 4 >>> 2 >>> 0] = ir(t[i + a]);
            return i
        }
        class Ot {
            constructor() {
                vr(this, "allocated", [void 0]);
                vr(this, "freelist", [])
            }
            get(r) {
                return this.allocated[r]
            }
            has(r) {
                return this.allocated[r] !== void 0
            }
            allocate(r) {
                var n = this.freelist.pop() ?? this.allocated.length;
                return this.allocated[n] = r, n
            }
            free(r) {
                this.allocated[r] = void 0, this.freelist.push(r)
            }
        }
        var ae = {
            async init() {
                ae.xhrs = new Ot
            }
        };

        function It(e, r, n, t, a) {
            var i = p[e + 8 >>> 2 >>> 0];
            if (!i) {
                n(e, "no url specified!");
                return
            }
            var o = S(i),
                s = e + 108,
                c = S(s + 0);
            c || (c = "GET");
            var l = p[s + 56 >>> 2 >>> 0],
                f = p[s + 68 >>> 2 >>> 0],
                _ = p[s + 72 >>> 2 >>> 0],
                h = p[s + 76 >>> 2 >>> 0],
                T = p[s + 80 >>> 2 >>> 0],
                x = p[s + 84 >>> 2 >>> 0],
                D = p[s + 88 >>> 2 >>> 0],
                b = p[s + 52 >>> 2 >>> 0],
                O = !!(b & 1),
                A = !!(b & 2),
                I = !!(b & 64),
                z = f ? S(f) : void 0,
                P = _ ? S(_) : void 0,
                R = new XMLHttpRequest;
            if (R.withCredentials = !!W[s + 60 >>> 0], R._streamData = A, R.open(c, o, !I, z, P), I || (R.timeout = l), R.url_ = o, R.responseType = "arraybuffer", T) {
                var mr = S(T);
                R.overrideMimeType(mr)
            }
            if (h)
                for (;;) {
                    var B = p[h >>> 2 >>> 0];
                    if (!B) break;
                    var qe = p[h + 4 >>> 2 >>> 0];
                    if (!qe) break;
                    h += 8;
                    var ln = S(B),
                        un = S(qe);
                    R.setRequestHeader(ln, un)
                }
            var le = ae.xhrs.allocate(R);
            p[e >>> 2 >>> 0] = le;
            var fn = x && D ? W.slice(x, x + D) : null;

            function pr() {
                var X = 0,
                    k = 0;
                R.response && O && p[e + 12 >>> 2 >>> 0] === 0 && (k = R.response.byteLength), k > 0 && (X = Vr(p[e + 12 >>> 2 >>> 0], k), W.set(new Uint8Array(R.response), X >>> 0)), p[e + 12 >>> 2 >>> 0] = X, Se(e + 16, k), Se(e + 24, 0);
                var w = R.response?.byteLength ?? 0;
                if (w && Se(e + 32, w), te[e + 40 >>> 1 >>> 0] = R.readyState, te[e + 42 >>> 1 >>> 0] = R.status, R.statusText && G(R.statusText, e + 44, 64), I) {
                    var y = be(R.responseURL);
                    p[e + 200 >>> 2 >>> 0] = y
                }
            }
            R.onload = X => {
                ae.xhrs.has(le) && (pr(), R.status >= 200 && R.status < 300 ? r(e, R, X) : n(e, X))
            }, R.onerror = X => {
                ae.xhrs.has(le) && (pr(), n(e, X))
            }, R.ontimeout = X => {
                ae.xhrs.has(le) && n(e, X)
            }, R.onprogress = X => {
                if (ae.xhrs.has(le))
                    for (var k = O && A ? R.response?.byteLength ?? 0 : 0, w = 8 * 1024 * 1024, y = 0; y < k || !k;) {
                        var j = Math.min(k - y, w),
                            Y = 0;
                        j > 0 && O && A && (Y = Vr(p[e + 12 >>> 2 >>> 0], j), W.set(new Uint8Array(R.response, y, j), Y >>> 0)), p[e + 12 >>> 2 >>> 0] = Y, Se(e + 16, j), Se(e + 24, X.loaded - k + y), Se(e + 32, X.total), te[e + 40 >>> 1 >>> 0] = R.readyState;
                        var V = R.status;
                        if (R.readyState >= 3 && R.status === 0 && X.loaded > 0 && (V = 200), te[e + 42 >>> 1 >>> 0] = V, R.statusText && G(R.statusText, e + 44, 64), t(e, X), y += j, !k) break
                    }
            }, R.onreadystatechange = X => {
                if (!ae.xhrs.has(le)) {
                    _e();
                    return
                }
                if (te[e + 40 >>> 1 >>> 0] = R.readyState, R.readyState >= 2 && (te[e + 42 >>> 1 >>> 0] = R.status), !I && R.readyState === 2 && R.responseURL.length > 0) {
                    var k = be(R.responseURL);
                    p[e + 200 >>> 2 >>> 0] = k
                }
                a(e, X)
            };
            try {
                R.send(fn)
            } catch (X) {
                n(e, X)
            }
        }
        var Se = (e, r) => {
            p[e >>> 2 >>> 0] = r;
            var n = p[e >>> 2 >>> 0];
            p[e + 4 >>> 2 >>> 0] = (r - n) / 4294967296
        };

        function oc(e, r, n, t, a) {
            e >>>= 0, ve();
            var i = e + 108,
                o = p[i + 36 >>> 2 >>> 0],
                s = p[i + 40 >>> 2 >>> 0],
                c = p[i + 44 >>> 2 >>> 0],
                l = p[i + 48 >>> 2 >>> 0],
                f = p[i + 52 >>> 2 >>> 0],
                _ = !!(f & 64);

            function h(A) {
                _ ? A() : ge(A)
            }
            var T = (A, I, z) => {
                    _e(), h(() => {
                        o ? $(o)(A) : r?.(A)
                    })
                },
                x = (A, I) => {
                    h(() => {
                        c ? $(c)(A) : t?.(A)
                    })
                },
                D = (A, I) => {
                    _e(), h(() => {
                        s ? $(s)(A) : n?.(A)
                    })
                },
                b = (A, I) => {
                    h(() => {
                        l ? $(l)(A) : a?.(A)
                    })
                },
                O = (A, I, z) => {
                    It(A, T, D, x, b)
                };
            return It(e, T, D, x, b), e
        }
        var sc = () => {
                throw "unwind"
            },
            v, cc = e => !!(e.dibvbi = e.getExtension("WEBGL_draw_instanced_base_vertex_base_instance")),
            lc = e => !!(e.mdibvbi = e.getExtension("WEBGL_multi_draw_instanced_base_vertex_base_instance")),
            uc = e => !!(e.extPolygonOffsetClamp = e.getExtension("EXT_polygon_offset_clamp")),
            fc = e => !!(e.extClipControl = e.getExtension("EXT_clip_control")),
            dc = e => !!(e.webglPolygonMode = e.getExtension("WEBGL_polygon_mode")),
            _c = e => !!(e.multiDrawWebgl = e.getExtension("WEBGL_multi_draw")),
            Rt = e => {
                var r = ["EXT_color_buffer_float", "EXT_conservative_depth", "EXT_disjoint_timer_query_webgl2", "EXT_texture_norm16", "NV_shader_noperspective_interpolation", "WEBGL_clip_cull_distance", "EXT_clip_control", "EXT_color_buffer_half_float", "EXT_depth_clamp", "EXT_float_blend", "EXT_polygon_offset_clamp", "EXT_texture_compression_bptc", "EXT_texture_compression_rgtc", "EXT_texture_filter_anisotropic", "KHR_parallel_shader_compile", "OES_texture_float_linear", "WEBGL_blend_func_extended", "WEBGL_compressed_texture_astc", "WEBGL_compressed_texture_etc", "WEBGL_compressed_texture_etc1", "WEBGL_compressed_texture_s3tc", "WEBGL_compressed_texture_s3tc_srgb", "WEBGL_debug_renderer_info", "WEBGL_debug_shaders", "WEBGL_lose_context", "WEBGL_multi_draw", "WEBGL_polygon_mode"];
                return e.getSupportedExtensions()?.filter(n => r.includes(n)) ?? []
            },
            mc = e => {
                typeof F < "u" && F.preMainLoop.push(e)
            },
            lr = (e, r, n, t, a = W) => {
                v.bufferSubData(e, r, a.subarray(t, t + n))
            },
            g = {
                counter: 1,
                buffers: [],
                mappedBuffers: {},
                programs: [],
                framebuffers: [],
                renderbuffers: [],
                textures: [],
                shaders: [],
                vaos: [],
                contexts: {},
                offscreenCanvases: {},
                queries: [],
                samplers: [],
                transformFeedbacks: [],
                syncs: [],
                byteSizeByTypeRoot: 5120,
                byteSizeByType: [1, 1, 2, 2, 4, 4, 4, 2, 3, 4, 8],
                stringCache: {},
                stringiCache: {},
                unpackAlignment: 4,
                unpackRowLength: 0,
                recordError: e => {
                    g.lastError || (g.lastError = e)
                },
                getNewId: e => {
                    for (var r = g.counter++, n = e.length; n < r; n++) e[n] = null;
                    for (; e[r];) r = g.counter++;
                    return r
                },
                genObject: (e, r, n, t) => {
                    for (var a = 0; a < e; a++) {
                        var i = v[n](),
                            o = i && g.getNewId(t);
                        i ? (i.name = o, t[o] = i) : g.recordError(1282), m[r + a * 4 >>> 2 >>> 0] = o
                    }
                },
                MAX_TEMP_BUFFER_SIZE: 2097152,
                numTempVertexBuffersPerSize: 64,
                log2ceilLookup: e => 32 - Math.clz32(e ? e - 1 : 0),
                generateTempBuffers: (e, r) => {
                    var n = g.log2ceilLookup(g.MAX_TEMP_BUFFER_SIZE);
                    r.tempVertexBufferCounters1 = [], r.tempVertexBufferCounters2 = [], r.tempVertexBufferCounters1.length = r.tempVertexBufferCounters2.length = n + 1, r.tempVertexBuffers1 = [], r.tempVertexBuffers2 = [], r.tempVertexBuffers1.length = r.tempVertexBuffers2.length = n + 1, r.tempIndexBuffers = [], r.tempIndexBuffers.length = n + 1;
                    for (var t = 0; t <= n; ++t) {
                        r.tempIndexBuffers[t] = null, r.tempVertexBufferCounters1[t] = r.tempVertexBufferCounters2[t] = 0;
                        var a = g.numTempVertexBuffersPerSize;
                        r.tempVertexBuffers1[t] = [], r.tempVertexBuffers2[t] = [];
                        var i = r.tempVertexBuffers1[t],
                            o = r.tempVertexBuffers2[t];
                        i.length = o.length = a;
                        for (var s = 0; s < a; ++s) i[s] = o[s] = null
                    }
                    if (e) {
                        r.tempQuadIndexBuffer = v.createBuffer(), r.GLctx.bindBuffer(34963, r.tempQuadIndexBuffer);
                        for (var c = g.MAX_TEMP_BUFFER_SIZE >> 1, l = new Uint16Array(c), t = 0, f = 0; l[t++] = f, !(t >= c || (l[t++] = f + 1, t >= c) || (l[t++] = f + 2, t >= c) || (l[t++] = f, t >= c) || (l[t++] = f + 2, t >= c) || (l[t++] = f + 3, t >= c));) f += 4;
                        r.GLctx.bufferData(34963, l, 35044), r.GLctx.bindBuffer(34963, null)
                    }
                },
                getTempVertexBuffer: e => {
                    var r = g.log2ceilLookup(e),
                        n = g.currentContext.tempVertexBuffers1[r],
                        t = g.currentContext.tempVertexBufferCounters1[r];
                    g.currentContext.tempVertexBufferCounters1[r] = g.currentContext.tempVertexBufferCounters1[r] + 1 & g.numTempVertexBuffersPerSize - 1;
                    var a = n[t];
                    if (a) return a;
                    var i = v.getParameter(34964);
                    return n[t] = v.createBuffer(), v.bindBuffer(34962, n[t]), v.bufferData(34962, 1 << r, 35048), v.bindBuffer(34962, i), n[t]
                },
                getTempIndexBuffer: e => {
                    var r = g.log2ceilLookup(e),
                        n = g.currentContext.tempIndexBuffers[r];
                    if (n) return n;
                    var t = v.getParameter(34965);
                    return g.currentContext.tempIndexBuffers[r] = v.createBuffer(), v.bindBuffer(34963, g.currentContext.tempIndexBuffers[r]), v.bufferData(34963, 1 << r, 35048), v.bindBuffer(34963, t), g.currentContext.tempIndexBuffers[r]
                },
                newRenderingFrameStarted: () => {
                    if (g.currentContext) {
                        var e = g.currentContext.tempVertexBuffers1;
                        g.currentContext.tempVertexBuffers1 = g.currentContext.tempVertexBuffers2, g.currentContext.tempVertexBuffers2 = e, e = g.currentContext.tempVertexBufferCounters1, g.currentContext.tempVertexBufferCounters1 = g.currentContext.tempVertexBufferCounters2, g.currentContext.tempVertexBufferCounters2 = e;
                        for (var r = g.log2ceilLookup(g.MAX_TEMP_BUFFER_SIZE), n = 0; n <= r; ++n) g.currentContext.tempVertexBufferCounters1[n] = 0
                    }
                },
                getSource: (e, r, n, t) => {
                    for (var a = "", i = 0; i < r; ++i) {
                        var o = t ? p[t + i * 4 >>> 2 >>> 0] : void 0;
                        a += S(p[n + i * 4 >>> 2 >>> 0], o)
                    }
                    return a
                },
                calcBufLength: (e, r, n, t) => {
                    if (n > 0) return t * n;
                    var a = g.byteSizeByType[r - g.byteSizeByTypeRoot];
                    return e * a * t
                },
                usedTempBuffers: [],
                preDrawHandleClientVertexAttribBindings: e => {
                    g.resetBufferBinding = !1;
                    for (var r = 0; r < g.currentContext.maxVertexAttribs; ++r) {
                        var n = g.currentContext.clientBuffers[r];
                        if (!(!n.clientside || !n.enabled)) {
                            g.resetBufferBinding = !0;
                            var t = g.calcBufLength(n.size, n.type, n.stride, e),
                                a = g.getTempVertexBuffer(t);
                            v.bindBuffer(34962, a), lr(34962, 0, t, n.ptr), n.vertexAttribPointerAdaptor.call(v, r, n.size, n.type, n.normalized, n.stride, 0)
                        }
                    }
                },
                postDrawHandleClientVertexAttribBindings: () => {
                    g.resetBufferBinding && v.bindBuffer(34962, g.buffers[v.currentArrayBufferBinding])
                },
                createContext: (e, r) => {
                    if (!e.getContextSafariWebGL2Fixed) {
                        let i = function(o, s) {
                            var c = e.getContextSafariWebGL2Fixed(o, s);
                            return o == "webgl" == c instanceof WebGLRenderingContext ? c : null
                        };
                        var a = i;
                        e.getContextSafariWebGL2Fixed = e.getContext, e.getContext = i
                    }
                    var n = e.getContext("webgl2", r);
                    if (!n) return 0;
                    var t = g.registerContext(n, r);
                    return t
                },
                registerContext: (e, r) => {
                    var n = J(8);
                    p[n + 4 >>> 2 >>> 0] = he();
                    var t = {
                        handle: n,
                        attributes: r,
                        version: r.majorVersion,
                        GLctx: e
                    };
                    e.canvas && (e.canvas.GLctxObject = t), g.contexts[n] = t, (typeof r.enableExtensionsByDefault > "u" || r.enableExtensionsByDefault) && g.initExtensions(t), t.maxVertexAttribs = t.GLctx.getParameter(34921), t.clientBuffers = [];
                    for (var a = 0; a < t.maxVertexAttribs; a++) t.clientBuffers[a] = {
                        enabled: !1,
                        clientside: !1,
                        size: 0,
                        type: 0,
                        normalized: 0,
                        stride: 0,
                        ptr: 0,
                        vertexAttribPointerAdaptor: null
                    };
                    return g.generateTempBuffers(!1, t), n
                },
                makeContextCurrent: e => (g.currentContext = g.contexts[e], d.ctx = v = g.currentContext?.GLctx, !(e && !v)),
                getContext: e => g.contexts[e],
                deleteContext: e => {
                    g.currentContext === g.contexts[e] && (g.currentContext = null), typeof C == "object" && C.removeAllHandlersOnTarget(g.contexts[e].GLctx.canvas), g.contexts[e]?.GLctx.canvas && (g.contexts[e].GLctx.canvas.GLctxObject = void 0), q(g.contexts[e].handle), g.contexts[e] = null
                },
                initExtensions: e => {
                    if (e || (e = g.currentContext), !e.initExtensionsDone) {
                        e.initExtensionsDone = !0;
                        var r = e.GLctx;
                        _c(r), uc(r), fc(r), dc(r), cc(r), lc(r), e.version >= 2 && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query_webgl2")), (e.version < 2 || !r.disjointTimerQueryExt) && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query"));
                        for (var n of Rt(r)) !n.includes("lose_context") && !n.includes("debug") && r.getExtension(n)
                    }
                }
            },
            Mt = ["default", "low-power", "high-performance"];

        function pc(e, r) {
            e >>>= 0, r >>>= 0;
            var n = r >>> 2,
                t = m[n + 2 >>> 0],
                a = {
                    alpha: !!L[r + 0 >>> 0],
                    depth: !!L[r + 1 >>> 0],
                    stencil: !!L[r + 2 >>> 0],
                    antialias: !!L[r + 3 >>> 0],
                    premultipliedAlpha: !!L[r + 4 >>> 0],
                    preserveDrawingBuffer: !!L[r + 5 >>> 0],
                    powerPreference: Mt[t],
                    failIfMajorPerformanceCaveat: !!L[r + 12 >>> 0],
                    desynchronized: !!L[r + 33 >>> 0],
                    majorVersion: m[n + 4 >>> 0],
                    minorVersion: m[n + 5 >>> 0],
                    enableExtensionsByDefault: L[r + 24 >>> 0],
                    explicitSwapControl: L[r + 25 >>> 0],
                    proxyContextToMainThread: m[n + 7 >>> 0],
                    renderViaOffscreenBackBuffer: L[r + 32 >>> 0]
                },
                i = Me(e);
            if (!i || a.explicitSwapControl) return 0;
            var o = g.createContext(i, a);
            return o
        }
        var gc = pc;

        function vc(e) {
            e >>>= 0, g.currentContext == e && (g.currentContext = 0), g.deleteContext(e)
        }

        function bc(e, r) {
            if (e >>>= 0, r >>>= 0, !r) return -5;
            if (e = g.contexts[e], !e) return -3;
            var n = e.GLctx?.getContextAttributes();
            if (!n) return -3;
            L[r >>> 0] = n.alpha, L[r + 1 >>> 0] = n.depth, L[r + 2 >>> 0] = n.stencil, L[r + 3 >>> 0] = n.antialias, L[r + 4 >>> 0] = n.premultipliedAlpha, L[r + 5 >>> 0] = n.preserveDrawingBuffer;
            var t = n.powerPreference && Mt.indexOf(n.powerPreference);
            return m[r + 8 >>> 2 >>> 0] = t, L[r + 12 >>> 0] = n.failIfMajorPerformanceCaveat, L[r + 33 >>> 0] = n.desynchronized, m[r + 16 >>> 2 >>> 0] = e.version, m[r + 20 >>> 2 >>> 0] = 0, L[r + 24 >>> 0] = e.attributes.enableExtensionsByDefault, 0
        }

        function hc(e) {
            e >>>= 0;
            var r = g.makeContextCurrent(e);
            return r ? 0 : -5
        }
        var ur = e => {
                var r = re(e) + 1,
                    n = Ze(r);
                return G(e, n, r), n
            },
            ke = e => p[e >>> 2 >>> 0] + m[e + 4 >>> 2 >>> 0] * 4294967296,
            u = {
                Internals: {
                    jsObjects: [],
                    jsObjectInsert: (e, r) => {
                        e >>>= 0, u.Internals.jsObjects[e] = r
                    },
                    bufferOnUnmaps: [],
                    futures: [],
                    futureInsert: (e, r) => {
                        u.Internals.futures[e] = new Promise(n => r.finally(() => n(e)))
                    }
                },
                getJsObject: e => {
                    if (e) return e >>>= 0, u.Internals.jsObjects[e]
                },
                importJsAdapter: (e, r = 0) => {
                    var n = Wi(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsBindGroup: (e, r = 0) => {
                    var n = zr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsBindGroupLayout: (e, r = 0) => {
                    var n = Qr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsBuffer: (e, r = 0) => {
                    no(e.mapState === "unmapped");
                    var n = Gi(r);
                    return u.Internals.jsObjectInsert(n, e), n
                },
                importJsCommandBuffer: (e, r = 0) => {
                    var n = tn(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsCommandEncoder: (e, r = 0) => {
                    var n = Zr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsComputePassEncoder: (e, r = 0) => {
                    var n = $r(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsComputePipeline: (e, r = 0) => {
                    var n = Kr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsDevice: (e, r = 0) => {
                    var n = qr(r),
                        t = Ri(r, n);
                    return u.Internals.jsObjectInsert(n, e.queue), u.Internals.jsObjectInsert(t, e), t
                },
                importJsExternalTexture: (e, r = 0) => {
                    var n = ji(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsPipelineLayout: (e, r = 0) => {
                    var n = rn(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsQuerySet: (e, r = 0) => {
                    var n = Jr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsQueue: (e, r = 0) => {
                    var n = qr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsRenderBundle: (e, r = 0) => {
                    var n = Li(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsRenderBundleEncoder: (e, r = 0) => {
                    var n = Pi(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsRenderPassEncoder: (e, r = 0) => {
                    var n = en(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsRenderPipeline: (e, r = 0) => {
                    var n = on(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsSampler: (e, r = 0) => {
                    var n = Xr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsShaderModule: (e, r = 0) => {
                    var n = Ui(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsSurface: (e, r = 0) => {
                    var n = Yr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsTexture: (e, r = 0) => {
                    var n = an(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                importJsTextureView: (e, r = 0) => {
                    var n = Hr(r);
                    return u.Internals.jsObjects[n] = e, n
                },
                errorCallback: (e, r, n, t) => {
                    var a = Ye(),
                        i = ur(n);
                    $(e)(r, i, t), Qe(a)
                },
                iterateExtensions: (e, r) => {
                    for (var n = p[e >>> 2 >>> 0]; n; n = p[n >>> 2 >>> 0]) var t = m[n + 4 >>> 2 >>> 0],
                        a = r[t](n)
                },
                setStringView: (e, r, n) => {
                    p[e >>> 2 >>> 0] = r, p[e + 4 >>> 2 >>> 0] = n
                },
                makeStringFromStringView: e => {
                    var r = p[e >>> 2 >>> 0],
                        n = p[e + 4 >>> 2 >>> 0];
                    return S(r, n)
                },
                makeStringFromOptionalStringView: e => {
                    var r = p[e >>> 2 >>> 0],
                        n = p[e + 4 >>> 2 >>> 0];
                    return r ? S(r, n) : n === 0 ? "" : void 0
                },
                makeColor: e => ({
                    r: N[e >>> 3 >>> 0],
                    g: N[e + 8 >>> 3 >>> 0],
                    b: N[e + 16 >>> 3 >>> 0],
                    a: N[e + 24 >>> 3 >>> 0]
                }),
                makeExtent3D: e => ({
                    width: p[e >>> 2 >>> 0],
                    height: p[e + 4 >>> 2 >>> 0],
                    depthOrArrayLayers: p[e + 8 >>> 2 >>> 0]
                }),
                makeOrigin3D: e => ({
                    x: p[e >>> 2 >>> 0],
                    y: p[e + 4 >>> 2 >>> 0],
                    z: p[e + 8 >>> 2 >>> 0]
                }),
                makeTexelCopyTextureInfo: e => ({
                    texture: u.getJsObject(p[e >>> 2 >>> 0]),
                    mipLevel: p[e + 4 >>> 2 >>> 0],
                    origin: u.makeOrigin3D(e + 8),
                    aspect: u.TextureAspect[m[e + 20 >>> 2 >>> 0]]
                }),
                makeTexelCopyBufferLayout: e => {
                    var r = p[e + 8 >>> 2 >>> 0],
                        n = p[e + 12 >>> 2 >>> 0];
                    return {
                        offset: ke(e),
                        bytesPerRow: r === 4294967295 ? void 0 : r,
                        rowsPerImage: n === 4294967295 ? void 0 : n
                    }
                },
                makeTexelCopyBufferInfo: e => {
                    var r = e + 0,
                        n = u.makeTexelCopyBufferLayout(r);
                    return n.buffer = u.getJsObject(p[e + 16 >>> 2 >>> 0]), n
                },
                makePassTimestampWrites: e => {
                    if (e !== 0) return {
                        querySet: u.getJsObject(p[e + 4 >>> 2 >>> 0]),
                        beginningOfPassWriteIndex: p[e + 8 >>> 2 >>> 0],
                        endOfPassWriteIndex: p[e + 12 >>> 2 >>> 0]
                    }
                },
                makePipelineConstants: (e, r) => {
                    if (e) {
                        for (var n = {}, t = 0; t < e; ++t) {
                            var a = r + 24 * t,
                                i = u.makeStringFromStringView(a + 4);
                            n[i] = N[a + 16 >>> 3 >>> 0]
                        }
                        return n
                    }
                },
                makePipelineLayout: e => e ? u.getJsObject(e) : "auto",
                makeComputeState: e => {
                    if (e) {
                        var r = {
                            module: u.getJsObject(p[e + 4 >>> 2 >>> 0]),
                            constants: u.makePipelineConstants(p[e + 16 >>> 2 >>> 0], p[e + 20 >>> 2 >>> 0]),
                            entryPoint: u.makeStringFromOptionalStringView(e + 8)
                        };
                        return r
                    }
                },
                makeComputePipelineDesc: e => {
                    var r = {
                        label: u.makeStringFromOptionalStringView(e + 4),
                        layout: u.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        compute: u.makeComputeState(e + 16)
                    };
                    return r
                },
                makeRenderPipelineDesc: e => {
                    function r(b) {
                        if (b) return {
                            topology: u.PrimitiveTopology[m[b + 4 >>> 2 >>> 0]],
                            stripIndexFormat: u.IndexFormat[m[b + 8 >>> 2 >>> 0]],
                            frontFace: u.FrontFace[m[b + 12 >>> 2 >>> 0]],
                            cullMode: u.CullMode[m[b + 16 >>> 2 >>> 0]],
                            unclippedDepth: !!p[b + 20 >>> 2 >>> 0]
                        }
                    }

                    function n(b) {
                        if (b) return {
                            operation: u.BlendOperation[m[b >>> 2 >>> 0]],
                            srcFactor: u.BlendFactor[m[b + 4 >>> 2 >>> 0]],
                            dstFactor: u.BlendFactor[m[b + 8 >>> 2 >>> 0]]
                        }
                    }

                    function t(b) {
                        if (b) return {
                            alpha: n(b + 12),
                            color: n(b + 0)
                        }
                    }

                    function a(b) {
                        var O = u.TextureFormat[m[b + 4 >>> 2 >>> 0]];
                        return O ? {
                            format: O,
                            blend: t(p[b + 8 >>> 2 >>> 0]),
                            writeMask: p[b + 16 >>> 2 >>> 0]
                        } : void 0
                    }

                    function i(b, O) {
                        for (var A = [], I = 0; I < b; ++I) A.push(a(O + 24 * I));
                        return A
                    }

                    function o(b) {
                        return {
                            compare: u.CompareFunction[m[b >>> 2 >>> 0]],
                            failOp: u.StencilOperation[m[b + 4 >>> 2 >>> 0]],
                            depthFailOp: u.StencilOperation[m[b + 8 >>> 2 >>> 0]],
                            passOp: u.StencilOperation[m[b + 12 >>> 2 >>> 0]]
                        }
                    }

                    function s(b) {
                        if (b) return {
                            format: u.TextureFormat[m[b + 4 >>> 2 >>> 0]],
                            depthWriteEnabled: !!p[b + 8 >>> 2 >>> 0],
                            depthCompare: u.CompareFunction[m[b + 12 >>> 2 >>> 0]],
                            stencilFront: o(b + 16),
                            stencilBack: o(b + 32),
                            stencilReadMask: p[b + 48 >>> 2 >>> 0],
                            stencilWriteMask: p[b + 52 >>> 2 >>> 0],
                            depthBias: m[b + 56 >>> 2 >>> 0],
                            depthBiasSlopeScale: ee[b + 60 >>> 2 >>> 0],
                            depthBiasClamp: ee[b + 64 >>> 2 >>> 0]
                        }
                    }

                    function c(b) {
                        return {
                            format: u.VertexFormat[m[b + 4 >>> 2 >>> 0]],
                            offset: ke(b + 8),
                            shaderLocation: p[b + 16 >>> 2 >>> 0]
                        }
                    }

                    function l(b, O) {
                        for (var A = [], I = 0; I < b; ++I) A.push(c(O + I * 24));
                        return A
                    }

                    function f(b) {
                        if (b) {
                            var O = u.VertexStepMode[m[b + 4 >>> 2 >>> 0]],
                                A = p[b + 16 >>> 2 >>> 0];
                            return !O && !A ? null : {
                                arrayStride: ke(b + 8),
                                stepMode: O,
                                attributes: l(A, p[b + 20 >>> 2 >>> 0])
                            }
                        }
                    }

                    function _(b, O) {
                        if (b) {
                            for (var A = [], I = 0; I < b; ++I) A.push(f(O + I * 24));
                            return A
                        }
                    }

                    function h(b) {
                        if (b) {
                            var O = {
                                module: u.getJsObject(p[b + 4 >>> 2 >>> 0]),
                                constants: u.makePipelineConstants(p[b + 16 >>> 2 >>> 0], p[b + 20 >>> 2 >>> 0]),
                                buffers: _(p[b + 24 >>> 2 >>> 0], p[b + 28 >>> 2 >>> 0]),
                                entryPoint: u.makeStringFromOptionalStringView(b + 8)
                            };
                            return O
                        }
                    }

                    function T(b) {
                        if (b) return {
                            count: p[b + 4 >>> 2 >>> 0],
                            mask: p[b + 8 >>> 2 >>> 0],
                            alphaToCoverageEnabled: !!p[b + 12 >>> 2 >>> 0]
                        }
                    }

                    function x(b) {
                        if (b) {
                            var O = {
                                module: u.getJsObject(p[b + 4 >>> 2 >>> 0]),
                                constants: u.makePipelineConstants(p[b + 16 >>> 2 >>> 0], p[b + 20 >>> 2 >>> 0]),
                                targets: i(p[b + 24 >>> 2 >>> 0], p[b + 28 >>> 2 >>> 0]),
                                entryPoint: u.makeStringFromOptionalStringView(b + 8)
                            };
                            return O
                        }
                    }
                    var D = {
                        label: u.makeStringFromOptionalStringView(e + 4),
                        layout: u.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        vertex: h(e + 16),
                        primitive: r(e + 48),
                        depthStencil: s(p[e + 72 >>> 2 >>> 0]),
                        multisample: T(e + 76),
                        fragment: x(p[e + 92 >>> 2 >>> 0])
                    };
                    return D
                },
                fillLimitStruct: (e, r) => {
                    var n = p[r >>> 2 >>> 0];

                    function t(s, c, l, f = 0) {
                        var _ = e[s] ?? f;
                        p[c + l >>> 2 >>> 0] = _
                    }

                    function a(s, c, l, f = 0) {
                        var _ = e[s] ?? f;
                        Se(c + l, _)
                    }
                    if (t("maxTextureDimension1D", r, 4), t("maxTextureDimension2D", r, 8), t("maxTextureDimension3D", r, 12), t("maxTextureArrayLayers", r, 16), t("maxBindGroups", r, 20), t("maxBindGroupsPlusVertexBuffers", r, 24), t("maxBindingsPerBindGroup", r, 28), t("maxDynamicUniformBuffersPerPipelineLayout", r, 32), t("maxDynamicStorageBuffersPerPipelineLayout", r, 36), t("maxSampledTexturesPerShaderStage", r, 40), t("maxSamplersPerShaderStage", r, 44), t("maxStorageBuffersPerShaderStage", r, 48), t("maxStorageTexturesPerShaderStage", r, 52), t("maxUniformBuffersPerShaderStage", r, 56), t("minUniformBufferOffsetAlignment", r, 80), t("minStorageBufferOffsetAlignment", r, 84), a("maxUniformBufferBindingSize", r, 64), a("maxStorageBufferBindingSize", r, 72), t("maxVertexBuffers", r, 88), a("maxBufferSize", r, 96), t("maxVertexAttributes", r, 104), t("maxVertexBufferArrayStride", r, 108), t("maxInterStageShaderVariables", r, 112), t("maxColorAttachments", r, 116), t("maxColorAttachmentBytesPerSample", r, 120), t("maxComputeWorkgroupStorageSize", r, 124), t("maxComputeInvocationsPerWorkgroup", r, 128), t("maxComputeWorkgroupSizeX", r, 132), t("maxComputeWorkgroupSizeY", r, 136), t("maxComputeWorkgroupSizeZ", r, 140), t("maxComputeWorkgroupsPerDimension", r, 144), t("maxImmediateSize", r, 148), n !== 0) {
                        var i = m[n + 4 >>> 2 >>> 0],
                            o = n;
                        t("maxStorageBuffersInVertexStage", o, 8, e.maxStorageBuffersPerShaderStage), t("maxStorageBuffersInFragmentStage", o, 16, e.maxStorageBuffersPerShaderStage), t("maxStorageTexturesInVertexStage", o, 12, e.maxStorageTexturesPerShaderStage), t("maxStorageTexturesInFragmentStage", o, 20, e.maxStorageTexturesPerShaderStage)
                    }
                },
                fillAdapterInfoStruct: (e, r) => {
                    p[r + 52 >>> 2 >>> 0] = e.subgroupMinSize, p[r + 56 >>> 2 >>> 0] = e.subgroupMaxSize;
                    var n = e.vendor + e.architecture + e.device + e.description,
                        t = be(n),
                        a = re(e.vendor);
                    u.setStringView(r + 4, t, a), t += a;
                    var i = re(e.architecture);
                    u.setStringView(r + 12, t, i), t += i;
                    var o = re(e.device);
                    u.setStringView(r + 20, t, o), t += o;
                    var s = re(e.description);
                    u.setStringView(r + 28, t, s), t += s, m[r + 36 >>> 2 >>> 0] = 2;
                    var c = e.isFallbackAdapter ? 3 : 4;
                    m[r + 40 >>> 2 >>> 0] = c, p[r + 44 >>> 2 >>> 0] = 0, p[r + 48 >>> 2 >>> 0] = 0, u.iterateExtensions(r, {
                        327739: l => {
                            let f = 0,
                                _ = 0;
                            if (e.subgroupMatrixConfigs) {
                                f = e.subgroupMatrixConfigs.length, _ = J(f * 28);
                                for (const [h, T] of e.subgroupMatrixConfigs.entries()) {
                                    const x = _ + h * 28,
                                        D = u.SubgroupMatrixComponentType.indexOf(T.componentType),
                                        b = u.SubgroupMatrixComponentType.indexOf(T.resultComponentType);
                                    m[x >>> 2 >>> 0] = D, m[x + 4 >>> 2 >>> 0] = b, p[x + 8 >>> 2 >>> 0] = T.M, p[x + 12 >>> 2 >>> 0] = T.N, p[x + 16 >>> 2 >>> 0] = T.K
                                }
                            }
                            p[l + 12 >>> 2 >>> 0] = _, p[l + 8 >>> 2 >>> 0] = f
                        }
                    })
                },
                AddressMode: [, "clamp-to-edge", "repeat", "mirror-repeat"],
                BlendFactor: [, "zero", "one", "src", "one-minus-src", "src-alpha", "one-minus-src-alpha", "dst", "one-minus-dst", "dst-alpha", "one-minus-dst-alpha", "src-alpha-saturated", "constant", "one-minus-constant", "src1", "one-minus-src1", "src1-alpha", "one-minus-src1-alpha"],
                BlendOperation: [, "add", "subtract", "reverse-subtract", "min", "max"],
                BufferBindingType: [, , "uniform", "storage", "read-only-storage"],
                BufferMapState: [, "unmapped", "pending", "mapped"],
                CompareFunction: [, "never", "less", "equal", "less-equal", "greater", "not-equal", "greater-equal", "always"],
                CompilationInfoRequestStatus: [, "success", "callback-cancelled"],
                ComponentSwizzle: [, "0", "1", "r", "g", "b", "a"],
                CompositeAlphaMode: [, "opaque", "premultiplied", "unpremultiplied", "inherit"],
                CullMode: [, "none", "front", "back"],
                ErrorFilter: [, "validation", "out-of-memory", "internal"],
                FeatureLevel: [, "compatibility", "core"],
                FeatureName: {
                    1: "core-features-and-limits",
                    2: "depth-clip-control",
                    3: "depth32float-stencil8",
                    4: "texture-compression-bc",
                    5: "texture-compression-bc-sliced-3d",
                    6: "texture-compression-etc2",
                    7: "texture-compression-astc",
                    8: "texture-compression-astc-sliced-3d",
                    9: "timestamp-query",
                    10: "indirect-first-instance",
                    11: "shader-f16",
                    12: "rg11b10ufloat-renderable",
                    13: "bgra8unorm-storage",
                    14: "float32-filterable",
                    15: "float32-blendable",
                    16: "clip-distances",
                    17: "dual-source-blending",
                    18: "subgroups",
                    19: "texture-formats-tier1",
                    20: "texture-formats-tier2",
                    21: "primitive-index",
                    22: "texture-component-swizzle",
                    23: "subgroup-size-control",
                    24: "texture-compression-unaligned",
                    25: "atomic-vec2u-min-max",
                    327692: "chromium-experimental-unorm16-texture-formats",
                    327729: "chromium-experimental-multi-draw-indirect",
                    327732: "chromium-experimental-subgroup-matrix"
                },
                FilterMode: [, "nearest", "linear"],
                FrontFace: [, "ccw", "cw"],
                IndexFormat: [, "uint16", "uint32"],
                InstanceFeatureName: [, "timed-wait-any", "shader-source-spirv", "multiple-devices-per-adapter"],
                LoadOp: [, "load", "clear"],
                MipmapFilterMode: [, "nearest", "linear"],
                OptionalBool: ["false", "true"],
                PowerPreference: [, "low-power", "high-performance"],
                PredefinedColorSpace: [, "srgb", "display-p3"],
                PrimitiveTopology: [, "point-list", "line-list", "line-strip", "triangle-list", "triangle-strip"],
                QueryType: [, "occlusion", "timestamp"],
                SamplerBindingType: [, , "filtering", "non-filtering", "comparison"],
                Status: [, "success", "error"],
                StencilOperation: [, "keep", "zero", "replace", "invert", "increment-clamp", "decrement-clamp", "increment-wrap", "decrement-wrap"],
                StorageTextureAccess: [, , "write-only", "read-only", "read-write"],
                StoreOp: [, "store", "discard"],
                SubgroupMatrixComponentType: [, "f32", "f16", "u32", "i32", "u8", "i8"],
                SurfaceGetCurrentTextureStatus: [, "success-optimal", "success-suboptimal", "timeout", "outdated", "lost", "error"],
                TextureAspect: [, "all", "stencil-only", "depth-only"],
                TextureDimension: [, "1d", "2d", "3d"],
                TextureFormat: [, "r8unorm", "r8snorm", "r8uint", "r8sint", "r16unorm", "r16snorm", "r16uint", "r16sint", "r16float", "rg8unorm", "rg8snorm", "rg8uint", "rg8sint", "r32float", "r32uint", "r32sint", "rg16unorm", "rg16snorm", "rg16uint", "rg16sint", "rg16float", "rgba8unorm", "rgba8unorm-srgb", "rgba8snorm", "rgba8uint", "rgba8sint", "bgra8unorm", "bgra8unorm-srgb", "rgb10a2uint", "rgb10a2unorm", "rg11b10ufloat", "rgb9e5ufloat", "rg32float", "rg32uint", "rg32sint", "rgba16unorm", "rgba16snorm", "rgba16uint", "rgba16sint", "rgba16float", "rgba32float", "rgba32uint", "rgba32sint", "stencil8", "depth16unorm", "depth24plus", "depth24plus-stencil8", "depth32float", "depth32float-stencil8", "bc1-rgba-unorm", "bc1-rgba-unorm-srgb", "bc2-rgba-unorm", "bc2-rgba-unorm-srgb", "bc3-rgba-unorm", "bc3-rgba-unorm-srgb", "bc4-r-unorm", "bc4-r-snorm", "bc5-rg-unorm", "bc5-rg-snorm", "bc6h-rgb-ufloat", "bc6h-rgb-float", "bc7-rgba-unorm", "bc7-rgba-unorm-srgb", "etc2-rgb8unorm", "etc2-rgb8unorm-srgb", "etc2-rgb8a1unorm", "etc2-rgb8a1unorm-srgb", "etc2-rgba8unorm", "etc2-rgba8unorm-srgb", "eac-r11unorm", "eac-r11snorm", "eac-rg11unorm", "eac-rg11snorm", "astc-4x4-unorm", "astc-4x4-unorm-srgb", "astc-5x4-unorm", "astc-5x4-unorm-srgb", "astc-5x5-unorm", "astc-5x5-unorm-srgb", "astc-6x5-unorm", "astc-6x5-unorm-srgb", "astc-6x6-unorm", "astc-6x6-unorm-srgb", "astc-8x5-unorm", "astc-8x5-unorm-srgb", "astc-8x6-unorm", "astc-8x6-unorm-srgb", "astc-8x8-unorm", "astc-8x8-unorm-srgb", "astc-10x5-unorm", "astc-10x5-unorm-srgb", "astc-10x6-unorm", "astc-10x6-unorm-srgb", "astc-10x8-unorm", "astc-10x8-unorm-srgb", "astc-10x10-unorm", "astc-10x10-unorm-srgb", "astc-12x10-unorm", "astc-12x10-unorm-srgb", "astc-12x12-unorm", "astc-12x12-unorm-srgb"],
                TextureSampleType: [, , "float", "unfilterable-float", "depth", "sint", "uint"],
                TextureViewDimension: [, "1d", "2d", "2d-array", "cube", "cube-array", "3d"],
                ToneMappingMode: [, "standard", "extended"],
                VertexFormat: [, "uint8", "uint8x2", "uint8x4", "sint8", "sint8x2", "sint8x4", "unorm8", "unorm8x2", "unorm8x4", "snorm8", "snorm8x2", "snorm8x4", "uint16", "uint16x2", "uint16x4", "sint16", "sint16x2", "sint16x4", "unorm16", "unorm16x2", "unorm16x4", "snorm16", "snorm16x2", "snorm16x4", "float16", "float16x2", "float16x4", "float32", "float32x2", "float32x3", "float32x4", "uint32", "uint32x2", "uint32x3", "uint32x4", "sint32", "sint32x2", "sint32x3", "sint32x4", "unorm10-10-10-2", "unorm8x4-bgra", "snorm10-10-10-2"],
                VertexStepMode: [, "vertex", "instance"],
                WGSLLanguageFeatureName: [, "readonly_and_readwrite_storage_textures", "packed_4x8_integer_dot_product", "unrestricted_pointer_parameters", "pointer_composite_access", "uniform_buffer_standard_layout", "subgroup_id", "texture_and_sampler_let", "subgroup_uniformity", "texture_formats_tier1", "linear_indexing", "immediate_address_space", "buffer_view", "swizzle_assignment", "fragment_depth"]
            };

        function wc() {
            return u.preinitializedDeviceId === void 0 && (u.preinitializedDeviceId = u.importJsDevice(d.preinitializedWebGPUDevice), Nr(u.preinitializedDeviceId)), Nr(u.preinitializedDeviceId), u.preinitializedDeviceId
        }
        var fr = new Ot,
            ie = {
                socketEvent: null,
                getSocket(e) {
                    return fr.has(e) ? fr.get(e) : 0
                },
                getSocketEvent(e) {
                    return this.socketEvent || (this.socketEvent = J(520)), p[this.socketEvent >>> 2 >>> 0] = e, this.socketEvent
                }
            };

        function Lt(e, r, n) {
            if (E) return M(36, 0, 1, e, r, n);
            n >>>= 0;
            var t = ie.getSocket(e);
            if (!t) return -3;
            var a = n ? S(n) : void 0;
            return n ? t.close(r || void 0, S(n)) : r ? t.close(r) : t.close(), 0
        }

        function Wt(e) {
            if (E) return M(37, 0, 1, e);
            var r = ie.getSocket(e);
            return r ? (r.onopen = r.onerror = r.onclose = r.onmessage = null, fr.free(e), 0) : -3
        }

        function jt(e) {
            if (E) return M(38, 0, 1, e);
            if (e >>>= 0, !globalThis.WebSocket) return -1;
            if (!e) return -5;
            var r = S(p[e >>> 2 >>> 0]),
                n = p[e + 4 >>> 2 >>> 0],
                t = n ? new WebSocket(r, S(n).split(",")) : new WebSocket(r);
            t.binaryType = "arraybuffer";
            var a = fr.allocate(t);
            return a
        }

        function Ut(e, r, n) {
            if (E) return M(39, 0, 1, e, r, n);
            r >>>= 0;
            var t = ie.getSocket(e);
            return t ? (t.send(W.slice(r, r + n)), 0) : -3
        }

        function Pt(e, r) {
            if (E) return M(40, 0, 1, e, r);
            r >>>= 0;
            var n = ie.getSocket(e);
            if (!n) return -3;
            var t = S(r);
            return n.send(t), 0
        }

        function Gt(e, r, n, t) {
            if (E) return M(41, 0, 1, e, r, n, t);
            r >>>= 0, n >>>= 0, t >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onclose = i => {
                var o = ie.getSocketEvent(e);
                L[o + 4 >>> 0] = i.wasClean, te[o + 6 >>> 1 >>> 0] = i.code, G(i.reason, o + 8, 512), $(n)(0, o, r)
            }, 0) : -3
        }

        function Vt(e, r, n, t) {
            if (E) return M(42, 0, 1, e, r, n, t);
            r >>>= 0, n >>>= 0, t >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onerror = i => {
                var o = ie.getSocketEvent(e);
                $(n)(0, o, r)
            }, 0) : -3
        }

        function Nt(e, r, n, t) {
            if (E) return M(43, 0, 1, e, r, n, t);
            r >>>= 0, n >>>= 0, t >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onmessage = i => {
                var o = typeof i.data == "string";
                if (o) var s = be(i.data),
                    c = re(i.data) + 1;
                else {
                    var c = i.data.byteLength,
                        s = J(c);
                    L.set(new Uint8Array(i.data), s >>> 0)
                }
                var l = ie.getSocketEvent(e);
                p[l + 4 >>> 2 >>> 0] = s, m[l + 8 >>> 2 >>> 0] = c, L[l + 12 >>> 0] = o, $(n)(0, l, r), q(s)
            }, 0) : -3
        }

        function Jt(e, r, n, t) {
            if (E) return M(44, 0, 1, e, r, n, t);
            r >>>= 0, n >>>= 0, t >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onopen = i => {
                var o = ie.getSocketEvent(e);
                $(n)(0, o, r)
            }, 0) : -3
        }
        var He = e => {
            He.shown || (He.shown = {}), He.shown[e] || (He.shown[e] = 1, K(e))
        };

        function yc(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0;
            var t = u.getJsObject(e);
            n == 4294967295 && (n = void 0);
            var a;
            try {
                a = t.getMappedRange(r, n)
            } catch {
                return 0
            }
            var i = qi(16, a.byteLength);
            return W.set(new Uint8Array(a), i >>> 0), u.Internals.bufferOnUnmaps[e].push(() => q(i)), i
        }
        var xc = function(e, r, n, t, a) {
            e >>>= 0, r = Q(r), n = Q(n), t >>>= 0, a >>>= 0;
            var i = u.getJsObject(e);
            u.Internals.bufferOnUnmaps[e] = [], a == 4294967295 && (a = void 0), ve(), u.Internals.futureInsert(r, i.mapAsync(n, t, a).then(() => {
                _e(), ge(() => {
                    nn(r, 1, 0)
                })
            }, o => {
                _e(), ge(() => {
                    var s = Ye(),
                        c = ur(o.message),
                        l = o.name === "AbortError" ? 4 : o.name === "OperationError" ? 3 : 0;
                    nn(r, l, c), delete u.Internals.bufferOnUnmaps[e]
                })
            }))
        };

        function Cc(e) {
            e >>>= 0;
            var r = u.getJsObject(e),
                n = u.Internals.bufferOnUnmaps[e];
            if (n) {
                for (var t = 0; t < n.length; ++t) n[t]();
                delete u.Internals.bufferOnUnmaps[e], r.unmap()
            }
        }

        function Sc(e) {
            e >>>= 0, delete u.Internals.jsObjects[e]
        }

        function kc(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0;
            var t = !!p[r + 32 >>> 2 >>> 0],
                a = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    usage: p[r + 16 >>> 2 >>> 0],
                    size: ke(r + 24),
                    mappedAtCreation: t
                },
                i = u.getJsObject(e),
                o;
            try {
                o = i.createBuffer(a)
            } catch {
                return !1
            }
            return u.Internals.jsObjectInsert(n, o), t && (u.Internals.bufferOnUnmaps[n] = []), !0
        }

        function Tc(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0;
            var t = p[r >>> 2 >>> 0],
                a = m[t + 4 >>> 2 >>> 0],
                i = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    code: ""
                };
            switch (a) {
                case 2: {
                    i.code = u.makeStringFromStringView(t + 8);
                    break
                }
            }
            var o = u.getJsObject(e);
            u.Internals.jsObjectInsert(n, o.createShaderModule(i))
        }
        var Ac = e => {
                const r = u.getJsObject(e);
                r.onuncapturederror = null, r.destroy()
            },
            Bc = {
                rgba8unorm: 22,
                bgra8unorm: 27
            },
            Ec = () => {
                var e = navigator.gpu.getPreferredCanvasFormat();
                return Bc[e]
            },
            Fc = {
                error: 1,
                warning: 2,
                info: 3
            },
            Dc = function(e, r, n) {
                e >>>= 0, r = Q(r), n >>>= 0;
                var t = u.getJsObject(e);
                ve(), u.Internals.futureInsert(r, t.getCompilationInfo().then(a => {
                    _e(), ge(() => {
                        const i = a.messages.length;
                        if (p[n + 4 >>> 2 >>> 0] = i, i) {
                            for (var o = 1, s = [], c = 0; c < i; ++c) {
                                var l = re(a.messages[c].message);
                                o += l, s.push(l)
                            }
                            var f = J(o),
                                _ = J(48 * i);
                            p[n + 8 >>> 2 >>> 0] = _;
                            for (var h = J(32 * i), c = 0; c < i; ++c) {
                                var T = a.messages[c],
                                    x = _ + 48 * c,
                                    D = h + 32 * c;
                                u.setStringView(x + 4, f, s[c]), p[x >>> 2 >>> 0] = D, m[x + 12 >>> 2 >>> 0] = Fc[T.type], Z[x + 16 >>> 3 >>> 0] = BigInt(T.lineNum), Z[x + 24 >>> 3 >>> 0] = BigInt(T.linePos), Z[x + 32 >>> 3 >>> 0] = BigInt(T.offset), Z[x + 40 >>> 3 >>> 0] = BigInt(T.length), p[D >>> 2 >>> 0] = 0, m[D + 4 >>> 2 >>> 0] = 327743, Z[D + 8 >>> 3 >>> 0] = BigInt(T.linePos), Z[D + 16 >>> 3 >>> 0] = BigInt(T.offset), Z[D + 24 >>> 3 >>> 0] = BigInt(T.length), G(T.message, f, s[c] + 1), f += s[c]
                            }
                        }
                        Mi(r, 1, n)
                    })
                }, () => {
                    De("Unexpected failure in GPUShaderModule.getCompilationInfo().")
                }))
            },
            Lr = {},
            Oc = () => Pe,
            ze = () => {
                if (!ze.strings) {
                    var e = (globalThis.navigator?.language ?? "C").replace("-", "_") + ".UTF-8",
                        r = {
                            USER: "web_user",
                            LOGNAME: "web_user",
                            PATH: "/",
                            PWD: "/",
                            HOME: "/home/web_user",
                            LANG: e,
                            _: Oc()
                        };
                    for (var n in Lr) Lr[n] === void 0 ? delete r[n] : r[n] = Lr[n];
                    var t = [];
                    for (var n in r) t.push(`${n}=${r[n]}`);
                    ze.strings = t
                }
                return ze.strings
            };

        function Ht(e, r) {
            if (E) return M(45, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var n = 0,
                t = 0;
            for (var a of ze()) {
                var i = r + n;
                p[e + t >>> 2 >>> 0] = i, n += G(a, i, 1 / 0) + 1, t += 4
            }
            return 0
        }

        function zt(e, r) {
            if (E) return M(46, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var n = ze();
            p[e >>> 2 >>> 0] = n.length;
            var t = 0;
            for (var a of n) t += re(a) + 1;
            return p[r >>> 2 >>> 0] = t, 0
        }

        function $t(e, r, n, t, a) {
            return E ? M(47, 0, 1, e, r, n, t, a) : (r >>>= 0, n >>>= 0, t = Q(t), a >>>= 0, 52)
        }
        var Ic = e => v.activeTexture(e),
            Rc = Ic,
            Mc = (e, r) => {
                v.attachShader(g.programs[e], g.shaders[r])
            },
            Lc = Mc;

        function Wc(e, r, n) {
            n >>>= 0, v.bindAttribLocation(g.programs[e], r, S(n))
        }
        var jc = Wc,
            Uc = (e, r) => {
                if (r && !g.buffers[r]) {
                    var n = v.createBuffer();
                    n.name = r, g.buffers[r] = n
                }
                e == 34962 ? v.currentArrayBufferBinding = r : e == 34963 && (v.currentElementArrayBufferBinding = r), e == 35051 ? v.currentPixelPackBufferBinding = r : e == 35052 && (v.currentPixelUnpackBufferBinding = r), v.bindBuffer(e, g.buffers[r])
            },
            Pc = Uc,
            Gc = (e, r, n) => {
                v.bindBufferBase(e, r, g.buffers[n])
            },
            Vc = Gc;

        function Nc(e, r, n, t, a) {
            t >>>= 0, a >>>= 0, v.bindBufferRange(e, r, g.buffers[n], t, a)
        }
        var Jc = Nc,
            Hc = (e, r) => {
                v.bindFramebuffer(e, g.framebuffers[r])
            },
            zc = Hc,
            $c = (e, r) => {
                v.bindRenderbuffer(e, g.renderbuffers[r])
            },
            qc = $c,
            Xc = (e, r) => {
                v.bindTexture(e, g.textures[r])
            },
            Kc = Xc,
            Yc = e => {
                v.bindVertexArray(g.vaos[e]);
                var r = v.getParameter(34965);
                v.currentElementArrayBufferBinding = r ? r.name | 0 : 0
            },
            Qc = Yc,
            Zc = (e, r) => v.blendFunc(e, r),
            el = Zc,
            rl = (e, r, n, t) => v.blendFuncSeparate(e, r, n, t),
            nl = rl,
            tl = (e, r, n, t, a, i, o, s, c, l) => v.blitFramebuffer(e, r, n, t, a, i, o, s, c, l),
            al = tl;

        function il(e, r, n, t) {
            r >>>= 0, n >>>= 0, v.bufferData(e, n ? W.subarray(n >>> 0, n + r >>> 0) : r, t)
        }
        var ol = il;

        function sl(e, r, n, t) {
            return r >>>= 0, n >>>= 0, t >>>= 0, lr(e, r, n, t)
        }
        var cl = sl,
            ll = e => v.checkFramebufferStatus(e),
            ul = ll,
            fl = e => v.clear(e),
            dl = fl,
            _l = (e, r, n, t) => v.clearBufferfi(e, r, n, t),
            ml = _l;

        function pl(e, r, n) {
            n >>>= 0, v.clearBufferfv(e, r, ee, n >>> 2)
        }
        var gl = pl;

        function vl(e, r, n) {
            n >>>= 0, v.clearBufferiv(e, r, m, n >>> 2)
        }
        var bl = vl,
            hl = (e, r, n, t) => v.clearColor(e, r, n, t),
            wl = hl,
            yl = e => v.clearDepth(e),
            xl = yl,
            Cl = e => v.clearStencil(e),
            Sl = Cl;

        function kl(e, r, n) {
            return e >>>= 0, n = Number(n), v.clientWaitSync(g.syncs[e], r, n)
        }
        var Tl = kl,
            Al = (e, r) => {
                v.extClipControl.clipControlEXT(e, r)
            },
            Bl = Al,
            El = (e, r, n, t) => {
                v.colorMask(!!e, !!r, !!n, !!t)
            },
            Fl = El,
            Dl = e => {
                v.compileShader(g.shaders[e])
            },
            Ol = Dl;

        function Il(e, r, n, t, a, i, o, s) {
            if (s >>>= 0, v.currentPixelUnpackBufferBinding || !o) {
                v.compressedTexImage2D(e, r, n, t, a, i, o, s);
                return
            }
            v.compressedTexImage2D(e, r, n, t, a, i, W.subarray(s >>> 0, s + o >>> 0))
        }
        var Rl = Il;

        function Ml(e, r, n, t, a, i, o, s, c) {
            c >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexImage3D(e, r, n, t, a, i, o, s, c) : v.compressedTexImage3D(e, r, n, t, a, i, o, W, c, s)
        }
        var Ll = Ml;

        function Wl(e, r, n, t, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding || !s) {
                v.compressedTexSubImage2D(e, r, n, t, a, i, o, s, c);
                return
            }
            v.compressedTexSubImage2D(e, r, n, t, a, i, o, W.subarray(c >>> 0, c + s >>> 0))
        }
        var jl = Wl;

        function Ul(e, r, n, t, a, i, o, s, c, l, f) {
            f >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexSubImage3D(e, r, n, t, a, i, o, s, c, l, f) : v.compressedTexSubImage3D(e, r, n, t, a, i, o, s, c, W, f, l)
        }
        var Pl = Ul,
            Gl = (e, r, n, t, a, i, o, s) => v.copyTexSubImage2D(e, r, n, t, a, i, o, s),
            Vl = Gl,
            Nl = () => {
                var e = g.getNewId(g.programs),
                    r = v.createProgram();
                return r.name = e, r.maxUniformLength = r.maxAttributeLength = r.maxUniformBlockNameLength = 0, r.uniformIdCounter = 1, g.programs[e] = r, e
            },
            Jl = Nl,
            Hl = e => {
                var r = g.getNewId(g.shaders);
                return g.shaders[r] = v.createShader(e), r
            },
            zl = Hl,
            $l = e => v.cullFace(e),
            ql = $l;

        function Xl(e, r) {
            r >>>= 0;
            for (var n = 0; n < e; n++) {
                var t = m[r + n * 4 >>> 2 >>> 0],
                    a = g.buffers[t];
                a && (v.deleteBuffer(a), a.name = 0, g.buffers[t] = null, t == v.currentArrayBufferBinding && (v.currentArrayBufferBinding = 0), t == v.currentElementArrayBufferBinding && (v.currentElementArrayBufferBinding = 0), t == v.currentPixelPackBufferBinding && (v.currentPixelPackBufferBinding = 0), t == v.currentPixelUnpackBufferBinding && (v.currentPixelUnpackBufferBinding = 0))
            }
        }
        var Kl = Xl;

        function Yl(e, r) {
            r >>>= 0;
            for (var n = 0; n < e; ++n) {
                var t = m[r + n * 4 >>> 2 >>> 0],
                    a = g.framebuffers[t];
                a && (v.deleteFramebuffer(a), a.name = 0, g.framebuffers[t] = null)
            }
        }
        var Ql = Yl,
            Zl = e => {
                if (e) {
                    var r = g.programs[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteProgram(r), r.name = 0, g.programs[e] = null
                }
            },
            eu = Zl;

        function ru(e, r) {
            r >>>= 0;
            for (var n = 0; n < e; n++) {
                var t = m[r + n * 4 >>> 2 >>> 0],
                    a = g.renderbuffers[t];
                a && (v.deleteRenderbuffer(a), a.name = 0, g.renderbuffers[t] = null)
            }
        }
        var nu = ru,
            tu = e => {
                if (e) {
                    var r = g.shaders[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteShader(r), g.shaders[e] = null
                }
            },
            au = tu;

        function iu(e) {
            if (e >>>= 0, !!e) {
                var r = g.syncs[e];
                if (!r) {
                    g.recordError(1281);
                    return
                }
                v.deleteSync(r), r.name = 0, g.syncs[e] = null
            }
        }
        var ou = iu;

        function su(e, r) {
            r >>>= 0;
            for (var n = 0; n < e; n++) {
                var t = m[r + n * 4 >>> 2 >>> 0],
                    a = g.textures[t];
                a && (v.deleteTexture(a), a.name = 0, g.textures[t] = null)
            }
        }
        var cu = su;

        function lu(e, r) {
            r >>>= 0;
            for (var n = 0; n < e; n++) {
                var t = m[r + n * 4 >>> 2 >>> 0];
                v.deleteVertexArray(g.vaos[t]), g.vaos[t] = null
            }
        }
        var uu = lu,
            fu = e => v.depthFunc(e),
            du = fu,
            _u = e => {
                v.depthMask(!!e)
            },
            mu = _u,
            pu = e => v.disable(e),
            gu = pu,
            vu = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !1, v.disableVertexAttribArray(e)
            },
            bu = vu,
            hu = (e, r, n) => {
                g.preDrawHandleClientVertexAttribBindings(r + n), v.drawArrays(e, r, n), g.postDrawHandleClientVertexAttribBindings()
            },
            wu = hu,
            yu = (e, r, n, t) => {
                v.drawArraysInstanced(e, r, n, t)
            },
            xu = yu,
            Wr = [];

        function Cu(e, r) {
            r >>>= 0;
            for (var n = Wr[e], t = 0; t < e; t++) n[t] = m[r + t * 4 >>> 2 >>> 0];
            v.drawBuffers(n)
        }
        var Su = Cu;

        function ku(e, r, n, t) {
            t >>>= 0;
            var a, i = 0;
            if (!v.currentElementArrayBufferBinding) {
                var o = g.calcBufLength(1, n, 0, r);
                if (a = g.getTempIndexBuffer(o), v.bindBuffer(34963, a), lr(34963, 0, o, t), r > 0)
                    for (var s = 0; s < g.currentContext.maxVertexAttribs; ++s) {
                        var c = g.currentContext.clientBuffers[s];
                        if (c.clientside && c.enabled) {
                            let l;
                            switch (n) {
                                case 5121:
                                    l = Uint8Array;
                                    break;
                                case 5123:
                                    l = Uint16Array;
                                    break;
                                case 5125:
                                    l = Uint32Array;
                                    break;
                                default:
                                    g.recordError(1282);
                                    return
                            }
                            i = new l(W.buffer, t, r).reduce((f, _) => Math.max(f, _)) + 1;
                            break
                        }
                    }
                t = 0
            }
            g.preDrawHandleClientVertexAttribBindings(i), v.drawElements(e, r, n, t), g.postDrawHandleClientVertexAttribBindings(r), v.currentElementArrayBufferBinding || v.bindBuffer(34963, null)
        }
        var Tu = ku;

        function Au(e, r, n, t, a) {
            t >>>= 0, v.drawElementsInstanced(e, r, n, t, a)
        }
        var Bu = Au,
            Eu = e => v.enable(e),
            Fu = Eu,
            Du = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !0, v.enableVertexAttribArray(e)
            },
            Ou = Du;

        function Iu(e, r) {
            var n = v.fenceSync(e, r);
            if (n) {
                var t = g.getNewId(g.syncs);
                return n.name = t, g.syncs[t] = n, t
            }
            return 0
        }
        var Ru = Iu,
            Mu = (e, r, n, t) => {
                v.framebufferRenderbuffer(e, r, n, g.renderbuffers[t])
            },
            Lu = Mu,
            Wu = (e, r, n, t, a) => {
                v.framebufferTexture2D(e, r, n, g.textures[t], a)
            },
            ju = Wu,
            Uu = (e, r, n, t, a) => {
                v.framebufferTextureLayer(e, r, g.textures[n], t, a)
            },
            Pu = Uu;

        function Gu(e, r) {
            r >>>= 0, g.genObject(e, r, "createBuffer", g.buffers)
        }
        var Vu = Gu;

        function Nu(e, r) {
            r >>>= 0, g.genObject(e, r, "createFramebuffer", g.framebuffers)
        }
        var Ju = Nu;

        function Hu(e, r) {
            r >>>= 0, g.genObject(e, r, "createRenderbuffer", g.renderbuffers)
        }
        var zu = Hu;

        function $u(e, r) {
            r >>>= 0, g.genObject(e, r, "createTexture", g.textures)
        }
        var qu = $u;

        function Xu(e, r) {
            r >>>= 0, g.genObject(e, r, "createVertexArray", g.vaos)
        }
        var Ku = Xu,
            Yu = e => v.generateMipmap(e),
            Qu = Yu,
            Zu = (e, r, n, t, a, i, o, s) => {
                r = g.programs[r];
                var c = v[e](r, n);
                if (c) {
                    var l = s && G(c.name, s, t);
                    a && (m[a >>> 2 >>> 0] = l), i && (m[i >>> 2 >>> 0] = c.size), o && (m[o >>> 2 >>> 0] = c.type)
                }
            };

        function ef(e, r, n, t, a, i, o) {
            return t >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, Zu("getActiveUniform", e, r, n, t, a, i, o)
        }
        var rf = ef;

        function nf(e, r, n, t) {
            if (t >>>= 0, !t) {
                g.recordError(1281);
                return
            }
            if (e = g.programs[e], n == 35393) {
                var a = v.getActiveUniformBlockName(e, r);
                m[t >>> 2 >>> 0] = a.length + 1;
                return
            }
            var i = v.getActiveUniformBlockParameter(e, r, n);
            if (i !== null)
                if (n == 35395)
                    for (var o = 0; o < i.length; o++) m[t + o * 4 >>> 2 >>> 0] = i[o];
                else m[t >>> 2 >>> 0] = i
        }
        var tf = nf,
            af = () => {
                var e = v.getError() || g.lastError;
                return g.lastError = 0, e
            },
            of = af,
            qt = () => {
                var e = Rt(v);
                return e = e.concat(e.map(r => "GL_" + r)), e
            },
            sf = (e, r, n) => {
                if (!r) {
                    g.recordError(1281);
                    return
                }
                var t = void 0;
                switch (e) {
                    case 36346:
                        t = 1;
                        break;
                    case 36344:
                        n != 0 && n != 1 && g.recordError(1280);
                        return;
                    case 34814:
                    case 36345:
                        t = 0;
                        break;
                    case 34466:
                        var a = v.getParameter(34467);
                        t = a ? a.length : 0;
                        break;
                    case 33309:
                        if (g.currentContext.version < 2) {
                            g.recordError(1282);
                            return
                        }
                        t = qt().length;
                        break;
                    case 33307:
                    case 33308:
                        if (g.currentContext.version < 2) {
                            g.recordError(1280);
                            return
                        }
                        t = e == 33307 ? 3 : 0;
                        break
                }
                if (t === void 0) {
                    var i = v.getParameter(e);
                    switch (typeof i) {
                        case "number":
                            t = i;
                            break;
                        case "boolean":
                            t = i ? 1 : 0;
                            break;
                        case "string":
                            g.recordError(1280);
                            return;
                        case "object":
                            if (i === null) switch (e) {
                                case 34964:
                                case 35725:
                                case 34965:
                                case 36006:
                                case 36007:
                                case 32873:
                                case 34229:
                                case 36662:
                                case 36663:
                                case 35053:
                                case 35055:
                                case 36010:
                                case 35097:
                                case 35869:
                                case 32874:
                                case 36389:
                                case 35983:
                                case 35368:
                                case 34068: {
                                    t = 0;
                                    break
                                }
                                default: {
                                    g.recordError(1280);
                                    return
                                }
                            } else if (i instanceof Float32Array || i instanceof Uint32Array || i instanceof Int32Array || i instanceof Array) {
                                for (var o = 0; o < i.length; ++o) switch (n) {
                                    case 0:
                                        m[r + o * 4 >>> 2 >>> 0] = i[o];
                                        break;
                                    case 2:
                                        ee[r + o * 4 >>> 2 >>> 0] = i[o];
                                        break;
                                    case 4:
                                        L[r + o >>> 0] = i[o] ? 1 : 0;
                                        break
                                }
                                return
                            } else try {
                                t = i.name | 0
                            } catch (s) {
                                g.recordError(1280), K(`GL_INVALID_ENUM in glGet${n}v: Unknown object returned from WebGL getParameter(${e})! (error: ${s})`);
                                return
                            }
                            break;
                        default:
                            g.recordError(1280), K(`GL_INVALID_ENUM in glGet${n}v: Native code calling glGet${n}v(${e}) and it returns ${i} of type ${typeof i}!`);
                            return
                    }
                }
                switch (n) {
                    case 1:
                        Se(r, t);
                        break;
                    case 0:
                        m[r >>> 2 >>> 0] = t;
                        break;
                    case 2:
                        ee[r >>> 2 >>> 0] = t;
                        break;
                    case 4:
                        L[r >>> 0] = t ? 1 : 0;
                        break
                }
            };

        function cf(e, r) {
            return r >>>= 0, sf(e, r, 0)
        }
        var lf = cf;

        function uf(e, r, n, t) {
            n >>>= 0, t >>>= 0;
            var a = v.getProgramInfoLog(g.programs[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && t ? G(a, t, r) : 0;
            n && (m[n >>> 2 >>> 0] = i)
        }
        var ff = uf;

        function df(e, r, n) {
            if (n >>>= 0, !n) {
                g.recordError(1281);
                return
            }
            if (e >= g.counter) {
                g.recordError(1281);
                return
            }
            if (e = g.programs[e], r == 35716) {
                var t = v.getProgramInfoLog(e);
                t === null && (t = "(unknown error)"), m[n >>> 2 >>> 0] = t.length + 1
            } else if (r == 35719) {
                if (!e.maxUniformLength)
                    for (var a = v.getProgramParameter(e, 35718), i = 0; i < a; ++i) e.maxUniformLength = Math.max(e.maxUniformLength, v.getActiveUniform(e, i).name.length + 1);
                m[n >>> 2 >>> 0] = e.maxUniformLength
            } else if (r == 35722) {
                if (!e.maxAttributeLength)
                    for (var o = v.getProgramParameter(e, 35721), i = 0; i < o; ++i) e.maxAttributeLength = Math.max(e.maxAttributeLength, v.getActiveAttrib(e, i).name.length + 1);
                m[n >>> 2 >>> 0] = e.maxAttributeLength
            } else if (r == 35381) {
                if (!e.maxUniformBlockNameLength)
                    for (var s = v.getProgramParameter(e, 35382), i = 0; i < s; ++i) e.maxUniformBlockNameLength = Math.max(e.maxUniformBlockNameLength, v.getActiveUniformBlockName(e, i).length + 1);
                m[n >>> 2 >>> 0] = e.maxUniformBlockNameLength
            } else m[n >>> 2 >>> 0] = v.getProgramParameter(e, r)
        }
        var _f = df;

        function mf(e, r, n, t) {
            n >>>= 0, t >>>= 0;
            var a = v.getShaderInfoLog(g.shaders[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && t ? G(a, t, r) : 0;
            n && (m[n >>> 2 >>> 0] = i)
        }
        var pf = mf;

        function gf(e, r, n) {
            if (n >>>= 0, !n) {
                g.recordError(1281);
                return
            }
            if (r == 35716) {
                var t = v.getShaderInfoLog(g.shaders[e]);
                t === null && (t = "(unknown error)");
                var a = t ? t.length + 1 : 0;
                m[n >>> 2 >>> 0] = a
            } else if (r == 35720) {
                var i = v.getShaderSource(g.shaders[e]),
                    o = i ? i.length + 1 : 0;
                m[n >>> 2 >>> 0] = o
            } else m[n >>> 2 >>> 0] = v.getShaderParameter(g.shaders[e], r)
        }
        var vf = gf;

        function bf(e) {
            var r = g.stringCache[e];
            if (!r) {
                switch (e) {
                    case 7939:
                        r = be(qt().join(" "));
                        break;
                    case 7936:
                    case 7937:
                    case 37445:
                    case 37446:
                        var n = v.getParameter(e);
                        n || g.recordError(1280), r = n ? be(n) : 0;
                        break;
                    case 7938:
                        var t = v.getParameter(7938),
                            a = `OpenGL ES 2.0 (${t})`;
                        a = `OpenGL ES 3.0 (${t})`, r = be(a);
                        break;
                    case 35724:
                        var i = v.getParameter(35724),
                            o = /^WebGL GLSL ES ([0-9]\.[0-9][0-9]?)(?:$| .*)/,
                            s = i.match(o);
                        s !== null && (s[1].length == 3 && (s[1] = s[1] + "0"), i = `OpenGL ES GLSL ES ${s[1]} (${i})`), r = be(i);
                        break;
                    default:
                        g.recordError(1280)
                }
                g.stringCache[e] = r
            }
            return r
        }
        var hf = bf;

        function wf(e, r) {
            return r >>>= 0, v.getUniformBlockIndex(g.programs[e], S(r))
        }
        var yf = wf,
            xf = e => parseInt(e),
            Xt = e => e.slice(-1) == "]" && e.lastIndexOf("["),
            Cf = e => {
                var r = e.uniformLocsById,
                    n = e.uniformSizeAndIdsByName,
                    t, a;
                if (!r) {
                    e.uniformLocsById = r = {}, e.uniformArrayNamesById = {};
                    var i = v.getProgramParameter(e, 35718);
                    for (t = 0; t < i; ++t) {
                        var o = v.getActiveUniform(e, t),
                            s = o.name,
                            c = o.size,
                            l = Xt(s),
                            f = l > 0 ? s.slice(0, l) : s,
                            _ = e.uniformIdCounter;
                        for (e.uniformIdCounter += c, n[f] = [c, _], a = 0; a < c; ++a) r[_] = a, e.uniformArrayNamesById[_++] = f
                    }
                }
            };

        function Sf(e, r) {
            if (r >>>= 0, r = S(r), e = g.programs[e]) {
                Cf(e);
                var n = e.uniformLocsById,
                    t = 0,
                    a = r,
                    i = Xt(r);
                i > 0 && (t = xf(r.slice(i + 1)) >>> 0, a = r.slice(0, i));
                var o = e.uniformSizeAndIdsByName[a];
                if (o && t < o[0] && (t += o[1], n[t] = n[t] || v.getUniformLocation(e, r))) return t
            } else g.recordError(1281);
            return -1
        }
        var kf = Sf;

        function Tf(e, r, n) {
            n >>>= 0;
            for (var t = Wr[r], a = 0; a < r; a++) t[a] = m[n + a * 4 >>> 2 >>> 0];
            v.invalidateFramebuffer(e, t)
        }
        var Af = Tf,
            Bf = e => {
                e = g.programs[e], v.linkProgram(e), e.uniformLocsById = 0, e.uniformSizeAndIdsByName = {}
            },
            Ef = Bf,
            Kt = e => {
                switch (e) {
                    case 34962:
                        e = 34964;
                        break;
                    case 34963:
                        e = 34965;
                        break;
                    case 35051:
                        e = 35053;
                        break;
                    case 35052:
                        e = 35055;
                        break;
                    case 35982:
                        e = 35983;
                        break;
                    case 36662:
                        e = 36662;
                        break;
                    case 36663:
                        e = 36663;
                        break;
                    case 35345:
                        e = 35368;
                        break
                }
                var r = v.getParameter(e);
                return r ? r.name | 0 : 0
            },
            Yt = e => {
                switch (e) {
                    case 34962:
                    case 34963:
                    case 36662:
                    case 36663:
                    case 35051:
                    case 35052:
                    case 35882:
                    case 35982:
                    case 35345:
                        return !0;
                    default:
                        return !1
                }
            };

        function Ff(e, r, n, t) {
            var o;
            if (r >>>= 0, n >>>= 0, t & 33) return K("glMapBufferRange access does not support MAP_READ or MAP_UNSYNCHRONIZED"), 0;
            if (!(t & 2)) return K("glMapBufferRange access must include MAP_WRITE"), 0;
            if (!(t & 12)) return K("glMapBufferRange access must include INVALIDATE_BUFFER or INVALIDATE_RANGE"), 0;
            if (!Yt(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glMapBufferRange"), 0;
            var a = J(n),
                i = Kt(e);
            return a ? (i = (o = g.mappedBuffers)[i] ?? (o[i] = {}), i.offset = r, i.length = n, i.mem = a, i.access = t, a) : 0
        }
        var Df = Ff,
            Of = (e, r) => {
                e == 3317 ? g.unpackAlignment = r : e == 3314 && (g.unpackRowLength = r), v.pixelStorei(e, r)
            },
            If = Of,
            Rf = (e, r) => v.polygonOffset(e, r),
            Mf = Rf,
            Lf = (e, r, n) => {
                function t(o, s) {
                    return o + s - 1 & -s
                }
                var a = (g.unpackRowLength || e) * n,
                    i = t(a, g.unpackAlignment);
                return r * i
            },
            Wf = e => {
                var r = {
                    5: 3,
                    6: 4,
                    8: 2,
                    29502: 3,
                    29504: 4,
                    26917: 2,
                    26918: 2,
                    29846: 3,
                    29847: 4
                };
                return r[e - 6402] || 1
            },
            jr = e => (e -= 5120, e == 0 ? L : e == 1 ? W : e == 2 ? te : e == 4 ? m : e == 6 ? ee : e == 5 || e == 28922 || e == 28520 || e == 30779 || e == 30782 ? p : Te),
            Qt = (e, r) => e >>> 31 - Math.clz32(r.BYTES_PER_ELEMENT),
            $e = (e, r, n, t, a) => {
                var i = jr(e),
                    o = Wf(r) * i.BYTES_PER_ELEMENT,
                    s = Lf(n, t, o);
                return i.subarray(Qt(a, i) >>> 0, Qt(a + s, i) >>> 0)
            };

        function jf(e, r, n, t, a, i, o) {
            if (o >>>= 0, v.currentPixelPackBufferBinding) {
                v.readPixels(e, r, n, t, a, i, o);
                return
            }
            var s = $e(i, a, n, t, o);
            if (!s) {
                g.recordError(1280);
                return
            }
            v.readPixels(e, r, n, t, a, i, s)
        }
        var Uf = jf,
            Pf = (e, r, n, t) => v.renderbufferStorage(e, r, n, t),
            Gf = Pf,
            Vf = (e, r, n, t, a) => v.renderbufferStorageMultisample(e, r, n, t, a),
            Nf = Vf,
            Jf = (e, r, n, t) => v.scissor(e, r, n, t),
            Hf = Jf;

        function zf(e, r, n, t) {
            n >>>= 0, t >>>= 0;
            var a = g.getSource(e, r, n, t);
            v.shaderSource(g.shaders[e], a)
        }
        var $f = zf,
            qf = (e, r, n) => v.stencilFunc(e, r, n),
            Xf = qf,
            Kf = e => v.stencilMask(e),
            Yf = Kf,
            Qf = (e, r, n) => v.stencilOp(e, r, n),
            Zf = Qf;

        function ed(e, r, n, t, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texImage2D(e, r, n, t, a, i, o, s, c);
                return
            }
            var l = c ? $e(s, o, t, a, c) : null;
            v.texImage2D(e, r, n, t, a, i, o, s, l)
        }
        var rd = ed;

        function nd(e, r, n, t, a, i, o, s, c, l) {
            if (l >>>= 0, v.currentPixelUnpackBufferBinding) v.texImage3D(e, r, n, t, a, i, o, s, c, l);
            else if (l) {
                var f = jr(c),
                    _ = $e(c, s, t, a * i, l);
                v.texImage3D(e, r, n, t, a, i, o, s, c, _)
            } else v.texImage3D(e, r, n, t, a, i, o, s, c, null)
        }
        var td = nd,
            ad = (e, r, n) => v.texParameterf(e, r, n),
            id = ad;

        function od(e, r, n) {
            n >>>= 0;
            var t = ee[n >>> 2 >>> 0];
            v.texParameterf(e, r, t)
        }
        var sd = od,
            cd = (e, r, n) => v.texParameteri(e, r, n),
            ld = cd,
            ud = (e, r, n, t, a) => v.texStorage2D(e, r, n, t, a),
            fd = ud,
            dd = (e, r, n, t, a, i) => v.texStorage3D(e, r, n, t, a, i),
            _d = dd;

        function md(e, r, n, t, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texSubImage2D(e, r, n, t, a, i, o, s, c);
                return
            }
            var l = c ? $e(s, o, a, i, c) : null;
            v.texSubImage2D(e, r, n, t, a, i, o, s, l)
        }
        var pd = md;

        function gd(e, r, n, t, a, i, o, s, c, l, f) {
            if (f >>>= 0, v.currentPixelUnpackBufferBinding) v.texSubImage3D(e, r, n, t, a, i, o, s, c, l, f);
            else if (f) {
                var _ = jr(l),
                    h = $e(l, c, i, o * s, f);
                v.texSubImage3D(e, r, n, t, a, i, o, s, c, l, h)
            } else v.texSubImage3D(e, r, n, t, a, i, o, s, c, l, null)
        }
        var vd = gd,
            bd = (e, r) => {
                if (e) {
                    var n = e.uniformLocsById[r];
                    return typeof n == "number" && (e.uniformLocsById[r] = n = v.getUniformLocation(e, e.uniformArrayNamesById[r] + (n > 0 ? `[${n}]` : ""))), n
                } else g.recordError(1282)
            },
            hd = e => bd(v.currentProgram, e),
            wd = (e, r) => {
                v.uniform1i(hd(e), r)
            },
            yd = wd,
            xd = (e, r, n) => {
                e = g.programs[e], v.uniformBlockBinding(e, r, n)
            },
            Cd = xd,
            Sd = e => {
                if (!Yt(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glUnmapBuffer"), 0;
                var r = Kt(e),
                    n = g.mappedBuffers[r];
                return !n || !n.mem ? (g.recordError(1282), K("buffer was never mapped in glUnmapBuffer"), 0) : (n.access & 16 || lr(e, n.offset, n.length, n.mem), q(n.mem), n.mem = 0, 1)
            },
            kd = Sd,
            Td = e => {
                e = g.programs[e], v.useProgram(e), v.currentProgram = e
            },
            Ad = Td;

        function Bd(e, r, n, t, a, i) {
            i >>>= 0;
            var o = g.currentContext.clientBuffers[e];
            if (!v.currentArrayBufferBinding) {
                o.size = r, o.type = n, o.normalized = t, o.stride = a, o.ptr = i, o.clientside = !0, o.vertexAttribPointerAdaptor = function(s, c, l, f, _, h) {
                    this.vertexAttribPointer(s, c, l, f, _, h)
                };
                return
            }
            o.clientside = !1, v.vertexAttribPointer(e, r, n, !!t, a, i)
        }
        var Ed = Bd,
            Fd = (e, r, n, t) => v.viewport(e, r, n, t),
            Dd = Fd;

        function Od() {
            const e = typeof he == "function" ? "0x" + he().toString(16) : "?",
                r = typeof self < "u" && self.name ? self.name : "";
            return "[FS-JS][" + e + (r ? " " + r : "") + "]"
        }

        function Zt(e, r, n) {
            const t = S(e),
                a = Od(),
                i = new AbortController;
            return fetch(t, {
                signal: i.signal
            }).then(function(o) {
                return o.ok ? o.arrayBuffer().then(function(s) {
                    return s.byteLength !== n ? (console.warn(a, "size mismatch for", t, "expected=" + n, "got=" + s.byteLength), -1) : (W.set(new Uint8Array(s), r >>> 0), 0)
                }) : -1
            }).catch(function(o) {
                return console.warn(a, "fetch failed:", t, o && o.name === "AbortError" ? "(timeout)" : o), -1
            })
        }
        Zt.isAsync = !0;
        var Id = () => e => (e.set(crypto.getRandomValues(new Uint8Array(e.byteLength))), 0),
            ea = e => (ea = Id())(e);

        function Rd(e, r) {
            return e >>>= 0, r >>>= 0, ea(W.subarray(e >>> 0, e + r >>> 0))
        }
        var Ur = {
                envelopeUrl: "https://sentry-relay.rbxinfra.com/api/26/envelope/?sentry_key=fd31d5d821fe2ac98694d57ca0c93b76&sentry_version=7&sentry_client=roblox-wasm-client/1.0.0",
                sdk: {
                    name: "roblox-wasm-client",
                    version: "1.0.0"
                },
                maxEnvelopeBytes: 61440
            },
            Pr = {
                reported: !1
            };

        function Md() {
            return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, function(e) {
                const r = Math.random() * 16 | 0;
                return (e === "x" ? r : r & 3 | 8).toString(16)
            })
        }
        var Ld = ["_report_crash", "invokeEntryPoint", "handleMessage"];

        function ra(e) {
            if (!e) return [];
            const r = [];
            for (const n of e.split(`
`)) {
                let t = n.match(/at\s+(?:(.+?)\s+\()?[^\s(]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)\)?/);
                if (t) {
                    r.push({
                        funcName: t[1] || "wasm-function[" + t[2] + "]",
                        sourceCode: "wasm-function[" + t[2] + "]",
                        line: parseInt(t[3], 16),
                        column: 0
                    });
                    continue
                }
                if (t = n.match(/at\s+(.+?)\s+\((.+):(\d+):(\d+)\)/), t) {
                    r.push({
                        funcName: t[1],
                        sourceCode: t[2],
                        line: parseInt(t[3]),
                        column: parseInt(t[4])
                    });
                    continue
                }
                if (t = n.match(/at\s+(.+?)\s+\(wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)\)/), t) {
                    r.push({
                        funcName: t[1],
                        sourceCode: "wasm-function[" + t[2] + "]",
                        line: parseInt(t[3], 16),
                        column: 0
                    });
                    continue
                }
                if (t = n.match(/at\s+wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)/), t) {
                    r.push({
                        funcName: "wasm-function[" + t[1] + "]",
                        sourceCode: "wasm-function[" + t[1] + "]",
                        line: parseInt(t[2], 16),
                        column: 0
                    });
                    continue
                }
                if (t = n.match(/^(.+)@wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)/), t) {
                    r.push({
                        funcName: t[1],
                        sourceCode: "wasm-function[" + t[2] + "]",
                        line: parseInt(t[3], 16),
                        column: 0
                    });
                    continue
                }
                t = n.match(/at\s+(.+):(\d+):(\d+)/), t && r.push({
                    funcName: "<anonymous>",
                    sourceCode: t[1],
                    line: parseInt(t[2]),
                    column: parseInt(t[3])
                })
            }
            return r.filter(function(n) {
                return Ld.indexOf(n.funcName) === -1
            })
        }

        function Wd() {
            if (typeof xe > "u" || !xe) return null;
            const e = WebAssembly.Module.customSections(xe, "build_id")[0];
            if (!e) return null;
            const r = new Uint8Array(e);
            let n = 0,
                t = 0;
            for (let o = 0; t < r.length; o += 7) {
                const s = r[t++];
                if (n |= (s & 127) << o, !(s & 128)) break
            }
            if (n < 16 || t + n > r.length) return null;
            let a = "";
            for (const o of r.subarray(t, t + n)) a += o.toString(16).padStart(2, "0");
            return {
                type: "wasm",
                debug_id: a.slice(0, 8) + "-" + a.slice(8, 12) + "-" + a.slice(12, 16) + "-" + a.slice(16, 20) + "-" + a.slice(20, 32),
                code_id: a,
                code_file: "WebClient.wasm"
            }
        }

        function jd(e) {
            if (typeof _sentryDebugIds > "u" || !_sentryDebugIds) return [];
            const r = {};
            for (const t of Object.keys(_sentryDebugIds)) {
                const a = ra(t)[0];
                a && (r[a.sourceCode] = _sentryDebugIds[t])
            }
            const n = [];
            for (const t of e) {
                const a = r[t];
                a && !n.some(function(i) {
                    return i.code_file === t
                }) && n.push({
                    type: "sourcemap",
                    debug_id: a,
                    code_file: t
                })
            }
            return n
        }

        function na(e, r, n, t, a) {
            e !== "LiveTrace" && (Pr.reported = !0);
            const i = E ? "0x" + he().toString(16) : "main",
                o = a || i;
            try {
                const s = Wd(),
                    c = ra(n),
                    l = c.some(function(A) {
                        return A.sourceCode.startsWith("wasm-function[")
                    }),
                    f = c.slice().reverse().map(function(A) {
                        return A.sourceCode.startsWith("wasm-function[") ? s ? {
                            function: A.funcName,
                            platform: "native",
                            instruction_addr: `0x${A.line.toString(16)}`,
                            addr_mode: "rel:0"
                        } : {
                            function: A.funcName,
                            module: A.sourceCode
                        } : {
                            function: A.funcName,
                            filename: A.sourceCode,
                            lineno: A.line,
                            colno: A.column
                        }
                    }),
                    _ = [];
                s && _.push(s), _.push(...jd(c.map(function(A) {
                    return A.sourceCode
                })));
                const h = {};
                for (const A of Object.keys(Ce)) A !== "Token" && A !== "HttpProxy" && A !== "SentryEnvironment" && (h[A] = Ce[A]);
                h.language = t, h["thread.id"] = i, h["thread.name"] = o, l && !s && (h.symbolication = "no-debug-image");
                const T = {
                        rawStack: n
                    },
                    x = {
                        event_id: Md().replace(/-/g, ""),
                        timestamp: Date.now() / 1e3,
                        platform: "javascript",
                        level: e === "LiveTrace" ? "info" : "fatal",
                        environment: Ce.SentryEnvironment || "unknown",
                        release: Ce.AppVersion || Ce.EngineVersion,
                        dist: Ce.RobloxChannel,
                        sdk: Ur.sdk,
                        exception: {
                            values: [{
                                type: e,
                                value: r,
                                stacktrace: {
                                    frames: f
                                }
                            }]
                        },
                        tags: h,
                        extra: T,
                        ..._.length ? {
                            debug_meta: {
                                images: _
                            }
                        } : {}
                    },
                    D = function() {
                        return [JSON.stringify({
                            event_id: x.event_id,
                            sent_at: new Date().toISOString()
                        }), JSON.stringify({
                            type: "event"
                        }), JSON.stringify(x)].join(`
`) + `
`
                    },
                    b = function(A) {
                        return new TextEncoder().encode(A).byteLength > Ur.maxEnvelopeBytes
                    };
                let O = D();
                if (b(O) && (delete T.rawStack, O = D(), console.warn("[CrashReporter] dropped extra.rawStack to fit keepalive size limit")), b(O)) {
                    console.warn("[CrashReporter] Sentry envelope exceeds keepalive size limit");
                    return
                }
                console.log('[CrashReporter] uploading "' + e + '" from thread ' + o + " (" + i + ")"), fetch(Ur.envelopeUrl, {
                    method: "POST",
                    headers: {
                        "Content-Type": "text/plain;charset=UTF-8"
                    },
                    credentials: "omit",
                    body: O,
                    keepalive: !0
                }).then(function(A) {
                    console.log("[CrashReporter] upload status " + A.status + " from thread " + o + " (" + i + ")")
                }).catch(function(A) {
                    console.error("[CrashReporter] upload failed:", A)
                })
            } catch (s) {
                console.error("[CrashReporter] report failed:", s)
            }
        }

        function ta(e, r) {
            return e === "RBXCRASH" || e === "LiveTrace" || e === "RuntimeError" || r.includes("wasm") || r.includes("WebAssembly") ? "wasm" : "javascript"
        }

        function Ud() {
            if (typeof globalThis.addEventListener != "function") return;
            const e = function(r) {
                if (Pr.reported || !(r instanceof Error)) return;
                const n = r.stack || "";
                if (!E && !(r instanceof WebAssembly.RuntimeError) && n.indexOf("wasm-function[") === -1) return;
                let t = !0;
                try {
                    t = Ii() !== 0
                } catch {}
                if (!t) {
                    Pr.reported = !0;
                    return
                }
                na(r.name, r.message, n, ta(r.name, r.message), E ? self.name : "")
            };
            globalThis.addEventListener("error", function(r) {
                e(r.error)
            }), globalThis.addEventListener("unhandledrejection", function(r) {
                e(r.reason)
            }), E || (d.reportEngineError = e)
        }

        function Pd(e, r, n, t, a) {
            const i = S(e),
                o = S(r),
                s = S(n) || new Error().stack || "",
                c = S(t) || ta(i, o);
            na(i, o, s, c, S(a))
        }

        function Gd(e, r) {
            Ce[S(e)] = S(r)
        }
        var Vd = function(e) {
            e >>>= 0;
            var r = (() => {
                var n = u.getJsObject(e);
                return n.size
            })();
            return BigInt(r)
        };

        function Nd(e, r) {
            e >>>= 0, r >>>= 0;
            var n;
            r && (n = {
                label: u.makeStringFromOptionalStringView(r + 4),
                timestampWrites: u.makePassTimestampWrites(p[r + 12 >>> 2 >>> 0])
            });
            var t = u.getJsObject(e),
                a = $r(0);
            return u.Internals.jsObjectInsert(a, t.beginComputePass(n)), a
        }

        function Jd(e, r) {
            e >>>= 0, r >>>= 0;

            function n(l) {
                var f = p[l + 4 >>> 2 >>> 0];
                if (f !== 0) {
                    var _ = p[l + 8 >>> 2 >>> 0];
                    return _ == 4294967295 && (_ = void 0), {
                        view: u.getJsObject(f),
                        depthSlice: _,
                        resolveTarget: u.getJsObject(p[l + 12 >>> 2 >>> 0]),
                        clearValue: u.makeColor(l + 24),
                        loadOp: u.LoadOp[m[l + 16 >>> 2 >>> 0]],
                        storeOp: u.StoreOp[m[l + 20 >>> 2 >>> 0]]
                    }
                }
            }

            function t(l, f) {
                for (var _ = [], h = 0; h < l; ++h) _.push(n(f + 56 * h));
                return _
            }

            function a(l) {
                if (l !== 0) return {
                    view: u.getJsObject(p[l + 4 >>> 2 >>> 0]),
                    depthClearValue: ee[l + 16 >>> 2 >>> 0],
                    depthLoadOp: u.LoadOp[m[l + 8 >>> 2 >>> 0]],
                    depthStoreOp: u.StoreOp[m[l + 12 >>> 2 >>> 0]],
                    depthReadOnly: !!p[l + 20 >>> 2 >>> 0],
                    stencilClearValue: p[l + 32 >>> 2 >>> 0],
                    stencilLoadOp: u.LoadOp[m[l + 24 >>> 2 >>> 0]],
                    stencilStoreOp: u.StoreOp[m[l + 28 >>> 2 >>> 0]],
                    stencilReadOnly: !!p[l + 36 >>> 2 >>> 0]
                }
            }

            function i(l) {
                var f = p[l >>> 2 >>> 0],
                    _ = void 0;
                if (f !== 0) {
                    var h = m[f + 4 >>> 2 >>> 0],
                        T = f;
                    _ = ke(T + 8)
                }
                var x = {
                    label: u.makeStringFromOptionalStringView(l + 4),
                    colorAttachments: t(p[l + 12 >>> 2 >>> 0], p[l + 16 >>> 2 >>> 0]),
                    depthStencilAttachment: a(p[l + 20 >>> 2 >>> 0]),
                    occlusionQuerySet: u.getJsObject(p[l + 24 >>> 2 >>> 0]),
                    timestampWrites: u.makePassTimestampWrites(p[l + 28 >>> 2 >>> 0]),
                    maxDrawCount: _
                };
                return x
            }
            var o = i(r),
                s = u.getJsObject(e),
                c = en(0);
            return u.Internals.jsObjectInsert(c, s.beginRenderPass(o)), c
        }

        function Hd(e, r, n, t, a, i) {
            e >>>= 0, r >>>= 0, n = Q(n), t >>>= 0, a = Q(a), i = Q(i);
            var o = u.getJsObject(e),
                s = u.getJsObject(r),
                c = u.getJsObject(t);
            o.copyBufferToBuffer(s, n, c, a, i)
        }

        function zd(e, r, n, t) {
            e >>>= 0, r >>>= 0, n >>>= 0, t >>>= 0;
            var a = u.getJsObject(e),
                i = u.makeExtent3D(t);
            a.copyTextureToBuffer(u.makeTexelCopyTextureInfo(r), u.makeTexelCopyBufferInfo(n), i)
        }

        function $d(e, r, n, t) {
            e >>>= 0, r >>>= 0, n >>>= 0, t >>>= 0;
            var a = u.getJsObject(e),
                i = u.makeExtent3D(t);
            a.copyTextureToTexture(u.makeTexelCopyTextureInfo(r), u.makeTexelCopyTextureInfo(n), i)
        }

        function qd(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e),
                t = tn(0);
            return u.Internals.jsObjectInsert(t, n.finish()), t
        }

        function Xd(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            r.popDebugGroup()
        }
        var Kd = (e, r) => {
            var n = u.getJsObject(e);
            n.pushDebugGroup(u.makeStringFromStringView(r))
        };

        function Yd(e, r, n, t, a, i) {
            e >>>= 0, r >>>= 0, a >>>= 0, i = Q(i);
            var o = u.getJsObject(e),
                s = u.getJsObject(r),
                c = u.getJsObject(a);
            o.resolveQuerySet(s, n, t, c, i)
        }

        function Qd(e, r, n, t) {
            e >>>= 0;
            var a = u.getJsObject(e);
            a.dispatchWorkgroups(r, n, t)
        }

        function Zd(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            r.end()
        }

        function e_(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            r.popDebugGroup()
        }
        var r_ = (e, r) => {
            var n = u.getJsObject(e);
            n.pushDebugGroup(u.makeStringFromStringView(r))
        };

        function n_(e, r, n, t, a) {
            e >>>= 0, n >>>= 0, t >>>= 0, a >>>= 0;
            var i = u.getJsObject(e),
                o = u.getJsObject(n);
            t == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, t)
        }

        function t_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e),
                t = u.getJsObject(r);
            n.setPipeline(t)
        }
        var a_ = function(e, r) {
            e >>>= 0, r >>>= 0;

            function n(s) {
                var c = p[s + 8 >>> 2 >>> 0],
                    l = p[s + 32 >>> 2 >>> 0],
                    f = p[s + 36 >>> 2 >>> 0],
                    _ = 0;
                u.iterateExtensions(s, {
                    14: x => {
                        _ = p[x + 8 >>> 2 >>> 0]
                    }
                });
                var h;
                if (c) {
                    var T = ke(s + 24);
                    T == -1 && (T = void 0), h = {
                        buffer: u.getJsObject(c),
                        offset: ke(s + 16),
                        size: T
                    }
                } else h = u.getJsObject(l || f || _);
                return {
                    binding: p[s + 4 >>> 2 >>> 0],
                    resource: h
                }
            }

            function t(s, c) {
                for (var l = [], f = 0; f < s; ++f) l.push(n(c + 40 * f));
                return l
            }
            var a = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    layout: u.getJsObject(p[r + 12 >>> 2 >>> 0]),
                    entries: t(p[r + 16 >>> 2 >>> 0], p[r + 20 >>> 2 >>> 0])
                },
                i = u.getJsObject(e),
                o = zr(0);
            return u.Internals.jsObjectInsert(o, i.createBindGroup(a)), o
        };

        function i_(e, r) {
            e >>>= 0, r >>>= 0;

            function n(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    type: u.BufferBindingType[h],
                    hasDynamicOffset: !!p[_ + 8 >>> 2 >>> 0],
                    minBindingSize: ke(_ + 16)
                }
            }

            function t(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    type: u.SamplerBindingType[h]
                }
            }

            function a(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    sampleType: u.TextureSampleType[h],
                    viewDimension: u.TextureViewDimension[m[_ + 8 >>> 2 >>> 0]],
                    multisampled: !!p[_ + 12 >>> 2 >>> 0]
                }
            }

            function i(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    access: u.StorageTextureAccess[h],
                    format: u.TextureFormat[m[_ + 8 >>> 2 >>> 0]],
                    viewDimension: u.TextureViewDimension[m[_ + 12 >>> 2 >>> 0]]
                }
            }

            function o(_) {
                var h = {
                    binding: p[_ + 4 >>> 2 >>> 0],
                    visibility: p[_ + 8 >>> 2 >>> 0],
                    buffer: n(_ + 24),
                    sampler: t(_ + 48),
                    texture: a(_ + 56),
                    storageTexture: i(_ + 72)
                };
                return u.iterateExtensions(_, {
                    13: T => {
                        h.externalTexture = {}
                    }
                }), h
            }

            function s(_, h) {
                for (var T = [], x = 0; x < _; ++x) T.push(o(h + 88 * x));
                return T
            }
            var c = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    entries: s(p[r + 12 >>> 2 >>> 0], p[r + 16 >>> 2 >>> 0])
                },
                l = u.getJsObject(e),
                f = Qr(0);
            return u.Internals.jsObjectInsert(f, l.createBindGroupLayout(c)), f
        }

        function o_(e, r) {
            e >>>= 0, r >>>= 0;
            var n;
            r && (n = {
                label: u.makeStringFromOptionalStringView(r + 4)
            });
            var t = u.getJsObject(e),
                a = Zr(0);
            return u.Internals.jsObjectInsert(a, t.createCommandEncoder(n)), a
        }

        function s_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.makeComputePipelineDesc(r),
                t = u.getJsObject(e),
                a = Kr(0);
            return u.Internals.jsObjectInsert(a, t.createComputePipeline(n)), a
        }

        function c_(e, r) {
            e >>>= 0, r >>>= 0;
            for (var n = p[r + 12 >>> 2 >>> 0], t = p[r + 16 >>> 2 >>> 0], a = [], i = 0; i < n; ++i) a.push(u.getJsObject(p[t + 4 * i >>> 2 >>> 0]));
            var o = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    bindGroupLayouts: a,
                    immediateSize: p[r + 20 >>> 2 >>> 0]
                },
                s = u.getJsObject(e),
                c = rn(0);
            return u.Internals.jsObjectInsert(c, s.createPipelineLayout(o)), c
        }

        function l_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = {
                    type: u.QueryType[m[r + 12 >>> 2 >>> 0]],
                    count: p[r + 16 >>> 2 >>> 0]
                },
                t = u.getJsObject(e),
                a = Jr(0);
            return u.Internals.jsObjectInsert(a, t.createQuerySet(n)), a
        }

        function u_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.makeRenderPipelineDesc(r),
                t = u.getJsObject(e),
                a = on(0);
            return u.Internals.jsObjectInsert(a, t.createRenderPipeline(n)), a
        }

        function f_(e, r) {
            e >>>= 0, r >>>= 0;
            var n;
            r && (n = {
                label: u.makeStringFromOptionalStringView(r + 4),
                addressModeU: u.AddressMode[m[r + 12 >>> 2 >>> 0]],
                addressModeV: u.AddressMode[m[r + 16 >>> 2 >>> 0]],
                addressModeW: u.AddressMode[m[r + 20 >>> 2 >>> 0]],
                magFilter: u.FilterMode[m[r + 24 >>> 2 >>> 0]],
                minFilter: u.FilterMode[m[r + 28 >>> 2 >>> 0]],
                mipmapFilter: u.MipmapFilterMode[m[r + 32 >>> 2 >>> 0]],
                lodMinClamp: ee[r + 36 >>> 2 >>> 0],
                lodMaxClamp: ee[r + 40 >>> 2 >>> 0],
                compare: u.CompareFunction[m[r + 44 >>> 2 >>> 0]],
                maxAnisotropy: Te[r + 48 >>> 1 >>> 0]
            });
            var t = u.getJsObject(e),
                a = Xr(0);
            return u.Internals.jsObjectInsert(a, t.createSampler(n)), a
        }

        function d_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = p[r >>> 2 >>> 0],
                t;
            if (n !== 0) {
                var a = m[n + 4 >>> 2 >>> 0],
                    i = n;
                t = u.TextureViewDimension[m[i + 8 >>> 2 >>> 0]]
            }
            var o = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    size: u.makeExtent3D(r + 28),
                    mipLevelCount: p[r + 44 >>> 2 >>> 0],
                    sampleCount: p[r + 48 >>> 2 >>> 0],
                    dimension: u.TextureDimension[m[r + 24 >>> 2 >>> 0]],
                    format: u.TextureFormat[m[r + 40 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    textureBindingViewDimension: t
                },
                s = p[r + 52 >>> 2 >>> 0];
            if (s) {
                var c = p[r + 56 >>> 2 >>> 0];
                o.viewFormats = Array.from(m.subarray(c >>> 2 >>> 0, c + s * 4 >>> 2 >>> 0), _ => u.TextureFormat[_])
            }
            var l = u.getJsObject(e),
                f = an(0);
            return u.Internals.jsObjectInsert(f, l.createTexture(o)), f
        }

        function __(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e);
            return u.fillLimitStruct(n.limits, r), 1
        }

        function m_(e, r) {
            e >>>= 0;
            var n = u.getJsObject(e);
            return n.features.has(u.FeatureName[r])
        }

        function p_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = p[r >>> 2 >>> 0],
                t = n,
                a = p[t + 8 >>> 2 >>> 0],
                i = Me(a),
                o = i.getContext("webgpu");
            if (!o) return 0;
            o.surfaceLabelWebGPU = u.makeStringFromOptionalStringView(r + 4);
            var s = Yr(0);
            return u.Internals.jsObjectInsert(s, o), s
        }
        var g_ = function(e, r, n) {
            e >>>= 0, r >>>= 0, n >>>= 0;
            var t = u.getJsObject(e),
                a = Array.from(m.subarray(n >>> 2 >>> 0, n + r * 4 >>> 2 >>> 0), i => u.getJsObject(i));
            t.submit(a)
        };

        function v_(e, r, n, t, a) {
            e >>>= 0, r >>>= 0, n = Q(n), t >>>= 0, a >>>= 0;
            var i = u.getJsObject(e),
                o = u.getJsObject(r),
                s = W.subarray(t >>> 0, t + a >>> 0);
            i.writeBuffer(o, n, s, 0, a)
        }

        function b_(e, r, n, t, a, i) {
            e >>>= 0, r >>>= 0, n >>>= 0, t >>>= 0, a >>>= 0, i >>>= 0;
            var o = u.getJsObject(e),
                s = u.makeTexelCopyTextureInfo(r),
                c = u.makeTexelCopyBufferLayout(a),
                l = u.makeExtent3D(i),
                f = W.subarray(n >>> 0, n + t >>> 0);
            o.writeTexture(s, f, c, l)
        }

        function h_(e, r, n, t, a) {
            e >>>= 0, t >>>= 0, a >>>= 0;
            var i = u.getJsObject(e);
            i.draw(r, n, t, a)
        }

        function w_(e, r, n, t, a, i) {
            e >>>= 0, t >>>= 0, i >>>= 0;
            var o = u.getJsObject(e);
            o.drawIndexed(r, n, t, a, i)
        }

        function y_(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            r.end()
        }

        function x_(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            r.popDebugGroup()
        }
        var C_ = (e, r) => {
            var n = u.getJsObject(e);
            n.pushDebugGroup(u.makeStringFromStringView(r))
        };

        function S_(e, r, n, t, a) {
            e >>>= 0, n >>>= 0, t >>>= 0, a >>>= 0;
            var i = u.getJsObject(e),
                o = u.getJsObject(n);
            t == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, t)
        }

        function k_(e, r, n, t, a) {
            e >>>= 0, r >>>= 0, t = Q(t), a = Q(a);
            var i = u.getJsObject(e),
                o = u.getJsObject(r);
            a == -1 && (a = void 0), i.setIndexBuffer(o, u.IndexFormat[n], t, a)
        }

        function T_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e),
                t = u.getJsObject(r);
            n.setPipeline(t)
        }

        function A_(e, r, n, t, a) {
            e >>>= 0;
            var i = u.getJsObject(e);
            i.setScissorRect(r, n, t, a)
        }

        function B_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e);
            n.setStencilReference(r)
        }

        function E_(e, r, n, t, a) {
            e >>>= 0, n >>>= 0, t = Q(t), a = Q(a);
            var i = u.getJsObject(e),
                o = u.getJsObject(n);
            a == -1 && (a = void 0), i.setVertexBuffer(r, o, t, a)
        }

        function F_(e, r, n, t, a, i, o) {
            e >>>= 0;
            var s = u.getJsObject(e);
            s.setViewport(r, n, t, a, i, o)
        }

        function D_(e, r) {
            e >>>= 0, r >>>= 0;
            var n = u.getJsObject(e),
                t = [p[r + 24 >>> 2 >>> 0], p[r + 28 >>> 2 >>> 0]];
            t[0] !== 0 && (n.canvas.width = t[0]), t[1] !== 0 && (n.canvas.height = t[1]);
            var a = {
                    device: u.getJsObject(p[r + 4 >>> 2 >>> 0]),
                    format: u.TextureFormat[m[r + 8 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    alphaMode: u.CompositeAlphaMode[m[r + 40 >>> 2 >>> 0]]
                },
                i = p[r + 32 >>> 2 >>> 0];
            if (i) {
                var o = p[r + 36 >>> 2 >>> 0];
                a.viewFormats = Array.from(m.subarray(o >>> 2 >>> 0, o + i * 4 >>> 2 >>> 0), f => u.TextureFormat[f])
            } {
                var s = p[r >>> 2 >>> 0];
                if (s !== 0) {
                    var c = m[s + 4 >>> 2 >>> 0],
                        l = s;
                    a.colorSpace = u.PredefinedColorSpace[m[l + 8 >>> 2 >>> 0]], a.toneMapping = {
                        mode: u.ToneMappingMode[m[l + 12 >>> 2 >>> 0]]
                    }
                }
            }
            n.configure(a)
        }

        function O_(e, r) {
            e >>>= 0, r >>>= 0;
            var n;
            if (r) {
                var t, a = p[r >>> 2 >>> 0];
                if (a !== 0) {
                    var i = m[a + 4 >>> 2 >>> 0],
                        o = a,
                        s = o + 8,
                        c = u.ComponentSwizzle[m[s >>> 2 >>> 0]] || "r",
                        l = u.ComponentSwizzle[m[s + 4 >>> 2 >>> 0]] || "g",
                        f = u.ComponentSwizzle[m[s + 8 >>> 2 >>> 0]] || "b",
                        _ = u.ComponentSwizzle[m[s + 12 >>> 2 >>> 0]] || "a";
                    t = `${c}${l}${f}${_}`
                }
                var h = p[r + 24 >>> 2 >>> 0],
                    T = p[r + 32 >>> 2 >>> 0];
                n = {
                    label: u.makeStringFromOptionalStringView(r + 4),
                    format: u.TextureFormat[m[r + 12 >>> 2 >>> 0]],
                    dimension: u.TextureViewDimension[m[r + 16 >>> 2 >>> 0]],
                    baseMipLevel: p[r + 20 >>> 2 >>> 0],
                    mipLevelCount: h === 4294967295 ? void 0 : h,
                    baseArrayLayer: p[r + 28 >>> 2 >>> 0],
                    arrayLayerCount: T === 4294967295 ? void 0 : T,
                    aspect: u.TextureAspect[m[r + 36 >>> 2 >>> 0]],
                    usage: p[r + 40 >>> 2 >>> 0],
                    swizzle: t
                }
            }
            var x = u.getJsObject(e),
                D = Hr(0);
            return u.Internals.jsObjectInsert(D, x.createView(n)), D
        }

        function I_(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            return r.depthOrArrayLayers
        }

        function R_(e) {
            e >>>= 0;
            var r = u.getJsObject(e);
            return u.TextureDimension.indexOf(r.dimension)
        }
        var M_ = function(e) {
                e >>>= 0;
                var r = (() => {
                    var n = u.getJsObject(e);
                    return n.usage
                })();
                return BigInt(r)
            },
            Dm = e => {
                try {
                    return e()
                } catch (r) {
                    De(r)
                }
            },
            H = {
                instrumentWasmImports(e) {
                    var r = /^(invoke_.*|__asyncjs__.*)$/;
                    for (let [n, t] of Object.entries(e)) typeof t == "function" && (t.isAsync || r.test(n)) && (e[n] = t = new WebAssembly.Suspending(t))
                },
                instrumentWasmExports(e) {
                    var r = /^(fiber_entry|dispatch_current|_emscripten_check_mailbox|_emscripten_thread_free_data|dispatch_current_timeout_target|__wasm_call_ctors|main_loop_iteration|main|__main_argc_argv)$/;
                    H.asyncExports = new Set;
                    var n = {};
                    for (let [t, a] of Object.entries(e)) typeof a == "function" && r.test(t) && (H.asyncExports.add(a), a = H.makeAsyncFunction(a)), n[t] = a;
                    return n
                },
                asyncExports: null,
                isAsyncExport(e) {
                    return H.asyncExports?.has(e)
                },
                handleAsync: async e => {
                    ve();
                    try {
                        return await e()
                    } finally {
                        _e()
                    }
                },
                handleSleep: e => H.handleAsync(() => new Promise(e)),
                makeAsyncFunction(e) {
                    return WebAssembly.promising(e)
                }
            },
            aa = e => {
                var r = d["_" + e];
                return r
            },
            L_ = (e, r) => {
                L.set(e, r >>> 0)
            },
            W_ = (e, r, n, t, a) => {
                var i = {
                    string: D => {
                        var b = 0;
                        return D != null && D !== 0 && (b = ur(D)), b
                    },
                    array: D => {
                        var b = Ze(D.length);
                        return L_(D, b), b
                    }
                };

                function o(D) {
                    return r === "string" ? S(D) : r === "pointer" ? D >>> 0 : r === "boolean" ? !!D : D
                }
                var s = aa(e),
                    c = [],
                    l = 0;
                if (t)
                    for (var f = 0; f < t.length; f++) {
                        var _ = i[n[f]];
                        _ ? (l || (l = Ye()), c[f] = _(t[f])) : c[f] = t[f]
                    }
                var h = s(...c);

                function T(D) {
                    return l && Qe(l), o(D)
                }
                var x = a?.async;
                return x ? h.then(T) : (h = T(h), h)
            },
            j_ = (e, r, n, t) => {
                var a = !n || n.every(o => o === "number" || o === "boolean"),
                    i = r !== "string";
                return i && a && !t ? aa(e) : (...o) => W_(e, r, n, o, t)
            };
        U.init(), d.requestAnimationFrame = F.requestAnimationFrame, d.pauseMainLoop = F.pause, d.resumeMainLoop = F.resume, F.init(), ae.init(), mc(() => g.newRenderingFrameStarted());
        for (let e = 0; e < 32; ++e) Wr.push(new Array(e));
        Ud();
        {
            to(), d.print && (Ke = d.print);
            var Le = d.preInit;
            if (Le)
                for (typeof Le == "function" && (d.preInit = Le = [Le]); Le.length > 0;) Le.shift()()
        }
        d.cwrap = j_, d.UTF8ToString = S;
        var U_ = [kr, Sn, En, Dn, On, In, Rn, Hn, Kn, Qn, Zn, et, nt, tt, it, st, sr, lt, ft, dt, mt, pt, vt, bt, wt, yt, xt, Ct, St, kt, Tt, At, Bt, Et, Ft, Dt, Lt, Wt, jt, Ut, Pt, Gt, Vt, Nt, Jt, Ht, zt, $t],
            Gr = {
                9165958: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9166015: e => {
                    window.__resolveGameExit({
                        reason: S(e)
                    })
                },
                9166075: () => window.__wasmPreInitTime || 0,
                9166117: e => {
                    window.__onExperienceLeft && window.__onExperienceLeft(e)
                },
                9166183: e => {
                    window.__onDefaultLoadingScreenRemoved && window.__onDefaultLoadingScreenRemoved(e)
                },
                9166275: (e, r) => {
                    setTimeout(function() {
                        window.__resolveGameExit({
                            reason: S(e)
                        })
                    }, r)
                },
                9166367: (e, r, n, t, a) => {
                    var i = {};
                    i.kind = e ? "failure" : "status", i.source = r == 1 ? "join" : r == 2 ? "teleport" : "gui-service", i.message = S(n), i.errorCode = t >= 0 ? t : null, i.statusCode = a >= 0 ? a : null, window.__onEngineLoadingStatus(i)
                },
                9166653: () => navigator.webdriver ? 1 : 0,
                9166693: e => {
                    window.__clearSessionExitMarker && window.__clearSessionExitMarker(S(e))
                },
                9166785: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9166842: e => {
                    window.__resolveGameExit({
                        reason: "teleport_failed",
                        statusCode: e
                    })
                },
                9166919: () => performance.now(),
                9166949: e => {
                    window.__onExperienceJoined && window.__onExperienceJoined(e)
                },
                9167019: () => {
                    var e = performance.now(),
                        r = window.__wasmPreInitTime || 0;
                    console.log("[WASM-TIMING] main() entered: +" + (e - r).toFixed(1) + "ms from preInit")
                },
                9167184: () => {
                    window.__resolveGameExit({
                        reason: "leave"
                    })
                },
                9167235: e => {
                    window.__resolveGameExit({
                        reason: "join_failed",
                        statusCode: e
                    })
                },
                9167308: () => {
                    if (window.__rbxTabPrompt) return;
                    const e = "padding:10px 16px;border:0;border-radius:8px;color:#fff;font:600 14px Arial,sans-serif;cursor:pointer;";
                    window.__rbxTabPrompt = {
                        blockedMessage: "The browser blocked the new tab. Allow pop-ups for this site, then try again.",
                        create(r) {
                            const n = document.createElement("div");
                            n.setAttribute("role", "dialog"), n.setAttribute("aria-modal", "true"), n.style.cssText = "position:fixed;inset:0;z-index:1000;display:flex;align-items:center;justify-content:center;background:rgba(0,0,0,.72);font-family:Arial,sans-serif;";
                            const t = document.createElement("div");
                            t.style.cssText = "width:min(420px,calc(100% - 32px));box-sizing:border-box;padding:24px;border-radius:12px;background:#232527;color:#fff;box-shadow:0 16px 48px rgba(0,0,0,.45);";
                            const a = document.createElement("div");
                            a.style.cssText = "font-size:20px;font-weight:700;line-height:1.3;margin-bottom:8px;overflow-wrap:anywhere;";
                            const i = document.createElement("div");
                            i.style.cssText = "font-size:14px;line-height:1.45;color:#c7cbce;margin-bottom:20px;overflow-wrap:anywhere;";
                            const o = document.createElement("div");
                            o.setAttribute("role", "alert"), o.style.cssText = "display:none;margin-bottom:14px;color:#ffb8b8;font-size:13px;line-height:1.4;";
                            const s = document.createElement("div");
                            s.style.cssText = "display:flex;justify-content:flex-end;gap:10px;";
                            const c = document.createElement("button");
                            c.type = "button", c.style.cssText = e + "background:#4b4d50;";
                            const l = document.createElement("button");
                            l.type = "button", l.style.cssText = e + "background:#335fff;", s.append(c, l), t.append(a, i, o, s), n.appendChild(t);
                            const f = {
                                setText(_) {
                                    _.heading !== void 0 && (a.textContent = _.heading), _.description !== void 0 && (i.textContent = _.description), _.cancelLabel !== void 0 && (c.textContent = _.cancelLabel), _.openLabel !== void 0 && (l.textContent = _.openLabel ?? "", l.style.display = _.openLabel === null ? "none" : "")
                                },
                                showError(_) {
                                    o.textContent = _, o.style.display = "block"
                                },
                                hideError() {
                                    o.style.display = "none"
                                },
                                show() {
                                    n.isConnected || document.body.appendChild(n), n.style.display = "flex"
                                },
                                hide() {
                                    n.style.display = "none"
                                },
                                remove() {
                                    n.remove()
                                },
                                isShown() {
                                    return n.isConnected && n.style.display !== "none"
                                },
                                focus() {
                                    (l.style.display === "none" ? c : l).focus()
                                }
                            };
                            return f.setText(r), c.onclick = () => r.onCancel(), l.onclick = () => r.onOpen(), document.body.appendChild(n), f
                        }
                    }
                },
                9170287: (e, r, n, t, a, i, o) => {
                    const s = S(e),
                        c = S(r),
                        l = n,
                        f = t,
                        _ = a,
                        h = i,
                        T = o;
                    console.log("[WebView JS] js_create_webview called:", {
                        url: s,
                        title: c,
                        isVisible: l,
                        showBackButton: f
                    }), window.__rbxGenericChallengeListenerInstalled || (window.addEventListener("message", function(A) {
                        let I;
                        try {
                            I = new URL(A.origin).hostname
                        } catch {
                            return
                        }
                        if (!I.endsWith(".roblox.com") && !I.endsWith(".rbxcdn.com") && !I.endsWith(".robloxlabs.com") && !I.endsWith(".rbx.com")) return;
                        const z = A.data && A.data.genericChallengeResponse;
                        if (!z) return;
                        console.log("[WebView JS] relaying genericChallengeResponse:", z.type, z.data);
                        const P = JSON.stringify({
                                moduleID: "Navigation",
                                functionName: "navigateToFeature",
                                params: {
                                    params: {
                                        feature: z.type,
                                        data: z.data
                                    }
                                }
                            }),
                            R = re(P);
                        if (R >= h) {
                            console.warn("[WebView JS] genericChallengeResponse too large, dropping:", R);
                            return
                        }
                        G(P, _, h), d._webview_on_message()
                    }), window.__rbxGenericChallengeListenerInstalled = !0);
                    let x = document.getElementById("rbx-webview-container");
                    if (x) console.log("[WebView JS] Using existing webview container");
                    else {
                        console.log("[WebView JS] Creating new webview container"), x = document.createElement("div"), x.id = "rbx-webview-container", x.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 1000; display: flex; flex-direction: column; background: rgba(0, 0, 0, 0.8);";
                        const A = document.createElement("div");
                        A.id = "rbx-webview-titlebar", A.style.cssText = "display: flex; align-items: center; justify-content: space-between; padding: 8px 16px; background: #333; color: white; font-family: sans-serif; font-size: 14px; min-height: 40px; box-sizing: border-box;";
                        const I = document.createElement("span");
                        I.id = "rbx-webview-title", I.style.cssText = "flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;";
                        const z = document.createElement("button");
                        z.id = "rbx-webview-close", z.textContent = "\u2715", z.style.cssText = "background: #555; border: none; color: white; width: 32px; height: 32px; border-radius: 4px; cursor: pointer; font-size: 16px; margin-left: 16px;", z.onmouseover = function() {
                            z.style.background = "#777"
                        }, z.onmouseout = function() {
                            z.style.background = "#555"
                        }, z.onclick = function() {
                            x.style.display = "none";
                            const R = document.getElementById("rbx-webview-iframe");
                            R && (R.src = "about:blank"), d._webview_on_close(Number(x.dataset.rbxStep), 0)
                        }, A.appendChild(I), A.appendChild(z);
                        const P = document.createElement("iframe");
                        P.id = "rbx-webview-iframe", P.style.cssText = "flex: 1; border: none; background: white;", P.setAttribute("sandbox", "allow-scripts allow-same-origin allow-forms allow-popups"), P.addEventListener("load", function() {
                            console.log("[WebView JS] iframe loaded successfully, src:", P.src)
                        }), P.addEventListener("error", function(R) {
                            console.error("[WebView JS] iframe load error:", R)
                        }), x.appendChild(A), x.appendChild(P), document.body.appendChild(x), console.log("[WebView JS] Container appended to document body")
                    }
                    x.dataset.rbxStep = String(T);
                    const D = document.getElementById("rbx-webview-title"),
                        b = document.getElementById("rbx-webview-iframe"),
                        O = document.getElementById("rbx-webview-close");
                    D && (D.textContent = c || ""), b ? s && s.length > 0 ? (console.log("[WebView JS] Setting iframe src to:", s), b.src = s) : console.log("[WebView JS] Not setting iframe src, url is empty or null") : console.error("[WebView JS] iframe element not found!"), O && (O.style.display = f ? "block" : "none"), console.log("[WebView JS] Setting container visibility:", l ? "flex" : "none"), x.style.display = l ? "flex" : "none"
                },
                9174771: (e, r, n, t) => {
                    const a = window.__rbxWebViewTabState;
                    if (!a || a.completed) return;
                    const i = (e ? S(e) : "") || null,
                        o = r ? S(r) : null,
                        s = i !== null && i !== a.url;
                    if (i !== null && (a.url = i), o !== null && (a.title = o, a.tab || a.resetToOpenStep()), s && a.tab && (a.closeTab(), a.resetToOpenStep()), !!n) {
                        if (t) {
                            a.showPrompt();
                            return
                        }
                        a.hidePrompt(), a.tab && !a.tab.closed && (a.closeTab(), a.resetToOpenStep())
                    }
                },
                9175362: () => {
                    const e = window.__rbxWebViewTabState;
                    e && typeof e.dispose == "function" && e.dispose()
                },
                9175476: (e, r, n, t) => {
                    const a = S(e),
                        i = S(r),
                        o = !!n,
                        s = t,
                        c = window.__rbxWebViewTabState;
                    c && typeof c.dispose == "function" && c.dispose();
                    const l = {
                        step: s,
                        url: a,
                        title: i,
                        prompt: null,
                        tab: null,
                        completed: !1,
                        closeTab() {
                            if (this.tab && !this.tab.closed) try {
                                this.tab.close()
                            } catch {}
                        },
                        dispose() {
                            this.completed || (this.completed = !0, this.closeTab(), this.prompt.remove(), window.__rbxWebViewTabState === this && (window.__rbxWebViewTabState = null))
                        },
                        finish(f) {
                            this.completed || (this.dispose(), d._webview_on_close(this.step, f ? 1 : 0))
                        },
                        resetToOpenStep() {
                            this.tab = null, this.prompt.hideError(), this.prompt.setText({
                                heading: this.title || "Continue in a new tab",
                                description: "This step opens the requested page in a separate browser tab. Return here when it is complete.",
                                cancelLabel: "Cancel",
                                openLabel: "Open in new tab"
                            }), this.prompt.isShown() && this.prompt.focus()
                        },
                        showPrompt() {
                            this.prompt.show(), this.prompt.focus()
                        },
                        hidePrompt() {
                            this.prompt.hide()
                        },
                        openTab() {
                            this.prompt.hideError();
                            const f = window.open(this.url, "_blank");
                            if (!f) {
                                this.prompt.showError(window.__rbxTabPrompt.blockedMessage);
                                return
                            }
                            this.tab = f, this.prompt.setText({
                                heading: "Complete this step in the other tab",
                                description: "Gameplay will remain blocked until you return here and select Done.",
                                cancelLabel: "Done",
                                openLabel: null
                            }), this.prompt.focus()
                        }
                    };
                    l.prompt = window.__rbxTabPrompt.create({
                        onCancel: () => l.finish(!l.tab),
                        onOpen: () => l.openTab()
                    }), window.__rbxWebViewTabState = l, o || l.hidePrompt(), l.resetToOpenStep()
                },
                9177271: (e, r, n, t, a, i) => {
                    const o = e ? S(e) : null,
                        s = r ? S(r) : null,
                        c = n,
                        l = t,
                        f = a,
                        _ = i;
                    console.log("[WebView JS] js_mutate_webview called:", {
                        url: o,
                        title: s,
                        hasVisibility: c,
                        isVisible: l,
                        hasBackButton: f,
                        showBackButton: _
                    });
                    const h = document.getElementById("rbx-webview-container");
                    if (!h) {
                        console.warn("[WebView JS] mutate called but container doesn't exist!");
                        return
                    }
                    const T = document.getElementById("rbx-webview-title"),
                        x = document.getElementById("rbx-webview-iframe"),
                        D = document.getElementById("rbx-webview-close");
                    T && s && s.length > 0 && (console.log("[WebView JS] Setting title to:", s), T.textContent = s), x && o && o.length > 0 && (console.log("[WebView JS] Mutating iframe src to:", o), x.src = o), D && f && (D.style.display = _ ? "block" : "none"), c && (console.log("[WebView JS] Mutating visibility to:", l ? "flex" : "none"), h.style.display = l ? "flex" : "none")
                },
                9178462: () => {
                    console.log("[WebView JS] js_close_webview called");
                    const e = document.getElementById("rbx-webview-container");
                    if (e) {
                        console.log("[WebView JS] Hiding container and clearing iframe"), e.style.display = "none";
                        const r = document.getElementById("rbx-webview-iframe");
                        r && (r.src = "about:blank")
                    } else console.warn("[WebView JS] close called but container doesn't exist")
                },
                9178892: () => {
                    const e = document.getElementById("canvas");
                    e ? document.fullscreenElement ? (console.log("Exiting fullscreen"), document.exitFullscreen()) : (console.log("Requesting fullscreen"), e.requestFullscreen()) : console.log("#canvas element not found. Aborting fullscreen request.")
                },
                9179218: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: S(e),
                        errorMessage: S(r)
                    })
                },
                9179334: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: S(e),
                        errorMessage: S(r)
                    })
                },
                9179450: (e, r) => {
                    const n = e,
                        t = r,
                        a = navigator.userAgentData ? navigator.userAgentData.platform === "Android" : /Android/i.test(navigator.userAgent);
                    return console.log("[FMOD] DSP buffer size override " + (a && t ? "ON" : "OFF") + " (android=" + (a ? "yes" : "no") + ", bufferSize=" + n + (n !== 0 && !t ? " invalid" : "") + ")"), a ? 1 : 0
                },
                9179912: () => (contextForCheck = new(window.AudioContext || window.webkitAudioContext), contextForCheck ? (retValue = 0, self.AudioWorkletNode && contextForCheck.audioWorklet.addModule && (retValue = 1), contextForCheck.close(), delete contextForCheck, retValue) : 0),
                9180201: () => {
                    mStartInterval && clearInterval(mStartInterval), mStopInterval && clearInterval(mStopInterval), mSuspendInterval && clearInterval(mSuspendInterval), mResumeInterval && clearInterval(mResumeInterval), mWorkletNode && (mWorkletNodeConnected && mWorkletNode.disconnect(), mWorkletNode.port.onmessage = null, delete mWorkletNode), mContext && (mContext.close(), delete mContext)
                },
                9180619: () => {
                    mModuleLoading || (mModuleLoading = !0, mAddModuleRef++, mContext.resume().then(function() {
                        mContext.audioWorklet.addModule(mUrl).then(function() {
                            mAddModuleRef === 1 && (mWorkletNode = new AudioWorkletNode(mContext, "audio-processor", {
                                outputChannelCount: [mSpeakerChannelCount]
                            }), mModulePolling = !1, URL.revokeObjectURL(mUrl), mWorkletNode ? mSharedArrayBuffers ? mWorkletNode.port.postMessage(mFastpathPayload) : (mWorkletNode.port.postMessage(mOutputData), mWorkletNode.port.onmessage = function(e) {
                                FMOD_JS_MixerSlowpathFunction(), mWorkletNode.port.postMessage(mOutputData)
                            }) : console.log("Error when creating AudioWorkletNode: Null object")), mAddModuleRef--
                        }).catch(function(e) {
                            mModulePolling = !1, mAddModuleRef--, console.log("Error when opening audio processor "), console.log(e)
                        })
                    }).catch(function(e) {
                        mModulePolling = !1, mAddModuleRef--, console.log("Error with mContext.resume()"), console.log(e)
                    }))
                },
                9181623: () => {
                    window.waitForAudioWorklet = function(e, r) {
                        var n = null;
                        if (e()) n = setInterval(function() {
                            e() || (r(), clearInterval(n))
                        }, 50);
                        else return r(), null;
                        return n
                    }
                },
                9181895: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9182096: () => (mContext && mContext.resume(), mWorkletNode),
                9182158: (e, r, n, t) => {
                    const a = e,
                        i = r,
                        o = n,
                        s = t;
                    var c = ee.subarray(a / 4 >>> 0, a / 4 + i * o >>> 0);
                    const l = o * s * i;
                    for (var f = 0; f < o; f++) {
                        const h = f * i + l;
                        for (var _ = 0; _ < i; _++) mOutputData[_ + h] = c[_ * o + f]
                    }
                },
                9182682: (e, r) => {
                    mSpeakerChannelCount = e;
                    const n = r;
                    return mUrl = null, mOutputData = null, mSharedArrayBuffers = !1, self.SharedArrayBuffer && self.crossOriginIsolated && (mSharedArrayBuffers = !0), !mSharedArrayBuffers || (mUrl = d.audioProcessorUrl, !mUrl) ? -1 : (mOutputData = null, mModulePolling = !0, mSharedArrayBuffers)
                },
                9183065: () => {
                    mStartInterval && (clearInterval(mStartInterval), mStartInterval = null), mStopInterval && (clearInterval(mStopInterval), mStopInterval = null), mModulePolling = !1, mWorkletNode && mWorkletNodeConnected && (mWorkletNode.disconnect(), mWorkletNodeConnected = !1)
                },
                9183351: (e, r, n) => {
                    const t = e,
                        a = r,
                        i = n;
                    for (var o = ee.subarray(t / 4 >>> 0, t / 4 + a * i >>> 0), s = 0; s < i; s++) {
                        const l = s * a;
                        for (var c = 0; c < a; c++) mOutputData[c + l] = o[c * i + s]
                    }
                },
                9183771: e => (e || (mAddModuleRef = 0), self.AudioWorkletNode ? mContext.audioWorklet.addModule ? (FMOD_JS_MixerSlowpathFunction = d.cwrap("FMOD_JS_MixerSlowpathFunction", "void", []), FMOD_JS_MixerFastpathFunction = d.cwrap("FMOD_JS_MixerFastpathFunction", "void", ["number"]), mContext.sampleRate) : -2 : -1),
                9184164: () => {
                    mStartInterval = waitForAudioWorklet(function() {
                        return mWorkletNode === null && mModulePolling
                    }, function() {
                        mWorkletNode && (mWorkletNode.connect(mContext.destination), mWorkletNodeConnected = !0)
                    })
                },
                9184382: (e, r, n, t) => {
                    mFastpathPayload = {}, mFastpathPayload.heapBuffer = ee.buffer, mFastpathPayload.dataOffset = e, mFastpathPayload.syncOffset = r, mFastpathPayload.channelCount = n, mFastpathPayload.bufferSize = t
                },
                9184593: () => (mWorkletNode = null, mModulePolling = !1, mModuleLoading = !1, mStartInterval = null, mStopInterval = null, mSuspendInterval = null, mResumeInterval = null, mWorkletNodeConnected = !1, mContext = new(window.AudioContext || window.webkitAudioContext), mContext ? (mContext.destination.channelCount = mContext.destination.maxChannelCount, mContext.destination.maxChannelCount) : 0),
                9185008: () => {
                    mContext && mContext.suspend()
                },
                9185050: () => {
                    context.suspend()
                },
                9185073: (e, r) => {
                    _as_script_node = context.createScriptProcessor(r, 0, e)
                },
                9185137: (e, r, n, t) => {
                    for (var a = ee.subarray(e / 4 >>> 0, e / 4 + n * t >>> 0), i = 0; i < t; i++)
                        for (var o = _as_output_buffer.getChannelData(i), s = 0; s < n; s++) o[s + r] = a[s * t + i]
                },
                9185412: () => (context = new(window.AudioContext || window.webkitAudioContext), context ? (FMOD_JS_MixFunction = d.cwrap("FMOD_JS_MixFunction", "void", ["number"]), context.sampleRate) : 0),
                9185618: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9185819: () => {
                    _as_script_node.connect(context.destination), _as_script_node.onaudioprocess = function(e) {
                        _as_output_buffer = e.outputBuffer, FMOD_JS_MixFunction(_as_output_buffer.getChannelData(0).length)
                    }
                },
                9186057: () => {
                    _as_script_node.disconnect(context.destination)
                },
                9186110: () => {
                    context.resume()
                },
                9186132: () => d.preinitializedWebGPUDevice.rbxDeviceLost ? 1 : 0,
                9186206: () => {
                    const e = d.preinitializedWebGPUDevice;
                    e.rbxDeviceLost = !1, e.lost.then(function(r) {
                        e.rbxDeviceLost = !0, console.error("[WebGPU] Device LOST:", r.reason, r.message)
                    })
                },
                9186433: () => d.preinitializedWebGPUDevice ? 1 : 0,
                9186490: (e, r) => {
                    d.saveIxpSettings && d.saveIxpSettings(S(e, r))
                },
                9186568: e => {
                    console.warn("[wasm-cors] engine sent non-allowlisted request header: " + S(e))
                },
                9186665: () => typeof wasmOffsetConverter < "u",
                9186722: (e, r, n, t) => {
                    const i = S(e).split(/[\/]/).pop() || "MicroProfilerDump.html";
                    if (globalThis.__downloadMicroProfile) {
                        const o = W.slice(r, r + n),
                            s = t ? "application/octet-stream" : "text/html;charset=utf-8";
                        globalThis.__downloadMicroProfile(o, i, s)
                    } else console.error("[MicroProfile] browser download helper is unavailable")
                },
                9187131: () => d.getRandomValue(),
                9187167: () => {
                    if (d.getRandomValue === void 0) try {
                        var e = typeof window == "object" ? window : self,
                            r = typeof e.crypto < "u" ? e.crypto : e.msCrypto;
                        r = r === void 0 ? t : r;
                        var n = function() {
                            var i = new Uint32Array(1);
                            return r.getRandomValues(i), i[0] >>> 0
                        };
                        n(), d.getRandomValue = n
                    } catch {
                        try {
                            var t = require("crypto"),
                                a = function() {
                                    var o = t.randomBytes(4);
                                    return (o[0] << 24 | o[1] << 16 | o[2] << 8 | o[3]) >>> 0
                                };
                            a(), d.getRandomValue = a
                        } catch {
                            throw "No secure random number generator found"
                        }
                    }
                }
            };

        function ia(e, r, n) {
            return H.handleAsync(async () => {
                const t = n === 1 / 0 ? void 0 : n,
                    a = Atomics.waitAsync(m, e >> 2, r, t);
                if (a.async) {
                    const i = await a.value;
                    return i === "ok" ? 0 : i === "not-equal" ? 1 : 2
                }
                return a.value === "ok" ? 0 : a.value === "not-equal" ? 1 : 2
            })
        }
        ia.sig = "iiid";

        function Om(e, r, n, t, a, i) {
            return H.handleAsync(async () => {
                try {
                    const o = n ? "image/png" : "image/jpeg";
                    let s = 0,
                        c = 0,
                        l = 0;
                    if (typeof ImageDecoder == "function" && await ImageDecoder.isTypeSupported(o)) {
                        const _ = new ImageDecoder({
                                data: W.subarray(e >>> 0, e + r >>> 0),
                                type: o,
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            }),
                            h = await _.decode();
                        s = h.image.codedWidth, c = h.image.codedHeight;
                        const T = s * c * 4;
                        if (l = J(T), !l) return h.image.close(), _.close(), -1;
                        await h.image.copyTo(W.subarray(l >>> 0, l + T >>> 0), {
                            format: "RGBA",
                            colorSpace: "srgb"
                        }), h.image.close(), _.close()
                    }
                    if (!l) {
                        const f = new Blob([W.subarray(e >>> 0, e + r >>> 0)], {
                                type: o
                            }),
                            _ = await createImageBitmap(f, {
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            });
                        s = _.width, c = _.height;
                        const T = new OffscreenCanvas(s, c).getContext("2d", {
                            willReadFrequently: !0
                        });
                        T.drawImage(_, 0, 0);
                        const x = T.getImageData(0, 0, s, c),
                            D = s * c * 4;
                        if (l = J(D), !l) return _.close(), -1;
                        W.set(x.data, l >>> 0), _.close()
                    }
                    return m[t >>> 2] = s, m[a >>> 2] = c, m[i >>> 2] = l, 0
                } catch (o) {
                    return console.warn("[image_decode] browser decode failed:", o), -1
                }
            })
        }

        function oa() {
            return d && typeof d.isMobileDevice == "function" ? d.isMobileDevice() : /Mobi|Android/i.test(navigator.userAgent)
        }
        oa.sig = "i";

        function sa() {
            const e = d.lastPointerType;
            return e === "touch" ? !1 : e !== "pen" ? !0 : (d.penFiresTouchEvents === null && d.penContactActive && (d.penFiresTouchEvents = !1), d.penFiresTouchEvents === !1)
        }
        sa.sig = "i";

        function ca() {
            var e = !1;
            return "maxTouchPoints" in navigator && (e = navigator.maxTouchPoints > 0), e
        }
        ca.sig = "i";

        function la() {
            return d && typeof d.getEffectiveDevicePixelRatio == "function" ? d.getEffectiveDevicePixelRatio() : window.devicePixelRatio || 1
        }
        la.sig = "d";

        function ua() {
            return matchMedia("(pointer: fine)").matches
        }
        ua.sig = "i";

        function fa() {
            return !matchMedia("(hover: none), (pointer: coarse)").matches
        }
        fa.sig = "i";

        function da() {
            return matchMedia("(hover: none), (pointer: coarse)").matches
        }
        da.sig = "i";

        function _a(e) {
            C.keyEvent || (C.keyEvent = e)
        }
        _a.sig = "vi";

        function ma() {
            d.lastPointerType = "mouse", d.penFiresTouchEvents = null, d.penContactActive = !1;
            const e = r => {
                d.lastPointerType = r.pointerType, r.pointerType === "pen" && (r.type === "pointerdown" ? d.penContactActive = !0 : (r.type === "pointerup" || r.type === "pointercancel") && (d.penContactActive = !1))
            };
            for (const r of ["pointerover", "pointerenter", "pointerdown", "pointermove", "pointerup", "pointercancel", "pointerout", "pointerleave"]) window.addEventListener(r, e, {
                capture: !0,
                passive: !0
            });
            window.addEventListener("touchstart", () => {
                d.lastPointerType === "pen" && (d.penFiresTouchEvents = !0)
            }, {
                capture: !0,
                passive: !0
            })
        }
        ma.sig = "v";

        function pa() {
            if (!d._mainLoopChan) {
                var e = new MessageChannel;
                d._mainLoopChan = e;
                var r = 1,
                    n = 0;
                e.port1.onmessage = async function() {
                    var t = performance.now() - n;
                    t < r && await new Promise(function(a) {
                        setTimeout(a, r - t)
                    }), n = performance.now();
                    try {
                        await d._main_loop_iteration()
                    } catch (a) {
                        console.error("main_loop_iteration threw", a), d.reportEngineError?.(a), a instanceof WebAssembly.RuntimeError && d.markEngineFaulted?.()
                    }
                    e.port2.postMessage(0)
                }, e.port2.postMessage(0)
            }
        }
        pa.sig = "v";

        function ga(e, r) {
            const i = window.__rbxLinkingPrompt;
            i && (i.remove(), window.__rbxLinkingPrompt = null);
            let o = null;
            try {
                o = new URL(S(e))
            } catch {}
            if (!o || o.protocol !== "https:" && o.protocol !== "http:") return console.warn("[Linking] openURL rejected a URL that is not http(s)"), 0;
            const s = () => {
                const f = window.open(o.href, "_blank");
                if (!f) return !1;
                try {
                    f.opener = null
                } catch {}
                return !0
            };
            if (navigator.userActivation && navigator.userActivation.isActive && s()) return 1;
            const c = f => {
                    l.remove(), window.__rbxLinkingPrompt === l && (window.__rbxLinkingPrompt = null), d._linking_on_prompt_result(r, f ? 1 : 0)
                },
                l = window.__rbxTabPrompt.create({
                    heading: "Open link in a new tab",
                    description: `This opens ${o.hostname} in a new browser tab.`,
                    cancelLabel: "Cancel",
                    openLabel: "Open",
                    onCancel: () => c(!1),
                    onOpen: () => {
                        s() ? c(!0) : l.showError(window.__rbxTabPrompt.blockedMessage)
                    }
                });
            return window.__rbxLinkingPrompt = l, l.focus(), 2
        }
        ga.sig = "iii";

        function va(e, r) {
            const n = S(e);
            async function t() {
                if (typeof WebTransport != "function") return "unsupported";
                let a;
                try {
                    a = new WebTransport(n, {
                        allowPooling: !1,
                        requireUnreliable: !0
                    })
                } catch (o) {
                    return o.name === "SyntaxError" ? "invalid_url" : "failed"
                }
                a.closed.catch(() => {});
                let i;
                try {
                    return await Promise.race([a.ready.then(() => "succeeded"), new Promise(o => {
                        i = setTimeout(() => o("timed_out"), r)
                    })])
                } catch {
                    return "failed"
                } finally {
                    clearTimeout(i), a.close()
                }
            }
            t().then(a => {
                d.webTransportProbeResult = a, console.info("[WebTransport probe]", a)
            })
        }
        va.sig = "vii";

        function ba() {
            return performance.now()
        }
        ba.sig = "d";

        function ha() {
            return document.visibilityState === "visible" ? 1 : 0
        }
        ha.sig = "i";

        function wa() {
            return window.__webClientWasmCacheState || 0
        }
        wa.sig = "i";

        function ya(e, r) {
            const n = d.webTransportProbeResult;
            return n ? (G(n, e, r), delete d.webTransportProbeResult, !0) : !1
        }
        ya.sig = "iii";

        function xa() {
            const e = d.currentInput;
            e && e.focus()
        }
        xa.sig = "v";

        function Ca(e, r, n, t) {
            const a = d.inputContainer,
                i = d.currentInput;
            a && i ? (a.style.left = `${e}px`, a.style.top = `${r}px`, a.style.width = `${n}px`, a.style.height = `${t}px`, i.style.width = `${n}px`, i.style.maxHeight = `${t}px`) : console.error("Could not find current text input to update.")
        }
        Ca.sig = "vffff";

        function Sa(e) {
            d.pendingBytes && W.set(d.pendingBytes, e >>> 0)
        }
        Sa.sig = "vi";

        function ka() {
            d.currentInput && (d.currentInput.style.display = "none", d.currentInput = null)
        }
        ka.sig = "v";

        function Ta(e) {
            const r = d.inputContainer;
            r && (r.style.alignItems = S(e))
        }
        Ta.sig = "vi";

        function Aa(e) {
            const r = d.inputContainer,
                n = d.currentInput;
            r && n && (e ? (n.style.background = "none", r.style.zIndex = 100) : (n.style.background = "white", r.style.zIndex = -100))
        }
        Aa.sig = "vi";

        function Ba(e, r, n, t, a, i) {
            const o = S(e),
                s = window.__wasmLoaderContext.engineBase + S(r),
                c = d.currentInput;
            if (!c) {
                console.warn(`[WebKeyboard] setup_font: no current text input for ${o}`);
                return
            }
            const l = `rbx-${o}`,
                f = n > 0 ? n : 400;
            if (c.style.fontFamily = `"${l}", sans-serif`, c.style.fontWeight = `${f}`, c.style.fontSize = `${t}px`, c.style.fontStyle = a ? "italic" : "normal", l in d.fontMap) return;
            const _ = performance.now(),
                h = {
                    weight: `${f}`,
                    style: a ? "italic" : "normal"
                },
                T = i ? fetch(s).then(x => {
                    if (!x.ok) throw new Error(`HTTP ${x.status}`);
                    return x.arrayBuffer()
                }).then(x => new FontFace(l, x, h).load()) : new FontFace(l, `url(${JSON.stringify(s)})`, h).load();
            d.fontMap[l] = T.then(x => (document.fonts.add(x), x), x => {
                delete d.fontMap[l];
                const D = Array.from(document.fonts).map(b => `${b.family}:${b.status}`);
                console.error(`[WebKeyboard] font load failed name=${l} url=${s} after ${Math.round(performance.now()-_)}ms`, x, `page font faces: ${D.join(", ")}`)
            })
        }
        Ba.sig = "viiifii";

        function Ea(e) {
            const r = document.getElementById("canvas"),
                n = d.inputContainer;
            r && n && (r.style.transform = `translateY(${e}px)`, n.style.transform = `translateY(${e}px)`)
        }
        Ea.sig = "vf";

        function Fa(e, r, n, t) {
            const a = d.currentInput;
            if (a) {
                const i = Math.floor(e * 255),
                    o = Math.floor(r * 255),
                    s = Math.floor(n * 255);
                a.style.color = `rgb(${i} ${o} ${s} / ${t})`
            }
        }
        Fa.sig = "vffff";

        function Da(e, r, n) {
            const t = d.currentInput;
            if (t) {
                const a = S(e),
                    i = d.encoder.encode(a),
                    o = d.decoder.decode(i.subarray(0, r)).length,
                    s = n == r ? o : d.decoder.decode(i.subarray(0, n)).length;
                t.value = a, t.selectionStart = o, t.selectionEnd = s
            } else console.error("Could not find current text input to update.")
        }
        Da.sig = "viii";

        function Oa(e, r, n) {
            var t = S(e),
                a = null;
            t == "text" || t == "no-suggestions" ? (!r && !n ? (a = d.inputElement, a.type = "text") : a = d.textAreaElement, t == "no-suggestions" ? (a.setAttribute("autocomplete", "off"), a.setAttribute("autocorrect", "off"), a.setAttribute("spellcheck", "false")) : (a.removeAttribute("autocomplete"), a.removeAttribute("autocorrect"), a.removeAttribute("spellcheck"))) : (a = d.inputElement, a.type = t), a.tagName === "TEXTAREA" && (a.rows = r ? 2 : 1), a.style.display = "block", d.currentInput = a, d.currentInputMultiline = r
        }
        Oa.sig = "viii";

        function Ia() {
            const e = d.inputContainer,
                r = d.currentInput;
            e && r && (e.style.zIndex = -100, r.blur())
        }
        Ia.sig = "v";

        function Ra(e) {
            const r = d.currentInput;
            r && (r.style.textAlign = S(e))
        }
        Ra.sig = "vi";

        function Ma(e, r) {
            const n = S(e),
                t = (window.__rbxShareRequest || 0) + 1;
            window.__rbxShareRequest = t;
            const a = window.__rbxSharePrompt;
            a && (a.remove(), window.__rbxSharePrompt = null);
            const i = r !== 0 && typeof navigator.share == "function" && (typeof navigator.canShare != "function" || navigator.canShare({
                    text: n
                })),
                o = () => navigator.clipboard.writeText(n),
                s = _ => _ && _.name === "AbortError",
                c = _ => _ && _.name === "InvalidStateError",
                l = _ => _ && _.name === "NotAllowedError",
                f = _ => {
                    if (window.__rbxShareRequest !== t) return;
                    const h = () => {
                            D.remove(), window.__rbxSharePrompt === D && (window.__rbxSharePrompt = null)
                        },
                        T = () => o().then(h, () => D.showError("The browser blocked copying to the clipboard.")),
                        x = () => navigator.share({
                            text: n
                        }).then(h, b => {
                            if (!c(b)) {
                                if (s(b)) {
                                    h();
                                    return
                                }
                                T()
                            }
                        }),
                        D = window.__rbxTabPrompt.create({
                            heading: _ ? "Share" : "Copy to clipboard",
                            description: n,
                            cancelLabel: "Cancel",
                            openLabel: _ ? "Share" : "Copy",
                            onCancel: h,
                            onOpen: _ ? x : T
                        });
                    window.__rbxSharePrompt = D, D.focus()
                };
            if (i) {
                navigator.share({
                    text: n
                }).catch(_ => {
                    if (!(s(_) || c(_))) {
                        if (l(_)) {
                            f(!0);
                            return
                        }
                        o().catch(() => f(!1))
                    }
                });
                return
            }
            o().catch(() => f(!1))
        }
        Ma.sig = "vii";

        function La(e, r, n, t, a) {
            return H.handleAsync(async () => (d.resumptions == null && (d.resumptions = {}), d.updateStackLimits || (d.updateStackLimits = function(i, o) {
                d._set_stack_limits(i, o), d.___set_stack_limits && d.___set_stack_limits(i, o)
            }), new Promise(i => {
                d.resumptions[e] = [i, d._get_stack_ptr(), d._get_stack_base(), d._get_stack_end()], d.updateStackLimits(r, n), d._set_stack_ptr(r), d._fiber_entry(e, t, a).catch(o => {
                    if (d._pendingFiberDestroys > 0) {
                        d._pendingFiberDestroys--;
                        return
                    }
                    throw o
                })
            })))
        }
        La.sig = "iiiiii";

        function Wa(e, r) {
            if (e != r) return new Promise(n => {
                e != 0 && (d.resumptions[e] = [n, d._get_stack_ptr(), d._get_stack_base(), d._get_stack_end()]);
                const t = d.resumptions[r];
                delete d.resumptions[r], d.updateStackLimits(t[2], t[3]), d._set_stack_ptr(t[1]), t[0](e)
            })
        }
        Wa.sig = "iii";

        function ja(e) {
            const r = d.resumptions[e];
            delete d.resumptions[e], d._pendingFiberDestroys = (d._pendingFiberDestroys || 0) + 1, r[0](0)
        }
        ja.sig = "vi";

        function Ua(e, r, n) {
            globalThis.rbxOpfsWithHandle || (e >= 0 && !globalThis.asyncFileHandleCache && (globalThis.asyncFileHandleCache = new Map), globalThis.rbxOpfsDirPrefix = "rbx-storage-", globalThis.rbxOpfsDir = async function(t, a) {
                return await (await navigator.storage.getDirectory()).getDirectoryHandle(globalThis.rbxOpfsDirPrefix + a, {
                    create: t
                })
            }, globalThis.rbxOpfsCategoryDirs = async function(t) {
                const a = globalThis.rbxOpfsDirPrefix,
                    i = [];
                for await (const [o, s] of t.entries()) s.kind === "directory" && o.startsWith(a) && i.push([o.slice(a.length), s]);
                return i
            }, globalThis.rbxOpfsSplit = function(t) {
                const a = t.indexOf("/");
                return [t.slice(0, a), t.slice(a + 1)]
            }, globalThis.rbxOpfsWithHandle = async function(t, a, i, o) {
                let s = globalThis.asyncFileHandleCache ? globalThis.asyncFileHandleCache.get(t) : void 0,
                    c;
                if (s) try {
                    c = await s.getFile()
                } catch {
                    globalThis.asyncFileHandleCache.delete(t), s = void 0
                }
                if (!s) {
                    const [l, f] = globalThis.rbxOpfsSplit(t), _ = await globalThis.rbxOpfsDir(a, l);
                    let h = !1;
                    if (a) try {
                        await _.getFileHandle(f, {
                            create: !1
                        })
                    } catch {
                        h = !0
                    }
                    s = await _.getFileHandle(f, {
                        create: a
                    }), c = i ? await s.getFile() : void 0;
                    let T;
                    try {
                        T = await o(s, c)
                    } catch (x) {
                        if (h) try {
                            await _.removeEntry(f)
                        } catch {}
                        throw x
                    }
                    if (globalThis.asyncFileHandleCache) {
                        if (e > 0 && globalThis.asyncFileHandleCache.size >= e) {
                            const x = globalThis.asyncFileHandleCache.keys();
                            for (; globalThis.asyncFileHandleCache.size > e * r / 100;) globalThis.asyncFileHandleCache.delete(x.next().value)
                        }
                        globalThis.asyncFileHandleCache.set(t, s)
                    }
                    return T
                }
                return await o(s, c)
            }, n && typeof FileSystemSyncAccessHandle < "u" && (globalThis.rbxOpfsSyncRead = async function(t, a, i) {
                let o;
                try {
                    const [s, c] = globalThis.rbxOpfsSplit(t);
                    o = await (await (await globalThis.rbxOpfsDir(!1, s)).getFileHandle(c, {
                        create: !1
                    })).createSyncAccessHandle({
                        mode: "read-only"
                    })
                } catch (s) {
                    return s && s.name === "NotFoundError" ? a : null
                }
                try {
                    return i(o)
                } catch {
                    return null
                } finally {
                    try {
                        o.close()
                    } catch {}
                }
            }))
        }
        Ua.sig = "viii";

        function Pa(e) {
            return H.handleAsync(async () => {
                try {
                    const r = S(e);
                    return await globalThis.rbxOpfsWithHandle(r, !1, !0, (t, a) => a.size) | 0
                } catch {
                    return 0
                }
            })
        }
        Pa.sig = "ii";

        function Ga(e) {
            return H.handleAsync(async () => {
                try {
                    const r = S(e),
                        [n, t] = globalThis.rbxOpfsSplit(r);
                    return (await (await (await globalThis.rbxOpfsDir(!1, n)).getFileHandle(t, {
                        create: !1
                    })).getFile()).size > 0 ? 1 : 0
                } catch {
                    return 0
                }
            })
        }
        Ga.sig = "ii";

        function Va(e, r, n) {
            return H.handleAsync(async () => {
                try {
                    if (n <= 0) return 0;
                    const t = S(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(t, -1, s => {
                            const c = Math.min(s.getSize(), n);
                            return c == 0 ? 0 : s.read(W.subarray(r >>> 0, r + c >>> 0), {
                                at: 0
                            })
                        });
                        if (o !== null) return o
                    }
                    const a = await globalThis.rbxOpfsWithHandle(t, !1, !0, (o, s) => {
                        const c = Math.min(s.size, n);
                        return c == 0 ? null : s.slice(0, c).arrayBuffer()
                    });
                    if (a === null) return 0;
                    const i = new Uint8Array(a, 0, Math.min(a.byteLength, n));
                    return W.set(i, r >>> 0), i.length
                } catch {
                    return -1
                }
            })
        }
        Va.sig = "iiii";

        function Na(e, r, n) {
            return H.handleAsync(async () => {
                try {
                    if (n <= 0 || r === 0) return 0;
                    const t = S(e),
                        a = W.slice(r, r + n);
                    return await globalThis.rbxOpfsWithHandle(t, !0, !1, async i => {
                        const o = await i.createWritable();
                        let s = !1;
                        try {
                            await o.write(a), await o.close(), s = !0
                        } finally {
                            if (!s) try {
                                await o.abort()
                            } catch {}
                        }
                    }), 1
                } catch (t) {
                    return console.error("rbx_opfs_set failed:", t), t && t.name === "NoModificationAllowedError" ? -1 : 0
                }
            })
        }
        Na.sig = "iiii";

        function Ja(e, r) {
            return H.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const n = await navigator.storage.getDirectory(),
                        t = [];
                    let a = 0;
                    for (const [c, l] of await globalThis.rbxOpfsCategoryDirs(n))
                        for await (const [f, _] of l.entries()) if (_.kind === "file") {
                            const h = await _.getFile();
                            if (h.size === 0) continue;
                            a += h.size, t.push(c + "/" + f)
                        } if (t.length === 0) return 0;
                    const i = t.join(`
`),
                        o = re(i) + 1,
                        s = J(o);
                    if (s === 0) return 0;
                    try {
                        G(i, s, o)
                    } catch {
                        return q(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = t.length, s
                } catch (n) {
                    return console.error("rbx_opfs_list failed:", n), 0
                }
            })
        }
        Ja.sig = "iii";

        function Ha(e, r, n, t) {
            const a = globalThis.syncFileHandleCache;
            if (!a) return -1;
            const i = S(e),
                o = a.get(i);
            if (!o || !o.acc) return -1;
            try {
                const s = o.acc.getSize();
                return n >= s ? 0 : o.acc.read(W.subarray(r >>> 0, r + t >>> 0), {
                    at: n
                })
            } catch {
                try {
                    o.acc.close()
                } catch {}
                return o.acc = null, -1
            }
        }
        Ha.sig = "iiiii";

        function za(e) {
            return H.handleAsync(async () => {
                try {
                    const r = S(e),
                        [n, t] = globalThis.rbxOpfsSplit(r);
                    return await (await globalThis.rbxOpfsDir(!1, n)).removeEntry(t), globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(r), 1
                } catch {
                    return 0
                }
            })
        }
        za.sig = "ii";

        function $a(e, r, n, t) {
            return H.handleAsync(async () => {
                N[n >>> 3] = 0, m[t >>> 2] = 0;
                try {
                    const a = S(e);
                    let i;
                    try {
                        i = await globalThis.rbxOpfsDir(!1, a)
                    } catch {
                        return 0
                    }
                    const o = [];
                    let s = 0,
                        c = 0;
                    for await (const [h, T] of i.entries()) if (T.kind === "file") {
                        const x = await T.getFile();
                        if (x.size === 0) continue;
                        s += x.size, c++, r && o.push(a + "/" + h)
                    }
                    if (N[n >>> 3] = s, m[t >>> 2] = c, o.length === 0) return 0;
                    const l = o.join(`
`),
                        f = re(l) + 1,
                        _ = J(f);
                    if (_ === 0) return m[t >>> 2] = -1, 0;
                    try {
                        G(l, _, f)
                    } catch {
                        return q(_), m[t >>> 2] = -1, 0
                    }
                    return _
                } catch (a) {
                    return console.error("rbx_opfs_category_list failed:", a), N[n >>> 3] = 0, m[t >>> 2] = -1, 0
                }
            })
        }
        $a.sig = "iiiii";

        function qa(e, r) {
            return H.handleAsync(async () => {
                globalThis.syncFileHandleCache || (globalThis.syncFileHandleCache = new Map);
                const n = globalThis.syncFileHandleCache,
                    t = S(e),
                    a = n.get(t);
                if (a) {
                    a.ref++;
                    return
                }
                const i = {
                    acc: null,
                    ref: 1
                };
                n.set(t, i);
                try {
                    const [o, s] = globalThis.rbxOpfsSplit(t), l = await (await globalThis.rbxOpfsDir(!1, o)).getFileHandle(s, {
                        create: !1
                    });
                    if (!r) try {
                        i.acc = await l.createSyncAccessHandle({
                            mode: "read-only"
                        })
                    } catch {}
                } catch {
                    --i.ref <= 0 && n.delete(t)
                }
            })
        }
        qa.sig = "vii";

        function Xa() {
            return H.handleAsync(async () => {
                try {
                    const e = await navigator.storage.getDirectory();
                    try {
                        for (const [r, n] of await globalThis.rbxOpfsCategoryDirs(e)) await e.removeEntry(globalThis.rbxOpfsDirPrefix + r, {
                            recursive: !0
                        })
                    } catch {}
                    return globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.clear(), 1
                } catch (e) {
                    return console.error("rbx_opfs_clear failed:", e), 0
                }
            })
        }
        Xa.sig = "i";

        function Ka() {
            return H.handleAsync(async () => {
                try {
                    return await (await navigator.storage.getDirectory()).removeEntry("rbx-storage", {
                        recursive: !0
                    }), 1
                } catch (e) {
                    return e.name === "NotFoundError" ? 1 : (console.error("rbx_opfs_delete_old_cache failed:", e), 0)
                }
            })
        }
        Ka.sig = "i";

        function Ya(e, r) {
            return H.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const n = S(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(n, 0, s => {
                            const c = s.getSize();
                            if (c === 0) return 0;
                            const l = J(c);
                            if (l === 0) return 0;
                            let f = -1;
                            try {
                                f = s.read(W.subarray(l >>> 0, l + c >>> 0), {
                                    at: 0
                                })
                            } finally {
                                f !== c && q(l)
                            }
                            return f !== c ? null : (m[r >>> 2] = c, l)
                        });
                        if (o !== null) return o
                    }
                    const t = await globalThis.rbxOpfsWithHandle(n, !1, !0, (o, s) => s.arrayBuffer()),
                        a = t.byteLength;
                    if (a === 0) return 0;
                    const i = J(a);
                    if (i === 0) return 0;
                    try {
                        W.set(new Uint8Array(t), i >>> 0)
                    } catch {
                        return q(i), 0
                    }
                    return m[r >>> 2] = a, i
                } catch {
                    return 0
                }
            })
        }
        Ya.sig = "iii";

        function Qa(e, r, n, t, a) {
            return H.handleAsync(async () => {
                try {
                    const i = Math.min(a, n);
                    if (i <= 0) return 0;
                    const o = S(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const l = await globalThis.rbxOpfsSyncRead(o, -1, f => {
                            const _ = f.getSize();
                            if (t >= _) return 0;
                            const h = Math.min(t + i, _) - t;
                            return f.read(W.subarray(r >>> 0, r + h >>> 0), {
                                at: t
                            })
                        });
                        if (l !== null) return l
                    }
                    const s = await globalThis.rbxOpfsWithHandle(o, !1, !0, (l, f) => {
                        if (t >= f.size) return null;
                        const _ = Math.min(t + i, f.size);
                        return f.slice(t, _).arrayBuffer()
                    });
                    if (s === null) return 0;
                    const c = new Uint8Array(s, 0, Math.min(s.byteLength, i));
                    return W.set(c, r >>> 0), c.length
                } catch {
                    return -1
                }
            })
        }
        Qa.sig = "iiiiii";

        function Za(e, r, n, t) {
            return H.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const a = S(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const c = await globalThis.rbxOpfsSyncRead(a, 0, l => {
                            const f = l.getSize();
                            if (n >= f) return 0;
                            const _ = Math.min(n + t, f) - n;
                            if (_ <= 0) return 0;
                            const h = J(_);
                            if (h === 0) return 0;
                            let T = -1;
                            try {
                                T = l.read(W.subarray(h >>> 0, h + _ >>> 0), {
                                    at: n
                                })
                            } finally {
                                T !== _ && q(h)
                            }
                            return T !== _ ? null : (m[r >>> 2] = _, h)
                        });
                        if (c !== null) return c
                    }
                    const i = await globalThis.rbxOpfsWithHandle(a, !1, !0, (c, l) => {
                        if (n >= l.size) return null;
                        const f = Math.min(n + t, l.size);
                        return l.slice(n, f).arrayBuffer()
                    });
                    if (i === null) return 0;
                    const o = i.byteLength;
                    if (o === 0) return 0;
                    const s = J(o);
                    if (s === 0) return 0;
                    try {
                        W.set(new Uint8Array(i), s >>> 0)
                    } catch {
                        return q(s), 0
                    }
                    return m[r >>> 2] = o, s
                } catch {
                    return 0
                }
            })
        }
        Za.sig = "iiiii";

        function ei(e, r) {
            return H.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const n = await navigator.storage.getDirectory(),
                        t = [];
                    let a = 0;
                    for (const [c, l] of await globalThis.rbxOpfsCategoryDirs(n))
                        for await (const [f, _] of l.entries()) if (_.kind === "file") {
                            const h = await _.getFile();
                            if (h.size === 0) continue;
                            a += h.size, t.push(h.size + "	" + c + "/" + f)
                        } if (t.length === 0) return 0;
                    const i = t.join(`
`),
                        o = re(i) + 1,
                        s = J(o);
                    if (s === 0) return 0;
                    try {
                        G(i, s, o)
                    } catch {
                        return q(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = t.length, s
                } catch (n) {
                    return console.error("rbx_opfs_list_sized failed:", n), 0
                }
            })
        }
        ei.sig = "iii";

        function ri(e) {
            return H.handleAsync(async () => {
                try {
                    const r = S(e);
                    if (r.length === 0) return 0;
                    const n = await navigator.storage.getDirectory(),
                        t = new Map;
                    let a = 0;
                    for (const i of r.split(`
`))
                        if (i.length !== 0) try {
                            const [o, s] = globalThis.rbxOpfsSplit(i);
                            let c = t.get(o);
                            c || (c = await globalThis.rbxOpfsDir(!1, o), t.set(o, c)), await c.removeEntry(s), globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(i), a++
                        } catch {}
                    return a
                } catch (r) {
                    return console.error("rbx_opfs_remove_batch failed:", r), 0
                }
            })
        }
        ri.sig = "ii";

        function ni(e) {
            const r = globalThis.syncFileHandleCache;
            if (!r) return;
            const n = S(e),
                t = r.get(n);
            if (t && --t.ref <= 0) {
                if (t.acc) try {
                    t.acc.close()
                } catch {}
                r.delete(n)
            }
        }
        ni.sig = "vi";

        function ti(e) {
            q(e)
        }
        ti.sig = "vi";

        function ai() {
            const e = d.rbxKeyboardLayout;
            return e === void 0 ? 0 : e === null ? -1 : 1
        }
        ai.sig = "i";

        function ii(e, r, n) {
            const t = d.rbxKeyboardLayout.get(S(e)) || "",
                a = t.toLocaleUpperCase();
            G(a.length === t.length ? a : t, r, n)
        }
        ii.sig = "viii";

        function oi() {
            const e = typeof navigator < "u" ? navigator.keyboard : void 0;
            if (!e || typeof e.getLayoutMap != "function") {
                d.rbxKeyboardLayout = null;
                return
            }
            d.rbxKeyboardLayout = void 0;
            try {
                e.getLayoutMap().then(function(r) {
                    d.rbxKeyboardLayout = r
                }, function() {
                    d.rbxKeyboardLayout = null
                })
            } catch {
                d.rbxKeyboardLayout = null
            }
        }
        oi.sig = "v";

        function si(e, r) {
            const n = d.__rbxWasmRna,
                t = n && n.findConn(e);
            t && t.resumeStreamRead && t.resumeStreamRead(r)
        }
        si.sig = "vii";

        function ci(e, r) {
            const n = d.__rbxWasmRna,
                t = n && n.findConn(e),
                a = t && t.streams.get(r);
            if (a && (a.cancelled = !0, a.paused = !0, a.pendingChunk = null, a.pendingChunkOffset = 0), a && a.reader && a.reader.cancel) try {
                a.reader.cancel()
            } catch {} else if (a && a.readable && a.readable.cancel) try {
                a.readable.cancel()
            } catch {}
        }
        ci.sig = "vii";

        function li(e, r) {
            const n = d.__rbxWasmRna,
                t = Number(e) >>> 0,
                a = n && n.findConn(e);
            if (!a || !a.transport || !a.isActive()) return;
            const i = {
                writer: null,
                ready: null,
                writeChain: Promise.resolve(),
                writeClosed: !1
            };

            function o(s) {
                return s ? (i.writer = s.getWriter(), a.fixConnOwnership && !a.isActive() ? (i.writer.abort().catch(() => {}), null) : i.writer) : null
            }
            a.fixConnOwnership ? (i.failWrite = function(s) {
                !a.isActive() || i.writeClosed || (i.writeClosed = !0, console.error("[WASM-RNA] JS send stream failed id=" + t + " streamId=" + r + " error=" + String(s)), n.queueDeferredCallback({
                    kind: "streamWriteError",
                    id: t,
                    streamId: r
                }))
            }, i.ready = Promise.resolve().then(() => !a.isActive() || i.writeClosed ? null : a.transport.createUnidirectionalStream()).then(o).catch(s => (i.failWrite(s), null))) : (i.ready = a.transport.createUnidirectionalStream().then(o), i.ready.catch(() => {})), a.streams.set(r, i)
        }
        li.sig = "vii";

        function ui(e, r, n, t, a) {
            const i = d.__rbxWasmRna,
                o = Number(e) >>> 0,
                s = i && i.findConn(e);

            function c(f) {
                i && i.queueDeferredCallback && (!s || !s.fixConnOwnership || s.isActive()) && i.queueDeferredCallback({
                    kind: f,
                    id: o,
                    datagramHi: t,
                    datagramLo: a
                })
            }
            if (!s || !s.transport || !s.transport.datagrams || s.closed) {
                c("datagramLost");
                return
            }
            if (s.datagramWritableCompatEnabled && !s.datagramWriter) try {
                const f = s.transport.datagrams;
                typeof f.createWritable == "function" && (s.datagramWriter = f.createWritable().getWriter())
            } catch {}
            s.datagramWriter || (s.datagramWriter = s.transport.datagrams.writable.getWriter());
            const l = new Uint8Array(n);
            l.set(d.HEAPU8.subarray(r, r + n)), s.datagramWriter.write(l).then(() => {
                c("datagramAcked")
            }).catch(() => {
                c("datagramLost")
            })
        }
        ui.sig = "viiiii";

        function fi(e, r, n, t) {
            const a = d.__rbxWasmRna,
                i = Number(e) >>> 0,
                o = a && a.findConn(e),
                s = o && o.streams.get(r);

            function c(f) {
                a && a.queueDeferredCallback && a.queueDeferredCallback(f)
            }
            if (!o || !s || !o.isActive() || o.fixConnOwnership && s.writeClosed) {
                c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                });
                return
            }
            const l = new Uint8Array(t);
            l.set(d.HEAPU8.subarray(n, n + t)), s.writeChain = s.writeChain.catch(() => {}).then(async () => {
                if (o.fixConnOwnership && (!o.isActive() || s.writeClosed)) return;
                const f = await s.ready;
                o.fixConnOwnership && (!f || !o.isActive() || s.writeClosed) || (await f.write(l), (!o.fixConnOwnership || o.isActive() && !s.writeClosed) && c({
                    kind: "streamWriteSuccess",
                    id: i,
                    streamId: r,
                    bytesWritten: t
                }))
            }).catch(f => {
                o.fixConnOwnership ? s.failWrite(f) : (console.error("[WASM-RNA] JS stream write failed id=" + i + " streamId=" + r + " len=" + t + " error=" + String(f)), c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                }))
            })
        }
        fi.sig = "viiii";

        function di(e) {
            const r = d.__rbxWasmRna,
                n = r && r.findConn(e);
            if (n) {
                n.reportHandshake && n.reportHandshake(!1, !1);
                try {
                    n.closed = !0, n.transport && n.transport.close({
                        closeCode: 0,
                        reason: ""
                    })
                } catch {}
            }
        }
        di.sig = "vi";

        function _i(e) {
            const r = d.__rbxWasmRna,
                n = Number(e) >>> 0,
                t = r && r.findConn(e);
            if (t) {
                t.reportHandshake && t.reportHandshake(!1, !1), t.closed = !0;
                try {
                    t.transport && t.transport.close({
                        closeCode: 0,
                        reason: ""
                    })
                } catch {}
                r.conns.delete(n)
            }
            Promise.resolve().then(() => {
                r && r.queueDeferredCallback && r.queueDeferredCallback({
                    kind: "closeComplete",
                    id: n
                })
            })
        }
        _i.sig = "vi";

        function mi(e, r) {
            const n = d.__rbxWasmRna,
                t = Number(e) >>> 0,
                a = n && n.findConn(e),
                i = a && a.streams.get(r);
            i && (i.writeClosed = !0, i.writeChain = (i.writeChain || Promise.resolve()).catch(() => {}).then(async () => {
                try {
                    const o = await i.ready;
                    (!a.fixConnOwnership || o && a.isActive()) && await o.close()
                } catch (o) {
                    console.error("[WASM-RNA] JS stream writer close failed id=" + t + " streamId=" + r + " error=" + (o && o.name) + ":" + (o && o.message))
                }
            }))
        }
        mi.sig = "vii";

        function pi(e, r) {
            const n = d.__rbxWasmRna,
                t = n && n.findConn(e),
                a = t && t.streams.get(r);
            a && (a.paused = !0)
        }
        pi.sig = "vii";

        function gi(e, r, n) {
            const t = d.__rbxWasmRna,
                a = t && t.findConn(e);
            a && a.onReceiveRingConsumed && !a.closed && a.onReceiveRingConsumed(r, n)
        }
        gi.sig = "viii";

        function vi(e, r, n, t, a, i, o, s, c, l, f, _, h, T) {
            const x = S(r),
                D = [];
            for (let k = 0; k < t; ++k) D.push(S(p[(n >> 2) + k >>> 0]));
            const b = d.__rbxWasmRna || (d.__rbxWasmRna = {
                conns: new Map
            });
            b.findConn || (b.findConn = function(k) {
                return b.conns.get(Number(k) >>> 0)
            }), b.pendingCallbacks = b.pendingCallbacks || [];
            const O = Number(e) >>> 0;

            function A(k) {
                return {
                    name: k && k.name,
                    message: k && k.message,
                    source: k && k.source,
                    streamErrorCode: k && k.streamErrorCode,
                    stack: k && k.stack,
                    value: String(k)
                }
            }

            function I(k) {
                const w = A(k);
                return "name=" + w.name + " message=" + w.message + " source=" + w.source + " streamErrorCode=" + w.streamErrorCode + " value=" + w.value + " stack=" + w.stack
            }

            function z(k) {
                if (!l) return 0;
                const w = k && k.streamErrorCode;
                return Number.isInteger(w) && w > 0 && w <= 4294967295 ? w : 0
            }
            if (b.queueDeferredCallback || (b.queueDeferredCallback = function(k) {
                    b.pendingCallbacks.push(k), b.schedulePendingCallbackDrain()
                }), b.drainPendingCallbacks || (b.drainPendingCallbacks = async function() {
                    if (b.drainingPendingCallbacks || !b.pendingCallbacks || b.pendingCallbacks.length === 0) return;
                    b.drainingPendingCallbacks = !0;
                    const k = b.pendingCallbacks;
                    b.pendingCallbacks = [];
                    async function w(y, j) {
                        const Y = d[y];
                        return typeof Y == "function" ? (await Y.apply(null, j), !0) : !1
                    }
                    try {
                        for (const y of k) try {
                            switch (y.kind) {
                                case "handshake":
                                    await w("rbx_wasm_rna_on_handshake", [y.id, y.isCompleted, y.hasError, y.errorName, y.errorSource, y.streamErrorCode, y.closeCode]);
                                    break;
                                case "connectSuccess":
                                    await w("rbx_wasm_rna_on_connect_success", [y.id, y.maxDatagramSize]);
                                    break;
                                case "connectError":
                                    await w("rbx_wasm_rna_on_connect_error", [y.id]);
                                    break;
                                case "closeComplete":
                                    await w("rbx_wasm_rna_on_close_complete", [y.id]);
                                    break;
                                case "connectionClosed":
                                    await w("rbx_wasm_rna_on_connection_closed", [y.id, y.closeCode, y.serializedReasonClass, y.hasSerializedStateReason]);
                                    break;
                                case "streamAccepted":
                                    await w("rbx_wasm_rna_on_stream_accepted", [y.id, y.streamId]);
                                    break;
                                case "receiveRingSlot":
                                    await w("rbx_wasm_rna_on_receive_ring_slot", [y.id, y.receiveKind, y.streamId, y.slotIndex, y.dataLen]);
                                    break;
                                case "streamFin":
                                    await w("rbx_wasm_rna_on_stream_fin", [y.id, y.streamId]);
                                    break;
                                case "streamError":
                                    await w("rbx_wasm_rna_on_stream_error", [y.id, y.streamId, y.streamErrorCode || 0]);
                                    break;
                                case "streamWriteSuccess":
                                    await w("rbx_wasm_rna_on_stream_write_success", [y.id, y.streamId, y.bytesWritten]);
                                    break;
                                case "streamWriteError":
                                    await w("rbx_wasm_rna_on_stream_write_error", [y.id, y.streamId]);
                                    break;
                                case "datagramAcked":
                                    await w("rbx_wasm_rna_on_datagram_acked", [y.id, y.datagramHi, y.datagramLo]);
                                    break;
                                case "datagramLost":
                                    await w("rbx_wasm_rna_on_datagram_lost", [y.id, y.datagramHi, y.datagramLo]);
                                    break;
                                case "connectionStats":
                                    await w("rbx_wasm_rna_on_connection_stats", [y.id].concat(y.values));
                                    break;
                                default:
                                    console.error("[WASM-RNA] JS unknown deferred callback kind=" + y.kind);
                                    break
                            }
                        } catch (j) {
                            if (console.error("[WASM-RNA] JS deferred callback failed kind=" + y.kind + " error=" + I(j)), y.kind === "receiveRingSlot" && y.receiveKind === 0) try {
                                await w("rbx_wasm_rna_on_stream_error", [y.id, y.streamId, 0])
                            } catch (Y) {
                                console.error("[WASM-RNA] JS deferred stream error callback failed error=" + I(Y))
                            }
                        }
                    } finally {
                        b.drainingPendingCallbacks = !1, b.pendingCallbacks.length !== 0 && b.schedulePendingCallbackDrain()
                    }
                }), !b.schedulePendingCallbackDrain) {
                const k = new MessageChannel;
                b.callbackDrainChannel = k, b.callbackDrainScheduled = !1, b.schedulePendingCallbackDrain = function() {
                    b.callbackDrainScheduled || (b.callbackDrainScheduled = !0, k.port2.postMessage(0))
                }, k.port1.onmessage = async function() {
                    b.callbackDrainScheduled = !1;
                    try {
                        await b.drainPendingCallbacks()
                    } catch (w) {
                        console.error("[WASM-RNA] JS callback drain failed error=" + I(w))
                    }
                }
            }

            function P(k) {
                b.queueDeferredCallback(k)
            }

            function R(k) {
                const w = atob(k),
                    y = new Uint8Array(w.length);
                for (let j = 0; j < w.length; ++j) y[j] = w.charCodeAt(j);
                return y
            }

            function mr(k) {
                if (typeof k != "string") return null;
                if (k.startsWith("RBX1:")) return k.length === 13 && /^RBX1:[0-9a-f]{8}$/.test(k) ? parseInt(k.slice(5), 16) : 0;
                const w = new TextEncoder().encode(k);
                if (w.byteLength < 8) return null;
                for (let y = 0; y < 4; ++y)
                    if (w[y] > 127) return 0;
                return w[0] * 16777216 + (w[1] << 16) + (w[2] << 8) + w[3] >>> 0
            }
            if (typeof WebTransport > "u") {
                console.error("[WASM-RNA] JS WebTransport is unavailable"), P({
                    kind: "connectError",
                    id: O
                });
                return
            }
            const B = {
                transport: null,
                streams: new Map,
                datagramWriter: null,
                nextIncomingStreamId: 3,
                closed: !1,
                fixConnOwnership: !!f,
                receiveDataPtr: Number(a),
                receiveHeadPtr: Number(i),
                receiveTailPtr: Number(o),
                receiveSlotSize: Number(s),
                receiveSlotCount: Number(c),
                droppedDatagrams: 0
            };
            _ && (B.datagramWritableCompatEnabled = !0), b.conns.set(O, B), B.isCurrentConnection = () => b.conns.get(O) === B, B.isActive = () => !B.closed && (!B.fixConnOwnership || B.isCurrentConnection());
            const qe = 0,
                ln = 1;
            B.tryWriteReceiveRingSlot = function(k, w, y, j) {
                if (B.fixConnOwnership && !B.isActive()) return 0;
                const Y = B.receiveHeadPtr >>> 2,
                    V = B.receiveTailPtr >>> 2,
                    ue = Atomics.load(d.HEAP32, Y) >>> 0,
                    gr = Atomics.load(d.HEAP32, V) >>> 0;
                if (ue - gr >>> 0 >= B.receiveSlotCount) return 0;
                const ye = Math.min(y.byteLength - j, B.receiveSlotSize),
                    ro = ue % B.receiveSlotCount,
                    km = B.receiveDataPtr + ro * B.receiveSlotSize;
                return d.HEAPU8.set(y.subarray(j, j + ye), km), Atomics.store(d.HEAP32, Y, ue + 1 | 0), P({
                    kind: "receiveRingSlot",
                    id: O,
                    receiveKind: k,
                    streamId: w,
                    slotIndex: ro,
                    dataLen: ye
                }), ye
            };
            async function un() {
                try {
                    const k = B.transport.incomingUnidirectionalStreams.getReader();
                    for (;;) {
                        const w = await k.read();
                        if (w.done || !B.isActive()) return;
                        const y = B.nextIncomingStreamId;
                        B.nextIncomingStreamId += 4;
                        const j = w.value;
                        B.streams.set(y, {
                            readable: j,
                            reader: null,
                            readLoopActive: !1,
                            paused: !0,
                            cancelled: !1,
                            pendingChunk: null,
                            pendingChunkOffset: 0,
                            awaitingReceiveConsumption: !1
                        }), P({
                            kind: "streamAccepted",
                            id: O,
                            streamId: y
                        })
                    }
                } catch (k) {
                    if (B.isActive()) {
                        if (console.error("[WASM-RNA] JS incoming stream reader failed", {
                                id: O,
                                error: A(k)
                            }), l && k && k.source === "session") return;
                        B.closed = !0;
                        try {
                            B.transport && B.transport.close({
                                closeCode: 0,
                                reason: "incoming stream reader failed"
                            })
                        } catch {}
                        b.conns.delete(O), P({
                            kind: "connectError",
                            id: O
                        })
                    }
                }
            }

            function le(k, w) {
                if (!(!w || !w.readable || !B.isActive() || w.cancelled || w.paused || w.readLoopActive || w.awaitingReceiveConsumption)) {
                    if (w.pendingChunk) {
                        const y = B.tryWriteReceiveRingSlot(qe, k, w.pendingChunk, w.pendingChunkOffset);
                        if (y === 0) return;
                        w.pendingChunkOffset += y, w.awaitingReceiveConsumption = !0;
                        return
                    }
                    fn(k, w)
                }
            }
            async function fn(k, w) {
                if (!(w.readLoopActive || w.awaitingReceiveConsumption || w.pendingChunk || !B.isActive() || w.cancelled || w.paused)) {
                    w.readLoopActive = !0, w.reader || (w.reader = w.readable.getReader());
                    try {
                        const y = await w.reader.read();
                        if (w.readLoopActive = !1, !B.isActive() || w.cancelled) return;
                        if (y.done) {
                            P({
                                kind: "streamFin",
                                id: O,
                                streamId: k
                            });
                            return
                        }
                        w.pendingChunk = y.value instanceof Uint8Array ? y.value : new Uint8Array(y.value), w.pendingChunkOffset = 0, w.pendingChunk.byteLength === 0 && (w.pendingChunk = null), le(k, w)
                    } catch (y) {
                        if (w.readLoopActive = !1, B.isActive() && !w.cancelled) {
                            if (console.error("[WASM-RNA] JS stream read failed id=" + O + " streamId=" + k + " error=" + I(y)), l && y && y.source === "session") return;
                            P({
                                kind: "streamError",
                                id: O,
                                streamId: k,
                                streamErrorCode: z(y)
                            })
                        }
                    }
                }
            }
            B.onReceiveRingConsumed = function(k, w) {
                if (k === qe) {
                    const y = B.streams.get(w);
                    y && y.readable && (y.awaitingReceiveConsumption = !1, y.pendingChunk && y.pendingChunkOffset >= y.pendingChunk.byteLength && (y.pendingChunk = null, y.pendingChunkOffset = 0), le(w, y))
                }
                for (const [y, j] of B.streams) j && j.readable && j.pendingChunk && !j.awaitingReceiveConsumption && le(y, j)
            }, B.resumeStreamRead = function(k) {
                const w = B.streams.get(k);
                !w || !w.readable || !B.isActive() || w.cancelled || (w.paused = !1, le(k, w))
            };
            async function pr() {
                if (!B.transport.datagrams || !B.transport.datagrams.readable) return;
                const k = B.transport.datagrams.readable.getReader();
                try {
                    for (;;) {
                        const w = await k.read();
                        if (w.done || !B.isActive()) return;
                        const y = w.value instanceof Uint8Array ? w.value : new Uint8Array(w.value);
                        (y.byteLength > B.receiveSlotSize || B.tryWriteReceiveRingSlot(ln, 0, y, 0) === 0) && ++B.droppedDatagrams
                    }
                } catch (w) {
                    B.isActive() && console.error("[WASM-RNA] JS datagram reader stopped id=" + O + " error=" + I(w))
                }
            }

            function X(k) {
                if (typeof k.getStats != "function") return;

                function w(V) {
                    return typeof V == "bigint" && (V = Number(V)), typeof V == "number" && Number.isFinite(V) && V >= 0 ? V : -1
                }
                let y = !1,
                    j = null;

                function Y() {
                    if (!B.isActive()) {
                        clearInterval(j);
                        return
                    }
                    y || (y = !0, k.getStats().then(V => {
                        if (y = !1, !V || !B.isActive()) return;
                        const ue = V.datagrams || {};
                        P({
                            kind: "connectionStats",
                            id: O,
                            values: [w(V.smoothedRtt), w(V.minRtt), w(V.rttVariation), w(V.estimatedSendRate), w(V.packetsSent), w(V.bytesSent), w(V.bytesSentOverhead), w(V.packetsReceived), w(V.bytesReceived), w(V.packetsLost), w(V.bytesLost), B.droppedDatagrams, w(ue.droppedIncoming), w(ue.expiredIncoming), w(ue.expiredOutgoing), w(ue.lostOutgoing)]
                        })
                    }, () => {
                        y = !1
                    }))
                }
                j = setInterval(Y, T), Y()
            }
            h && (B.reportHandshake = function(w, y, j, Y = -1) {
                B.reportHandshake = null;
                let V = "",
                    ue = "",
                    gr = -1;
                try {
                    V = j && typeof j.name == "string" ? j.name.slice(0, 64) : "", ue = j && typeof j.source == "string" ? j.source.slice(0, 64) : "";
                    const ye = j && j.streamErrorCode;
                    Number.isInteger(ye) && ye >= 0 && ye <= 4294967295 && (gr = ye)
                } catch {}
                P({
                    kind: "handshake",
                    id: O,
                    isCompleted: w,
                    hasError: y,
                    errorName: V,
                    errorSource: ue,
                    streamErrorCode: gr,
                    closeCode: Y
                })
            });
            try {
                const k = D.length > 0 ? {
                        serverCertificateHashes: D.map(y => ({
                            algorithm: "sha-256",
                            value: R(y)
                        }))
                    } : void 0,
                    w = k ? new WebTransport(x, k) : new WebTransport(x);
                B.transport = w, w.ready.then(() => {
                    if (!B.isActive()) return;
                    let y = 0;
                    w.datagrams && typeof w.datagrams.maxDatagramSize == "number" && (y = w.datagrams.maxDatagramSize), B.reportHandshake && B.reportHandshake(!0, !1), P({
                        kind: "connectSuccess",
                        id: O,
                        maxDatagramSize: y >>> 0
                    }), un(), pr(), T !== 0 && X(w)
                }, y => {
                    B.isActive() && (B.reportHandshake && B.reportHandshake(!1, !0, y), console.error("[WASM-RNA] JS WebTransport ready rejected", {
                        id: O,
                        error: A(y)
                    }), B.closed = !0, P({
                        kind: "connectError",
                        id: O
                    }))
                }), w.closed.then(y => {
                    if (!(B.fixConnOwnership && !B.isCurrentConnection())) {
                        if (!B.closed) {
                            B.closed = !0;
                            const j = y && typeof y.closeCode == "number" ? y.closeCode >>> 0 : 0;
                            if (B.reportHandshake) {
                                const V = y && typeof y.closeCode == "number" ? y.closeCode : -1;
                                B.reportHandshake(!1, !0, void 0, V)
                            }
                            const Y = mr(y && y.reason);
                            P({
                                kind: "connectionClosed",
                                id: O,
                                closeCode: j,
                                serializedReasonClass: Y === null ? 0 : Y,
                                hasSerializedStateReason: Y !== null
                            })
                        }
                        b.conns.delete(O)
                    }
                }).catch(y => {
                    B.fixConnOwnership && !B.isCurrentConnection() || (console.error("[WASM-RNA] JS WebTransport closed rejected id=" + O + " error=" + I(y)), B.closed || (B.reportHandshake && B.reportHandshake(!1, !0, y), B.closed = !0, P({
                        kind: "connectError",
                        id: O
                    })), b.conns.delete(O))
                })
            } catch (k) {
                console.error("[WASM-RNA] JS WebTransport constructor threw", {
                    id: O,
                    url: x,
                    error: A(k)
                }), B.reportHandshake && B.reportHandshake(!1, !0, k), b.conns.delete(O), P({
                    kind: "connectError",
                    id: O
                })
            }
        }
        vi.sig = "viiiiiiiiiiiiii";

        function bi() {
            return typeof WebTransport < "u"
        }
        bi.sig = "i";

        function hi(e, r) {
            if (d.applyPendingResize && d.applyPendingResize()) {
                var n = d.canvas;
                return m[e >>> 2] = n.width, m[r >>> 2] = n.height, 1
            }
            return 0
        }
        hi.sig = "iii";

        function wi() {
            d.applyPendingResize && d.applyPendingResize()
        }
        wi.sig = "v";

        function yi(e, r, n) {
            const t = u.getJsObject(e),
                a = u.getJsObject(r),
                i = u.getJsObject(n),
                o = d.canvas.getContext("webgpu"),
                s = t.createCommandEncoder(),
                c = o.getCurrentTexture();
            s.copyTextureToTexture({
                texture: a
            }, {
                texture: c
            }, [Math.min(a.width, c.width), Math.min(a.height, c.height), 1]);
            const l = s.finish();
            t.queue.submit([i]), t.queue.submit([l])
        }
        yi.sig = "viii";

        function xi() {
            const e = Number(new URLSearchParams(globalThis.location.search).get("webgpuTimestampInterval") || 4);
            return Number.isInteger(e) && e >= 1 && e <= 120 ? e : 4
        }
        xi.sig = "i";

        function Ci() {
            return typeof wasmOffsetConverter < "u"
        }
        Ci.sig = "i";

        function Si() {
            const e = Error.stackTraceLimit;
            return Error.stackTraceLimit = 1 / 0, typeof e == "number" ? e : -1
        }
        Si.sig = "d";

        function ki(e) {
            e < 0 ? delete Error.stackTraceLimit : Error.stackTraceLimit = e
        }
        ki.sig = "vd";

        function Ti(e) {
            const r = d.hostInfo || {};
            return Number(r[S(e)]) | 0
        }
        Ti.sig = "ii";

        function Ai(e, r, n) {
            const t = d.hostInfo || {};
            G(String(t[S(e)] || ""), r, n)
        }
        Ai.sig = "viii";

        function Bi() {
            return navigator.hardwareConcurrency || 0
        }
        Bi.sig = "i";
        var Ei, Fi, P_, J, Vr, G_, V_, q, N_, J_, dr, _r, H_, Di, z_, he, $_, q_, X_, K_, Y_, Q_, Z_, em, rm, nm, tm, am, Oi, im, Ii, om, sm, cm, lm, um, Nr, fm, Ri, Mi, Jr, Li, Wi, dm, Hr, zr, $r, qr, _m, ji, Xr, Kr, Ui, Yr, Qr, Zr, Pi, en, mm, rn, pm, nn, tn, an, gm, Gi, vm, bm, on, hm, we, sn, Vi, Ni, Ji, Hi, zi, cn, $i, qi, Xi, Ki, Yi, Qi, wm, Zi, dr, _r;

        function ym(e) {
            Ei = e.__getTypeName, Fi = e._embind_initialize_bindings, P_ = d._rbx_fs_register_asset = e.rbx_fs_register_asset, dr = d._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, _r = d._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave;
            var r = n => fe ? n : (...t) => {
                dr();
                try {
                    return n(...t)
                } finally {
                    _r()
                }
            };
            J = d._malloc = r(e.malloc), Vr = r(e.realloc), G_ = d._rbx_fs_load_index = e.rbx_fs_load_index, V_ = d._rbx_fs_preload_asset = e.rbx_fs_preload_asset, q = d._free = r(e.free), N_ = d._rbx_fs_add_file = e.rbx_fs_add_file, J_ = d._rbx_fs_set_base_url = e.rbx_fs_set_base_url, dr = d._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, _r = d._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave, H_ = d._main_loop_iteration = e.main_loop_iteration, Di = d._main = e.__main_argc_argv, z_ = d._web_client_revoke_telemetry_storage = e.web_client_revoke_telemetry_storage, he = e.pthread_self, $_ = d._linking_on_prompt_result = e.linking_on_prompt_result, q_ = d._web_client_record_browser_event = e.web_client_record_browser_event, X_ = d._webview_on_close = e.webview_on_close, K_ = d._webview_on_message = e.webview_on_message, Y_ = d._update_virtual_keyboard_bounds = e.update_virtual_keyboard_bounds, Q_ = d._on_return_pressed = e.on_return_pressed, Z_ = d._on_virtual_text_changed = e.on_virtual_text_changed, em = d._get_stack_ptr = e.get_stack_ptr, rm = d._set_stack_ptr = e.set_stack_ptr, nm = d._get_stack_base = e.get_stack_base, tm = d._get_stack_end = e.get_stack_end, am = d._set_stack_limits = e.set_stack_limits, Oi = e.emscripten_stack_set_limits, im = d._fiber_entry = e.fiber_entry, Ii = e.crash_reporter_prepare_js_report, om = d._wasmCrashCallback = e.wasmCrashCallback, sm = e.htons, cm = d._FMOD_JS_MixerSlowpathFunction = e.FMOD_JS_MixerSlowpathFunction, lm = d._FMOD_JS_MixerFastpathFunction = e.FMOD_JS_MixerFastpathFunction, um = d._FMOD_JS_MixFunction = e.FMOD_JS_MixFunction, Nr = e.wgpuDeviceAddRef, fm = r(e.emwgpuOnWorkDoneCompleted), Ri = r(e.emwgpuCreateDevice), Mi = r(e.emwgpuOnCompilationInfoCompleted), Jr = r(e.emwgpuCreateQuerySet), Li = r(e.emwgpuCreateRenderBundle), Wi = r(e.emwgpuCreateAdapter), dm = r(e.emwgpuOnDeviceLostCompleted), Hr = r(e.emwgpuCreateTextureView), zr = r(e.emwgpuCreateBindGroup), $r = r(e.emwgpuCreateComputePassEncoder), qr = r(e.emwgpuCreateQueue), _m = r(e.emwgpuOnCreateComputePipelineCompleted), ji = r(e.emwgpuCreateExternalTexture), Xr = r(e.emwgpuCreateSampler), Kr = r(e.emwgpuCreateComputePipeline), Ui = r(e.emwgpuCreateShaderModule), Yr = r(e.emwgpuCreateSurface), Qr = r(e.emwgpuCreateBindGroupLayout), Zr = r(e.emwgpuCreateCommandEncoder), Pi = r(e.emwgpuCreateRenderBundleEncoder), en = r(e.emwgpuCreateRenderPassEncoder), mm = r(e.emwgpuOnPopErrorScopeCompleted), rn = r(e.emwgpuCreatePipelineLayout), pm = r(e.emwgpuOnCreateRenderPipelineCompleted), nn = r(e.emwgpuOnMapAsyncCompleted), tn = r(e.emwgpuCreateCommandBuffer), an = r(e.emwgpuCreateTexture), gm = r(e.emwgpuOnRequestAdapterCompleted), Gi = r(e.emwgpuImportBuffer), vm = r(e.emwgpuOnRequestDeviceCompleted), bm = r(e.emwgpuOnUncapturedError), on = r(e.emwgpuCreateRenderPipeline), hm = e._emscripten_tls_init, we = e._emscripten_run_callback_on_thread, sn = e._emscripten_thread_init, Vi = e.__set_thread_state, Ni = e._emscripten_thread_crashed, Ji = e._emscripten_run_js_on_main_thread_done, Hi = e._emscripten_run_js_on_main_thread, zi = e._emscripten_thread_free_data, cn = e._emscripten_thread_exit, $i = e._emscripten_check_mailbox, qi = r(e.memalign), Xi = e.__trap, Ki = e._emscripten_stack_restore, Yi = e._emscripten_stack_alloc, Qi = e.emscripten_stack_get_current, wm = Zi = e.__indirect_function_table
        }
        var We;

        function xm() {
            We = {
                HaveOffsetConverter: Ci,
                RBX_restoreWasmStackTraceLimit: ki,
                RBX_setFullWasmStackTrace: Si,
                __assert_fail: ho,
                __asyncjs__create_suspended_fiber_js: La,
                __asyncjs__fiber_transfer_js: Wa,
                __asyncjs__rbxFutexWaitMainJspi: ia,
                __asyncjs__rbx_opfs_category_list: $a,
                __asyncjs__rbx_opfs_clear: Xa,
                __asyncjs__rbx_opfs_contains: Ga,
                __asyncjs__rbx_opfs_delete_old_cache: Ka,
                __asyncjs__rbx_opfs_file_size: Pa,
                __asyncjs__rbx_opfs_get: Ya,
                __asyncjs__rbx_opfs_get_buffer: Va,
                __asyncjs__rbx_opfs_get_buffer_offset: Qa,
                __asyncjs__rbx_opfs_get_offset: Za,
                __asyncjs__rbx_opfs_list: Ja,
                __asyncjs__rbx_opfs_list_sized: ei,
                __asyncjs__rbx_opfs_open: qa,
                __asyncjs__rbx_opfs_remove: za,
                __asyncjs__rbx_opfs_remove_batch: ri,
                __asyncjs__rbx_opfs_set: Na,
                __call_sighandler: wo,
                __pthread_create_js: Fn,
                __syscall_getegid32: Dn,
                __syscall_geteuid32: On,
                __syscall_getgid32: In,
                __syscall_getuid32: Rn,
                _abort_js: xo,
                _embind_register_bigint: ko,
                _embind_register_bool: To,
                _embind_register_emval: Eo,
                _embind_register_float: Do,
                _embind_register_function: Xo,
                _embind_register_integer: Ko,
                _embind_register_memory_view: Yo,
                _embind_register_std_string: Zo,
                _embind_register_std_wstring: os,
                _embind_register_void: ss,
                _emscripten_fetch_get_response_headers: cs,
                _emscripten_fetch_get_response_headers_length: ls,
                _emscripten_init_main_thread_js: us,
                _emscripten_log_formatted: ds,
                _emscripten_notify_mailbox_postmessage: _s,
                _emscripten_receive_on_main_thread_js: ms,
                _emscripten_runtime_keepalive_clear: ps,
                _emscripten_thread_cleanup: gs,
                _emscripten_thread_mailbox_await: Fr,
                _emscripten_thread_set_strongref: vs,
                _gmtime_js: bs,
                _localtime_js: xs,
                _mktime_js: Cs,
                _msync_js: Hn,
                _tzset_js: Ss,
                applyPendingBrowserCanvasResize: wi,
                applyPendingCanvasResize: hi,
                blur_text_input: Ia,
                choose_current_text_input: Oa,
                clear_crash_attribute: ks,
                clock_time_get: Bs,
                copy_pending_text: Sa,
                emscripten_asm_const_async_on_main_thread: Es,
                emscripten_asm_const_double: Fs,
                emscripten_asm_const_int: Ds,
                emscripten_asm_const_int_sync_on_main_thread: Os,
                emscripten_async_call: Ls,
                emscripten_check_blocking_allowed: Ws,
                emscripten_console_error: js,
                emscripten_console_log: Us,
                emscripten_console_warn: Ps,
                emscripten_date_now: zn,
                emscripten_errn: Gs,
                emscripten_exit_pointerlock: Kn,
                emscripten_exit_with_live_runtime: Ns,
                emscripten_fetch_free: Js,
                emscripten_get_canvas_element_size: zs,
                emscripten_get_device_pixel_ratio: Zn,
                emscripten_get_element_css_size: et,
                emscripten_get_gamepad_status: nt,
                emscripten_get_heap_max: qs,
                emscripten_get_now: tr,
                emscripten_get_num_gamepads: tt,
                emscripten_get_visibility_status: it,
                emscripten_has_asyncify: Xs,
                emscripten_num_logical_cores: Ks,
                emscripten_outn: Ys,
                emscripten_pc_get_function: or,
                emscripten_request_pointerlock: st,
                emscripten_resize_heap: Zs,
                emscripten_runtime_keepalive_push: ec,
                emscripten_sample_gamepad_data: sr,
                emscripten_set_blur_callback_on_thread: lt,
                emscripten_set_canvas_element_size: rc,
                emscripten_set_focus_callback_on_thread: dt,
                emscripten_set_gamepadconnected_callback_on_thread: mt,
                emscripten_set_gamepaddisconnected_callback_on_thread: pt,
                emscripten_set_keydown_callback_on_thread: vt,
                emscripten_set_keyup_callback_on_thread: bt,
                emscripten_set_mousedown_callback_on_thread: wt,
                emscripten_set_mouseenter_callback_on_thread: yt,
                emscripten_set_mouseleave_callback_on_thread: xt,
                emscripten_set_mousemove_callback_on_thread: Ct,
                emscripten_set_mouseup_callback_on_thread: St,
                emscripten_set_pointerlockerror_callback_on_thread: kt,
                emscripten_set_touchcancel_callback_on_thread: Tt,
                emscripten_set_touchend_callback_on_thread: At,
                emscripten_set_touchmove_callback_on_thread: Bt,
                emscripten_set_touchstart_callback_on_thread: Et,
                emscripten_set_visibilitychange_callback_on_thread: Ft,
                emscripten_set_wheel_callback_on_thread: Dt,
                emscripten_stack_snapshot: Qs,
                emscripten_stack_unwind_buffer: ic,
                emscripten_start_fetch: oc,
                emscripten_unwind_to_js_event_loop: sc,
                emscripten_webgl_create_context: gc,
                emscripten_webgl_destroy_context: vc,
                emscripten_webgl_get_context_attributes: bc,
                emscripten_webgl_make_context_current: hc,
                emscripten_webgpu_get_device: wc,
                emscripten_websocket_close: Lt,
                emscripten_websocket_delete: Wt,
                emscripten_websocket_new: jt,
                emscripten_websocket_send_binary: Ut,
                emscripten_websocket_send_utf8_text: Pt,
                emscripten_websocket_set_onclose_callback_on_thread: Gt,
                emscripten_websocket_set_onerror_callback_on_thread: Vt,
                emscripten_websocket_set_onmessage_callback_on_thread: Nt,
                emscripten_websocket_set_onopen_callback_on_thread: Jt,
                emwgpuBufferGetConstMappedRange: yc,
                emwgpuBufferMapAsync: xc,
                emwgpuBufferUnmap: Cc,
                emwgpuDelete: Sc,
                emwgpuDeviceCreateBuffer: kc,
                emwgpuDeviceCreateShaderModule: Tc,
                emwgpuDeviceDestroy: Ac,
                emwgpuGetPreferredFormat: Ec,
                emwgpuShaderModuleGetCompilationInfo: Dc,
                environ_get: Ht,
                environ_sizes_get: zt,
                exit: Tr,
                fd_pread: $t,
                fiber_destroy_js: ja,
                focus_text_input: xa,
                getWebGpuTimestampInterval: xi,
                get_effective_device_pixel_ratio: la,
                get_hardware_concurrency: Bi,
                glActiveTexture: Rc,
                glAttachShader: Lc,
                glBindAttribLocation: jc,
                glBindBuffer: Pc,
                glBindBufferBase: Vc,
                glBindBufferRange: Jc,
                glBindFramebuffer: zc,
                glBindRenderbuffer: qc,
                glBindTexture: Kc,
                glBindVertexArray: Qc,
                glBlendFunc: el,
                glBlendFuncSeparate: nl,
                glBlitFramebuffer: al,
                glBufferData: ol,
                glBufferSubData: cl,
                glCheckFramebufferStatus: ul,
                glClear: dl,
                glClearBufferfi: ml,
                glClearBufferfv: gl,
                glClearBufferiv: bl,
                glClearColor: wl,
                glClearDepthf: xl,
                glClearStencil: Sl,
                glClientWaitSync: Tl,
                glClipControlEXT: Bl,
                glColorMask: Fl,
                glCompileShader: Ol,
                glCompressedTexImage2D: Rl,
                glCompressedTexImage3D: Ll,
                glCompressedTexSubImage2D: jl,
                glCompressedTexSubImage3D: Pl,
                glCopyTexSubImage2D: Vl,
                glCreateProgram: Jl,
                glCreateShader: zl,
                glCullFace: ql,
                glDeleteBuffers: Kl,
                glDeleteFramebuffers: Ql,
                glDeleteProgram: eu,
                glDeleteRenderbuffers: nu,
                glDeleteShader: au,
                glDeleteSync: ou,
                glDeleteTextures: cu,
                glDeleteVertexArrays: uu,
                glDepthFunc: du,
                glDepthMask: mu,
                glDisable: gu,
                glDisableVertexAttribArray: bu,
                glDrawArrays: wu,
                glDrawArraysInstanced: xu,
                glDrawBuffers: Su,
                glDrawElements: Tu,
                glDrawElementsInstanced: Bu,
                glEnable: Fu,
                glEnableVertexAttribArray: Ou,
                glFenceSync: Ru,
                glFramebufferRenderbuffer: Lu,
                glFramebufferTexture2D: ju,
                glFramebufferTextureLayer: Pu,
                glGenBuffers: Vu,
                glGenFramebuffers: Ju,
                glGenRenderbuffers: zu,
                glGenTextures: qu,
                glGenVertexArrays: Ku,
                glGenerateMipmap: Qu,
                glGetActiveUniform: rf,
                glGetActiveUniformBlockiv: tf,
                glGetError: of,
                glGetIntegerv: lf,
                glGetProgramInfoLog: ff,
                glGetProgramiv: _f,
                glGetShaderInfoLog: pf,
                glGetShaderiv: vf,
                glGetString: hf,
                glGetUniformBlockIndex: yf,
                glGetUniformLocation: kf,
                glInvalidateFramebuffer: Af,
                glLinkProgram: Ef,
                glMapBufferRange: Df,
                glPixelStorei: If,
                glPolygonOffset: Mf,
                glReadPixels: Uf,
                glRenderbufferStorage: Gf,
                glRenderbufferStorageMultisample: Nf,
                glScissor: Hf,
                glShaderSource: $f,
                glStencilFunc: Xf,
                glStencilMask: Yf,
                glStencilOp: Zf,
                glTexImage2D: rd,
                glTexImage3D: td,
                glTexParameterf: id,
                glTexParameterfv: sd,
                glTexParameteri: ld,
                glTexStorage2D: fd,
                glTexStorage3D: _d,
                glTexSubImage2D: pd,
                glTexSubImage3D: vd,
                glUniform1i: yd,
                glUniformBlockBinding: Cd,
                glUnmapBuffer: kd,
                glUseProgram: Ad,
                glVertexAttribPointer: Ed,
                glViewport: Dd,
                has_keyboard: fa,
                has_mouse: ua,
                install_pointer_source_tracking: ma,
                is_mobile_browser: oa,
                is_mouse_sourced_event: sa,
                is_touch_mobile: da,
                is_touch_screen_device: ca,
                js_copy_keyboard_layout_key: ii,
                js_external_content_sharing_deliver: Ma,
                js_fetch_file: Zt,
                js_keyboard_layout_status: ai,
                js_linking_open_url: ga,
                js_request_keyboard_layout: oi,
                js_web_client_ms_since_navigation: ba,
                js_web_client_page_visible: ha,
                js_web_client_start_webtransport_probe: va,
                js_web_client_take_webtransport_probe_result: ya,
                js_web_client_wasm_cache_state: wa,
                memory: Oe,
                preallocate_emscripten_key_event_buffer: _a,
                presentBrowserFrame: yi,
                proc_exit: kr,
                random_get: Rd,
                rbx_opfs_close: ni,
                rbx_opfs_free: ti,
                rbx_opfs_install_helpers: Ua,
                rbx_opfs_read_sync_if_cached: Ha,
                rbx_wasm_rna_close_js: _i,
                rbx_wasm_rna_connect_js: vi,
                rbx_wasm_rna_is_supported_js: bi,
                rbx_wasm_rna_open_stream_js: li,
                rbx_wasm_rna_pause_stream_read_js: pi,
                rbx_wasm_rna_receive_ring_consumed_js: gi,
                rbx_wasm_rna_resume_stream_read_js: si,
                rbx_wasm_rna_send_connection_close_js: di,
                rbx_wasm_rna_send_datagram_js: ui,
                rbx_wasm_rna_shutdown_stream_read_js: ci,
                rbx_wasm_rna_shutdown_stream_write_js: mi,
                rbx_wasm_rna_write_stream_js: fi,
                read_host_info_int: Ti,
                read_host_info_string: Ai,
                report_crash: Pd,
                reset_current_text_input: ka,
                schedule_main_loop: pa,
                set_crash_attribute: Gd,
                set_text_box_horiz_alignment: Ra,
                set_text_box_overlay: Aa,
                set_text_box_vert_alignment: Ta,
                set_text_color: Fa,
                setup_font: Ba,
                shift_canvas: Ea,
                sync_text_and_pos: Da,
                update_text_box_rect: Ca,
                wgpuBufferGetSize: Vd,
                wgpuCommandEncoderBeginComputePass: Nd,
                wgpuCommandEncoderBeginRenderPass: Jd,
                wgpuCommandEncoderCopyBufferToBuffer: Hd,
                wgpuCommandEncoderCopyTextureToBuffer: zd,
                wgpuCommandEncoderCopyTextureToTexture: $d,
                wgpuCommandEncoderFinish: qd,
                wgpuCommandEncoderPopDebugGroup: Xd,
                wgpuCommandEncoderPushDebugGroup: Kd,
                wgpuCommandEncoderResolveQuerySet: Yd,
                wgpuComputePassEncoderDispatchWorkgroups: Qd,
                wgpuComputePassEncoderEnd: Zd,
                wgpuComputePassEncoderPopDebugGroup: e_,
                wgpuComputePassEncoderPushDebugGroup: r_,
                wgpuComputePassEncoderSetBindGroup: n_,
                wgpuComputePassEncoderSetPipeline: t_,
                wgpuDeviceCreateBindGroup: a_,
                wgpuDeviceCreateBindGroupLayout: i_,
                wgpuDeviceCreateCommandEncoder: o_,
                wgpuDeviceCreateComputePipeline: s_,
                wgpuDeviceCreatePipelineLayout: c_,
                wgpuDeviceCreateQuerySet: l_,
                wgpuDeviceCreateRenderPipeline: u_,
                wgpuDeviceCreateSampler: f_,
                wgpuDeviceCreateTexture: d_,
                wgpuDeviceGetLimits: __,
                wgpuDeviceHasFeature: m_,
                wgpuInstanceCreateSurface: p_,
                wgpuQueueSubmit: g_,
                wgpuQueueWriteBuffer: v_,
                wgpuQueueWriteTexture: b_,
                wgpuRenderPassEncoderDraw: h_,
                wgpuRenderPassEncoderDrawIndexed: w_,
                wgpuRenderPassEncoderEnd: y_,
                wgpuRenderPassEncoderPopDebugGroup: x_,
                wgpuRenderPassEncoderPushDebugGroup: C_,
                wgpuRenderPassEncoderSetBindGroup: S_,
                wgpuRenderPassEncoderSetIndexBuffer: k_,
                wgpuRenderPassEncoderSetPipeline: T_,
                wgpuRenderPassEncoderSetScissorRect: A_,
                wgpuRenderPassEncoderSetStencilReference: B_,
                wgpuRenderPassEncoderSetVertexBuffer: E_,
                wgpuRenderPassEncoderSetViewport: F_,
                wgpuSurfaceConfigure: D_,
                wgpuTextureCreateView: O_,
                wgpuTextureGetDepthOrArrayLayers: I_,
                wgpuTextureGetDimension: R_,
                wgpuTextureGetUsage: M_
            }
        }

        function Cm(e) {
            e = Object.assign({}, e);
            var r = a => i => a(i) >>> 0,
                n = a => (i, o) => a(i, o) >>> 0,
                t = a => () => a() >>> 0;
            return e.__getTypeName = r(e.__getTypeName), e.malloc = r(e.malloc), e.realloc = n(e.realloc), e.pthread_self = t(e.pthread_self), e._emscripten_tls_init = t(e._emscripten_tls_init), e.memalign = n(e.memalign), e._emscripten_stack_alloc = r(e._emscripten_stack_alloc), e.emscripten_stack_get_current = t(e.emscripten_stack_get_current), e
        }
        async function Sm(e = []) {
            var r = Di;
            e.unshift(Pe);
            var n = e.length,
                t = Ze((n + 1) * 4),
                a = t;
            for (var i of e) p[a >>> 2 >>> 0] = ur(i), a += 4;
            p[a >>> 2 >>> 0] = 0;
            try {
                var o = r(n, t);
                return o = await o, kn(o, !0), o
            } catch (s) {
                return rr(s)
            }
        }
        async function eo(e = Ue) {
            if (E) {
                gn();
                return
            }
            ao();
            var r = d.setStatus;
            if (r && (r("Running..."), await new Promise(t => setTimeout(t, 1)), setTimeout(r, 1, "")), !Ee) {
                await gn(), d.onRuntimeInitialized?.();
                var n = !1;
                n || await Sm(e)
            }
        }
        var pe;
        return E || (pe = await hn(), await eo()), d
    }
})();
typeof exports == "object" && typeof module == "object" ? (module.exports = createWebClient, module.exports.default = createWebClient) : typeof define == "function" && define.amd && define([], () => createWebClient);
var isPthread = globalThis.name == "em-pthread";
if (isPthread && createWebClient(), typeof WorkerGlobalScope < "u" && globalThis.name === "rbx-cpu-bench") {
    let ne = null;
    self.onmessage = async oe => {
        const {
            type: d,
            module: je,
            durationMs: fe,
            batchSize: br
        } = oe.data;
        if (d === "init") {
            ne = (await WebAssembly.instantiate(je, {})).exports, ne.bench_init(), self.postMessage({
                type: "ready"
            });
            return
        }
        if (d === "run" && ne) {
            const hr = ne.bench_run,
                E = br || 100;
            let Ue = 0,
                Pe = 0;
            const Ge = performance.now(),
                Ve = Ge + fe;
            for (; performance.now() < Ve;) Pe += hr(E), Ue += E;
            const Xe = performance.now() - Ge;
            self.postMessage({
                type: "result",
                iterations: Ue,
                elapsedMs: Xe,
                itersPerMs: Ue / Xe,
                checksum: Pe
            })
        }
    }
}

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "a12a44d7-3600-551d-bcd2-937bf3e3c7f2")
    } catch (e) {}
}();
//# debugId=a12a44d7-3600-551d-bcd2-937bf3e3c7f2