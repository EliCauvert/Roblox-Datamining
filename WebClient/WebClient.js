var fp = Object.defineProperty;
var dp = (te, oe, l) => oe in te ? fp(te, oe, {
    enumerable: !0,
    configurable: !0,
    writable: !0,
    value: l
}) : te[oe] = l;
var vr = (te, oe, l) => dp(te, typeof oe != "symbol" ? oe + "" : oe, l);
var createWebClient = (() => {
    var te = globalThis.document?.currentScript?.src;
    return async function(oe = {}) {
        var l = oe,
            je = !!globalThis.window,
            fe = !!globalThis.WorkerGlobalScope,
            br = globalThis.process?.versions?.node && globalThis.process?.type != "renderer",
            hr = !je && !br && !fe,
            F = fe && globalThis.name == "em-pthread",
            Pe = [],
            Ge = "./this.program",
            Ue = (e, r) => {
                throw r
            };
        fe && (te = self.location.href);
        var Ve = "";

        function Xe(e) {
            return l.locateFile ? l.locateFile(e, Ve) : Ve + e
        }
        var ft, yr;
        if (je || fe) {
            try {
                Ve = new URL(".", te).href
            } catch {}
            fe && (yr = e => {
                var r = new XMLHttpRequest;
                return r.open("GET", e, !1), r.responseType = "arraybuffer", r.send(null), new Uint8Array(r.response)
            }), ft = async e => {
                var r = await fetch(e, {
                    credentials: "same-origin"
                });
                if (r.ok) return r.arrayBuffer();
                throw new Error(r.status + " : " + r.url)
            }
        }
        var Ke = console.log.bind(console),
            K = console.error.bind(console),
            dt, we, Ee = !1,
            Fe;

        function Uo(e, r) {
            e || Ie(r)
        }
        var _p = e => e.startsWith("file://"),
            _t;
        if (F) {
            var xr = !1;
            self.onunhandledrejection = r => {
                throw r.reason || r
            };
            async function e(r) {
                try {
                    var t = r.data,
                        n = t.cmd;
                    if (n == 1) {
                        let a = [];
                        self.onmessage = i => a.push(i), _t = () => {
                            postMessage({
                                cmd: 3
                            });
                            for (let i of a) e(i);
                            self.onmessage = e
                        };
                        for (const i of t.handlers)(!l[i] || l[i].proxy) && (l[i] = (...o) => {
                            postMessage({
                                cmd: 9,
                                handler: i,
                                args: o
                            })
                        }, i == "print" && (Ke = l[i]), i == "printErr" && (K = l[i]));
                        De = t.wasmMemory, mt(), we = t.wasmModule, bt(), Po(), _t()
                    } else if (n == 2) {
                        Yo(t.pthread_ptr), ot(t.pthread_ptr, 0, 0, 1, 0, 0), P.threadInitTLS(), Fr(t.pthread_ptr), xr || (po(), xr = !0);
                        try {
                            await Qo(t.start_routine, t.arg)
                        } catch (a) {
                            if (a != "unwind") throw a
                        }
                    } else n == 4 ? xr && tr() : n && (K(`worker: received unknown command ${n}`), K(t))
                } catch (a) {
                    throw wr && Bo(), a
                }
            }
            self.onmessage = e
        }
        var wr = !1;

        function mt() {
            var e = De.buffer;
            L = new Int8Array(e), ne = new Int16Array(e), l.HEAPU8 = W = new Uint8Array(e), Te = new Uint16Array(e), l.HEAP32 = m = new Int32Array(e), l.HEAPU32 = p = new Uint32Array(e), ee = new Float32Array(e), N = new Float64Array(e), Z = new BigInt64Array(e), Mt = new BigUint64Array(e)
        }

        function Vo() {
            if (!F) {
                if (l.wasmMemory) De = l.wasmMemory;
                else {
                    var e = l.INITIAL_MEMORY || 4294967296;
                    De = new WebAssembly.Memory({
                        initial: e / 65536,
                        maximum: e / 65536,
                        shared: !0
                    })
                }
                mt()
            }
        }

        function No() {
            var e = l.preRun;
            e && (typeof e == "function" && (e = [e]), Cr.push(...e)), Xo(Cr)
        }
        async function pt() {
            wr = !0, !F && await pe.__wasm_call_ctors()
        }

        function mp() {}

        function Ie(e) {
            l.onAbort?.(e), e = `Aborted(${e})`, K(e), Ee = !0, e += ". Build with -sASSERTIONS for more info.", wr && Mo();
            var r = new WebAssembly.RuntimeError(e);
            throw r
        }
        var gt;

        function Jo() {
            return Xe("WebClient.wasm")
        }

        function Ho(e) {
            if (yr) return yr(e);
            throw "both async and sync fetching of the wasm failed"
        }
        async function zo(e) {
            if (!dt) try {
                var r = await ft(e);
                return new Uint8Array(r)
            } catch {}
            return Ho(e)
        }
        async function $o(e, r) {
            try {
                var t = await zo(e),
                    n = await WebAssembly.instantiate(t, r);
                return n
            } catch (a) {
                K(`failed to asynchronously prepare wasm: ${a}`), Ie(a)
            }
        }
        async function qo(e, r, t) {
            if (!e) try {
                var n = fetch(r, {
                        credentials: "same-origin"
                    }),
                    a = await WebAssembly.instantiateStreaming(n, t);
                return a
            } catch (i) {
                K(`wasm streaming compile failed: ${i}`), K("falling back to ArrayBuffer instantiation")
            }
            return $o(r, t)
        }

        function vt() {
            sp(), Le.__instrumented || (Le.__instrumented = !0, H.instrumentWasmImports(Le));
            var e = {
                env: Le,
                wasi_snapshot_preview1: Le
            };
            return e
        }
        async function bt() {
            function e(s, c) {
                return pe = s.exports, pe = H.instrumentWasmExports(pe), pe = cp(pe), Zo(pe._emscripten_tls_init), op(pe), we = c, pe
            }

            function r(s) {
                return e(s.instance, s.module)
            }
            var t = vt(),
                n = l.instantiateWasm;
            if (n) return new Promise(s => {
                n(t, (c, u) => s(e(c, u)))
            });
            if (F) {
                var a = new WebAssembly.Instance(we, vt());
                return e(a, we)
            }
            gt ?? (gt = Jo());
            var i = await qo(dt, gt, t),
                o = r(i);
            return o
        }
        class ht {
            constructor(r) {
                vr(this, "name", "ExitStatus");
                this.message = `Program terminated with exit(${r})`, this.status = r
            }
        }
        var yt = e => {
                e.terminate(), e.onmessage = r => {}
            },
            xt = e => {
                var r = P.pthreads[e];
                P.returnWorkerToPool(r)
            },
            Xo = e => {
                for (; e.length > 0;) e.shift()(l)
            },
            Cr = [],
            Ko = e => Cr.push(e),
            wt = e => {
                var r = P.getNewWorker();
                if (!r) return 6;
                P.pthreads[e.pthread_ptr] = r, r.pthread_ptr = e.pthread_ptr;
                var t = {
                    cmd: 2,
                    start_routine: e.startRoutine,
                    arg: e.arg,
                    pthread_ptr: e.pthread_ptr
                };
                return r.postMessage(t, e.transferList), 0
            },
            Ne = 0,
            Sr = () => Ne > 0,
            Ye = () => Lo(),
            Qe = e => Ro(e),
            Ze = e => Wo(e),
            N, Z, R = (e, r, t, ...n) => {
                var a = 8 * n.length * 2,
                    i = Ye(),
                    o = Ze(a),
                    s = o >>> 3;
                for (var c of n) typeof c == "bigint" ? (Z[s++ >>> 0] = 1n, Z[s++ >>> 0] = c) : (Z[s++ >>> 0] = 0n, N[s++ >>> 0] = c);
                var u = Fo(e, r, a, o, t);
                return Qe(i), u
            };

        function kr(e) {
            if (F) return R(0, 0, 1, e);
            Fe = e, Sr() || (P.terminateAllThreads(), Ee = !0), Ue(e, new ht(e))
        }

        function Ct(e) {
            if (F) return R(1, 0, 0, e);
            Tr(e)
        }
        var St = (e, r) => {
                if (Fe = e, F) throw Ct(e), "unwind";
                kr(e)
            },
            Tr = St,
            kt = !Atomics.waitAsync || globalThis.navigator?.userAgent && Number((navigator.userAgent.match(/Chrom(e|ium)\/([0-9]+)\./) || [])[2]) < 91,
            m, P = {
                unusedWorkers: [],
                tlsInitFunctions: [],
                pthreads: {},
                init() {
                    F || P.initMainThread()
                },
                initMainThread() {
                    for (var e = 8; e--;) P.allocateUnusedWorker();
                    Ko(async () => {
                        var r = P.loadWasmModuleToAllWorkers()
                    })
                },
                terminateAllThreads: () => {
                    for (var e of Object.values(P.pthreads)) yt(e);
                    for (var e of P.unusedWorkers) yt(e);
                    P.unusedWorkers = [], P.pthreads = {}
                },
                clearMailboxAwait: e => {
                    kt || Atomics.notify(m, e >>> 2)
                },
                terminateRuntime: () => {
                    P.terminateAllThreads();
                    var e = he();
                    Ao(0, 0, 0, 1), P.clearMailboxAwait(e)
                },
                returnWorkerToPool: e => {
                    var r = e.pthread_ptr;
                    delete P.pthreads[r], e.pthread_ptr = 0, P.clearMailboxAwait(r), Promise.resolve(Io(r)).then(() => {
                        P.unusedWorkers.push(e)
                    }).catch(rr)
                },
                threadInitTLS() {
                    P.tlsInitFunctions.forEach(e => e())
                },
                loadWasmModuleToWorker: e => new Promise(r => {
                    e.onmessage = i => {
                        var o = i.data,
                            s = o.cmd;
                        if (o.targetThread && o.targetThread != he()) {
                            var c = P.pthreads[o.targetThread];
                            c?.postMessage(o);
                            return
                        }
                        if (o === "setimmediate" || o === "_si") {
                            e.postMessage(o);
                            return
                        }
                        switch (s) {
                            case 4:
                                tr();
                                break;
                            case 5:
                                wt(o);
                                break;
                            case 6:
                                ge(() => xt(o.thread));
                                break;
                            case 3:
                                r(e);
                                break;
                            case 9:
                                l[o.handler](...o.args);
                                break;
                            default:
                                s && K(`worker sent an unknown command ${s}`)
                        }
                    }, e.onerror = i => {
                        var o = "worker sent an error!";
                        throw K(`${o} ${i.filename}:${i.lineno}: ${i.message}`), i
                    };
                    var t = [],
                        n = ["onAbort", "print"];
                    for (var a of n) l.propertyIsEnumerable(a) && t.push(a);
                    e.postMessage({
                        cmd: 1,
                        handlers: t,
                        wasmMemory: De,
                        wasmModule: we
                    })
                }),
                async loadWasmModuleToAllWorkers() {
                    if (F) return;
                    let e = Promise.all(P.unusedWorkers.map(P.loadWasmModuleToWorker));
                    l.pthreadPoolReady = e
                },
                allocateUnusedWorker() {
                    var e, r = te;
                    return l.mainScriptUrlOrBlob && (r = l.mainScriptUrlOrBlob, typeof r != "string" && (r = URL.createObjectURL(r))), e = new Worker(r, {
                        name: "em-pthread"
                    }), P.unusedWorkers.push(e), e
                },
                getNewWorker() {
                    if (P.unusedWorkers.length == 0) {
                        var e = P.allocateUnusedWorker();
                        P.loadWasmModuleToWorker(e)
                    }
                    return P.unusedWorkers.pop()
                }
            },
            p;

        function Yo(e) {
            var r = p[e + 48 >>> 2 >>> 0],
                t = p[e + 52 >>> 2 >>> 0],
                n = r - t;
            vo(r, n), Qe(r)
        }
        var Ar = [],
            $ = e => {
                var r = Ar[e];
                return r || (Ar[e] = r = jo.get(e), H.isAsyncExport(r) && (Ar[e] = r = H.makeAsyncFunction(r))), r
            },
            Qo = async (e, r) => {
                Ne = 0;
                var t = WebAssembly.promising($(e))(r);

                function n(a) {
                    if (Sr()) {
                        Fe = a;
                        return
                    }
                    st(a)
                }
                t = await t, n(t)
            }, Zo = e => P.tlsInitFunctions.push(e), De, es = 9007199254740992, rs = -9007199254740992, Q = e => e < rs || e > es ? NaN : Number(e), Tt = globalThis.TextDecoder && new TextDecoder, At = (e, r, t, n) => {
                var a = r + t;
                if (n) return a;
                for (; e[r] && !(r >= a);) ++r;
                return r
            }, ts = (e, r = 0, t, n) => {
                r >>>= 0;
                var a = At(e, r, t, n);
                if (a - r > 16 && e.buffer && Tt) return Tt.decode(e.buffer instanceof ArrayBuffer ? e.subarray(r, a) : e.slice(r, a));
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
                        var u = o - 65536;
                        i += String.fromCharCode(55296 | u >> 10, 56320 | u & 1023)
                    }
                }
                return i
            }, W, C = (e, r, t) => (e >>>= 0, e ? ts(W, e, r, t) : "");

        function ns(e, r, t, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, Ie(`Assertion failed: ${C(e)}, at: ` + [r ? C(r) : "unknown filename", t, n ? C(n) : "unknown function"])
        }

        function as(e, r) {
            return e >>>= 0, $(e)(r)
        }

        function Bt(e, r, t, n) {
            return F ? R(2, 0, 1, e, r, t, n) : Et(e, r, t, n)
        }
        var is = () => !!globalThis.SharedArrayBuffer;

        function Et(e, r, t, n) {
            if (e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0, !is()) return 6;
            var a = [],
                i = 0;
            if (F && (!a.length || i)) return Bt(e, r, t, n);
            if (i) return i;
            var o = {
                startRoutine: t,
                pthread_ptr: e,
                arg: n,
                transferList: a
            };
            return F ? (o.cmd = 5, postMessage(o, a), 0) : wt(o)
        }

        function Ft() {
            return F ? R(3, 0, 1) : 0
        }

        function It() {
            return F ? R(4, 0, 1) : 0
        }

        function Dt() {
            return F ? R(5, 0, 1) : 0
        }

        function Ot() {
            return F ? R(6, 0, 1) : 0
        }
        var os = () => Ie(""),
            se = e => {
                e >>>= 0;
                for (var r = "";;) {
                    var t = W[e++ >>> 0];
                    if (!t) return r;
                    r += String.fromCharCode(t)
                }
            },
            Oe = {},
            Me = {},
            er = {};
        class ss extends Error {
            constructor(r) {
                super(r), this.name = "BindingError"
            }
        }
        var ce = e => {
            throw new ss(e)
        };

        function cs(e, r, t = {}) {
            var n = r.name;
            if (e || ce(`type "${n}" must have a positive integer typeid pointer`), Me.hasOwnProperty(e)) {
                if (t.ignoreDuplicateRegistrations) return;
                ce(`Cannot register type '${n}' twice`)
            }
            if (Me[e] = r, delete er[e], Oe.hasOwnProperty(e)) {
                var a = Oe[e];
                delete Oe[e], a.forEach(i => i())
            }
        }

        function de(e, r, t = {}) {
            return cs(e, r, t)
        }
        var L, ne, Te, Mt, Rt = (e, r, t) => {
                switch (r) {
                    case 1:
                        return t ? n => L[n >>> 0] : n => W[n >>> 0];
                    case 2:
                        return t ? n => ne[n >>> 1 >>> 0] : n => Te[n >>> 1 >>> 0];
                    case 4:
                        return t ? n => m[n >>> 2 >>> 0] : n => p[n >>> 2 >>> 0];
                    case 8:
                        return t ? n => Z[n >>> 3 >>> 0] : n => Mt[n >>> 3 >>> 0];
                    default:
                        throw new TypeError(`invalid integer width (${r}): ${e}`)
                }
            },
            ls = function(e, r, t, n, a) {
                e >>>= 0, r >>>= 0, t >>>= 0, r = se(r);
                const i = n === 0n;
                let o = s => s;
                if (i) {
                    const s = t * 8;
                    o = c => BigInt.asUintN(s, c), a = o(a)
                }
                de(e, {
                    name: r,
                    fromWireType: o,
                    toWireType: (s, c) => (typeof c == "number" && (c = BigInt(c)), c),
                    readValueFromPointer: Rt(r, t, !i),
                    destructorFunction: null
                })
            };

        function us(e, r, t, n) {
            e >>>= 0, r >>>= 0, r = se(r), de(e, {
                name: r,
                fromWireType: function(a) {
                    return !!a
                },
                toWireType: function(a, i) {
                    return i ? t : n
                },
                readValueFromPointer: function(a) {
                    return this.fromWireType(W[a >>> 0])
                },
                destructorFunction: null
            })
        }
        var Wt = [],
            Ae = [0, 1, , 1, null, 1, !0, 1, !1, 1],
            Lt = [];

        function fs(e) {
            if (e >>>= 0, e > 9 && --Ae[e + 1] === 0) {
                var r = Ae[e];
                Ae[e] = void 0;
                var t = Lt[e];
                t && (Lt[e] = void 0, t(r)), Wt.push(e)
            }
        }
        var jt = {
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
                        const r = Wt.pop() || Ae.length;
                        return Ae[r] = e, Ae[r + 1] = 1, r
                    }
                }
            }
        };

        function Br(e) {
            return this.fromWireType(p[e >>> 2 >>> 0])
        }
        var ds = {
            name: "emscripten::val",
            fromWireType: e => {
                var r = jt.toValue(e);
                return fs(e), r
            },
            toWireType: (e, r) => jt.toHandle(r),
            readValueFromPointer: Br,
            destructorFunction: null
        };

        function _s(e) {
            return e >>>= 0, de(e, ds)
        }
        var ee, ms = (e, r) => {
                switch (r) {
                    case 4:
                        return function(t) {
                            return this.fromWireType(ee[t >>> 2 >>> 0])
                        };
                    case 8:
                        return function(t) {
                            return this.fromWireType(N[t >>> 3 >>> 0])
                        };
                    default:
                        throw new TypeError(`invalid float width (${r}): ${e}`)
                }
            },
            ps = function(e, r, t) {
                e >>>= 0, r >>>= 0, t >>>= 0, r = se(r), de(e, {
                    name: r,
                    fromWireType: n => n,
                    toWireType: (n, a) => a,
                    readValueFromPointer: ms(r, t),
                    destructorFunction: null
                })
            },
            gs = (e, r) => Object.defineProperty(r, "name", {
                value: e
            }),
            vs = e => {
                for (; e.length;) {
                    var r = e.pop(),
                        t = e.pop();
                    t(r)
                }
            };

        function bs(e) {
            for (var r = 1; r < e.length; ++r)
                if (e[r] !== null && e[r].destructorFunction === void 0) return !0;
            return !1
        }

        function hs(e, r, t, n, a, i) {
            var o = r.length;
            o < 2 && ce("argTypes array size mismatch! Must at least get return value and receiver (this) types!");
            var s = r[1] !== null && t !== null,
                c = bs(r),
                u = !r[0].isVoid,
                d = o - 2,
                _ = new Array(d),
                h = [],
                w = [],
                S = function(...E) {
                    w.length = 0;
                    var b;
                    h.length = s ? 2 : 1, h[0] = a, s && (b = r[1].toWireType(w, this), h[1] = b);
                    for (var D = 0; D < d; ++D) _[D] = r[D + 2].toWireType(w, E[D]), h.push(_[D]);
                    var A = n(...h);

                    function O(z) {
                        if (c) vs(w);
                        else
                            for (var G = s ? 1 : 2; G < r.length; G++) {
                                var M = G === 1 ? b : _[G - 2];
                                r[G].destructorFunction !== null && r[G].destructorFunction(M)
                            }
                        if (u) return r[0].fromWireType(z)
                    }
                    return i ? A.then(O) : O(A)
                };
            return gs(e, S)
        }
        var ys = (e, r, t) => {
                if (e[r].overloadTable === void 0) {
                    var n = e[r];
                    e[r] = function(...a) {
                        return e[r].overloadTable.hasOwnProperty(a.length) || ce(`Function '${t}' called with an invalid number of arguments (${a.length}) - expects one of (${e[r].overloadTable})!`), e[r].overloadTable[a.length].apply(this, a)
                    }, e[r].overloadTable = [], e[r].overloadTable[n.argCount] = n
                }
            },
            xs = (e, r, t) => {
                l.hasOwnProperty(e) ? ((t === void 0 || l[e].overloadTable !== void 0 && l[e].overloadTable[t] !== void 0) && ce(`Cannot register public name '${e}' twice`), ys(l, e, e), l[e].overloadTable.hasOwnProperty(t) && ce(`Cannot register multiple overloads of a function with the same number of arguments (${t})!`), l[e].overloadTable[t] = r) : (l[e] = r, l[e].argCount = t)
            },
            ws = (e, r) => {
                for (var t = [], n = 0; n < e; n++) t.push(p[r + n * 4 >>> 2 >>> 0]);
                return t
            };
        class Cs extends Error {
            constructor(r) {
                super(r), this.name = "InternalError"
            }
        }
        var Pt = e => {
                throw new Cs(e)
            },
            Ss = (e, r, t) => {
                l.hasOwnProperty(e) || Pt("Replacing nonexistent public symbol"), l[e].overloadTable !== void 0 && t !== void 0 ? l[e].overloadTable[t] = r : (l[e] = r, l[e].argCount = t)
            },
            ks = (e, r, t = [], n = !1) => {
                var a = $(r);
                n && (a = WebAssembly.promising(a));
                var i = a(...t);

                function o(s) {
                    return e[0] == "p" ? s >>> 0 : s
                }
                return n ? i.then(o) : o(i)
            },
            Ts = (e, r, t = !1) => (...n) => ks(e, r, n, t),
            As = (e, r, t = !1) => {
                e = se(e);

                function n() {
                    if (e.includes("p")) return Ts(e, r, t);
                    var i = $(r);
                    return t && (i = WebAssembly.promising(i)), i
                }
                var a = n();
                return typeof a != "function" && ce(`unknown function pointer with signature ${e}: ${r}`), a
            };
        class Bs extends Error {}
        var Es = e => {
                var r = mo(e),
                    t = se(r);
                return q(r), t
            },
            Fs = (e, r) => {
                var t = [],
                    n = {};

                function a(i) {
                    if (!n[i] && !Me[i]) {
                        if (er[i]) {
                            er[i].forEach(a);
                            return
                        }
                        t.push(i), n[i] = !0
                    }
                }
                throw r.forEach(a), new Bs(`${e}: ` + t.map(Es).join([", "]))
            },
            Is = (e, r, t) => {
                e.forEach(s => er[s] = r);

                function n(s) {
                    var c = t(s);
                    c.length !== e.length && Pt("Mismatched type converter count");
                    for (var u = 0; u < e.length; ++u) de(e[u], c[u])
                }
                var a = new Array(r.length),
                    i = [],
                    o = 0;
                for (let [s, c] of r.entries()) Me.hasOwnProperty(c) ? a[s] = Me[c] : (i.push(c), Oe.hasOwnProperty(c) || (Oe[c] = []), Oe[c].push(() => {
                    a[s] = Me[c], ++o, o === i.length && n(a)
                }));
                i.length === 0 && n(a)
            },
            Ds = e => {
                e = e.trim();
                const r = e.indexOf("(");
                return r === -1 ? e : e.slice(0, r)
            };

        function Os(e, r, t, n, a, i, o, s) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0, i >>>= 0;
            var c = ws(r, t);
            e = se(e), e = Ds(e), a = As(n, a, o), xs(e, function() {
                Fs(`Cannot call ${e} due to unbound types`, c)
            }, r - 1), Is([], c, u => {
                var d = [u[0], null].concat(u.slice(1));
                return Ss(e, hs(e, d, null, a, i, o), r - 1), []
            })
        }
        var Ms = function(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, t >>>= 0, r = se(r);
            const i = n === 0;
            let o = c => c;
            if (i) {
                var s = 32 - 8 * t;
                o = c => c << s >>> s, a = o(a)
            }
            de(e, {
                name: r,
                fromWireType: o,
                toWireType: (c, u) => u,
                readValueFromPointer: Rt(r, t, n !== 0),
                destructorFunction: null
            })
        };

        function Rs(e, r, t) {
            e >>>= 0, t >>>= 0;
            var n = [Int8Array, Uint8Array, Int16Array, Uint16Array, Int32Array, Uint32Array, Float32Array, Float64Array, BigInt64Array, BigUint64Array],
                a = n[r];

            function i(o) {
                var s = p[o >>> 2 >>> 0],
                    c = p[o + 4 >>> 2 >>> 0];
                return new a(L.buffer, c, s)
            }
            t = se(t), de(e, {
                name: t,
                fromWireType: i,
                readValueFromPointer: i
            }, {
                ignoreDuplicateRegistrations: !0
            })
        }
        var Ws = (e, r, t, n) => {
                if (t >>>= 0, !(n > 0)) return 0;
                for (var a = t, i = t + n - 1, o = 0; o < e.length; ++o) {
                    var s = e.codePointAt(o);
                    if (s <= 127) {
                        if (t >= i) break;
                        r[t++ >>> 0] = s
                    } else if (s <= 2047) {
                        if (t + 1 >= i) break;
                        r[t++ >>> 0] = 192 | s >> 6, r[t++ >>> 0] = 128 | s & 63
                    } else if (s <= 65535) {
                        if (t + 2 >= i) break;
                        r[t++ >>> 0] = 224 | s >> 12, r[t++ >>> 0] = 128 | s >> 6 & 63, r[t++ >>> 0] = 128 | s & 63
                    } else {
                        if (t + 3 >= i) break;
                        r[t++ >>> 0] = 240 | s >> 18, r[t++ >>> 0] = 128 | s >> 12 & 63, r[t++ >>> 0] = 128 | s >> 6 & 63, r[t++ >>> 0] = 128 | s & 63, o++
                    }
                }
                return r[t >>> 0] = 0, t - a
            },
            U = (e, r, t) => Ws(e, W, r, t),
            re = e => {
                for (var r = 0, t = 0; t < e.length; ++t) {
                    var n = e.charCodeAt(t);
                    n <= 127 ? r++ : n <= 2047 ? r += 2 : n >= 55296 && n <= 57343 ? (r += 4, ++t) : r += 3
                }
                return r
            };

        function Ls(e, r) {
            e >>>= 0, r >>>= 0, r = se(r);
            var t = !0;
            de(e, {
                name: r,
                fromWireType(n) {
                    var a = p[n >>> 2 >>> 0],
                        i = n + 4,
                        o;
                    if (t) o = C(i, a, !0);
                    else {
                        o = "";
                        for (var s = 0; s < a; ++s) o += String.fromCharCode(W[i + s >>> 0])
                    }
                    return q(n), o
                },
                toWireType(n, a) {
                    a instanceof ArrayBuffer && (a = new Uint8Array(a));
                    var i, o = typeof a == "string";
                    o || ArrayBuffer.isView(a) && a.BYTES_PER_ELEMENT == 1 || ce("Cannot pass non-string to std::string"), t && o ? i = re(a) : i = a.length;
                    var s = J(4 + i + 1),
                        c = s + 4;
                    if (p[s >>> 2 >>> 0] = i, o)
                        if (t) U(a, c, i + 1);
                        else
                            for (var u = 0; u < i; ++u) {
                                var d = a.charCodeAt(u);
                                d > 255 && (q(s), ce("String has UTF-16 code units that do not fit in 8 bits")), W[c + u >>> 0] = d
                            } else W.set(a, c >>> 0);
                    return n !== null && n.push(q, s), s
                },
                readValueFromPointer: Br,
                destructorFunction(n) {
                    q(n)
                }
            })
        }
        var Gt = globalThis.TextDecoder ? new TextDecoder("utf-16le") : void 0,
            js = (e, r, t) => {
                var n = e >>> 1,
                    a = At(Te, n, r / 2, t);
                if (a - n > 16 && Gt) return Gt.decode(Te.slice(n, a));
                for (var i = "", o = n; o < a; ++o) {
                    var s = Te[o >>> 0];
                    i += String.fromCharCode(s)
                }
                return i
            },
            Ps = (e, r, t = 2147483647) => {
                if (t < 2) return 0;
                t -= 2;
                for (var n = r, a = t < e.length * 2 ? t / 2 : e.length, i = 0; i < a; ++i) {
                    var o = e.charCodeAt(i);
                    ne[r >>> 1 >>> 0] = o, r += 2
                }
                return ne[r >>> 1 >>> 0] = 0, r - n
            },
            Gs = e => e.length * 2,
            Us = (e, r, t) => {
                for (var n = "", a = e >>> 2, i = 0; !(i >= r / 4); i++) {
                    var o = p[a + i >>> 0];
                    if (!o && !t) break;
                    n += String.fromCodePoint(o)
                }
                return n
            },
            Vs = (e, r, t = 2147483647) => {
                if (r >>>= 0, t < 4) return 0;
                for (var n = r, a = n + t - 4, i = 0; i < e.length; ++i) {
                    var o = e.codePointAt(i);
                    if (o > 65535 && i++, m[r >>> 2 >>> 0] = o, r += 4, r + 4 > a) break
                }
                return m[r >>> 2 >>> 0] = 0, r - n
            },
            Ns = e => {
                for (var r = 0, t = 0; t < e.length; ++t) {
                    var n = e.codePointAt(t);
                    n > 65535 && t++, r += 4
                }
                return r
            };

        function Js(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0, t = se(t);
            var n, a, i;
            r === 2 ? (n = js, a = Ps, i = Gs) : (n = Us, a = Vs, i = Ns), de(e, {
                name: t,
                fromWireType: o => {
                    var s = p[o >>> 2 >>> 0],
                        c = n(o + 4, s * r, !0);
                    return q(o), c
                },
                toWireType: (o, s) => {
                    typeof s != "string" && ce(`Cannot pass non-string to C++ string type ${t}`);
                    var c = i(s),
                        u = J(4 + c + r);
                    return p[u >>> 2 >>> 0] = c / r, a(s, u + 4, c + r), o !== null && o.push(q, u), u
                },
                readValueFromPointer: Br,
                destructorFunction(o) {
                    q(o)
                }
            })
        }
        var Hs = function(e, r) {
            e >>>= 0, r >>>= 0, r = se(r), de(e, {
                isVoid: !0,
                name: r,
                fromWireType: () => {},
                toWireType: (t, n) => {}
            })
        };

        function zs(e, r, t) {
            r >>>= 0, t >>>= 0;
            var n = ae.xhrs.get(e).getAllResponseHeaders();
            return U(n, r, t) + 1
        }

        function $s(e) {
            return re(ae.xhrs.get(e).getAllResponseHeaders())
        }

        function qs(e) {
            e >>>= 0;
            var r = !je;
            try {
                Atomics.wait(m, 0, 0, 0), r = !0
            } catch {}
            ot(e, !fe, 1, r, 262144, !1), P.threadInitTLS()
        }
        var Er = () => new Error().stack.toString(),
            Xs = e => {
                var r = Er(),
                    t = r.split(`
`);
                r = "";
                var n = new RegExp("\\s*(.*?)@(.*?):([0-9]+):([0-9]+)"),
                    a = new RegExp("\\s*at (.*?) \\((.*):(.*):(.*)\\)");
                for (var i of t) {
                    var o = "",
                        s = "",
                        c = 0,
                        u = 0,
                        d = a.exec(i);
                    if (d?.length == 5) o = d[1], s = d[2], c = d[3], u = d[4];
                    else if (d = n.exec(i), d?.length >= 4) o = d[1], s = d[2], c = d[3], u = d[4] | 0;
                    else {
                        r += i + `
`;
                        continue
                    }
                    if (o == "_emscripten_log" || o == "_emscripten_get_callstack") {
                        r = "";
                        continue
                    }
                    e & 24 && (e & 64 && (s = s.substring(s.replace(/\\/g, "/").lastIndexOf("/") + 1)), r += `    at ${o} (${s}:${c}:${u})
`)
                }
                return r = r.replace(/\s+$/, ""), r
            };

        function Ks(e, r) {
            r >>>= 0, r = C(r), e & 24 && (r = r.replace(/\s+$/, ""), r += (r.length > 0 ? `
` : "") + Xs(e)), e & 1 ? e & 4 ? console.error(r) : e & 2 ? console.warn(r) : e & 512 ? console.info(r) : e & 256 ? console.debug(r) : console.log(r) : e & 6 ? K(r) : Ke(r)
        }
        var rr = e => {
                if (e instanceof ht || e == "unwind") return Fe;
                Ue(1, e)
            },
            Ut = () => {
                if (!Sr()) try {
                    if (F) {
                        he() && st(Fe);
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
                    Ut()
                }
            };

        function Fr(e) {
            if (e >>>= 0, !kt) {
                var r = Atomics.waitAsync(m, e >>> 2, e);
                r.value.then(tr);
                var t = e + 112;
                Atomics.store(m, t >>> 2, 1)
            }
        }
        var tr = () => {
            var e = he();
            e && ge(() => {
                Fr(e), Do()
            })
        };

        function Ys(e, r) {
            if (e >>>= 0, r >>>= 0, e == r) setTimeout(tr);
            else if (F) postMessage({
                targetThread: e,
                cmd: 4
            });
            else {
                var t = P.pthreads[e];
                if (!t) return;
                t.postMessage({
                    cmd: 4
                })
            }
        }
        var Ir = [];

        function Qs(e, r, t, n, a, i, o) {
            r >>>= 0, t >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, Ir.length = 0;
            for (var s = a >>> 3, c = a + n >>> 3; s < c;) {
                var u;
                Z[s++ >>> 0] ? u = Z[s++ >>> 0] : u = N[s++ >>> 0], Ir.push(u)
            }
            var d = r ? Ur[r] : Sm[e];
            P.currentProxiedOperationCallerThread = t;
            var _ = d(...Ir);
            if (P.currentProxiedOperationCallerThread = 0, i) {
                _.then(h => Eo(i, o, h));
                return
            }
            return _
        }
        var Zs = () => {
            Ne = 0
        };

        function ec(e) {
            e >>>= 0, F ? postMessage({
                cmd: 6,
                thread: e
            }) : xt(e)
        }

        function rc(e) {
            e >>>= 0
        }

        function tc(e, r) {
            e = Q(e), r >>>= 0;
            var t = new Date(e * 1e3);
            if (isNaN(t.getTime())) return 1;
            m[r >>> 2 >>> 0] = t.getUTCSeconds(), m[r + 4 >>> 2 >>> 0] = t.getUTCMinutes(), m[r + 8 >>> 2 >>> 0] = t.getUTCHours(), m[r + 12 >>> 2 >>> 0] = t.getUTCDate(), m[r + 16 >>> 2 >>> 0] = t.getUTCMonth(), m[r + 20 >>> 2 >>> 0] = t.getUTCFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = t.getUTCDay();
            var n = Date.UTC(t.getUTCFullYear(), 0, 1, 0, 0, 0, 0),
                a = (t.getTime() - n) / (1e3 * 60 * 60 * 24) | 0;
            return m[r + 28 >>> 2 >>> 0] = a, 0
        }
        var nc = e => e % 4 === 0 && (e % 100 !== 0 || e % 400 === 0),
            ac = [0, 31, 60, 91, 121, 152, 182, 213, 244, 274, 305, 335],
            ic = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334],
            Vt = e => {
                var r = nc(e.getFullYear()),
                    t = r ? ac : ic,
                    n = t[e.getMonth()] + e.getDate() - 1;
                return n
            };

        function oc(e, r) {
            e = Q(e), r >>>= 0;
            var t = new Date(e * 1e3);
            if (isNaN(t.getTime())) return 1;
            m[r >>> 2 >>> 0] = t.getSeconds(), m[r + 4 >>> 2 >>> 0] = t.getMinutes(), m[r + 8 >>> 2 >>> 0] = t.getHours(), m[r + 12 >>> 2 >>> 0] = t.getDate(), m[r + 16 >>> 2 >>> 0] = t.getMonth(), m[r + 20 >>> 2 >>> 0] = t.getFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = t.getDay();
            var n = Vt(t) | 0;
            m[r + 28 >>> 2 >>> 0] = n, m[r + 36 >>> 2 >>> 0] = -(t.getTimezoneOffset() * 60);
            var a = new Date(t.getFullYear(), 0, 1),
                i = new Date(t.getFullYear(), 6, 1).getTimezoneOffset(),
                o = a.getTimezoneOffset(),
                s = (i != o && t.getTimezoneOffset() == Math.min(o, i)) | 0;
            return m[r + 32 >>> 2 >>> 0] = s, 0
        }
        var sc = function(e) {
                e >>>= 0;
                var r = (() => {
                    var t = new Date(m[e + 20 >>> 2 >>> 0] + 1900, m[e + 16 >>> 2 >>> 0], m[e + 12 >>> 2 >>> 0], m[e + 8 >>> 2 >>> 0], m[e + 4 >>> 2 >>> 0], m[e >>> 2 >>> 0], 0);
                    if (isNaN(t.getTime())) return -1;
                    var n = m[e + 32 >>> 2 >>> 0],
                        a = t.getTimezoneOffset(),
                        i = new Date(t.getFullYear(), 0, 1),
                        o = new Date(t.getFullYear(), 6, 1).getTimezoneOffset(),
                        s = i.getTimezoneOffset(),
                        c = Math.min(s, o);
                    if (n < 0) n = +(o != s && c == a);
                    else if (n > 0 != (c == a)) {
                        var u = Math.max(s, o),
                            d = n > 0 ? c : u;
                        if (t.setTime(t.getTime() + (d - a) * 6e4), isNaN(t.getTime())) return -1
                    }
                    m[e + 32 >>> 2 >>> 0] = n, m[e + 24 >>> 2 >>> 0] = t.getDay();
                    var _ = Vt(t) | 0;
                    return m[e + 28 >>> 2 >>> 0] = _, m[e >>> 2 >>> 0] = t.getSeconds(), m[e + 4 >>> 2 >>> 0] = t.getMinutes(), m[e + 8 >>> 2 >>> 0] = t.getHours(), m[e + 12 >>> 2 >>> 0] = t.getDate(), m[e + 16 >>> 2 >>> 0] = t.getMonth(), m[e + 20 >>> 2 >>> 0] = t.getYear(), t.getTime() / 1e3
                })();
                return BigInt(r)
            },
            Nt = {
                varargs: void 0,
                getStr(e) {
                    var r = C(e);
                    return r
                }
            };

        function Jt(e, r, t, n, a, i) {
            return F ? R(7, 0, 1, e, r, t, n, a, i) : (e >>>= 0, r >>>= 0, i = Q(i), isNaN(i) ? -22 : (Nt.doMsync(e, Nt.getStreamFromFD(a), r, n, i), 0))
        }
        var cc = function(e, r, t, n) {
                e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
                var a = new Date().getFullYear(),
                    i = new Date(a, 0, 1),
                    o = new Date(a, 6, 1),
                    s = i.getTimezoneOffset(),
                    c = o.getTimezoneOffset(),
                    u = Math.max(s, c);
                p[e >>> 2 >>> 0] = u * 60, m[r >>> 2 >>> 0] = +(s != c);
                var d = w => {
                        var S = w >= 0 ? "-" : "+",
                            E = Math.abs(w),
                            b = String(Math.floor(E / 60)).padStart(2, "0"),
                            D = String(E % 60).padStart(2, "0");
                        return `UTC${S}${b}${D}`
                    },
                    _ = d(s),
                    h = d(c);
                c < s ? (U(_, t, 17), U(h, n, 17)) : (U(_, n, 17), U(h, t, 17))
            },
            Ce = {
                application: "RobloxWasmPlayer",
                "application.version": "1.0.0",
                "uname.sysname": "Web"
            };

        function lc(e) {
            delete Ce[C(e)]
        }
        var nr = () => performance.timeOrigin + performance.now(),
            Ht = () => Date.now(),
            uc = 1,
            fc = e => e >= 0 && e <= 3;

        function dc(e, r, t) {
            if (r = Q(r), t >>>= 0, !fc(e)) return 28;
            var n;
            if (e === 0) n = Ht();
            else if (uc) n = nr();
            else return 52;
            var a = Math.round(n * 1e3 * 1e3);
            return Z[t >>> 3 >>> 0] = BigInt(a), 0
        }
        var Dr = [],
            zt = (e, r) => {
                Dr.length = 0;
                for (var t; t = W[e++ >>> 0];) {
                    var n = t != 105;
                    n &= t != 112, r += n && r % 8 ? 4 : 0, Dr.push(t == 112 ? p[r >>> 2 >>> 0] : t == 106 ? Z[r >>> 3 >>> 0] : t == 105 ? m[r >>> 2 >>> 0] : N[r >>> 3 >>> 0]), r += n ? 8 : 4
                }
                return Dr
            },
            $t = (e, r, t, n) => {
                var a = zt(r, t);
                return F ? R(0, e, n, ...a) : Ur[e](...a)
            };

        function _c(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, $t(e, r, t, 0)
        }
        var qt = (e, r, t) => {
            var n = zt(r, t);
            return Ur[e](...n)
        };

        function mc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, qt(e, r, t)
        }

        function pc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, qt(e, r, t)
        }

        function gc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, $t(e, r, t, 1)
        }
        var ve = () => {
                Ne += 1
            },
            _e = () => {
                Ne -= 1
            },
            vc = (e, r) => (ve(), setTimeout(() => {
                _e(), ge(e)
            }, r)),
            Or = (e, r) => {
                if (I.timingMode = e, I.timingValue = r, !I.func) return 1;
                if (I.scheduler || ve(), e == 0) I.scheduler = function() {
                    var o = Math.max(0, I.tickStartTime + r - nr()) | 0;
                    setTimeout(I.runner, o)
                };
                else if (e == 1) I.scheduler = function() {
                    I.requestAnimationFrame(I.runner)
                };
                else {
                    if (!I.setImmediate)
                        if (globalThis.scheduler) I.setImmediate = scheduler.postTask.bind(scheduler);
                        else {
                            var t = [],
                                n = "setimmediate",
                                a = i => {
                                    i.data === n && (i.stopPropagation(), t.shift()())
                                };
                            addEventListener("message", a, !0), I.setImmediate = i => {
                                t.push(i), fe ? postMessage(n) : postMessage(n, "*")
                            }
                        } I.scheduler = function() {
                        I.setImmediate(I.runner)
                    }
                }
                return 0
            },
            bc = (e, r, t, n, a) => {
                I.func = e, I.arg = n;
                var i = I.currentlyRunningMainloop;

                function o() {
                    return i < I.currentlyRunningMainloop ? (Ut(), !1) : !0
                }
                if (I.runner = function() {
                        if (!Ee) {
                            if (I.queue.length > 0) {
                                var c = Date.now(),
                                    u = I.queue.shift();
                                if (u.func(u.arg), I.remainingBlockers) {
                                    var d = I.remainingBlockers,
                                        _ = d % 1 == 0 ? d - 1 : Math.floor(d);
                                    u.counted ? I.remainingBlockers = _ : (_ = _ + .5, I.remainingBlockers = (8 * d + _) / 9)
                                }
                                if (I.updateStatus(), !o()) return;
                                setTimeout(I.runner, 0);
                                return
                            }
                            if (o()) {
                                if (I.currentFrameNumber = I.currentFrameNumber + 1 | 0, I.timingMode == 1 && I.timingValue > 1 && I.currentFrameNumber % I.timingValue != 0) {
                                    I.scheduler();
                                    return
                                } else I.timingMode == 0 && (I.tickStartTime = nr());
                                I.runIter(e), o() && I.scheduler()
                            }
                        }
                    }, a || (r > 0 ? Or(0, 1e3 / r) : Or(1, 1), I.scheduler()), t) throw "unwind"
            },
            I = {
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
                    I.scheduler && (I.scheduler = null, I.currentlyRunningMainloop++, _e())
                },
                resume() {
                    I.currentlyRunningMainloop++;
                    var e = I.timingMode,
                        r = I.timingValue,
                        t = I.func;
                    I.func = null, bc(t, 0, !1, I.arg, !0), Or(e, r), I.scheduler()
                },
                updateStatus() {
                    if (l.setStatus) {
                        var e = l.statusMessage || "Please wait...",
                            r = I.remainingBlockers ?? 0,
                            t = I.expectedBlockers ?? 0;
                        r ? r < t ? l.setStatus("{message} ({expected - remaining}/{expected})") : l.setStatus(e) : l.setStatus("")
                    }
                },
                init() {},
                runIter(e) {
                    if (!Ee) {
                        for (var r of I.preMainLoop)
                            if (r() === !1) return;
                        ge(e);
                        for (var t of I.postMainLoop) t()
                    }
                },
                nextRAF: 0,
                fakeRequestAnimationFrame(e) {
                    var r = Date.now();
                    if (!I.nextRAF) I.nextRAF = r + 1e3 / 60;
                    else
                        for (; r + 2 >= I.nextRAF;) I.nextRAF += 1e3 / 60;
                    var t = Math.max(I.nextRAF - r, 0);
                    setTimeout(e, t)
                },
                requestAnimationFrame(e) {
                    globalThis.requestAnimationFrame ? requestAnimationFrame(e) : I.fakeRequestAnimationFrame(e)
                }
            },
            hc = e => (ve(), I.requestAnimationFrame(() => {
                _e(), ge(e)
            })),
            yc = function(e, r, t) {
                e >>>= 0, r >>>= 0;
                var n = () => $(e)(r);
                t >= 0 ? vc(n, t) : hc(n)
            },
            xc = () => {};

        function wc(e) {
            e >>>= 0, console.error(C(e))
        }

        function Cc(e) {
            e >>>= 0, console.log(C(e))
        }

        function Sc(e) {
            e >>>= 0, console.warn(C(e))
        }

        function kc(e, r) {
            return e >>>= 0, r >>>= 0, K(C(e, r))
        }
        var Tc = [],
            pp = e => Tc.push(e),
            k = {
                removeAllEventListeners() {
                    for (; k.eventHandlers.length;) k._removeHandler(k.eventHandlers.length - 1);
                    k.deferredCalls = []
                },
                inEventHandler: 0,
                deferredCalls: [],
                deferCall(e, r, t) {
                    function n(i, o) {
                        if (i.length != o.length) return !1;
                        for (var s = 0; s < i.length; s++)
                            if (i[s] != o[s]) return !1;
                        return !0
                    }
                    for (var a of k.deferredCalls)
                        if (a.targetFunction == e && n(a.argsList, t)) return;
                    k.deferredCalls.push({
                        targetFunction: e,
                        precedence: r,
                        argsList: t
                    }), k.deferredCalls.sort((i, o) => i.precedence - o.precedence)
                },
                removeDeferredCalls(e) {
                    k.deferredCalls = k.deferredCalls.filter(r => r.targetFunction != e)
                },
                canPerformEventHandlerRequests() {
                    return navigator.userActivation.isActive
                },
                runDeferredCalls() {
                    if (k.canPerformEventHandlerRequests()) {
                        var e = k.deferredCalls;
                        k.deferredCalls = [];
                        for (var r of e) r.targetFunction(...r.argsList)
                    }
                },
                eventHandlers: [],
                removeAllHandlersOnTarget: (e, r) => {
                    for (var t = 0; t < k.eventHandlers.length; ++t) k.eventHandlers[t].target == e && (!r || r == k.eventHandlers[t].eventTypeString) && k._removeHandler(t--)
                },
                _removeHandler(e) {
                    var r = k.eventHandlers[e];
                    r.target.removeEventListener(r.eventTypeString, r.eventListenerFunc, r.useCapture), k.eventHandlers.splice(e, 1)
                },
                registerOrRemoveHandler(e) {
                    if (!e.target) return -4;
                    if (e.callbackfunc) e.eventListenerFunc = function(t) {
                        ++k.inEventHandler, k.currentEventHandler = e, k.runDeferredCalls(), e.handlerFunc(t), k.runDeferredCalls(), --k.inEventHandler
                    }, e.target.addEventListener(e.eventTypeString, e.eventListenerFunc, e.useCapture), k.eventHandlers.push(e);
                    else
                        for (var r = 0; r < k.eventHandlers.length; ++r) k.eventHandlers[r].target == e.target && k.eventHandlers[r].eventTypeString == e.eventTypeString && k._removeHandler(r--);
                    return 0
                },
                removeSingleHandler(e) {
                    let r = !1;
                    for (let t = 0; t < k.eventHandlers.length; ++t) {
                        const n = k.eventHandlers[t];
                        n.target === e.target && n.eventTypeId === e.eventTypeId && n.callbackfunc === e.callbackfunc && n.userData === e.userData && (k._removeHandler(t--), r = !0)
                    }
                    return r ? 0 : -5
                },
                getTargetThreadForEventCallback(e) {
                    switch (e) {
                        case 1:
                            return 0;
                        case 2:
                            return P.currentProxiedOperationCallerThread;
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
            Mr = e => {
                if (e.requestPointerLock) e.requestPointerLock();
                else return document.body.requestPointerLock ? -3 : -1;
                return 0
            };

        function Xt() {
            return F ? R(8, 0, 1) : (k.removeDeferredCalls(Mr), document.exitPointerLock ? (document.exitPointerLock(), 0) : -1)
        }
        var Ac = () => {
            throw ve(), "unwind"
        };

        function Bc(e) {
            if (ae.xhrs.has(e)) {
                var r = ae.xhrs.get(e);
                ae.xhrs.free(e), r.readyState > 0 && r.readyState < 4 && r.abort()
            }
        }
        var Ec = e => e > 2 ? C(e) : e,
            ar = [0, globalThis.document ?? 0, globalThis.window ?? 0],
            me = e => {
                e = Ec(e);
                var r = ar[e] || globalThis.document?.querySelector(e);
                return r
            },
            Re = me,
            Kt = (e, r, t) => {
                var n = Re(e);
                if (!n) return -4;
                if (!n.controlTransferredOffscreen) m[r >>> 2 >>> 0] = n.width, m[t >>> 2 >>> 0] = n.height;
                else return -4;
                return 0
            };

        function Yt(e, r, t) {
            return F ? R(9, 0, 1, e, r, t) : Kt(e, r, t)
        }

        function Fc(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = Re(e);
            return n ? Kt(e, r, t) : Yt(e, r, t)
        }

        function Qt() {
            return F ? R(10, 0, 1) : devicePixelRatio
        }
        var Rr = e => ar.indexOf(e) < 0 ? e.getBoundingClientRect() : {
            left: 0,
            top: 0
        };

        function Zt(e, r, t) {
            if (F) return R(11, 0, 1, e, r, t);
            if (e >>>= 0, r >>>= 0, t >>>= 0, e = me(e), !e) return -4;
            var n = Rr(e);
            return N[r >>> 3 >>> 0] = n.width, N[t >>> 3 >>> 0] = n.height, 0
        }
        var en = (e, r) => {
            N[e >>> 3 >>> 0] = r.timestamp;
            for (var t = 0; t < r.axes.length; ++t) N[e + t * 8 + 16 >>> 3 >>> 0] = r.axes[t];
            for (var t = 0; t < r.buttons.length; ++t) L[e + t + 1040 >>> 0] = r.buttons[t].pressed, N[e + t * 8 + 528 >>> 3 >>> 0] = r.buttons[t].value;
            L[e + 1104 >>> 0] = r.connected, m[e + 1108 >>> 2 >>> 0] = r.index, m[e + 8 >>> 2 >>> 0] = r.axes.length, m[e + 12 >>> 2 >>> 0] = r.buttons.length, U(r.id, e + 1112, 64), U(r.mapping, e + 1176, 64)
        };

        function rn(e, r) {
            return F ? R(12, 0, 1, e, r) : (r >>>= 0, e < 0 || e >= k.lastGamepadState.length ? -5 : k.lastGamepadState[e] ? (en(r, k.lastGamepadState[e]), 0) : -7)
        }
        var Ic = () => W.length;

        function Dc() {
            return Ic()
        }

        function tn() {
            return F ? R(13, 0, 1) : k.lastGamepadState.length
        }
        var nn = e => {
            var r = ["hidden", "visible", "prerender", "unloaded"],
                t = r.indexOf(document.visibilityState);
            L[e >>> 0] = document.hidden, m[e + 4 >>> 2 >>> 0] = t
        };

        function an(e) {
            return F ? R(14, 0, 1, e) : (e >>>= 0, typeof document.visibilityState > "u" && typeof document.hidden > "u" ? -1 : (nn(e), 0))
        }
        var Oc = () => 2,
            Mc = () => navigator.hardwareConcurrency;

        function Rc(e, r) {
            return e >>>= 0, r >>>= 0, Ke(C(e, r))
        }
        var Be = {},
            be = e => {
                var r = re(e) + 1,
                    t = J(r);
                return t && U(e, t, r), t
            },
            ir = e => {
                var r;
                return (r = /\bwasm-function\[\d+\]:(0x[0-9a-f]+)/.exec(e)) ? +r[1] : (r = /:(\d+):\d+(?:\)|$)/.exec(e)) ? 2147483648 | +r[1] : 0
            },
            on = e => {
                for (var r of e) {
                    var t = ir(r);
                    t && (Be[t] = r)
                }
            };

        function Wc() {
            var e = Er().split(`
`);
            return e[0] == "Error" && e.shift(), on(e), Be.last_addr = ir(e[3]), Be.last_stack = e, Be.last_addr
        }

        function or(e) {
            e >>>= 0;
            var r = Be[e];
            if (!r) return 0;
            var t, n;
            if (n = /^\s+at .*\.wasm\.(.*) \(.*\)$/.exec(r)) t = n[1];
            else if (n = /^\s+at (.*) \(.*\)$/.exec(r)) t = n[1];
            else if (n = /^(.+?)@/.exec(r)) t = n[1];
            else return 0;
            return q(or.ret ?? 0), or.ret = be(t), or.ret
        }

        function sn(e, r) {
            return F ? R(15, 0, 1, e, r) : (e >>>= 0, e = me(e), e ? e.requestPointerLock ? k.canPerformEventHandlerRequests() ? Mr(e) : r ? (k.deferCall(Mr, 2, [e]), 1) : -2 : -1 : -4)
        }

        function Lc(e) {
            e >>>= 0;
            var r = W.length;
            return !1
        }
        var jc = ve;

        function sr() {
            if (F) return R(16, 0, 1);
            try {
                if (navigator.getGamepads) return (k.lastGamepadState = navigator.getGamepads()) ? 0 : -1
            } catch {
                navigator.getGamepads = null
            }
            return -1
        }
        var cn = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 256;
            k.focusEvent || (k.focusEvent = J(s));
            var c = d => {
                    var _ = k.getNodeNameForTarget(d.target),
                        h = d.target.id ?? "",
                        w = k.focusEvent;
                    U(_, w + 0, 128), U(h, w + 128, 128), o ? ye(o, n, a, w, s, r) : $(n)(a, w, r) && d.preventDefault()
                },
                u = {
                    target: me(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function ln(e, r, t, n, a) {
            return F ? R(17, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cn(e, r, t, n, 12, "blur", a))
        }
        var un = (e, r, t) => {
            var n = Re(e);
            if (!n || n.controlTransferredOffscreen) return -4;
            var a = !1;
            if (n.GLctxObject?.GLctx) {
                var i = n.GLctxObject.GLctx.getParameter(2978);
                a = !i[0] && !i[1] && i[2] === n.width && i[3] === n.height
            }
            return n.width = r, n.height = t, a && n.GLctxObject.GLctx.viewport(0, 0, r, t), 0
        };

        function fn(e, r, t) {
            return F ? R(18, 0, 1, e, r, t) : un(e, r, t)
        }

        function Pc(e, r, t) {
            e >>>= 0;
            var n = Re(e);
            return n ? un(e, r, t) : fn(e, r, t)
        }

        function dn(e, r, t, n, a) {
            return F ? R(19, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cn(e, r, t, n, 13, "focus", a))
        }
        var _n = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 1240;
            k.gamepadEvent || (k.gamepadEvent = J(s));
            var c = d => {
                    var _ = k.gamepadEvent;
                    en(_, d.gamepad), o ? ye(o, n, a, _, s, r) : $(n)(a, _, r) && d.preventDefault()
                },
                u = {
                    target: me(e),
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function mn(e, r, t, n) {
            return F ? R(20, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, sr() ? -1 : _n(2, e, r, t, 26, "gamepadconnected", n))
        }

        function pn(e, r, t, n) {
            return F ? R(21, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, sr() ? -1 : _n(2, e, r, t, 27, "gamepaddisconnected", n))
        }
        var gn = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 160;
            k.keyEvent || (k.keyEvent = J(s));
            var c = d => {
                    var _ = k.keyEvent;
                    N[_ >>> 3 >>> 0] = d.timeStamp;
                    var h = _ >>> 2;
                    m[h + 2 >>> 0] = d.location, L[_ + 12 >>> 0] = d.ctrlKey, L[_ + 13 >>> 0] = d.shiftKey, L[_ + 14 >>> 0] = d.altKey, L[_ + 15 >>> 0] = d.metaKey, L[_ + 16 >>> 0] = d.repeat, m[h + 5 >>> 0] = d.charCode, m[h + 6 >>> 0] = d.keyCode, m[h + 7 >>> 0] = d.which, U(d.key ?? "", _ + 32, 32), U(d.code ?? "", _ + 64, 32), U(d.char ?? "", _ + 96, 32), U(d.locale ?? "", _ + 128, 32), o ? ye(o, n, a, _, s, r) : $(n)(a, _, r) && d.preventDefault()
                },
                u = {
                    target: me(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function vn(e, r, t, n, a) {
            return F ? R(22, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, gn(e, r, t, n, 2, "keydown", a))
        }

        function bn(e, r, t, n, a) {
            return F ? R(23, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, gn(e, r, t, n, 3, "keyup", a))
        }
        var hn = (e, r, t) => {
                N[e >>> 3 >>> 0] = r.timeStamp;
                var n = e >>> 2;
                m[n + 2 >>> 0] = r.screenX, m[n + 3 >>> 0] = r.screenY, m[n + 4 >>> 0] = r.clientX, m[n + 5 >>> 0] = r.clientY, L[e + 24 >>> 0] = r.ctrlKey, L[e + 25 >>> 0] = r.shiftKey, L[e + 26 >>> 0] = r.altKey, L[e + 27 >>> 0] = r.metaKey, ne[n * 2 + 14 >>> 0] = r.button, ne[n * 2 + 15 >>> 0] = r.buttons, m[n + 8 >>> 0] = r.movementX, m[n + 9 >>> 0] = r.movementY;
                var a = Rr(t);
                m[n + 10 >>> 0] = r.clientX - (a.left | 0), m[n + 11 >>> 0] = r.clientY - (a.top | 0)
            },
            Je = (e, r, t, n, a, i, o) => {
                o = k.getTargetThreadForEventCallback(o);
                var s = 64;
                k.mouseEvent || (k.mouseEvent = J(s)), e = me(e);
                var c = d => {
                        hn(k.mouseEvent, d, e), o ? ye(o, n, a, k.mouseEvent, s, r) : $(n)(a, k.mouseEvent, r) && d.preventDefault()
                    },
                    u = {
                        target: e,
                        allowsDeferredCalls: i != "mousemove" && i != "mouseenter" && i != "mouseleave",
                        eventTypeString: i,
                        eventTypeId: a,
                        userData: r,
                        callbackfunc: n,
                        handlerFunc: c,
                        useCapture: t
                    };
                return k.registerOrRemoveHandler(u)
            };

        function yn(e, r, t, n, a) {
            return F ? R(24, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, Je(e, r, t, n, 5, "mousedown", a))
        }

        function xn(e, r, t, n, a) {
            return F ? R(25, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, Je(e, r, t, n, 33, "mouseenter", a))
        }

        function wn(e, r, t, n, a) {
            return F ? R(26, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, Je(e, r, t, n, 34, "mouseleave", a))
        }

        function Cn(e, r, t, n, a) {
            return F ? R(27, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, Je(e, r, t, n, 8, "mousemove", a))
        }

        function Sn(e, r, t, n, a) {
            return F ? R(28, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, Je(e, r, t, n, 6, "mouseup", a))
        }
        var Gc = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = u => {
                    o ? ye(o, n, a, 0, 0, r) : $(n)(a, 0, r) && u.preventDefault()
                },
                c = {
                    target: e,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: s,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(c)
        };

        function kn(e, r, t, n, a) {
            return F ? R(29, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, document.body?.requestPointerLock ? (e = me(e), e ? Gc(e, r, t, n, 38, "pointerlockerror", a) : -4) : -1)
        }
        var cr = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 1552;
            k.touchEvent || (k.touchEvent = J(s)), e = me(e);
            var c = d => {
                    var _, h = {},
                        w = d.touches;
                    for (let O of w) O.isChanged = O.onTarget = 0, h[O.identifier] = O;
                    for (let O of d.changedTouches) O.isChanged = 1, h[O.identifier] = O;
                    for (let O of d.targetTouches) h[O.identifier].onTarget = 1;
                    var S = k.touchEvent;
                    N[S >>> 3 >>> 0] = d.timeStamp, L[S + 12 >>> 0] = d.ctrlKey, L[S + 13 >>> 0] = d.shiftKey, L[S + 14 >>> 0] = d.altKey, L[S + 15 >>> 0] = d.metaKey;
                    var E = S + 16,
                        b = Rr(e),
                        D = 0;
                    for (let O of Object.values(h)) {
                        var A = E >>> 2;
                        if (m[A + 0 >>> 0] = O.identifier, m[A + 1 >>> 0] = O.screenX, m[A + 2 >>> 0] = O.screenY, m[A + 3 >>> 0] = O.clientX, m[A + 4 >>> 0] = O.clientY, m[A + 5 >>> 0] = O.pageX, m[A + 6 >>> 0] = O.pageY, L[E + 28 >>> 0] = O.isChanged, L[E + 29 >>> 0] = O.onTarget, m[A + 8 >>> 0] = O.clientX - (b.left | 0), m[A + 9 >>> 0] = O.clientY - (b.top | 0), E += 48, ++D > 31) break
                    }
                    m[S + 8 >>> 2 >>> 0] = D, o ? ye(o, n, a, S, s, r) : $(n)(a, S, r) && d.preventDefault()
                },
                u = {
                    target: e,
                    allowsDeferredCalls: i == "touchstart" || i == "touchend",
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function Tn(e, r, t, n, a) {
            return F ? R(30, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cr(e, r, t, n, 25, "touchcancel", a))
        }

        function An(e, r, t, n, a) {
            return F ? R(31, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cr(e, r, t, n, 23, "touchend", a))
        }

        function Bn(e, r, t, n, a) {
            return F ? R(32, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cr(e, r, t, n, 24, "touchmove", a))
        }

        function En(e, r, t, n, a) {
            return F ? R(33, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, cr(e, r, t, n, 22, "touchstart", a))
        }
        var Uc = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 8;
            k.visibilityChangeEvent || (k.visibilityChangeEvent = J(s));
            var c = d => {
                    var _ = k.visibilityChangeEvent;
                    nn(_), o ? ye(o, n, a, _, s, r) : $(n)(a, _, r) && d.preventDefault()
                },
                u = {
                    target: e,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function Fn(e, r, t, n) {
            return F ? R(34, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, ar[1] ? Uc(ar[1], e, r, t, 21, "visibilitychange", n) : -4)
        }
        var Vc = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 96;
            k.wheelEvent || (k.wheelEvent = J(s));
            var c = d => {
                    var _ = k.wheelEvent;
                    hn(_, d, e), N[_ + 64 >>> 3 >>> 0] = d.deltaX, N[_ + 72 >>> 3 >>> 0] = d.deltaY, N[_ + 80 >>> 3 >>> 0] = d.deltaZ, m[_ + 88 >>> 2 >>> 0] = d.deltaMode, o ? ye(o, n, a, _, s, r) : $(n)(a, _, r) && d.preventDefault()
                },
                u = {
                    target: e,
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(u)
        };

        function In(e, r, t, n, a) {
            return F ? R(35, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, e = me(e), e ? typeof e.onwheel < "u" ? Vc(e, r, t, n, 9, "wheel", a) : -1 : -4)
        }

        function Nc(e, r, t) {
            e >>>= 0, r >>>= 0;
            var n;
            Be.last_addr == e ? n = Be.last_stack : (n = Er().split(`
`), n[0] == "Error" && n.shift(), on(n));
            for (var a = 3; n[a] && ir(n[a]) != e;) ++a;
            for (var i = 0; i < t && n[i + a]; ++i) p[r + i * 4 >>> 2 >>> 0] = ir(n[i + a]);
            return i
        }
        class Dn {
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
                var t = this.freelist.pop() ?? this.allocated.length;
                return this.allocated[t] = r, t
            }
            free(r) {
                this.allocated[r] = void 0, this.freelist.push(r)
            }
        }
        var ae = {
            async init() {
                ae.xhrs = new Dn
            }
        };

        function On(e, r, t, n, a) {
            var i = p[e + 8 >>> 2 >>> 0];
            if (!i) {
                t(e, "no url specified!");
                return
            }
            var o = C(i),
                s = e + 108,
                c = C(s + 0);
            c || (c = "GET");
            var u = p[s + 56 >>> 2 >>> 0],
                d = p[s + 68 >>> 2 >>> 0],
                _ = p[s + 72 >>> 2 >>> 0],
                h = p[s + 76 >>> 2 >>> 0],
                w = p[s + 80 >>> 2 >>> 0],
                S = p[s + 84 >>> 2 >>> 0],
                E = p[s + 88 >>> 2 >>> 0],
                b = p[s + 52 >>> 2 >>> 0],
                D = !!(b & 1),
                A = !!(b & 2),
                O = !!(b & 64),
                z = d ? C(d) : void 0,
                G = _ ? C(_) : void 0,
                M = new XMLHttpRequest;
            if (M.withCredentials = !!W[s + 60 >>> 0], M._streamData = A, M.open(c, o, !O, z, G), O || (M.timeout = u), M.url_ = o, M.responseType = "arraybuffer", w) {
                var mr = C(w);
                M.overrideMimeType(mr)
            }
            if (h)
                for (;;) {
                    var B = p[h >>> 2 >>> 0];
                    if (!B) break;
                    var qe = p[h + 4 >>> 2 >>> 0];
                    if (!qe) break;
                    h += 8;
                    var ct = C(B),
                        lt = C(qe);
                    M.setRequestHeader(ct, lt)
                }
            var le = ae.xhrs.allocate(M);
            p[e >>> 2 >>> 0] = le;
            var ut = S && E ? W.slice(S, S + E) : null;

            function pr() {
                var X = 0,
                    T = 0;
                M.response && D && p[e + 12 >>> 2 >>> 0] === 0 && (T = M.response.byteLength), T > 0 && (X = Vr(p[e + 12 >>> 2 >>> 0], T), W.set(new Uint8Array(M.response), X >>> 0)), p[e + 12 >>> 2 >>> 0] = X, Se(e + 16, T), Se(e + 24, 0);
                var y = M.response?.byteLength ?? 0;
                if (y && Se(e + 32, y), ne[e + 40 >>> 1 >>> 0] = M.readyState, ne[e + 42 >>> 1 >>> 0] = M.status, M.statusText && U(M.statusText, e + 44, 64), O) {
                    var x = be(M.responseURL);
                    p[e + 200 >>> 2 >>> 0] = x
                }
            }
            M.onload = X => {
                ae.xhrs.has(le) && (pr(), M.status >= 200 && M.status < 300 ? r(e, M, X) : t(e, X))
            }, M.onerror = X => {
                ae.xhrs.has(le) && (pr(), t(e, X))
            }, M.ontimeout = X => {
                ae.xhrs.has(le) && t(e, X)
            }, M.onprogress = X => {
                if (ae.xhrs.has(le))
                    for (var T = D && A ? M.response?.byteLength ?? 0 : 0, y = 8 * 1024 * 1024, x = 0; x < T || !T;) {
                        var j = Math.min(T - x, y),
                            Y = 0;
                        j > 0 && D && A && (Y = Vr(p[e + 12 >>> 2 >>> 0], j), W.set(new Uint8Array(M.response, x, j), Y >>> 0)), p[e + 12 >>> 2 >>> 0] = Y, Se(e + 16, j), Se(e + 24, X.loaded - T + x), Se(e + 32, X.total), ne[e + 40 >>> 1 >>> 0] = M.readyState;
                        var V = M.status;
                        if (M.readyState >= 3 && M.status === 0 && X.loaded > 0 && (V = 200), ne[e + 42 >>> 1 >>> 0] = V, M.statusText && U(M.statusText, e + 44, 64), n(e, X), x += j, !T) break
                    }
            }, M.onreadystatechange = X => {
                if (!ae.xhrs.has(le)) {
                    _e();
                    return
                }
                if (ne[e + 40 >>> 1 >>> 0] = M.readyState, M.readyState >= 2 && (ne[e + 42 >>> 1 >>> 0] = M.status), !O && M.readyState === 2 && M.responseURL.length > 0) {
                    var T = be(M.responseURL);
                    p[e + 200 >>> 2 >>> 0] = T
                }
                a(e, X)
            };
            try {
                M.send(ut)
            } catch (X) {
                t(e, X)
            }
        }
        var Se = (e, r) => {
            p[e >>> 2 >>> 0] = r;
            var t = p[e >>> 2 >>> 0];
            p[e + 4 >>> 2 >>> 0] = (r - t) / 4294967296
        };

        function Jc(e, r, t, n, a) {
            e >>>= 0, ve();
            var i = e + 108,
                o = p[i + 36 >>> 2 >>> 0],
                s = p[i + 40 >>> 2 >>> 0],
                c = p[i + 44 >>> 2 >>> 0],
                u = p[i + 48 >>> 2 >>> 0],
                d = p[i + 52 >>> 2 >>> 0],
                _ = !!(d & 64);

            function h(A) {
                _ ? A() : ge(A)
            }
            var w = (A, O, z) => {
                    _e(), h(() => {
                        o ? $(o)(A) : r?.(A)
                    })
                },
                S = (A, O) => {
                    h(() => {
                        c ? $(c)(A) : n?.(A)
                    })
                },
                E = (A, O) => {
                    _e(), h(() => {
                        s ? $(s)(A) : t?.(A)
                    })
                },
                b = (A, O) => {
                    h(() => {
                        u ? $(u)(A) : a?.(A)
                    })
                },
                D = (A, O, z) => {
                    On(A, w, E, S, b)
                };
            return On(e, w, E, S, b), e
        }
        var Hc = () => {
                throw "unwind"
            },
            v, zc = e => !!(e.dibvbi = e.getExtension("WEBGL_draw_instanced_base_vertex_base_instance")),
            $c = e => !!(e.mdibvbi = e.getExtension("WEBGL_multi_draw_instanced_base_vertex_base_instance")),
            qc = e => !!(e.extPolygonOffsetClamp = e.getExtension("EXT_polygon_offset_clamp")),
            Xc = e => !!(e.extClipControl = e.getExtension("EXT_clip_control")),
            Kc = e => !!(e.webglPolygonMode = e.getExtension("WEBGL_polygon_mode")),
            Yc = e => !!(e.multiDrawWebgl = e.getExtension("WEBGL_multi_draw")),
            Mn = e => {
                var r = ["EXT_color_buffer_float", "EXT_conservative_depth", "EXT_disjoint_timer_query_webgl2", "EXT_texture_norm16", "NV_shader_noperspective_interpolation", "WEBGL_clip_cull_distance", "EXT_clip_control", "EXT_color_buffer_half_float", "EXT_depth_clamp", "EXT_float_blend", "EXT_polygon_offset_clamp", "EXT_texture_compression_bptc", "EXT_texture_compression_rgtc", "EXT_texture_filter_anisotropic", "KHR_parallel_shader_compile", "OES_texture_float_linear", "WEBGL_blend_func_extended", "WEBGL_compressed_texture_astc", "WEBGL_compressed_texture_etc", "WEBGL_compressed_texture_etc1", "WEBGL_compressed_texture_s3tc", "WEBGL_compressed_texture_s3tc_srgb", "WEBGL_debug_renderer_info", "WEBGL_debug_shaders", "WEBGL_lose_context", "WEBGL_multi_draw", "WEBGL_polygon_mode"];
                return e.getSupportedExtensions()?.filter(t => r.includes(t)) ?? []
            },
            Qc = e => {
                typeof I < "u" && I.preMainLoop.push(e)
            },
            lr = (e, r, t, n, a = W) => {
                v.bufferSubData(e, r, a.subarray(n, n + t))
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
                    for (var r = g.counter++, t = e.length; t < r; t++) e[t] = null;
                    for (; e[r];) r = g.counter++;
                    return r
                },
                genObject: (e, r, t, n) => {
                    for (var a = 0; a < e; a++) {
                        var i = v[t](),
                            o = i && g.getNewId(n);
                        i ? (i.name = o, n[o] = i) : g.recordError(1282), m[r + a * 4 >>> 2 >>> 0] = o
                    }
                },
                MAX_TEMP_BUFFER_SIZE: 2097152,
                numTempVertexBuffersPerSize: 64,
                log2ceilLookup: e => 32 - Math.clz32(e ? e - 1 : 0),
                generateTempBuffers: (e, r) => {
                    var t = g.log2ceilLookup(g.MAX_TEMP_BUFFER_SIZE);
                    r.tempVertexBufferCounters1 = [], r.tempVertexBufferCounters2 = [], r.tempVertexBufferCounters1.length = r.tempVertexBufferCounters2.length = t + 1, r.tempVertexBuffers1 = [], r.tempVertexBuffers2 = [], r.tempVertexBuffers1.length = r.tempVertexBuffers2.length = t + 1, r.tempIndexBuffers = [], r.tempIndexBuffers.length = t + 1;
                    for (var n = 0; n <= t; ++n) {
                        r.tempIndexBuffers[n] = null, r.tempVertexBufferCounters1[n] = r.tempVertexBufferCounters2[n] = 0;
                        var a = g.numTempVertexBuffersPerSize;
                        r.tempVertexBuffers1[n] = [], r.tempVertexBuffers2[n] = [];
                        var i = r.tempVertexBuffers1[n],
                            o = r.tempVertexBuffers2[n];
                        i.length = o.length = a;
                        for (var s = 0; s < a; ++s) i[s] = o[s] = null
                    }
                    if (e) {
                        r.tempQuadIndexBuffer = v.createBuffer(), r.GLctx.bindBuffer(34963, r.tempQuadIndexBuffer);
                        for (var c = g.MAX_TEMP_BUFFER_SIZE >> 1, u = new Uint16Array(c), n = 0, d = 0; u[n++] = d, !(n >= c || (u[n++] = d + 1, n >= c) || (u[n++] = d + 2, n >= c) || (u[n++] = d, n >= c) || (u[n++] = d + 2, n >= c) || (u[n++] = d + 3, n >= c));) d += 4;
                        r.GLctx.bufferData(34963, u, 35044), r.GLctx.bindBuffer(34963, null)
                    }
                },
                getTempVertexBuffer: e => {
                    var r = g.log2ceilLookup(e),
                        t = g.currentContext.tempVertexBuffers1[r],
                        n = g.currentContext.tempVertexBufferCounters1[r];
                    g.currentContext.tempVertexBufferCounters1[r] = g.currentContext.tempVertexBufferCounters1[r] + 1 & g.numTempVertexBuffersPerSize - 1;
                    var a = t[n];
                    if (a) return a;
                    var i = v.getParameter(34964);
                    return t[n] = v.createBuffer(), v.bindBuffer(34962, t[n]), v.bufferData(34962, 1 << r, 35048), v.bindBuffer(34962, i), t[n]
                },
                getTempIndexBuffer: e => {
                    var r = g.log2ceilLookup(e),
                        t = g.currentContext.tempIndexBuffers[r];
                    if (t) return t;
                    var n = v.getParameter(34965);
                    return g.currentContext.tempIndexBuffers[r] = v.createBuffer(), v.bindBuffer(34963, g.currentContext.tempIndexBuffers[r]), v.bufferData(34963, 1 << r, 35048), v.bindBuffer(34963, n), g.currentContext.tempIndexBuffers[r]
                },
                newRenderingFrameStarted: () => {
                    if (g.currentContext) {
                        var e = g.currentContext.tempVertexBuffers1;
                        g.currentContext.tempVertexBuffers1 = g.currentContext.tempVertexBuffers2, g.currentContext.tempVertexBuffers2 = e, e = g.currentContext.tempVertexBufferCounters1, g.currentContext.tempVertexBufferCounters1 = g.currentContext.tempVertexBufferCounters2, g.currentContext.tempVertexBufferCounters2 = e;
                        for (var r = g.log2ceilLookup(g.MAX_TEMP_BUFFER_SIZE), t = 0; t <= r; ++t) g.currentContext.tempVertexBufferCounters1[t] = 0
                    }
                },
                getSource: (e, r, t, n) => {
                    for (var a = "", i = 0; i < r; ++i) {
                        var o = n ? p[n + i * 4 >>> 2 >>> 0] : void 0;
                        a += C(p[t + i * 4 >>> 2 >>> 0], o)
                    }
                    return a
                },
                calcBufLength: (e, r, t, n) => {
                    if (t > 0) return n * t;
                    var a = g.byteSizeByType[r - g.byteSizeByTypeRoot];
                    return e * a * n
                },
                usedTempBuffers: [],
                preDrawHandleClientVertexAttribBindings: e => {
                    g.resetBufferBinding = !1;
                    for (var r = 0; r < g.currentContext.maxVertexAttribs; ++r) {
                        var t = g.currentContext.clientBuffers[r];
                        if (!(!t.clientside || !t.enabled)) {
                            g.resetBufferBinding = !0;
                            var n = g.calcBufLength(t.size, t.type, t.stride, e),
                                a = g.getTempVertexBuffer(n);
                            v.bindBuffer(34962, a), lr(34962, 0, n, t.ptr), t.vertexAttribPointerAdaptor.call(v, r, t.size, t.type, t.normalized, t.stride, 0)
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
                    var t = e.getContext("webgl2", r);
                    if (!t) return 0;
                    var n = g.registerContext(t, r);
                    return n
                },
                registerContext: (e, r) => {
                    var t = J(8);
                    p[t + 4 >>> 2 >>> 0] = he();
                    var n = {
                        handle: t,
                        attributes: r,
                        version: r.majorVersion,
                        GLctx: e
                    };
                    e.canvas && (e.canvas.GLctxObject = n), g.contexts[t] = n, (typeof r.enableExtensionsByDefault > "u" || r.enableExtensionsByDefault) && g.initExtensions(n), n.maxVertexAttribs = n.GLctx.getParameter(34921), n.clientBuffers = [];
                    for (var a = 0; a < n.maxVertexAttribs; a++) n.clientBuffers[a] = {
                        enabled: !1,
                        clientside: !1,
                        size: 0,
                        type: 0,
                        normalized: 0,
                        stride: 0,
                        ptr: 0,
                        vertexAttribPointerAdaptor: null
                    };
                    return g.generateTempBuffers(!1, n), t
                },
                makeContextCurrent: e => (g.currentContext = g.contexts[e], l.ctx = v = g.currentContext?.GLctx, !(e && !v)),
                getContext: e => g.contexts[e],
                deleteContext: e => {
                    g.currentContext === g.contexts[e] && (g.currentContext = null), typeof k == "object" && k.removeAllHandlersOnTarget(g.contexts[e].GLctx.canvas), g.contexts[e]?.GLctx.canvas && (g.contexts[e].GLctx.canvas.GLctxObject = void 0), q(g.contexts[e].handle), g.contexts[e] = null
                },
                initExtensions: e => {
                    if (e || (e = g.currentContext), !e.initExtensionsDone) {
                        e.initExtensionsDone = !0;
                        var r = e.GLctx;
                        Yc(r), qc(r), Xc(r), Kc(r), zc(r), $c(r), e.version >= 2 && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query_webgl2")), (e.version < 2 || !r.disjointTimerQueryExt) && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query"));
                        for (var t of Mn(r)) !t.includes("lose_context") && !t.includes("debug") && r.getExtension(t)
                    }
                }
            },
            Rn = ["default", "low-power", "high-performance"];

        function Zc(e, r) {
            e >>>= 0, r >>>= 0;
            var t = r >>> 2,
                n = m[t + 2 >>> 0],
                a = {
                    alpha: !!L[r + 0 >>> 0],
                    depth: !!L[r + 1 >>> 0],
                    stencil: !!L[r + 2 >>> 0],
                    antialias: !!L[r + 3 >>> 0],
                    premultipliedAlpha: !!L[r + 4 >>> 0],
                    preserveDrawingBuffer: !!L[r + 5 >>> 0],
                    powerPreference: Rn[n],
                    failIfMajorPerformanceCaveat: !!L[r + 12 >>> 0],
                    desynchronized: !!L[r + 33 >>> 0],
                    majorVersion: m[t + 4 >>> 0],
                    minorVersion: m[t + 5 >>> 0],
                    enableExtensionsByDefault: L[r + 24 >>> 0],
                    explicitSwapControl: L[r + 25 >>> 0],
                    proxyContextToMainThread: m[t + 7 >>> 0],
                    renderViaOffscreenBackBuffer: L[r + 32 >>> 0]
                },
                i = Re(e);
            if (!i || a.explicitSwapControl) return 0;
            var o = g.createContext(i, a);
            return o
        }
        var el = Zc;

        function rl(e) {
            e >>>= 0, g.currentContext == e && (g.currentContext = 0), g.deleteContext(e)
        }

        function tl(e, r) {
            if (e >>>= 0, r >>>= 0, !r) return -5;
            if (e = g.contexts[e], !e) return -3;
            var t = e.GLctx?.getContextAttributes();
            if (!t) return -3;
            L[r >>> 0] = t.alpha, L[r + 1 >>> 0] = t.depth, L[r + 2 >>> 0] = t.stencil, L[r + 3 >>> 0] = t.antialias, L[r + 4 >>> 0] = t.premultipliedAlpha, L[r + 5 >>> 0] = t.preserveDrawingBuffer;
            var n = t.powerPreference && Rn.indexOf(t.powerPreference);
            return m[r + 8 >>> 2 >>> 0] = n, L[r + 12 >>> 0] = t.failIfMajorPerformanceCaveat, L[r + 33 >>> 0] = t.desynchronized, m[r + 16 >>> 2 >>> 0] = e.version, m[r + 20 >>> 2 >>> 0] = 0, L[r + 24 >>> 0] = e.attributes.enableExtensionsByDefault, 0
        }

        function nl(e) {
            e >>>= 0;
            var r = g.makeContextCurrent(e);
            return r ? 0 : -5
        }
        var ur = e => {
                var r = re(e) + 1,
                    t = Ze(r);
                return U(e, t, r), t
            },
            ke = e => p[e >>> 2 >>> 0] + m[e + 4 >>> 2 >>> 0] * 4294967296,
            f = {
                Internals: {
                    jsObjects: [],
                    jsObjectInsert: (e, r) => {
                        e >>>= 0, f.Internals.jsObjects[e] = r
                    },
                    bufferOnUnmaps: [],
                    futures: [],
                    futureInsert: (e, r) => {
                        f.Internals.futures[e] = new Promise(t => r.finally(() => t(e)))
                    }
                },
                getJsObject: e => {
                    if (e) return e >>>= 0, f.Internals.jsObjects[e]
                },
                importJsAdapter: (e, r = 0) => {
                    var t = Co(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsBindGroup: (e, r = 0) => {
                    var t = it(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsBindGroupLayout: (e, r = 0) => {
                    var t = zr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsBuffer: (e, r = 0) => {
                    Uo(e.mapState === "unmapped");
                    var t = ko(r);
                    return f.Internals.jsObjectInsert(t, e), t
                },
                importJsCommandBuffer: (e, r = 0) => {
                    var t = rt(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsCommandEncoder: (e, r = 0) => {
                    var t = et(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsComputePassEncoder: (e, r = 0) => {
                    var t = Kr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsComputePipeline: (e, r = 0) => {
                    var t = Zr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsDevice: (e, r = 0) => {
                    var t = nt(r),
                        n = xo(r, t);
                    return f.Internals.jsObjectInsert(t, e.queue), f.Internals.jsObjectInsert(n, e), n
                },
                importJsExternalTexture: (e, r = 0) => {
                    var t = wo(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsPipelineLayout: (e, r = 0) => {
                    var t = Jr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsQuerySet: (e, r = 0) => {
                    var t = tt(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsQueue: (e, r = 0) => {
                    var t = nt(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsRenderBundle: (e, r = 0) => {
                    var t = To(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsRenderBundleEncoder: (e, r = 0) => {
                    var t = ho(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsRenderPassEncoder: (e, r = 0) => {
                    var t = qr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsRenderPipeline: (e, r = 0) => {
                    var t = at(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsSampler: (e, r = 0) => {
                    var t = $r(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsShaderModule: (e, r = 0) => {
                    var t = So(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsSurface: (e, r = 0) => {
                    var t = Xr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsTexture: (e, r = 0) => {
                    var t = Qr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                importJsTextureView: (e, r = 0) => {
                    var t = Hr(r);
                    return f.Internals.jsObjects[t] = e, t
                },
                errorCallback: (e, r, t, n) => {
                    var a = Ye(),
                        i = ur(t);
                    $(e)(r, i, n), Qe(a)
                },
                iterateExtensions: (e, r) => {
                    for (var t = p[e >>> 2 >>> 0]; t; t = p[t >>> 2 >>> 0]) var n = m[t + 4 >>> 2 >>> 0],
                        a = r[n](t)
                },
                setStringView: (e, r, t) => {
                    p[e >>> 2 >>> 0] = r, p[e + 4 >>> 2 >>> 0] = t
                },
                makeStringFromStringView: e => {
                    var r = p[e >>> 2 >>> 0],
                        t = p[e + 4 >>> 2 >>> 0];
                    return C(r, t)
                },
                makeStringFromOptionalStringView: e => {
                    var r = p[e >>> 2 >>> 0],
                        t = p[e + 4 >>> 2 >>> 0];
                    return r ? C(r, t) : t === 0 ? "" : void 0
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
                    texture: f.getJsObject(p[e >>> 2 >>> 0]),
                    mipLevel: p[e + 4 >>> 2 >>> 0],
                    origin: f.makeOrigin3D(e + 8),
                    aspect: f.TextureAspect[m[e + 20 >>> 2 >>> 0]]
                }),
                makeTexelCopyBufferLayout: e => {
                    var r = p[e + 8 >>> 2 >>> 0],
                        t = p[e + 12 >>> 2 >>> 0];
                    return {
                        offset: ke(e),
                        bytesPerRow: r === 4294967295 ? void 0 : r,
                        rowsPerImage: t === 4294967295 ? void 0 : t
                    }
                },
                makeTexelCopyBufferInfo: e => {
                    var r = e + 0,
                        t = f.makeTexelCopyBufferLayout(r);
                    return t.buffer = f.getJsObject(p[e + 16 >>> 2 >>> 0]), t
                },
                makePassTimestampWrites: e => {
                    if (e !== 0) return {
                        querySet: f.getJsObject(p[e + 4 >>> 2 >>> 0]),
                        beginningOfPassWriteIndex: p[e + 8 >>> 2 >>> 0],
                        endOfPassWriteIndex: p[e + 12 >>> 2 >>> 0]
                    }
                },
                makePipelineConstants: (e, r) => {
                    if (e) {
                        for (var t = {}, n = 0; n < e; ++n) {
                            var a = r + 24 * n,
                                i = f.makeStringFromStringView(a + 4);
                            t[i] = N[a + 16 >>> 3 >>> 0]
                        }
                        return t
                    }
                },
                makePipelineLayout: e => e ? f.getJsObject(e) : "auto",
                makeComputeState: e => {
                    if (e) {
                        var r = {
                            module: f.getJsObject(p[e + 4 >>> 2 >>> 0]),
                            constants: f.makePipelineConstants(p[e + 16 >>> 2 >>> 0], p[e + 20 >>> 2 >>> 0]),
                            entryPoint: f.makeStringFromOptionalStringView(e + 8)
                        };
                        return r
                    }
                },
                makeComputePipelineDesc: e => {
                    var r = {
                        label: f.makeStringFromOptionalStringView(e + 4),
                        layout: f.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        compute: f.makeComputeState(e + 16)
                    };
                    return r
                },
                makeRenderPipelineDesc: e => {
                    function r(b) {
                        if (b) return {
                            topology: f.PrimitiveTopology[m[b + 4 >>> 2 >>> 0]],
                            stripIndexFormat: f.IndexFormat[m[b + 8 >>> 2 >>> 0]],
                            frontFace: f.FrontFace[m[b + 12 >>> 2 >>> 0]],
                            cullMode: f.CullMode[m[b + 16 >>> 2 >>> 0]],
                            unclippedDepth: !!p[b + 20 >>> 2 >>> 0]
                        }
                    }

                    function t(b) {
                        if (b) return {
                            operation: f.BlendOperation[m[b >>> 2 >>> 0]],
                            srcFactor: f.BlendFactor[m[b + 4 >>> 2 >>> 0]],
                            dstFactor: f.BlendFactor[m[b + 8 >>> 2 >>> 0]]
                        }
                    }

                    function n(b) {
                        if (b) return {
                            alpha: t(b + 12),
                            color: t(b + 0)
                        }
                    }

                    function a(b) {
                        var D = f.TextureFormat[m[b + 4 >>> 2 >>> 0]];
                        return D ? {
                            format: D,
                            blend: n(p[b + 8 >>> 2 >>> 0]),
                            writeMask: p[b + 16 >>> 2 >>> 0]
                        } : void 0
                    }

                    function i(b, D) {
                        for (var A = [], O = 0; O < b; ++O) A.push(a(D + 24 * O));
                        return A
                    }

                    function o(b) {
                        return {
                            compare: f.CompareFunction[m[b >>> 2 >>> 0]],
                            failOp: f.StencilOperation[m[b + 4 >>> 2 >>> 0]],
                            depthFailOp: f.StencilOperation[m[b + 8 >>> 2 >>> 0]],
                            passOp: f.StencilOperation[m[b + 12 >>> 2 >>> 0]]
                        }
                    }

                    function s(b) {
                        if (b) return {
                            format: f.TextureFormat[m[b + 4 >>> 2 >>> 0]],
                            depthWriteEnabled: !!p[b + 8 >>> 2 >>> 0],
                            depthCompare: f.CompareFunction[m[b + 12 >>> 2 >>> 0]],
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
                            format: f.VertexFormat[m[b + 4 >>> 2 >>> 0]],
                            offset: ke(b + 8),
                            shaderLocation: p[b + 16 >>> 2 >>> 0]
                        }
                    }

                    function u(b, D) {
                        for (var A = [], O = 0; O < b; ++O) A.push(c(D + O * 24));
                        return A
                    }

                    function d(b) {
                        if (b) {
                            var D = f.VertexStepMode[m[b + 4 >>> 2 >>> 0]],
                                A = p[b + 16 >>> 2 >>> 0];
                            return !D && !A ? null : {
                                arrayStride: ke(b + 8),
                                stepMode: D,
                                attributes: u(A, p[b + 20 >>> 2 >>> 0])
                            }
                        }
                    }

                    function _(b, D) {
                        if (b) {
                            for (var A = [], O = 0; O < b; ++O) A.push(d(D + O * 24));
                            return A
                        }
                    }

                    function h(b) {
                        if (b) {
                            var D = {
                                module: f.getJsObject(p[b + 4 >>> 2 >>> 0]),
                                constants: f.makePipelineConstants(p[b + 16 >>> 2 >>> 0], p[b + 20 >>> 2 >>> 0]),
                                buffers: _(p[b + 24 >>> 2 >>> 0], p[b + 28 >>> 2 >>> 0]),
                                entryPoint: f.makeStringFromOptionalStringView(b + 8)
                            };
                            return D
                        }
                    }

                    function w(b) {
                        if (b) return {
                            count: p[b + 4 >>> 2 >>> 0],
                            mask: p[b + 8 >>> 2 >>> 0],
                            alphaToCoverageEnabled: !!p[b + 12 >>> 2 >>> 0]
                        }
                    }

                    function S(b) {
                        if (b) {
                            var D = {
                                module: f.getJsObject(p[b + 4 >>> 2 >>> 0]),
                                constants: f.makePipelineConstants(p[b + 16 >>> 2 >>> 0], p[b + 20 >>> 2 >>> 0]),
                                targets: i(p[b + 24 >>> 2 >>> 0], p[b + 28 >>> 2 >>> 0]),
                                entryPoint: f.makeStringFromOptionalStringView(b + 8)
                            };
                            return D
                        }
                    }
                    var E = {
                        label: f.makeStringFromOptionalStringView(e + 4),
                        layout: f.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        vertex: h(e + 16),
                        primitive: r(e + 48),
                        depthStencil: s(p[e + 72 >>> 2 >>> 0]),
                        multisample: w(e + 76),
                        fragment: S(p[e + 92 >>> 2 >>> 0])
                    };
                    return E
                },
                fillLimitStruct: (e, r) => {
                    var t = p[r >>> 2 >>> 0];

                    function n(s, c, u, d = 0) {
                        var _ = e[s] ?? d;
                        p[c + u >>> 2 >>> 0] = _
                    }

                    function a(s, c, u, d = 0) {
                        var _ = e[s] ?? d;
                        Se(c + u, _)
                    }
                    if (n("maxTextureDimension1D", r, 4), n("maxTextureDimension2D", r, 8), n("maxTextureDimension3D", r, 12), n("maxTextureArrayLayers", r, 16), n("maxBindGroups", r, 20), n("maxBindGroupsPlusVertexBuffers", r, 24), n("maxBindingsPerBindGroup", r, 28), n("maxDynamicUniformBuffersPerPipelineLayout", r, 32), n("maxDynamicStorageBuffersPerPipelineLayout", r, 36), n("maxSampledTexturesPerShaderStage", r, 40), n("maxSamplersPerShaderStage", r, 44), n("maxStorageBuffersPerShaderStage", r, 48), n("maxStorageTexturesPerShaderStage", r, 52), n("maxUniformBuffersPerShaderStage", r, 56), n("minUniformBufferOffsetAlignment", r, 80), n("minStorageBufferOffsetAlignment", r, 84), a("maxUniformBufferBindingSize", r, 64), a("maxStorageBufferBindingSize", r, 72), n("maxVertexBuffers", r, 88), a("maxBufferSize", r, 96), n("maxVertexAttributes", r, 104), n("maxVertexBufferArrayStride", r, 108), n("maxInterStageShaderVariables", r, 112), n("maxColorAttachments", r, 116), n("maxColorAttachmentBytesPerSample", r, 120), n("maxComputeWorkgroupStorageSize", r, 124), n("maxComputeInvocationsPerWorkgroup", r, 128), n("maxComputeWorkgroupSizeX", r, 132), n("maxComputeWorkgroupSizeY", r, 136), n("maxComputeWorkgroupSizeZ", r, 140), n("maxComputeWorkgroupsPerDimension", r, 144), n("maxImmediateSize", r, 148), t !== 0) {
                        var i = m[t + 4 >>> 2 >>> 0],
                            o = t;
                        n("maxStorageBuffersInVertexStage", o, 8, e.maxStorageBuffersPerShaderStage), n("maxStorageBuffersInFragmentStage", o, 16, e.maxStorageBuffersPerShaderStage), n("maxStorageTexturesInVertexStage", o, 12, e.maxStorageTexturesPerShaderStage), n("maxStorageTexturesInFragmentStage", o, 20, e.maxStorageTexturesPerShaderStage)
                    }
                },
                fillAdapterInfoStruct: (e, r) => {
                    p[r + 52 >>> 2 >>> 0] = e.subgroupMinSize, p[r + 56 >>> 2 >>> 0] = e.subgroupMaxSize;
                    var t = e.vendor + e.architecture + e.device + e.description,
                        n = be(t),
                        a = re(e.vendor);
                    f.setStringView(r + 4, n, a), n += a;
                    var i = re(e.architecture);
                    f.setStringView(r + 12, n, i), n += i;
                    var o = re(e.device);
                    f.setStringView(r + 20, n, o), n += o;
                    var s = re(e.description);
                    f.setStringView(r + 28, n, s), n += s, m[r + 36 >>> 2 >>> 0] = 2;
                    var c = e.isFallbackAdapter ? 3 : 4;
                    m[r + 40 >>> 2 >>> 0] = c, p[r + 44 >>> 2 >>> 0] = 0, p[r + 48 >>> 2 >>> 0] = 0, f.iterateExtensions(r, {
                        327739: u => {
                            let d = 0,
                                _ = 0;
                            if (e.subgroupMatrixConfigs) {
                                d = e.subgroupMatrixConfigs.length, _ = J(d * 28);
                                for (const [h, w] of e.subgroupMatrixConfigs.entries()) {
                                    const S = _ + h * 28,
                                        E = f.SubgroupMatrixComponentType.indexOf(w.componentType),
                                        b = f.SubgroupMatrixComponentType.indexOf(w.resultComponentType);
                                    m[S >>> 2 >>> 0] = E, m[S + 4 >>> 2 >>> 0] = b, p[S + 8 >>> 2 >>> 0] = w.M, p[S + 12 >>> 2 >>> 0] = w.N, p[S + 16 >>> 2 >>> 0] = w.K
                                }
                            }
                            p[u + 12 >>> 2 >>> 0] = _, p[u + 8 >>> 2 >>> 0] = d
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

        function al() {
            return f.preinitializedDeviceId === void 0 && (f.preinitializedDeviceId = f.importJsDevice(l.preinitializedWebGPUDevice), Nr(f.preinitializedDeviceId)), Nr(f.preinitializedDeviceId), f.preinitializedDeviceId
        }
        var fr = new Dn,
            ie = {
                socketEvent: null,
                getSocket(e) {
                    return fr.has(e) ? fr.get(e) : 0
                },
                getSocketEvent(e) {
                    return this.socketEvent || (this.socketEvent = J(520)), p[this.socketEvent >>> 2 >>> 0] = e, this.socketEvent
                }
            };

        function Wn(e, r, t) {
            if (F) return R(36, 0, 1, e, r, t);
            t >>>= 0;
            var n = ie.getSocket(e);
            if (!n) return -3;
            var a = t ? C(t) : void 0;
            return t ? n.close(r || void 0, C(t)) : r ? n.close(r) : n.close(), 0
        }

        function Ln(e) {
            if (F) return R(37, 0, 1, e);
            var r = ie.getSocket(e);
            return r ? (r.onopen = r.onerror = r.onclose = r.onmessage = null, fr.free(e), 0) : -3
        }

        function jn(e) {
            if (F) return R(38, 0, 1, e);
            if (e >>>= 0, !globalThis.WebSocket) return -1;
            if (!e) return -5;
            var r = C(p[e >>> 2 >>> 0]),
                t = p[e + 4 >>> 2 >>> 0],
                n = t ? new WebSocket(r, C(t).split(",")) : new WebSocket(r);
            n.binaryType = "arraybuffer";
            var a = fr.allocate(n);
            return a
        }

        function Pn(e, r, t) {
            if (F) return R(39, 0, 1, e, r, t);
            r >>>= 0;
            var n = ie.getSocket(e);
            return n ? (n.send(W.slice(r, r + t)), 0) : -3
        }

        function Gn(e, r) {
            if (F) return R(40, 0, 1, e, r);
            r >>>= 0;
            var t = ie.getSocket(e);
            if (!t) return -3;
            var n = C(r);
            return t.send(n), 0
        }

        function Un(e, r, t, n) {
            if (F) return R(41, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onclose = i => {
                var o = ie.getSocketEvent(e);
                L[o + 4 >>> 0] = i.wasClean, ne[o + 6 >>> 1 >>> 0] = i.code, U(i.reason, o + 8, 512), $(t)(0, o, r)
            }, 0) : -3
        }

        function Vn(e, r, t, n) {
            if (F) return R(42, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onerror = i => {
                var o = ie.getSocketEvent(e);
                $(t)(0, o, r)
            }, 0) : -3
        }

        function Nn(e, r, t, n) {
            if (F) return R(43, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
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
                var u = ie.getSocketEvent(e);
                p[u + 4 >>> 2 >>> 0] = s, m[u + 8 >>> 2 >>> 0] = c, L[u + 12 >>> 0] = o, $(t)(0, u, r), q(s)
            }, 0) : -3
        }

        function Jn(e, r, t, n) {
            if (F) return R(44, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = ie.getSocket(e);
            return a ? (a.onopen = i => {
                var o = ie.getSocketEvent(e);
                $(t)(0, o, r)
            }, 0) : -3
        }
        var He = e => {
            He.shown || (He.shown = {}), He.shown[e] || (He.shown[e] = 1, K(e))
        };

        function il(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = f.getJsObject(e);
            t == 4294967295 && (t = void 0);
            var a;
            try {
                a = n.getMappedRange(r, t)
            } catch {
                return 0
            }
            var i = Oo(16, a.byteLength);
            return W.set(new Uint8Array(a), i >>> 0), f.Internals.bufferOnUnmaps[e].push(() => q(i)), i
        }
        var ol = function(e, r, t, n, a) {
            e >>>= 0, r = Q(r), t = Q(t), n >>>= 0, a >>>= 0;
            var i = f.getJsObject(e);
            f.Internals.bufferOnUnmaps[e] = [], a == 4294967295 && (a = void 0), ve(), f.Internals.futureInsert(r, i.mapAsync(t, n, a).then(() => {
                _e(), ge(() => {
                    Yr(r, 1, 0)
                })
            }, o => {
                _e(), ge(() => {
                    var s = Ye(),
                        c = ur(o.message),
                        u = o.name === "AbortError" ? 4 : o.name === "OperationError" ? 3 : 0;
                    Yr(r, u, c), delete f.Internals.bufferOnUnmaps[e]
                })
            }))
        };

        function sl(e) {
            e >>>= 0;
            var r = f.getJsObject(e),
                t = f.Internals.bufferOnUnmaps[e];
            if (t) {
                for (var n = 0; n < t.length; ++n) t[n]();
                delete f.Internals.bufferOnUnmaps[e], r.unmap()
            }
        }

        function cl(e) {
            e >>>= 0, delete f.Internals.jsObjects[e]
        }

        function ll(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = !!p[r + 32 >>> 2 >>> 0],
                a = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    usage: p[r + 16 >>> 2 >>> 0],
                    size: ke(r + 24),
                    mappedAtCreation: n
                },
                i = f.getJsObject(e),
                o;
            try {
                o = i.createBuffer(a)
            } catch {
                return !1
            }
            return f.Internals.jsObjectInsert(t, o), n && (f.Internals.bufferOnUnmaps[t] = []), !0
        }

        function ul(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = p[r >>> 2 >>> 0],
                a = m[n + 4 >>> 2 >>> 0],
                i = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    code: ""
                };
            switch (a) {
                case 2: {
                    i.code = f.makeStringFromStringView(n + 8);
                    break
                }
            }
            var o = f.getJsObject(e);
            f.Internals.jsObjectInsert(t, o.createShaderModule(i))
        }
        var fl = e => {
                const r = f.getJsObject(e);
                r.onuncapturederror = null, r.destroy()
            },
            dl = {
                rgba8unorm: 22,
                bgra8unorm: 27
            },
            _l = () => {
                var e = navigator.gpu.getPreferredCanvasFormat();
                return dl[e]
            },
            ml = {
                error: 1,
                warning: 2,
                info: 3
            },
            pl = function(e, r, t) {
                e >>>= 0, r = Q(r), t >>>= 0;
                var n = f.getJsObject(e);
                ve(), f.Internals.futureInsert(r, n.getCompilationInfo().then(a => {
                    _e(), ge(() => {
                        const i = a.messages.length;
                        if (p[t + 4 >>> 2 >>> 0] = i, i) {
                            for (var o = 1, s = [], c = 0; c < i; ++c) {
                                var u = re(a.messages[c].message);
                                o += u, s.push(u)
                            }
                            var d = J(o),
                                _ = J(48 * i);
                            p[t + 8 >>> 2 >>> 0] = _;
                            for (var h = J(32 * i), c = 0; c < i; ++c) {
                                var w = a.messages[c],
                                    S = _ + 48 * c,
                                    E = h + 32 * c;
                                f.setStringView(S + 4, d, s[c]), p[S >>> 2 >>> 0] = E, m[S + 12 >>> 2 >>> 0] = ml[w.type], Z[S + 16 >>> 3 >>> 0] = BigInt(w.lineNum), Z[S + 24 >>> 3 >>> 0] = BigInt(w.linePos), Z[S + 32 >>> 3 >>> 0] = BigInt(w.offset), Z[S + 40 >>> 3 >>> 0] = BigInt(w.length), p[E >>> 2 >>> 0] = 0, m[E + 4 >>> 2 >>> 0] = 327743, Z[E + 8 >>> 3 >>> 0] = BigInt(w.linePos), Z[E + 16 >>> 3 >>> 0] = BigInt(w.offset), Z[E + 24 >>> 3 >>> 0] = BigInt(w.length), U(w.message, d, s[c] + 1), d += s[c]
                            }
                        }
                        yo(r, 1, t)
                    })
                }, () => {
                    Ie("Unexpected failure in GPUShaderModule.getCompilationInfo().")
                }))
            },
            Wr = {},
            gl = () => Ge,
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
                            _: gl()
                        };
                    for (var t in Wr) Wr[t] === void 0 ? delete r[t] : r[t] = Wr[t];
                    var n = [];
                    for (var t in r) n.push(`${t}=${r[t]}`);
                    ze.strings = n
                }
                return ze.strings
            };

        function Hn(e, r) {
            if (F) return R(45, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var t = 0,
                n = 0;
            for (var a of ze()) {
                var i = r + t;
                p[e + n >>> 2 >>> 0] = i, t += U(a, i, 1 / 0) + 1, n += 4
            }
            return 0
        }

        function zn(e, r) {
            if (F) return R(46, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var t = ze();
            p[e >>> 2 >>> 0] = t.length;
            var n = 0;
            for (var a of t) n += re(a) + 1;
            return p[r >>> 2 >>> 0] = n, 0
        }

        function $n(e, r, t, n, a) {
            return F ? R(47, 0, 1, e, r, t, n, a) : (r >>>= 0, t >>>= 0, n = Q(n), a >>>= 0, 52)
        }
        var vl = e => v.activeTexture(e),
            bl = vl,
            hl = (e, r) => {
                v.attachShader(g.programs[e], g.shaders[r])
            },
            yl = hl;

        function xl(e, r, t) {
            t >>>= 0, v.bindAttribLocation(g.programs[e], r, C(t))
        }
        var wl = xl,
            Cl = (e, r) => {
                if (r && !g.buffers[r]) {
                    var t = v.createBuffer();
                    t.name = r, g.buffers[r] = t
                }
                e == 34962 ? v.currentArrayBufferBinding = r : e == 34963 && (v.currentElementArrayBufferBinding = r), e == 35051 ? v.currentPixelPackBufferBinding = r : e == 35052 && (v.currentPixelUnpackBufferBinding = r), v.bindBuffer(e, g.buffers[r])
            },
            Sl = Cl,
            kl = (e, r, t) => {
                v.bindBufferBase(e, r, g.buffers[t])
            },
            Tl = kl;

        function Al(e, r, t, n, a) {
            n >>>= 0, a >>>= 0, v.bindBufferRange(e, r, g.buffers[t], n, a)
        }
        var Bl = Al,
            El = (e, r) => {
                v.bindFramebuffer(e, g.framebuffers[r])
            },
            Fl = El,
            Il = (e, r) => {
                v.bindRenderbuffer(e, g.renderbuffers[r])
            },
            Dl = Il,
            Ol = (e, r) => {
                v.bindTexture(e, g.textures[r])
            },
            Ml = Ol,
            Rl = e => {
                v.bindVertexArray(g.vaos[e]);
                var r = v.getParameter(34965);
                v.currentElementArrayBufferBinding = r ? r.name | 0 : 0
            },
            Wl = Rl,
            Ll = (e, r) => v.blendFunc(e, r),
            jl = Ll,
            Pl = (e, r, t, n) => v.blendFuncSeparate(e, r, t, n),
            Gl = Pl,
            Ul = (e, r, t, n, a, i, o, s, c, u) => v.blitFramebuffer(e, r, t, n, a, i, o, s, c, u),
            Vl = Ul;

        function Nl(e, r, t, n) {
            r >>>= 0, t >>>= 0, v.bufferData(e, t ? W.subarray(t >>> 0, t + r >>> 0) : r, n)
        }
        var Jl = Nl;

        function Hl(e, r, t, n) {
            return r >>>= 0, t >>>= 0, n >>>= 0, lr(e, r, t, n)
        }
        var zl = Hl,
            $l = e => v.checkFramebufferStatus(e),
            ql = $l,
            Xl = e => v.clear(e),
            Kl = Xl,
            Yl = (e, r, t, n) => v.clearBufferfi(e, r, t, n),
            Ql = Yl;

        function Zl(e, r, t) {
            t >>>= 0, v.clearBufferfv(e, r, ee, t >>> 2)
        }
        var eu = Zl;

        function ru(e, r, t) {
            t >>>= 0, v.clearBufferiv(e, r, m, t >>> 2)
        }
        var tu = ru,
            nu = (e, r, t, n) => v.clearColor(e, r, t, n),
            au = nu,
            iu = e => v.clearDepth(e),
            ou = iu,
            su = e => v.clearStencil(e),
            cu = su;

        function lu(e, r, t) {
            return e >>>= 0, t = Number(t), v.clientWaitSync(g.syncs[e], r, t)
        }
        var uu = lu,
            fu = (e, r) => {
                v.extClipControl.clipControlEXT(e, r)
            },
            du = fu,
            _u = (e, r, t, n) => {
                v.colorMask(!!e, !!r, !!t, !!n)
            },
            mu = _u,
            pu = e => {
                v.compileShader(g.shaders[e])
            },
            gu = pu;

        function vu(e, r, t, n, a, i, o, s) {
            if (s >>>= 0, v.currentPixelUnpackBufferBinding || !o) {
                v.compressedTexImage2D(e, r, t, n, a, i, o, s);
                return
            }
            v.compressedTexImage2D(e, r, t, n, a, i, W.subarray(s >>> 0, s + o >>> 0))
        }
        var bu = vu;

        function hu(e, r, t, n, a, i, o, s, c) {
            c >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexImage3D(e, r, t, n, a, i, o, s, c) : v.compressedTexImage3D(e, r, t, n, a, i, o, W, c, s)
        }
        var yu = hu;

        function xu(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding || !s) {
                v.compressedTexSubImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            v.compressedTexSubImage2D(e, r, t, n, a, i, o, W.subarray(c >>> 0, c + s >>> 0))
        }
        var wu = xu;

        function Cu(e, r, t, n, a, i, o, s, c, u, d) {
            d >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexSubImage3D(e, r, t, n, a, i, o, s, c, u, d) : v.compressedTexSubImage3D(e, r, t, n, a, i, o, s, c, W, d, u)
        }
        var Su = Cu,
            ku = (e, r, t, n, a, i, o, s) => v.copyTexSubImage2D(e, r, t, n, a, i, o, s),
            Tu = ku,
            Au = () => {
                var e = g.getNewId(g.programs),
                    r = v.createProgram();
                return r.name = e, r.maxUniformLength = r.maxAttributeLength = r.maxUniformBlockNameLength = 0, r.uniformIdCounter = 1, g.programs[e] = r, e
            },
            Bu = Au,
            Eu = e => {
                var r = g.getNewId(g.shaders);
                return g.shaders[r] = v.createShader(e), r
            },
            Fu = Eu,
            Iu = e => v.cullFace(e),
            Du = Iu;

        function Ou(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.buffers[n];
                a && (v.deleteBuffer(a), a.name = 0, g.buffers[n] = null, n == v.currentArrayBufferBinding && (v.currentArrayBufferBinding = 0), n == v.currentElementArrayBufferBinding && (v.currentElementArrayBufferBinding = 0), n == v.currentPixelPackBufferBinding && (v.currentPixelPackBufferBinding = 0), n == v.currentPixelUnpackBufferBinding && (v.currentPixelUnpackBufferBinding = 0))
            }
        }
        var Mu = Ou;

        function Ru(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; ++t) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.framebuffers[n];
                a && (v.deleteFramebuffer(a), a.name = 0, g.framebuffers[n] = null)
            }
        }
        var Wu = Ru,
            Lu = e => {
                if (e) {
                    var r = g.programs[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteProgram(r), r.name = 0, g.programs[e] = null
                }
            },
            ju = Lu;

        function Pu(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.renderbuffers[n];
                a && (v.deleteRenderbuffer(a), a.name = 0, g.renderbuffers[n] = null)
            }
        }
        var Gu = Pu,
            Uu = e => {
                if (e) {
                    var r = g.shaders[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteShader(r), g.shaders[e] = null
                }
            },
            Vu = Uu;

        function Nu(e) {
            if (e >>>= 0, !!e) {
                var r = g.syncs[e];
                if (!r) {
                    g.recordError(1281);
                    return
                }
                v.deleteSync(r), r.name = 0, g.syncs[e] = null
            }
        }
        var Ju = Nu;

        function Hu(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.textures[n];
                a && (v.deleteTexture(a), a.name = 0, g.textures[n] = null)
            }
        }
        var zu = Hu;

        function $u(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0];
                v.deleteVertexArray(g.vaos[n]), g.vaos[n] = null
            }
        }
        var qu = $u,
            Xu = e => v.depthFunc(e),
            Ku = Xu,
            Yu = e => {
                v.depthMask(!!e)
            },
            Qu = Yu,
            Zu = e => v.disable(e),
            ef = Zu,
            rf = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !1, v.disableVertexAttribArray(e)
            },
            tf = rf,
            nf = (e, r, t) => {
                g.preDrawHandleClientVertexAttribBindings(r + t), v.drawArrays(e, r, t), g.postDrawHandleClientVertexAttribBindings()
            },
            af = nf,
            of = (e, r, t, n) => {
                v.drawArraysInstanced(e, r, t, n)
            },
            sf = of,
            Lr = [];

        function cf(e, r) {
            r >>>= 0;
            for (var t = Lr[e], n = 0; n < e; n++) t[n] = m[r + n * 4 >>> 2 >>> 0];
            v.drawBuffers(t)
        }
        var lf = cf;

        function uf(e, r, t, n) {
            n >>>= 0;
            var a, i = 0;
            if (!v.currentElementArrayBufferBinding) {
                var o = g.calcBufLength(1, t, 0, r);
                if (a = g.getTempIndexBuffer(o), v.bindBuffer(34963, a), lr(34963, 0, o, n), r > 0)
                    for (var s = 0; s < g.currentContext.maxVertexAttribs; ++s) {
                        var c = g.currentContext.clientBuffers[s];
                        if (c.clientside && c.enabled) {
                            let u;
                            switch (t) {
                                case 5121:
                                    u = Uint8Array;
                                    break;
                                case 5123:
                                    u = Uint16Array;
                                    break;
                                case 5125:
                                    u = Uint32Array;
                                    break;
                                default:
                                    g.recordError(1282);
                                    return
                            }
                            i = new u(W.buffer, n, r).reduce((d, _) => Math.max(d, _)) + 1;
                            break
                        }
                    }
                n = 0
            }
            g.preDrawHandleClientVertexAttribBindings(i), v.drawElements(e, r, t, n), g.postDrawHandleClientVertexAttribBindings(r), v.currentElementArrayBufferBinding || v.bindBuffer(34963, null)
        }
        var ff = uf;

        function df(e, r, t, n, a) {
            n >>>= 0, v.drawElementsInstanced(e, r, t, n, a)
        }
        var _f = df,
            mf = e => v.enable(e),
            pf = mf,
            gf = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !0, v.enableVertexAttribArray(e)
            },
            vf = gf;

        function bf(e, r) {
            var t = v.fenceSync(e, r);
            if (t) {
                var n = g.getNewId(g.syncs);
                return t.name = n, g.syncs[n] = t, n
            }
            return 0
        }
        var hf = bf,
            yf = (e, r, t, n) => {
                v.framebufferRenderbuffer(e, r, t, g.renderbuffers[n])
            },
            xf = yf,
            wf = (e, r, t, n, a) => {
                v.framebufferTexture2D(e, r, t, g.textures[n], a)
            },
            Cf = wf,
            Sf = (e, r, t, n, a) => {
                v.framebufferTextureLayer(e, r, g.textures[t], n, a)
            },
            kf = Sf;

        function Tf(e, r) {
            r >>>= 0, g.genObject(e, r, "createBuffer", g.buffers)
        }
        var Af = Tf;

        function Bf(e, r) {
            r >>>= 0, g.genObject(e, r, "createFramebuffer", g.framebuffers)
        }
        var Ef = Bf;

        function Ff(e, r) {
            r >>>= 0, g.genObject(e, r, "createRenderbuffer", g.renderbuffers)
        }
        var If = Ff;

        function Df(e, r) {
            r >>>= 0, g.genObject(e, r, "createTexture", g.textures)
        }
        var Of = Df;

        function Mf(e, r) {
            r >>>= 0, g.genObject(e, r, "createVertexArray", g.vaos)
        }
        var Rf = Mf,
            Wf = e => v.generateMipmap(e),
            Lf = Wf,
            jf = (e, r, t, n, a, i, o, s) => {
                r = g.programs[r];
                var c = v[e](r, t);
                if (c) {
                    var u = s && U(c.name, s, n);
                    a && (m[a >>> 2 >>> 0] = u), i && (m[i >>> 2 >>> 0] = c.size), o && (m[o >>> 2 >>> 0] = c.type)
                }
            };

        function Pf(e, r, t, n, a, i, o) {
            return n >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, jf("getActiveUniform", e, r, t, n, a, i, o)
        }
        var Gf = Pf;

        function Uf(e, r, t, n) {
            if (n >>>= 0, !n) {
                g.recordError(1281);
                return
            }
            if (e = g.programs[e], t == 35393) {
                var a = v.getActiveUniformBlockName(e, r);
                m[n >>> 2 >>> 0] = a.length + 1;
                return
            }
            var i = v.getActiveUniformBlockParameter(e, r, t);
            if (i !== null)
                if (t == 35395)
                    for (var o = 0; o < i.length; o++) m[n + o * 4 >>> 2 >>> 0] = i[o];
                else m[n >>> 2 >>> 0] = i
        }
        var Vf = Uf,
            Nf = () => {
                var e = v.getError() || g.lastError;
                return g.lastError = 0, e
            },
            Jf = Nf,
            qn = () => {
                var e = Mn(v);
                return e = e.concat(e.map(r => "GL_" + r)), e
            },
            Hf = (e, r, t) => {
                if (!r) {
                    g.recordError(1281);
                    return
                }
                var n = void 0;
                switch (e) {
                    case 36346:
                        n = 1;
                        break;
                    case 36344:
                        t != 0 && t != 1 && g.recordError(1280);
                        return;
                    case 34814:
                    case 36345:
                        n = 0;
                        break;
                    case 34466:
                        var a = v.getParameter(34467);
                        n = a ? a.length : 0;
                        break;
                    case 33309:
                        if (g.currentContext.version < 2) {
                            g.recordError(1282);
                            return
                        }
                        n = qn().length;
                        break;
                    case 33307:
                    case 33308:
                        if (g.currentContext.version < 2) {
                            g.recordError(1280);
                            return
                        }
                        n = e == 33307 ? 3 : 0;
                        break
                }
                if (n === void 0) {
                    var i = v.getParameter(e);
                    switch (typeof i) {
                        case "number":
                            n = i;
                            break;
                        case "boolean":
                            n = i ? 1 : 0;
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
                                    n = 0;
                                    break
                                }
                                default: {
                                    g.recordError(1280);
                                    return
                                }
                            } else if (i instanceof Float32Array || i instanceof Uint32Array || i instanceof Int32Array || i instanceof Array) {
                                for (var o = 0; o < i.length; ++o) switch (t) {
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
                                n = i.name | 0
                            } catch (s) {
                                g.recordError(1280), K(`GL_INVALID_ENUM in glGet${t}v: Unknown object returned from WebGL getParameter(${e})! (error: ${s})`);
                                return
                            }
                            break;
                        default:
                            g.recordError(1280), K(`GL_INVALID_ENUM in glGet${t}v: Native code calling glGet${t}v(${e}) and it returns ${i} of type ${typeof i}!`);
                            return
                    }
                }
                switch (t) {
                    case 1:
                        Se(r, n);
                        break;
                    case 0:
                        m[r >>> 2 >>> 0] = n;
                        break;
                    case 2:
                        ee[r >>> 2 >>> 0] = n;
                        break;
                    case 4:
                        L[r >>> 0] = n ? 1 : 0;
                        break
                }
            };

        function zf(e, r) {
            return r >>>= 0, Hf(e, r, 0)
        }
        var $f = zf;

        function qf(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = v.getProgramInfoLog(g.programs[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && n ? U(a, n, r) : 0;
            t && (m[t >>> 2 >>> 0] = i)
        }
        var Xf = qf;

        function Kf(e, r, t) {
            if (t >>>= 0, !t) {
                g.recordError(1281);
                return
            }
            if (e >= g.counter) {
                g.recordError(1281);
                return
            }
            if (e = g.programs[e], r == 35716) {
                var n = v.getProgramInfoLog(e);
                n === null && (n = "(unknown error)"), m[t >>> 2 >>> 0] = n.length + 1
            } else if (r == 35719) {
                if (!e.maxUniformLength)
                    for (var a = v.getProgramParameter(e, 35718), i = 0; i < a; ++i) e.maxUniformLength = Math.max(e.maxUniformLength, v.getActiveUniform(e, i).name.length + 1);
                m[t >>> 2 >>> 0] = e.maxUniformLength
            } else if (r == 35722) {
                if (!e.maxAttributeLength)
                    for (var o = v.getProgramParameter(e, 35721), i = 0; i < o; ++i) e.maxAttributeLength = Math.max(e.maxAttributeLength, v.getActiveAttrib(e, i).name.length + 1);
                m[t >>> 2 >>> 0] = e.maxAttributeLength
            } else if (r == 35381) {
                if (!e.maxUniformBlockNameLength)
                    for (var s = v.getProgramParameter(e, 35382), i = 0; i < s; ++i) e.maxUniformBlockNameLength = Math.max(e.maxUniformBlockNameLength, v.getActiveUniformBlockName(e, i).length + 1);
                m[t >>> 2 >>> 0] = e.maxUniformBlockNameLength
            } else m[t >>> 2 >>> 0] = v.getProgramParameter(e, r)
        }
        var Yf = Kf;

        function Qf(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = v.getShaderInfoLog(g.shaders[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && n ? U(a, n, r) : 0;
            t && (m[t >>> 2 >>> 0] = i)
        }
        var Zf = Qf;

        function ed(e, r, t) {
            if (t >>>= 0, !t) {
                g.recordError(1281);
                return
            }
            if (r == 35716) {
                var n = v.getShaderInfoLog(g.shaders[e]);
                n === null && (n = "(unknown error)");
                var a = n ? n.length + 1 : 0;
                m[t >>> 2 >>> 0] = a
            } else if (r == 35720) {
                var i = v.getShaderSource(g.shaders[e]),
                    o = i ? i.length + 1 : 0;
                m[t >>> 2 >>> 0] = o
            } else m[t >>> 2 >>> 0] = v.getShaderParameter(g.shaders[e], r)
        }
        var rd = ed;

        function td(e) {
            var r = g.stringCache[e];
            if (!r) {
                switch (e) {
                    case 7939:
                        r = be(qn().join(" "));
                        break;
                    case 7936:
                    case 7937:
                    case 37445:
                    case 37446:
                        var t = v.getParameter(e);
                        t || g.recordError(1280), r = t ? be(t) : 0;
                        break;
                    case 7938:
                        var n = v.getParameter(7938),
                            a = `OpenGL ES 2.0 (${n})`;
                        a = `OpenGL ES 3.0 (${n})`, r = be(a);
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
        var nd = td;

        function ad(e, r) {
            return r >>>= 0, v.getUniformBlockIndex(g.programs[e], C(r))
        }
        var id = ad,
            od = e => parseInt(e),
            Xn = e => e.slice(-1) == "]" && e.lastIndexOf("["),
            sd = e => {
                var r = e.uniformLocsById,
                    t = e.uniformSizeAndIdsByName,
                    n, a;
                if (!r) {
                    e.uniformLocsById = r = {}, e.uniformArrayNamesById = {};
                    var i = v.getProgramParameter(e, 35718);
                    for (n = 0; n < i; ++n) {
                        var o = v.getActiveUniform(e, n),
                            s = o.name,
                            c = o.size,
                            u = Xn(s),
                            d = u > 0 ? s.slice(0, u) : s,
                            _ = e.uniformIdCounter;
                        for (e.uniformIdCounter += c, t[d] = [c, _], a = 0; a < c; ++a) r[_] = a, e.uniformArrayNamesById[_++] = d
                    }
                }
            };

        function cd(e, r) {
            if (r >>>= 0, r = C(r), e = g.programs[e]) {
                sd(e);
                var t = e.uniformLocsById,
                    n = 0,
                    a = r,
                    i = Xn(r);
                i > 0 && (n = od(r.slice(i + 1)) >>> 0, a = r.slice(0, i));
                var o = e.uniformSizeAndIdsByName[a];
                if (o && n < o[0] && (n += o[1], t[n] = t[n] || v.getUniformLocation(e, r))) return n
            } else g.recordError(1281);
            return -1
        }
        var ld = cd;

        function ud(e, r, t) {
            t >>>= 0;
            for (var n = Lr[r], a = 0; a < r; a++) n[a] = m[t + a * 4 >>> 2 >>> 0];
            v.invalidateFramebuffer(e, n)
        }
        var fd = ud,
            dd = e => {
                e = g.programs[e], v.linkProgram(e), e.uniformLocsById = 0, e.uniformSizeAndIdsByName = {}
            },
            _d = dd,
            Kn = e => {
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
            Yn = e => {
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

        function md(e, r, t, n) {
            var o;
            if (r >>>= 0, t >>>= 0, n & 33) return K("glMapBufferRange access does not support MAP_READ or MAP_UNSYNCHRONIZED"), 0;
            if (!(n & 2)) return K("glMapBufferRange access must include MAP_WRITE"), 0;
            if (!(n & 12)) return K("glMapBufferRange access must include INVALIDATE_BUFFER or INVALIDATE_RANGE"), 0;
            if (!Yn(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glMapBufferRange"), 0;
            var a = J(t),
                i = Kn(e);
            return a ? (i = (o = g.mappedBuffers)[i] ?? (o[i] = {}), i.offset = r, i.length = t, i.mem = a, i.access = n, a) : 0
        }
        var pd = md,
            gd = (e, r) => {
                e == 3317 ? g.unpackAlignment = r : e == 3314 && (g.unpackRowLength = r), v.pixelStorei(e, r)
            },
            vd = gd,
            bd = (e, r) => v.polygonOffset(e, r),
            hd = bd,
            yd = (e, r, t) => {
                function n(o, s) {
                    return o + s - 1 & -s
                }
                var a = (g.unpackRowLength || e) * t,
                    i = n(a, g.unpackAlignment);
                return r * i
            },
            xd = e => {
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
            jr = e => (e -= 5120, e == 0 ? L : e == 1 ? W : e == 2 ? ne : e == 4 ? m : e == 6 ? ee : e == 5 || e == 28922 || e == 28520 || e == 30779 || e == 30782 ? p : Te),
            Qn = (e, r) => e >>> 31 - Math.clz32(r.BYTES_PER_ELEMENT),
            $e = (e, r, t, n, a) => {
                var i = jr(e),
                    o = xd(r) * i.BYTES_PER_ELEMENT,
                    s = yd(t, n, o);
                return i.subarray(Qn(a, i) >>> 0, Qn(a + s, i) >>> 0)
            };

        function wd(e, r, t, n, a, i, o) {
            if (o >>>= 0, v.currentPixelPackBufferBinding) {
                v.readPixels(e, r, t, n, a, i, o);
                return
            }
            var s = $e(i, a, t, n, o);
            if (!s) {
                g.recordError(1280);
                return
            }
            v.readPixels(e, r, t, n, a, i, s)
        }
        var Cd = wd,
            Sd = (e, r, t, n) => v.renderbufferStorage(e, r, t, n),
            kd = Sd,
            Td = (e, r, t, n, a) => v.renderbufferStorageMultisample(e, r, t, n, a),
            Ad = Td,
            Bd = (e, r, t, n) => v.scissor(e, r, t, n),
            Ed = Bd;

        function Fd(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = g.getSource(e, r, t, n);
            v.shaderSource(g.shaders[e], a)
        }
        var Id = Fd,
            Dd = (e, r, t) => v.stencilFunc(e, r, t),
            Od = Dd,
            Md = e => v.stencilMask(e),
            Rd = Md,
            Wd = (e, r, t) => v.stencilOp(e, r, t),
            Ld = Wd;

        function jd(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            var u = c ? $e(s, o, n, a, c) : null;
            v.texImage2D(e, r, t, n, a, i, o, s, u)
        }
        var Pd = jd;

        function Gd(e, r, t, n, a, i, o, s, c, u) {
            if (u >>>= 0, v.currentPixelUnpackBufferBinding) v.texImage3D(e, r, t, n, a, i, o, s, c, u);
            else if (u) {
                var d = jr(c),
                    _ = $e(c, s, n, a * i, u);
                v.texImage3D(e, r, t, n, a, i, o, s, c, _)
            } else v.texImage3D(e, r, t, n, a, i, o, s, c, null)
        }
        var Ud = Gd,
            Vd = (e, r, t) => v.texParameterf(e, r, t),
            Nd = Vd;

        function Jd(e, r, t) {
            t >>>= 0;
            var n = ee[t >>> 2 >>> 0];
            v.texParameterf(e, r, n)
        }
        var Hd = Jd,
            zd = (e, r, t) => v.texParameteri(e, r, t),
            $d = zd,
            qd = (e, r, t, n, a) => v.texStorage2D(e, r, t, n, a),
            Xd = qd,
            Kd = (e, r, t, n, a, i) => v.texStorage3D(e, r, t, n, a, i),
            Yd = Kd;

        function Qd(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texSubImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            var u = c ? $e(s, o, a, i, c) : null;
            v.texSubImage2D(e, r, t, n, a, i, o, s, u)
        }
        var Zd = Qd;

        function e_(e, r, t, n, a, i, o, s, c, u, d) {
            if (d >>>= 0, v.currentPixelUnpackBufferBinding) v.texSubImage3D(e, r, t, n, a, i, o, s, c, u, d);
            else if (d) {
                var _ = jr(u),
                    h = $e(u, c, i, o * s, d);
                v.texSubImage3D(e, r, t, n, a, i, o, s, c, u, h)
            } else v.texSubImage3D(e, r, t, n, a, i, o, s, c, u, null)
        }
        var r_ = e_,
            t_ = (e, r) => {
                if (e) {
                    var t = e.uniformLocsById[r];
                    return typeof t == "number" && (e.uniformLocsById[r] = t = v.getUniformLocation(e, e.uniformArrayNamesById[r] + (t > 0 ? `[${t}]` : ""))), t
                } else g.recordError(1282)
            },
            n_ = e => t_(v.currentProgram, e),
            a_ = (e, r) => {
                v.uniform1i(n_(e), r)
            },
            i_ = a_,
            o_ = (e, r, t) => {
                e = g.programs[e], v.uniformBlockBinding(e, r, t)
            },
            s_ = o_,
            c_ = e => {
                if (!Yn(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glUnmapBuffer"), 0;
                var r = Kn(e),
                    t = g.mappedBuffers[r];
                return !t || !t.mem ? (g.recordError(1282), K("buffer was never mapped in glUnmapBuffer"), 0) : (t.access & 16 || lr(e, t.offset, t.length, t.mem), q(t.mem), t.mem = 0, 1)
            },
            l_ = c_,
            u_ = e => {
                e = g.programs[e], v.useProgram(e), v.currentProgram = e
            },
            f_ = u_;

        function d_(e, r, t, n, a, i) {
            i >>>= 0;
            var o = g.currentContext.clientBuffers[e];
            if (!v.currentArrayBufferBinding) {
                o.size = r, o.type = t, o.normalized = n, o.stride = a, o.ptr = i, o.clientside = !0, o.vertexAttribPointerAdaptor = function(s, c, u, d, _, h) {
                    this.vertexAttribPointer(s, c, u, d, _, h)
                };
                return
            }
            o.clientside = !1, v.vertexAttribPointer(e, r, t, !!n, a, i)
        }
        var __ = d_,
            m_ = (e, r, t, n) => v.viewport(e, r, t, n),
            p_ = m_;

        function g_() {
            const e = typeof he == "function" ? "0x" + he().toString(16) : "?",
                r = typeof self < "u" && self.name ? self.name : "";
            return "[FS-JS][" + e + (r ? " " + r : "") + "]"
        }

        function Zn(e, r, t) {
            const n = C(e),
                a = g_(),
                i = new AbortController;
            return fetch(n, {
                signal: i.signal
            }).then(function(o) {
                return o.ok ? o.arrayBuffer().then(function(s) {
                    return s.byteLength !== t ? (console.warn(a, "size mismatch for", n, "expected=" + t, "got=" + s.byteLength), -1) : (W.set(new Uint8Array(s), r >>> 0), 0)
                }) : -1
            }).catch(function(o) {
                return console.warn(a, "fetch failed:", n, o && o.name === "AbortError" ? "(timeout)" : o), -1
            })
        }
        Zn.isAsync = !0;
        var v_ = () => e => (e.set(crypto.getRandomValues(new Uint8Array(e.byteLength))), 0),
            ea = e => (ea = v_())(e);

        function b_(e, r) {
            return e >>>= 0, r >>>= 0, ea(W.subarray(e >>> 0, e + r >>> 0))
        }
        var Pr = {
                envelopeUrl: "https://sentry-relay.rbxinfra.com/api/26/envelope/?sentry_key=fd31d5d821fe2ac98694d57ca0c93b76&sentry_version=7&sentry_client=roblox-wasm-client/1.0.0",
                sdk: {
                    name: "roblox-wasm-client",
                    version: "1.0.0"
                },
                maxEnvelopeBytes: 61440
            },
            Gr = {
                reported: !1
            };

        function h_() {
            return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, function(e) {
                const r = Math.random() * 16 | 0;
                return (e === "x" ? r : r & 3 | 8).toString(16)
            })
        }
        var y_ = ["_report_crash", "invokeEntryPoint", "handleMessage"];

        function ra(e) {
            if (!e) return [];
            const r = [];
            for (const t of e.split(`
`)) {
                let n = t.match(/at\s+(?:(.+?)\s+\()?[^\s(]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)\)?/);
                if (n) {
                    r.push({
                        funcName: n[1] || "wasm-function[" + n[2] + "]",
                        sourceCode: "wasm-function[" + n[2] + "]",
                        line: parseInt(n[3], 16),
                        column: 0
                    });
                    continue
                }
                if (n = t.match(/at\s+(.+?)\s+\((.+):(\d+):(\d+)\)/), n) {
                    r.push({
                        funcName: n[1],
                        sourceCode: n[2],
                        line: parseInt(n[3]),
                        column: parseInt(n[4])
                    });
                    continue
                }
                if (n = t.match(/at\s+(.+?)\s+\(wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)\)/), n) {
                    r.push({
                        funcName: n[1],
                        sourceCode: "wasm-function[" + n[2] + "]",
                        line: parseInt(n[3], 16),
                        column: 0
                    });
                    continue
                }
                if (n = t.match(/at\s+wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)/), n) {
                    r.push({
                        funcName: "wasm-function[" + n[1] + "]",
                        sourceCode: "wasm-function[" + n[1] + "]",
                        line: parseInt(n[2], 16),
                        column: 0
                    });
                    continue
                }
                if (n = t.match(/^(.+)@wasm:\/\/wasm\/[^:]*:wasm-function\[(\d+)\]:0x([0-9a-fA-F]+)/), n) {
                    r.push({
                        funcName: n[1],
                        sourceCode: "wasm-function[" + n[2] + "]",
                        line: parseInt(n[3], 16),
                        column: 0
                    });
                    continue
                }
                n = t.match(/at\s+(.+):(\d+):(\d+)/), n && r.push({
                    funcName: "<anonymous>",
                    sourceCode: n[1],
                    line: parseInt(n[2]),
                    column: parseInt(n[3])
                })
            }
            return r.filter(function(t) {
                return y_.indexOf(t.funcName) === -1
            })
        }

        function x_() {
            if (typeof we > "u" || !we) return null;
            const e = WebAssembly.Module.customSections(we, "build_id")[0];
            if (!e) return null;
            const r = new Uint8Array(e);
            let t = 0,
                n = 0;
            for (let o = 0; n < r.length; o += 7) {
                const s = r[n++];
                if (t |= (s & 127) << o, !(s & 128)) break
            }
            if (t < 16 || n + t > r.length) return null;
            let a = "";
            for (const o of r.subarray(n, n + t)) a += o.toString(16).padStart(2, "0");
            return {
                type: "wasm",
                debug_id: a.slice(0, 8) + "-" + a.slice(8, 12) + "-" + a.slice(12, 16) + "-" + a.slice(16, 20) + "-" + a.slice(20, 32),
                code_id: a,
                code_file: "WebClient.wasm"
            }
        }

        function w_(e) {
            if (typeof _sentryDebugIds > "u" || !_sentryDebugIds) return [];
            const r = {};
            for (const n of Object.keys(_sentryDebugIds)) {
                const a = ra(n)[0];
                a && (r[a.sourceCode] = _sentryDebugIds[n])
            }
            const t = [];
            for (const n of e) {
                const a = r[n];
                a && !t.some(function(i) {
                    return i.code_file === n
                }) && t.push({
                    type: "sourcemap",
                    debug_id: a,
                    code_file: n
                })
            }
            return t
        }

        function ta(e, r, t, n, a) {
            e !== "LiveTrace" && (Gr.reported = !0);
            const i = F ? "0x" + he().toString(16) : "main",
                o = a || i;
            try {
                const s = x_(),
                    c = ra(t),
                    u = c.some(function(A) {
                        return A.sourceCode.startsWith("wasm-function[")
                    }),
                    d = c.slice().reverse().map(function(A) {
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
                s && _.push(s), _.push(...w_(c.map(function(A) {
                    return A.sourceCode
                })));
                const h = {};
                for (const A of Object.keys(Ce)) A !== "Token" && A !== "HttpProxy" && A !== "SentryEnvironment" && (h[A] = Ce[A]);
                h.language = n, h["thread.id"] = i, h["thread.name"] = o, u && !s && (h.symbolication = "no-debug-image");
                const w = {
                        rawStack: t
                    },
                    S = {
                        event_id: h_().replace(/-/g, ""),
                        timestamp: Date.now() / 1e3,
                        platform: "javascript",
                        level: e === "LiveTrace" ? "info" : "fatal",
                        environment: Ce.SentryEnvironment || "unknown",
                        release: Ce.AppVersion || Ce.EngineVersion,
                        dist: Ce.RobloxChannel,
                        sdk: Pr.sdk,
                        exception: {
                            values: [{
                                type: e,
                                value: r,
                                stacktrace: {
                                    frames: d
                                }
                            }]
                        },
                        tags: h,
                        extra: w,
                        ..._.length ? {
                            debug_meta: {
                                images: _
                            }
                        } : {}
                    },
                    E = function() {
                        return [JSON.stringify({
                            event_id: S.event_id,
                            sent_at: new Date().toISOString()
                        }), JSON.stringify({
                            type: "event"
                        }), JSON.stringify(S)].join(`
`) + `
`
                    },
                    b = function(A) {
                        return new TextEncoder().encode(A).byteLength > Pr.maxEnvelopeBytes
                    };
                let D = E();
                if (b(D) && (delete w.rawStack, D = E(), console.warn("[CrashReporter] dropped extra.rawStack to fit keepalive size limit")), b(D)) {
                    console.warn("[CrashReporter] Sentry envelope exceeds keepalive size limit");
                    return
                }
                console.log('[CrashReporter] uploading "' + e + '" from thread ' + o + " (" + i + ")"), fetch(Pr.envelopeUrl, {
                    method: "POST",
                    headers: {
                        "Content-Type": "text/plain;charset=UTF-8"
                    },
                    credentials: "omit",
                    body: D,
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

        function na(e, r) {
            return e === "RBXCRASH" || e === "LiveTrace" || e === "RuntimeError" || r.includes("wasm") || r.includes("WebAssembly") ? "wasm" : "javascript"
        }

        function C_() {
            if (typeof globalThis.addEventListener != "function") return;
            const e = function(r) {
                if (Gr.reported || !(r instanceof Error)) return;
                const t = r.stack || "";
                if (!F && !(r instanceof WebAssembly.RuntimeError) && t.indexOf("wasm-function[") === -1) return;
                let n = !0;
                try {
                    n = bo() !== 0
                } catch {}
                if (!n) {
                    Gr.reported = !0;
                    return
                }
                ta(r.name, r.message, t, na(r.name, r.message), F ? self.name : "")
            };
            globalThis.addEventListener("error", function(r) {
                e(r.error)
            }), globalThis.addEventListener("unhandledrejection", function(r) {
                e(r.reason)
            }), F || (l.reportEngineError = e)
        }

        function S_(e, r, t, n, a) {
            const i = C(e),
                o = C(r),
                s = C(t) || new Error().stack || "",
                c = C(n) || na(i, o);
            ta(i, o, s, c, C(a))
        }

        function k_(e, r) {
            Ce[C(e)] = C(r)
        }
        var T_ = function(e) {
            e >>>= 0;
            var r = (() => {
                var t = f.getJsObject(e);
                return t.size
            })();
            return BigInt(r)
        };

        function A_(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: f.makeStringFromOptionalStringView(r + 4),
                timestampWrites: f.makePassTimestampWrites(p[r + 12 >>> 2 >>> 0])
            });
            var n = f.getJsObject(e),
                a = Kr(0);
            return f.Internals.jsObjectInsert(a, n.beginComputePass(t)), a
        }

        function B_(e, r) {
            e >>>= 0, r >>>= 0;

            function t(u) {
                var d = p[u + 4 >>> 2 >>> 0];
                if (d !== 0) {
                    var _ = p[u + 8 >>> 2 >>> 0];
                    return _ == 4294967295 && (_ = void 0), {
                        view: f.getJsObject(d),
                        depthSlice: _,
                        resolveTarget: f.getJsObject(p[u + 12 >>> 2 >>> 0]),
                        clearValue: f.makeColor(u + 24),
                        loadOp: f.LoadOp[m[u + 16 >>> 2 >>> 0]],
                        storeOp: f.StoreOp[m[u + 20 >>> 2 >>> 0]]
                    }
                }
            }

            function n(u, d) {
                for (var _ = [], h = 0; h < u; ++h) _.push(t(d + 56 * h));
                return _
            }

            function a(u) {
                if (u !== 0) return {
                    view: f.getJsObject(p[u + 4 >>> 2 >>> 0]),
                    depthClearValue: ee[u + 16 >>> 2 >>> 0],
                    depthLoadOp: f.LoadOp[m[u + 8 >>> 2 >>> 0]],
                    depthStoreOp: f.StoreOp[m[u + 12 >>> 2 >>> 0]],
                    depthReadOnly: !!p[u + 20 >>> 2 >>> 0],
                    stencilClearValue: p[u + 32 >>> 2 >>> 0],
                    stencilLoadOp: f.LoadOp[m[u + 24 >>> 2 >>> 0]],
                    stencilStoreOp: f.StoreOp[m[u + 28 >>> 2 >>> 0]],
                    stencilReadOnly: !!p[u + 36 >>> 2 >>> 0]
                }
            }

            function i(u) {
                var d = p[u >>> 2 >>> 0],
                    _ = void 0;
                if (d !== 0) {
                    var h = m[d + 4 >>> 2 >>> 0],
                        w = d;
                    _ = ke(w + 8)
                }
                var S = {
                    label: f.makeStringFromOptionalStringView(u + 4),
                    colorAttachments: n(p[u + 12 >>> 2 >>> 0], p[u + 16 >>> 2 >>> 0]),
                    depthStencilAttachment: a(p[u + 20 >>> 2 >>> 0]),
                    occlusionQuerySet: f.getJsObject(p[u + 24 >>> 2 >>> 0]),
                    timestampWrites: f.makePassTimestampWrites(p[u + 28 >>> 2 >>> 0]),
                    maxDrawCount: _
                };
                return S
            }
            var o = i(r),
                s = f.getJsObject(e),
                c = qr(0);
            return f.Internals.jsObjectInsert(c, s.beginRenderPass(o)), c
        }

        function E_(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, t = Q(t), n >>>= 0, a = Q(a), i = Q(i);
            var o = f.getJsObject(e),
                s = f.getJsObject(r),
                c = f.getJsObject(n);
            o.copyBufferToBuffer(s, t, c, a, i)
        }

        function F_(e, r, t, n) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
            var a = f.getJsObject(e),
                i = f.makeExtent3D(n);
            a.copyTextureToBuffer(f.makeTexelCopyTextureInfo(r), f.makeTexelCopyBufferInfo(t), i)
        }

        function I_(e, r, t, n) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
            var a = f.getJsObject(e),
                i = f.makeExtent3D(n);
            a.copyTextureToTexture(f.makeTexelCopyTextureInfo(r), f.makeTexelCopyTextureInfo(t), i)
        }

        function D_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e),
                n = rt(0);
            return f.Internals.jsObjectInsert(n, t.finish()), n
        }

        function O_(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            r.popDebugGroup()
        }
        var M_ = (e, r) => {
            var t = f.getJsObject(e);
            t.pushDebugGroup(f.makeStringFromStringView(r))
        };

        function R_(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, a >>>= 0, i = Q(i);
            var o = f.getJsObject(e),
                s = f.getJsObject(r),
                c = f.getJsObject(a);
            o.resolveQuerySet(s, t, n, c, i)
        }

        function W_(e, r, t, n) {
            e >>>= 0;
            var a = f.getJsObject(e);
            a.dispatchWorkgroups(r, t, n)
        }

        function L_(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            r.end()
        }

        function j_(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            r.popDebugGroup()
        }
        var P_ = (e, r) => {
            var t = f.getJsObject(e);
            t.pushDebugGroup(f.makeStringFromStringView(r))
        };

        function G_(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0;
            var i = f.getJsObject(e),
                o = f.getJsObject(t);
            n == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, n)
        }

        function U_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e),
                n = f.getJsObject(r);
            t.setPipeline(n)
        }
        var V_ = function(e, r) {
            e >>>= 0, r >>>= 0;

            function t(s) {
                var c = p[s + 8 >>> 2 >>> 0],
                    u = p[s + 32 >>> 2 >>> 0],
                    d = p[s + 36 >>> 2 >>> 0],
                    _ = 0;
                f.iterateExtensions(s, {
                    14: S => {
                        _ = p[S + 8 >>> 2 >>> 0]
                    }
                });
                var h;
                if (c) {
                    var w = ke(s + 24);
                    w == -1 && (w = void 0), h = {
                        buffer: f.getJsObject(c),
                        offset: ke(s + 16),
                        size: w
                    }
                } else h = f.getJsObject(u || d || _);
                return {
                    binding: p[s + 4 >>> 2 >>> 0],
                    resource: h
                }
            }

            function n(s, c) {
                for (var u = [], d = 0; d < s; ++d) u.push(t(c + 40 * d));
                return u
            }
            var a = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    layout: f.getJsObject(p[r + 12 >>> 2 >>> 0]),
                    entries: n(p[r + 16 >>> 2 >>> 0], p[r + 20 >>> 2 >>> 0])
                },
                i = f.getJsObject(e),
                o = it(0);
            return f.Internals.jsObjectInsert(o, i.createBindGroup(a)), o
        };

        function N_(e, r) {
            e >>>= 0, r >>>= 0;

            function t(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    type: f.BufferBindingType[h],
                    hasDynamicOffset: !!p[_ + 8 >>> 2 >>> 0],
                    minBindingSize: ke(_ + 16)
                }
            }

            function n(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    type: f.SamplerBindingType[h]
                }
            }

            function a(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    sampleType: f.TextureSampleType[h],
                    viewDimension: f.TextureViewDimension[m[_ + 8 >>> 2 >>> 0]],
                    multisampled: !!p[_ + 12 >>> 2 >>> 0]
                }
            }

            function i(_) {
                var h = p[_ + 4 >>> 2 >>> 0];
                if (h) return {
                    access: f.StorageTextureAccess[h],
                    format: f.TextureFormat[m[_ + 8 >>> 2 >>> 0]],
                    viewDimension: f.TextureViewDimension[m[_ + 12 >>> 2 >>> 0]]
                }
            }

            function o(_) {
                var h = {
                    binding: p[_ + 4 >>> 2 >>> 0],
                    visibility: p[_ + 8 >>> 2 >>> 0],
                    buffer: t(_ + 24),
                    sampler: n(_ + 48),
                    texture: a(_ + 56),
                    storageTexture: i(_ + 72)
                };
                return f.iterateExtensions(_, {
                    13: w => {
                        h.externalTexture = {}
                    }
                }), h
            }

            function s(_, h) {
                for (var w = [], S = 0; S < _; ++S) w.push(o(h + 88 * S));
                return w
            }
            var c = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    entries: s(p[r + 12 >>> 2 >>> 0], p[r + 16 >>> 2 >>> 0])
                },
                u = f.getJsObject(e),
                d = zr(0);
            return f.Internals.jsObjectInsert(d, u.createBindGroupLayout(c)), d
        }

        function J_(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: f.makeStringFromOptionalStringView(r + 4)
            });
            var n = f.getJsObject(e),
                a = et(0);
            return f.Internals.jsObjectInsert(a, n.createCommandEncoder(t)), a
        }

        function H_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.makeComputePipelineDesc(r),
                n = f.getJsObject(e),
                a = Zr(0);
            return f.Internals.jsObjectInsert(a, n.createComputePipeline(t)), a
        }

        function z_(e, r) {
            e >>>= 0, r >>>= 0;
            for (var t = p[r + 12 >>> 2 >>> 0], n = p[r + 16 >>> 2 >>> 0], a = [], i = 0; i < t; ++i) a.push(f.getJsObject(p[n + 4 * i >>> 2 >>> 0]));
            var o = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    bindGroupLayouts: a,
                    immediateSize: p[r + 20 >>> 2 >>> 0]
                },
                s = f.getJsObject(e),
                c = Jr(0);
            return f.Internals.jsObjectInsert(c, s.createPipelineLayout(o)), c
        }

        function $_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = {
                    type: f.QueryType[m[r + 12 >>> 2 >>> 0]],
                    count: p[r + 16 >>> 2 >>> 0]
                },
                n = f.getJsObject(e),
                a = tt(0);
            return f.Internals.jsObjectInsert(a, n.createQuerySet(t)), a
        }

        function q_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.makeRenderPipelineDesc(r),
                n = f.getJsObject(e),
                a = at(0);
            return f.Internals.jsObjectInsert(a, n.createRenderPipeline(t)), a
        }

        function X_(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: f.makeStringFromOptionalStringView(r + 4),
                addressModeU: f.AddressMode[m[r + 12 >>> 2 >>> 0]],
                addressModeV: f.AddressMode[m[r + 16 >>> 2 >>> 0]],
                addressModeW: f.AddressMode[m[r + 20 >>> 2 >>> 0]],
                magFilter: f.FilterMode[m[r + 24 >>> 2 >>> 0]],
                minFilter: f.FilterMode[m[r + 28 >>> 2 >>> 0]],
                mipmapFilter: f.MipmapFilterMode[m[r + 32 >>> 2 >>> 0]],
                lodMinClamp: ee[r + 36 >>> 2 >>> 0],
                lodMaxClamp: ee[r + 40 >>> 2 >>> 0],
                compare: f.CompareFunction[m[r + 44 >>> 2 >>> 0]],
                maxAnisotropy: Te[r + 48 >>> 1 >>> 0]
            });
            var n = f.getJsObject(e),
                a = $r(0);
            return f.Internals.jsObjectInsert(a, n.createSampler(t)), a
        }

        function K_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = p[r >>> 2 >>> 0],
                n;
            if (t !== 0) {
                var a = m[t + 4 >>> 2 >>> 0],
                    i = t;
                n = f.TextureViewDimension[m[i + 8 >>> 2 >>> 0]]
            }
            var o = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    size: f.makeExtent3D(r + 28),
                    mipLevelCount: p[r + 44 >>> 2 >>> 0],
                    sampleCount: p[r + 48 >>> 2 >>> 0],
                    dimension: f.TextureDimension[m[r + 24 >>> 2 >>> 0]],
                    format: f.TextureFormat[m[r + 40 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    textureBindingViewDimension: n
                },
                s = p[r + 52 >>> 2 >>> 0];
            if (s) {
                var c = p[r + 56 >>> 2 >>> 0];
                o.viewFormats = Array.from(m.subarray(c >>> 2 >>> 0, c + s * 4 >>> 2 >>> 0), _ => f.TextureFormat[_])
            }
            var u = f.getJsObject(e),
                d = Qr(0);
            return f.Internals.jsObjectInsert(d, u.createTexture(o)), d
        }

        function Y_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e);
            return f.fillAdapterInfoStruct(t.adapterInfo, r), 1
        }

        function Q_(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e);
            return f.fillLimitStruct(t.limits, r), 1
        }

        function Z_(e, r) {
            e >>>= 0;
            var t = f.getJsObject(e);
            return t.features.has(f.FeatureName[r])
        }

        function em(e, r) {
            e >>>= 0, r >>>= 0;
            var t = p[r >>> 2 >>> 0],
                n = t,
                a = p[n + 8 >>> 2 >>> 0],
                i = Re(a),
                o = i.getContext("webgpu");
            if (!o) return 0;
            o.surfaceLabelWebGPU = f.makeStringFromOptionalStringView(r + 4);
            var s = Xr(0);
            return f.Internals.jsObjectInsert(s, o), s
        }
        var rm = function(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = f.getJsObject(e),
                a = Array.from(m.subarray(t >>> 2 >>> 0, t + r * 4 >>> 2 >>> 0), i => f.getJsObject(i));
            n.submit(a)
        };

        function tm(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, t = Q(t), n >>>= 0, a >>>= 0;
            var i = f.getJsObject(e),
                o = f.getJsObject(r),
                s = W.subarray(n >>> 0, n + a >>> 0);
            i.writeBuffer(o, t, s, 0, a)
        }

        function nm(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0, i >>>= 0;
            var o = f.getJsObject(e),
                s = f.makeTexelCopyTextureInfo(r),
                c = f.makeTexelCopyBufferLayout(a),
                u = f.makeExtent3D(i),
                d = W.subarray(t >>> 0, t + n >>> 0);
            o.writeTexture(s, d, c, u)
        }

        function am(e, r, t, n, a) {
            e >>>= 0, n >>>= 0, a >>>= 0;
            var i = f.getJsObject(e);
            i.draw(r, t, n, a)
        }

        function im(e, r, t, n, a, i) {
            e >>>= 0, n >>>= 0, i >>>= 0;
            var o = f.getJsObject(e);
            o.drawIndexed(r, t, n, a, i)
        }

        function om(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            r.end()
        }

        function sm(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            r.popDebugGroup()
        }
        var cm = (e, r) => {
            var t = f.getJsObject(e);
            t.pushDebugGroup(f.makeStringFromStringView(r))
        };

        function lm(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0;
            var i = f.getJsObject(e),
                o = f.getJsObject(t);
            n == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, n)
        }

        function um(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, n = Q(n), a = Q(a);
            var i = f.getJsObject(e),
                o = f.getJsObject(r);
            a == -1 && (a = void 0), i.setIndexBuffer(o, f.IndexFormat[t], n, a)
        }

        function fm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e),
                n = f.getJsObject(r);
            t.setPipeline(n)
        }

        function dm(e, r, t, n, a) {
            e >>>= 0;
            var i = f.getJsObject(e);
            i.setScissorRect(r, t, n, a)
        }

        function _m(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e);
            t.setStencilReference(r)
        }

        function mm(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n = Q(n), a = Q(a);
            var i = f.getJsObject(e),
                o = f.getJsObject(t);
            a == -1 && (a = void 0), i.setVertexBuffer(r, o, n, a)
        }

        function pm(e, r, t, n, a, i, o) {
            e >>>= 0;
            var s = f.getJsObject(e);
            s.setViewport(r, t, n, a, i, o)
        }

        function gm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = f.getJsObject(e),
                n = [p[r + 24 >>> 2 >>> 0], p[r + 28 >>> 2 >>> 0]];
            n[0] !== 0 && (t.canvas.width = n[0]), n[1] !== 0 && (t.canvas.height = n[1]);
            var a = {
                    device: f.getJsObject(p[r + 4 >>> 2 >>> 0]),
                    format: f.TextureFormat[m[r + 8 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    alphaMode: f.CompositeAlphaMode[m[r + 40 >>> 2 >>> 0]]
                },
                i = p[r + 32 >>> 2 >>> 0];
            if (i) {
                var o = p[r + 36 >>> 2 >>> 0];
                a.viewFormats = Array.from(m.subarray(o >>> 2 >>> 0, o + i * 4 >>> 2 >>> 0), d => f.TextureFormat[d])
            } {
                var s = p[r >>> 2 >>> 0];
                if (s !== 0) {
                    var c = m[s + 4 >>> 2 >>> 0],
                        u = s;
                    a.colorSpace = f.PredefinedColorSpace[m[u + 8 >>> 2 >>> 0]], a.toneMapping = {
                        mode: f.ToneMappingMode[m[u + 12 >>> 2 >>> 0]]
                    }
                }
            }
            t.configure(a)
        }

        function vm(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            if (r) {
                var n, a = p[r >>> 2 >>> 0];
                if (a !== 0) {
                    var i = m[a + 4 >>> 2 >>> 0],
                        o = a,
                        s = o + 8,
                        c = f.ComponentSwizzle[m[s >>> 2 >>> 0]] || "r",
                        u = f.ComponentSwizzle[m[s + 4 >>> 2 >>> 0]] || "g",
                        d = f.ComponentSwizzle[m[s + 8 >>> 2 >>> 0]] || "b",
                        _ = f.ComponentSwizzle[m[s + 12 >>> 2 >>> 0]] || "a";
                    n = `${c}${u}${d}${_}`
                }
                var h = p[r + 24 >>> 2 >>> 0],
                    w = p[r + 32 >>> 2 >>> 0];
                t = {
                    label: f.makeStringFromOptionalStringView(r + 4),
                    format: f.TextureFormat[m[r + 12 >>> 2 >>> 0]],
                    dimension: f.TextureViewDimension[m[r + 16 >>> 2 >>> 0]],
                    baseMipLevel: p[r + 20 >>> 2 >>> 0],
                    mipLevelCount: h === 4294967295 ? void 0 : h,
                    baseArrayLayer: p[r + 28 >>> 2 >>> 0],
                    arrayLayerCount: w === 4294967295 ? void 0 : w,
                    aspect: f.TextureAspect[m[r + 36 >>> 2 >>> 0]],
                    usage: p[r + 40 >>> 2 >>> 0],
                    swizzle: n
                }
            }
            var S = f.getJsObject(e),
                E = Hr(0);
            return f.Internals.jsObjectInsert(E, S.createView(t)), E
        }

        function bm(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            return r.depthOrArrayLayers
        }

        function hm(e) {
            e >>>= 0;
            var r = f.getJsObject(e);
            return f.TextureDimension.indexOf(r.dimension)
        }
        var ym = function(e) {
                e >>>= 0;
                var r = (() => {
                    var t = f.getJsObject(e);
                    return t.usage
                })();
                return BigInt(r)
            },
            gp = e => {
                try {
                    return e()
                } catch (r) {
                    Ie(r)
                }
            },
            H = {
                instrumentWasmImports(e) {
                    var r = /^(invoke_.*|__asyncjs__.*)$/;
                    for (let [t, n] of Object.entries(e)) typeof n == "function" && (n.isAsync || r.test(t)) && (e[t] = n = new WebAssembly.Suspending(n))
                },
                instrumentWasmExports(e) {
                    var r = /^(fiber_entry|dispatch_current|_emscripten_check_mailbox|_emscripten_thread_free_data|dispatch_current_timeout_target|__wasm_call_ctors|main_loop_iteration|main|__main_argc_argv)$/;
                    H.asyncExports = new Set;
                    var t = {};
                    for (let [n, a] of Object.entries(e)) typeof a == "function" && r.test(n) && (H.asyncExports.add(a), a = H.makeAsyncFunction(a)), t[n] = a;
                    return t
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
                var r = l["_" + e];
                return r
            },
            xm = (e, r) => {
                L.set(e, r >>> 0)
            },
            wm = (e, r, t, n, a) => {
                var i = {
                    string: E => {
                        var b = 0;
                        return E != null && E !== 0 && (b = ur(E)), b
                    },
                    array: E => {
                        var b = Ze(E.length);
                        return xm(E, b), b
                    }
                };

                function o(E) {
                    return r === "string" ? C(E) : r === "pointer" ? E >>> 0 : r === "boolean" ? !!E : E
                }
                var s = aa(e),
                    c = [],
                    u = 0;
                if (n)
                    for (var d = 0; d < n.length; d++) {
                        var _ = i[t[d]];
                        _ ? (u || (u = Ye()), c[d] = _(n[d])) : c[d] = n[d]
                    }
                var h = s(...c);

                function w(E) {
                    return u && Qe(u), o(E)
                }
                var S = a?.async;
                return S ? h.then(w) : (h = w(h), h)
            },
            Cm = (e, r, t, n) => {
                var a = !t || t.every(o => o === "number" || o === "boolean"),
                    i = r !== "string";
                return i && a && !n ? aa(e) : (...o) => wm(e, r, t, o, n)
            };
        P.init(), l.requestAnimationFrame = I.requestAnimationFrame, l.pauseMainLoop = I.pause, l.resumeMainLoop = I.resume, I.init(), ae.init(), Qc(() => g.newRenderingFrameStarted());
        for (let e = 0; e < 32; ++e) Lr.push(new Array(e));
        C_();
        {
            Vo(), l.print && (Ke = l.print);
            var We = l.preInit;
            if (We)
                for (typeof We == "function" && (l.preInit = We = [We]); We.length > 0;) We.shift()()
        }
        l.cwrap = Cm, l.UTF8ToString = C;
        var Sm = [kr, Ct, Bt, Ft, It, Dt, Ot, Jt, Xt, Yt, Qt, Zt, rn, tn, an, sn, sr, ln, fn, dn, mn, pn, vn, bn, yn, xn, wn, Cn, Sn, kn, Tn, An, Bn, En, Fn, In, Wn, Ln, jn, Pn, Gn, Un, Vn, Nn, Jn, Hn, zn, $n],
            Ur = {
                9343382: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9343439: () => performance.now(),
                9343469: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9343526: e => {
                    window.__onDefaultLoadingScreenRemoved && window.__onDefaultLoadingScreenRemoved(e)
                },
                9343618: e => {
                    window.__onExperienceJoined && window.__onExperienceJoined(e)
                },
                9343688: () => navigator.webdriver ? 1 : 0,
                9343728: () => {
                    window.__resolveGameExit({
                        reason: "leave"
                    })
                },
                9343779: e => {
                    window.__clearSessionExitMarker && window.__clearSessionExitMarker(C(e))
                },
                9343871: e => {
                    window.__onExperienceLeft && window.__onExperienceLeft(e)
                },
                9343937: () => window.__wasmPreInitTime || 0,
                9343979: e => {
                    window.__resolveGameExit({
                        reason: C(e)
                    })
                },
                9344039: (e, r) => {
                    setTimeout(function() {
                        window.__resolveGameExit({
                            reason: C(e)
                        })
                    }, r)
                },
                9344131: e => {
                    window.__resolveGameExit({
                        reason: "join_failed",
                        statusCode: e
                    })
                },
                9344204: (e, r, t, n, a) => {
                    var i = {};
                    i.kind = e ? "failure" : "status", i.source = r == 1 ? "join" : r == 2 ? "teleport" : "gui-service", i.message = C(t), i.errorCode = n >= 0 ? n : null, i.statusCode = a >= 0 ? a : null, window.__onEngineLoadingStatus(i)
                },
                9344490: e => {
                    window.__resolveGameExit({
                        reason: "teleport_failed",
                        statusCode: e
                    })
                },
                9344567: () => {
                    var e = performance.now(),
                        r = window.__wasmPreInitTime || 0;
                    console.log("[WASM-TIMING] main() entered: +" + (e - r).toFixed(1) + "ms from preInit")
                },
                9344732: () => {
                    if (window.__rbxTabPrompt) return;
                    const e = "padding:10px 16px;border:0;border-radius:8px;color:#fff;font:600 14px Arial,sans-serif;cursor:pointer;";
                    window.__rbxTabPrompt = {
                        blockedMessage: "The browser blocked the new tab. Allow pop-ups for this site, then try again.",
                        create(r) {
                            const t = document.createElement("div");
                            t.setAttribute("role", "dialog"), t.setAttribute("aria-modal", "true"), t.style.cssText = "position:fixed;inset:0;z-index:1000;display:flex;align-items:center;justify-content:center;background:rgba(0,0,0,.72);font-family:Arial,sans-serif;";
                            const n = document.createElement("div");
                            n.style.cssText = "width:min(420px,calc(100% - 32px));box-sizing:border-box;padding:24px;border-radius:12px;background:#232527;color:#fff;box-shadow:0 16px 48px rgba(0,0,0,.45);";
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
                            const u = document.createElement("button");
                            u.type = "button", u.style.cssText = e + "background:#335fff;", s.append(c, u), n.append(a, i, o, s), t.appendChild(n);
                            const d = {
                                setText(_) {
                                    _.heading !== void 0 && (a.textContent = _.heading), _.description !== void 0 && (i.textContent = _.description), _.cancelLabel !== void 0 && (c.textContent = _.cancelLabel), _.openLabel !== void 0 && (u.textContent = _.openLabel ?? "", u.style.display = _.openLabel === null ? "none" : "")
                                },
                                showError(_) {
                                    o.textContent = _, o.style.display = "block"
                                },
                                hideError() {
                                    o.style.display = "none"
                                },
                                show() {
                                    t.isConnected || document.body.appendChild(t), t.style.display = "flex"
                                },
                                hide() {
                                    t.style.display = "none"
                                },
                                remove() {
                                    t.remove()
                                },
                                isShown() {
                                    return t.isConnected && t.style.display !== "none"
                                },
                                focus() {
                                    (u.style.display === "none" ? c : u).focus()
                                }
                            };
                            return d.setText(r), c.onclick = () => r.onCancel(), u.onclick = () => r.onOpen(), document.body.appendChild(t), d
                        }
                    }
                },
                9347711: (e, r, t, n, a, i) => {
                    const o = e ? C(e) : null,
                        s = r ? C(r) : null,
                        c = t,
                        u = n,
                        d = a,
                        _ = i;
                    console.log("[WebView JS] js_mutate_webview called:", {
                        url: o,
                        title: s,
                        hasVisibility: c,
                        isVisible: u,
                        hasBackButton: d,
                        showBackButton: _
                    });
                    const h = document.getElementById("rbx-webview-container");
                    if (!h) {
                        console.warn("[WebView JS] mutate called but container doesn't exist!");
                        return
                    }
                    const w = document.getElementById("rbx-webview-title"),
                        S = document.getElementById("rbx-webview-iframe"),
                        E = document.getElementById("rbx-webview-close");
                    w && s && s.length > 0 && (console.log("[WebView JS] Setting title to:", s), w.textContent = s), S && o && o.length > 0 && (console.log("[WebView JS] Mutating iframe src to:", o), S.src = o), E && d && (E.style.display = _ ? "block" : "none"), c && (console.log("[WebView JS] Mutating visibility to:", u ? "flex" : "none"), h.style.display = u ? "flex" : "none")
                },
                9348902: (e, r, t, n) => {
                    const a = C(e),
                        i = C(r),
                        o = !!t,
                        s = n,
                        c = window.__rbxWebViewTabState;
                    c && typeof c.dispose == "function" && c.dispose();
                    const u = {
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
                        finish(d) {
                            this.completed || (this.dispose(), l._webview_on_close(this.step, d ? 1 : 0))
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
                            const d = window.open(this.url, "_blank");
                            if (!d) {
                                this.prompt.showError(window.__rbxTabPrompt.blockedMessage);
                                return
                            }
                            this.tab = d, this.prompt.setText({
                                heading: "Complete this step in the other tab",
                                description: "Gameplay will remain blocked until you return here and select Done.",
                                cancelLabel: "Done",
                                openLabel: null
                            }), this.prompt.focus()
                        }
                    };
                    u.prompt = window.__rbxTabPrompt.create({
                        onCancel: () => u.finish(!u.tab),
                        onOpen: () => u.openTab()
                    }), window.__rbxWebViewTabState = u, o || u.hidePrompt(), u.resetToOpenStep()
                },
                9350697: (e, r, t, n) => {
                    const a = window.__rbxWebViewTabState;
                    if (!a || a.completed) return;
                    const i = (e ? C(e) : "") || null,
                        o = r ? C(r) : null,
                        s = i !== null && i !== a.url;
                    if (i !== null && (a.url = i), o !== null && (a.title = o, a.tab || a.resetToOpenStep()), s && a.tab && (a.closeTab(), a.resetToOpenStep()), !!t) {
                        if (n) {
                            a.showPrompt();
                            return
                        }
                        a.hidePrompt(), a.tab && !a.tab.closed && (a.closeTab(), a.resetToOpenStep())
                    }
                },
                9351288: (e, r, t, n, a, i, o) => {
                    const s = C(e),
                        c = C(r),
                        u = t,
                        d = n,
                        _ = a,
                        h = i,
                        w = o;
                    console.log("[WebView JS] js_create_webview called:", {
                        url: s,
                        title: c,
                        isVisible: u,
                        showBackButton: d
                    }), window.__rbxGenericChallengeListenerInstalled || (window.addEventListener("message", function(A) {
                        let O;
                        try {
                            O = new URL(A.origin).hostname
                        } catch {
                            return
                        }
                        if (!O.endsWith(".roblox.com") && !O.endsWith(".rbxcdn.com") && !O.endsWith(".robloxlabs.com") && !O.endsWith(".rbx.com")) return;
                        const z = A.data && A.data.genericChallengeResponse;
                        if (!z) return;
                        console.log("[WebView JS] relaying genericChallengeResponse:", z.type, z.data);
                        const G = JSON.stringify({
                                moduleID: "Navigation",
                                functionName: "navigateToFeature",
                                params: {
                                    params: {
                                        feature: z.type,
                                        data: z.data
                                    }
                                }
                            }),
                            M = re(G);
                        if (M >= h) {
                            console.warn("[WebView JS] genericChallengeResponse too large, dropping:", M);
                            return
                        }
                        U(G, _, h), l._webview_on_message()
                    }), window.__rbxGenericChallengeListenerInstalled = !0);
                    let S = document.getElementById("rbx-webview-container");
                    if (S) console.log("[WebView JS] Using existing webview container");
                    else {
                        console.log("[WebView JS] Creating new webview container"), S = document.createElement("div"), S.id = "rbx-webview-container", S.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 1000; display: flex; flex-direction: column; background: rgba(0, 0, 0, 0.8);";
                        const A = document.createElement("div");
                        A.id = "rbx-webview-titlebar", A.style.cssText = "display: flex; align-items: center; justify-content: space-between; padding: 8px 16px; background: #333; color: white; font-family: sans-serif; font-size: 14px; min-height: 40px; box-sizing: border-box;";
                        const O = document.createElement("span");
                        O.id = "rbx-webview-title", O.style.cssText = "flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;";
                        const z = document.createElement("button");
                        z.id = "rbx-webview-close", z.textContent = "\u2715", z.style.cssText = "background: #555; border: none; color: white; width: 32px; height: 32px; border-radius: 4px; cursor: pointer; font-size: 16px; margin-left: 16px;", z.onmouseover = function() {
                            z.style.background = "#777"
                        }, z.onmouseout = function() {
                            z.style.background = "#555"
                        }, z.onclick = function() {
                            S.style.display = "none";
                            const M = document.getElementById("rbx-webview-iframe");
                            M && (M.src = "about:blank"), l._webview_on_close(Number(S.dataset.rbxStep), 0)
                        }, A.appendChild(O), A.appendChild(z);
                        const G = document.createElement("iframe");
                        G.id = "rbx-webview-iframe", G.style.cssText = "flex: 1; border: none; background: white;", G.setAttribute("sandbox", "allow-scripts allow-same-origin allow-forms allow-popups"), G.addEventListener("load", function() {
                            console.log("[WebView JS] iframe loaded successfully, src:", G.src)
                        }), G.addEventListener("error", function(M) {
                            console.error("[WebView JS] iframe load error:", M)
                        }), S.appendChild(A), S.appendChild(G), document.body.appendChild(S), console.log("[WebView JS] Container appended to document body")
                    }
                    S.dataset.rbxStep = String(w);
                    const E = document.getElementById("rbx-webview-title"),
                        b = document.getElementById("rbx-webview-iframe"),
                        D = document.getElementById("rbx-webview-close");
                    E && (E.textContent = c || ""), b ? s && s.length > 0 ? (console.log("[WebView JS] Setting iframe src to:", s), b.src = s) : console.log("[WebView JS] Not setting iframe src, url is empty or null") : console.error("[WebView JS] iframe element not found!"), D && (D.style.display = d ? "block" : "none"), console.log("[WebView JS] Setting container visibility:", u ? "flex" : "none"), S.style.display = u ? "flex" : "none"
                },
                9355772: () => {
                    console.log("[WebView JS] js_close_webview called");
                    const e = document.getElementById("rbx-webview-container");
                    if (e) {
                        console.log("[WebView JS] Hiding container and clearing iframe"), e.style.display = "none";
                        const r = document.getElementById("rbx-webview-iframe");
                        r && (r.src = "about:blank")
                    } else console.warn("[WebView JS] close called but container doesn't exist")
                },
                9356202: () => {
                    const e = window.__rbxWebViewTabState;
                    e && typeof e.dispose == "function" && e.dispose()
                },
                9356316: () => {
                    const e = document.getElementById("canvas");
                    e ? document.fullscreenElement ? (console.log("Exiting fullscreen"), document.exitFullscreen()) : (console.log("Requesting fullscreen"), e.requestFullscreen()) : console.log("#canvas element not found. Aborting fullscreen request.")
                },
                9356642: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: C(e),
                        errorMessage: C(r)
                    })
                },
                9356758: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: C(e),
                        errorMessage: C(r)
                    })
                },
                9356874: (e, r) => {
                    const t = e,
                        n = r,
                        a = navigator.userAgentData ? navigator.userAgentData.platform === "Android" : /Android/i.test(navigator.userAgent);
                    return console.log("[FMOD] DSP buffer size override " + (a && n ? "ON" : "OFF") + " (android=" + (a ? "yes" : "no") + ", bufferSize=" + t + (t !== 0 && !n ? " invalid" : "") + ")"), a ? 1 : 0
                },
                9357336: () => (contextForCheck = new(window.AudioContext || window.webkitAudioContext), contextForCheck ? (retValue = 0, self.AudioWorkletNode && contextForCheck.audioWorklet.addModule && (retValue = 1), contextForCheck.close(), delete contextForCheck, retValue) : 0),
                9357625: () => {
                    mContext && mContext.suspend()
                },
                9357667: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9357868: (e, r, t) => {
                    const n = e,
                        a = r,
                        i = t;
                    for (var o = ee.subarray(n / 4 >>> 0, n / 4 + a * i >>> 0), s = 0; s < i; s++) {
                        const u = s * a;
                        for (var c = 0; c < a; c++) mOutputData[c + u] = o[c * i + s]
                    }
                },
                9358288: () => {
                    mStartInterval && (clearInterval(mStartInterval), mStartInterval = null), mStopInterval && (clearInterval(mStopInterval), mStopInterval = null), mModulePolling = !1, mWorkletNode && mWorkletNodeConnected && (mWorkletNode.disconnect(), mWorkletNodeConnected = !1)
                },
                9358574: (e, r, t, n) => {
                    mFastpathPayload = {}, mFastpathPayload.heapBuffer = ee.buffer, mFastpathPayload.dataOffset = e, mFastpathPayload.syncOffset = r, mFastpathPayload.channelCount = t, mFastpathPayload.bufferSize = n
                },
                9358785: () => {
                    mStartInterval && clearInterval(mStartInterval), mStopInterval && clearInterval(mStopInterval), mSuspendInterval && clearInterval(mSuspendInterval), mResumeInterval && clearInterval(mResumeInterval), mWorkletNode && (mWorkletNodeConnected && mWorkletNode.disconnect(), mWorkletNode.port.onmessage = null, delete mWorkletNode), mContext && (mContext.close(), delete mContext)
                },
                9359203: e => (e || (mAddModuleRef = 0), self.AudioWorkletNode ? mContext.audioWorklet.addModule ? (FMOD_JS_MixerSlowpathFunction = l.cwrap("FMOD_JS_MixerSlowpathFunction", "void", []), FMOD_JS_MixerFastpathFunction = l.cwrap("FMOD_JS_MixerFastpathFunction", "void", ["number"]), mContext.sampleRate) : -2 : -1),
                9359596: () => (mWorkletNode = null, mModulePolling = !1, mModuleLoading = !1, mStartInterval = null, mStopInterval = null, mSuspendInterval = null, mResumeInterval = null, mWorkletNodeConnected = !1, mContext = new(window.AudioContext || window.webkitAudioContext), mContext ? (mContext.destination.channelCount = mContext.destination.maxChannelCount, mContext.destination.maxChannelCount) : 0),
                9360011: (e, r) => {
                    mSpeakerChannelCount = e;
                    const t = r;
                    return mUrl = null, mOutputData = null, mSharedArrayBuffers = !1, self.SharedArrayBuffer && self.crossOriginIsolated && (mSharedArrayBuffers = !0), !mSharedArrayBuffers || (mUrl = l.audioProcessorUrl, !mUrl) ? -1 : (mOutputData = null, mModulePolling = !0, mSharedArrayBuffers)
                },
                9360394: () => {
                    mStartInterval = waitForAudioWorklet(function() {
                        return mWorkletNode === null && mModulePolling
                    }, function() {
                        mWorkletNode && (mWorkletNode.connect(mContext.destination), mWorkletNodeConnected = !0)
                    })
                },
                9360612: (e, r, t, n) => {
                    const a = e,
                        i = r,
                        o = t,
                        s = n;
                    var c = ee.subarray(a / 4 >>> 0, a / 4 + i * o >>> 0);
                    const u = o * s * i;
                    for (var d = 0; d < o; d++) {
                        const h = d * i + u;
                        for (var _ = 0; _ < i; _++) mOutputData[_ + h] = c[_ * o + d]
                    }
                },
                9361136: () => {
                    window.waitForAudioWorklet = function(e, r) {
                        var t = null;
                        if (e()) t = setInterval(function() {
                            e() || (r(), clearInterval(t))
                        }, 50);
                        else return r(), null;
                        return t
                    }
                },
                9361408: () => (mContext && mContext.resume(), mWorkletNode),
                9361470: () => {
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
                9362474: (e, r) => {
                    _as_script_node = context.createScriptProcessor(r, 0, e)
                },
                9362538: () => {
                    _as_script_node.disconnect(context.destination)
                },
                9362591: () => {
                    context.suspend()
                },
                9362614: () => {
                    context.resume()
                },
                9362636: (e, r, t, n) => {
                    for (var a = ee.subarray(e / 4 >>> 0, e / 4 + t * n >>> 0), i = 0; i < n; i++)
                        for (var o = _as_output_buffer.getChannelData(i), s = 0; s < t; s++) o[s + r] = a[s * n + i]
                },
                9362911: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9363112: () => {
                    _as_script_node.connect(context.destination), _as_script_node.onaudioprocess = function(e) {
                        _as_output_buffer = e.outputBuffer, FMOD_JS_MixFunction(_as_output_buffer.getChannelData(0).length)
                    }
                },
                9363350: () => (context = new(window.AudioContext || window.webkitAudioContext), context ? (FMOD_JS_MixFunction = l.cwrap("FMOD_JS_MixFunction", "void", ["number"]), context.sampleRate) : 0),
                9363556: () => l.preinitializedWebGPUDevice ? 1 : 0,
                9363613: () => l.preinitializedWebGPUDevice.adapterInfo ? 1 : 0,
                9363685: () => {
                    const e = l.preinitializedWebGPUDevice;
                    e.rbxDeviceLost = !1, e.lost.then(function(r) {
                        e.rbxDeviceLost = !0, console.error("[WebGPU] Device LOST:", r.reason, r.message)
                    })
                },
                9363912: () => l.preinitializedWebGPUDevice.rbxDeviceLost ? 1 : 0,
                9363986: (e, r) => {
                    l.saveIxpSettings && l.saveIxpSettings(C(e, r))
                },
                9364064: e => {
                    console.warn("[wasm-cors] engine sent non-allowlisted request header: " + C(e))
                },
                9364161: () => typeof wasmOffsetConverter < "u",
                9364218: (e, r, t, n) => {
                    const i = C(e).split(/[\/]/).pop() || "MicroProfilerDump.html";
                    if (globalThis.__downloadMicroProfile) {
                        const o = W.slice(r, r + t),
                            s = n ? "application/octet-stream" : "text/html;charset=utf-8";
                        globalThis.__downloadMicroProfile(o, i, s)
                    } else console.error("[MicroProfile] browser download helper is unavailable")
                },
                9364627: () => l.getRandomValue(),
                9364663: () => {
                    if (l.getRandomValue === void 0) try {
                        var e = typeof window == "object" ? window : self,
                            r = typeof e.crypto < "u" ? e.crypto : e.msCrypto;
                        r = r === void 0 ? n : r;
                        var t = function() {
                            var i = new Uint32Array(1);
                            return r.getRandomValues(i), i[0] >>> 0
                        };
                        t(), l.getRandomValue = t
                    } catch {
                        try {
                            var n = require("crypto"),
                                a = function() {
                                    var o = n.randomBytes(4);
                                    return (o[0] << 24 | o[1] << 16 | o[2] << 8 | o[3]) >>> 0
                                };
                            a(), l.getRandomValue = a
                        } catch {
                            throw "No secure random number generator found"
                        }
                    }
                }
            };

        function ia(e, r, t) {
            return H.handleAsync(async () => {
                const n = t === 1 / 0 ? void 0 : t,
                    a = Atomics.waitAsync(m, e >> 2, r, n);
                if (a.async) {
                    const i = await a.value;
                    return i === "ok" ? 0 : i === "not-equal" ? 1 : 2
                }
                return a.value === "ok" ? 0 : a.value === "not-equal" ? 1 : 2
            })
        }
        ia.sig = "iiid";

        function vp(e, r, t, n, a, i) {
            return H.handleAsync(async () => {
                try {
                    const o = t ? "image/png" : "image/jpeg";
                    let s = 0,
                        c = 0,
                        u = 0;
                    if (typeof ImageDecoder == "function" && await ImageDecoder.isTypeSupported(o)) {
                        const _ = new ImageDecoder({
                                data: W.subarray(e >>> 0, e + r >>> 0),
                                type: o,
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            }),
                            h = await _.decode();
                        s = h.image.codedWidth, c = h.image.codedHeight;
                        const w = s * c * 4;
                        if (u = J(w), !u) return h.image.close(), _.close(), -1;
                        await h.image.copyTo(W.subarray(u >>> 0, u + w >>> 0), {
                            format: "RGBA",
                            colorSpace: "srgb"
                        }), h.image.close(), _.close()
                    }
                    if (!u) {
                        const d = new Blob([W.subarray(e >>> 0, e + r >>> 0)], {
                                type: o
                            }),
                            _ = await createImageBitmap(d, {
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            });
                        s = _.width, c = _.height;
                        const w = new OffscreenCanvas(s, c).getContext("2d", {
                            willReadFrequently: !0
                        });
                        w.drawImage(_, 0, 0);
                        const S = w.getImageData(0, 0, s, c),
                            E = s * c * 4;
                        if (u = J(E), !u) return _.close(), -1;
                        W.set(S.data, u >>> 0), _.close()
                    }
                    return m[n >>> 2] = s, m[a >>> 2] = c, m[i >>> 2] = u, 0
                } catch (o) {
                    return console.warn("[image_decode] browser decode failed:", o), -1
                }
            })
        }

        function oa() {
            return l.rbxFramePacing.rafInterval
        }
        oa.sig = "d";

        function sa() {
            return l && typeof l.getEffectiveDevicePixelRatio == "function" ? l.getEffectiveDevicePixelRatio() : window.devicePixelRatio || 1
        }
        sa.sig = "d";

        function ca() {
            return matchMedia("(hover: none), (pointer: coarse)").matches
        }
        ca.sig = "i";

        function la() {
            return l.rbxFramePacing.swapCount
        }
        la.sig = "i";

        function ua() {
            var e = !1;
            return "maxTouchPoints" in navigator && (e = navigator.maxTouchPoints > 0), e
        }
        ua.sig = "i";

        function fa() {
            l.lastPointerType = "mouse", l.penFiresTouchEvents = null, l.penContactActive = !1;
            const e = r => {
                l.lastPointerType = r.pointerType, r.pointerType === "pen" && (r.type === "pointerdown" ? l.penContactActive = !0 : (r.type === "pointerup" || r.type === "pointercancel") && (l.penContactActive = !1))
            };
            for (const r of ["pointerover", "pointerenter", "pointerdown", "pointermove", "pointerup", "pointercancel", "pointerout", "pointerleave"]) window.addEventListener(r, e, {
                capture: !0,
                passive: !0
            });
            window.addEventListener("touchstart", () => {
                l.lastPointerType === "pen" && (l.penFiresTouchEvents = !0)
            }, {
                capture: !0,
                passive: !0
            })
        }
        fa.sig = "v";

        function da(e) {
            l.rbxFramePacing.rafsPerSwap = e
        }
        da.sig = "vi";

        function _a() {
            return l && typeof l.isMobileDevice == "function" ? l.isMobileDevice() : /Mobi|Android/i.test(navigator.userAgent)
        }
        _a.sig = "i";

        function ma() {
            return !matchMedia("(hover: none), (pointer: coarse)").matches
        }
        ma.sig = "i";

        function pa() {
            return matchMedia("(pointer: fine)").matches
        }
        pa.sig = "i";

        function ga() {
            const e = l.lastPointerType;
            return e === "touch" ? !1 : e !== "pen" ? !0 : (l.penFiresTouchEvents === null && l.penContactActive && (l.penFiresTouchEvents = !1), l.penFiresTouchEvents === !1)
        }
        ga.sig = "i";

        function va() {
            l.rbxFramePacing.swap(performance.now())
        }
        va.sig = "v";

        function ba() {
            l.rbxFramePacing.frameReady = !0
        }
        ba.sig = "v";

        function ha(e) {
            const i = {
                pendingPresent: null,
                frameReady: !1,
                lastSwapTime: -1 / 0,
                swapCount: 0,
                rafInterval: 16.666666666666668,
                rafsPerSwap: 1
            };
            i.swap = function(u) {
                const d = i.pendingPresent;
                if (i.pendingPresent = null, i.frameReady = !1, i.lastSwapTime = u, i.swapCount = i.swapCount + 1 | 0, !!d) try {
                    d()
                } catch (_) {
                    console.error("[FramePacing] present failed", _)
                }
            }, l.rbxFramePacing = i;
            const o = [];
            var s = -1;

            function c(u) {
                requestAnimationFrame(c), s >= 0 && u - s > 1 && (o.push(u - s), o.length == 32 && (o.sort(function(_, h) {
                    return _ - h
                }), i.rafInterval = o[8], o.length = 0)), s = u;
                const d = e ? (i.rafsPerSwap - .5) * i.rafInterval : 15;
                !i.frameReady || u - i.lastSwapTime < d || i.swap(u)
            }
            requestAnimationFrame(c)
        }
        ha.sig = "vi";

        function ya(e) {
            k.keyEvent || (k.keyEvent = e)
        }
        ya.sig = "vi";

        function xa() {
            if (!l._mainLoopChan) {
                var e = new MessageChannel;
                l._mainLoopChan = e;
                var r = 1,
                    t = 0;
                e.port1.onmessage = async function() {
                    var n = performance.now() - t;
                    n < r && await new Promise(function(a) {
                        setTimeout(a, r - n)
                    }), t = performance.now();
                    try {
                        await l._main_loop_iteration()
                    } catch (a) {
                        console.error("main_loop_iteration threw", a), l.reportEngineError?.(a), a instanceof WebAssembly.RuntimeError && l.markEngineFaulted?.()
                    }
                    e.port2.postMessage(0)
                }, e.port2.postMessage(0)
            }
        }
        xa.sig = "v";

        function wa(e, r) {
            const i = window.__rbxLinkingPrompt;
            i && (i.remove(), window.__rbxLinkingPrompt = null);
            let o = null;
            try {
                o = new URL(C(e))
            } catch {}
            if (!o || o.protocol !== "https:" && o.protocol !== "http:") return console.warn("[Linking] openURL rejected a URL that is not http(s)"), 0;
            const s = () => {
                const d = window.open(o.href, "_blank");
                if (!d) return !1;
                try {
                    d.opener = null
                } catch {}
                return !0
            };
            if (navigator.userActivation && navigator.userActivation.isActive && s()) return 1;
            const c = d => {
                    u.remove(), window.__rbxLinkingPrompt === u && (window.__rbxLinkingPrompt = null), l._linking_on_prompt_result(r, d ? 1 : 0)
                },
                u = window.__rbxTabPrompt.create({
                    heading: "Open link in a new tab",
                    description: `This opens ${o.hostname} in a new browser tab.`,
                    cancelLabel: "Cancel",
                    openLabel: "Open",
                    onCancel: () => c(!1),
                    onOpen: () => {
                        s() ? c(!0) : u.showError(window.__rbxTabPrompt.blockedMessage)
                    }
                });
            return window.__rbxLinkingPrompt = u, u.focus(), 2
        }
        wa.sig = "iii";

        function Ca() {
            return window.__webClientWasmCacheState || 0
        }
        Ca.sig = "i";

        function Sa(e, r) {
            const t = l.webTransportProbeResult;
            return t ? (U(t, e, r), delete l.webTransportProbeResult, !0) : !1
        }
        Sa.sig = "iii";

        function ka(e, r) {
            const t = C(e);
            async function n() {
                if (typeof WebTransport != "function") return "unsupported";
                let a;
                try {
                    a = new WebTransport(t, {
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
            n().then(a => {
                l.webTransportProbeResult = a, console.info("[WebTransport probe]", a)
            })
        }
        ka.sig = "vii";

        function Ta() {
            return performance.now()
        }
        Ta.sig = "d";

        function Aa() {
            return document.visibilityState === "visible" ? 1 : 0
        }
        Aa.sig = "i";

        function Ba(e, r, t, n) {
            const a = l.currentInput;
            if (a) {
                const i = Math.floor(e * 255),
                    o = Math.floor(r * 255),
                    s = Math.floor(t * 255);
                a.style.color = `rgb(${i} ${o} ${s} / ${n})`
            }
        }
        Ba.sig = "vffff";

        function Ea(e) {
            l.pendingBytes && W.set(l.pendingBytes, e >>> 0)
        }
        Ea.sig = "vi";

        function Fa(e, r, t) {
            const n = l.currentInput;
            if (n) {
                const a = C(e),
                    i = l.encoder.encode(a),
                    o = l.decoder.decode(i.subarray(0, r)).length,
                    s = t == r ? o : l.decoder.decode(i.subarray(0, t)).length;
                n.value = a, n.selectionStart = o, n.selectionEnd = s
            } else console.error("Could not find current text input to update.")
        }
        Fa.sig = "viii";

        function Ia(e, r, t, n, a, i) {
            const o = C(e),
                s = window.__wasmLoaderContext.engineBase + C(r),
                c = l.currentInput;
            if (!c) {
                console.warn(`[WebKeyboard] setup_font: no current text input for ${o}`);
                return
            }
            const u = `rbx-${o}`,
                d = t > 0 ? t : 400;
            if (c.style.fontFamily = `"${u}", sans-serif`, c.style.fontWeight = `${d}`, c.style.fontSize = `${n}px`, c.style.fontStyle = a ? "italic" : "normal", u in l.fontMap) return;
            const _ = performance.now(),
                h = {
                    weight: `${d}`,
                    style: a ? "italic" : "normal"
                },
                w = i ? fetch(s).then(S => {
                    if (!S.ok) throw new Error(`HTTP ${S.status}`);
                    return S.arrayBuffer()
                }).then(S => new FontFace(u, S, h).load()) : new FontFace(u, `url(${JSON.stringify(s)})`, h).load();
            l.fontMap[u] = w.then(S => (document.fonts.add(S), S), S => {
                delete l.fontMap[u];
                const E = Array.from(document.fonts).map(b => `${b.family}:${b.status}`);
                console.error(`[WebKeyboard] font load failed name=${u} url=${s} after ${Math.round(performance.now()-_)}ms`, S, `page font faces: ${E.join(", ")}`)
            })
        }
        Ia.sig = "viiifii";

        function Da(e) {
            const r = l.inputContainer;
            r && (r.style.alignItems = C(e))
        }
        Da.sig = "vi";

        function Oa(e, r, t, n) {
            const a = l.inputContainer,
                i = l.currentInput;
            a && i ? (a.style.left = `${e}px`, a.style.top = `${r}px`, a.style.width = `${t}px`, a.style.height = `${n}px`, i.style.width = `${t}px`, i.style.maxHeight = `${n}px`) : console.error("Could not find current text input to update.")
        }
        Oa.sig = "vffff";

        function Ma() {
            const e = l.inputContainer,
                r = l.currentInput;
            e && r && (e.style.zIndex = -100, r.blur())
        }
        Ma.sig = "v";

        function Ra(e, r, t) {
            var n = C(e),
                a = null;
            n == "text" || n == "no-suggestions" ? (!r && !t ? (a = l.inputElement, a.type = "text") : a = l.textAreaElement, n == "no-suggestions" ? (a.setAttribute("autocomplete", "off"), a.setAttribute("autocorrect", "off"), a.setAttribute("spellcheck", "false")) : (a.removeAttribute("autocomplete"), a.removeAttribute("autocorrect"), a.removeAttribute("spellcheck"))) : (a = l.inputElement, a.type = n), a.tagName === "TEXTAREA" && (a.rows = r ? 2 : 1), a.style.display = "block", l.currentInput = a, l.currentInputMultiline = r
        }
        Ra.sig = "viii";

        function Wa() {
            const e = l.currentInput;
            e && e.focus()
        }
        Wa.sig = "v";

        function La() {
            l.currentInput && (l.currentInput.style.display = "none", l.currentInput = null)
        }
        La.sig = "v";

        function ja(e) {
            const r = l.currentInput;
            r && (r.style.textAlign = C(e))
        }
        ja.sig = "vi";

        function Pa(e) {
            const r = l.inputContainer,
                t = l.currentInput;
            r && t && (e ? (t.style.background = "none", r.style.zIndex = 100) : (t.style.background = "white", r.style.zIndex = -100))
        }
        Pa.sig = "vi";

        function Ga(e) {
            const r = document.getElementById("canvas"),
                t = l.inputContainer;
            r && t && (r.style.transform = `translateY(${e}px)`, t.style.transform = `translateY(${e}px)`)
        }
        Ga.sig = "vf";

        function Ua() {
            l.inputContainer && (l.inputContainer.style.clipPath = ""), l.currentInput && (l.currentInput.style.display = "none", l.currentInput = null)
        }
        Ua.sig = "v";

        function Va(e) {
            const r = document.getElementById("canvas"),
                t = l.inputContainer;
            r && t && (r.style.transform = `translateY(${e}px)`, t.style.transform = `translateY(${e}px)`)
        }
        Va.sig = "vf";

        function Na(e, r, t, n, a) {
            for (const s of [l.inputElement, l.textAreaElement]) s && (s.style.display = "none");
            const i = t ? l.textAreaElement : l.inputElement;
            t ? i.rows = n ? 2 : 1 : i.type = C(e);
            const o = C(r);
            o ? i.setAttribute("inputmode", o) : i.removeAttribute("inputmode"), a ? (i.removeAttribute("autocomplete"), i.removeAttribute("autocorrect"), i.removeAttribute("spellcheck")) : (i.setAttribute("autocomplete", "off"), i.setAttribute("autocorrect", "off"), i.setAttribute("spellcheck", "false")), i.readOnly = !1, i.style.display = "block", l.currentInput = i, l.currentInputMultiline = n
        }
        Na.sig = "viiiii";

        function Ja() {
            const e = l.inputContainer,
                r = l.currentInput;
            e && r && (e.style.zIndex = -100, r.blur())
        }
        Ja.sig = "v";

        function Ha(e, r) {
            l.pendingBytes && W.set(l.pendingBytes.subarray(0, r), e >>> 0)
        }
        Ha.sig = "vii";

        function za() {
            l.currentInput && l.currentInput.focus()
        }
        za.sig = "v";

        function $a(e, r, t, n) {
            const a = l.inputContainer;
            if (a) {
                const i = e > 0 || r > 0 || t > 0 || n > 0;
                a.style.clipPath = i ? `inset(${e}px ${r}px ${t}px ${n}px)` : ""
            }
        }
        $a.sig = "vffff";

        function qa(e, r, t, n, a, i) {
            const o = l.currentInput;
            if (!o) return;
            const s = `rbx-${C(e)}`,
                c = window.__wasmLoaderContext.engineBase + C(r),
                u = t > 0 ? t : 400;
            if (o.style.fontFamily = `"${s}", sans-serif`, o.style.fontWeight = `${u}`, o.style.fontSize = `${n}px`, o.style.fontStyle = a ? "italic" : "normal", s in l.fontMap) return;
            const d = performance.now(),
                _ = {
                    weight: `${u}`,
                    style: a ? "italic" : "normal"
                },
                h = i ? fetch(c).then(w => {
                    if (!w.ok) throw new Error(`HTTP ${w.status}`);
                    return w.arrayBuffer()
                }).then(w => new FontFace(s, w, _).load()) : new FontFace(s, `url(${JSON.stringify(c)})`, _).load();
            l.fontMap[s] = h.then(w => (document.fonts.add(w), w), w => {
                delete l.fontMap[s];
                const S = Array.from(document.fonts).map(E => `${E.family}:${E.status}`);
                console.error(`[HtmlTextInput] font load failed name=${s} url=${c} after ${Math.round(performance.now()-d)}ms`, w, `page font faces: ${S.join(", ")}`)
            })
        }
        qa.sig = "viiifii";

        function Xa(e) {
            l.currentInput && (l.currentInput.style.lineHeight = e > 0 ? `${e}px` : "")
        }
        Xa.sig = "vf";

        function Ka(e) {
            const r = l.inputContainer,
                t = l.currentInput;
            r && t && (t.style.background = e ? "none" : "white", r.style.zIndex = e ? 100 : -100)
        }
        Ka.sig = "vi";

        function Ya(e) {
            l.currentInput && (l.currentInput.readOnly = e)
        }
        Ya.sig = "vi";

        function Qa(e, r, t, n) {
            const a = l.inputContainer,
                i = l.currentInput;
            a && i && (a.style.left = `${e}px`, a.style.top = `${r}px`, a.style.width = `${t}px`, a.style.height = `${n}px`, i.style.width = `${t}px`, i.style.maxHeight = `${n}px`)
        }
        Qa.sig = "vffff";

        function Za(e, r) {
            const t = l.currentInput;
            if (!t) return;
            const n = l.encoder.encode(t.value),
                a = s => l.decoder.decode(n.subarray(0, Math.max(0, Math.min(s, n.length)))).length,
                i = a(e),
                o = a(r);
            t.setSelectionRange(Math.min(i, o), Math.max(i, o), i < o ? "backward" : "forward")
        }
        Za.sig = "vii";

        function ei(e, r) {
            l.currentInput && (l.currentInput.value = C(e, r))
        }
        ei.sig = "vii";

        function ri(e, r, t, n) {
            l.currentInput && (l.currentInput.style.color = `rgb(${Math.floor(e*255)} ${Math.floor(r*255)} ${Math.floor(t*255)} / ${n})`)
        }
        ri.sig = "vffff";

        function ti(e) {
            l.currentInput && (l.currentInput.style.textAlign = C(e))
        }
        ti.sig = "vi";

        function ni(e) {
            l.inputContainer && (l.inputContainer.style.alignItems = C(e))
        }
        ni.sig = "vi";

        function ai(e, r) {
            const t = C(e),
                n = (window.__rbxShareRequest || 0) + 1;
            window.__rbxShareRequest = n;
            const a = window.__rbxSharePrompt;
            a && (a.remove(), window.__rbxSharePrompt = null);
            const i = r !== 0 && typeof navigator.share == "function" && (typeof navigator.canShare != "function" || navigator.canShare({
                    text: t
                })),
                o = () => navigator.clipboard.writeText(t),
                s = _ => _ && _.name === "AbortError",
                c = _ => _ && _.name === "InvalidStateError",
                u = _ => _ && _.name === "NotAllowedError",
                d = _ => {
                    if (window.__rbxShareRequest !== n) return;
                    const h = () => {
                            E.remove(), window.__rbxSharePrompt === E && (window.__rbxSharePrompt = null)
                        },
                        w = () => o().then(h, () => E.showError("The browser blocked copying to the clipboard.")),
                        S = () => navigator.share({
                            text: t
                        }).then(h, b => {
                            if (!c(b)) {
                                if (s(b)) {
                                    h();
                                    return
                                }
                                w()
                            }
                        }),
                        E = window.__rbxTabPrompt.create({
                            heading: _ ? "Share" : "Copy to clipboard",
                            description: t,
                            cancelLabel: "Cancel",
                            openLabel: _ ? "Share" : "Copy",
                            onCancel: h,
                            onOpen: _ ? S : w
                        });
                    window.__rbxSharePrompt = E, E.focus()
                };
            if (i) {
                navigator.share({
                    text: t
                }).catch(_ => {
                    if (!(s(_) || c(_))) {
                        if (u(_)) {
                            d(!0);
                            return
                        }
                        o().catch(() => d(!1))
                    }
                });
                return
            }
            o().catch(() => d(!1))
        }
        ai.sig = "vii";

        function ii(e, r, t, n, a) {
            return H.handleAsync(async () => (l.resumptions == null && (l.resumptions = {}), l.updateStackLimits || (l.updateStackLimits = function(i, o) {
                l._set_stack_limits(i, o), l.___set_stack_limits && l.___set_stack_limits(i, o)
            }), new Promise(i => {
                l.resumptions[e] = [i, l._get_stack_ptr(), l._get_stack_base(), l._get_stack_end()], l.updateStackLimits(r, t), l._set_stack_ptr(r), l._fiber_entry(e, n, a).catch(o => {
                    if (l._pendingFiberDestroys > 0) {
                        l._pendingFiberDestroys--;
                        return
                    }
                    throw o
                })
            })))
        }
        ii.sig = "iiiiii";

        function oi(e, r) {
            if (e != r) return new Promise(t => {
                e != 0 && (l.resumptions[e] = [t, l._get_stack_ptr(), l._get_stack_base(), l._get_stack_end()]);
                const n = l.resumptions[r];
                delete l.resumptions[r], l.updateStackLimits(n[2], n[3]), l._set_stack_ptr(n[1]), n[0](e)
            })
        }
        oi.sig = "iii";

        function si(e) {
            const r = l.resumptions[e];
            delete l.resumptions[e], l._pendingFiberDestroys = (l._pendingFiberDestroys || 0) + 1, r[0](0)
        }
        si.sig = "vi";

        function ci(e, r) {
            return H.handleAsync(async () => {
                globalThis.syncFileHandleCache || (globalThis.syncFileHandleCache = new Map);
                const t = globalThis.syncFileHandleCache,
                    n = C(e),
                    a = t.get(n);
                if (a) {
                    a.ref++;
                    return
                }
                const i = {
                    acc: null,
                    ref: 1
                };
                t.set(n, i);
                try {
                    const [o, s] = globalThis.rbxOpfsSplit(n), u = await (await globalThis.rbxOpfsDir(!1, o)).getFileHandle(s, {
                        create: !1
                    });
                    if (!r) try {
                        i.acc = await u.createSyncAccessHandle({
                            mode: "read-only"
                        })
                    } catch {}
                } catch {
                    --i.ref <= 0 && t.delete(n)
                }
            })
        }
        ci.sig = "vii";

        function li(e, r, t, n) {
            return H.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const a = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const c = await globalThis.rbxOpfsSyncRead(a, 0, u => {
                            const d = u.getSize();
                            if (t >= d) return 0;
                            const _ = Math.min(t + n, d) - t;
                            if (_ <= 0) return 0;
                            const h = J(_);
                            if (h === 0) return 0;
                            let w = -1;
                            try {
                                w = u.read(W.subarray(h >>> 0, h + _ >>> 0), {
                                    at: t
                                })
                            } finally {
                                w !== _ && q(h)
                            }
                            return w !== _ ? null : (m[r >>> 2] = _, h)
                        });
                        if (c !== null) return c
                    }
                    const i = await globalThis.rbxOpfsWithHandle(a, !1, !0, (c, u) => {
                        if (t >= u.size) return null;
                        const d = Math.min(t + n, u.size);
                        return u.slice(t, d).arrayBuffer()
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
        li.sig = "iiiii";

        function ui() {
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
        ui.sig = "i";

        function fi(e, r, t, n) {
            return H.handleAsync(async () => {
                N[t >>> 3] = 0, m[n >>> 2] = 0;
                try {
                    const a = C(e);
                    let i;
                    try {
                        i = await globalThis.rbxOpfsDir(!1, a)
                    } catch {
                        return 0
                    }
                    const o = [];
                    let s = 0,
                        c = 0;
                    for await (const [h, w] of i.entries()) if (w.kind === "file") {
                        const S = await w.getFile();
                        if (S.size === 0) continue;
                        s += S.size, c++, r && o.push(a + "/" + h)
                    }
                    if (N[t >>> 3] = s, m[n >>> 2] = c, o.length === 0) return 0;
                    const u = o.join(`
`),
                        d = re(u) + 1,
                        _ = J(d);
                    if (_ === 0) return m[n >>> 2] = -1, 0;
                    try {
                        U(u, _, d)
                    } catch {
                        return q(_), m[n >>> 2] = -1, 0
                    }
                    return _
                } catch (a) {
                    return console.error("rbx_opfs_category_list failed:", a), N[t >>> 3] = 0, m[n >>> 2] = -1, 0
                }
            })
        }
        fi.sig = "iiiii";

        function di(e, r, t) {
            return H.handleAsync(async () => {
                try {
                    if (t <= 0) return 0;
                    const n = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(n, -1, s => {
                            const c = Math.min(s.getSize(), t);
                            return c == 0 ? 0 : s.read(W.subarray(r >>> 0, r + c >>> 0), {
                                at: 0
                            })
                        });
                        if (o !== null) return o
                    }
                    const a = await globalThis.rbxOpfsWithHandle(n, !1, !0, (o, s) => {
                        const c = Math.min(s.size, t);
                        return c == 0 ? null : s.slice(0, c).arrayBuffer()
                    });
                    if (a === null) return 0;
                    const i = new Uint8Array(a, 0, Math.min(a.byteLength, t));
                    return W.set(i, r >>> 0), i.length
                } catch {
                    return -1
                }
            })
        }
        di.sig = "iiii";

        function _i() {
            return H.handleAsync(async () => {
                try {
                    const e = await navigator.storage.getDirectory();
                    try {
                        for (const [r, t] of await globalThis.rbxOpfsCategoryDirs(e)) await e.removeEntry(globalThis.rbxOpfsDirPrefix + r, {
                            recursive: !0
                        })
                    } catch {}
                    return globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.clear(), 1
                } catch (e) {
                    return console.error("rbx_opfs_clear failed:", e), 0
                }
            })
        }
        _i.sig = "i";

        function mi(e, r, t, n, a) {
            return H.handleAsync(async () => {
                try {
                    const i = Math.min(a, t);
                    if (i <= 0) return 0;
                    const o = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const u = await globalThis.rbxOpfsSyncRead(o, -1, d => {
                            const _ = d.getSize();
                            if (n >= _) return 0;
                            const h = Math.min(n + i, _) - n;
                            return d.read(W.subarray(r >>> 0, r + h >>> 0), {
                                at: n
                            })
                        });
                        if (u !== null) return u
                    }
                    const s = await globalThis.rbxOpfsWithHandle(o, !1, !0, (u, d) => {
                        if (n >= d.size) return null;
                        const _ = Math.min(n + i, d.size);
                        return d.slice(n, _).arrayBuffer()
                    });
                    if (s === null) return 0;
                    const c = new Uint8Array(s, 0, Math.min(s.byteLength, i));
                    return W.set(c, r >>> 0), c.length
                } catch {
                    return -1
                }
            })
        }
        mi.sig = "iiiiii";

        function pi(e, r) {
            return H.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const t = await navigator.storage.getDirectory(),
                        n = [];
                    let a = 0;
                    for (const [c, u] of await globalThis.rbxOpfsCategoryDirs(t))
                        for await (const [d, _] of u.entries()) if (_.kind === "file") {
                            const h = await _.getFile();
                            if (h.size === 0) continue;
                            a += h.size, n.push(h.size + "	" + c + "/" + d)
                        } if (n.length === 0) return 0;
                    const i = n.join(`
`),
                        o = re(i) + 1,
                        s = J(o);
                    if (s === 0) return 0;
                    try {
                        U(i, s, o)
                    } catch {
                        return q(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = n.length, s
                } catch (t) {
                    return console.error("rbx_opfs_list_sized failed:", t), 0
                }
            })
        }
        pi.sig = "iii";

        function gi(e) {
            return H.handleAsync(async () => {
                try {
                    const r = C(e);
                    return await globalThis.rbxOpfsWithHandle(r, !1, !0, (n, a) => a.size) | 0
                } catch {
                    return 0
                }
            })
        }
        gi.sig = "ii";

        function vi(e) {
            return H.handleAsync(async () => {
                try {
                    const r = C(e);
                    if (r.length === 0) return 0;
                    const t = await navigator.storage.getDirectory(),
                        n = new Map;
                    let a = 0;
                    for (const i of r.split(`
`))
                        if (i.length !== 0) try {
                            const [o, s] = globalThis.rbxOpfsSplit(i);
                            let c = n.get(o);
                            c || (c = await globalThis.rbxOpfsDir(!1, o), n.set(o, c)), await c.removeEntry(s), globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(i), a++
                        } catch {}
                    return a
                } catch (r) {
                    return console.error("rbx_opfs_remove_batch failed:", r), 0
                }
            })
        }
        vi.sig = "ii";

        function bi(e) {
            const r = globalThis.syncFileHandleCache;
            if (!r) return;
            const t = C(e),
                n = r.get(t);
            if (n && --n.ref <= 0) {
                if (n.acc) try {
                    n.acc.close()
                } catch {}
                r.delete(t)
            }
        }
        bi.sig = "vi";

        function hi(e, r) {
            return H.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const t = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(t, 0, s => {
                            const c = s.getSize();
                            if (c === 0) return 0;
                            const u = J(c);
                            if (u === 0) return 0;
                            let d = -1;
                            try {
                                d = s.read(W.subarray(u >>> 0, u + c >>> 0), {
                                    at: 0
                                })
                            } finally {
                                d !== c && q(u)
                            }
                            return d !== c ? null : (m[r >>> 2] = c, u)
                        });
                        if (o !== null) return o
                    }
                    const n = await globalThis.rbxOpfsWithHandle(t, !1, !0, (o, s) => s.arrayBuffer()),
                        a = n.byteLength;
                    if (a === 0) return 0;
                    const i = J(a);
                    if (i === 0) return 0;
                    try {
                        W.set(new Uint8Array(n), i >>> 0)
                    } catch {
                        return q(i), 0
                    }
                    return m[r >>> 2] = a, i
                } catch {
                    return 0
                }
            })
        }
        hi.sig = "iii";

        function yi(e, r, t, n) {
            const a = globalThis.syncFileHandleCache;
            if (!a) return -1;
            const i = C(e),
                o = a.get(i);
            if (!o || !o.acc) return -1;
            try {
                const s = o.acc.getSize();
                return t >= s ? 0 : o.acc.read(W.subarray(r >>> 0, r + n >>> 0), {
                    at: t
                })
            } catch {
                try {
                    o.acc.close()
                } catch {}
                return o.acc = null, -1
            }
        }
        yi.sig = "iiiii";

        function xi(e, r) {
            return H.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const t = await navigator.storage.getDirectory(),
                        n = [];
                    let a = 0;
                    for (const [c, u] of await globalThis.rbxOpfsCategoryDirs(t))
                        for await (const [d, _] of u.entries()) if (_.kind === "file") {
                            const h = await _.getFile();
                            if (h.size === 0) continue;
                            a += h.size, n.push(c + "/" + d)
                        } if (n.length === 0) return 0;
                    const i = n.join(`
`),
                        o = re(i) + 1,
                        s = J(o);
                    if (s === 0) return 0;
                    try {
                        U(i, s, o)
                    } catch {
                        return q(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = n.length, s
                } catch (t) {
                    return console.error("rbx_opfs_list failed:", t), 0
                }
            })
        }
        xi.sig = "iii";

        function wi(e, r, t) {
            globalThis.rbxOpfsWithHandle || (e >= 0 && !globalThis.asyncFileHandleCache && (globalThis.asyncFileHandleCache = new Map), globalThis.rbxOpfsDirPrefix = "rbx-storage-", globalThis.rbxOpfsDir = async function(n, a) {
                return await (await navigator.storage.getDirectory()).getDirectoryHandle(globalThis.rbxOpfsDirPrefix + a, {
                    create: n
                })
            }, globalThis.rbxOpfsCategoryDirs = async function(n) {
                const a = globalThis.rbxOpfsDirPrefix,
                    i = [];
                for await (const [o, s] of n.entries()) s.kind === "directory" && o.startsWith(a) && i.push([o.slice(a.length), s]);
                return i
            }, globalThis.rbxOpfsSplit = function(n) {
                const a = n.indexOf("/");
                return [n.slice(0, a), n.slice(a + 1)]
            }, globalThis.rbxOpfsWithHandle = async function(n, a, i, o) {
                let s = globalThis.asyncFileHandleCache ? globalThis.asyncFileHandleCache.get(n) : void 0,
                    c;
                if (s) try {
                    c = await s.getFile()
                } catch {
                    globalThis.asyncFileHandleCache.delete(n), s = void 0
                }
                if (!s) {
                    const [u, d] = globalThis.rbxOpfsSplit(n), _ = await globalThis.rbxOpfsDir(a, u);
                    let h = !1;
                    if (a) try {
                        await _.getFileHandle(d, {
                            create: !1
                        })
                    } catch {
                        h = !0
                    }
                    s = await _.getFileHandle(d, {
                        create: a
                    }), c = i ? await s.getFile() : void 0;
                    let w;
                    try {
                        w = await o(s, c)
                    } catch (S) {
                        if (h) try {
                            await _.removeEntry(d)
                        } catch {}
                        throw S
                    }
                    if (globalThis.asyncFileHandleCache) {
                        if (e > 0 && globalThis.asyncFileHandleCache.size >= e) {
                            const S = globalThis.asyncFileHandleCache.keys();
                            for (; globalThis.asyncFileHandleCache.size > e * r / 100;) globalThis.asyncFileHandleCache.delete(S.next().value)
                        }
                        globalThis.asyncFileHandleCache.set(n, s)
                    }
                    return w
                }
                return await o(s, c)
            }, t && typeof FileSystemSyncAccessHandle < "u" && (globalThis.rbxOpfsSyncRead = async function(n, a, i) {
                let o;
                try {
                    const [s, c] = globalThis.rbxOpfsSplit(n);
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
        wi.sig = "viii";

        function Ci(e) {
            return H.handleAsync(async () => {
                try {
                    const r = C(e),
                        [t, n] = globalThis.rbxOpfsSplit(r);
                    return (await (await (await globalThis.rbxOpfsDir(!1, t)).getFileHandle(n, {
                        create: !1
                    })).getFile()).size > 0 ? 1 : 0
                } catch {
                    return 0
                }
            })
        }
        Ci.sig = "ii";

        function Si(e) {
            return H.handleAsync(async () => {
                try {
                    const r = C(e),
                        [t, n] = globalThis.rbxOpfsSplit(r);
                    return await (await globalThis.rbxOpfsDir(!1, t)).removeEntry(n), globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(r), 1
                } catch {
                    return 0
                }
            })
        }
        Si.sig = "ii";

        function ki(e, r, t) {
            return H.handleAsync(async () => {
                try {
                    if (t <= 0 || r === 0) return 0;
                    const n = C(e),
                        a = W.slice(r, r + t);
                    return await globalThis.rbxOpfsWithHandle(n, !0, !1, async i => {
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
                } catch (n) {
                    return console.error("rbx_opfs_set failed:", n), n && n.name === "NoModificationAllowedError" ? -1 : 0
                }
            })
        }
        ki.sig = "iiii";

        function Ti(e) {
            q(e)
        }
        Ti.sig = "vi";

        function Ai(e, r, t) {
            const n = l.rbxKeyboardLayout.get(C(e)) || "",
                a = n.toLocaleUpperCase();
            U(a.length === n.length ? a : n, r, t)
        }
        Ai.sig = "viii";

        function Bi() {
            const e = l.rbxKeyboardLayout;
            return e === void 0 ? 0 : e === null ? -1 : 1
        }
        Bi.sig = "i";

        function Ei() {
            const e = typeof navigator < "u" ? navigator.keyboard : void 0;
            if (!e || typeof e.getLayoutMap != "function") {
                l.rbxKeyboardLayout = null;
                return
            }
            l.rbxKeyboardLayout = void 0;
            try {
                e.getLayoutMap().then(function(r) {
                    l.rbxKeyboardLayout = r
                }, function() {
                    l.rbxKeyboardLayout = null
                })
            } catch {
                l.rbxKeyboardLayout = null
            }
        }
        Ei.sig = "v";

        function Fi(e) {
            const r = l.rbxWebCodecs.frames,
                t = r.get(e);
            t && (r.delete(e), t.close())
        }
        Fi.sig = "vi";

        function Ii(e) {
            const r = l.rbxWebCodecs.codecs,
                t = r.get(e);
            r.delete(e);
            for (const n of t.outputs) n && n.close();
            t.codec.state !== "closed" && t.codec.close()
        }
        Ii.sig = "vi";

        function Di(e, r) {
            const t = l.rbxWebCodecs.codecs,
                n = t.get(e);
            t.delete(e);
            const a = i => Atomics.store(m, r >>> 2, i);
            if (!n.codecClass) {
                a(-1);
                return
            }
            try {
                n.codecClass.isConfigSupported(n.config).then(i => a(i.supported ? 1 : -1), () => a(-1))
            } catch {
                a(-1)
            }
        }
        Di.sig = "vii";

        function Oi() {
            const e = l.rbxWebCodecs || (l.rbxWebCodecs = {
                lastId: 0,
                codecs: new Map,
                frames: new Map,
                allocId(t) {
                    do this.lastId = this.lastId >= 4294967295 ? 1 : this.lastId + 1; while (t.has(this.lastId));
                    return this.lastId
                }
            });
            l.rbxWebCodecsGetFrame || (l.rbxWebCodecsGetFrame = t => e.frames.get(t) || null);
            const r = e.allocId(e.codecs);
            return e.codecs.set(r, {
                codecClass: null,
                config: null,
                codec: null,
                outputs: [],
                discard: new Set,
                epoch: 0,
                error: !1
            }), r
        }
        Oi.sig = "i";

        function Mi(e) {
            const r = l.rbxWebCodecs.codecs,
                t = r.get(e);
            if (!t.codecClass) return r.delete(e), 0;
            try {
                t.codec = new t.codecClass({
                    output: n => {
                        if (t.discard.delete(n.timestamp)) {
                            n.close();
                            return
                        }
                        t.outputs.push(n)
                    },
                    error: n => {
                        t.error = !0, console.error("[WebCodecs] codec error:", n)
                    }
                }), t.codec.configure(t.config)
            } catch (n) {
                return console.error("[WebCodecs] configure failed:", n), t.codec && t.codec.state !== "closed" && t.codec.close(), r.delete(e), 0
            }
            return e
        }
        Mi.sig = "ii";

        function Ri(e) {
            const r = l.rbxWebCodecs.codecs.get(e);
            if (r.error) return;
            const t = r.epoch;
            r.codec.flush().then(() => {
                r.epoch === t && r.outputs.push(null)
            }, () => {})
        }
        Ri.sig = "vi";

        function Wi(e) {
            const r = l.rbxWebCodecs.codecs.get(e);
            r.epoch++, r.discard.clear();
            for (const t of r.outputs) t && t.close();
            if (r.outputs.length = 0, !r.error) try {
                r.codec.reset(), r.codec.configure(r.config)
            } catch (t) {
                r.error = !0, console.error("[WebCodecs] reset failed:", t)
            }
        }
        Wi.sig = "vi";

        function Li(e, r) {
            const t = l.rbxWebCodecs.codecs.get(e);
            return p[r >>> 2 >>> 0] = t.codec.decodeQueueSize + t.outputs.length, t.error
        }
        Li.sig = "iii";

        function ji(e, r, t, n, a, i) {
            const o = {
                codec: C(r, t),
                optimizeForLatency: !0,
                hardwareAcceleration: C(i)
            };
            n > 0 && a > 0 && (o.codedWidth = n, o.codedHeight = a);
            const s = l.rbxWebCodecs.codecs.get(e);
            s.codecClass = typeof VideoDecoder == "function" ? VideoDecoder : null, s.config = o
        }
        ji.sig = "viiiiii";

        function Pi(e, r, t, n, a, i, o, s) {
            const c = l.rbxWebCodecs.codecs.get(e);
            if (c.error) return;
            const u = new Uint8Array(t + a);
            u.set(W.subarray(r >>> 0 >>> 0, (r >>> 0) + t >>> 0)), u.set(W.subarray(n >>> 0 >>> 0, (n >>> 0) + a >>> 0), t), s && c.discard.add(i);
            try {
                c.codec.decode(new EncodedVideoChunk({
                    type: o ? "key" : "delta",
                    timestamp: i,
                    data: u,
                    transfer: [u.buffer]
                }))
            } catch (d) {
                c.error = !0, console.error("[WebCodecs] decode failed:", d)
            }
        }
        Pi.sig = "viiiiidii";

        function Gi(e, r, t, n, a) {
            const i = l.rbxWebCodecs,
                o = i.codecs.get(e);
            if (o.outputs.length === 0) return 0;
            const s = o.outputs.shift();
            if (s === null) return 2;
            const c = i.allocId(i.frames);
            return i.frames.set(c, s), p[r >>> 2 >>> 0] = c, N[t >>> 3 >>> 0] = s.timestamp, m[n >>> 2 >>> 0] = s.displayWidth, m[a >>> 2 >>> 0] = s.displayHeight, 1
        }
        Gi.sig = "iiiiii";

        function Ui(e, r) {
            const t = l.__rbxWasmRna,
                n = Number(e) >>> 0,
                a = t && t.findConn(e),
                i = a && a.streams.get(r);
            i && (i.writeClosed = !0, i.writeChain = (i.writeChain || Promise.resolve()).catch(() => {}).then(async () => {
                try {
                    const o = await i.ready;
                    (!a.fixConnOwnership || o && a.isActive()) && await o.close()
                } catch (o) {
                    console.error("[WASM-RNA] JS stream writer close failed id=" + n + " streamId=" + r + " error=" + (o && o.name) + ":" + (o && o.message))
                }
            }))
        }
        Ui.sig = "vii";

        function Vi(e, r) {
            const t = l.__rbxWasmRna,
                n = t && t.findConn(e),
                a = n && n.streams.get(r);
            if (a && (a.cancelled = !0, a.paused = !0, a.pendingChunk = null, a.pendingChunkOffset = 0), a && a.reader && a.reader.cancel) try {
                a.reader.cancel()
            } catch {} else if (a && a.readable && a.readable.cancel) try {
                a.readable.cancel()
            } catch {}
        }
        Vi.sig = "vii";

        function Ni() {
            return typeof WebTransport < "u"
        }
        Ni.sig = "i";

        function Ji(e, r) {
            const t = l.__rbxWasmRna,
                n = Number(e) >>> 0,
                a = t && t.findConn(e);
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
                !a.isActive() || i.writeClosed || (i.writeClosed = !0, console.error("[WASM-RNA] JS send stream failed id=" + n + " streamId=" + r + " error=" + String(s)), t.queueDeferredCallback({
                    kind: "streamWriteError",
                    id: n,
                    streamId: r
                }))
            }, i.ready = Promise.resolve().then(() => !a.isActive() || i.writeClosed ? null : a.transport.createUnidirectionalStream()).then(o).catch(s => (i.failWrite(s), null))) : (i.ready = a.transport.createUnidirectionalStream().then(o), i.ready.catch(() => {})), a.streams.set(r, i)
        }
        Ji.sig = "vii";

        function Hi(e) {
            const r = l.__rbxWasmRna,
                t = Number(e) >>> 0,
                n = r && r.findConn(e);
            if (n) {
                n.reportHandshake && n.reportHandshake(!1, !1), n.closed = !0;
                try {
                    n.transport && n.transport.close({
                        closeCode: 0,
                        reason: ""
                    })
                } catch {}
                r.conns.delete(t)
            }
            Promise.resolve().then(() => {
                r && r.queueDeferredCallback && r.queueDeferredCallback({
                    kind: "closeComplete",
                    id: t
                })
            })
        }
        Hi.sig = "vi";

        function zi(e, r, t, n, a, i, o, s, c, u, d, _, h, w) {
            const S = C(r),
                E = [];
            for (let T = 0; T < n; ++T) E.push(C(p[(t >> 2) + T >>> 0]));
            const b = l.__rbxWasmRna || (l.__rbxWasmRna = {
                conns: new Map
            });
            b.findConn || (b.findConn = function(T) {
                return b.conns.get(Number(T) >>> 0)
            }), b.pendingCallbacks = b.pendingCallbacks || [];
            const D = Number(e) >>> 0;

            function A(T) {
                return {
                    name: T && T.name,
                    message: T && T.message,
                    source: T && T.source,
                    streamErrorCode: T && T.streamErrorCode,
                    stack: T && T.stack,
                    value: String(T)
                }
            }

            function O(T) {
                const y = A(T);
                return "name=" + y.name + " message=" + y.message + " source=" + y.source + " streamErrorCode=" + y.streamErrorCode + " value=" + y.value + " stack=" + y.stack
            }

            function z(T) {
                if (!u) return 0;
                const y = T && T.streamErrorCode;
                return Number.isInteger(y) && y > 0 && y <= 4294967295 ? y : 0
            }
            if (b.queueDeferredCallback || (b.queueDeferredCallback = function(T) {
                    b.pendingCallbacks.push(T), b.schedulePendingCallbackDrain()
                }), b.drainPendingCallbacks || (b.drainPendingCallbacks = async function() {
                    if (b.drainingPendingCallbacks || !b.pendingCallbacks || b.pendingCallbacks.length === 0) return;
                    b.drainingPendingCallbacks = !0;
                    const T = b.pendingCallbacks;
                    b.pendingCallbacks = [];
                    async function y(x, j) {
                        const Y = l[x];
                        return typeof Y == "function" ? (await Y.apply(null, j), !0) : !1
                    }
                    try {
                        for (const x of T) try {
                            switch (x.kind) {
                                case "handshake":
                                    await y("rbx_wasm_rna_on_handshake", [x.id, x.isCompleted, x.hasError, x.errorName, x.errorSource, x.streamErrorCode, x.closeCode]);
                                    break;
                                case "connectSuccess":
                                    await y("rbx_wasm_rna_on_connect_success", [x.id, x.maxDatagramSize]);
                                    break;
                                case "connectError":
                                    await y("rbx_wasm_rna_on_connect_error", [x.id]);
                                    break;
                                case "closeComplete":
                                    await y("rbx_wasm_rna_on_close_complete", [x.id]);
                                    break;
                                case "connectionClosed":
                                    await y("rbx_wasm_rna_on_connection_closed", [x.id, x.closeCode, x.serializedReasonClass, x.hasSerializedStateReason]);
                                    break;
                                case "streamAccepted":
                                    await y("rbx_wasm_rna_on_stream_accepted", [x.id, x.streamId]);
                                    break;
                                case "receiveRingSlot":
                                    await y("rbx_wasm_rna_on_receive_ring_slot", [x.id, x.receiveKind, x.streamId, x.slotIndex, x.dataLen]);
                                    break;
                                case "streamFin":
                                    await y("rbx_wasm_rna_on_stream_fin", [x.id, x.streamId]);
                                    break;
                                case "streamError":
                                    await y("rbx_wasm_rna_on_stream_error", [x.id, x.streamId, x.streamErrorCode || 0]);
                                    break;
                                case "streamWriteSuccess":
                                    await y("rbx_wasm_rna_on_stream_write_success", [x.id, x.streamId, x.bytesWritten]);
                                    break;
                                case "streamWriteError":
                                    await y("rbx_wasm_rna_on_stream_write_error", [x.id, x.streamId]);
                                    break;
                                case "datagramAcked":
                                    await y("rbx_wasm_rna_on_datagram_acked", [x.id, x.datagramHi, x.datagramLo]);
                                    break;
                                case "datagramLost":
                                    await y("rbx_wasm_rna_on_datagram_lost", [x.id, x.datagramHi, x.datagramLo]);
                                    break;
                                case "connectionStats":
                                    await y("rbx_wasm_rna_on_connection_stats", [x.id].concat(x.values));
                                    break;
                                default:
                                    console.error("[WASM-RNA] JS unknown deferred callback kind=" + x.kind);
                                    break
                            }
                        } catch (j) {
                            if (console.error("[WASM-RNA] JS deferred callback failed kind=" + x.kind + " error=" + O(j)), x.kind === "receiveRingSlot" && x.receiveKind === 0) try {
                                await y("rbx_wasm_rna_on_stream_error", [x.id, x.streamId, 0])
                            } catch (Y) {
                                console.error("[WASM-RNA] JS deferred stream error callback failed error=" + O(Y))
                            }
                        }
                    } finally {
                        b.drainingPendingCallbacks = !1, b.pendingCallbacks.length !== 0 && b.schedulePendingCallbackDrain()
                    }
                }), !b.schedulePendingCallbackDrain) {
                const T = new MessageChannel;
                b.callbackDrainChannel = T, b.callbackDrainScheduled = !1, b.schedulePendingCallbackDrain = function() {
                    b.callbackDrainScheduled || (b.callbackDrainScheduled = !0, T.port2.postMessage(0))
                }, T.port1.onmessage = async function() {
                    b.callbackDrainScheduled = !1;
                    try {
                        await b.drainPendingCallbacks()
                    } catch (y) {
                        console.error("[WASM-RNA] JS callback drain failed error=" + O(y))
                    }
                }
            }

            function G(T) {
                b.queueDeferredCallback(T)
            }

            function M(T) {
                const y = atob(T),
                    x = new Uint8Array(y.length);
                for (let j = 0; j < y.length; ++j) x[j] = y.charCodeAt(j);
                return x
            }

            function mr(T) {
                if (typeof T != "string") return null;
                if (T.startsWith("RBX1:")) return T.length === 13 && /^RBX1:[0-9a-f]{8}$/.test(T) ? parseInt(T.slice(5), 16) : 0;
                const y = new TextEncoder().encode(T);
                if (y.byteLength < 8) return null;
                for (let x = 0; x < 4; ++x)
                    if (y[x] > 127) return 0;
                return y[0] * 16777216 + (y[1] << 16) + (y[2] << 8) + y[3] >>> 0
            }
            if (typeof WebTransport > "u") {
                console.error("[WASM-RNA] JS WebTransport is unavailable"), G({
                    kind: "connectError",
                    id: D
                });
                return
            }
            const B = {
                transport: null,
                streams: new Map,
                datagramWriter: null,
                nextIncomingStreamId: 3,
                closed: !1,
                fixConnOwnership: !!d,
                receiveDataPtr: Number(a),
                receiveHeadPtr: Number(i),
                receiveTailPtr: Number(o),
                receiveSlotSize: Number(s),
                receiveSlotCount: Number(c),
                droppedDatagrams: 0
            };
            _ && (B.datagramWritableCompatEnabled = !0), b.conns.set(D, B), B.isCurrentConnection = () => b.conns.get(D) === B, B.isActive = () => !B.closed && (!B.fixConnOwnership || B.isCurrentConnection());
            const qe = 0,
                ct = 1;
            B.tryWriteReceiveRingSlot = function(T, y, x, j) {
                if (B.fixConnOwnership && !B.isActive()) return 0;
                const Y = B.receiveHeadPtr >>> 2,
                    V = B.receiveTailPtr >>> 2,
                    ue = Atomics.load(l.HEAP32, Y) >>> 0,
                    gr = Atomics.load(l.HEAP32, V) >>> 0;
                if (ue - gr >>> 0 >= B.receiveSlotCount) return 0;
                const xe = Math.min(x.byteLength - j, B.receiveSlotSize),
                    Go = ue % B.receiveSlotCount,
                    up = B.receiveDataPtr + Go * B.receiveSlotSize;
                return l.HEAPU8.set(x.subarray(j, j + xe), up), Atomics.store(l.HEAP32, Y, ue + 1 | 0), G({
                    kind: "receiveRingSlot",
                    id: D,
                    receiveKind: T,
                    streamId: y,
                    slotIndex: Go,
                    dataLen: xe
                }), xe
            };
            async function lt() {
                try {
                    const T = B.transport.incomingUnidirectionalStreams.getReader();
                    for (;;) {
                        const y = await T.read();
                        if (y.done || !B.isActive()) return;
                        const x = B.nextIncomingStreamId;
                        B.nextIncomingStreamId += 4;
                        const j = y.value;
                        B.streams.set(x, {
                            readable: j,
                            reader: null,
                            readLoopActive: !1,
                            paused: !0,
                            cancelled: !1,
                            pendingChunk: null,
                            pendingChunkOffset: 0,
                            awaitingReceiveConsumption: !1
                        }), G({
                            kind: "streamAccepted",
                            id: D,
                            streamId: x
                        })
                    }
                } catch (T) {
                    if (B.isActive()) {
                        if (console.error("[WASM-RNA] JS incoming stream reader failed", {
                                id: D,
                                error: A(T)
                            }), u && T && T.source === "session") return;
                        B.closed = !0;
                        try {
                            B.transport && B.transport.close({
                                closeCode: 0,
                                reason: "incoming stream reader failed"
                            })
                        } catch {}
                        b.conns.delete(D), G({
                            kind: "connectError",
                            id: D
                        })
                    }
                }
            }

            function le(T, y) {
                if (!(!y || !y.readable || !B.isActive() || y.cancelled || y.paused || y.readLoopActive || y.awaitingReceiveConsumption)) {
                    if (y.pendingChunk) {
                        const x = B.tryWriteReceiveRingSlot(qe, T, y.pendingChunk, y.pendingChunkOffset);
                        if (x === 0) return;
                        y.pendingChunkOffset += x, y.awaitingReceiveConsumption = !0;
                        return
                    }
                    ut(T, y)
                }
            }
            async function ut(T, y) {
                if (!(y.readLoopActive || y.awaitingReceiveConsumption || y.pendingChunk || !B.isActive() || y.cancelled || y.paused)) {
                    y.readLoopActive = !0, y.reader || (y.reader = y.readable.getReader());
                    try {
                        const x = await y.reader.read();
                        if (y.readLoopActive = !1, !B.isActive() || y.cancelled) return;
                        if (x.done) {
                            G({
                                kind: "streamFin",
                                id: D,
                                streamId: T
                            });
                            return
                        }
                        y.pendingChunk = x.value instanceof Uint8Array ? x.value : new Uint8Array(x.value), y.pendingChunkOffset = 0, y.pendingChunk.byteLength === 0 && (y.pendingChunk = null), le(T, y)
                    } catch (x) {
                        if (y.readLoopActive = !1, B.isActive() && !y.cancelled) {
                            if (console.error("[WASM-RNA] JS stream read failed id=" + D + " streamId=" + T + " error=" + O(x)), u && x && x.source === "session") return;
                            G({
                                kind: "streamError",
                                id: D,
                                streamId: T,
                                streamErrorCode: z(x)
                            })
                        }
                    }
                }
            }
            B.onReceiveRingConsumed = function(T, y) {
                if (T === qe) {
                    const x = B.streams.get(y);
                    x && x.readable && (x.awaitingReceiveConsumption = !1, x.pendingChunk && x.pendingChunkOffset >= x.pendingChunk.byteLength && (x.pendingChunk = null, x.pendingChunkOffset = 0), le(y, x))
                }
                for (const [x, j] of B.streams) j && j.readable && j.pendingChunk && !j.awaitingReceiveConsumption && le(x, j)
            }, B.resumeStreamRead = function(T) {
                const y = B.streams.get(T);
                !y || !y.readable || !B.isActive() || y.cancelled || (y.paused = !1, le(T, y))
            };
            async function pr() {
                if (!B.transport.datagrams || !B.transport.datagrams.readable) return;
                const T = B.transport.datagrams.readable.getReader();
                try {
                    for (;;) {
                        const y = await T.read();
                        if (y.done || !B.isActive()) return;
                        const x = y.value instanceof Uint8Array ? y.value : new Uint8Array(y.value);
                        (x.byteLength > B.receiveSlotSize || B.tryWriteReceiveRingSlot(ct, 0, x, 0) === 0) && ++B.droppedDatagrams
                    }
                } catch (y) {
                    B.isActive() && console.error("[WASM-RNA] JS datagram reader stopped id=" + D + " error=" + O(y))
                }
            }

            function X(T) {
                if (typeof T.getStats != "function") return;

                function y(V) {
                    return typeof V == "bigint" && (V = Number(V)), typeof V == "number" && Number.isFinite(V) && V >= 0 ? V : -1
                }
                let x = !1,
                    j = null;

                function Y() {
                    if (!B.isActive()) {
                        clearInterval(j);
                        return
                    }
                    x || (x = !0, T.getStats().then(V => {
                        if (x = !1, !V || !B.isActive()) return;
                        const ue = V.datagrams || {};
                        G({
                            kind: "connectionStats",
                            id: D,
                            values: [y(V.smoothedRtt), y(V.minRtt), y(V.rttVariation), y(V.estimatedSendRate), y(V.packetsSent), y(V.bytesSent), y(V.bytesSentOverhead), y(V.packetsReceived), y(V.bytesReceived), y(V.packetsLost), y(V.bytesLost), B.droppedDatagrams, y(ue.droppedIncoming), y(ue.expiredIncoming), y(ue.expiredOutgoing), y(ue.lostOutgoing)]
                        })
                    }, () => {
                        x = !1
                    }))
                }
                j = setInterval(Y, w), Y()
            }
            h && (B.reportHandshake = function(y, x, j, Y = -1) {
                B.reportHandshake = null;
                let V = "",
                    ue = "",
                    gr = -1;
                try {
                    V = j && typeof j.name == "string" ? j.name.slice(0, 64) : "", ue = j && typeof j.source == "string" ? j.source.slice(0, 64) : "";
                    const xe = j && j.streamErrorCode;
                    Number.isInteger(xe) && xe >= 0 && xe <= 4294967295 && (gr = xe)
                } catch {}
                G({
                    kind: "handshake",
                    id: D,
                    isCompleted: y,
                    hasError: x,
                    errorName: V,
                    errorSource: ue,
                    streamErrorCode: gr,
                    closeCode: Y
                })
            });
            try {
                const T = E.length > 0 ? {
                        serverCertificateHashes: E.map(x => ({
                            algorithm: "sha-256",
                            value: M(x)
                        }))
                    } : void 0,
                    y = T ? new WebTransport(S, T) : new WebTransport(S);
                B.transport = y, y.ready.then(() => {
                    if (!B.isActive()) return;
                    let x = 0;
                    y.datagrams && typeof y.datagrams.maxDatagramSize == "number" && (x = y.datagrams.maxDatagramSize), B.reportHandshake && B.reportHandshake(!0, !1), G({
                        kind: "connectSuccess",
                        id: D,
                        maxDatagramSize: x >>> 0
                    }), lt(), pr(), w !== 0 && X(y)
                }, x => {
                    B.isActive() && (B.reportHandshake && B.reportHandshake(!1, !0, x), console.error("[WASM-RNA] JS WebTransport ready rejected", {
                        id: D,
                        error: A(x)
                    }), B.closed = !0, G({
                        kind: "connectError",
                        id: D
                    }))
                }), y.closed.then(x => {
                    if (!(B.fixConnOwnership && !B.isCurrentConnection())) {
                        if (!B.closed) {
                            B.closed = !0;
                            const j = x && typeof x.closeCode == "number" ? x.closeCode >>> 0 : 0;
                            if (B.reportHandshake) {
                                const V = x && typeof x.closeCode == "number" ? x.closeCode : -1;
                                B.reportHandshake(!1, !0, void 0, V)
                            }
                            const Y = mr(x && x.reason);
                            G({
                                kind: "connectionClosed",
                                id: D,
                                closeCode: j,
                                serializedReasonClass: Y === null ? 0 : Y,
                                hasSerializedStateReason: Y !== null
                            })
                        }
                        b.conns.delete(D)
                    }
                }).catch(x => {
                    B.fixConnOwnership && !B.isCurrentConnection() || (console.error("[WASM-RNA] JS WebTransport closed rejected id=" + D + " error=" + O(x)), B.closed || (B.reportHandshake && B.reportHandshake(!1, !0, x), B.closed = !0, G({
                        kind: "connectError",
                        id: D
                    })), b.conns.delete(D))
                })
            } catch (T) {
                console.error("[WASM-RNA] JS WebTransport constructor threw", {
                    id: D,
                    url: S,
                    error: A(T)
                }), B.reportHandshake && B.reportHandshake(!1, !0, T), b.conns.delete(D), G({
                    kind: "connectError",
                    id: D
                })
            }
        }
        zi.sig = "viiiiiiiiiiiiii";

        function $i(e, r) {
            const t = l.__rbxWasmRna,
                n = t && t.findConn(e),
                a = n && n.streams.get(r);
            a && (a.paused = !0)
        }
        $i.sig = "vii";

        function qi(e, r, t) {
            const n = l.__rbxWasmRna,
                a = n && n.findConn(e);
            a && a.onReceiveRingConsumed && !a.closed && a.onReceiveRingConsumed(r, t)
        }
        qi.sig = "viii";

        function Xi(e, r) {
            const t = l.__rbxWasmRna,
                n = t && t.findConn(e);
            n && n.resumeStreamRead && n.resumeStreamRead(r)
        }
        Xi.sig = "vii";

        function Ki(e) {
            const r = l.__rbxWasmRna,
                t = r && r.findConn(e);
            if (t) {
                t.reportHandshake && t.reportHandshake(!1, !1);
                try {
                    t.closed = !0, t.transport && t.transport.close({
                        closeCode: 0,
                        reason: ""
                    })
                } catch {}
            }
        }
        Ki.sig = "vi";

        function Yi(e, r, t, n, a) {
            const i = l.__rbxWasmRna,
                o = Number(e) >>> 0,
                s = i && i.findConn(e);

            function c(d) {
                i && i.queueDeferredCallback && (!s || !s.fixConnOwnership || s.isActive()) && i.queueDeferredCallback({
                    kind: d,
                    id: o,
                    datagramHi: n,
                    datagramLo: a
                })
            }
            if (!s || !s.transport || !s.transport.datagrams || s.closed) {
                c("datagramLost");
                return
            }
            if (s.datagramWritableCompatEnabled && !s.datagramWriter) try {
                const d = s.transport.datagrams;
                typeof d.createWritable == "function" && (s.datagramWriter = d.createWritable().getWriter())
            } catch {}
            s.datagramWriter || (s.datagramWriter = s.transport.datagrams.writable.getWriter());
            const u = new Uint8Array(t);
            u.set(l.HEAPU8.subarray(r, r + t)), s.datagramWriter.write(u).then(() => {
                c("datagramAcked")
            }).catch(() => {
                c("datagramLost")
            })
        }
        Yi.sig = "viiiii";

        function Qi(e, r, t, n) {
            const a = l.__rbxWasmRna,
                i = Number(e) >>> 0,
                o = a && a.findConn(e),
                s = o && o.streams.get(r);

            function c(d) {
                a && a.queueDeferredCallback && a.queueDeferredCallback(d)
            }
            if (!o || !s || !o.isActive() || o.fixConnOwnership && s.writeClosed) {
                c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                });
                return
            }
            const u = new Uint8Array(n);
            u.set(l.HEAPU8.subarray(t, t + n)), s.writeChain = s.writeChain.catch(() => {}).then(async () => {
                if (o.fixConnOwnership && (!o.isActive() || s.writeClosed)) return;
                const d = await s.ready;
                o.fixConnOwnership && (!d || !o.isActive() || s.writeClosed) || (await d.write(u), (!o.fixConnOwnership || o.isActive() && !s.writeClosed) && c({
                    kind: "streamWriteSuccess",
                    id: i,
                    streamId: r,
                    bytesWritten: n
                }))
            }).catch(d => {
                o.fixConnOwnership ? s.failWrite(d) : (console.error("[WASM-RNA] JS stream write failed id=" + i + " streamId=" + r + " len=" + n + " error=" + String(d)), c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                }))
            })
        }
        Qi.sig = "viiii";

        function Zi(e, r, t, n) {
            const a = l.rbxWebCodecsGetFrame,
                i = a && a(n);
            if (!i) return !1;
            try {
                v.texSubImage2D(e, 0, r, t, v.RGBA, v.UNSIGNED_BYTE, i)
            } catch (o) {
                return console.error("[WebGL] texSubImage2D(VideoFrame) failed:", o), !1
            }
            return !0
        }
        Zi.sig = "iiiii";

        function eo(e, r, t) {
            const n = l.rbxWebCodecsGetFrame,
                a = n && n(e);
            return a ? (p[r >>> 2 >>> 0] = a.displayWidth, p[t >>> 2 >>> 0] = a.displayHeight, !0) : !1
        }
        eo.sig = "iiii";

        function ro(e, r) {
            if (l.applyPendingResize && l.applyPendingResize()) {
                var t = l.canvas;
                return m[e >>> 2] = t.width, m[r >>> 2] = t.height, 1
            }
            return 0
        }
        ro.sig = "iii";

        function to(e, r, t, n, a, i, o) {
            const s = l.rbxWebCodecsGetFrame,
                c = s && s(t);
            if (!c) return !1;
            try {
                f.getJsObject(e).queue.copyExternalImageToTexture({
                    source: c
                }, {
                    texture: f.getJsObject(r),
                    origin: [n, a]
                }, [i, o])
            } catch (u) {
                return console.error("[WebGPU] copyExternalImageToTexture failed:", u), !1
            }
            return !0
        }
        to.sig = "iiiiiiii";

        function no(e, r, t) {
            const n = l.rbxWebCodecsGetFrame,
                a = n && n(e);
            return a ? (p[r >>> 2 >>> 0] = a.displayWidth, p[t >>> 2 >>> 0] = a.displayHeight, !0) : !1
        }
        no.sig = "iiii";

        function ao(e, r, t) {
            const n = f.getJsObject(e),
                a = f.getJsObject(r),
                i = f.getJsObject(t),
                o = l.rbxFramePacing;
            if (o) {
                n.queue.submit([i]), o.pendingPresent = function() {
                    const _ = l.canvas.getContext("webgpu"),
                        h = n.createCommandEncoder(),
                        w = _.getCurrentTexture();
                    h.copyTextureToTexture({
                        texture: a
                    }, {
                        texture: w
                    }, [Math.min(a.width, w.width), Math.min(a.height, w.height), 1]), n.queue.submit([h.finish()])
                };
                return
            }
            const s = l.canvas.getContext("webgpu"),
                c = n.createCommandEncoder(),
                u = s.getCurrentTexture();
            c.copyTextureToTexture({
                texture: a
            }, {
                texture: u
            }, [Math.min(a.width, u.width), Math.min(a.height, u.height), 1]);
            const d = c.finish();
            n.queue.submit([i]), n.queue.submit([d])
        }
        ao.sig = "viii";

        function io() {
            l.applyPendingResize && l.applyPendingResize()
        }
        io.sig = "v";

        function oo() {
            const e = Number(new URLSearchParams(globalThis.location.search).get("webgpuTimestampInterval") || 4);
            return Number.isInteger(e) && e >= 1 && e <= 120 ? e : 4
        }
        oo.sig = "i";

        function so() {
            return typeof wasmOffsetConverter < "u"
        }
        so.sig = "i";

        function co(e) {
            e < 0 ? delete Error.stackTraceLimit : Error.stackTraceLimit = e
        }
        co.sig = "vd";

        function lo() {
            const e = Error.stackTraceLimit;
            return Error.stackTraceLimit = 1 / 0, typeof e == "number" ? e : -1
        }
        lo.sig = "d";

        function uo(e) {
            const r = l.hostInfo || {};
            return Number(r[C(e)]) | 0
        }
        uo.sig = "ii";

        function fo(e, r, t) {
            const n = l.hostInfo || {};
            U(String(n[C(e)] || ""), r, t)
        }
        fo.sig = "viii";

        function _o() {
            return navigator.hardwareConcurrency || 0
        }
        _o.sig = "i";
        var mo, po, J, q, km, Tm, Am, Bm, Vr, Em, _r, dr, Fm, go, Im, he, Dm, Om, Mm, Rm, Wm, Lm, jm, Pm, Gm, Um, Vm, Nm, vo, Jm, Hm, bo, zm, $m, qm, Xm, Nr, Jr, ho, yo, Hr, Km, xo, wo, Ym, zr, $r, qr, Qm, Xr, Kr, Zm, ep, Yr, Co, So, rp, Qr, Zr, et, rt, tt, tp, ko, To, nt, at, np, it, ap, ye, ot, Ao, Bo, Eo, Fo, Io, st, Do, Oo, Mo, Ro, Wo, Lo, ip, jo, dr, _r;

        function op(e) {
            mo = e.__getTypeName, po = e._embind_initialize_bindings, dr = l._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, _r = l._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave;
            var r = t => fe ? t : (...n) => {
                dr();
                try {
                    return t(...n)
                } finally {
                    _r()
                }
            };
            J = l._malloc = r(e.malloc), q = l._free = r(e.free), km = l._rbx_fs_preload_asset = e.rbx_fs_preload_asset, Tm = l._rbx_fs_load_index = e.rbx_fs_load_index, Am = l._rbx_fs_set_base_url = e.rbx_fs_set_base_url, Bm = l._rbx_fs_add_file = e.rbx_fs_add_file, Vr = r(e.realloc), Em = l._rbx_fs_register_asset = e.rbx_fs_register_asset, _r = l._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave, dr = l._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, Fm = l._web_client_revoke_telemetry_storage = e.web_client_revoke_telemetry_storage, go = l._main = e.__main_argc_argv, Im = l._main_loop_iteration = e.main_loop_iteration, he = e.pthread_self, Dm = l._linking_on_prompt_result = e.linking_on_prompt_result, Om = l._web_client_record_browser_event = e.web_client_record_browser_event, Mm = l._webview_on_close = e.webview_on_close, Rm = l._webview_on_message = e.webview_on_message, Wm = l._update_virtual_keyboard_bounds = e.update_virtual_keyboard_bounds, Lm = l._on_return_pressed = e.on_return_pressed, jm = l._on_virtual_text_changed = e.on_virtual_text_changed, Pm = l._get_stack_ptr = e.get_stack_ptr, Gm = l._set_stack_ptr = e.set_stack_ptr, Um = l._get_stack_base = e.get_stack_base, Vm = l._get_stack_end = e.get_stack_end, Nm = l._set_stack_limits = e.set_stack_limits, vo = e.emscripten_stack_set_limits, Jm = l._fiber_entry = e.fiber_entry, Hm = l._wasmCrashCallback = e.wasmCrashCallback, bo = e.crash_reporter_prepare_js_report, zm = e.htons, $m = l._FMOD_JS_MixerFastpathFunction = e.FMOD_JS_MixerFastpathFunction, qm = l._FMOD_JS_MixerSlowpathFunction = e.FMOD_JS_MixerSlowpathFunction, Xm = l._FMOD_JS_MixFunction = e.FMOD_JS_MixFunction, Nr = e.wgpuDeviceAddRef, Jr = r(e.emwgpuCreatePipelineLayout), ho = r(e.emwgpuCreateRenderBundleEncoder), yo = r(e.emwgpuOnCompilationInfoCompleted), Hr = r(e.emwgpuCreateTextureView), Km = r(e.emwgpuOnDeviceLostCompleted), xo = r(e.emwgpuCreateDevice), wo = r(e.emwgpuCreateExternalTexture), Ym = r(e.emwgpuOnRequestAdapterCompleted), zr = r(e.emwgpuCreateBindGroupLayout), $r = r(e.emwgpuCreateSampler), qr = r(e.emwgpuCreateRenderPassEncoder), Qm = r(e.emwgpuOnUncapturedError), Xr = r(e.emwgpuCreateSurface), Kr = r(e.emwgpuCreateComputePassEncoder), Zm = r(e.emwgpuOnPopErrorScopeCompleted), ep = r(e.emwgpuOnCreateRenderPipelineCompleted), Yr = r(e.emwgpuOnMapAsyncCompleted), Co = r(e.emwgpuCreateAdapter), So = r(e.emwgpuCreateShaderModule), rp = r(e.emwgpuOnRequestDeviceCompleted), Qr = r(e.emwgpuCreateTexture), Zr = r(e.emwgpuCreateComputePipeline), et = r(e.emwgpuCreateCommandEncoder), rt = r(e.emwgpuCreateCommandBuffer), tt = r(e.emwgpuCreateQuerySet), tp = r(e.emwgpuOnWorkDoneCompleted), ko = r(e.emwgpuImportBuffer), To = r(e.emwgpuCreateRenderBundle), nt = r(e.emwgpuCreateQueue), at = r(e.emwgpuCreateRenderPipeline), np = r(e.emwgpuOnCreateComputePipelineCompleted), it = r(e.emwgpuCreateBindGroup), ap = e._emscripten_tls_init, ye = e._emscripten_run_callback_on_thread, ot = e._emscripten_thread_init, Ao = e.__set_thread_state, Bo = e._emscripten_thread_crashed, Eo = e._emscripten_run_js_on_main_thread_done, Fo = e._emscripten_run_js_on_main_thread, Io = e._emscripten_thread_free_data, st = e._emscripten_thread_exit, Do = e._emscripten_check_mailbox, Oo = r(e.memalign), Mo = e.__trap, Ro = e._emscripten_stack_restore, Wo = e._emscripten_stack_alloc, Lo = e.emscripten_stack_get_current, ip = jo = e.__indirect_function_table
        }
        var Le;

        function sp() {
            Le = {
                HaveOffsetConverter: so,
                RBX_restoreWasmStackTraceLimit: co,
                RBX_setFullWasmStackTrace: lo,
                __assert_fail: ns,
                __asyncjs__create_suspended_fiber_js: ii,
                __asyncjs__fiber_transfer_js: oi,
                __asyncjs__rbxFutexWaitMainJspi: ia,
                __asyncjs__rbx_opfs_category_list: fi,
                __asyncjs__rbx_opfs_clear: _i,
                __asyncjs__rbx_opfs_contains: Ci,
                __asyncjs__rbx_opfs_delete_old_cache: ui,
                __asyncjs__rbx_opfs_file_size: gi,
                __asyncjs__rbx_opfs_get: hi,
                __asyncjs__rbx_opfs_get_buffer: di,
                __asyncjs__rbx_opfs_get_buffer_offset: mi,
                __asyncjs__rbx_opfs_get_offset: li,
                __asyncjs__rbx_opfs_list: xi,
                __asyncjs__rbx_opfs_list_sized: pi,
                __asyncjs__rbx_opfs_open: ci,
                __asyncjs__rbx_opfs_remove: Si,
                __asyncjs__rbx_opfs_remove_batch: vi,
                __asyncjs__rbx_opfs_set: ki,
                __call_sighandler: as,
                __pthread_create_js: Et,
                __syscall_getegid32: Ft,
                __syscall_geteuid32: It,
                __syscall_getgid32: Dt,
                __syscall_getuid32: Ot,
                _abort_js: os,
                _embind_register_bigint: ls,
                _embind_register_bool: us,
                _embind_register_emval: _s,
                _embind_register_float: ps,
                _embind_register_function: Os,
                _embind_register_integer: Ms,
                _embind_register_memory_view: Rs,
                _embind_register_std_string: Ls,
                _embind_register_std_wstring: Js,
                _embind_register_void: Hs,
                _emscripten_fetch_get_response_headers: zs,
                _emscripten_fetch_get_response_headers_length: $s,
                _emscripten_init_main_thread_js: qs,
                _emscripten_log_formatted: Ks,
                _emscripten_notify_mailbox_postmessage: Ys,
                _emscripten_receive_on_main_thread_js: Qs,
                _emscripten_runtime_keepalive_clear: Zs,
                _emscripten_thread_cleanup: ec,
                _emscripten_thread_mailbox_await: Fr,
                _emscripten_thread_set_strongref: rc,
                _gmtime_js: tc,
                _localtime_js: oc,
                _mktime_js: sc,
                _msync_js: Jt,
                _tzset_js: cc,
                applyPendingBrowserCanvasResize: io,
                applyPendingCanvasResize: ro,
                blur_text_input: Ma,
                choose_current_text_input: Ra,
                clear_crash_attribute: lc,
                clock_time_get: dc,
                copy_pending_text: Ea,
                emscripten_asm_const_async_on_main_thread: _c,
                emscripten_asm_const_double: mc,
                emscripten_asm_const_int: pc,
                emscripten_asm_const_int_sync_on_main_thread: gc,
                emscripten_async_call: yc,
                emscripten_check_blocking_allowed: xc,
                emscripten_console_error: wc,
                emscripten_console_log: Cc,
                emscripten_console_warn: Sc,
                emscripten_date_now: Ht,
                emscripten_errn: kc,
                emscripten_exit_pointerlock: Xt,
                emscripten_exit_with_live_runtime: Ac,
                emscripten_fetch_free: Bc,
                emscripten_get_canvas_element_size: Fc,
                emscripten_get_device_pixel_ratio: Qt,
                emscripten_get_element_css_size: Zt,
                emscripten_get_gamepad_status: rn,
                emscripten_get_heap_max: Dc,
                emscripten_get_now: nr,
                emscripten_get_num_gamepads: tn,
                emscripten_get_visibility_status: an,
                emscripten_has_asyncify: Oc,
                emscripten_num_logical_cores: Mc,
                emscripten_outn: Rc,
                emscripten_pc_get_function: or,
                emscripten_request_pointerlock: sn,
                emscripten_resize_heap: Lc,
                emscripten_runtime_keepalive_push: jc,
                emscripten_sample_gamepad_data: sr,
                emscripten_set_blur_callback_on_thread: ln,
                emscripten_set_canvas_element_size: Pc,
                emscripten_set_focus_callback_on_thread: dn,
                emscripten_set_gamepadconnected_callback_on_thread: mn,
                emscripten_set_gamepaddisconnected_callback_on_thread: pn,
                emscripten_set_keydown_callback_on_thread: vn,
                emscripten_set_keyup_callback_on_thread: bn,
                emscripten_set_mousedown_callback_on_thread: yn,
                emscripten_set_mouseenter_callback_on_thread: xn,
                emscripten_set_mouseleave_callback_on_thread: wn,
                emscripten_set_mousemove_callback_on_thread: Cn,
                emscripten_set_mouseup_callback_on_thread: Sn,
                emscripten_set_pointerlockerror_callback_on_thread: kn,
                emscripten_set_touchcancel_callback_on_thread: Tn,
                emscripten_set_touchend_callback_on_thread: An,
                emscripten_set_touchmove_callback_on_thread: Bn,
                emscripten_set_touchstart_callback_on_thread: En,
                emscripten_set_visibilitychange_callback_on_thread: Fn,
                emscripten_set_wheel_callback_on_thread: In,
                emscripten_stack_snapshot: Wc,
                emscripten_stack_unwind_buffer: Nc,
                emscripten_start_fetch: Jc,
                emscripten_unwind_to_js_event_loop: Hc,
                emscripten_webgl_create_context: el,
                emscripten_webgl_destroy_context: rl,
                emscripten_webgl_get_context_attributes: tl,
                emscripten_webgl_make_context_current: nl,
                emscripten_webgpu_get_device: al,
                emscripten_websocket_close: Wn,
                emscripten_websocket_delete: Ln,
                emscripten_websocket_new: jn,
                emscripten_websocket_send_binary: Pn,
                emscripten_websocket_send_utf8_text: Gn,
                emscripten_websocket_set_onclose_callback_on_thread: Un,
                emscripten_websocket_set_onerror_callback_on_thread: Vn,
                emscripten_websocket_set_onmessage_callback_on_thread: Nn,
                emscripten_websocket_set_onopen_callback_on_thread: Jn,
                emwgpuBufferGetConstMappedRange: il,
                emwgpuBufferMapAsync: ol,
                emwgpuBufferUnmap: sl,
                emwgpuDelete: cl,
                emwgpuDeviceCreateBuffer: ll,
                emwgpuDeviceCreateShaderModule: ul,
                emwgpuDeviceDestroy: fl,
                emwgpuGetPreferredFormat: _l,
                emwgpuShaderModuleGetCompilationInfo: pl,
                environ_get: Hn,
                environ_sizes_get: zn,
                exit: Tr,
                fd_pread: $n,
                fiber_destroy_js: si,
                focus_text_input: Wa,
                getWebGpuTimestampInterval: oo,
                get_effective_device_pixel_ratio: sa,
                get_hardware_concurrency: _o,
                glActiveTexture: bl,
                glAttachShader: yl,
                glBindAttribLocation: wl,
                glBindBuffer: Sl,
                glBindBufferBase: Tl,
                glBindBufferRange: Bl,
                glBindFramebuffer: Fl,
                glBindRenderbuffer: Dl,
                glBindTexture: Ml,
                glBindVertexArray: Wl,
                glBlendFunc: jl,
                glBlendFuncSeparate: Gl,
                glBlitFramebuffer: Vl,
                glBufferData: Jl,
                glBufferSubData: zl,
                glCheckFramebufferStatus: ql,
                glClear: Kl,
                glClearBufferfi: Ql,
                glClearBufferfv: eu,
                glClearBufferiv: tu,
                glClearColor: au,
                glClearDepthf: ou,
                glClearStencil: cu,
                glClientWaitSync: uu,
                glClipControlEXT: du,
                glColorMask: mu,
                glCompileShader: gu,
                glCompressedTexImage2D: bu,
                glCompressedTexImage3D: yu,
                glCompressedTexSubImage2D: wu,
                glCompressedTexSubImage3D: Su,
                glCopyTexSubImage2D: Tu,
                glCreateProgram: Bu,
                glCreateShader: Fu,
                glCullFace: Du,
                glDeleteBuffers: Mu,
                glDeleteFramebuffers: Wu,
                glDeleteProgram: ju,
                glDeleteRenderbuffers: Gu,
                glDeleteShader: Vu,
                glDeleteSync: Ju,
                glDeleteTextures: zu,
                glDeleteVertexArrays: qu,
                glDepthFunc: Ku,
                glDepthMask: Qu,
                glDisable: ef,
                glDisableVertexAttribArray: tf,
                glDrawArrays: af,
                glDrawArraysInstanced: sf,
                glDrawBuffers: lf,
                glDrawElements: ff,
                glDrawElementsInstanced: _f,
                glEnable: pf,
                glEnableVertexAttribArray: vf,
                glFenceSync: hf,
                glFramebufferRenderbuffer: xf,
                glFramebufferTexture2D: Cf,
                glFramebufferTextureLayer: kf,
                glGenBuffers: Af,
                glGenFramebuffers: Ef,
                glGenRenderbuffers: If,
                glGenTextures: Of,
                glGenVertexArrays: Rf,
                glGenerateMipmap: Lf,
                glGetActiveUniform: Gf,
                glGetActiveUniformBlockiv: Vf,
                glGetError: Jf,
                glGetIntegerv: $f,
                glGetProgramInfoLog: Xf,
                glGetProgramiv: Yf,
                glGetShaderInfoLog: Zf,
                glGetShaderiv: rd,
                glGetString: nd,
                glGetUniformBlockIndex: id,
                glGetUniformLocation: ld,
                glInvalidateFramebuffer: fd,
                glLinkProgram: _d,
                glMapBufferRange: pd,
                glPixelStorei: vd,
                glPolygonOffset: hd,
                glReadPixels: Cd,
                glRenderbufferStorage: kd,
                glRenderbufferStorageMultisample: Ad,
                glScissor: Ed,
                glShaderSource: Id,
                glStencilFunc: Od,
                glStencilMask: Rd,
                glStencilOp: Ld,
                glTexImage2D: Pd,
                glTexImage3D: Ud,
                glTexParameterf: Nd,
                glTexParameterfv: Hd,
                glTexParameteri: $d,
                glTexStorage2D: Xd,
                glTexStorage3D: Yd,
                glTexSubImage2D: Zd,
                glTexSubImage3D: r_,
                glUniform1i: i_,
                glUniformBlockBinding: s_,
                glUnmapBuffer: l_,
                glUseProgram: f_,
                glVertexAttribPointer: __,
                glViewport: p_,
                has_keyboard: ma,
                has_mouse: pa,
                html_text_input_blur: Ja,
                html_text_input_copy_pending_text: Ha,
                html_text_input_focus: za,
                html_text_input_hide: Ua,
                html_text_input_set_clip_insets: $a,
                html_text_input_set_font: qa,
                html_text_input_set_line_height: Xa,
                html_text_input_set_overlay: Ka,
                html_text_input_set_read_only: Ya,
                html_text_input_set_rect: Qa,
                html_text_input_set_selection: Za,
                html_text_input_set_text: ei,
                html_text_input_set_text_color: ri,
                html_text_input_set_x_alignment: ti,
                html_text_input_set_y_alignment: ni,
                html_text_input_shift_canvas: Va,
                html_text_input_show: Na,
                install_pointer_source_tracking: fa,
                install_raf_frame_pacing: ha,
                is_mobile_browser: _a,
                is_mouse_sourced_event: ga,
                is_touch_mobile: ca,
                is_touch_screen_device: ua,
                js_copy_keyboard_layout_key: Ai,
                js_external_content_sharing_deliver: ai,
                js_fetch_file: Zn,
                js_keyboard_layout_status: Bi,
                js_linking_open_url: wa,
                js_request_keyboard_layout: Ei,
                js_web_client_ms_since_navigation: Ta,
                js_web_client_page_visible: Aa,
                js_web_client_start_webtransport_probe: ka,
                js_web_client_take_webtransport_probe_result: Sa,
                js_web_client_wasm_cache_state: Ca,
                mark_raf_frame_ready: ba,
                memory: De,
                preallocate_emscripten_key_event_buffer: ya,
                presentBrowserFrame: ao,
                proc_exit: kr,
                raf_interval_ms: oa,
                raf_swap_count: la,
                random_get: b_,
                rbxCopyWebCodecsFrameToTexture: to,
                rbxGetWebCodecsFrameSizeGL: eo,
                rbxGetWebCodecsFrameSizeWgpu: no,
                rbxTexSubImage2DWebCodecsFrame: Zi,
                rbxWebCodecsBeginConfig: Oi,
                rbxWebCodecsCheckConfigSupport: Di,
                rbxWebCodecsCloseFrame: Fi,
                rbxWebCodecsCreate: Mi,
                rbxWebCodecsDecode: Pi,
                rbxWebCodecsDestroy: Ii,
                rbxWebCodecsFlush: Ri,
                rbxWebCodecsReset: Wi,
                rbxWebCodecsSetVideoDecoderConfig: ji,
                rbxWebCodecsStatus: Li,
                rbxWebCodecsTakeVideoFrame: Gi,
                rbx_opfs_close: bi,
                rbx_opfs_free: Ti,
                rbx_opfs_install_helpers: wi,
                rbx_opfs_read_sync_if_cached: yi,
                rbx_wasm_rna_close_js: Hi,
                rbx_wasm_rna_connect_js: zi,
                rbx_wasm_rna_is_supported_js: Ni,
                rbx_wasm_rna_open_stream_js: Ji,
                rbx_wasm_rna_pause_stream_read_js: $i,
                rbx_wasm_rna_receive_ring_consumed_js: qi,
                rbx_wasm_rna_resume_stream_read_js: Xi,
                rbx_wasm_rna_send_connection_close_js: Ki,
                rbx_wasm_rna_send_datagram_js: Yi,
                rbx_wasm_rna_shutdown_stream_read_js: Vi,
                rbx_wasm_rna_shutdown_stream_write_js: Ui,
                rbx_wasm_rna_write_stream_js: Qi,
                read_host_info_int: uo,
                read_host_info_string: fo,
                report_crash: S_,
                reset_current_text_input: La,
                schedule_main_loop: xa,
                set_crash_attribute: k_,
                set_rafs_per_swap: da,
                set_text_box_horiz_alignment: ja,
                set_text_box_overlay: Pa,
                set_text_box_vert_alignment: Da,
                set_text_color: Ba,
                setup_font: Ia,
                shift_canvas: Ga,
                swap_raf_frame_now: va,
                sync_text_and_pos: Fa,
                update_text_box_rect: Oa,
                wgpuBufferGetSize: T_,
                wgpuCommandEncoderBeginComputePass: A_,
                wgpuCommandEncoderBeginRenderPass: B_,
                wgpuCommandEncoderCopyBufferToBuffer: E_,
                wgpuCommandEncoderCopyTextureToBuffer: F_,
                wgpuCommandEncoderCopyTextureToTexture: I_,
                wgpuCommandEncoderFinish: D_,
                wgpuCommandEncoderPopDebugGroup: O_,
                wgpuCommandEncoderPushDebugGroup: M_,
                wgpuCommandEncoderResolveQuerySet: R_,
                wgpuComputePassEncoderDispatchWorkgroups: W_,
                wgpuComputePassEncoderEnd: L_,
                wgpuComputePassEncoderPopDebugGroup: j_,
                wgpuComputePassEncoderPushDebugGroup: P_,
                wgpuComputePassEncoderSetBindGroup: G_,
                wgpuComputePassEncoderSetPipeline: U_,
                wgpuDeviceCreateBindGroup: V_,
                wgpuDeviceCreateBindGroupLayout: N_,
                wgpuDeviceCreateCommandEncoder: J_,
                wgpuDeviceCreateComputePipeline: H_,
                wgpuDeviceCreatePipelineLayout: z_,
                wgpuDeviceCreateQuerySet: $_,
                wgpuDeviceCreateRenderPipeline: q_,
                wgpuDeviceCreateSampler: X_,
                wgpuDeviceCreateTexture: K_,
                wgpuDeviceGetAdapterInfo: Y_,
                wgpuDeviceGetLimits: Q_,
                wgpuDeviceHasFeature: Z_,
                wgpuInstanceCreateSurface: em,
                wgpuQueueSubmit: rm,
                wgpuQueueWriteBuffer: tm,
                wgpuQueueWriteTexture: nm,
                wgpuRenderPassEncoderDraw: am,
                wgpuRenderPassEncoderDrawIndexed: im,
                wgpuRenderPassEncoderEnd: om,
                wgpuRenderPassEncoderPopDebugGroup: sm,
                wgpuRenderPassEncoderPushDebugGroup: cm,
                wgpuRenderPassEncoderSetBindGroup: lm,
                wgpuRenderPassEncoderSetIndexBuffer: um,
                wgpuRenderPassEncoderSetPipeline: fm,
                wgpuRenderPassEncoderSetScissorRect: dm,
                wgpuRenderPassEncoderSetStencilReference: _m,
                wgpuRenderPassEncoderSetVertexBuffer: mm,
                wgpuRenderPassEncoderSetViewport: pm,
                wgpuSurfaceConfigure: gm,
                wgpuTextureCreateView: vm,
                wgpuTextureGetDepthOrArrayLayers: bm,
                wgpuTextureGetDimension: hm,
                wgpuTextureGetUsage: ym
            }
        }

        function cp(e) {
            e = Object.assign({}, e);
            var r = a => i => a(i) >>> 0,
                t = a => (i, o) => a(i, o) >>> 0,
                n = a => () => a() >>> 0;
            return e.__getTypeName = r(e.__getTypeName), e.malloc = r(e.malloc), e.realloc = t(e.realloc), e.pthread_self = n(e.pthread_self), e._emscripten_tls_init = n(e._emscripten_tls_init), e.memalign = t(e.memalign), e._emscripten_stack_alloc = r(e._emscripten_stack_alloc), e.emscripten_stack_get_current = n(e.emscripten_stack_get_current), e
        }
        async function lp(e = []) {
            var r = go;
            e.unshift(Ge);
            var t = e.length,
                n = Ze((t + 1) * 4),
                a = n;
            for (var i of e) p[a >>> 2 >>> 0] = ur(i), a += 4;
            p[a >>> 2 >>> 0] = 0;
            try {
                var o = r(t, n);
                return o = await o, St(o, !0), o
            } catch (s) {
                return rr(s)
            }
        }
        async function Po(e = Pe) {
            if (F) {
                pt();
                return
            }
            No();
            var r = l.setStatus;
            if (r && (r("Running..."), await new Promise(n => setTimeout(n, 1)), setTimeout(r, 1, "")), !Ee) {
                await pt(), l.onRuntimeInitialized?.();
                var t = !1;
                t || await lp(e)
            }
        }
        var pe;
        return F || (pe = await bt(), await Po()), l
    }
})();
typeof exports == "object" && typeof module == "object" ? (module.exports = createWebClient, module.exports.default = createWebClient) : typeof define == "function" && define.amd && define([], () => createWebClient);
var isPthread = globalThis.name == "em-pthread";
if (isPthread && createWebClient(), typeof WorkerGlobalScope < "u" && globalThis.name === "rbx-cpu-bench") {
    let te = null;
    self.onmessage = async oe => {
        const {
            type: l,
            module: je,
            durationMs: fe,
            batchSize: br
        } = oe.data;
        if (l === "init") {
            te = (await WebAssembly.instantiate(je, {})).exports, te.bench_init(), self.postMessage({
                type: "ready"
            });
            return
        }
        if (l === "run" && te) {
            const hr = te.bench_run,
                F = br || 100;
            let Pe = 0,
                Ge = 0;
            const Ue = performance.now(),
                Ve = Ue + fe;
            for (; performance.now() < Ve;) Ge += hr(F), Pe += F;
            const Xe = performance.now() - Ue;
            self.postMessage({
                type: "result",
                iterations: Pe,
                elapsedMs: Xe,
                itersPerMs: Pe / Xe,
                checksum: Ge
            })
        }
    }
}

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "ef41229c-4dd0-5dec-8306-50730318b199")
    } catch (e) {}
}();
//# debugId=ef41229c-4dd0-5dec-8306-50730318b199