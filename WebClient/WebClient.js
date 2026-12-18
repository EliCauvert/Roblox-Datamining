var Xp = Object.defineProperty;
var Kp = (ne, ue, f) => ue in ne ? Xp(ne, ue, {
    enumerable: !0,
    configurable: !0,
    writable: !0,
    value: f
}) : ne[ue] = f;
var wr = (ne, ue, f) => Kp(ne, typeof ue != "symbol" ? ue + "" : ue, f);
var createWebClient = (() => {
    var ne = globalThis.document?.currentScript?.src;
    return async function(ue = {}) {
        var f = ue,
            Ue = !!globalThis.window,
            _e = !!globalThis.WorkerGlobalScope,
            xr = globalThis.process?.versions?.node && globalThis.process?.type != "renderer",
            Cr = !Ue && !xr && !_e,
            F = _e && globalThis.name == "em-pthread",
            Ve = [],
            Ne = "./this.program",
            Je = (e, r) => {
                throw r
            };
        _e && (ne = self.location.href);
        var He = "";

        function Ze(e) {
            return f.locateFile ? f.locateFile(e, He) : He + e
        }
        var vt, Sr;
        if (Ue || _e) {
            try {
                He = new URL(".", ne).href
            } catch {}
            _e && (Sr = e => {
                var r = new XMLHttpRequest;
                return r.open("GET", e, !1), r.responseType = "arraybuffer", r.send(null), new Uint8Array(r.response)
            }), vt = async e => {
                var r = await fetch(e, {
                    credentials: "same-origin"
                });
                if (r.ok) return r.arrayBuffer();
                throw new Error(r.status + " : " + r.url)
            }
        }
        var er = console.log.bind(console),
            K = console.error.bind(console),
            bt, ke, De = !1,
            Me;

        function cs(e, r) {
            e || Oe(r)
        }
        var Yp = e => e.startsWith("file://"),
            ht;
        if (F) {
            var kr = !1;
            self.onunhandledrejection = r => {
                throw r.reason || r
            };
            async function e(r) {
                try {
                    var t = r.data,
                        n = t.cmd;
                    if (n == 1) {
                        let a = [];
                        self.onmessage = i => a.push(i), ht = () => {
                            postMessage({
                                cmd: 3
                            });
                            for (let i of a) e(i);
                            self.onmessage = e
                        };
                        for (const i of t.handlers)(!f[i] || f[i].proxy) && (f[i] = (...o) => {
                            postMessage({
                                cmd: 9,
                                handler: i,
                                args: o
                            })
                        }, i == "print" && (er = f[i]), i == "printErr" && (K = f[i]));
                        Re = t.wasmMemory, yt(), ke = t.wasmModule, St(), os(), ht()
                    } else if (n == 2) {
                        bs(t.pthread_ptr), dt(t.pthread_ptr, 0, 0, 1, 0, 0), P.threadInitTLS(), Rr(t.pthread_ptr), kr || (Wo(), kr = !0);
                        try {
                            await hs(t.start_routine, t.arg)
                        } catch (a) {
                            if (a != "unwind") throw a
                        }
                    } else n == 4 ? kr && or() : n && (K(`worker: received unknown command ${n}`), K(t))
                } catch (a) {
                    throw Tr && Xo(), a
                }
            }
            self.onmessage = e
        }
        var Tr = !1;

        function yt() {
            var e = Re.buffer;
            L = new Int8Array(e), ae = new Int16Array(e), f.HEAPU8 = R = new Uint8Array(e), Fe = new Uint16Array(e), f.HEAP32 = m = new Int32Array(e), f.HEAPU32 = p = new Uint32Array(e), te = new Float32Array(e), N = new Float64Array(e), ee = new BigInt64Array(e), Gt = new BigUint64Array(e)
        }

        function ls() {
            if (!F) {
                if (f.wasmMemory) Re = f.wasmMemory;
                else {
                    var e = f.INITIAL_MEMORY || 4294967296;
                    Re = new WebAssembly.Memory({
                        initial: e / 65536,
                        maximum: e / 65536,
                        shared: !0
                    })
                }
                yt()
            }
        }

        function us() {
            var e = f.preRun;
            e && (typeof e == "function" && (e = [e]), Ar.push(...e)), gs(Ar)
        }
        async function wt() {
            Tr = !0, !F && await be.__wasm_call_ctors()
        }

        function Qp() {}

        function Oe(e) {
            f.onAbort?.(e), e = `Aborted(${e})`, K(e), De = !0, e += ". Build with -sASSERTIONS for more info.", Tr && rs();
            var r = new WebAssembly.RuntimeError(e);
            throw r
        }
        var xt;

        function fs() {
            return Ze("WebClient.wasm")
        }

        function ds(e) {
            if (Sr) return Sr(e);
            throw "both async and sync fetching of the wasm failed"
        }
        async function _s(e) {
            if (!bt) try {
                var r = await vt(e);
                return new Uint8Array(r)
            } catch {}
            return ds(e)
        }
        async function ms(e, r) {
            try {
                var t = await _s(e),
                    n = await WebAssembly.instantiate(t, r);
                return n
            } catch (a) {
                K(`failed to asynchronously prepare wasm: ${a}`), Oe(a)
            }
        }
        async function ps(e, r, t) {
            if (!e) try {
                var n = fetch(r, {
                        credentials: "same-origin"
                    }),
                    a = await WebAssembly.instantiateStreaming(n, t);
                return a
            } catch (i) {
                K(`wasm streaming compile failed: ${i}`), K("falling back to ArrayBuffer instantiation")
            }
            return ms(r, t)
        }

        function Ct() {
            Hp(), Ge.__instrumented || (Ge.__instrumented = !0, V.instrumentWasmImports(Ge));
            var e = {
                env: Ge,
                wasi_snapshot_preview1: Ge
            };
            return e
        }
        async function St() {
            function e(s, c) {
                return be = s.exports, be = V.instrumentWasmExports(be), be = zp(be), ys(be._emscripten_tls_init), Jp(be), ke = c, be
            }

            function r(s) {
                return e(s.instance, s.module)
            }
            var t = Ct(),
                n = f.instantiateWasm;
            if (n) return new Promise(s => {
                n(t, (c, l) => s(e(c, l)))
            });
            if (F) {
                var a = new WebAssembly.Instance(ke, Ct());
                return e(a, ke)
            }
            xt ?? (xt = fs());
            var i = await ps(bt, xt, t),
                o = r(i);
            return o
        }
        class kt {
            constructor(r) {
                wr(this, "name", "ExitStatus");
                this.message = `Program terminated with exit(${r})`, this.status = r
            }
        }
        var Tt = e => {
                e.terminate(), e.onmessage = r => {}
            },
            At = e => {
                var r = P.pthreads[e];
                P.returnWorkerToPool(r)
            },
            gs = e => {
                for (; e.length > 0;) e.shift()(f)
            },
            Ar = [],
            vs = e => Ar.push(e),
            Bt = e => {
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
            ze = 0,
            Br = () => ze > 0,
            rr = () => as(),
            tr = e => ts(e),
            nr = e => ns(e),
            N, ee, W = (e, r, t, ...n) => {
                var a = 8 * n.length * 2,
                    i = rr(),
                    o = nr(a),
                    s = o >>> 3;
                for (var c of n) typeof c == "bigint" ? (ee[s++ >>> 0] = 1n, ee[s++ >>> 0] = c) : (ee[s++ >>> 0] = 0n, N[s++ >>> 0] = c);
                var l = Yo(e, r, a, o, t);
                return tr(i), l
            };

        function Er(e) {
            if (F) return W(0, 0, 1, e);
            Me = e, Br() || (P.terminateAllThreads(), De = !0), Je(e, new kt(e))
        }

        function Et(e) {
            if (F) return W(1, 0, 0, e);
            Fr(e)
        }
        var Ft = (e, r) => {
                if (Me = e, F) throw Et(e), "unwind";
                Er(e)
            },
            Fr = Ft,
            It = !Atomics.waitAsync || globalThis.navigator?.userAgent && Number((navigator.userAgent.match(/Chrom(e|ium)\/([0-9]+)\./) || [])[2]) < 91,
            m, P = {
                unusedWorkers: [],
                tlsInitFunctions: [],
                pthreads: {},
                init() {
                    F || P.initMainThread()
                },
                initMainThread() {
                    for (var e = 8; e--;) P.allocateUnusedWorker();
                    vs(async () => {
                        var r = P.loadWasmModuleToAllWorkers()
                    })
                },
                terminateAllThreads: () => {
                    for (var e of Object.values(P.pthreads)) Tt(e);
                    for (var e of P.unusedWorkers) Tt(e);
                    P.unusedWorkers = [], P.pthreads = {}
                },
                clearMailboxAwait: e => {
                    It || Atomics.notify(m, e >>> 2)
                },
                terminateRuntime: () => {
                    P.terminateAllThreads();
                    var e = xe();
                    qo(0, 0, 0, 1), P.clearMailboxAwait(e)
                },
                returnWorkerToPool: e => {
                    var r = e.pthread_ptr;
                    delete P.pthreads[r], e.pthread_ptr = 0, P.clearMailboxAwait(r), Promise.resolve(Qo(r)).then(() => {
                        P.unusedWorkers.push(e)
                    }).catch(ir)
                },
                threadInitTLS() {
                    P.tlsInitFunctions.forEach(e => e())
                },
                loadWasmModuleToWorker: e => new Promise(r => {
                    e.onmessage = i => {
                        var o = i.data,
                            s = o.cmd;
                        if (o.targetThread && o.targetThread != xe()) {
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
                                or();
                                break;
                            case 5:
                                Bt(o);
                                break;
                            case 6:
                                he(() => At(o.thread));
                                break;
                            case 3:
                                r(e);
                                break;
                            case 9:
                                f[o.handler](...o.args);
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
                    for (var a of n) f.propertyIsEnumerable(a) && t.push(a);
                    e.postMessage({
                        cmd: 1,
                        handlers: t,
                        wasmMemory: Re,
                        wasmModule: ke
                    })
                }),
                async loadWasmModuleToAllWorkers() {
                    if (F) return;
                    let e = Promise.all(P.unusedWorkers.map(P.loadWasmModuleToWorker));
                    f.pthreadPoolReady = e
                },
                allocateUnusedWorker() {
                    var e, r = ne;
                    return f.mainScriptUrlOrBlob && (r = f.mainScriptUrlOrBlob, typeof r != "string" && (r = URL.createObjectURL(r))), e = new Worker(r, {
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

        function bs(e) {
            var r = p[e + 48 >>> 2 >>> 0],
                t = p[e + 52 >>> 2 >>> 0],
                n = r - t;
            $o(r, n), tr(r)
        }
        var Ir = [],
            q = e => {
                var r = Ir[e];
                return r || (Ir[e] = r = is.get(e), V.isAsyncExport(r) && (Ir[e] = r = V.makeAsyncFunction(r))), r
            },
            hs = async (e, r) => {
                ze = 0;
                var t = WebAssembly.promising(q(e))(r);

                function n(a) {
                    if (Br()) {
                        Me = a;
                        return
                    }
                    _t(a)
                }
                t = await t, n(t)
            }, ys = e => P.tlsInitFunctions.push(e), Re, ws = 9007199254740992, xs = -9007199254740992, Q = e => e < xs || e > ws ? NaN : Number(e), Dt = globalThis.TextDecoder && new TextDecoder, Mt = (e, r, t, n) => {
                var a = r + t;
                if (n) return a;
                for (; e[r] && !(r >= a);) ++r;
                return r
            }, Cs = (e, r = 0, t, n) => {
                r >>>= 0;
                var a = Mt(e, r, t, n);
                if (a - r > 16 && e.buffer && Dt) return Dt.decode(e.buffer instanceof ArrayBuffer ? e.subarray(r, a) : e.slice(r, a));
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
            }, R, C = (e, r, t) => (e >>>= 0, e ? Cs(R, e, r, t) : "");

        function Ss(e, r, t, n) {
            return e >>>= 0, r >>>= 0, n >>>= 0, Oe(`Assertion failed: ${C(e)}, at: ` + [r ? C(r) : "unknown filename", t, n ? C(n) : "unknown function"])
        }

        function ks(e, r) {
            return e >>>= 0, q(e)(r)
        }

        function Ot(e, r, t, n) {
            return F ? W(2, 0, 1, e, r, t, n) : Rt(e, r, t, n)
        }
        var Ts = () => !!globalThis.SharedArrayBuffer;

        function Rt(e, r, t, n) {
            if (e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0, !Ts()) return 6;
            var a = [],
                i = 0;
            if (F && (!a.length || i)) return Ot(e, r, t, n);
            if (i) return i;
            var o = {
                startRoutine: t,
                pthread_ptr: e,
                arg: n,
                transferList: a
            };
            return F ? (o.cmd = 5, postMessage(o, a), 0) : Bt(o)
        }

        function Wt() {
            return F ? W(3, 0, 1) : 0
        }

        function Lt() {
            return F ? W(4, 0, 1) : 0
        }

        function jt() {
            return F ? W(5, 0, 1) : 0
        }

        function Pt() {
            return F ? W(6, 0, 1) : 0
        }
        var As = () => Oe(""),
            se = e => {
                e >>>= 0;
                for (var r = "";;) {
                    var t = R[e++ >>> 0];
                    if (!t) return r;
                    r += String.fromCharCode(t)
                }
            },
            We = {},
            Ee = {},
            ar = {};
        class Bs extends Error {
            constructor(r) {
                super(r), this.name = "BindingError"
            }
        }
        var ce = e => {
            throw new Bs(e)
        };

        function Es(e, r, t = {}) {
            var n = r.name;
            if (e || ce(`type "${n}" must have a positive integer typeid pointer`), Ee.hasOwnProperty(e)) {
                if (t.ignoreDuplicateRegistrations) return;
                ce(`Cannot register type '${n}' twice`)
            }
            if (Ee[e] = r, delete ar[e], We.hasOwnProperty(e)) {
                var a = We[e];
                delete We[e], a.forEach(i => i())
            }
        }

        function me(e, r, t = {}) {
            return Es(e, r, t)
        }
        var L, ae, Fe, Gt, Ut = (e, r, t) => {
                switch (r) {
                    case 1:
                        return t ? n => L[n >>> 0] : n => R[n >>> 0];
                    case 2:
                        return t ? n => ae[n >>> 1 >>> 0] : n => Fe[n >>> 1 >>> 0];
                    case 4:
                        return t ? n => m[n >>> 2 >>> 0] : n => p[n >>> 2 >>> 0];
                    case 8:
                        return t ? n => ee[n >>> 3 >>> 0] : n => Gt[n >>> 3 >>> 0];
                    default:
                        throw new TypeError(`invalid integer width (${r}): ${e}`)
                }
            },
            Fs = function(e, r, t, n, a) {
                e >>>= 0, r >>>= 0, t >>>= 0, r = se(r);
                const i = n === 0n;
                let o = s => s;
                if (i) {
                    const s = t * 8;
                    o = c => BigInt.asUintN(s, c), a = o(a)
                }
                me(e, {
                    name: r,
                    fromWireType: o,
                    toWireType: (s, c) => (typeof c == "number" && (c = BigInt(c)), c),
                    readValueFromPointer: Ut(r, t, !i),
                    destructorFunction: null
                })
            };

        function Is(e, r, t, n) {
            e >>>= 0, r >>>= 0, r = se(r), me(e, {
                name: r,
                fromWireType: function(a) {
                    return !!a
                },
                toWireType: function(a, i) {
                    return i ? t : n
                },
                readValueFromPointer: function(a) {
                    return this.fromWireType(R[a >>> 0])
                },
                destructorFunction: null
            })
        }
        var Vt = [],
            Te = [0, 1, , 1, null, 1, !0, 1, !1, 1],
            Nt = [];

        function Dr(e) {
            if (e >>>= 0, e > 9 && --Te[e + 1] === 0) {
                var r = Te[e];
                Te[e] = void 0;
                var t = Nt[e];
                t && (Nt[e] = void 0, t(r)), Vt.push(e)
            }
        }
        var re = {
            toValue: e => (e || ce(`Cannot use deleted val. handle = ${e}`), Te[e]),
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
                        const r = Vt.pop() || Te.length;
                        return Te[r] = e, Te[r + 1] = 1, r
                    }
                }
            }
        };

        function Mr(e) {
            return this.fromWireType(p[e >>> 2 >>> 0])
        }
        var Ds = {
            name: "emscripten::val",
            fromWireType: e => {
                var r = re.toValue(e);
                return Dr(e), r
            },
            toWireType: (e, r) => re.toHandle(r),
            readValueFromPointer: Mr,
            destructorFunction: null
        };

        function Ms(e) {
            return e >>>= 0, me(e, Ds)
        }
        var te, Os = (e, r) => {
                switch (r) {
                    case 4:
                        return function(t) {
                            return this.fromWireType(te[t >>> 2 >>> 0])
                        };
                    case 8:
                        return function(t) {
                            return this.fromWireType(N[t >>> 3 >>> 0])
                        };
                    default:
                        throw new TypeError(`invalid float width (${r}): ${e}`)
                }
            },
            Rs = function(e, r, t) {
                e >>>= 0, r >>>= 0, t >>>= 0, r = se(r), me(e, {
                    name: r,
                    fromWireType: n => n,
                    toWireType: (n, a) => a,
                    readValueFromPointer: Os(r, t),
                    destructorFunction: null
                })
            },
            Jt = (e, r) => Object.defineProperty(r, "name", {
                value: e
            }),
            Ht = e => {
                for (; e.length;) {
                    var r = e.pop(),
                        t = e.pop();
                    t(r)
                }
            };

        function Ws(e) {
            for (var r = 1; r < e.length; ++r)
                if (e[r] !== null && e[r].destructorFunction === void 0) return !0;
            return !1
        }

        function Ls(e, r, t, n, a, i) {
            var o = r.length;
            o < 2 && ce("argTypes array size mismatch! Must at least get return value and receiver (this) types!");
            var s = r[1] !== null && t !== null,
                c = Ws(r),
                l = !r[0].isVoid,
                u = o - 2,
                _ = new Array(u),
                b = [],
                x = [],
                S = function(...E) {
                    x.length = 0;
                    var h;
                    b.length = s ? 2 : 1, b[0] = a, s && (h = r[1].toWireType(x, this), b[1] = h);
                    for (var I = 0; I < u; ++I) _[I] = r[I + 2].toWireType(x, E[I]), b.push(_[I]);
                    var A = n(...b);

                    function M($) {
                        if (c) Ht(x);
                        else
                            for (var U = s ? 1 : 2; U < r.length; U++) {
                                var O = U === 1 ? h : _[U - 2];
                                r[U].destructorFunction !== null && r[U].destructorFunction(O)
                            }
                        if (l) return r[0].fromWireType($)
                    }
                    return i ? A.then(M) : M(A)
                };
            return Jt(e, S)
        }
        var js = (e, r, t) => {
                if (e[r].overloadTable === void 0) {
                    var n = e[r];
                    e[r] = function(...a) {
                        return e[r].overloadTable.hasOwnProperty(a.length) || ce(`Function '${t}' called with an invalid number of arguments (${a.length}) - expects one of (${e[r].overloadTable})!`), e[r].overloadTable[a.length].apply(this, a)
                    }, e[r].overloadTable = [], e[r].overloadTable[n.argCount] = n
                }
            },
            Ps = (e, r, t) => {
                f.hasOwnProperty(e) ? ((t === void 0 || f[e].overloadTable !== void 0 && f[e].overloadTable[t] !== void 0) && ce(`Cannot register public name '${e}' twice`), js(f, e, e), f[e].overloadTable.hasOwnProperty(t) && ce(`Cannot register multiple overloads of a function with the same number of arguments (${t})!`), f[e].overloadTable[t] = r) : (f[e] = r, f[e].argCount = t)
            },
            Gs = (e, r) => {
                for (var t = [], n = 0; n < e; n++) t.push(p[r + n * 4 >>> 2 >>> 0]);
                return t
            };
        class Us extends Error {
            constructor(r) {
                super(r), this.name = "InternalError"
            }
        }
        var zt = e => {
                throw new Us(e)
            },
            Vs = (e, r, t) => {
                f.hasOwnProperty(e) || zt("Replacing nonexistent public symbol"), f[e].overloadTable !== void 0 && t !== void 0 ? f[e].overloadTable[t] = r : (f[e] = r, f[e].argCount = t)
            },
            Ns = (e, r, t = [], n = !1) => {
                var a = q(r);
                n && (a = WebAssembly.promising(a));
                var i = a(...t);

                function o(s) {
                    return e[0] == "p" ? s >>> 0 : s
                }
                return n ? i.then(o) : o(i)
            },
            Js = (e, r, t = !1) => (...n) => Ns(e, r, n, t),
            Hs = (e, r, t = !1) => {
                e = se(e);

                function n() {
                    if (e.includes("p")) return Js(e, r, t);
                    var i = q(r);
                    return t && (i = WebAssembly.promising(i)), i
                }
                var a = n();
                return typeof a != "function" && ce(`unknown function pointer with signature ${e}: ${r}`), a
            };
        class zs extends Error {}
        var $t = e => {
                var r = Ro(e),
                    t = se(r);
                return z(r), t
            },
            $s = (e, r) => {
                var t = [],
                    n = {};

                function a(i) {
                    if (!n[i] && !Ee[i]) {
                        if (ar[i]) {
                            ar[i].forEach(a);
                            return
                        }
                        t.push(i), n[i] = !0
                    }
                }
                throw r.forEach(a), new zs(`${e}: ` + t.map($t).join([", "]))
            },
            qs = (e, r, t) => {
                e.forEach(s => ar[s] = r);

                function n(s) {
                    var c = t(s);
                    c.length !== e.length && zt("Mismatched type converter count");
                    for (var l = 0; l < e.length; ++l) me(e[l], c[l])
                }
                var a = new Array(r.length),
                    i = [],
                    o = 0;
                for (let [s, c] of r.entries()) Ee.hasOwnProperty(c) ? a[s] = Ee[c] : (i.push(c), We.hasOwnProperty(c) || (We[c] = []), We[c].push(() => {
                    a[s] = Ee[c], ++o, o === i.length && n(a)
                }));
                i.length === 0 && n(a)
            },
            Xs = e => {
                e = e.trim();
                const r = e.indexOf("(");
                return r === -1 ? e : e.slice(0, r)
            };

        function Ks(e, r, t, n, a, i, o, s) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0, i >>>= 0;
            var c = Gs(r, t);
            e = se(e), e = Xs(e), a = Hs(n, a, o), Ps(e, function() {
                $s(`Cannot call ${e} due to unbound types`, c)
            }, r - 1), qs([], c, l => {
                var u = [l[0], null].concat(l.slice(1));
                return Vs(e, Ls(e, u, null, a, i, o), r - 1), []
            })
        }
        var Ys = function(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, t >>>= 0, r = se(r);
            const i = n === 0;
            let o = c => c;
            if (i) {
                var s = 32 - 8 * t;
                o = c => c << s >>> s, a = o(a)
            }
            me(e, {
                name: r,
                fromWireType: o,
                toWireType: (c, l) => l,
                readValueFromPointer: Ut(r, t, n !== 0),
                destructorFunction: null
            })
        };

        function Qs(e, r, t) {
            e >>>= 0, t >>>= 0;
            var n = [Int8Array, Uint8Array, Int16Array, Uint16Array, Int32Array, Uint32Array, Float32Array, Float64Array, BigInt64Array, BigUint64Array],
                a = n[r];

            function i(o) {
                var s = p[o >>> 2 >>> 0],
                    c = p[o + 4 >>> 2 >>> 0];
                return new a(L.buffer, c, s)
            }
            t = se(t), me(e, {
                name: t,
                fromWireType: i,
                readValueFromPointer: i
            }, {
                ignoreDuplicateRegistrations: !0
            })
        }
        var Zs = (e, r, t, n) => {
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
            G = (e, r, t) => Zs(e, R, r, t),
            Z = e => {
                for (var r = 0, t = 0; t < e.length; ++t) {
                    var n = e.charCodeAt(t);
                    n <= 127 ? r++ : n <= 2047 ? r += 2 : n >= 55296 && n <= 57343 ? (r += 4, ++t) : r += 3
                }
                return r
            };

        function ec(e, r) {
            e >>>= 0, r >>>= 0, r = se(r);
            var t = !0;
            me(e, {
                name: r,
                fromWireType(n) {
                    var a = p[n >>> 2 >>> 0],
                        i = n + 4,
                        o;
                    if (t) o = C(i, a, !0);
                    else {
                        o = "";
                        for (var s = 0; s < a; ++s) o += String.fromCharCode(R[i + s >>> 0])
                    }
                    return z(n), o
                },
                toWireType(n, a) {
                    a instanceof ArrayBuffer && (a = new Uint8Array(a));
                    var i, o = typeof a == "string";
                    o || ArrayBuffer.isView(a) && a.BYTES_PER_ELEMENT == 1 || ce("Cannot pass non-string to std::string"), t && o ? i = Z(a) : i = a.length;
                    var s = H(4 + i + 1),
                        c = s + 4;
                    if (p[s >>> 2 >>> 0] = i, o)
                        if (t) G(a, c, i + 1);
                        else
                            for (var l = 0; l < i; ++l) {
                                var u = a.charCodeAt(l);
                                u > 255 && (z(s), ce("String has UTF-16 code units that do not fit in 8 bits")), R[c + l >>> 0] = u
                            } else R.set(a, c >>> 0);
                    return n !== null && n.push(z, s), s
                },
                readValueFromPointer: Mr,
                destructorFunction(n) {
                    z(n)
                }
            })
        }
        var qt = globalThis.TextDecoder ? new TextDecoder("utf-16le") : void 0,
            rc = (e, r, t) => {
                var n = e >>> 1,
                    a = Mt(Fe, n, r / 2, t);
                if (a - n > 16 && qt) return qt.decode(Fe.slice(n, a));
                for (var i = "", o = n; o < a; ++o) {
                    var s = Fe[o >>> 0];
                    i += String.fromCharCode(s)
                }
                return i
            },
            tc = (e, r, t = 2147483647) => {
                if (t < 2) return 0;
                t -= 2;
                for (var n = r, a = t < e.length * 2 ? t / 2 : e.length, i = 0; i < a; ++i) {
                    var o = e.charCodeAt(i);
                    ae[r >>> 1 >>> 0] = o, r += 2
                }
                return ae[r >>> 1 >>> 0] = 0, r - n
            },
            nc = e => e.length * 2,
            ac = (e, r, t) => {
                for (var n = "", a = e >>> 2, i = 0; !(i >= r / 4); i++) {
                    var o = p[a + i >>> 0];
                    if (!o && !t) break;
                    n += String.fromCodePoint(o)
                }
                return n
            },
            ic = (e, r, t = 2147483647) => {
                if (r >>>= 0, t < 4) return 0;
                for (var n = r, a = n + t - 4, i = 0; i < e.length; ++i) {
                    var o = e.codePointAt(i);
                    if (o > 65535 && i++, m[r >>> 2 >>> 0] = o, r += 4, r + 4 > a) break
                }
                return m[r >>> 2 >>> 0] = 0, r - n
            },
            oc = e => {
                for (var r = 0, t = 0; t < e.length; ++t) {
                    var n = e.codePointAt(t);
                    n > 65535 && t++, r += 4
                }
                return r
            };

        function sc(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0, t = se(t);
            var n, a, i;
            r === 2 ? (n = rc, a = tc, i = nc) : (n = ac, a = ic, i = oc), me(e, {
                name: t,
                fromWireType: o => {
                    var s = p[o >>> 2 >>> 0],
                        c = n(o + 4, s * r, !0);
                    return z(o), c
                },
                toWireType: (o, s) => {
                    typeof s != "string" && ce(`Cannot pass non-string to C++ string type ${t}`);
                    var c = i(s),
                        l = H(4 + c + r);
                    return p[l >>> 2 >>> 0] = c / r, a(s, l + 4, c + r), o !== null && o.push(z, l), l
                },
                readValueFromPointer: Mr,
                destructorFunction(o) {
                    z(o)
                }
            })
        }
        var cc = function(e, r) {
            e >>>= 0, r >>>= 0, r = se(r), me(e, {
                isVoid: !0,
                name: r,
                fromWireType: () => {},
                toWireType: (t, n) => {}
            })
        };

        function lc(e, r, t) {
            r >>>= 0, t >>>= 0;
            var n = oe.xhrs.get(e).getAllResponseHeaders();
            return G(n, r, t) + 1
        }

        function uc(e) {
            return Z(oe.xhrs.get(e).getAllResponseHeaders())
        }

        function fc(e) {
            e >>>= 0;
            var r = !Ue;
            try {
                Atomics.wait(m, 0, 0, 0), r = !0
            } catch {}
            dt(e, !_e, 1, r, 262144, !1), P.threadInitTLS()
        }
        var Or = () => new Error().stack.toString(),
            dc = e => {
                var r = Or(),
                    t = r.split(`
`);
                r = "";
                var n = new RegExp("\\s*(.*?)@(.*?):([0-9]+):([0-9]+)"),
                    a = new RegExp("\\s*at (.*?) \\((.*):(.*):(.*)\\)");
                for (var i of t) {
                    var o = "",
                        s = "",
                        c = 0,
                        l = 0,
                        u = a.exec(i);
                    if (u?.length == 5) o = u[1], s = u[2], c = u[3], l = u[4];
                    else if (u = n.exec(i), u?.length >= 4) o = u[1], s = u[2], c = u[3], l = u[4] | 0;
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

        function _c(e, r) {
            r >>>= 0, r = C(r), e & 24 && (r = r.replace(/\s+$/, ""), r += (r.length > 0 ? `
` : "") + dc(e)), e & 1 ? e & 4 ? console.error(r) : e & 2 ? console.warn(r) : e & 512 ? console.info(r) : e & 256 ? console.debug(r) : console.log(r) : e & 6 ? K(r) : er(r)
        }
        var ir = e => {
                if (e instanceof kt || e == "unwind") return Me;
                Je(1, e)
            },
            Xt = () => {
                if (!Br()) try {
                    if (F) {
                        xe() && _t(Me);
                        return
                    }
                    Fr(Me)
                } catch (e) {
                    ir(e)
                }
            },
            he = e => {
                if (!De) try {
                    return e()
                } catch (r) {
                    ir(r)
                } finally {
                    Xt()
                }
            };

        function Rr(e) {
            if (e >>>= 0, !It) {
                var r = Atomics.waitAsync(m, e >>> 2, e);
                r.value.then(or);
                var t = e + 112;
                Atomics.store(m, t >>> 2, 1)
            }
        }
        var or = () => {
            var e = xe();
            e && he(() => {
                Rr(e), Zo()
            })
        };

        function mc(e, r) {
            if (e >>>= 0, r >>>= 0, e == r) setTimeout(or);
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
        var Wr = [];

        function pc(e, r, t, n, a, i, o) {
            r >>>= 0, t >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, Wr.length = 0;
            for (var s = a >>> 3, c = a + n >>> 3; s < c;) {
                var l;
                ee[s++ >>> 0] ? l = ee[s++ >>> 0] : l = N[s++ >>> 0], Wr.push(l)
            }
            var u = r ? zr[r] : cp[e];
            P.currentProxiedOperationCallerThread = t;
            var _ = u(...Wr);
            if (P.currentProxiedOperationCallerThread = 0, i) {
                _.then(b => Ko(i, o, b));
                return
            }
            return _
        }
        var gc = () => {
            ze = 0
        };

        function vc(e) {
            e >>>= 0, F ? postMessage({
                cmd: 6,
                thread: e
            }) : At(e)
        }

        function bc(e) {
            e >>>= 0
        }
        var Lr = [],
            hc = e => {
                var r = Lr.length;
                return Lr.push(e), r
            },
            yc = (e, r) => {
                var t = Ee[e];
                return t === void 0 && ce(`${r} has unknown type ${$t(e)}`), t
            },
            wc = (e, r) => {
                for (var t = new Array(e), n = 0; n < e; ++n) t[n] = yc(p[r + n * 4 >>> 2 >>> 0], `parameter ${n}`);
                return t
            },
            xc = (e, r, t) => {
                var n = [],
                    a = e(n, t);
                return n.length && (p[r >>> 2 >>> 0] = re.toHandle(n)), a
            },
            Cc = {},
            Kt = e => {
                var r = Cc[e];
                return r === void 0 ? se(e) : r
            },
            Sc = function(e, r, t) {
                r >>>= 0;
                var n = 8,
                    [a, ...i] = wc(e, r),
                    o = a.toWireType.bind(a),
                    s = i.map(_ => _.readValueFromPointer.bind(_));
                e--;
                var c = new Array(e),
                    l = (_, b, x, S) => {
                        for (var E = 0, h = 0; h < e; ++h) c[h] = s[h](S + E), E += n;
                        var I;
                        switch (t) {
                            case 0:
                                I = re.toValue(_).apply(null, c);
                                break;
                            case 2:
                                I = Reflect.construct(re.toValue(_), c);
                                break;
                            case 3:
                                I = c[0];
                                break;
                            case 1:
                                I = re.toValue(_)[Kt(b)](...c);
                                break
                        }
                        return xc(o, x, I)
                    },
                    u = `methodCaller<(${i.map(_=>_.name)}) => ${a.name}>`;
                return hc(Jt(u, l))
            };

        function kc(e, r) {
            return e >>>= 0, r >>>= 0, e = re.toValue(e), r = re.toValue(r), re.toHandle(e[r])
        }

        function Tc(e) {
            e >>>= 0, e > 9 && (Te[e + 1] += 1)
        }

        function Ac(e, r, t, n, a) {
            return e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0, Lr[e](r, t, n, a)
        }

        function Bc() {
            return re.toHandle([])
        }

        function Ec(e) {
            return e >>>= 0, re.toHandle(Kt(e))
        }

        function Fc(e) {
            e >>>= 0;
            var r = re.toValue(e);
            Ht(r), Dr(e)
        }

        function Ic(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0, e = re.toValue(e), r = re.toValue(r), t = re.toValue(t), e[r] = t
        }

        function Dc(e, r) {
            e = Q(e), r >>>= 0;
            var t = new Date(e * 1e3);
            if (isNaN(t.getTime())) return 1;
            m[r >>> 2 >>> 0] = t.getUTCSeconds(), m[r + 4 >>> 2 >>> 0] = t.getUTCMinutes(), m[r + 8 >>> 2 >>> 0] = t.getUTCHours(), m[r + 12 >>> 2 >>> 0] = t.getUTCDate(), m[r + 16 >>> 2 >>> 0] = t.getUTCMonth(), m[r + 20 >>> 2 >>> 0] = t.getUTCFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = t.getUTCDay();
            var n = Date.UTC(t.getUTCFullYear(), 0, 1, 0, 0, 0, 0),
                a = (t.getTime() - n) / (1e3 * 60 * 60 * 24) | 0;
            return m[r + 28 >>> 2 >>> 0] = a, 0
        }
        var Mc = e => e % 4 === 0 && (e % 100 !== 0 || e % 400 === 0),
            Oc = [0, 31, 60, 91, 121, 152, 182, 213, 244, 274, 305, 335],
            Rc = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334],
            Yt = e => {
                var r = Mc(e.getFullYear()),
                    t = r ? Oc : Rc,
                    n = t[e.getMonth()] + e.getDate() - 1;
                return n
            };

        function Wc(e, r) {
            e = Q(e), r >>>= 0;
            var t = new Date(e * 1e3);
            if (isNaN(t.getTime())) return 1;
            m[r >>> 2 >>> 0] = t.getSeconds(), m[r + 4 >>> 2 >>> 0] = t.getMinutes(), m[r + 8 >>> 2 >>> 0] = t.getHours(), m[r + 12 >>> 2 >>> 0] = t.getDate(), m[r + 16 >>> 2 >>> 0] = t.getMonth(), m[r + 20 >>> 2 >>> 0] = t.getFullYear() - 1900, m[r + 24 >>> 2 >>> 0] = t.getDay();
            var n = Yt(t) | 0;
            m[r + 28 >>> 2 >>> 0] = n, m[r + 36 >>> 2 >>> 0] = -(t.getTimezoneOffset() * 60);
            var a = new Date(t.getFullYear(), 0, 1),
                i = new Date(t.getFullYear(), 6, 1).getTimezoneOffset(),
                o = a.getTimezoneOffset(),
                s = (i != o && t.getTimezoneOffset() == Math.min(o, i)) | 0;
            return m[r + 32 >>> 2 >>> 0] = s, 0
        }
        var Lc = function(e) {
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
                        var l = Math.max(s, o),
                            u = n > 0 ? c : l;
                        if (t.setTime(t.getTime() + (u - a) * 6e4), isNaN(t.getTime())) return -1
                    }
                    m[e + 32 >>> 2 >>> 0] = n, m[e + 24 >>> 2 >>> 0] = t.getDay();
                    var _ = Yt(t) | 0;
                    return m[e + 28 >>> 2 >>> 0] = _, m[e >>> 2 >>> 0] = t.getSeconds(), m[e + 4 >>> 2 >>> 0] = t.getMinutes(), m[e + 8 >>> 2 >>> 0] = t.getHours(), m[e + 12 >>> 2 >>> 0] = t.getDate(), m[e + 16 >>> 2 >>> 0] = t.getMonth(), m[e + 20 >>> 2 >>> 0] = t.getYear(), t.getTime() / 1e3
                })();
                return BigInt(r)
            },
            Qt = {
                varargs: void 0,
                getStr(e) {
                    var r = C(e);
                    return r
                }
            };

        function Zt(e, r, t, n, a, i) {
            return F ? W(7, 0, 1, e, r, t, n, a, i) : (e >>>= 0, r >>>= 0, i = Q(i), isNaN(i) ? -22 : (Qt.doMsync(e, Qt.getStreamFromFD(a), r, n, i), 0))
        }
        var jc = function(e, r, t, n) {
                e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
                var a = new Date().getFullYear(),
                    i = new Date(a, 0, 1),
                    o = new Date(a, 6, 1),
                    s = i.getTimezoneOffset(),
                    c = o.getTimezoneOffset(),
                    l = Math.max(s, c);
                p[e >>> 2 >>> 0] = l * 60, m[r >>> 2 >>> 0] = +(s != c);
                var u = x => {
                        var S = x >= 0 ? "-" : "+",
                            E = Math.abs(x),
                            h = String(Math.floor(E / 60)).padStart(2, "0"),
                            I = String(E % 60).padStart(2, "0");
                        return `UTC${S}${h}${I}`
                    },
                    _ = u(s),
                    b = u(c);
                c < s ? (G(_, t, 17), G(b, n, 17)) : (G(_, n, 17), G(b, t, 17))
            },
            pe = {
                application: "RobloxWasmPlayer",
                "application.version": "1.0.0",
                "uname.sysname": "Web"
            };

        function Pc(e) {
            delete pe[C(e)]
        }
        var ie = {
            path: "",
            seq: 0,
            inflight: [],
            flushRequested: !1,
            flushWaiters: []
        };

        function Gc() {
            return ie.flushRequested ? 1 : 0
        }

        function Uc() {
            const e = ie.flushWaiters.splice(0);
            ie.flushRequested = !1, Promise.all(ie.inflight.slice()).then(function() {
                for (const r of e) r()
            })
        }
        var Vc = [250, 1e3, 2e3];

        function Nc(e, r, t) {
            const n = {
                "X-UTP-Client-Log-Seq": String(e)
            };
            t > 0 && (n["X-UTP-Client-Log-Dropped"] = String(t));
            const a = function(o, s, c) {
                    if (s === 409 && c > 1) return Promise.resolve();
                    if (s === 409) return console.warn("[WebClient] client log upload: chunk " + e + " refused: the launcher already holds other bytes for it"), Promise.resolve();
                    if (console.warn("[WebClient] client log upload: chunk " + e + " lost: " + o), r.length === 0 && t === 0) return Promise.resolve();
                    const l = {
                        "X-UTP-Client-Log-Seq": String(e),
                        "X-UTP-Client-Log-Dropped": String(r.length + t)
                    };
                    return fetch(ie.path, {
                        method: "POST",
                        headers: l,
                        body: new Uint8Array(0)
                    }).then(function(u) {
                        u.status !== 204 && u.status !== 409 && console.warn("[WebClient] client log upload: chunk " + e + " filler answered " + u.status)
                    }, function(u) {
                        console.warn("[WebClient] client log upload: chunk " + e + " filler failed: " + String(u))
                    })
                },
                i = function(o) {
                    const s = function(c) {
                        const l = Vc[o];
                        return l === void 0 ? a(c + ", after " + (o + 1) + " tries", 0, o + 1) : new Promise(function(u) {
                            setTimeout(u, l)
                        }).then(function() {
                            return i(o + 1)
                        })
                    };
                    return fetch(ie.path, {
                        method: "POST",
                        headers: n,
                        body: r
                    }).then(function(c) {
                        if (c.status !== 204) return c.status >= 500 && c.status !== 503 ? s("answered " + c.status) : a("answered " + c.status, c.status, o + 1)
                    }, function(c) {
                        return s(String(c))
                    })
                };
            return i(0)
        }

        function Jc(e, r) {
            const t = ie.seq++,
                n = Nc(t, e, r).finally(function() {
                    const a = ie.inflight.indexOf(n);
                    a >= 0 && ie.inflight.splice(a, 1)
                });
            return ie.inflight.push(n), n
        }

        function Hc(e, r, t) {
            if (e >>>= 0, r >>>= 0, t > 0 && console.warn("[WebClient] client log upload: " + t + " bytes not kept, the upload fell behind"), ie.path === "" || r === 0 && t <= 0) return;
            const n = R.slice(e, e + r);
            Jc(n, t)
        }

        function zc(e) {
            const r = C(e);
            let t = !1;
            try {
                t = r.charAt(0) === "/" && new URL(r, location.href).origin === location.origin
            } catch {
                t = !1
            }
            return t ? (ie.path = r, globalThis.__utpFlushClientLog = function() {
                return new Promise(function(n) {
                    ie.flushWaiters.push(n), ie.flushRequested = !0
                })
            }, 1) : (console.warn("[WebClient] client log upload: refused upload path " + JSON.stringify(r) + ": not a path on this site"), 0)
        }
        var sr = () => performance.timeOrigin + performance.now(),
            en = () => Date.now(),
            $c = 1,
            qc = e => e >= 0 && e <= 3;

        function Xc(e, r, t) {
            if (r = Q(r), t >>>= 0, !qc(e)) return 28;
            var n;
            if (e === 0) n = en();
            else if ($c) n = sr();
            else return 52;
            var a = Math.round(n * 1e3 * 1e3);
            return ee[t >>> 3 >>> 0] = BigInt(a), 0
        }
        var jr = [],
            rn = (e, r) => {
                jr.length = 0;
                for (var t; t = R[e++ >>> 0];) {
                    var n = t != 105;
                    n &= t != 112, r += n && r % 8 ? 4 : 0, jr.push(t == 112 ? p[r >>> 2 >>> 0] : t == 106 ? ee[r >>> 3 >>> 0] : t == 105 ? m[r >>> 2 >>> 0] : N[r >>> 3 >>> 0]), r += n ? 8 : 4
                }
                return jr
            },
            tn = (e, r, t, n) => {
                var a = rn(r, t);
                return F ? W(0, e, n, ...a) : zr[e](...a)
            };

        function Kc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, tn(e, r, t, 0)
        }
        var nn = (e, r, t) => {
            var n = rn(r, t);
            return zr[e](...n)
        };

        function Yc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, nn(e, r, t)
        }

        function Qc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, nn(e, r, t)
        }

        function Zc(e, r, t) {
            return e >>>= 0, r >>>= 0, t >>>= 0, tn(e, r, t, 1)
        }
        var ye = () => {
                ze += 1
            },
            ge = () => {
                ze -= 1
            },
            el = (e, r) => (ye(), setTimeout(() => {
                ge(), he(e)
            }, r)),
            Pr = (e, r) => {
                if (D.timingMode = e, D.timingValue = r, !D.func) return 1;
                if (D.scheduler || ye(), e == 0) D.scheduler = function() {
                    var o = Math.max(0, D.tickStartTime + r - sr()) | 0;
                    setTimeout(D.runner, o)
                };
                else if (e == 1) D.scheduler = function() {
                    D.requestAnimationFrame(D.runner)
                };
                else {
                    if (!D.setImmediate)
                        if (globalThis.scheduler) D.setImmediate = scheduler.postTask.bind(scheduler);
                        else {
                            var t = [],
                                n = "setimmediate",
                                a = i => {
                                    i.data === n && (i.stopPropagation(), t.shift()())
                                };
                            addEventListener("message", a, !0), D.setImmediate = i => {
                                t.push(i), _e ? postMessage(n) : postMessage(n, "*")
                            }
                        } D.scheduler = function() {
                        D.setImmediate(D.runner)
                    }
                }
                return 0
            },
            rl = (e, r, t, n, a) => {
                D.func = e, D.arg = n;
                var i = D.currentlyRunningMainloop;

                function o() {
                    return i < D.currentlyRunningMainloop ? (Xt(), !1) : !0
                }
                if (D.runner = function() {
                        if (!De) {
                            if (D.queue.length > 0) {
                                var c = Date.now(),
                                    l = D.queue.shift();
                                if (l.func(l.arg), D.remainingBlockers) {
                                    var u = D.remainingBlockers,
                                        _ = u % 1 == 0 ? u - 1 : Math.floor(u);
                                    l.counted ? D.remainingBlockers = _ : (_ = _ + .5, D.remainingBlockers = (8 * u + _) / 9)
                                }
                                if (D.updateStatus(), !o()) return;
                                setTimeout(D.runner, 0);
                                return
                            }
                            if (o()) {
                                if (D.currentFrameNumber = D.currentFrameNumber + 1 | 0, D.timingMode == 1 && D.timingValue > 1 && D.currentFrameNumber % D.timingValue != 0) {
                                    D.scheduler();
                                    return
                                } else D.timingMode == 0 && (D.tickStartTime = sr());
                                D.runIter(e), o() && D.scheduler()
                            }
                        }
                    }, a || (r > 0 ? Pr(0, 1e3 / r) : Pr(1, 1), D.scheduler()), t) throw "unwind"
            },
            D = {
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
                    D.scheduler && (D.scheduler = null, D.currentlyRunningMainloop++, ge())
                },
                resume() {
                    D.currentlyRunningMainloop++;
                    var e = D.timingMode,
                        r = D.timingValue,
                        t = D.func;
                    D.func = null, rl(t, 0, !1, D.arg, !0), Pr(e, r), D.scheduler()
                },
                updateStatus() {
                    if (f.setStatus) {
                        var e = f.statusMessage || "Please wait...",
                            r = D.remainingBlockers ?? 0,
                            t = D.expectedBlockers ?? 0;
                        r ? r < t ? f.setStatus("{message} ({expected - remaining}/{expected})") : f.setStatus(e) : f.setStatus("")
                    }
                },
                init() {},
                runIter(e) {
                    if (!De) {
                        for (var r of D.preMainLoop)
                            if (r() === !1) return;
                        he(e);
                        for (var t of D.postMainLoop) t()
                    }
                },
                nextRAF: 0,
                fakeRequestAnimationFrame(e) {
                    var r = Date.now();
                    if (!D.nextRAF) D.nextRAF = r + 1e3 / 60;
                    else
                        for (; r + 2 >= D.nextRAF;) D.nextRAF += 1e3 / 60;
                    var t = Math.max(D.nextRAF - r, 0);
                    setTimeout(e, t)
                },
                requestAnimationFrame(e) {
                    globalThis.requestAnimationFrame ? requestAnimationFrame(e) : D.fakeRequestAnimationFrame(e)
                }
            },
            tl = e => (ye(), D.requestAnimationFrame(() => {
                ge(), he(e)
            })),
            nl = function(e, r, t) {
                e >>>= 0, r >>>= 0;
                var n = () => q(e)(r);
                t >= 0 ? el(n, t) : tl(n)
            },
            al = () => {};

        function il(e) {
            e >>>= 0, console.error(C(e))
        }

        function ol(e) {
            e >>>= 0, console.log(C(e))
        }

        function sl(e) {
            e >>>= 0, console.warn(C(e))
        }

        function cl(e, r) {
            return e >>>= 0, r >>>= 0, K(C(e, r))
        }
        var ll = [],
            Zp = e => ll.push(e),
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
            Gr = e => {
                if (e.requestPointerLock) e.requestPointerLock();
                else return document.body.requestPointerLock ? -3 : -1;
                return 0
            };

        function an() {
            return F ? W(8, 0, 1) : (k.removeDeferredCalls(Gr), document.exitPointerLock ? (document.exitPointerLock(), 0) : -1)
        }
        var ul = () => {
            throw ye(), "unwind"
        };

        function fl(e) {
            if (oe.xhrs.has(e)) {
                var r = oe.xhrs.get(e);
                oe.xhrs.free(e), r.readyState > 0 && r.readyState < 4 && r.abort()
            }
        }
        var dl = e => e > 2 ? C(e) : e,
            cr = [0, globalThis.document ?? 0, globalThis.window ?? 0],
            ve = e => {
                e = dl(e);
                var r = cr[e] || globalThis.document?.querySelector(e);
                return r
            },
            Le = ve,
            on = (e, r, t) => {
                var n = Le(e);
                if (!n) return -4;
                if (!n.controlTransferredOffscreen) m[r >>> 2 >>> 0] = n.width, m[t >>> 2 >>> 0] = n.height;
                else return -4;
                return 0
            };

        function sn(e, r, t) {
            return F ? W(9, 0, 1, e, r, t) : on(e, r, t)
        }

        function _l(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = Le(e);
            return n ? on(e, r, t) : sn(e, r, t)
        }

        function cn() {
            return F ? W(10, 0, 1) : devicePixelRatio
        }
        var Ur = e => cr.indexOf(e) < 0 ? e.getBoundingClientRect() : {
            left: 0,
            top: 0
        };

        function ln(e, r, t) {
            if (F) return W(11, 0, 1, e, r, t);
            if (e >>>= 0, r >>>= 0, t >>>= 0, e = ve(e), !e) return -4;
            var n = Ur(e);
            return N[r >>> 3 >>> 0] = n.width, N[t >>> 3 >>> 0] = n.height, 0
        }
        var un = (e, r) => {
            N[e >>> 3 >>> 0] = r.timestamp;
            for (var t = 0; t < r.axes.length; ++t) N[e + t * 8 + 16 >>> 3 >>> 0] = r.axes[t];
            for (var t = 0; t < r.buttons.length; ++t) L[e + t + 1040 >>> 0] = r.buttons[t].pressed, N[e + t * 8 + 528 >>> 3 >>> 0] = r.buttons[t].value;
            L[e + 1104 >>> 0] = r.connected, m[e + 1108 >>> 2 >>> 0] = r.index, m[e + 8 >>> 2 >>> 0] = r.axes.length, m[e + 12 >>> 2 >>> 0] = r.buttons.length, G(r.id, e + 1112, 64), G(r.mapping, e + 1176, 64)
        };

        function fn(e, r) {
            return F ? W(12, 0, 1, e, r) : (r >>>= 0, e < 0 || e >= k.lastGamepadState.length ? -5 : k.lastGamepadState[e] ? (un(r, k.lastGamepadState[e]), 0) : -7)
        }
        var ml = () => R.length;

        function pl() {
            return ml()
        }

        function dn() {
            return F ? W(13, 0, 1) : k.lastGamepadState.length
        }
        var _n = e => {
            var r = ["hidden", "visible", "prerender", "unloaded"],
                t = r.indexOf(document.visibilityState);
            L[e >>> 0] = document.hidden, m[e + 4 >>> 2 >>> 0] = t
        };

        function mn(e) {
            return F ? W(14, 0, 1, e) : (e >>>= 0, typeof document.visibilityState > "u" && typeof document.hidden > "u" ? -1 : (_n(e), 0))
        }
        var gl = () => 2,
            vl = () => navigator.hardwareConcurrency;

        function bl(e, r) {
            return e >>>= 0, r >>>= 0, er(C(e, r))
        }
        var Ie = {},
            we = e => {
                var r = Z(e) + 1,
                    t = H(r);
                return t && G(e, t, r), t
            },
            lr = e => {
                var r;
                return (r = /\bwasm-function\[\d+\]:(0x[0-9a-f]+)/.exec(e)) ? +r[1] : (r = /:(\d+):\d+(?:\)|$)/.exec(e)) ? 2147483648 | +r[1] : 0
            },
            pn = e => {
                for (var r of e) {
                    var t = lr(r);
                    t && (Ie[t] = r)
                }
            };

        function hl() {
            var e = Or().split(`
`);
            return e[0] == "Error" && e.shift(), pn(e), Ie.last_addr = lr(e[3]), Ie.last_stack = e, Ie.last_addr
        }

        function ur(e) {
            e >>>= 0;
            var r = Ie[e];
            if (!r) return 0;
            var t, n;
            if (n = /^\s+at .*\.wasm\.(.*) \(.*\)$/.exec(r)) t = n[1];
            else if (n = /^\s+at (.*) \(.*\)$/.exec(r)) t = n[1];
            else if (n = /^(.+?)@/.exec(r)) t = n[1];
            else return 0;
            return z(ur.ret ?? 0), ur.ret = we(t), ur.ret
        }
        var yl = () => performance.now();

        function gn(e, r) {
            return F ? W(15, 0, 1, e, r) : (e >>>= 0, e = ve(e), e ? e.requestPointerLock ? k.canPerformEventHandlerRequests() ? Gr(e) : r ? (k.deferCall(Gr, 2, [e]), 1) : -2 : -1 : -4)
        }

        function wl(e) {
            e >>>= 0;
            var r = R.length;
            return !1
        }
        var xl = ye;

        function fr() {
            if (F) return W(16, 0, 1);
            try {
                if (navigator.getGamepads) return (k.lastGamepadState = navigator.getGamepads()) ? 0 : -1
            } catch {
                navigator.getGamepads = null
            }
            return -1
        }
        var vn = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 256;
            k.focusEvent || (k.focusEvent = H(s));
            var c = u => {
                    var _ = k.getNodeNameForTarget(u.target),
                        b = u.target.id ?? "",
                        x = k.focusEvent;
                    G(_, x + 0, 128), G(b, x + 128, 128), o ? Ce(o, n, a, x, s, r) : q(n)(a, x, r) && u.preventDefault()
                },
                l = {
                    target: ve(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function bn(e, r, t, n, a) {
            return F ? W(17, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, vn(e, r, t, n, 12, "blur", a))
        }
        var hn = (e, r, t) => {
            var n = Le(e);
            if (!n || n.controlTransferredOffscreen) return -4;
            var a = !1;
            if (n.GLctxObject?.GLctx) {
                var i = n.GLctxObject.GLctx.getParameter(2978);
                a = !i[0] && !i[1] && i[2] === n.width && i[3] === n.height
            }
            return n.width = r, n.height = t, a && n.GLctxObject.GLctx.viewport(0, 0, r, t), 0
        };

        function yn(e, r, t) {
            return F ? W(18, 0, 1, e, r, t) : hn(e, r, t)
        }

        function Cl(e, r, t) {
            e >>>= 0;
            var n = Le(e);
            return n ? hn(e, r, t) : yn(e, r, t)
        }

        function wn(e, r, t, n, a) {
            return F ? W(19, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, vn(e, r, t, n, 13, "focus", a))
        }
        var xn = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 1240;
            k.gamepadEvent || (k.gamepadEvent = H(s));
            var c = u => {
                    var _ = k.gamepadEvent;
                    un(_, u.gamepad), o ? Ce(o, n, a, _, s, r) : q(n)(a, _, r) && u.preventDefault()
                },
                l = {
                    target: ve(e),
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function Cn(e, r, t, n) {
            return F ? W(20, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, fr() ? -1 : xn(2, e, r, t, 26, "gamepadconnected", n))
        }

        function Sn(e, r, t, n) {
            return F ? W(21, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, fr() ? -1 : xn(2, e, r, t, 27, "gamepaddisconnected", n))
        }
        var kn = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 160;
            k.keyEvent || (k.keyEvent = H(s));
            var c = u => {
                    var _ = k.keyEvent;
                    N[_ >>> 3 >>> 0] = u.timeStamp;
                    var b = _ >>> 2;
                    m[b + 2 >>> 0] = u.location, L[_ + 12 >>> 0] = u.ctrlKey, L[_ + 13 >>> 0] = u.shiftKey, L[_ + 14 >>> 0] = u.altKey, L[_ + 15 >>> 0] = u.metaKey, L[_ + 16 >>> 0] = u.repeat, m[b + 5 >>> 0] = u.charCode, m[b + 6 >>> 0] = u.keyCode, m[b + 7 >>> 0] = u.which, G(u.key ?? "", _ + 32, 32), G(u.code ?? "", _ + 64, 32), G(u.char ?? "", _ + 96, 32), G(u.locale ?? "", _ + 128, 32), o ? Ce(o, n, a, _, s, r) : q(n)(a, _, r) && u.preventDefault()
                },
                l = {
                    target: ve(e),
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function Tn(e, r, t, n, a) {
            return F ? W(22, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, kn(e, r, t, n, 2, "keydown", a))
        }

        function An(e, r, t, n, a) {
            return F ? W(23, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, kn(e, r, t, n, 3, "keyup", a))
        }
        var Bn = (e, r, t) => {
                N[e >>> 3 >>> 0] = r.timeStamp;
                var n = e >>> 2;
                m[n + 2 >>> 0] = r.screenX, m[n + 3 >>> 0] = r.screenY, m[n + 4 >>> 0] = r.clientX, m[n + 5 >>> 0] = r.clientY, L[e + 24 >>> 0] = r.ctrlKey, L[e + 25 >>> 0] = r.shiftKey, L[e + 26 >>> 0] = r.altKey, L[e + 27 >>> 0] = r.metaKey, ae[n * 2 + 14 >>> 0] = r.button, ae[n * 2 + 15 >>> 0] = r.buttons, m[n + 8 >>> 0] = r.movementX, m[n + 9 >>> 0] = r.movementY;
                var a = Ur(t);
                m[n + 10 >>> 0] = r.clientX - (a.left | 0), m[n + 11 >>> 0] = r.clientY - (a.top | 0)
            },
            $e = (e, r, t, n, a, i, o) => {
                o = k.getTargetThreadForEventCallback(o);
                var s = 64;
                k.mouseEvent || (k.mouseEvent = H(s)), e = ve(e);
                var c = u => {
                        Bn(k.mouseEvent, u, e), o ? Ce(o, n, a, k.mouseEvent, s, r) : q(n)(a, k.mouseEvent, r) && u.preventDefault()
                    },
                    l = {
                        target: e,
                        allowsDeferredCalls: i != "mousemove" && i != "mouseenter" && i != "mouseleave",
                        eventTypeString: i,
                        eventTypeId: a,
                        userData: r,
                        callbackfunc: n,
                        handlerFunc: c,
                        useCapture: t
                    };
                return k.registerOrRemoveHandler(l)
            };

        function En(e, r, t, n, a) {
            return F ? W(24, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, $e(e, r, t, n, 5, "mousedown", a))
        }

        function Fn(e, r, t, n, a) {
            return F ? W(25, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, $e(e, r, t, n, 33, "mouseenter", a))
        }

        function In(e, r, t, n, a) {
            return F ? W(26, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, $e(e, r, t, n, 34, "mouseleave", a))
        }

        function Dn(e, r, t, n, a) {
            return F ? W(27, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, $e(e, r, t, n, 8, "mousemove", a))
        }

        function Mn(e, r, t, n, a) {
            return F ? W(28, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, $e(e, r, t, n, 6, "mouseup", a))
        }
        var Sl = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = l => {
                    o ? Ce(o, n, a, 0, 0, r) : q(n)(a, 0, r) && l.preventDefault()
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

        function On(e, r, t, n, a) {
            return F ? W(29, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, document.body?.requestPointerLock ? (e = ve(e), e ? Sl(e, r, t, n, 38, "pointerlockerror", a) : -4) : -1)
        }
        var dr = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 1552;
            k.touchEvent || (k.touchEvent = H(s)), e = ve(e);
            var c = u => {
                    var _, b = {},
                        x = u.touches;
                    for (let M of x) M.isChanged = M.onTarget = 0, b[M.identifier] = M;
                    for (let M of u.changedTouches) M.isChanged = 1, b[M.identifier] = M;
                    for (let M of u.targetTouches) b[M.identifier].onTarget = 1;
                    var S = k.touchEvent;
                    N[S >>> 3 >>> 0] = u.timeStamp, L[S + 12 >>> 0] = u.ctrlKey, L[S + 13 >>> 0] = u.shiftKey, L[S + 14 >>> 0] = u.altKey, L[S + 15 >>> 0] = u.metaKey;
                    var E = S + 16,
                        h = Ur(e),
                        I = 0;
                    for (let M of Object.values(b)) {
                        var A = E >>> 2;
                        if (m[A + 0 >>> 0] = M.identifier, m[A + 1 >>> 0] = M.screenX, m[A + 2 >>> 0] = M.screenY, m[A + 3 >>> 0] = M.clientX, m[A + 4 >>> 0] = M.clientY, m[A + 5 >>> 0] = M.pageX, m[A + 6 >>> 0] = M.pageY, L[E + 28 >>> 0] = M.isChanged, L[E + 29 >>> 0] = M.onTarget, m[A + 8 >>> 0] = M.clientX - (h.left | 0), m[A + 9 >>> 0] = M.clientY - (h.top | 0), E += 48, ++I > 31) break
                    }
                    m[S + 8 >>> 2 >>> 0] = I, o ? Ce(o, n, a, S, s, r) : q(n)(a, S, r) && u.preventDefault()
                },
                l = {
                    target: e,
                    allowsDeferredCalls: i == "touchstart" || i == "touchend",
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function Rn(e, r, t, n, a) {
            return F ? W(30, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, dr(e, r, t, n, 25, "touchcancel", a))
        }

        function Wn(e, r, t, n, a) {
            return F ? W(31, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, dr(e, r, t, n, 23, "touchend", a))
        }

        function Ln(e, r, t, n, a) {
            return F ? W(32, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, dr(e, r, t, n, 24, "touchmove", a))
        }

        function jn(e, r, t, n, a) {
            return F ? W(33, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, dr(e, r, t, n, 22, "touchstart", a))
        }
        var kl = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 8;
            k.visibilityChangeEvent || (k.visibilityChangeEvent = H(s));
            var c = u => {
                    var _ = k.visibilityChangeEvent;
                    _n(_), o ? Ce(o, n, a, _, s, r) : q(n)(a, _, r) && u.preventDefault()
                },
                l = {
                    target: e,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function Pn(e, r, t, n) {
            return F ? W(34, 0, 1, e, r, t, n) : (e >>>= 0, t >>>= 0, n >>>= 0, cr[1] ? kl(cr[1], e, r, t, 21, "visibilitychange", n) : -4)
        }
        var Tl = (e, r, t, n, a, i, o) => {
            o = k.getTargetThreadForEventCallback(o);
            var s = 96;
            k.wheelEvent || (k.wheelEvent = H(s));
            var c = u => {
                    var _ = k.wheelEvent;
                    Bn(_, u, e), N[_ + 64 >>> 3 >>> 0] = u.deltaX, N[_ + 72 >>> 3 >>> 0] = u.deltaY, N[_ + 80 >>> 3 >>> 0] = u.deltaZ, m[_ + 88 >>> 2 >>> 0] = u.deltaMode, o ? Ce(o, n, a, _, s, r) : q(n)(a, _, r) && u.preventDefault()
                },
                l = {
                    target: e,
                    allowsDeferredCalls: !0,
                    eventTypeString: i,
                    eventTypeId: a,
                    userData: r,
                    callbackfunc: n,
                    handlerFunc: c,
                    useCapture: t
                };
            return k.registerOrRemoveHandler(l)
        };

        function Gn(e, r, t, n, a) {
            return F ? W(35, 0, 1, e, r, t, n, a) : (e >>>= 0, r >>>= 0, n >>>= 0, a >>>= 0, e = ve(e), e ? typeof e.onwheel < "u" ? Tl(e, r, t, n, 9, "wheel", a) : -1 : -4)
        }

        function Al(e, r, t) {
            e >>>= 0, r >>>= 0;
            var n;
            Ie.last_addr == e ? n = Ie.last_stack : (n = Or().split(`
`), n[0] == "Error" && n.shift(), pn(n));
            for (var a = 3; n[a] && lr(n[a]) != e;) ++a;
            for (var i = 0; i < t && n[i + a]; ++i) p[r + i * 4 >>> 2 >>> 0] = lr(n[i + a]);
            return i
        }
        class Un {
            constructor() {
                wr(this, "allocated", [void 0]);
                wr(this, "freelist", [])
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
        var oe = {
            async init() {
                oe.xhrs = new Un
            }
        };

        function Vn(e, r, t, n, a) {
            var i = p[e + 8 >>> 2 >>> 0];
            if (!i) {
                t(e, "no url specified!");
                return
            }
            var o = C(i),
                s = e + 108,
                c = C(s + 0);
            c || (c = "GET");
            var l = p[s + 56 >>> 2 >>> 0],
                u = p[s + 68 >>> 2 >>> 0],
                _ = p[s + 72 >>> 2 >>> 0],
                b = p[s + 76 >>> 2 >>> 0],
                x = p[s + 80 >>> 2 >>> 0],
                S = p[s + 84 >>> 2 >>> 0],
                E = p[s + 88 >>> 2 >>> 0],
                h = p[s + 52 >>> 2 >>> 0],
                I = !!(h & 1),
                A = !!(h & 2),
                M = !!(h & 64),
                $ = u ? C(u) : void 0,
                U = _ ? C(_) : void 0,
                O = new XMLHttpRequest;
            if (O.withCredentials = !!R[s + 60 >>> 0], O._streamData = A, O.open(c, o, !M, $, U), M || (O.timeout = l), O.url_ = o, O.responseType = "arraybuffer", x) {
                var br = C(x);
                O.overrideMimeType(br)
            }
            if (b)
                for (;;) {
                    var B = p[b >>> 2 >>> 0];
                    if (!B) break;
                    var Qe = p[b + 4 >>> 2 >>> 0];
                    if (!Qe) break;
                    b += 8;
                    var mt = C(B),
                        pt = C(Qe);
                    O.setRequestHeader(mt, pt)
                }
            var fe = oe.xhrs.allocate(O);
            p[e >>> 2 >>> 0] = fe;
            var gt = S && E ? R.slice(S, S + E) : null;

            function hr() {
                var X = 0,
                    T = 0;
                O.response && I && p[e + 12 >>> 2 >>> 0] === 0 && (T = O.response.byteLength), T > 0 && (X = $r(p[e + 12 >>> 2 >>> 0], T), R.set(new Uint8Array(O.response), X >>> 0)), p[e + 12 >>> 2 >>> 0] = X, Ae(e + 16, T), Ae(e + 24, 0);
                var y = O.response?.byteLength ?? 0;
                if (y && Ae(e + 32, y), ae[e + 40 >>> 1 >>> 0] = O.readyState, ae[e + 42 >>> 1 >>> 0] = O.status, O.statusText && G(O.statusText, e + 44, 64), M) {
                    var w = we(O.responseURL);
                    p[e + 200 >>> 2 >>> 0] = w
                }
            }
            O.onload = X => {
                oe.xhrs.has(fe) && (hr(), O.status >= 200 && O.status < 300 ? r(e, O, X) : t(e, X))
            }, O.onerror = X => {
                oe.xhrs.has(fe) && (hr(), t(e, X))
            }, O.ontimeout = X => {
                oe.xhrs.has(fe) && t(e, X)
            }, O.onprogress = X => {
                if (oe.xhrs.has(fe))
                    for (var T = I && A ? O.response?.byteLength ?? 0 : 0, y = 8 * 1024 * 1024, w = 0; w < T || !T;) {
                        var j = Math.min(T - w, y),
                            Y = 0;
                        j > 0 && I && A && (Y = $r(p[e + 12 >>> 2 >>> 0], j), R.set(new Uint8Array(O.response, w, j), Y >>> 0)), p[e + 12 >>> 2 >>> 0] = Y, Ae(e + 16, j), Ae(e + 24, X.loaded - T + w), Ae(e + 32, X.total), ae[e + 40 >>> 1 >>> 0] = O.readyState;
                        var J = O.status;
                        if (O.readyState >= 3 && O.status === 0 && X.loaded > 0 && (J = 200), ae[e + 42 >>> 1 >>> 0] = J, O.statusText && G(O.statusText, e + 44, 64), n(e, X), w += j, !T) break
                    }
            }, O.onreadystatechange = X => {
                if (!oe.xhrs.has(fe)) {
                    ge();
                    return
                }
                if (ae[e + 40 >>> 1 >>> 0] = O.readyState, O.readyState >= 2 && (ae[e + 42 >>> 1 >>> 0] = O.status), !M && O.readyState === 2 && O.responseURL.length > 0) {
                    var T = we(O.responseURL);
                    p[e + 200 >>> 2 >>> 0] = T
                }
                a(e, X)
            };
            try {
                O.send(gt)
            } catch (X) {
                t(e, X)
            }
        }
        var Ae = (e, r) => {
            p[e >>> 2 >>> 0] = r;
            var t = p[e >>> 2 >>> 0];
            p[e + 4 >>> 2 >>> 0] = (r - t) / 4294967296
        };

        function Bl(e, r, t, n, a) {
            e >>>= 0, ye();
            var i = e + 108,
                o = p[i + 36 >>> 2 >>> 0],
                s = p[i + 40 >>> 2 >>> 0],
                c = p[i + 44 >>> 2 >>> 0],
                l = p[i + 48 >>> 2 >>> 0],
                u = p[i + 52 >>> 2 >>> 0],
                _ = !!(u & 64);

            function b(A) {
                _ ? A() : he(A)
            }
            var x = (A, M, $) => {
                    ge(), b(() => {
                        o ? q(o)(A) : r?.(A)
                    })
                },
                S = (A, M) => {
                    b(() => {
                        c ? q(c)(A) : n?.(A)
                    })
                },
                E = (A, M) => {
                    ge(), b(() => {
                        s ? q(s)(A) : t?.(A)
                    })
                },
                h = (A, M) => {
                    b(() => {
                        l ? q(l)(A) : a?.(A)
                    })
                },
                I = (A, M, $) => {
                    Vn(A, x, E, S, h)
                };
            return Vn(e, x, E, S, h), e
        }
        var El = () => {
                throw "unwind"
            },
            v, Fl = e => !!(e.dibvbi = e.getExtension("WEBGL_draw_instanced_base_vertex_base_instance")),
            Il = e => !!(e.mdibvbi = e.getExtension("WEBGL_multi_draw_instanced_base_vertex_base_instance")),
            Dl = e => !!(e.extPolygonOffsetClamp = e.getExtension("EXT_polygon_offset_clamp")),
            Ml = e => !!(e.extClipControl = e.getExtension("EXT_clip_control")),
            Ol = e => !!(e.webglPolygonMode = e.getExtension("WEBGL_polygon_mode")),
            Rl = e => !!(e.multiDrawWebgl = e.getExtension("WEBGL_multi_draw")),
            Nn = e => {
                var r = ["EXT_color_buffer_float", "EXT_conservative_depth", "EXT_disjoint_timer_query_webgl2", "EXT_texture_norm16", "NV_shader_noperspective_interpolation", "WEBGL_clip_cull_distance", "EXT_clip_control", "EXT_color_buffer_half_float", "EXT_depth_clamp", "EXT_float_blend", "EXT_polygon_offset_clamp", "EXT_texture_compression_bptc", "EXT_texture_compression_rgtc", "EXT_texture_filter_anisotropic", "KHR_parallel_shader_compile", "OES_texture_float_linear", "WEBGL_blend_func_extended", "WEBGL_compressed_texture_astc", "WEBGL_compressed_texture_etc", "WEBGL_compressed_texture_etc1", "WEBGL_compressed_texture_s3tc", "WEBGL_compressed_texture_s3tc_srgb", "WEBGL_debug_renderer_info", "WEBGL_debug_shaders", "WEBGL_lose_context", "WEBGL_multi_draw", "WEBGL_polygon_mode"];
                return e.getSupportedExtensions()?.filter(t => r.includes(t)) ?? []
            },
            Wl = e => {
                typeof D < "u" && D.preMainLoop.push(e)
            },
            _r = (e, r, t, n, a = R) => {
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
                        for (var c = g.MAX_TEMP_BUFFER_SIZE >> 1, l = new Uint16Array(c), n = 0, u = 0; l[n++] = u, !(n >= c || (l[n++] = u + 1, n >= c) || (l[n++] = u + 2, n >= c) || (l[n++] = u, n >= c) || (l[n++] = u + 2, n >= c) || (l[n++] = u + 3, n >= c));) u += 4;
                        r.GLctx.bufferData(34963, l, 35044), r.GLctx.bindBuffer(34963, null)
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
                            v.bindBuffer(34962, a), _r(34962, 0, n, t.ptr), t.vertexAttribPointerAdaptor.call(v, r, t.size, t.type, t.normalized, t.stride, 0)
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
                    var t = H(8);
                    p[t + 4 >>> 2 >>> 0] = xe();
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
                makeContextCurrent: e => (g.currentContext = g.contexts[e], f.ctx = v = g.currentContext?.GLctx, !(e && !v)),
                getContext: e => g.contexts[e],
                deleteContext: e => {
                    g.currentContext === g.contexts[e] && (g.currentContext = null), typeof k == "object" && k.removeAllHandlersOnTarget(g.contexts[e].GLctx.canvas), g.contexts[e]?.GLctx.canvas && (g.contexts[e].GLctx.canvas.GLctxObject = void 0), z(g.contexts[e].handle), g.contexts[e] = null
                },
                initExtensions: e => {
                    if (e || (e = g.currentContext), !e.initExtensionsDone) {
                        e.initExtensionsDone = !0;
                        var r = e.GLctx;
                        Rl(r), Dl(r), Ml(r), Ol(r), Fl(r), Il(r), e.version >= 2 && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query_webgl2")), (e.version < 2 || !r.disjointTimerQueryExt) && (r.disjointTimerQueryExt = r.getExtension("EXT_disjoint_timer_query"));
                        for (var t of Nn(r)) !t.includes("lose_context") && !t.includes("debug") && r.getExtension(t)
                    }
                }
            },
            Jn = ["default", "low-power", "high-performance"];

        function Ll(e, r) {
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
                    powerPreference: Jn[n],
                    failIfMajorPerformanceCaveat: !!L[r + 12 >>> 0],
                    desynchronized: !!L[r + 33 >>> 0],
                    majorVersion: m[t + 4 >>> 0],
                    minorVersion: m[t + 5 >>> 0],
                    enableExtensionsByDefault: L[r + 24 >>> 0],
                    explicitSwapControl: L[r + 25 >>> 0],
                    proxyContextToMainThread: m[t + 7 >>> 0],
                    renderViaOffscreenBackBuffer: L[r + 32 >>> 0]
                },
                i = Le(e);
            if (!i || a.explicitSwapControl) return 0;
            var o = g.createContext(i, a);
            return o
        }
        var jl = Ll;

        function Pl(e) {
            e >>>= 0, g.currentContext == e && (g.currentContext = 0), g.deleteContext(e)
        }

        function Gl(e, r) {
            if (e >>>= 0, r >>>= 0, !r) return -5;
            if (e = g.contexts[e], !e) return -3;
            var t = e.GLctx?.getContextAttributes();
            if (!t) return -3;
            L[r >>> 0] = t.alpha, L[r + 1 >>> 0] = t.depth, L[r + 2 >>> 0] = t.stencil, L[r + 3 >>> 0] = t.antialias, L[r + 4 >>> 0] = t.premultipliedAlpha, L[r + 5 >>> 0] = t.preserveDrawingBuffer;
            var n = t.powerPreference && Jn.indexOf(t.powerPreference);
            return m[r + 8 >>> 2 >>> 0] = n, L[r + 12 >>> 0] = t.failIfMajorPerformanceCaveat, L[r + 33 >>> 0] = t.desynchronized, m[r + 16 >>> 2 >>> 0] = e.version, m[r + 20 >>> 2 >>> 0] = 0, L[r + 24 >>> 0] = e.attributes.enableExtensionsByDefault, 0
        }

        function Ul(e) {
            e >>>= 0;
            var r = g.makeContextCurrent(e);
            return r ? 0 : -5
        }
        var mr = e => {
                var r = Z(e) + 1,
                    t = nr(r);
                return G(e, t, r), t
            },
            Be = e => p[e >>> 2 >>> 0] + m[e + 4 >>> 2 >>> 0] * 4294967296,
            d = {
                Internals: {
                    jsObjects: [],
                    jsObjectInsert: (e, r) => {
                        e >>>= 0, d.Internals.jsObjects[e] = r
                    },
                    bufferOnUnmaps: [],
                    futures: [],
                    futureInsert: (e, r) => {
                        d.Internals.futures[e] = new Promise(t => r.finally(() => t(e)))
                    }
                },
                getJsObject: e => {
                    if (e) return e >>>= 0, d.Internals.jsObjects[e]
                },
                importJsAdapter: (e, r = 0) => {
                    var t = Uo(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsBindGroup: (e, r = 0) => {
                    var t = Xr(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsBindGroupLayout: (e, r = 0) => {
                    var t = Kr(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsBuffer: (e, r = 0) => {
                    cs(e.mapState === "unmapped");
                    var t = Vo(r);
                    return d.Internals.jsObjectInsert(t, e), t
                },
                importJsCommandBuffer: (e, r = 0) => {
                    var t = Yr(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsCommandEncoder: (e, r = 0) => {
                    var t = Qr(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsComputePassEncoder: (e, r = 0) => {
                    var t = Zr(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsComputePipeline: (e, r = 0) => {
                    var t = et(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsDevice: (e, r = 0) => {
                    var t = lt(r),
                        n = No(r, t);
                    return d.Internals.jsObjectInsert(t, e.queue), d.Internals.jsObjectInsert(n, e), n
                },
                importJsExternalTexture: (e, r = 0) => {
                    var t = jo(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsPipelineLayout: (e, r = 0) => {
                    var t = rt(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsQuerySet: (e, r = 0) => {
                    var t = tt(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsQueue: (e, r = 0) => {
                    var t = lt(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsRenderBundle: (e, r = 0) => {
                    var t = Po(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsRenderBundleEncoder: (e, r = 0) => {
                    var t = Go(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsRenderPassEncoder: (e, r = 0) => {
                    var t = nt(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsRenderPipeline: (e, r = 0) => {
                    var t = at(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsSampler: (e, r = 0) => {
                    var t = it(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsShaderModule: (e, r = 0) => {
                    var t = Jo(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsSurface: (e, r = 0) => {
                    var t = ot(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsTexture: (e, r = 0) => {
                    var t = st(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                importJsTextureView: (e, r = 0) => {
                    var t = ct(r);
                    return d.Internals.jsObjects[t] = e, t
                },
                errorCallback: (e, r, t, n) => {
                    var a = rr(),
                        i = mr(t);
                    q(e)(r, i, n), tr(a)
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
                    texture: d.getJsObject(p[e >>> 2 >>> 0]),
                    mipLevel: p[e + 4 >>> 2 >>> 0],
                    origin: d.makeOrigin3D(e + 8),
                    aspect: d.TextureAspect[m[e + 20 >>> 2 >>> 0]]
                }),
                makeTexelCopyBufferLayout: e => {
                    var r = p[e + 8 >>> 2 >>> 0],
                        t = p[e + 12 >>> 2 >>> 0];
                    return {
                        offset: Be(e),
                        bytesPerRow: r === 4294967295 ? void 0 : r,
                        rowsPerImage: t === 4294967295 ? void 0 : t
                    }
                },
                makeTexelCopyBufferInfo: e => {
                    var r = e + 0,
                        t = d.makeTexelCopyBufferLayout(r);
                    return t.buffer = d.getJsObject(p[e + 16 >>> 2 >>> 0]), t
                },
                makePassTimestampWrites: e => {
                    if (e !== 0) return {
                        querySet: d.getJsObject(p[e + 4 >>> 2 >>> 0]),
                        beginningOfPassWriteIndex: p[e + 8 >>> 2 >>> 0],
                        endOfPassWriteIndex: p[e + 12 >>> 2 >>> 0]
                    }
                },
                makePipelineConstants: (e, r) => {
                    if (e) {
                        for (var t = {}, n = 0; n < e; ++n) {
                            var a = r + 24 * n,
                                i = d.makeStringFromStringView(a + 4);
                            t[i] = N[a + 16 >>> 3 >>> 0]
                        }
                        return t
                    }
                },
                makePipelineLayout: e => e ? d.getJsObject(e) : "auto",
                makeComputeState: e => {
                    if (e) {
                        var r = {
                            module: d.getJsObject(p[e + 4 >>> 2 >>> 0]),
                            constants: d.makePipelineConstants(p[e + 16 >>> 2 >>> 0], p[e + 20 >>> 2 >>> 0]),
                            entryPoint: d.makeStringFromOptionalStringView(e + 8)
                        };
                        return r
                    }
                },
                makeComputePipelineDesc: e => {
                    var r = {
                        label: d.makeStringFromOptionalStringView(e + 4),
                        layout: d.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        compute: d.makeComputeState(e + 16)
                    };
                    return r
                },
                makeRenderPipelineDesc: e => {
                    function r(h) {
                        if (h) return {
                            topology: d.PrimitiveTopology[m[h + 4 >>> 2 >>> 0]],
                            stripIndexFormat: d.IndexFormat[m[h + 8 >>> 2 >>> 0]],
                            frontFace: d.FrontFace[m[h + 12 >>> 2 >>> 0]],
                            cullMode: d.CullMode[m[h + 16 >>> 2 >>> 0]],
                            unclippedDepth: !!p[h + 20 >>> 2 >>> 0]
                        }
                    }

                    function t(h) {
                        if (h) return {
                            operation: d.BlendOperation[m[h >>> 2 >>> 0]],
                            srcFactor: d.BlendFactor[m[h + 4 >>> 2 >>> 0]],
                            dstFactor: d.BlendFactor[m[h + 8 >>> 2 >>> 0]]
                        }
                    }

                    function n(h) {
                        if (h) return {
                            alpha: t(h + 12),
                            color: t(h + 0)
                        }
                    }

                    function a(h) {
                        var I = d.TextureFormat[m[h + 4 >>> 2 >>> 0]];
                        return I ? {
                            format: I,
                            blend: n(p[h + 8 >>> 2 >>> 0]),
                            writeMask: p[h + 16 >>> 2 >>> 0]
                        } : void 0
                    }

                    function i(h, I) {
                        for (var A = [], M = 0; M < h; ++M) A.push(a(I + 24 * M));
                        return A
                    }

                    function o(h) {
                        return {
                            compare: d.CompareFunction[m[h >>> 2 >>> 0]],
                            failOp: d.StencilOperation[m[h + 4 >>> 2 >>> 0]],
                            depthFailOp: d.StencilOperation[m[h + 8 >>> 2 >>> 0]],
                            passOp: d.StencilOperation[m[h + 12 >>> 2 >>> 0]]
                        }
                    }

                    function s(h) {
                        if (h) return {
                            format: d.TextureFormat[m[h + 4 >>> 2 >>> 0]],
                            depthWriteEnabled: !!p[h + 8 >>> 2 >>> 0],
                            depthCompare: d.CompareFunction[m[h + 12 >>> 2 >>> 0]],
                            stencilFront: o(h + 16),
                            stencilBack: o(h + 32),
                            stencilReadMask: p[h + 48 >>> 2 >>> 0],
                            stencilWriteMask: p[h + 52 >>> 2 >>> 0],
                            depthBias: m[h + 56 >>> 2 >>> 0],
                            depthBiasSlopeScale: te[h + 60 >>> 2 >>> 0],
                            depthBiasClamp: te[h + 64 >>> 2 >>> 0]
                        }
                    }

                    function c(h) {
                        return {
                            format: d.VertexFormat[m[h + 4 >>> 2 >>> 0]],
                            offset: Be(h + 8),
                            shaderLocation: p[h + 16 >>> 2 >>> 0]
                        }
                    }

                    function l(h, I) {
                        for (var A = [], M = 0; M < h; ++M) A.push(c(I + M * 24));
                        return A
                    }

                    function u(h) {
                        if (h) {
                            var I = d.VertexStepMode[m[h + 4 >>> 2 >>> 0]],
                                A = p[h + 16 >>> 2 >>> 0];
                            return !I && !A ? null : {
                                arrayStride: Be(h + 8),
                                stepMode: I,
                                attributes: l(A, p[h + 20 >>> 2 >>> 0])
                            }
                        }
                    }

                    function _(h, I) {
                        if (h) {
                            for (var A = [], M = 0; M < h; ++M) A.push(u(I + M * 24));
                            return A
                        }
                    }

                    function b(h) {
                        if (h) {
                            var I = {
                                module: d.getJsObject(p[h + 4 >>> 2 >>> 0]),
                                constants: d.makePipelineConstants(p[h + 16 >>> 2 >>> 0], p[h + 20 >>> 2 >>> 0]),
                                buffers: _(p[h + 24 >>> 2 >>> 0], p[h + 28 >>> 2 >>> 0]),
                                entryPoint: d.makeStringFromOptionalStringView(h + 8)
                            };
                            return I
                        }
                    }

                    function x(h) {
                        if (h) return {
                            count: p[h + 4 >>> 2 >>> 0],
                            mask: p[h + 8 >>> 2 >>> 0],
                            alphaToCoverageEnabled: !!p[h + 12 >>> 2 >>> 0]
                        }
                    }

                    function S(h) {
                        if (h) {
                            var I = {
                                module: d.getJsObject(p[h + 4 >>> 2 >>> 0]),
                                constants: d.makePipelineConstants(p[h + 16 >>> 2 >>> 0], p[h + 20 >>> 2 >>> 0]),
                                targets: i(p[h + 24 >>> 2 >>> 0], p[h + 28 >>> 2 >>> 0]),
                                entryPoint: d.makeStringFromOptionalStringView(h + 8)
                            };
                            return I
                        }
                    }
                    var E = {
                        label: d.makeStringFromOptionalStringView(e + 4),
                        layout: d.makePipelineLayout(p[e + 12 >>> 2 >>> 0]),
                        vertex: b(e + 16),
                        primitive: r(e + 48),
                        depthStencil: s(p[e + 72 >>> 2 >>> 0]),
                        multisample: x(e + 76),
                        fragment: S(p[e + 92 >>> 2 >>> 0])
                    };
                    return E
                },
                fillLimitStruct: (e, r) => {
                    var t = p[r >>> 2 >>> 0];

                    function n(s, c, l, u = 0) {
                        var _ = e[s] ?? u;
                        p[c + l >>> 2 >>> 0] = _
                    }

                    function a(s, c, l, u = 0) {
                        var _ = e[s] ?? u;
                        Ae(c + l, _)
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
                        n = we(t),
                        a = Z(e.vendor);
                    d.setStringView(r + 4, n, a), n += a;
                    var i = Z(e.architecture);
                    d.setStringView(r + 12, n, i), n += i;
                    var o = Z(e.device);
                    d.setStringView(r + 20, n, o), n += o;
                    var s = Z(e.description);
                    d.setStringView(r + 28, n, s), n += s, m[r + 36 >>> 2 >>> 0] = 2;
                    var c = e.isFallbackAdapter ? 3 : 4;
                    m[r + 40 >>> 2 >>> 0] = c, p[r + 44 >>> 2 >>> 0] = 0, p[r + 48 >>> 2 >>> 0] = 0, d.iterateExtensions(r, {
                        327739: l => {
                            let u = 0,
                                _ = 0;
                            if (e.subgroupMatrixConfigs) {
                                u = e.subgroupMatrixConfigs.length, _ = H(u * 28);
                                for (const [b, x] of e.subgroupMatrixConfigs.entries()) {
                                    const S = _ + b * 28,
                                        E = d.SubgroupMatrixComponentType.indexOf(x.componentType),
                                        h = d.SubgroupMatrixComponentType.indexOf(x.resultComponentType);
                                    m[S >>> 2 >>> 0] = E, m[S + 4 >>> 2 >>> 0] = h, p[S + 8 >>> 2 >>> 0] = x.M, p[S + 12 >>> 2 >>> 0] = x.N, p[S + 16 >>> 2 >>> 0] = x.K
                                }
                            }
                            p[l + 12 >>> 2 >>> 0] = _, p[l + 8 >>> 2 >>> 0] = u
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

        function Vl() {
            return d.preinitializedDeviceId === void 0 && (d.preinitializedDeviceId = d.importJsDevice(f.preinitializedWebGPUDevice), qr(d.preinitializedDeviceId)), qr(d.preinitializedDeviceId), d.preinitializedDeviceId
        }
        var pr = new Un,
            le = {
                socketEvent: null,
                getSocket(e) {
                    return pr.has(e) ? pr.get(e) : 0
                },
                getSocketEvent(e) {
                    return this.socketEvent || (this.socketEvent = H(520)), p[this.socketEvent >>> 2 >>> 0] = e, this.socketEvent
                }
            };

        function Hn(e, r, t) {
            if (F) return W(36, 0, 1, e, r, t);
            t >>>= 0;
            var n = le.getSocket(e);
            if (!n) return -3;
            var a = t ? C(t) : void 0;
            return t ? n.close(r || void 0, C(t)) : r ? n.close(r) : n.close(), 0
        }

        function zn(e) {
            if (F) return W(37, 0, 1, e);
            var r = le.getSocket(e);
            return r ? (r.onopen = r.onerror = r.onclose = r.onmessage = null, pr.free(e), 0) : -3
        }

        function $n(e) {
            if (F) return W(38, 0, 1, e);
            if (e >>>= 0, !globalThis.WebSocket) return -1;
            if (!e) return -5;
            var r = C(p[e >>> 2 >>> 0]),
                t = p[e + 4 >>> 2 >>> 0],
                n = t ? new WebSocket(r, C(t).split(",")) : new WebSocket(r);
            n.binaryType = "arraybuffer";
            var a = pr.allocate(n);
            return a
        }

        function qn(e, r, t) {
            if (F) return W(39, 0, 1, e, r, t);
            r >>>= 0;
            var n = le.getSocket(e);
            return n ? (n.send(R.slice(r, r + t)), 0) : -3
        }

        function Xn(e, r) {
            if (F) return W(40, 0, 1, e, r);
            r >>>= 0;
            var t = le.getSocket(e);
            if (!t) return -3;
            var n = C(r);
            return t.send(n), 0
        }

        function Kn(e, r, t, n) {
            if (F) return W(41, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = le.getSocket(e);
            return a ? (a.onclose = i => {
                var o = le.getSocketEvent(e);
                L[o + 4 >>> 0] = i.wasClean, ae[o + 6 >>> 1 >>> 0] = i.code, G(i.reason, o + 8, 512), q(t)(0, o, r)
            }, 0) : -3
        }

        function Yn(e, r, t, n) {
            if (F) return W(42, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = le.getSocket(e);
            return a ? (a.onerror = i => {
                var o = le.getSocketEvent(e);
                q(t)(0, o, r)
            }, 0) : -3
        }

        function Qn(e, r, t, n) {
            if (F) return W(43, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = le.getSocket(e);
            return a ? (a.onmessage = i => {
                var o = typeof i.data == "string";
                if (o) var s = we(i.data),
                    c = Z(i.data) + 1;
                else {
                    var c = i.data.byteLength,
                        s = H(c);
                    L.set(new Uint8Array(i.data), s >>> 0)
                }
                var l = le.getSocketEvent(e);
                p[l + 4 >>> 2 >>> 0] = s, m[l + 8 >>> 2 >>> 0] = c, L[l + 12 >>> 0] = o, q(t)(0, l, r), z(s)
            }, 0) : -3
        }

        function Zn(e, r, t, n) {
            if (F) return W(44, 0, 1, e, r, t, n);
            r >>>= 0, t >>>= 0, n >>>= 0;
            var a = le.getSocket(e);
            return a ? (a.onopen = i => {
                var o = le.getSocketEvent(e);
                q(t)(0, o, r)
            }, 0) : -3
        }
        var qe = e => {
            qe.shown || (qe.shown = {}), qe.shown[e] || (qe.shown[e] = 1, K(e))
        };

        function Nl(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = d.getJsObject(e);
            t == 4294967295 && (t = void 0);
            var a;
            try {
                a = n.getMappedRange(r, t)
            } catch {
                return 0
            }
            var i = es(16, a.byteLength);
            return R.set(new Uint8Array(a), i >>> 0), d.Internals.bufferOnUnmaps[e].push(() => z(i)), i
        }
        var Jl = function(e, r, t, n, a) {
            e >>>= 0, r = Q(r), t = Q(t), n >>>= 0, a >>>= 0;
            var i = d.getJsObject(e);
            d.Internals.bufferOnUnmaps[e] = [], a == 4294967295 && (a = void 0), ye(), d.Internals.futureInsert(r, i.mapAsync(t, n, a).then(() => {
                ge(), he(() => {
                    ut(r, 1, 0)
                })
            }, o => {
                ge(), he(() => {
                    var s = rr(),
                        c = mr(o.message),
                        l = o.name === "AbortError" ? 4 : o.name === "OperationError" ? 3 : 0;
                    ut(r, l, c), delete d.Internals.bufferOnUnmaps[e]
                })
            }))
        };

        function Hl(e) {
            e >>>= 0;
            var r = d.getJsObject(e),
                t = d.Internals.bufferOnUnmaps[e];
            if (t) {
                for (var n = 0; n < t.length; ++n) t[n]();
                delete d.Internals.bufferOnUnmaps[e], r.unmap()
            }
        }

        function zl(e) {
            e >>>= 0, delete d.Internals.jsObjects[e]
        }

        function $l(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = !!p[r + 32 >>> 2 >>> 0],
                a = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    usage: p[r + 16 >>> 2 >>> 0],
                    size: Be(r + 24),
                    mappedAtCreation: n
                },
                i = d.getJsObject(e),
                o;
            try {
                o = i.createBuffer(a)
            } catch {
                return !1
            }
            return d.Internals.jsObjectInsert(t, o), n && (d.Internals.bufferOnUnmaps[t] = []), !0
        }

        function ql(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = p[r >>> 2 >>> 0],
                a = m[n + 4 >>> 2 >>> 0],
                i = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    code: ""
                };
            switch (a) {
                case 2: {
                    i.code = d.makeStringFromStringView(n + 8);
                    break
                }
            }
            var o = d.getJsObject(e);
            d.Internals.jsObjectInsert(t, o.createShaderModule(i))
        }
        var Xl = e => {
                const r = d.getJsObject(e);
                r.onuncapturederror = null, r.destroy()
            },
            Kl = {
                rgba8unorm: 22,
                bgra8unorm: 27
            },
            Yl = () => {
                var e = navigator.gpu.getPreferredCanvasFormat();
                return Kl[e]
            },
            Ql = {
                error: 1,
                warning: 2,
                info: 3
            },
            Zl = function(e, r, t) {
                e >>>= 0, r = Q(r), t >>>= 0;
                var n = d.getJsObject(e);
                ye(), d.Internals.futureInsert(r, n.getCompilationInfo().then(a => {
                    ge(), he(() => {
                        const i = a.messages.length;
                        if (p[t + 4 >>> 2 >>> 0] = i, i) {
                            for (var o = 1, s = [], c = 0; c < i; ++c) {
                                var l = Z(a.messages[c].message);
                                o += l, s.push(l)
                            }
                            var u = H(o),
                                _ = H(48 * i);
                            p[t + 8 >>> 2 >>> 0] = _;
                            for (var b = H(32 * i), c = 0; c < i; ++c) {
                                var x = a.messages[c],
                                    S = _ + 48 * c,
                                    E = b + 32 * c;
                                d.setStringView(S + 4, u, s[c]), p[S >>> 2 >>> 0] = E, m[S + 12 >>> 2 >>> 0] = Ql[x.type], ee[S + 16 >>> 3 >>> 0] = BigInt(x.lineNum), ee[S + 24 >>> 3 >>> 0] = BigInt(x.linePos), ee[S + 32 >>> 3 >>> 0] = BigInt(x.offset), ee[S + 40 >>> 3 >>> 0] = BigInt(x.length), p[E >>> 2 >>> 0] = 0, m[E + 4 >>> 2 >>> 0] = 327743, ee[E + 8 >>> 3 >>> 0] = BigInt(x.linePos), ee[E + 16 >>> 3 >>> 0] = BigInt(x.offset), ee[E + 24 >>> 3 >>> 0] = BigInt(x.length), G(x.message, u, s[c] + 1), u += s[c]
                            }
                        }
                        Ho(r, 1, t)
                    })
                }, () => {
                    Oe("Unexpected failure in GPUShaderModule.getCompilationInfo().")
                }))
            },
            Vr = {},
            eu = () => Ne,
            Xe = () => {
                if (!Xe.strings) {
                    var e = (globalThis.navigator?.language ?? "C").replace("-", "_") + ".UTF-8",
                        r = {
                            USER: "web_user",
                            LOGNAME: "web_user",
                            PATH: "/",
                            PWD: "/",
                            HOME: "/home/web_user",
                            LANG: e,
                            _: eu()
                        };
                    for (var t in Vr) Vr[t] === void 0 ? delete r[t] : r[t] = Vr[t];
                    var n = [];
                    for (var t in r) n.push(`${t}=${r[t]}`);
                    Xe.strings = n
                }
                return Xe.strings
            };

        function ea(e, r) {
            if (F) return W(45, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var t = 0,
                n = 0;
            for (var a of Xe()) {
                var i = r + t;
                p[e + n >>> 2 >>> 0] = i, t += G(a, i, 1 / 0) + 1, n += 4
            }
            return 0
        }

        function ra(e, r) {
            if (F) return W(46, 0, 1, e, r);
            e >>>= 0, r >>>= 0;
            var t = Xe();
            p[e >>> 2 >>> 0] = t.length;
            var n = 0;
            for (var a of t) n += Z(a) + 1;
            return p[r >>> 2 >>> 0] = n, 0
        }

        function ta(e, r, t, n, a) {
            return F ? W(47, 0, 1, e, r, t, n, a) : (r >>>= 0, t >>>= 0, n = Q(n), a >>>= 0, 52)
        }
        var ru = e => v.activeTexture(e),
            tu = ru,
            nu = (e, r) => {
                v.attachShader(g.programs[e], g.shaders[r])
            },
            au = nu;

        function iu(e, r, t) {
            t >>>= 0, v.bindAttribLocation(g.programs[e], r, C(t))
        }
        var ou = iu,
            su = (e, r) => {
                if (r && !g.buffers[r]) {
                    var t = v.createBuffer();
                    t.name = r, g.buffers[r] = t
                }
                e == 34962 ? v.currentArrayBufferBinding = r : e == 34963 && (v.currentElementArrayBufferBinding = r), e == 35051 ? v.currentPixelPackBufferBinding = r : e == 35052 && (v.currentPixelUnpackBufferBinding = r), v.bindBuffer(e, g.buffers[r])
            },
            cu = su,
            lu = (e, r, t) => {
                v.bindBufferBase(e, r, g.buffers[t])
            },
            uu = lu;

        function fu(e, r, t, n, a) {
            n >>>= 0, a >>>= 0, v.bindBufferRange(e, r, g.buffers[t], n, a)
        }
        var du = fu,
            _u = (e, r) => {
                v.bindFramebuffer(e, g.framebuffers[r])
            },
            mu = _u,
            pu = (e, r) => {
                v.bindRenderbuffer(e, g.renderbuffers[r])
            },
            gu = pu,
            vu = (e, r) => {
                v.bindTexture(e, g.textures[r])
            },
            bu = vu,
            hu = e => {
                v.bindVertexArray(g.vaos[e]);
                var r = v.getParameter(34965);
                v.currentElementArrayBufferBinding = r ? r.name | 0 : 0
            },
            yu = hu,
            wu = (e, r) => v.blendFunc(e, r),
            xu = wu,
            Cu = (e, r, t, n) => v.blendFuncSeparate(e, r, t, n),
            Su = Cu,
            ku = (e, r, t, n, a, i, o, s, c, l) => v.blitFramebuffer(e, r, t, n, a, i, o, s, c, l),
            Tu = ku;

        function Au(e, r, t, n) {
            r >>>= 0, t >>>= 0, v.bufferData(e, t ? R.subarray(t >>> 0, t + r >>> 0) : r, n)
        }
        var Bu = Au;

        function Eu(e, r, t, n) {
            return r >>>= 0, t >>>= 0, n >>>= 0, _r(e, r, t, n)
        }
        var Fu = Eu,
            Iu = e => v.checkFramebufferStatus(e),
            Du = Iu,
            Mu = e => v.clear(e),
            Ou = Mu,
            Ru = (e, r, t, n) => v.clearBufferfi(e, r, t, n),
            Wu = Ru;

        function Lu(e, r, t) {
            t >>>= 0, v.clearBufferfv(e, r, te, t >>> 2)
        }
        var ju = Lu;

        function Pu(e, r, t) {
            t >>>= 0, v.clearBufferiv(e, r, m, t >>> 2)
        }
        var Gu = Pu,
            Uu = (e, r, t, n) => v.clearColor(e, r, t, n),
            Vu = Uu,
            Nu = e => v.clearDepth(e),
            Ju = Nu,
            Hu = e => v.clearStencil(e),
            zu = Hu;

        function $u(e, r, t) {
            return e >>>= 0, t = Number(t), v.clientWaitSync(g.syncs[e], r, t)
        }
        var qu = $u,
            Xu = (e, r) => {
                v.extClipControl.clipControlEXT(e, r)
            },
            Ku = Xu,
            Yu = (e, r, t, n) => {
                v.colorMask(!!e, !!r, !!t, !!n)
            },
            Qu = Yu,
            Zu = e => {
                v.compileShader(g.shaders[e])
            },
            ef = Zu;

        function rf(e, r, t, n, a, i, o, s) {
            if (s >>>= 0, v.currentPixelUnpackBufferBinding || !o) {
                v.compressedTexImage2D(e, r, t, n, a, i, o, s);
                return
            }
            v.compressedTexImage2D(e, r, t, n, a, i, R.subarray(s >>> 0, s + o >>> 0))
        }
        var tf = rf;

        function nf(e, r, t, n, a, i, o, s, c) {
            c >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexImage3D(e, r, t, n, a, i, o, s, c) : v.compressedTexImage3D(e, r, t, n, a, i, o, R, c, s)
        }
        var af = nf;

        function of(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding || !s) {
                v.compressedTexSubImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            v.compressedTexSubImage2D(e, r, t, n, a, i, o, R.subarray(c >>> 0, c + s >>> 0))
        }
        var sf = of;

        function cf(e, r, t, n, a, i, o, s, c, l, u) {
            u >>>= 0, v.currentPixelUnpackBufferBinding ? v.compressedTexSubImage3D(e, r, t, n, a, i, o, s, c, l, u) : v.compressedTexSubImage3D(e, r, t, n, a, i, o, s, c, R, u, l)
        }
        var lf = cf,
            uf = (e, r, t, n, a, i, o, s) => v.copyTexSubImage2D(e, r, t, n, a, i, o, s),
            ff = uf,
            df = () => {
                var e = g.getNewId(g.programs),
                    r = v.createProgram();
                return r.name = e, r.maxUniformLength = r.maxAttributeLength = r.maxUniformBlockNameLength = 0, r.uniformIdCounter = 1, g.programs[e] = r, e
            },
            _f = df,
            mf = e => {
                var r = g.getNewId(g.shaders);
                return g.shaders[r] = v.createShader(e), r
            },
            pf = mf,
            gf = e => v.cullFace(e),
            vf = gf;

        function bf(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.buffers[n];
                a && (v.deleteBuffer(a), a.name = 0, g.buffers[n] = null, n == v.currentArrayBufferBinding && (v.currentArrayBufferBinding = 0), n == v.currentElementArrayBufferBinding && (v.currentElementArrayBufferBinding = 0), n == v.currentPixelPackBufferBinding && (v.currentPixelPackBufferBinding = 0), n == v.currentPixelUnpackBufferBinding && (v.currentPixelUnpackBufferBinding = 0))
            }
        }
        var hf = bf;

        function yf(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; ++t) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.framebuffers[n];
                a && (v.deleteFramebuffer(a), a.name = 0, g.framebuffers[n] = null)
            }
        }
        var wf = yf,
            xf = e => {
                if (e) {
                    var r = g.programs[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteProgram(r), r.name = 0, g.programs[e] = null
                }
            },
            Cf = xf;

        function Sf(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.renderbuffers[n];
                a && (v.deleteRenderbuffer(a), a.name = 0, g.renderbuffers[n] = null)
            }
        }
        var kf = Sf,
            Tf = e => {
                if (e) {
                    var r = g.shaders[e];
                    if (!r) {
                        g.recordError(1281);
                        return
                    }
                    v.deleteShader(r), g.shaders[e] = null
                }
            },
            Af = Tf;

        function Bf(e) {
            if (e >>>= 0, !!e) {
                var r = g.syncs[e];
                if (!r) {
                    g.recordError(1281);
                    return
                }
                v.deleteSync(r), r.name = 0, g.syncs[e] = null
            }
        }
        var Ef = Bf;

        function Ff(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0],
                    a = g.textures[n];
                a && (v.deleteTexture(a), a.name = 0, g.textures[n] = null)
            }
        }
        var If = Ff;

        function Df(e, r) {
            r >>>= 0;
            for (var t = 0; t < e; t++) {
                var n = m[r + t * 4 >>> 2 >>> 0];
                v.deleteVertexArray(g.vaos[n]), g.vaos[n] = null
            }
        }
        var Mf = Df,
            Of = e => v.depthFunc(e),
            Rf = Of,
            Wf = e => {
                v.depthMask(!!e)
            },
            Lf = Wf,
            jf = e => v.disable(e),
            Pf = jf,
            Gf = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !1, v.disableVertexAttribArray(e)
            },
            Uf = Gf,
            Vf = (e, r, t) => {
                g.preDrawHandleClientVertexAttribBindings(r + t), v.drawArrays(e, r, t), g.postDrawHandleClientVertexAttribBindings()
            },
            Nf = Vf,
            Jf = (e, r, t, n) => {
                v.drawArraysInstanced(e, r, t, n)
            },
            Hf = Jf,
            Nr = [];

        function zf(e, r) {
            r >>>= 0;
            for (var t = Nr[e], n = 0; n < e; n++) t[n] = m[r + n * 4 >>> 2 >>> 0];
            v.drawBuffers(t)
        }
        var $f = zf;

        function qf(e, r, t, n) {
            n >>>= 0;
            var a, i = 0;
            if (!v.currentElementArrayBufferBinding) {
                var o = g.calcBufLength(1, t, 0, r);
                if (a = g.getTempIndexBuffer(o), v.bindBuffer(34963, a), _r(34963, 0, o, n), r > 0)
                    for (var s = 0; s < g.currentContext.maxVertexAttribs; ++s) {
                        var c = g.currentContext.clientBuffers[s];
                        if (c.clientside && c.enabled) {
                            let l;
                            switch (t) {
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
                            i = new l(R.buffer, n, r).reduce((u, _) => Math.max(u, _)) + 1;
                            break
                        }
                    }
                n = 0
            }
            g.preDrawHandleClientVertexAttribBindings(i), v.drawElements(e, r, t, n), g.postDrawHandleClientVertexAttribBindings(r), v.currentElementArrayBufferBinding || v.bindBuffer(34963, null)
        }
        var Xf = qf;

        function Kf(e, r, t, n, a) {
            n >>>= 0, v.drawElementsInstanced(e, r, t, n, a)
        }
        var Yf = Kf,
            Qf = e => v.enable(e),
            Zf = Qf,
            ed = e => {
                var r = g.currentContext.clientBuffers[e];
                r.enabled = !0, v.enableVertexAttribArray(e)
            },
            rd = ed;

        function td(e, r) {
            var t = v.fenceSync(e, r);
            if (t) {
                var n = g.getNewId(g.syncs);
                return t.name = n, g.syncs[n] = t, n
            }
            return 0
        }
        var nd = td,
            ad = (e, r, t, n) => {
                v.framebufferRenderbuffer(e, r, t, g.renderbuffers[n])
            },
            id = ad,
            od = (e, r, t, n, a) => {
                v.framebufferTexture2D(e, r, t, g.textures[n], a)
            },
            sd = od,
            cd = (e, r, t, n, a) => {
                v.framebufferTextureLayer(e, r, g.textures[t], n, a)
            },
            ld = cd;

        function ud(e, r) {
            r >>>= 0, g.genObject(e, r, "createBuffer", g.buffers)
        }
        var fd = ud;

        function dd(e, r) {
            r >>>= 0, g.genObject(e, r, "createFramebuffer", g.framebuffers)
        }
        var _d = dd;

        function md(e, r) {
            r >>>= 0, g.genObject(e, r, "createRenderbuffer", g.renderbuffers)
        }
        var pd = md;

        function gd(e, r) {
            r >>>= 0, g.genObject(e, r, "createTexture", g.textures)
        }
        var vd = gd;

        function bd(e, r) {
            r >>>= 0, g.genObject(e, r, "createVertexArray", g.vaos)
        }
        var hd = bd,
            yd = e => v.generateMipmap(e),
            wd = yd,
            xd = (e, r, t, n, a, i, o, s) => {
                r = g.programs[r];
                var c = v[e](r, t);
                if (c) {
                    var l = s && G(c.name, s, n);
                    a && (m[a >>> 2 >>> 0] = l), i && (m[i >>> 2 >>> 0] = c.size), o && (m[o >>> 2 >>> 0] = c.type)
                }
            };

        function Cd(e, r, t, n, a, i, o) {
            return n >>>= 0, a >>>= 0, i >>>= 0, o >>>= 0, xd("getActiveUniform", e, r, t, n, a, i, o)
        }
        var Sd = Cd;

        function kd(e, r, t, n) {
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
        var Td = kd,
            Ad = () => {
                var e = v.getError() || g.lastError;
                return g.lastError = 0, e
            },
            Bd = Ad,
            na = () => {
                var e = Nn(v);
                return e = e.concat(e.map(r => "GL_" + r)), e
            },
            Ed = (e, r, t) => {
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
                        n = na().length;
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
                                        te[r + o * 4 >>> 2 >>> 0] = i[o];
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
                        Ae(r, n);
                        break;
                    case 0:
                        m[r >>> 2 >>> 0] = n;
                        break;
                    case 2:
                        te[r >>> 2 >>> 0] = n;
                        break;
                    case 4:
                        L[r >>> 0] = n ? 1 : 0;
                        break
                }
            };

        function Fd(e, r) {
            return r >>>= 0, Ed(e, r, 0)
        }
        var Id = Fd;

        function Dd(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = v.getProgramInfoLog(g.programs[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && n ? G(a, n, r) : 0;
            t && (m[t >>> 2 >>> 0] = i)
        }
        var Md = Dd;

        function Od(e, r, t) {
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
        var Rd = Od;

        function Wd(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = v.getShaderInfoLog(g.shaders[e]);
            a === null && (a = "(unknown error)");
            var i = r > 0 && n ? G(a, n, r) : 0;
            t && (m[t >>> 2 >>> 0] = i)
        }
        var Ld = Wd;

        function jd(e, r, t) {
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
        var Pd = jd;

        function Gd(e) {
            var r = g.stringCache[e];
            if (!r) {
                switch (e) {
                    case 7939:
                        r = we(na().join(" "));
                        break;
                    case 7936:
                    case 7937:
                    case 37445:
                    case 37446:
                        var t = v.getParameter(e);
                        t || g.recordError(1280), r = t ? we(t) : 0;
                        break;
                    case 7938:
                        var n = v.getParameter(7938),
                            a = `OpenGL ES 2.0 (${n})`;
                        a = `OpenGL ES 3.0 (${n})`, r = we(a);
                        break;
                    case 35724:
                        var i = v.getParameter(35724),
                            o = /^WebGL GLSL ES ([0-9]\.[0-9][0-9]?)(?:$| .*)/,
                            s = i.match(o);
                        s !== null && (s[1].length == 3 && (s[1] = s[1] + "0"), i = `OpenGL ES GLSL ES ${s[1]} (${i})`), r = we(i);
                        break;
                    default:
                        g.recordError(1280)
                }
                g.stringCache[e] = r
            }
            return r
        }
        var Ud = Gd;

        function Vd(e, r) {
            return r >>>= 0, v.getUniformBlockIndex(g.programs[e], C(r))
        }
        var Nd = Vd,
            Jd = e => parseInt(e),
            aa = e => e.slice(-1) == "]" && e.lastIndexOf("["),
            Hd = e => {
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
                            l = aa(s),
                            u = l > 0 ? s.slice(0, l) : s,
                            _ = e.uniformIdCounter;
                        for (e.uniformIdCounter += c, t[u] = [c, _], a = 0; a < c; ++a) r[_] = a, e.uniformArrayNamesById[_++] = u
                    }
                }
            };

        function zd(e, r) {
            if (r >>>= 0, r = C(r), e = g.programs[e]) {
                Hd(e);
                var t = e.uniformLocsById,
                    n = 0,
                    a = r,
                    i = aa(r);
                i > 0 && (n = Jd(r.slice(i + 1)) >>> 0, a = r.slice(0, i));
                var o = e.uniformSizeAndIdsByName[a];
                if (o && n < o[0] && (n += o[1], t[n] = t[n] || v.getUniformLocation(e, r))) return n
            } else g.recordError(1281);
            return -1
        }
        var $d = zd;

        function qd(e, r, t) {
            t >>>= 0;
            for (var n = Nr[r], a = 0; a < r; a++) n[a] = m[t + a * 4 >>> 2 >>> 0];
            v.invalidateFramebuffer(e, n)
        }
        var Xd = qd,
            Kd = e => {
                e = g.programs[e], v.linkProgram(e), e.uniformLocsById = 0, e.uniformSizeAndIdsByName = {}
            },
            Yd = Kd,
            ia = e => {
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
            oa = e => {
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

        function Qd(e, r, t, n) {
            var o;
            if (r >>>= 0, t >>>= 0, n & 33) return K("glMapBufferRange access does not support MAP_READ or MAP_UNSYNCHRONIZED"), 0;
            if (!(n & 2)) return K("glMapBufferRange access must include MAP_WRITE"), 0;
            if (!(n & 12)) return K("glMapBufferRange access must include INVALIDATE_BUFFER or INVALIDATE_RANGE"), 0;
            if (!oa(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glMapBufferRange"), 0;
            var a = H(t),
                i = ia(e);
            return a ? (i = (o = g.mappedBuffers)[i] ?? (o[i] = {}), i.offset = r, i.length = t, i.mem = a, i.access = n, a) : 0
        }
        var Zd = Qd,
            e_ = (e, r) => {
                e == 3317 ? g.unpackAlignment = r : e == 3314 && (g.unpackRowLength = r), v.pixelStorei(e, r)
            },
            r_ = e_,
            t_ = (e, r) => v.polygonOffset(e, r),
            n_ = t_,
            a_ = (e, r, t) => {
                function n(o, s) {
                    return o + s - 1 & -s
                }
                var a = (g.unpackRowLength || e) * t,
                    i = n(a, g.unpackAlignment);
                return r * i
            },
            i_ = e => {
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
            Jr = e => (e -= 5120, e == 0 ? L : e == 1 ? R : e == 2 ? ae : e == 4 ? m : e == 6 ? te : e == 5 || e == 28922 || e == 28520 || e == 30779 || e == 30782 ? p : Fe),
            sa = (e, r) => e >>> 31 - Math.clz32(r.BYTES_PER_ELEMENT),
            Ke = (e, r, t, n, a) => {
                var i = Jr(e),
                    o = i_(r) * i.BYTES_PER_ELEMENT,
                    s = a_(t, n, o);
                return i.subarray(sa(a, i) >>> 0, sa(a + s, i) >>> 0)
            };

        function o_(e, r, t, n, a, i, o) {
            if (o >>>= 0, v.currentPixelPackBufferBinding) {
                v.readPixels(e, r, t, n, a, i, o);
                return
            }
            var s = Ke(i, a, t, n, o);
            if (!s) {
                g.recordError(1280);
                return
            }
            v.readPixels(e, r, t, n, a, i, s)
        }
        var s_ = o_,
            c_ = (e, r, t, n) => v.renderbufferStorage(e, r, t, n),
            l_ = c_,
            u_ = (e, r, t, n, a) => v.renderbufferStorageMultisample(e, r, t, n, a),
            f_ = u_,
            d_ = (e, r, t, n) => v.scissor(e, r, t, n),
            __ = d_;

        function m_(e, r, t, n) {
            t >>>= 0, n >>>= 0;
            var a = g.getSource(e, r, t, n);
            v.shaderSource(g.shaders[e], a)
        }
        var p_ = m_,
            g_ = (e, r, t) => v.stencilFunc(e, r, t),
            v_ = g_,
            b_ = e => v.stencilMask(e),
            h_ = b_,
            y_ = (e, r, t) => v.stencilOp(e, r, t),
            w_ = y_;

        function x_(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            var l = c ? Ke(s, o, n, a, c) : null;
            v.texImage2D(e, r, t, n, a, i, o, s, l)
        }
        var C_ = x_;

        function S_(e, r, t, n, a, i, o, s, c, l) {
            if (l >>>= 0, v.currentPixelUnpackBufferBinding) v.texImage3D(e, r, t, n, a, i, o, s, c, l);
            else if (l) {
                var u = Jr(c),
                    _ = Ke(c, s, n, a * i, l);
                v.texImage3D(e, r, t, n, a, i, o, s, c, _)
            } else v.texImage3D(e, r, t, n, a, i, o, s, c, null)
        }
        var k_ = S_,
            T_ = (e, r, t) => v.texParameterf(e, r, t),
            A_ = T_;

        function B_(e, r, t) {
            t >>>= 0;
            var n = te[t >>> 2 >>> 0];
            v.texParameterf(e, r, n)
        }
        var E_ = B_,
            F_ = (e, r, t) => v.texParameteri(e, r, t),
            I_ = F_,
            D_ = (e, r, t, n, a) => v.texStorage2D(e, r, t, n, a),
            M_ = D_,
            O_ = (e, r, t, n, a, i) => v.texStorage3D(e, r, t, n, a, i),
            R_ = O_;

        function W_(e, r, t, n, a, i, o, s, c) {
            if (c >>>= 0, v.currentPixelUnpackBufferBinding) {
                v.texSubImage2D(e, r, t, n, a, i, o, s, c);
                return
            }
            var l = c ? Ke(s, o, a, i, c) : null;
            v.texSubImage2D(e, r, t, n, a, i, o, s, l)
        }
        var L_ = W_;

        function j_(e, r, t, n, a, i, o, s, c, l, u) {
            if (u >>>= 0, v.currentPixelUnpackBufferBinding) v.texSubImage3D(e, r, t, n, a, i, o, s, c, l, u);
            else if (u) {
                var _ = Jr(l),
                    b = Ke(l, c, i, o * s, u);
                v.texSubImage3D(e, r, t, n, a, i, o, s, c, l, b)
            } else v.texSubImage3D(e, r, t, n, a, i, o, s, c, l, null)
        }
        var P_ = j_,
            G_ = (e, r) => {
                if (e) {
                    var t = e.uniformLocsById[r];
                    return typeof t == "number" && (e.uniformLocsById[r] = t = v.getUniformLocation(e, e.uniformArrayNamesById[r] + (t > 0 ? `[${t}]` : ""))), t
                } else g.recordError(1282)
            },
            U_ = e => G_(v.currentProgram, e),
            V_ = (e, r) => {
                v.uniform1i(U_(e), r)
            },
            N_ = V_,
            J_ = (e, r, t) => {
                e = g.programs[e], v.uniformBlockBinding(e, r, t)
            },
            H_ = J_,
            z_ = e => {
                if (!oa(e)) return g.recordError(1280), K("GL_INVALID_ENUM in glUnmapBuffer"), 0;
                var r = ia(e),
                    t = g.mappedBuffers[r];
                return !t || !t.mem ? (g.recordError(1282), K("buffer was never mapped in glUnmapBuffer"), 0) : (t.access & 16 || _r(e, t.offset, t.length, t.mem), z(t.mem), t.mem = 0, 1)
            },
            $_ = z_,
            q_ = e => {
                e = g.programs[e], v.useProgram(e), v.currentProgram = e
            },
            X_ = q_;

        function K_(e, r, t, n, a, i) {
            i >>>= 0;
            var o = g.currentContext.clientBuffers[e];
            if (!v.currentArrayBufferBinding) {
                o.size = r, o.type = t, o.normalized = n, o.stride = a, o.ptr = i, o.clientside = !0, o.vertexAttribPointerAdaptor = function(s, c, l, u, _, b) {
                    this.vertexAttribPointer(s, c, l, u, _, b)
                };
                return
            }
            o.clientside = !1, v.vertexAttribPointer(e, r, t, !!n, a, i)
        }
        var Y_ = K_,
            Q_ = (e, r, t, n) => v.viewport(e, r, t, n),
            Z_ = Q_;

        function em() {
            const e = typeof xe == "function" ? "0x" + xe().toString(16) : "?",
                r = typeof self < "u" && self.name ? self.name : "";
            return "[FS-JS][" + e + (r ? " " + r : "") + "]"
        }

        function ca(e, r, t) {
            const n = C(e),
                a = em(),
                i = new AbortController;
            return fetch(n, {
                signal: i.signal
            }).then(function(o) {
                return o.ok ? o.arrayBuffer().then(function(s) {
                    return s.byteLength !== t ? (console.warn(a, "size mismatch for", n, "expected=" + t, "got=" + s.byteLength), -1) : (R.set(new Uint8Array(s), r >>> 0), 0)
                }) : -1
            }).catch(function(o) {
                return console.warn(a, "fetch failed:", n, o && o.name === "AbortError" ? "(timeout)" : o), -1
            })
        }
        ca.isAsync = !0;
        var rm = () => e => (e.set(crypto.getRandomValues(new Uint8Array(e.byteLength))), 0),
            la = e => (la = rm())(e);

        function tm(e, r) {
            return e >>>= 0, r >>>= 0, la(R.subarray(e >>> 0, e + r >>> 0))
        }
        var Hr = {
                envelopeUrl: "https://sentry-relay.rbxinfra.com/api/26/envelope/?sentry_key=fd31d5d821fe2ac98694d57ca0c93b76&sentry_version=7&sentry_client=roblox-wasm-client/1.0.0",
                sdk: {
                    name: "roblox-wasm-client",
                    version: "1.0.0"
                },
                maxEnvelopeBytes: 61440
            },
            je = {
                reported: !1,
                storedForNextLaunch: !1
            };

        function ua() {
            return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replace(/[xy]/g, function(e) {
                const r = Math.random() * 16 | 0;
                return (e === "x" ? r : r & 3 | 8).toString(16)
            })
        }
        var nm = ["_report_crash", "invokeEntryPoint", "handleMessage"];

        function fa(e) {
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
                return nm.indexOf(t.funcName) === -1
            })
        }

        function am() {
            if (typeof ke > "u" || !ke) return null;
            const e = WebAssembly.Module.customSections(ke, "build_id")[0];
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

        function im(e) {
            if (typeof _sentryDebugIds > "u" || !_sentryDebugIds) return [];
            const r = {};
            for (const n of Object.keys(_sentryDebugIds)) {
                const a = fa(n)[0];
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

        function da(e, r, t, n, a) {
            e !== "LiveTrace" && (je.reported = !0);
            const i = F ? "0x" + xe().toString(16) : "main",
                o = a || i;
            try {
                const s = am(),
                    c = fa(t),
                    l = c.some(function(A) {
                        return A.sourceCode.startsWith("wasm-function[")
                    }),
                    u = c.slice().reverse().map(function(A) {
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
                s && _.push(s), _.push(...im(c.map(function(A) {
                    return A.sourceCode
                })));
                const b = {};
                for (const A of Object.keys(pe)) A !== "Token" && A !== "HttpProxy" && A !== "SentryEnvironment" && (b[A] = pe[A]);
                b.language = n, b["thread.id"] = i, b["thread.name"] = o, l && !s && (b.symbolication = "no-debug-image");
                const x = {
                        rawStack: t
                    },
                    S = {
                        event_id: ua().replace(/-/g, ""),
                        timestamp: Date.now() / 1e3,
                        platform: "javascript",
                        level: e === "LiveTrace" ? "info" : "fatal",
                        environment: pe.SentryEnvironment || "unknown",
                        release: pe.AppVersion || pe.EngineVersion,
                        dist: pe.RobloxChannel,
                        sdk: Hr.sdk,
                        exception: {
                            values: [{
                                type: e,
                                value: r,
                                stacktrace: {
                                    frames: u
                                }
                            }]
                        },
                        tags: b,
                        extra: x,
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
                    h = function(A) {
                        return new TextEncoder().encode(A).byteLength > Hr.maxEnvelopeBytes
                    };
                let I = E();
                if (h(I) && (delete x.rawStack, I = E(), console.warn("[CrashReporter] dropped extra.rawStack to fit keepalive size limit")), h(I)) {
                    console.warn("[CrashReporter] Sentry envelope exceeds keepalive size limit");
                    return
                }
                console.log('[CrashReporter] uploading "' + e + '" from thread ' + o + " (" + i + ")"), fetch(Hr.envelopeUrl, {
                    method: "POST",
                    headers: {
                        "Content-Type": "text/plain;charset=UTF-8"
                    },
                    credentials: "omit",
                    body: I,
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

        function _a(e, r) {
            return e === "RBXCRASH" || e === "LiveTrace" || e === "RuntimeError" || r.includes("wasm") || r.includes("WebAssembly") ? "wasm" : "javascript"
        }
        var Ye = {
            dirName: "rbx-pending-crashes",
            recordVersion: 1,
            maxValueChars: 1024,
            maxRecords: 10
        };

        function ma(e, r, t) {
            if (!je.storedForNextLaunch) {
                je.storedForNextLaunch = !0;
                try {
                    const n = typeof navigator < "u" ? navigator.storage : void 0;
                    if (!n || typeof n.getDirectory != "function") return;
                    const a = function() {
                            try {
                                return ft() !== 0
                            } catch {
                                return !1
                            }
                        },
                        i = function(u) {
                            if (u.length <= Ye.maxValueChars) return u;
                            const _ = u.slice(0, Ye.maxValueChars),
                                b = _.charCodeAt(_.length - 1);
                            return b >= 55296 && b <= 56319 ? _.slice(0, -1) : _
                        },
                        o = Date.now(),
                        s = {};
                    for (const u of Object.keys(pe)) u !== "Token" && u !== "HttpProxy" && u !== "UserId" && u !== "user_id" && (s[u] = i(pe[u]));
                    s.CrashTimeMillis = String(o), s.RbxCrashReason = i(t ? "RBXCRASH-" + t : "WASM-" + (e || "Unknown")), s.RbxCrashMessage = i(r);
                    const c = new TextEncoder().encode(JSON.stringify({
                            version: Ye.recordVersion,
                            attributes: s
                        })),
                        l = o + "-" + ua() + ".json";
                    n.getDirectory().then(function(u) {
                        return a() ? u.getDirectoryHandle(Ye.dirName, {
                            create: !0
                        }) : null
                    }).then(async function(u) {
                        if (u === null) return null;
                        const _ = [];
                        for await (const b of u.keys()) _.push(b);
                        _.sort();
                        for (const b of _.slice(0, Math.max(0, _.length - Ye.maxRecords + 1))) try {
                            await u.removeEntry(b)
                        } catch {}
                        return a() ? u.getFileHandle(l, {
                            create: !0
                        }).then(function(b) {
                            return {
                                dir: u,
                                file: b
                            }
                        }) : null
                    }).then(async function(u) {
                        if (u === null) return;
                        const _ = u.file,
                            b = _;
                        if (F && typeof b.createSyncAccessHandle == "function") {
                            const x = await b.createSyncAccessHandle();
                            try {
                                x.write(c, {
                                    at: 0
                                }), x.flush()
                            } finally {
                                x.close()
                            }
                        } else {
                            const x = await _.createWritable();
                            await x.write(c), await x.close()
                        }
                        if (!a()) {
                            await u.dir.removeEntry(l);
                            return
                        }
                        console.log("[CrashReporter] stored crash for next launch: " + l)
                    }).catch(function(u) {
                        console.error("[CrashReporter] storing crash for next launch failed:", u)
                    })
                } catch (n) {
                    console.error("[CrashReporter] storing crash for next launch failed:", n)
                }
            }
        }

        function om() {
            if (typeof globalThis.addEventListener != "function") return;
            const e = function() {
                    try {
                        return ft() !== 0
                    } catch {
                        return !1
                    }
                },
                r = function(t, n) {
                    if (!(t instanceof Error)) return;
                    const a = n && F || t instanceof WebAssembly.RuntimeError;
                    if (je.reported && !(a && e())) return;
                    const i = t.stack || "";
                    if (!F && !(t instanceof WebAssembly.RuntimeError) && i.indexOf("wasm-function[") === -1) return;
                    const o = 1,
                        s = 2;
                    let c = o;
                    try {
                        c = zo(a ? 1 : 0)
                    } catch {}
                    const l = F ? self.name : "";
                    if (c & s && ma(t.name, t.message, ""), je.reported || !(c & o)) {
                        je.reported = !0;
                        return
                    }
                    da(t.name, t.message, i, _a(t.name, t.message), l)
                };
            globalThis.addEventListener("error", function(t) {
                r(t.error, !0)
            }), globalThis.addEventListener("unhandledrejection", function(t) {
                r(t.reason, !1)
            }), F || (f.reportEngineError = function(t) {
                r(t, !1)
            })
        }

        function sm(e, r, t, n, a) {
            const i = C(e),
                o = C(r),
                s = C(t) || new Error().stack || "",
                c = C(n) || _a(i, o);
            da(i, o, s, c, C(a))
        }

        function cm(e, r) {
            pe[C(e)] = C(r)
        }

        function lm(e, r, t) {
            ma(C(e), C(r), C(t))
        }
        var um = function(e) {
            e >>>= 0;
            var r = (() => {
                var t = d.getJsObject(e);
                return t.size
            })();
            return BigInt(r)
        };

        function fm(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: d.makeStringFromOptionalStringView(r + 4),
                timestampWrites: d.makePassTimestampWrites(p[r + 12 >>> 2 >>> 0])
            });
            var n = d.getJsObject(e),
                a = Zr(0);
            return d.Internals.jsObjectInsert(a, n.beginComputePass(t)), a
        }

        function dm(e, r) {
            e >>>= 0, r >>>= 0;

            function t(l) {
                var u = p[l + 4 >>> 2 >>> 0];
                if (u !== 0) {
                    var _ = p[l + 8 >>> 2 >>> 0];
                    return _ == 4294967295 && (_ = void 0), {
                        view: d.getJsObject(u),
                        depthSlice: _,
                        resolveTarget: d.getJsObject(p[l + 12 >>> 2 >>> 0]),
                        clearValue: d.makeColor(l + 24),
                        loadOp: d.LoadOp[m[l + 16 >>> 2 >>> 0]],
                        storeOp: d.StoreOp[m[l + 20 >>> 2 >>> 0]]
                    }
                }
            }

            function n(l, u) {
                for (var _ = [], b = 0; b < l; ++b) _.push(t(u + 56 * b));
                return _
            }

            function a(l) {
                if (l !== 0) return {
                    view: d.getJsObject(p[l + 4 >>> 2 >>> 0]),
                    depthClearValue: te[l + 16 >>> 2 >>> 0],
                    depthLoadOp: d.LoadOp[m[l + 8 >>> 2 >>> 0]],
                    depthStoreOp: d.StoreOp[m[l + 12 >>> 2 >>> 0]],
                    depthReadOnly: !!p[l + 20 >>> 2 >>> 0],
                    stencilClearValue: p[l + 32 >>> 2 >>> 0],
                    stencilLoadOp: d.LoadOp[m[l + 24 >>> 2 >>> 0]],
                    stencilStoreOp: d.StoreOp[m[l + 28 >>> 2 >>> 0]],
                    stencilReadOnly: !!p[l + 36 >>> 2 >>> 0]
                }
            }

            function i(l) {
                var u = p[l >>> 2 >>> 0],
                    _ = void 0;
                if (u !== 0) {
                    var b = m[u + 4 >>> 2 >>> 0],
                        x = u;
                    _ = Be(x + 8)
                }
                var S = {
                    label: d.makeStringFromOptionalStringView(l + 4),
                    colorAttachments: n(p[l + 12 >>> 2 >>> 0], p[l + 16 >>> 2 >>> 0]),
                    depthStencilAttachment: a(p[l + 20 >>> 2 >>> 0]),
                    occlusionQuerySet: d.getJsObject(p[l + 24 >>> 2 >>> 0]),
                    timestampWrites: d.makePassTimestampWrites(p[l + 28 >>> 2 >>> 0]),
                    maxDrawCount: _
                };
                return S
            }
            var o = i(r),
                s = d.getJsObject(e),
                c = nt(0);
            return d.Internals.jsObjectInsert(c, s.beginRenderPass(o)), c
        }

        function _m(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, t = Q(t), n >>>= 0, a = Q(a), i = Q(i);
            var o = d.getJsObject(e),
                s = d.getJsObject(r),
                c = d.getJsObject(n);
            o.copyBufferToBuffer(s, t, c, a, i)
        }

        function mm(e, r, t, n) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
            var a = d.getJsObject(e),
                i = d.makeExtent3D(n);
            a.copyTextureToBuffer(d.makeTexelCopyTextureInfo(r), d.makeTexelCopyBufferInfo(t), i)
        }

        function pm(e, r, t, n) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0;
            var a = d.getJsObject(e),
                i = d.makeExtent3D(n);
            a.copyTextureToTexture(d.makeTexelCopyTextureInfo(r), d.makeTexelCopyTextureInfo(t), i)
        }

        function gm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e),
                n = Yr(0);
            return d.Internals.jsObjectInsert(n, t.finish()), n
        }

        function vm(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            r.popDebugGroup()
        }
        var bm = (e, r) => {
            var t = d.getJsObject(e);
            t.pushDebugGroup(d.makeStringFromStringView(r))
        };

        function hm(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, a >>>= 0, i = Q(i);
            var o = d.getJsObject(e),
                s = d.getJsObject(r),
                c = d.getJsObject(a);
            o.resolveQuerySet(s, t, n, c, i)
        }

        function ym(e, r, t, n) {
            e >>>= 0;
            var a = d.getJsObject(e);
            a.dispatchWorkgroups(r, t, n)
        }

        function wm(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            r.end()
        }

        function xm(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            r.popDebugGroup()
        }
        var Cm = (e, r) => {
            var t = d.getJsObject(e);
            t.pushDebugGroup(d.makeStringFromStringView(r))
        };

        function Sm(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0;
            var i = d.getJsObject(e),
                o = d.getJsObject(t);
            n == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, n)
        }

        function km(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e),
                n = d.getJsObject(r);
            t.setPipeline(n)
        }
        var Tm = function(e, r) {
            e >>>= 0, r >>>= 0;

            function t(s) {
                var c = p[s + 8 >>> 2 >>> 0],
                    l = p[s + 32 >>> 2 >>> 0],
                    u = p[s + 36 >>> 2 >>> 0],
                    _ = 0;
                d.iterateExtensions(s, {
                    14: S => {
                        _ = p[S + 8 >>> 2 >>> 0]
                    }
                });
                var b;
                if (c) {
                    var x = Be(s + 24);
                    x == -1 && (x = void 0), b = {
                        buffer: d.getJsObject(c),
                        offset: Be(s + 16),
                        size: x
                    }
                } else b = d.getJsObject(l || u || _);
                return {
                    binding: p[s + 4 >>> 2 >>> 0],
                    resource: b
                }
            }

            function n(s, c) {
                for (var l = [], u = 0; u < s; ++u) l.push(t(c + 40 * u));
                return l
            }
            var a = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    layout: d.getJsObject(p[r + 12 >>> 2 >>> 0]),
                    entries: n(p[r + 16 >>> 2 >>> 0], p[r + 20 >>> 2 >>> 0])
                },
                i = d.getJsObject(e),
                o = Xr(0);
            return d.Internals.jsObjectInsert(o, i.createBindGroup(a)), o
        };

        function Am(e, r) {
            e >>>= 0, r >>>= 0;

            function t(_) {
                var b = p[_ + 4 >>> 2 >>> 0];
                if (b) return {
                    type: d.BufferBindingType[b],
                    hasDynamicOffset: !!p[_ + 8 >>> 2 >>> 0],
                    minBindingSize: Be(_ + 16)
                }
            }

            function n(_) {
                var b = p[_ + 4 >>> 2 >>> 0];
                if (b) return {
                    type: d.SamplerBindingType[b]
                }
            }

            function a(_) {
                var b = p[_ + 4 >>> 2 >>> 0];
                if (b) return {
                    sampleType: d.TextureSampleType[b],
                    viewDimension: d.TextureViewDimension[m[_ + 8 >>> 2 >>> 0]],
                    multisampled: !!p[_ + 12 >>> 2 >>> 0]
                }
            }

            function i(_) {
                var b = p[_ + 4 >>> 2 >>> 0];
                if (b) return {
                    access: d.StorageTextureAccess[b],
                    format: d.TextureFormat[m[_ + 8 >>> 2 >>> 0]],
                    viewDimension: d.TextureViewDimension[m[_ + 12 >>> 2 >>> 0]]
                }
            }

            function o(_) {
                var b = {
                    binding: p[_ + 4 >>> 2 >>> 0],
                    visibility: p[_ + 8 >>> 2 >>> 0],
                    buffer: t(_ + 24),
                    sampler: n(_ + 48),
                    texture: a(_ + 56),
                    storageTexture: i(_ + 72)
                };
                return d.iterateExtensions(_, {
                    13: x => {
                        b.externalTexture = {}
                    }
                }), b
            }

            function s(_, b) {
                for (var x = [], S = 0; S < _; ++S) x.push(o(b + 88 * S));
                return x
            }
            var c = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    entries: s(p[r + 12 >>> 2 >>> 0], p[r + 16 >>> 2 >>> 0])
                },
                l = d.getJsObject(e),
                u = Kr(0);
            return d.Internals.jsObjectInsert(u, l.createBindGroupLayout(c)), u
        }

        function Bm(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: d.makeStringFromOptionalStringView(r + 4)
            });
            var n = d.getJsObject(e),
                a = Qr(0);
            return d.Internals.jsObjectInsert(a, n.createCommandEncoder(t)), a
        }

        function Em(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.makeComputePipelineDesc(r),
                n = d.getJsObject(e),
                a = et(0);
            return d.Internals.jsObjectInsert(a, n.createComputePipeline(t)), a
        }

        function Fm(e, r) {
            e >>>= 0, r >>>= 0;
            for (var t = p[r + 12 >>> 2 >>> 0], n = p[r + 16 >>> 2 >>> 0], a = [], i = 0; i < t; ++i) a.push(d.getJsObject(p[n + 4 * i >>> 2 >>> 0]));
            var o = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    bindGroupLayouts: a,
                    immediateSize: p[r + 20 >>> 2 >>> 0]
                },
                s = d.getJsObject(e),
                c = rt(0);
            return d.Internals.jsObjectInsert(c, s.createPipelineLayout(o)), c
        }

        function Im(e, r) {
            e >>>= 0, r >>>= 0;
            var t = {
                    type: d.QueryType[m[r + 12 >>> 2 >>> 0]],
                    count: p[r + 16 >>> 2 >>> 0]
                },
                n = d.getJsObject(e),
                a = tt(0);
            return d.Internals.jsObjectInsert(a, n.createQuerySet(t)), a
        }

        function Dm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.makeRenderPipelineDesc(r),
                n = d.getJsObject(e),
                a = at(0);
            return d.Internals.jsObjectInsert(a, n.createRenderPipeline(t)), a
        }

        function Mm(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            r && (t = {
                label: d.makeStringFromOptionalStringView(r + 4),
                addressModeU: d.AddressMode[m[r + 12 >>> 2 >>> 0]],
                addressModeV: d.AddressMode[m[r + 16 >>> 2 >>> 0]],
                addressModeW: d.AddressMode[m[r + 20 >>> 2 >>> 0]],
                magFilter: d.FilterMode[m[r + 24 >>> 2 >>> 0]],
                minFilter: d.FilterMode[m[r + 28 >>> 2 >>> 0]],
                mipmapFilter: d.MipmapFilterMode[m[r + 32 >>> 2 >>> 0]],
                lodMinClamp: te[r + 36 >>> 2 >>> 0],
                lodMaxClamp: te[r + 40 >>> 2 >>> 0],
                compare: d.CompareFunction[m[r + 44 >>> 2 >>> 0]],
                maxAnisotropy: Fe[r + 48 >>> 1 >>> 0]
            });
            var n = d.getJsObject(e),
                a = it(0);
            return d.Internals.jsObjectInsert(a, n.createSampler(t)), a
        }

        function Om(e, r) {
            e >>>= 0, r >>>= 0;
            var t = p[r >>> 2 >>> 0],
                n;
            if (t !== 0) {
                var a = m[t + 4 >>> 2 >>> 0],
                    i = t;
                n = d.TextureViewDimension[m[i + 8 >>> 2 >>> 0]]
            }
            var o = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    size: d.makeExtent3D(r + 28),
                    mipLevelCount: p[r + 44 >>> 2 >>> 0],
                    sampleCount: p[r + 48 >>> 2 >>> 0],
                    dimension: d.TextureDimension[m[r + 24 >>> 2 >>> 0]],
                    format: d.TextureFormat[m[r + 40 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    textureBindingViewDimension: n
                },
                s = p[r + 52 >>> 2 >>> 0];
            if (s) {
                var c = p[r + 56 >>> 2 >>> 0];
                o.viewFormats = Array.from(m.subarray(c >>> 2 >>> 0, c + s * 4 >>> 2 >>> 0), _ => d.TextureFormat[_])
            }
            var l = d.getJsObject(e),
                u = st(0);
            return d.Internals.jsObjectInsert(u, l.createTexture(o)), u
        }

        function Rm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e);
            return d.fillAdapterInfoStruct(t.adapterInfo, r), 1
        }

        function Wm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e);
            return d.fillLimitStruct(t.limits, r), 1
        }

        function Lm(e, r) {
            e >>>= 0;
            var t = d.getJsObject(e);
            return t.features.has(d.FeatureName[r])
        }

        function jm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = p[r >>> 2 >>> 0],
                n = t,
                a = p[n + 8 >>> 2 >>> 0],
                i = Le(a),
                o = i.getContext("webgpu");
            if (!o) return 0;
            o.surfaceLabelWebGPU = d.makeStringFromOptionalStringView(r + 4);
            var s = ot(0);
            return d.Internals.jsObjectInsert(s, o), s
        }
        var Pm = function(e, r, t) {
            e >>>= 0, r >>>= 0, t >>>= 0;
            var n = d.getJsObject(e),
                a = Array.from(m.subarray(t >>> 2 >>> 0, t + r * 4 >>> 2 >>> 0), i => d.getJsObject(i));
            n.submit(a)
        };

        function Gm(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, t = Q(t), n >>>= 0, a >>>= 0;
            var i = d.getJsObject(e),
                o = d.getJsObject(r),
                s = R.subarray(n >>> 0, n + a >>> 0);
            i.writeBuffer(o, t, s, 0, a)
        }

        function Um(e, r, t, n, a, i) {
            e >>>= 0, r >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0, i >>>= 0;
            var o = d.getJsObject(e),
                s = d.makeTexelCopyTextureInfo(r),
                c = d.makeTexelCopyBufferLayout(a),
                l = d.makeExtent3D(i),
                u = R.subarray(t >>> 0, t + n >>> 0);
            o.writeTexture(s, u, c, l)
        }

        function Vm(e, r, t, n, a) {
            e >>>= 0, n >>>= 0, a >>>= 0;
            var i = d.getJsObject(e);
            i.draw(r, t, n, a)
        }

        function Nm(e, r, t, n, a, i) {
            e >>>= 0, n >>>= 0, i >>>= 0;
            var o = d.getJsObject(e);
            o.drawIndexed(r, t, n, a, i)
        }

        function Jm(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            r.end()
        }

        function Hm(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            r.popDebugGroup()
        }
        var zm = (e, r) => {
            var t = d.getJsObject(e);
            t.pushDebugGroup(d.makeStringFromStringView(r))
        };

        function $m(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n >>>= 0, a >>>= 0;
            var i = d.getJsObject(e),
                o = d.getJsObject(t);
            n == 0 ? i.setBindGroup(r, o) : i.setBindGroup(r, o, p, a >>> 2, n)
        }

        function qm(e, r, t, n, a) {
            e >>>= 0, r >>>= 0, n = Q(n), a = Q(a);
            var i = d.getJsObject(e),
                o = d.getJsObject(r);
            a == -1 && (a = void 0), i.setIndexBuffer(o, d.IndexFormat[t], n, a)
        }

        function Xm(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e),
                n = d.getJsObject(r);
            t.setPipeline(n)
        }

        function Km(e, r, t, n, a) {
            e >>>= 0;
            var i = d.getJsObject(e);
            i.setScissorRect(r, t, n, a)
        }

        function Ym(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e);
            t.setStencilReference(r)
        }

        function Qm(e, r, t, n, a) {
            e >>>= 0, t >>>= 0, n = Q(n), a = Q(a);
            var i = d.getJsObject(e),
                o = d.getJsObject(t);
            a == -1 && (a = void 0), i.setVertexBuffer(r, o, n, a)
        }

        function Zm(e, r, t, n, a, i, o) {
            e >>>= 0;
            var s = d.getJsObject(e);
            s.setViewport(r, t, n, a, i, o)
        }

        function ep(e, r) {
            e >>>= 0, r >>>= 0;
            var t = d.getJsObject(e),
                n = [p[r + 24 >>> 2 >>> 0], p[r + 28 >>> 2 >>> 0]];
            n[0] !== 0 && (t.canvas.width = n[0]), n[1] !== 0 && (t.canvas.height = n[1]);
            var a = {
                    device: d.getJsObject(p[r + 4 >>> 2 >>> 0]),
                    format: d.TextureFormat[m[r + 8 >>> 2 >>> 0]],
                    usage: p[r + 16 >>> 2 >>> 0],
                    alphaMode: d.CompositeAlphaMode[m[r + 40 >>> 2 >>> 0]]
                },
                i = p[r + 32 >>> 2 >>> 0];
            if (i) {
                var o = p[r + 36 >>> 2 >>> 0];
                a.viewFormats = Array.from(m.subarray(o >>> 2 >>> 0, o + i * 4 >>> 2 >>> 0), u => d.TextureFormat[u])
            } {
                var s = p[r >>> 2 >>> 0];
                if (s !== 0) {
                    var c = m[s + 4 >>> 2 >>> 0],
                        l = s;
                    a.colorSpace = d.PredefinedColorSpace[m[l + 8 >>> 2 >>> 0]], a.toneMapping = {
                        mode: d.ToneMappingMode[m[l + 12 >>> 2 >>> 0]]
                    }
                }
            }
            t.configure(a)
        }

        function rp(e, r) {
            e >>>= 0, r >>>= 0;
            var t;
            if (r) {
                var n, a = p[r >>> 2 >>> 0];
                if (a !== 0) {
                    var i = m[a + 4 >>> 2 >>> 0],
                        o = a,
                        s = o + 8,
                        c = d.ComponentSwizzle[m[s >>> 2 >>> 0]] || "r",
                        l = d.ComponentSwizzle[m[s + 4 >>> 2 >>> 0]] || "g",
                        u = d.ComponentSwizzle[m[s + 8 >>> 2 >>> 0]] || "b",
                        _ = d.ComponentSwizzle[m[s + 12 >>> 2 >>> 0]] || "a";
                    n = `${c}${l}${u}${_}`
                }
                var b = p[r + 24 >>> 2 >>> 0],
                    x = p[r + 32 >>> 2 >>> 0];
                t = {
                    label: d.makeStringFromOptionalStringView(r + 4),
                    format: d.TextureFormat[m[r + 12 >>> 2 >>> 0]],
                    dimension: d.TextureViewDimension[m[r + 16 >>> 2 >>> 0]],
                    baseMipLevel: p[r + 20 >>> 2 >>> 0],
                    mipLevelCount: b === 4294967295 ? void 0 : b,
                    baseArrayLayer: p[r + 28 >>> 2 >>> 0],
                    arrayLayerCount: x === 4294967295 ? void 0 : x,
                    aspect: d.TextureAspect[m[r + 36 >>> 2 >>> 0]],
                    usage: p[r + 40 >>> 2 >>> 0],
                    swizzle: n
                }
            }
            var S = d.getJsObject(e),
                E = ct(0);
            return d.Internals.jsObjectInsert(E, S.createView(t)), E
        }

        function tp(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            return r.depthOrArrayLayers
        }

        function np(e) {
            e >>>= 0;
            var r = d.getJsObject(e);
            return d.TextureDimension.indexOf(r.dimension)
        }
        var ap = function(e) {
                e >>>= 0;
                var r = (() => {
                    var t = d.getJsObject(e);
                    return t.usage
                })();
                return BigInt(r)
            },
            eg = e => {
                try {
                    return e()
                } catch (r) {
                    Oe(r)
                }
            },
            V = {
                instrumentWasmImports(e) {
                    var r = /^(invoke_.*|__asyncjs__.*)$/;
                    for (let [t, n] of Object.entries(e)) typeof n == "function" && (n.isAsync || r.test(t)) && (e[t] = n = new WebAssembly.Suspending(n))
                },
                instrumentWasmExports(e) {
                    var r = /^(fiber_entry|dispatch_current|_emscripten_check_mailbox|_emscripten_thread_free_data|dispatch_current_timeout_target|main_loop_iteration|__wasm_call_ctors|main|__main_argc_argv)$/;
                    V.asyncExports = new Set;
                    var t = {};
                    for (let [n, a] of Object.entries(e)) typeof a == "function" && r.test(n) && (V.asyncExports.add(a), a = V.makeAsyncFunction(a)), t[n] = a;
                    return t
                },
                asyncExports: null,
                isAsyncExport(e) {
                    return V.asyncExports?.has(e)
                },
                handleAsync: async e => {
                    ye();
                    try {
                        return await e()
                    } finally {
                        ge()
                    }
                },
                handleSleep: e => V.handleAsync(() => new Promise(e)),
                makeAsyncFunction(e) {
                    return WebAssembly.promising(e)
                }
            },
            pa = e => {
                var r = f["_" + e];
                return r
            },
            ip = (e, r) => {
                L.set(e, r >>> 0)
            },
            op = (e, r, t, n, a) => {
                var i = {
                    string: E => {
                        var h = 0;
                        return E != null && E !== 0 && (h = mr(E)), h
                    },
                    array: E => {
                        var h = nr(E.length);
                        return ip(E, h), h
                    }
                };

                function o(E) {
                    return r === "string" ? C(E) : r === "pointer" ? E >>> 0 : r === "boolean" ? !!E : E
                }
                var s = pa(e),
                    c = [],
                    l = 0;
                if (n)
                    for (var u = 0; u < n.length; u++) {
                        var _ = i[t[u]];
                        _ ? (l || (l = rr()), c[u] = _(n[u])) : c[u] = n[u]
                    }
                var b = s(...c);

                function x(E) {
                    return l && tr(l), o(E)
                }
                var S = a?.async;
                return S ? b.then(x) : (b = x(b), b)
            },
            sp = (e, r, t, n) => {
                var a = !t || t.every(o => o === "number" || o === "boolean"),
                    i = r !== "string";
                return i && a && !n ? pa(e) : (...o) => op(e, r, t, o, n)
            };
        P.init(), f.requestAnimationFrame = D.requestAnimationFrame, f.pauseMainLoop = D.pause, f.resumeMainLoop = D.resume, D.init(), oe.init(), Wl(() => g.newRenderingFrameStarted());
        for (let e = 0; e < 32; ++e) Nr.push(new Array(e));
        om();
        {
            ls(), f.print && (er = f.print);
            var Pe = f.preInit;
            if (Pe)
                for (typeof Pe == "function" && (f.preInit = Pe = [Pe]); Pe.length > 0;) Pe.shift()()
        }
        f.cwrap = sp, f.UTF8ToString = C;
        var cp = [Er, Et, Ot, Wt, Lt, jt, Pt, Zt, an, sn, cn, ln, fn, dn, mn, gn, fr, bn, yn, wn, Cn, Sn, Tn, An, En, Fn, In, Dn, Mn, On, Rn, Wn, Ln, jn, Pn, Gn, Hn, zn, $n, qn, Xn, Kn, Yn, Qn, Zn, ea, ra, ta],
            zr = {
                9369940: (e, r, t, n) => {
                    const a = e,
                        i = r,
                        o = t,
                        s = n;
                    queueMicrotask(() => {
                        try {
                            const c = globalThis.__appendMicroProfileStreamDownload;
                            if (!c || !c(a, i, R.slice(o, o + s))) throw new Error("chunk rejected")
                        } catch (c) {
                            globalThis.__cancelMicroProfileStreamDownload?.(a), console.error("[MicroProfiler] unable to append streamed capture data", c)
                        } finally {
                            z(o)
                        }
                    })
                },
                9370431: () => {
                    f.installMicroProfileBrowserStreamSupport(f)
                },
                9370494: () => {
                    f.activeMicroProfileCaptureRequest = void 0
                },
                9370554: () => {
                    f.onMicroProfileRecordingEnded?.()
                },
                9370602: e => {
                    const r = e;
                    queueMicrotask(() => {
                        const t = globalThis.__cancelMicroProfileStreamDownload;
                        t && t(r)
                    })
                },
                9370746: () => {
                    f.onMicroProfileRecordingAutoEnabled()
                },
                9370798: (e, r) => {
                    const t = e,
                        n = r;
                    queueMicrotask(() => {
                        const a = globalThis.__commitMicroProfileStreamDownload;
                        (!a || !a(t, n)) && console.error("[MicroProfiler] unable to commit streamed capture")
                    })
                },
                9371049: () => {
                    f.onMicroProfileRecordingEnded = void 0
                },
                9371105: (e, r, t, n, a, i) => {
                    const o = e,
                        s = r,
                        c = t,
                        l = n,
                        u = a,
                        _ = !!i;
                    queueMicrotask(() => {
                        try {
                            const b = globalThis.__beginMicroProfileStreamDownload,
                                S = C(s, c).split(/[\/]/).pop() || "MicroProfilerDump.x.html";
                            (!b || !b(o, S, C(l, u), _)) && console.error("[MicroProfiler] unable to begin streamed capture")
                        } finally {
                            z(s), z(l)
                        }
                    })
                },
                9371677: () => typeof f.installMicroProfileBrowserStreamSupport == "function",
                9371761: e => {
                    f.activeMicroProfileCaptureRequest = re.toValue(e)
                },
                9371829: () => {
                    window.__resolveGameExit({
                        reason: "leave"
                    })
                },
                9371880: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9371937: e => {
                    window.__clearSessionExitMarker && window.__clearSessionExitMarker(C(e))
                },
                9372029: e => {
                    window.__resolveGameExit({
                        reason: "join_failed",
                        statusCode: e
                    })
                },
                9372102: (e, r, t, n, a) => {
                    var i = {};
                    i.kind = e ? "failure" : "status", i.source = r == 1 ? "join" : r == 2 ? "teleport" : "gui-service", i.message = C(t), i.errorCode = n >= 0 ? n : null, i.statusCode = a >= 0 ? a : null, window.__onEngineLoadingStatus(i)
                },
                9372388: e => {
                    window.__onExperienceJoined && window.__onExperienceJoined(e)
                },
                9372458: () => {
                    var e = performance.now(),
                        r = window.__wasmPreInitTime || 0;
                    console.log("[WASM-TIMING] main() entered: +" + (e - r).toFixed(1) + "ms from preInit")
                },
                9372623: () => performance.now(),
                9372653: () => {
                    window.__resolveGameExit({
                        reason: "native_exit"
                    })
                },
                9372710: e => {
                    window.__onDefaultLoadingScreenRemoved && window.__onDefaultLoadingScreenRemoved(e)
                },
                9372802: e => {
                    window.__resolveGameExit({
                        reason: C(e)
                    })
                },
                9372862: e => {
                    window.__onExperienceLeft && window.__onExperienceLeft(e)
                },
                9372928: () => navigator.webdriver ? 1 : 0,
                9372968: e => {
                    window.__resolveGameExit({
                        reason: "teleport_failed",
                        statusCode: e
                    })
                },
                9373045: () => window.__wasmPreInitTime || 0,
                9373087: (e, r) => {
                    setTimeout(function() {
                        window.__resolveGameExit({
                            reason: C(e)
                        })
                    }, r)
                },
                9373179: () => {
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
                            const l = document.createElement("button");
                            l.type = "button", l.style.cssText = e + "background:#335fff;", s.append(c, l), n.append(a, i, o, s), t.appendChild(n);
                            const u = {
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
                                    (l.style.display === "none" ? c : l).focus()
                                }
                            };
                            return u.setText(r), c.onclick = () => r.onCancel(), l.onclick = () => r.onOpen(), document.body.appendChild(t), u
                        }
                    }
                },
                9376158: () => {
                    const e = window.__rbxWebViewTabState;
                    e && typeof e.dispose == "function" && e.dispose()
                },
                9376272: (e, r, t, n, a, i, o) => {
                    const s = C(e),
                        c = C(r),
                        l = t,
                        u = n,
                        _ = a,
                        b = i,
                        x = o;
                    console.log("[WebView JS] js_create_webview called:", {
                        url: s,
                        title: c,
                        isVisible: l,
                        showBackButton: u
                    }), window.__rbxGenericChallengeListenerInstalled || (window.addEventListener("message", function(A) {
                        let M;
                        try {
                            M = new URL(A.origin).hostname
                        } catch {
                            return
                        }
                        if (!M.endsWith(".roblox.com") && !M.endsWith(".rbxcdn.com") && !M.endsWith(".robloxlabs.com") && !M.endsWith(".rbx.com")) return;
                        const $ = A.data && A.data.genericChallengeResponse;
                        if (!$) return;
                        console.log("[WebView JS] relaying genericChallengeResponse:", $.type, $.data);
                        const U = JSON.stringify({
                                moduleID: "Navigation",
                                functionName: "navigateToFeature",
                                params: {
                                    params: {
                                        feature: $.type,
                                        data: $.data
                                    }
                                }
                            }),
                            O = Z(U);
                        if (O >= b) {
                            console.warn("[WebView JS] genericChallengeResponse too large, dropping:", O);
                            return
                        }
                        G(U, _, b), f._webview_on_message()
                    }), window.__rbxGenericChallengeListenerInstalled = !0);
                    let S = document.getElementById("rbx-webview-container");
                    if (S) console.log("[WebView JS] Using existing webview container");
                    else {
                        console.log("[WebView JS] Creating new webview container"), S = document.createElement("div"), S.id = "rbx-webview-container", S.style.cssText = "position: fixed; top: 0; left: 0; width: 100%; height: 100%; z-index: 1000; display: flex; flex-direction: column; background: rgba(0, 0, 0, 0.8);";
                        const A = document.createElement("div");
                        A.id = "rbx-webview-titlebar", A.style.cssText = "display: flex; align-items: center; justify-content: space-between; padding: 8px 16px; background: #333; color: white; font-family: sans-serif; font-size: 14px; min-height: 40px; box-sizing: border-box;";
                        const M = document.createElement("span");
                        M.id = "rbx-webview-title", M.style.cssText = "flex: 1; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;";
                        const $ = document.createElement("button");
                        $.id = "rbx-webview-close", $.textContent = "\u2715", $.style.cssText = "background: #555; border: none; color: white; width: 32px; height: 32px; border-radius: 4px; cursor: pointer; font-size: 16px; margin-left: 16px;", $.onmouseover = function() {
                            $.style.background = "#777"
                        }, $.onmouseout = function() {
                            $.style.background = "#555"
                        }, $.onclick = function() {
                            S.style.display = "none";
                            const O = document.getElementById("rbx-webview-iframe");
                            O && (O.src = "about:blank"), f._webview_on_close(Number(S.dataset.rbxStep), 0)
                        }, A.appendChild(M), A.appendChild($);
                        const U = document.createElement("iframe");
                        U.id = "rbx-webview-iframe", U.style.cssText = "flex: 1; border: none; background: white;", U.setAttribute("sandbox", "allow-scripts allow-same-origin allow-forms allow-popups"), U.addEventListener("load", function() {
                            console.log("[WebView JS] iframe loaded successfully, src:", U.src)
                        }), U.addEventListener("error", function(O) {
                            console.error("[WebView JS] iframe load error:", O)
                        }), S.appendChild(A), S.appendChild(U), document.body.appendChild(S), console.log("[WebView JS] Container appended to document body")
                    }
                    S.dataset.rbxStep = String(x);
                    const E = document.getElementById("rbx-webview-title"),
                        h = document.getElementById("rbx-webview-iframe"),
                        I = document.getElementById("rbx-webview-close");
                    E && (E.textContent = c || ""), h ? s && s.length > 0 ? (console.log("[WebView JS] Setting iframe src to:", s), h.src = s) : console.log("[WebView JS] Not setting iframe src, url is empty or null") : console.error("[WebView JS] iframe element not found!"), I && (I.style.display = u ? "block" : "none"), console.log("[WebView JS] Setting container visibility:", l ? "flex" : "none"), S.style.display = l ? "flex" : "none"
                },
                9380756: (e, r, t, n) => {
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
                9381347: (e, r, t, n, a, i) => {
                    const o = e ? C(e) : null,
                        s = r ? C(r) : null,
                        c = t,
                        l = n,
                        u = a,
                        _ = i;
                    console.log("[WebView JS] js_mutate_webview called:", {
                        url: o,
                        title: s,
                        hasVisibility: c,
                        isVisible: l,
                        hasBackButton: u,
                        showBackButton: _
                    });
                    const b = document.getElementById("rbx-webview-container");
                    if (!b) {
                        console.warn("[WebView JS] mutate called but container doesn't exist!");
                        return
                    }
                    const x = document.getElementById("rbx-webview-title"),
                        S = document.getElementById("rbx-webview-iframe"),
                        E = document.getElementById("rbx-webview-close");
                    x && s && s.length > 0 && (console.log("[WebView JS] Setting title to:", s), x.textContent = s), S && o && o.length > 0 && (console.log("[WebView JS] Mutating iframe src to:", o), S.src = o), E && u && (E.style.display = _ ? "block" : "none"), c && (console.log("[WebView JS] Mutating visibility to:", l ? "flex" : "none"), b.style.display = l ? "flex" : "none")
                },
                9382538: (e, r, t, n) => {
                    const a = C(e),
                        i = C(r),
                        o = !!t,
                        s = n,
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
                        finish(u) {
                            this.completed || (this.dispose(), f._webview_on_close(this.step, u ? 1 : 0))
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
                            const u = window.open(this.url, "_blank");
                            if (!u) {
                                this.prompt.showError(window.__rbxTabPrompt.blockedMessage);
                                return
                            }
                            this.tab = u, this.prompt.setText({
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
                9384333: () => {
                    console.log("[WebView JS] js_close_webview called");
                    const e = document.getElementById("rbx-webview-container");
                    if (e) {
                        console.log("[WebView JS] Hiding container and clearing iframe"), e.style.display = "none";
                        const r = document.getElementById("rbx-webview-iframe");
                        r && (r.src = "about:blank")
                    } else console.warn("[WebView JS] close called but container doesn't exist")
                },
                9384763: () => {
                    document.fullscreenElement ? (console.log("Exiting fullscreen"), document.exitFullscreen()) : (console.log("Requesting fullscreen"), document.documentElement.requestFullscreen())
                },
                9384959: () => {
                    const e = document.getElementById("canvas");
                    e ? document.fullscreenElement ? (console.log("Exiting fullscreen"), document.exitFullscreen()) : (console.log("Requesting fullscreen"), e.requestFullscreen()) : console.log("#canvas element not found. Aborting fullscreen request.")
                },
                9385285: () => f.preinitializedWebGPUDevice.rbxDeviceLost ? 1 : 0,
                9385359: () => f.preinitializedWebGPUDevice.adapterInfo ? 1 : 0,
                9385431: () => {
                    const e = f.preinitializedWebGPUDevice;
                    e.rbxDeviceLost = !1, e.lost.then(function(r) {
                        e.rbxDeviceLost = !0, console.error("[WebGPU] Device LOST:", r.reason, r.message)
                    })
                },
                9385658: () => f.preinitializedWebGPUDevice ? 1 : 0,
                9385715: () => f.getRandomValue(),
                9385751: () => {
                    if (f.getRandomValue === void 0) try {
                        var e = typeof window == "object" ? window : self,
                            r = typeof e.crypto < "u" ? e.crypto : e.msCrypto;
                        r = r === void 0 ? n : r;
                        var t = function() {
                            var i = new Uint32Array(1);
                            return r.getRandomValues(i), i[0] >>> 0
                        };
                        t(), f.getRandomValue = t
                    } catch {
                        try {
                            var n = require("crypto"),
                                a = function() {
                                    var o = n.randomBytes(4);
                                    return (o[0] << 24 | o[1] << 16 | o[2] << 8 | o[3]) >>> 0
                                };
                            a(), f.getRandomValue = a
                        } catch {
                            throw "No secure random number generator found"
                        }
                    }
                },
                9386527: () => typeof wasmOffsetConverter < "u",
                9386584: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9386785: () => (context = new(window.AudioContext || window.webkitAudioContext), context ? (FMOD_JS_MixFunction = f.cwrap("FMOD_JS_MixFunction", "void", ["number"]), context.sampleRate) : 0),
                9386991: (e, r) => {
                    _as_script_node = context.createScriptProcessor(r, 0, e)
                },
                9387055: () => {
                    _as_script_node.connect(context.destination), _as_script_node.onaudioprocess = function(e) {
                        _as_output_buffer = e.outputBuffer, FMOD_JS_MixFunction(_as_output_buffer.getChannelData(0).length)
                    }
                },
                9387293: () => {
                    _as_script_node.disconnect(context.destination)
                },
                9387346: (e, r, t, n) => {
                    for (var a = te.subarray(e / 4 >>> 0, e / 4 + t * n >>> 0), i = 0; i < n; i++)
                        for (var o = _as_output_buffer.getChannelData(i), s = 0; s < t; s++) o[s + r] = a[s * n + i]
                },
                9387621: () => {
                    context.suspend()
                },
                9387644: () => {
                    context.resume()
                },
                9387666: () => (infocontext = new(window.AudioContext || window.webkitAudioContext), infocontext ? (inforate = infocontext.sampleRate, infocontext.close(), delete infocontext, inforate) : 0),
                9387867: () => (mWorkletNode = null, mModulePolling = !1, mModuleLoading = !1, mStartInterval = null, mStopInterval = null, mSuspendInterval = null, mResumeInterval = null, mWorkletNodeConnected = !1, mContext = new(window.AudioContext || window.webkitAudioContext), mContext ? (mContext.destination.channelCount = mContext.destination.maxChannelCount, mContext.destination.maxChannelCount) : 0),
                9388282: e => (e || (mAddModuleRef = 0), self.AudioWorkletNode ? mContext.audioWorklet.addModule ? (FMOD_JS_MixerSlowpathFunction = f.cwrap("FMOD_JS_MixerSlowpathFunction", "void", []), FMOD_JS_MixerFastpathFunction = f.cwrap("FMOD_JS_MixerFastpathFunction", "void", ["number"]), mContext.sampleRate) : -2 : -1),
                9388675: (e, r) => {
                    mSpeakerChannelCount = e;
                    const t = r;
                    return mUrl = null, mOutputData = null, mSharedArrayBuffers = !1, self.SharedArrayBuffer && self.crossOriginIsolated && (mSharedArrayBuffers = !0), !mSharedArrayBuffers || (mUrl = f.audioProcessorUrl, !mUrl) ? -1 : (mOutputData = null, mModulePolling = !0, mSharedArrayBuffers)
                },
                9389058: () => {
                    window.waitForAudioWorklet = function(e, r) {
                        var t = null;
                        if (e()) t = setInterval(function() {
                            e() || (r(), clearInterval(t))
                        }, 50);
                        else return r(), null;
                        return t
                    }
                },
                9389330: (e, r, t, n) => {
                    mFastpathPayload = {}, mFastpathPayload.heapBuffer = te.buffer, mFastpathPayload.dataOffset = e, mFastpathPayload.syncOffset = r, mFastpathPayload.channelCount = t, mFastpathPayload.bufferSize = n
                },
                9389541: () => {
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
                9390545: () => {
                    mStartInterval && clearInterval(mStartInterval), mStopInterval && clearInterval(mStopInterval), mSuspendInterval && clearInterval(mSuspendInterval), mResumeInterval && clearInterval(mResumeInterval), mWorkletNode && (mWorkletNodeConnected && mWorkletNode.disconnect(), mWorkletNode.port.onmessage = null, delete mWorkletNode), mContext && (mContext.close(), delete mContext)
                },
                9390963: () => {
                    mStartInterval = waitForAudioWorklet(function() {
                        return mWorkletNode === null && mModulePolling
                    }, function() {
                        mWorkletNode && (mWorkletNode.connect(mContext.destination), mWorkletNodeConnected = !0)
                    })
                },
                9391181: () => {
                    mStartInterval && (clearInterval(mStartInterval), mStartInterval = null), mStopInterval && (clearInterval(mStopInterval), mStopInterval = null), mModulePolling = !1, mWorkletNode && mWorkletNodeConnected && (mWorkletNode.disconnect(), mWorkletNodeConnected = !1)
                },
                9391467: (e, r, t) => {
                    const n = e,
                        a = r,
                        i = t;
                    for (var o = te.subarray(n / 4 >>> 0, n / 4 + a * i >>> 0), s = 0; s < i; s++) {
                        const l = s * a;
                        for (var c = 0; c < a; c++) mOutputData[c + l] = o[c * i + s]
                    }
                },
                9391887: (e, r, t, n) => {
                    const a = e,
                        i = r,
                        o = t,
                        s = n;
                    var c = te.subarray(a / 4 >>> 0, a / 4 + i * o >>> 0);
                    const l = o * s * i;
                    for (var u = 0; u < o; u++) {
                        const b = u * i + l;
                        for (var _ = 0; _ < i; _++) mOutputData[_ + b] = c[_ * o + u]
                    }
                },
                9392411: () => {
                    mContext && mContext.suspend()
                },
                9392453: () => (mContext && mContext.resume(), mWorkletNode),
                9392515: () => (contextForCheck = new(window.AudioContext || window.webkitAudioContext), contextForCheck ? (retValue = 0, self.AudioWorkletNode && contextForCheck.audioWorklet.addModule && (retValue = 1), contextForCheck.close(), delete contextForCheck, retValue) : 0),
                9392804: (e, r) => {
                    const t = e,
                        n = r,
                        a = navigator.userAgentData ? navigator.userAgentData.platform === "Android" : /Android/i.test(navigator.userAgent);
                    return console.log("[FMOD] DSP buffer size override " + (a && n ? "ON" : "OFF") + " (android=" + (a ? "yes" : "no") + ", bufferSize=" + t + (t !== 0 && !n ? " invalid" : "") + ")"), a ? 1 : 0
                },
                9393266: (e, r, t, n) => {
                    const i = C(e).split(/[\/]/).pop() || "MicroProfilerDump.html";
                    if (globalThis.__downloadMicroProfile) {
                        const o = R.slice(r, r + t),
                            s = n ? "application/octet-stream" : "text/html;charset=utf-8";
                        globalThis.__downloadMicroProfile(o, i, s)
                    } else console.error("[MicroProfiler] browser download helper is unavailable")
                },
                9393676: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: C(e),
                        errorMessage: C(r)
                    })
                },
                9393792: (e, r) => {
                    globalThis.__resolveGameExit({
                        reason: "crash",
                        errorType: C(e),
                        errorMessage: C(r)
                    })
                },
                9393908: e => {
                    console.warn("[wasm-cors] engine sent non-allowlisted request header: " + C(e))
                },
                9394005: (e, r) => {
                    f.saveIxpSettings && f.saveIxpSettings(C(e, r))
                }
            };

        function ga(e, r, t, n) {
            const a = navigator.getGamepads()[e];
            if (a) {
                if (a.vibrationActuator) {
                    a.vibrationActuator.playEffect("dual-rumble", {
                        startDelay: 0,
                        duration: n,
                        strongMagnitude: r,
                        weakMagnitude: t
                    }).catch(() => {});
                    return
                }
                for (const i of a.hapticActuators || []) Promise.resolve(i.pulse(Math.max(r, t), n)).catch(() => {})
            }
        }
        ga.sig = "viffi";

        function va(e) {
            const r = navigator.getGamepads()[e];
            if (r) {
                if (r.vibrationActuator) {
                    r.vibrationActuator.reset().catch(() => {});
                    return
                }
                for (const t of r.hapticActuators || []) Promise.resolve(t.reset ? t.reset() : t.pulse(0, 1)).catch(() => {})
            }
        }
        va.sig = "vi";

        function ba(e, r) {
            const t = C(r),
                n = navigator.getGamepads()[e];
            if (!n) return 0;
            const a = n.vibrationActuator;
            if (a) return a.effects ? a.effects.includes(t) ? 1 : 0 : a.type ? a.type === t ? 1 : 0 : t === "dual-rumble" ? 1 : 0;
            const i = n.hapticActuators;
            return i && i.length > 0 && t === "dual-rumble" ? 1 : 0
        }
        ba.sig = "iii";

        function ha(e, r) {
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
                l = _ => _ && _.name === "NotAllowedError",
                u = _ => {
                    if (window.__rbxShareRequest !== n) return;
                    const b = () => {
                            E.remove(), window.__rbxSharePrompt === E && (window.__rbxSharePrompt = null)
                        },
                        x = () => o().then(b, () => E.showError("The browser blocked copying to the clipboard.")),
                        S = () => navigator.share({
                            text: t
                        }).then(b, h => {
                            if (!c(h)) {
                                if (s(h)) {
                                    b();
                                    return
                                }
                                x()
                            }
                        }),
                        E = window.__rbxTabPrompt.create({
                            heading: _ ? "Share" : "Copy to clipboard",
                            description: t,
                            cancelLabel: "Cancel",
                            openLabel: _ ? "Share" : "Copy",
                            onCancel: b,
                            onOpen: _ ? S : x
                        });
                    window.__rbxSharePrompt = E, E.focus()
                };
            if (i) {
                navigator.share({
                    text: t
                }).catch(_ => {
                    if (!(s(_) || c(_))) {
                        if (l(_)) {
                            u(!0);
                            return
                        }
                        o().catch(() => u(!1))
                    }
                });
                return
            }
            o().catch(() => u(!1))
        }
        ha.sig = "vii";

        function ya(e, r, t) {
            return V.handleAsync(async () => {
                const n = t === 1 / 0 ? void 0 : t,
                    a = Atomics.waitAsync(m, e >> 2, r, n);
                if (a.async) {
                    const i = await a.value;
                    return i === "ok" ? 0 : i === "not-equal" ? 1 : 2
                }
                return a.value === "ok" ? 0 : a.value === "not-equal" ? 1 : 2
            })
        }
        ya.sig = "iiid";

        function wa() {
            f.currentInput && f.currentInput.focus()
        }
        wa.sig = "v";

        function xa(e, r, t, n, a) {
            for (const s of [f.inputElement, f.textAreaElement]) s && (s.style.display = "none");
            const i = t ? f.textAreaElement : f.inputElement;
            t ? i.rows = n ? 2 : 1 : i.type = C(e);
            const o = C(r);
            o ? i.setAttribute("inputmode", o) : i.removeAttribute("inputmode"), a ? (i.removeAttribute("autocomplete"), i.removeAttribute("autocorrect"), i.removeAttribute("spellcheck")) : (i.setAttribute("autocomplete", "off"), i.setAttribute("autocorrect", "off"), i.setAttribute("spellcheck", "false")), i.readOnly = !1, i.style.display = "block", f.currentInput = i, f.currentInputMultiline = n
        }
        xa.sig = "viiiii";

        function Ca(e) {
            f.currentInput && (f.currentInput.style.textAlign = C(e))
        }
        Ca.sig = "vi";

        function Sa() {
            f.inputContainer && (f.inputContainer.style.clipPath = ""), f.currentInput && (f.currentInput.style.display = "none", f.currentInput = null)
        }
        Sa.sig = "v";

        function ka(e) {
            const r = document.getElementById("canvas"),
                t = f.inputContainer;
            r && t && (r.style.transform = `translateY(${e}px)`, t.style.transform = `translateY(${e}px)`)
        }
        ka.sig = "vf";

        function Ta(e) {
            const r = f.inputContainer,
                t = f.currentInput;
            r && t && (t.style.background = e ? "none" : "white", r.style.zIndex = e ? 100 : -100)
        }
        Ta.sig = "vi";

        function Aa(e, r, t, n, a, i) {
            const o = f.currentInput;
            if (!o) return;
            const s = `rbx-${C(e)}`,
                c = window.__wasmLoaderContext.engineBase + C(r),
                l = t > 0 ? t : 400;
            if (o.style.fontFamily = `"${s}", sans-serif`, o.style.fontWeight = `${l}`, o.style.fontSize = `${n}px`, o.style.fontStyle = a ? "italic" : "normal", s in f.fontMap) return;
            const u = performance.now(),
                _ = {
                    weight: `${l}`,
                    style: a ? "italic" : "normal"
                },
                b = i ? fetch(c).then(x => {
                    if (!x.ok) throw new Error(`HTTP ${x.status}`);
                    return x.arrayBuffer()
                }).then(x => new FontFace(s, x, _).load()) : new FontFace(s, `url(${JSON.stringify(c)})`, _).load();
            f.fontMap[s] = b.then(x => (document.fonts.add(x), x), x => {
                delete f.fontMap[s];
                const S = Array.from(document.fonts).map(E => `${E.family}:${E.status}`);
                console.error(`[HtmlTextInput] font load failed name=${s} url=${c} after ${Math.round(performance.now()-u)}ms`, x, `page font faces: ${S.join(", ")}`)
            })
        }
        Aa.sig = "viiifii";

        function Ba() {
            const e = f.inputContainer,
                r = f.currentInput;
            e && r && (e.style.zIndex = -100, r.blur())
        }
        Ba.sig = "v";

        function Ea(e) {
            f.currentInput && (f.currentInput.style.lineHeight = e > 0 ? `${e}px` : "")
        }
        Ea.sig = "vf";

        function Fa(e, r, t, n) {
            const a = f.inputContainer,
                i = f.currentInput;
            a && i && (a.style.left = `${e}px`, a.style.top = `${r}px`, a.style.width = `${t}px`, a.style.height = `${n}px`, i.style.width = `${t}px`, i.style.maxHeight = `${n}px`)
        }
        Fa.sig = "vffff";

        function Ia(e, r) {
            f.currentInput && (f.currentInput.value = C(e, r))
        }
        Ia.sig = "vii";

        function Da(e, r) {
            const t = f.currentInput;
            if (!t) return;
            const n = f.encoder.encode(t.value),
                a = s => f.decoder.decode(n.subarray(0, Math.max(0, Math.min(s, n.length)))).length,
                i = a(e),
                o = a(r);
            t.setSelectionRange(Math.min(i, o), Math.max(i, o), i < o ? "backward" : "forward")
        }
        Da.sig = "vii";

        function Ma(e, r, t, n) {
            f.currentInput && (f.currentInput.style.color = `rgb(${Math.floor(e*255)} ${Math.floor(r*255)} ${Math.floor(t*255)} / ${n})`)
        }
        Ma.sig = "vffff";

        function Oa(e, r, t, n) {
            const a = f.inputContainer;
            if (a) {
                const i = e > 0 || r > 0 || t > 0 || n > 0;
                a.style.clipPath = i ? `inset(${e}px ${r}px ${t}px ${n}px)` : ""
            }
        }
        Oa.sig = "vffff";

        function Ra(e) {
            f.currentInput && (f.currentInput.readOnly = e)
        }
        Ra.sig = "vi";

        function Wa(e) {
            f.inputContainer && (f.inputContainer.style.alignItems = C(e))
        }
        Wa.sig = "vi";

        function La(e, r) {
            f.pendingBytes && R.set(f.pendingBytes.subarray(0, r), e >>> 0)
        }
        La.sig = "vii";

        function rg(e, r, t, n, a, i) {
            return V.handleAsync(async () => {
                try {
                    const o = t ? "image/png" : "image/jpeg";
                    let s = 0,
                        c = 0,
                        l = 0;
                    if (typeof ImageDecoder == "function" && await ImageDecoder.isTypeSupported(o)) {
                        const _ = new ImageDecoder({
                                data: R.subarray(e >>> 0, e + r >>> 0),
                                type: o,
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            }),
                            b = await _.decode();
                        s = b.image.codedWidth, c = b.image.codedHeight;
                        const x = s * c * 4;
                        if (l = H(x), !l) return b.image.close(), _.close(), -1;
                        await b.image.copyTo(R.subarray(l >>> 0, l + x >>> 0), {
                            format: "RGBA",
                            colorSpace: "srgb"
                        }), b.image.close(), _.close()
                    }
                    if (!l) {
                        const u = new Blob([R.subarray(e >>> 0, e + r >>> 0)], {
                                type: o
                            }),
                            _ = await createImageBitmap(u, {
                                premultiplyAlpha: "none",
                                colorSpaceConversion: "none"
                            });
                        s = _.width, c = _.height;
                        const x = new OffscreenCanvas(s, c).getContext("2d", {
                            willReadFrequently: !0
                        });
                        x.drawImage(_, 0, 0);
                        const S = x.getImageData(0, 0, s, c),
                            E = s * c * 4;
                        if (l = H(E), !l) return _.close(), -1;
                        R.set(S.data, l >>> 0), _.close()
                    }
                    return m[n >>> 2] = s, m[a >>> 2] = c, m[i >>> 2] = l, 0
                } catch (o) {
                    return console.warn("[image_decode] browser decode failed:", o), -1
                }
            })
        }

        function ja(e, r) {
            const i = window.__rbxLinkingPrompt;
            i && (i.remove(), window.__rbxLinkingPrompt = null);
            let o = null;
            try {
                o = new URL(C(e))
            } catch {}
            if (!o || o.protocol !== "https:" && o.protocol !== "http:") return console.warn("[Linking] openURL rejected a URL that is not http(s)"), 0;
            const s = () => {
                const u = window.open(o.href, "_blank");
                if (!u) return !1;
                try {
                    u.opener = null
                } catch {}
                return !0
            };
            if (navigator.userActivation && navigator.userActivation.isActive && s()) return 1;
            const c = u => {
                    l.remove(), window.__rbxLinkingPrompt === l && (window.__rbxLinkingPrompt = null), f._linking_on_prompt_result(r, u ? 1 : 0)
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
        ja.sig = "iii";

        function Pa(e) {
            const i = {
                pendingPresent: null,
                frameReady: !1,
                lastSwapTime: -1 / 0,
                swapCount: 0,
                rafInterval: 16.666666666666668,
                rafsPerSwap: 1
            };
            i.swap = function(l) {
                const u = i.pendingPresent;
                if (i.pendingPresent = null, i.frameReady = !1, i.lastSwapTime = l, i.swapCount = i.swapCount + 1 | 0, !!u) try {
                    u()
                } catch (_) {
                    console.error("[FramePacing] present failed", _)
                }
            }, f.rbxFramePacing = i;
            const o = [];
            var s = -1;

            function c(l) {
                requestAnimationFrame(c), s >= 0 && l - s > 1 && (o.push(l - s), o.length == 32 && (o.sort(function(_, b) {
                    return _ - b
                }), i.rafInterval = o[8], o.length = 0)), s = l;
                const u = e ? (i.rafsPerSwap - .5) * i.rafInterval : 15;
                !i.frameReady || l - i.lastSwapTime < u || i.swap(l)
            }
            requestAnimationFrame(c)
        }
        Pa.sig = "vi";

        function Ga() {
            if (!f._mainLoopChan) {
                var e = new MessageChannel;
                f._mainLoopChan = e;
                var r = 1,
                    t = 0;
                e.port1.onmessage = async function() {
                    var n = performance.now() - t;
                    n < r && await new Promise(function(a) {
                        setTimeout(a, r - n)
                    }), t = performance.now();
                    try {
                        await f._main_loop_iteration()
                    } catch (a) {
                        f.activeMicroProfileCaptureRequest && (f.activeMicroProfileCaptureRequest.reject(a), f.activeMicroProfileCaptureRequest = void 0), console.error("main_loop_iteration threw", a), f.reportEngineError?.(a), a instanceof WebAssembly.RuntimeError && f.markEngineFaulted?.()
                    }
                    e.port2.postMessage(0)
                }, e.port2.postMessage(0)
            }
        }
        Ga.sig = "v";

        function Ua() {
            f.rbxFramePacing.swap(performance.now())
        }
        Ua.sig = "v";

        function Va() {
            f.rbxFramePacing.frameReady = !0
        }
        Va.sig = "v";

        function Na() {
            var e = !1;
            return "maxTouchPoints" in navigator && (e = navigator.maxTouchPoints > 0), e
        }
        Na.sig = "i";

        function Ja() {
            return f && typeof f.isMobileDevice == "function" ? f.isMobileDevice() : /Mobi|Android/i.test(navigator.userAgent)
        }
        Ja.sig = "i";

        function Ha() {
            return !matchMedia("(hover: none), (pointer: coarse)").matches
        }
        Ha.sig = "i";

        function za() {
            return matchMedia("(pointer: fine)").matches
        }
        za.sig = "i";

        function $a() {
            const e = f.lastPointerType;
            return e === "touch" ? !1 : e !== "pen" ? !0 : (f.penFiresTouchEvents === null && f.penContactActive && (f.penFiresTouchEvents = !1), f.penFiresTouchEvents === !1)
        }
        $a.sig = "i";

        function qa() {
            return f && typeof f.getEffectiveDevicePixelRatio == "function" ? f.getEffectiveDevicePixelRatio() : window.devicePixelRatio || 1
        }
        qa.sig = "d";

        function Xa() {
            f.lastPointerType = "mouse", f.penFiresTouchEvents = null, f.penContactActive = !1;
            const e = r => {
                f.lastPointerType = r.pointerType, r.pointerType === "pen" && (r.type === "pointerdown" ? f.penContactActive = !0 : (r.type === "pointerup" || r.type === "pointercancel") && (f.penContactActive = !1))
            };
            for (const r of ["pointerover", "pointerenter", "pointerdown", "pointermove", "pointerup", "pointercancel", "pointerout", "pointerleave"]) window.addEventListener(r, e, {
                capture: !0,
                passive: !0
            });
            window.addEventListener("touchstart", () => {
                f.lastPointerType === "pen" && (f.penFiresTouchEvents = !0)
            }, {
                capture: !0,
                passive: !0
            })
        }
        Xa.sig = "v";

        function Ka() {
            return matchMedia("(hover: none), (pointer: coarse)").matches
        }
        Ka.sig = "i";

        function Ya(e) {
            k.keyEvent || (k.keyEvent = e)
        }
        Ya.sig = "vi";

        function Qa() {
            return f.rbxFramePacing.rafInterval
        }
        Qa.sig = "d";

        function Za() {
            return f.rbxFramePacing.swapCount
        }
        Za.sig = "i";

        function ei(e) {
            f.rbxFramePacing.rafsPerSwap = e
        }
        ei.sig = "vi";

        function ri() {
            return performance.now()
        }
        ri.sig = "d";

        function ti() {
            return document.visibilityState === "visible" ? 1 : 0
        }
        ti.sig = "i";

        function ni(e, r) {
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
                f.webTransportProbeResult = a, console.info("[WebTransport probe]", a)
            })
        }
        ni.sig = "vii";

        function ai(e, r) {
            const t = f.webTransportProbeResult;
            return t ? (G(t, e, r), delete f.webTransportProbeResult, !0) : !1
        }
        ai.sig = "iii";

        function ii() {
            return window.__webClientWasmCacheState || 0
        }
        ii.sig = "i";

        function oi(e) {
            const r = document.getElementById("canvas"),
                t = f.inputContainer;
            r && t && (r.style.transform = `translateY(${e}px)`, t.style.transform = `translateY(${e}px)`)
        }
        oi.sig = "vf";

        function si(e, r, t, n) {
            const a = f.currentInput;
            if (a) {
                const i = Math.floor(e * 255),
                    o = Math.floor(r * 255),
                    s = Math.floor(t * 255);
                a.style.color = `rgb(${i} ${o} ${s} / ${n})`
            }
        }
        si.sig = "vffff";

        function ci() {
            const e = f.inputContainer,
                r = f.currentInput;
            e && r && (e.style.zIndex = -100, r.blur())
        }
        ci.sig = "v";

        function li(e, r, t) {
            var n = C(e),
                a = null;
            n == "text" || n == "no-suggestions" ? (!r && !t ? (a = f.inputElement, a.type = "text") : a = f.textAreaElement, n == "no-suggestions" ? (a.setAttribute("autocomplete", "off"), a.setAttribute("autocorrect", "off"), a.setAttribute("spellcheck", "false")) : (a.removeAttribute("autocomplete"), a.removeAttribute("autocorrect"), a.removeAttribute("spellcheck"))) : (a = f.inputElement, a.type = n), a.tagName === "TEXTAREA" && (a.rows = r ? 2 : 1), a.style.display = "block", f.currentInput = a, f.currentInputMultiline = r
        }
        li.sig = "viii";

        function ui(e) {
            f.pendingBytes && R.set(f.pendingBytes, e >>> 0)
        }
        ui.sig = "vi";

        function fi() {
            const e = f.currentInput;
            e && e.focus()
        }
        fi.sig = "v";

        function di() {
            f.currentInput && (f.currentInput.style.display = "none", f.currentInput = null)
        }
        di.sig = "v";

        function _i(e) {
            const r = f.currentInput;
            r && (r.style.textAlign = C(e))
        }
        _i.sig = "vi";

        function mi(e) {
            const r = f.inputContainer,
                t = f.currentInput;
            r && t && (e ? (t.style.background = "none", r.style.zIndex = 100) : (t.style.background = "white", r.style.zIndex = -100))
        }
        mi.sig = "vi";

        function pi(e) {
            const r = f.inputContainer;
            r && (r.style.alignItems = C(e))
        }
        pi.sig = "vi";

        function gi(e, r, t, n, a, i) {
            const o = C(e),
                s = window.__wasmLoaderContext.engineBase + C(r),
                c = f.currentInput;
            if (!c) {
                console.warn(`[WebKeyboard] setup_font: no current text input for ${o}`);
                return
            }
            const l = `rbx-${o}`,
                u = t > 0 ? t : 400;
            if (c.style.fontFamily = `"${l}", sans-serif`, c.style.fontWeight = `${u}`, c.style.fontSize = `${n}px`, c.style.fontStyle = a ? "italic" : "normal", l in f.fontMap) return;
            const _ = performance.now(),
                b = {
                    weight: `${u}`,
                    style: a ? "italic" : "normal"
                },
                x = i ? fetch(s).then(S => {
                    if (!S.ok) throw new Error(`HTTP ${S.status}`);
                    return S.arrayBuffer()
                }).then(S => new FontFace(l, S, b).load()) : new FontFace(l, `url(${JSON.stringify(s)})`, b).load();
            f.fontMap[l] = x.then(S => (document.fonts.add(S), S), S => {
                delete f.fontMap[l];
                const E = Array.from(document.fonts).map(h => `${h.family}:${h.status}`);
                console.error(`[WebKeyboard] font load failed name=${l} url=${s} after ${Math.round(performance.now()-_)}ms`, S, `page font faces: ${E.join(", ")}`)
            })
        }
        gi.sig = "viiifii";

        function vi(e, r, t) {
            const n = f.currentInput;
            if (n) {
                const a = C(e),
                    i = f.encoder.encode(a),
                    o = f.decoder.decode(i.subarray(0, r)).length,
                    s = t == r ? o : f.decoder.decode(i.subarray(0, t)).length;
                n.value = a, n.selectionStart = o, n.selectionEnd = s
            } else console.error("Could not find current text input to update.")
        }
        vi.sig = "viii";

        function bi(e, r, t, n) {
            const a = f.inputContainer,
                i = f.currentInput;
            a && i ? (a.style.left = `${e}px`, a.style.top = `${r}px`, a.style.width = `${t}px`, a.style.height = `${n}px`, i.style.width = `${t}px`, i.style.maxHeight = `${n}px`) : console.error("Could not find current text input to update.")
        }
        bi.sig = "vffff";

        function hi(e) {
            return V.handleAsync(async () => {
                try {
                    if (!globalThis.navigator || !navigator.storage || typeof navigator.storage.getDirectory != "function") return;
                    await (await navigator.storage.getDirectory()).removeEntry(C(e), {
                        recursive: !0
                    })
                } catch {}
            })
        }
        hi.sig = "vi";

        function yi(e, r, t) {
            return V.handleAsync(async () => {
                try {
                    if (!globalThis.navigator || !navigator.storage || typeof navigator.storage.getDirectory != "function") return 0;
                    const n = await navigator.storage.getDirectory();
                    let a;
                    try {
                        a = await n.getDirectoryHandle(C(e), {
                            create: !1
                        })
                    } catch {
                        return 0
                    }
                    const i = [];
                    for await (const [u, _] of a.entries()) _.kind === "file" && !(parseInt(u, 10) >= t) && i.push(u);
                    i.sort(), i.reverse();
                    const o = [];
                    for (const u of i) {
                        let _ = null;
                        try {
                            _ = await (await (await a.getFileHandle(u, {
                                create: !1
                            })).getFile()).text()
                        } catch {}
                        try {
                            await a.removeEntry(u)
                        } catch {
                            continue
                        }
                        _ !== null && o.length < r && o.push(_)
                    }
                    if (o.length === 0) return 0;
                    const s = JSON.stringify(o),
                        c = Z(s) + 1,
                        l = H(c);
                    return l === 0 ? 0 : (G(s, l, c), l)
                } catch (n) {
                    return console.warn("[CrashReporter] reading stored crashes failed:", n), 0
                }
            })
        }
        yi.sig = "iiid";

        function wi(e) {
            z(e)
        }
        wi.sig = "vi";

        function xi(e) {
            const r = f.__rbxWasmRna,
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
        xi.sig = "vi";

        function Ci(e, r, t, n, a, i, o, s, c, l, u, _, b, x) {
            const S = C(r),
                E = [];
            for (let T = 0; T < n; ++T) E.push(C(p[(t >> 2) + T >>> 0]));
            const h = f.__rbxWasmRna || (f.__rbxWasmRna = {
                conns: new Map
            });
            h.findConn || (h.findConn = function(T) {
                return h.conns.get(Number(T) >>> 0)
            }), h.pendingCallbacks = h.pendingCallbacks || [];
            const I = Number(e) >>> 0;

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

            function M(T) {
                const y = A(T);
                return "name=" + y.name + " message=" + y.message + " source=" + y.source + " streamErrorCode=" + y.streamErrorCode + " value=" + y.value + " stack=" + y.stack
            }

            function $(T) {
                if (!l) return 0;
                const y = T && T.streamErrorCode;
                return Number.isInteger(y) && y > 0 && y <= 4294967295 ? y : 0
            }
            if (h.queueDeferredCallback || (h.queueDeferredCallback = function(T) {
                    h.pendingCallbacks.push(T), h.schedulePendingCallbackDrain()
                }), h.drainPendingCallbacks || (h.drainPendingCallbacks = async function() {
                    if (h.drainingPendingCallbacks || !h.pendingCallbacks || h.pendingCallbacks.length === 0) return;
                    h.drainingPendingCallbacks = !0;
                    const T = h.pendingCallbacks;
                    h.pendingCallbacks = [];
                    async function y(w, j) {
                        const Y = f[w];
                        return typeof Y == "function" ? (await Y.apply(null, j), !0) : !1
                    }
                    try {
                        for (const w of T) try {
                            switch (w.kind) {
                                case "handshake":
                                    await y("rbx_wasm_rna_on_handshake", [w.id, w.isCompleted, w.hasError, w.errorName, w.errorSource, w.streamErrorCode, w.closeCode]);
                                    break;
                                case "connectSuccess":
                                    await y("rbx_wasm_rna_on_connect_success", [w.id, w.maxDatagramSize]);
                                    break;
                                case "connectError":
                                    await y("rbx_wasm_rna_on_connect_error", [w.id]);
                                    break;
                                case "closeComplete":
                                    await y("rbx_wasm_rna_on_close_complete", [w.id]);
                                    break;
                                case "connectionClosed":
                                    await y("rbx_wasm_rna_on_connection_closed", [w.id, w.closeCode, w.serializedReasonClass, w.hasSerializedStateReason]);
                                    break;
                                case "streamAccepted":
                                    await y("rbx_wasm_rna_on_stream_accepted", [w.id, w.streamId]);
                                    break;
                                case "receiveRingSlot":
                                    await y("rbx_wasm_rna_on_receive_ring_slot", [w.id, w.receiveKind, w.streamId, w.slotIndex, w.dataLen]);
                                    break;
                                case "streamFin":
                                    await y("rbx_wasm_rna_on_stream_fin", [w.id, w.streamId]);
                                    break;
                                case "streamError":
                                    await y("rbx_wasm_rna_on_stream_error", [w.id, w.streamId, w.streamErrorCode || 0]);
                                    break;
                                case "streamWriteSuccess":
                                    await y("rbx_wasm_rna_on_stream_write_success", [w.id, w.streamId, w.bytesWritten]);
                                    break;
                                case "streamWriteError":
                                    await y("rbx_wasm_rna_on_stream_write_error", [w.id, w.streamId]);
                                    break;
                                case "datagramAcked":
                                    await y("rbx_wasm_rna_on_datagram_acked", [w.id, w.datagramHi, w.datagramLo]);
                                    break;
                                case "datagramLost":
                                    await y("rbx_wasm_rna_on_datagram_lost", [w.id, w.datagramHi, w.datagramLo]);
                                    break;
                                case "connectionStats":
                                    await y("rbx_wasm_rna_on_connection_stats", [w.id].concat(w.values));
                                    break;
                                default:
                                    console.error("[WASM-RNA] JS unknown deferred callback kind=" + w.kind);
                                    break
                            }
                        } catch (j) {
                            if (console.error("[WASM-RNA] JS deferred callback failed kind=" + w.kind + " error=" + M(j)), w.kind === "receiveRingSlot" && w.receiveKind === 0) try {
                                await y("rbx_wasm_rna_on_stream_error", [w.id, w.streamId, 0])
                            } catch (Y) {
                                console.error("[WASM-RNA] JS deferred stream error callback failed error=" + M(Y))
                            }
                        }
                    } finally {
                        h.drainingPendingCallbacks = !1, h.pendingCallbacks.length !== 0 && h.schedulePendingCallbackDrain()
                    }
                }), !h.schedulePendingCallbackDrain) {
                const T = new MessageChannel;
                h.callbackDrainChannel = T, h.callbackDrainScheduled = !1, h.schedulePendingCallbackDrain = function() {
                    h.callbackDrainScheduled || (h.callbackDrainScheduled = !0, T.port2.postMessage(0))
                }, T.port1.onmessage = async function() {
                    h.callbackDrainScheduled = !1;
                    try {
                        await h.drainPendingCallbacks()
                    } catch (y) {
                        console.error("[WASM-RNA] JS callback drain failed error=" + M(y))
                    }
                }
            }

            function U(T) {
                h.queueDeferredCallback(T)
            }

            function O(T) {
                const y = atob(T),
                    w = new Uint8Array(y.length);
                for (let j = 0; j < y.length; ++j) w[j] = y.charCodeAt(j);
                return w
            }

            function br(T) {
                if (typeof T != "string") return null;
                if (T.startsWith("RBX1:")) return T.length === 13 && /^RBX1:[0-9a-f]{8}$/.test(T) ? parseInt(T.slice(5), 16) : 0;
                const y = new TextEncoder().encode(T);
                if (y.byteLength < 8) return null;
                for (let w = 0; w < 4; ++w)
                    if (y[w] > 127) return 0;
                return y[0] * 16777216 + (y[1] << 16) + (y[2] << 8) + y[3] >>> 0
            }
            if (typeof WebTransport > "u") {
                console.error("[WASM-RNA] JS WebTransport is unavailable"), U({
                    kind: "connectError",
                    id: I
                });
                return
            }
            const B = {
                transport: null,
                streams: new Map,
                datagramWriter: null,
                nextIncomingStreamId: 3,
                closed: !1,
                fixConnOwnership: !!u,
                receiveDataPtr: Number(a),
                receiveHeadPtr: Number(i),
                receiveTailPtr: Number(o),
                receiveSlotSize: Number(s),
                receiveSlotCount: Number(c),
                droppedDatagrams: 0
            };
            _ && (B.datagramWritableCompatEnabled = !0), h.conns.set(I, B), B.isCurrentConnection = () => h.conns.get(I) === B, B.isActive = () => !B.closed && (!B.fixConnOwnership || B.isCurrentConnection());
            const Qe = 0,
                mt = 1;
            B.tryWriteReceiveRingSlot = function(T, y, w, j) {
                if (B.fixConnOwnership && !B.isActive()) return 0;
                const Y = B.receiveHeadPtr >>> 2,
                    J = B.receiveTailPtr >>> 2,
                    de = Atomics.load(f.HEAP32, Y) >>> 0,
                    yr = Atomics.load(f.HEAP32, J) >>> 0;
                if (de - yr >>> 0 >= B.receiveSlotCount) return 0;
                const Se = Math.min(w.byteLength - j, B.receiveSlotSize),
                    ss = de % B.receiveSlotCount,
                    qp = B.receiveDataPtr + ss * B.receiveSlotSize;
                return f.HEAPU8.set(w.subarray(j, j + Se), qp), Atomics.store(f.HEAP32, Y, de + 1 | 0), U({
                    kind: "receiveRingSlot",
                    id: I,
                    receiveKind: T,
                    streamId: y,
                    slotIndex: ss,
                    dataLen: Se
                }), Se
            };
            async function pt() {
                try {
                    const T = B.transport.incomingUnidirectionalStreams.getReader();
                    for (;;) {
                        const y = await T.read();
                        if (y.done || !B.isActive()) return;
                        const w = B.nextIncomingStreamId;
                        B.nextIncomingStreamId += 4;
                        const j = y.value;
                        B.streams.set(w, {
                            readable: j,
                            reader: null,
                            readLoopActive: !1,
                            paused: !0,
                            cancelled: !1,
                            pendingChunk: null,
                            pendingChunkOffset: 0,
                            awaitingReceiveConsumption: !1
                        }), U({
                            kind: "streamAccepted",
                            id: I,
                            streamId: w
                        })
                    }
                } catch (T) {
                    if (B.isActive()) {
                        if (console.error("[WASM-RNA] JS incoming stream reader failed", {
                                id: I,
                                error: A(T)
                            }), l && T && T.source === "session") return;
                        B.closed = !0;
                        try {
                            B.transport && B.transport.close({
                                closeCode: 0,
                                reason: "incoming stream reader failed"
                            })
                        } catch {}
                        h.conns.delete(I), U({
                            kind: "connectError",
                            id: I
                        })
                    }
                }
            }

            function fe(T, y) {
                if (!(!y || !y.readable || !B.isActive() || y.cancelled || y.paused || y.readLoopActive || y.awaitingReceiveConsumption)) {
                    if (y.pendingChunk) {
                        const w = B.tryWriteReceiveRingSlot(Qe, T, y.pendingChunk, y.pendingChunkOffset);
                        if (w === 0) return;
                        y.pendingChunkOffset += w, y.awaitingReceiveConsumption = !0;
                        return
                    }
                    gt(T, y)
                }
            }
            async function gt(T, y) {
                if (!(y.readLoopActive || y.awaitingReceiveConsumption || y.pendingChunk || !B.isActive() || y.cancelled || y.paused)) {
                    y.readLoopActive = !0, y.reader || (y.reader = y.readable.getReader());
                    try {
                        const w = await y.reader.read();
                        if (y.readLoopActive = !1, !B.isActive() || y.cancelled) return;
                        if (w.done) {
                            U({
                                kind: "streamFin",
                                id: I,
                                streamId: T
                            });
                            return
                        }
                        y.pendingChunk = w.value instanceof Uint8Array ? w.value : new Uint8Array(w.value), y.pendingChunkOffset = 0, y.pendingChunk.byteLength === 0 && (y.pendingChunk = null), fe(T, y)
                    } catch (w) {
                        if (y.readLoopActive = !1, B.isActive() && !y.cancelled) {
                            if (console.error("[WASM-RNA] JS stream read failed id=" + I + " streamId=" + T + " error=" + M(w)), l && w && w.source === "session") return;
                            U({
                                kind: "streamError",
                                id: I,
                                streamId: T,
                                streamErrorCode: $(w)
                            })
                        }
                    }
                }
            }
            B.onReceiveRingConsumed = function(T, y) {
                if (T === Qe) {
                    const w = B.streams.get(y);
                    w && w.readable && (w.awaitingReceiveConsumption = !1, w.pendingChunk && w.pendingChunkOffset >= w.pendingChunk.byteLength && (w.pendingChunk = null, w.pendingChunkOffset = 0), fe(y, w))
                }
                for (const [w, j] of B.streams) j && j.readable && j.pendingChunk && !j.awaitingReceiveConsumption && fe(w, j)
            }, B.resumeStreamRead = function(T) {
                const y = B.streams.get(T);
                !y || !y.readable || !B.isActive() || y.cancelled || (y.paused = !1, fe(T, y))
            };
            async function hr() {
                if (!B.transport.datagrams || !B.transport.datagrams.readable) return;
                const T = B.transport.datagrams.readable.getReader();
                try {
                    for (;;) {
                        const y = await T.read();
                        if (y.done || !B.isActive()) return;
                        const w = y.value instanceof Uint8Array ? y.value : new Uint8Array(y.value);
                        (w.byteLength > B.receiveSlotSize || B.tryWriteReceiveRingSlot(mt, 0, w, 0) === 0) && ++B.droppedDatagrams
                    }
                } catch (y) {
                    B.isActive() && console.error("[WASM-RNA] JS datagram reader stopped id=" + I + " error=" + M(y))
                }
            }

            function X(T) {
                if (typeof T.getStats != "function") return;

                function y(J) {
                    return typeof J == "bigint" && (J = Number(J)), typeof J == "number" && Number.isFinite(J) && J >= 0 ? J : -1
                }
                let w = !1,
                    j = null;

                function Y() {
                    if (!B.isActive()) {
                        clearInterval(j);
                        return
                    }
                    w || (w = !0, T.getStats().then(J => {
                        if (w = !1, !J || !B.isActive()) return;
                        const de = J.datagrams || {};
                        U({
                            kind: "connectionStats",
                            id: I,
                            values: [y(J.smoothedRtt), y(J.minRtt), y(J.rttVariation), y(J.estimatedSendRate), y(J.packetsSent), y(J.bytesSent), y(J.bytesSentOverhead), y(J.packetsReceived), y(J.bytesReceived), y(J.packetsLost), y(J.bytesLost), B.droppedDatagrams, y(de.droppedIncoming), y(de.expiredIncoming), y(de.expiredOutgoing), y(de.lostOutgoing)]
                        })
                    }, () => {
                        w = !1
                    }))
                }
                j = setInterval(Y, x), Y()
            }
            b && (B.reportHandshake = function(y, w, j, Y = -1) {
                B.reportHandshake = null;
                let J = "",
                    de = "",
                    yr = -1;
                try {
                    J = j && typeof j.name == "string" ? j.name.slice(0, 64) : "", de = j && typeof j.source == "string" ? j.source.slice(0, 64) : "";
                    const Se = j && j.streamErrorCode;
                    Number.isInteger(Se) && Se >= 0 && Se <= 4294967295 && (yr = Se)
                } catch {}
                U({
                    kind: "handshake",
                    id: I,
                    isCompleted: y,
                    hasError: w,
                    errorName: J,
                    errorSource: de,
                    streamErrorCode: yr,
                    closeCode: Y
                })
            });
            try {
                const T = E.length > 0 ? {
                        serverCertificateHashes: E.map(w => ({
                            algorithm: "sha-256",
                            value: O(w)
                        }))
                    } : void 0,
                    y = T ? new WebTransport(S, T) : new WebTransport(S);
                B.transport = y, y.ready.then(() => {
                    if (!B.isActive()) return;
                    let w = 0;
                    y.datagrams && typeof y.datagrams.maxDatagramSize == "number" && (w = y.datagrams.maxDatagramSize), B.reportHandshake && B.reportHandshake(!0, !1), U({
                        kind: "connectSuccess",
                        id: I,
                        maxDatagramSize: w >>> 0
                    }), pt(), hr(), x !== 0 && X(y)
                }, w => {
                    B.isActive() && (B.reportHandshake && B.reportHandshake(!1, !0, w), console.error("[WASM-RNA] JS WebTransport ready rejected", {
                        id: I,
                        error: A(w)
                    }), B.closed = !0, U({
                        kind: "connectError",
                        id: I
                    }))
                }), y.closed.then(w => {
                    if (!(B.fixConnOwnership && !B.isCurrentConnection())) {
                        if (!B.closed) {
                            B.closed = !0;
                            const j = w && typeof w.closeCode == "number" ? w.closeCode >>> 0 : 0;
                            if (B.reportHandshake) {
                                const J = w && typeof w.closeCode == "number" ? w.closeCode : -1;
                                B.reportHandshake(!1, !0, void 0, J)
                            }
                            const Y = br(w && w.reason);
                            U({
                                kind: "connectionClosed",
                                id: I,
                                closeCode: j,
                                serializedReasonClass: Y === null ? 0 : Y,
                                hasSerializedStateReason: Y !== null
                            })
                        }
                        h.conns.delete(I)
                    }
                }).catch(w => {
                    B.fixConnOwnership && !B.isCurrentConnection() || (console.error("[WASM-RNA] JS WebTransport closed rejected id=" + I + " error=" + M(w)), B.closed || (B.reportHandshake && B.reportHandshake(!1, !0, w), B.closed = !0, U({
                        kind: "connectError",
                        id: I
                    })), h.conns.delete(I))
                })
            } catch (T) {
                console.error("[WASM-RNA] JS WebTransport constructor threw", {
                    id: I,
                    url: S,
                    error: A(T)
                }), B.reportHandshake && B.reportHandshake(!1, !0, T), h.conns.delete(I), U({
                    kind: "connectError",
                    id: I
                })
            }
        }
        Ci.sig = "viiiiiiiiiiiiii";

        function Si() {
            return typeof WebTransport < "u"
        }
        Si.sig = "i";

        function ki(e, r) {
            const t = f.__rbxWasmRna,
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
        ki.sig = "vii";

        function Ti(e, r) {
            const t = f.__rbxWasmRna,
                n = t && t.findConn(e),
                a = n && n.streams.get(r);
            a && (a.paused = !0)
        }
        Ti.sig = "vii";

        function Ai(e, r, t) {
            const n = f.__rbxWasmRna,
                a = n && n.findConn(e);
            a && a.onReceiveRingConsumed && !a.closed && a.onReceiveRingConsumed(r, t)
        }
        Ai.sig = "viii";

        function Bi(e, r) {
            const t = f.__rbxWasmRna,
                n = t && t.findConn(e);
            n && n.resumeStreamRead && n.resumeStreamRead(r)
        }
        Bi.sig = "vii";

        function Ei(e) {
            const r = f.__rbxWasmRna,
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
        Ei.sig = "vi";

        function Fi(e, r, t, n, a) {
            const i = f.__rbxWasmRna,
                o = Number(e) >>> 0,
                s = i && i.findConn(e);

            function c(u) {
                i && i.queueDeferredCallback && (!s || !s.fixConnOwnership || s.isActive()) && i.queueDeferredCallback({
                    kind: u,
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
                const u = s.transport.datagrams;
                typeof u.createWritable == "function" && (s.datagramWriter = u.createWritable().getWriter())
            } catch {}
            s.datagramWriter || (s.datagramWriter = s.transport.datagrams.writable.getWriter());
            const l = new Uint8Array(t);
            l.set(f.HEAPU8.subarray(r, r + t)), s.datagramWriter.write(l).then(() => {
                c("datagramAcked")
            }).catch(() => {
                c("datagramLost")
            })
        }
        Fi.sig = "viiiii";

        function Ii(e, r) {
            const t = f.__rbxWasmRna,
                n = t && t.findConn(e),
                a = n && n.streams.get(r);
            if (a && (a.cancelled = !0, a.paused = !0, a.pendingChunk = null, a.pendingChunkOffset = 0), a && a.reader && a.reader.cancel) try {
                a.reader.cancel()
            } catch {} else if (a && a.readable && a.readable.cancel) try {
                a.readable.cancel()
            } catch {}
        }
        Ii.sig = "vii";

        function Di(e, r) {
            const t = f.__rbxWasmRna,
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
        Di.sig = "vii";

        function Mi(e, r, t, n) {
            const a = f.__rbxWasmRna,
                i = Number(e) >>> 0,
                o = a && a.findConn(e),
                s = o && o.streams.get(r);

            function c(u) {
                a && a.queueDeferredCallback && a.queueDeferredCallback(u)
            }
            if (!o || !s || !o.isActive() || o.fixConnOwnership && s.writeClosed) {
                c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                });
                return
            }
            const l = new Uint8Array(n);
            l.set(f.HEAPU8.subarray(t, t + n)), s.writeChain = s.writeChain.catch(() => {}).then(async () => {
                if (o.fixConnOwnership && (!o.isActive() || s.writeClosed)) return;
                const u = await s.ready;
                o.fixConnOwnership && (!u || !o.isActive() || s.writeClosed) || (await u.write(l), (!o.fixConnOwnership || o.isActive() && !s.writeClosed) && c({
                    kind: "streamWriteSuccess",
                    id: i,
                    streamId: r,
                    bytesWritten: n
                }))
            }).catch(u => {
                o.fixConnOwnership ? s.failWrite(u) : (console.error("[WASM-RNA] JS stream write failed id=" + i + " streamId=" + r + " len=" + n + " error=" + String(u)), c({
                    kind: "streamWriteError",
                    id: i,
                    streamId: r
                }))
            })
        }
        Mi.sig = "viiii";

        function Oi(e) {
            const r = f.rbxWebCodecs.frames,
                t = r.get(e);
            t && (r.delete(e), t.close())
        }
        Oi.sig = "vi";

        function Ri(e) {
            const r = f.rbxWebCodecs.codecs,
                t = r.get(e);
            r.delete(e);
            for (const n of t.outputs) n && n.close();
            t.codec.state !== "closed" && t.codec.close()
        }
        Ri.sig = "vi";

        function Wi() {
            const e = f.rbxWebCodecs || (f.rbxWebCodecs = {
                lastId: 0,
                codecs: new Map,
                frames: new Map,
                allocId(t) {
                    do this.lastId = this.lastId >= 4294967295 ? 1 : this.lastId + 1; while (t.has(this.lastId));
                    return this.lastId
                }
            });
            f.rbxWebCodecsGetFrame || (f.rbxWebCodecsGetFrame = t => e.frames.get(t) || null);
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
        Wi.sig = "i";

        function Li(e, r) {
            const t = f.rbxWebCodecs.codecs,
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
        Li.sig = "vii";

        function ji(e) {
            const r = f.rbxWebCodecs.codecs,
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
        ji.sig = "ii";

        function Pi(e) {
            const r = f.rbxWebCodecs.codecs.get(e);
            if (r.error) return;
            const t = r.epoch;
            r.codec.flush().then(() => {
                r.epoch === t && r.outputs.push(null)
            }, () => {})
        }
        Pi.sig = "vi";

        function Gi(e, r) {
            const t = f.rbxWebCodecs.codecs.get(e);
            return p[r >>> 2 >>> 0] = t.codec.decodeQueueSize + t.outputs.length, t.error
        }
        Gi.sig = "iii";

        function Ui(e) {
            const r = f.rbxWebCodecs.codecs.get(e);
            r.epoch++, r.discard.clear();
            for (const t of r.outputs) t && t.close();
            if (r.outputs.length = 0, !r.error) try {
                r.codec.reset(), r.codec.configure(r.config)
            } catch (t) {
                r.error = !0, console.error("[WebCodecs] reset failed:", t)
            }
        }
        Ui.sig = "vi";

        function Vi(e, r, t, n, a) {
            const i = f.rbxWebCodecs,
                o = i.codecs.get(e);
            if (o.outputs.length === 0) return 0;
            const s = o.outputs.shift();
            if (s === null) return 2;
            const c = i.allocId(i.frames);
            return i.frames.set(c, s), p[r >>> 2 >>> 0] = c, N[t >>> 3 >>> 0] = s.timestamp, m[n >>> 2 >>> 0] = s.displayWidth, m[a >>> 2 >>> 0] = s.displayHeight, 1
        }
        Vi.sig = "iiiiii";

        function Ni(e, r, t, n, a, i) {
            const o = {
                codec: C(r, t),
                optimizeForLatency: !0,
                hardwareAcceleration: C(i)
            };
            n > 0 && a > 0 && (o.codedWidth = n, o.codedHeight = a);
            const s = f.rbxWebCodecs.codecs.get(e);
            s.codecClass = typeof VideoDecoder == "function" ? VideoDecoder : null, s.config = o
        }
        Ni.sig = "viiiiii";

        function Ji(e, r, t, n, a, i, o, s) {
            const c = f.rbxWebCodecs.codecs.get(e);
            if (c.error) return;
            const l = new Uint8Array(t + a);
            l.set(R.subarray(r >>> 0 >>> 0, (r >>> 0) + t >>> 0)), l.set(R.subarray(n >>> 0 >>> 0, (n >>> 0) + a >>> 0), t), s && c.discard.add(i);
            try {
                c.codec.decode(new EncodedVideoChunk({
                    type: o ? "key" : "delta",
                    timestamp: i,
                    data: l,
                    transfer: [l.buffer]
                }))
            } catch (u) {
                c.error = !0, console.error("[WebCodecs] decode failed:", u)
            }
        }
        Ji.sig = "viiiiidii";

        function Hi() {
            return typeof wasmOffsetConverter < "u"
        }
        Hi.sig = "i";

        function zi(e, r, t, n) {
            const a = f.rbxWebCodecsGetFrame,
                i = a && a(n);
            if (!i) return !1;
            try {
                v.texSubImage2D(e, 0, r, t, v.RGBA, v.UNSIGNED_BYTE, i)
            } catch (o) {
                return console.error("[WebGL] texSubImage2D(VideoFrame) failed:", o), !1
            }
            return !0
        }
        zi.sig = "iiiii";

        function $i(e, r, t) {
            const n = f.rbxWebCodecsGetFrame,
                a = n && n(e);
            return a ? (p[r >>> 2 >>> 0] = a.displayWidth, p[t >>> 2 >>> 0] = a.displayHeight, !0) : !1
        }
        $i.sig = "iiii";

        function qi(e, r) {
            if (f.applyPendingResize && f.applyPendingResize()) {
                var t = f.canvas;
                return m[e >>> 2] = t.width, m[r >>> 2] = t.height, 1
            }
            return 0
        }
        qi.sig = "iii";

        function Xi(e, r, t, n, a, i, o) {
            const s = f.rbxWebCodecsGetFrame,
                c = s && s(t);
            if (!c) return !1;
            try {
                d.getJsObject(e).queue.copyExternalImageToTexture({
                    source: c
                }, {
                    texture: d.getJsObject(r),
                    origin: [n, a]
                }, [i, o])
            } catch (l) {
                return console.error("[WebGPU] copyExternalImageToTexture failed:", l), !1
            }
            return !0
        }
        Xi.sig = "iiiiiiii";

        function Ki(e, r, t) {
            const n = f.rbxWebCodecsGetFrame,
                a = n && n(e);
            return a ? (p[r >>> 2 >>> 0] = a.displayWidth, p[t >>> 2 >>> 0] = a.displayHeight, !0) : !1
        }
        Ki.sig = "iiii";

        function Yi() {
            f.applyPendingResize && f.applyPendingResize()
        }
        Yi.sig = "v";

        function Qi(e, r, t) {
            const n = d.getJsObject(e),
                a = d.getJsObject(r),
                i = d.getJsObject(t),
                o = f.rbxFramePacing;
            if (o) {
                n.queue.submit([i]), o.pendingPresent = function() {
                    const _ = f.canvas.getContext("webgpu"),
                        b = n.createCommandEncoder(),
                        x = _.getCurrentTexture();
                    b.copyTextureToTexture({
                        texture: a
                    }, {
                        texture: x
                    }, [Math.min(a.width, x.width), Math.min(a.height, x.height), 1]), n.queue.submit([b.finish()])
                };
                return
            }
            const s = f.canvas.getContext("webgpu"),
                c = n.createCommandEncoder(),
                l = s.getCurrentTexture();
            c.copyTextureToTexture({
                texture: a
            }, {
                texture: l
            }, [Math.min(a.width, l.width), Math.min(a.height, l.height), 1]);
            const u = c.finish();
            n.queue.submit([i]), n.queue.submit([u])
        }
        Qi.sig = "viii";

        function Zi() {
            const e = Number(new URLSearchParams(globalThis.location.search).get("webgpuTimestampInterval") || 4);
            return Number.isInteger(e) && e >= 1 && e <= 120 ? e : 4
        }
        Zi.sig = "i";

        function eo(e, r, t) {
            const n = f.rbxKeyboardLayout.get(C(e)) || "",
                a = n.toLocaleUpperCase();
            G(a.length === n.length ? a : n, r, t)
        }
        eo.sig = "viii";

        function ro() {
            const e = typeof navigator < "u" ? navigator.keyboard : void 0;
            if (!e || typeof e.getLayoutMap != "function") {
                f.rbxKeyboardLayout = null;
                return
            }
            f.rbxKeyboardLayout = void 0;
            try {
                e.getLayoutMap().then(function(r) {
                    f.rbxKeyboardLayout = r
                }, function() {
                    f.rbxKeyboardLayout = null
                })
            } catch {
                f.rbxKeyboardLayout = null
            }
        }
        ro.sig = "v";

        function to() {
            const e = f.rbxKeyboardLayout;
            return e === void 0 ? 0 : e === null ? -1 : 1
        }
        to.sig = "i";

        function no(e) {
            e < 0 ? delete Error.stackTraceLimit : Error.stackTraceLimit = e
        }
        no.sig = "vd";

        function ao() {
            const e = Error.stackTraceLimit;
            return Error.stackTraceLimit = 1 / 0, typeof e == "number" ? e : -1
        }
        ao.sig = "d";

        function io(e) {
            const r = f.hostInfo || {};
            return Number(r[C(e)]) | 0
        }
        io.sig = "ii";

        function oo(e, r, t) {
            const n = f.hostInfo || {};
            G(String(n[C(e)] || ""), r, t)
        }
        oo.sig = "viii";

        function so() {
            return navigator.hardwareConcurrency || 0
        }
        so.sig = "i";

        function co() {
            return performance.timeOrigin
        }
        co.sig = "d";

        function lo(e, r, t, n) {
            return V.handleAsync(async () => {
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
                    for await (const [b, x] of i.entries()) if (x.kind === "file") {
                        const S = await x.getFile();
                        if (S.size === 0) continue;
                        s += S.size, c++, r && o.push(a + "/" + b)
                    }
                    if (N[t >>> 3] = s, m[n >>> 2] = c, o.length === 0) return 0;
                    const l = o.join(`
`),
                        u = Z(l) + 1,
                        _ = H(u);
                    if (_ === 0) return m[n >>> 2] = -1, 0;
                    try {
                        G(l, _, u)
                    } catch {
                        return z(_), m[n >>> 2] = -1, 0
                    }
                    return _
                } catch (a) {
                    return console.error("rbx_opfs_category_list failed:", a), N[t >>> 3] = 0, m[n >>> 2] = -1, 0
                }
            })
        }
        lo.sig = "iiiii";

        function uo() {
            return V.handleAsync(async () => {
                try {
                    if (!navigator.storage || !navigator.storage.estimate) return -1;
                    const e = await navigator.storage.estimate();
                    return typeof e.usage == "number" ? e.usage : -1
                } catch (e) {
                    return console.error("rbx_cache_size failed:", e), -1
                }
            })
        }
        uo.sig = "d";

        function fo(e, r, t, n, a) {
            return V.handleAsync(async () => {
                try {
                    const i = Math.min(a, t);
                    if (i <= 0) return 0;
                    const o = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const l = await globalThis.rbxOpfsSyncRead(o, -1, u => {
                            const _ = u.getSize();
                            if (n >= _) return 0;
                            const b = Math.min(n + i, _) - n;
                            return u.read(R.subarray(r >>> 0, r + b >>> 0), {
                                at: n
                            })
                        });
                        if (l !== null) return l
                    }
                    const s = await globalThis.rbxOpfsWithHandle(o, !1, !0, (l, u) => {
                        if (n >= u.size) return null;
                        const _ = Math.min(n + i, u.size);
                        return u.slice(n, _).arrayBuffer()
                    });
                    if (s === null) return 0;
                    const c = new Uint8Array(s, 0, Math.min(s.byteLength, i));
                    return R.set(c, r >>> 0), c.length
                } catch {
                    return -1
                }
            })
        }
        fo.sig = "iiiiii";

        function _o(e) {
            return V.handleAsync(async () => {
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
        _o.sig = "ii";

        function mo(e, r) {
            return V.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const t = await navigator.storage.getDirectory(),
                        n = [];
                    let a = 0;
                    for (const [c, l] of await globalThis.rbxOpfsCategoryDirs(t))
                        for await (const [u, _] of l.entries()) if (_.kind === "file") {
                            const b = await _.getFile();
                            if (b.size === 0) continue;
                            a += b.size, n.push(c + "/" + u)
                        } if (n.length === 0) return 0;
                    const i = n.join(`
`),
                        o = Z(i) + 1,
                        s = H(o);
                    if (s === 0) return 0;
                    try {
                        G(i, s, o)
                    } catch {
                        return z(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = n.length, s
                } catch (t) {
                    return console.error("rbx_opfs_list failed:", t), 0
                }
            })
        }
        mo.sig = "iii";

        function po() {
            return V.handleAsync(async () => {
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
        po.sig = "i";

        function go(e) {
            return V.handleAsync(async () => {
                try {
                    const r = C(e);
                    return await globalThis.rbxOpfsWithHandle(r, !1, !0, (n, a) => a.size) | 0
                } catch {
                    return 0
                }
            })
        }
        go.sig = "ii";

        function vo(e) {
            return V.handleAsync(async () => {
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
        vo.sig = "ii";

        function bo(e, r, t) {
            return V.handleAsync(async () => {
                try {
                    if (t <= 0 || r === 0) return 0;
                    const n = C(e),
                        a = R.slice(r, r + t);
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
        bo.sig = "iiii";

        function ho() {
            return V.handleAsync(async () => {
                try {
                    return await (await navigator.storage.getDirectory()).removeEntry("rbx-storage", {
                        recursive: !0
                    }), 1
                } catch (e) {
                    return e.name === "NotFoundError" ? 1 : (console.error("rbx_opfs_delete_old_cache failed:", e), 0)
                }
            })
        }
        ho.sig = "i";

        function yo(e, r, t) {
            return V.handleAsync(async () => {
                N[t >>> 3] = 0;
                try {
                    const n = C(e);
                    if (n.length === 0) return 0;
                    const a = new Map,
                        i = u => {
                            let _ = a.get(u);
                            return _ || (_ = globalThis.rbxOpfsDir(!1, u), a.set(u, _)), _
                        },
                        o = n.split(`
`).filter(u => u.length > 0).map(u => {
                            const [_, b] = globalThis.rbxOpfsSplit(u);
                            return {
                                fileName: u,
                                category: _,
                                base: b
                            }
                        }),
                        s = await Promise.all(o.map(async u => {
                            try {
                                return (await (await (await i(u.category)).getFileHandle(u.base)).getFile()).size
                            } catch {
                                return -1
                            }
                        }));
                    let c = 0,
                        l = 0;
                    for (let u = 0; u < o.length && c < r; ++u)
                        if (!(s[u] < 0)) {
                            try {
                                await (await i(o[u].category)).removeEntry(o[u].base)
                            } catch {
                                continue
                            }
                            globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(o[u].fileName), c += s[u], l++
                        } return N[t >>> 3] = c, l
                } catch (n) {
                    return console.error("rbx_opfs_evict_batch failed:", n), -1
                }
            })
        }
        yo.sig = "iidi";

        function wo(e, r) {
            return V.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const t = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(t, 0, s => {
                            const c = s.getSize();
                            if (c === 0) return 0;
                            const l = H(c);
                            if (l === 0) return 0;
                            let u = -1;
                            try {
                                u = s.read(R.subarray(l >>> 0, l + c >>> 0), {
                                    at: 0
                                })
                            } finally {
                                u !== c && z(l)
                            }
                            return u !== c ? null : (m[r >>> 2] = c, l)
                        });
                        if (o !== null) return o
                    }
                    const n = await globalThis.rbxOpfsWithHandle(t, !1, !0, (o, s) => s.arrayBuffer()),
                        a = n.byteLength;
                    if (a === 0) return 0;
                    const i = H(a);
                    if (i === 0) return 0;
                    try {
                        R.set(new Uint8Array(n), i >>> 0)
                    } catch {
                        return z(i), 0
                    }
                    return m[r >>> 2] = a, i
                } catch {
                    return 0
                }
            })
        }
        wo.sig = "iii";

        function xo(e, r, t) {
            return V.handleAsync(async () => {
                try {
                    if (t <= 0) return 0;
                    const n = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const o = await globalThis.rbxOpfsSyncRead(n, -1, s => {
                            const c = Math.min(s.getSize(), t);
                            return c == 0 ? 0 : s.read(R.subarray(r >>> 0, r + c >>> 0), {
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
                    return R.set(i, r >>> 0), i.length
                } catch {
                    return -1
                }
            })
        }
        xo.sig = "iiii";

        function Co(e, r, t, n) {
            return V.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const a = C(e);
                    if (globalThis.rbxOpfsSyncRead) {
                        const c = await globalThis.rbxOpfsSyncRead(a, 0, l => {
                            const u = l.getSize();
                            if (t >= u) return 0;
                            const _ = Math.min(t + n, u) - t;
                            if (_ <= 0) return 0;
                            const b = H(_);
                            if (b === 0) return 0;
                            let x = -1;
                            try {
                                x = l.read(R.subarray(b >>> 0, b + _ >>> 0), {
                                    at: t
                                })
                            } finally {
                                x !== _ && z(b)
                            }
                            return x !== _ ? null : (m[r >>> 2] = _, b)
                        });
                        if (c !== null) return c
                    }
                    const i = await globalThis.rbxOpfsWithHandle(a, !1, !0, (c, l) => {
                        if (t >= l.size) return null;
                        const u = Math.min(t + n, l.size);
                        return l.slice(t, u).arrayBuffer()
                    });
                    if (i === null) return 0;
                    const o = i.byteLength;
                    if (o === 0) return 0;
                    const s = H(o);
                    if (s === 0) return 0;
                    try {
                        R.set(new Uint8Array(i), s >>> 0)
                    } catch {
                        return z(s), 0
                    }
                    return m[r >>> 2] = o, s
                } catch {
                    return 0
                }
            })
        }
        Co.sig = "iiiii";

        function So(e, r) {
            return V.handleAsync(async () => {
                m[r >>> 2] = 0;
                try {
                    const t = C(e);
                    let n;
                    try {
                        n = await globalThis.rbxOpfsDir(!1, t)
                    } catch {
                        return 0
                    }
                    const a = [];
                    for await (const [c, l] of n.entries()) l.kind === "file" && a.push(t + "/" + c);
                    if (a.length === 0) return 0;
                    const i = a.join(`
`),
                        o = Z(i) + 1,
                        s = H(o);
                    if (s === 0) return m[r >>> 2] = -1, 0;
                    try {
                        G(i, s, o)
                    } catch {
                        return z(s), m[r >>> 2] = -1, 0
                    }
                    return m[r >>> 2] = a.length, s
                } catch (t) {
                    return console.error("rbx_opfs_list_names failed:", t), m[r >>> 2] = -1, 0
                }
            })
        }
        So.sig = "iii";

        function ko(e, r) {
            return V.handleAsync(async () => {
                N[e >>> 3] = 0, m[r >>> 2] = 0;
                try {
                    const t = await navigator.storage.getDirectory(),
                        n = [];
                    let a = 0;
                    for (const [c, l] of await globalThis.rbxOpfsCategoryDirs(t))
                        for await (const [u, _] of l.entries()) if (_.kind === "file") {
                            const b = await _.getFile();
                            if (b.size === 0) continue;
                            a += b.size, n.push(b.size + "	" + c + "/" + u)
                        } if (n.length === 0) return 0;
                    const i = n.join(`
`),
                        o = Z(i) + 1,
                        s = H(o);
                    if (s === 0) return 0;
                    try {
                        G(i, s, o)
                    } catch {
                        return z(s), 0
                    }
                    return N[e >>> 3] = a, m[r >>> 2] = n.length, s
                } catch (t) {
                    return console.error("rbx_opfs_list_sized failed:", t), 0
                }
            })
        }
        ko.sig = "iii";

        function To(e, r) {
            return V.handleAsync(async () => {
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
                    const [o, s] = globalThis.rbxOpfsSplit(n), l = await (await globalThis.rbxOpfsDir(!1, o)).getFileHandle(s, {
                        create: !1
                    });
                    if (!r) try {
                        i.acc = await l.createSyncAccessHandle({
                            mode: "read-only"
                        })
                    } catch {}
                } catch {
                    --i.ref <= 0 && t.delete(n)
                }
            })
        }
        To.sig = "vii";

        function Ao(e) {
            return V.handleAsync(async () => {
                try {
                    const r = C(e),
                        [t, n] = globalThis.rbxOpfsSplit(r);
                    return await (await globalThis.rbxOpfsDir(!1, t)).removeEntry(n), globalThis.asyncFileHandleCache && globalThis.asyncFileHandleCache.delete(r), 1
                } catch {
                    return 0
                }
            })
        }
        Ao.sig = "ii";

        function Bo(e) {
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
        Bo.sig = "vi";

        function Eo(e) {
            z(e)
        }
        Eo.sig = "vi";

        function Fo(e, r, t) {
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
                    const [l, u] = globalThis.rbxOpfsSplit(n), _ = await globalThis.rbxOpfsDir(a, l);
                    let b = !1;
                    if (a) try {
                        await _.getFileHandle(u, {
                            create: !1
                        })
                    } catch {
                        b = !0
                    }
                    s = await _.getFileHandle(u, {
                        create: a
                    }), c = i ? await s.getFile() : void 0;
                    let x;
                    try {
                        x = await o(s, c)
                    } catch (S) {
                        if (b) try {
                            await _.removeEntry(u)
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
                    return x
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
        Fo.sig = "viii";

        function Io(e, r, t, n) {
            const a = globalThis.syncFileHandleCache;
            if (!a) return -1;
            const i = C(e),
                o = a.get(i);
            if (!o || !o.acc) return -1;
            try {
                const s = o.acc.getSize();
                return t >= s ? 0 : o.acc.read(R.subarray(r >>> 0, r + n >>> 0), {
                    at: t
                })
            } catch {
                try {
                    o.acc.close()
                } catch {}
                return o.acc = null, -1
            }
        }
        Io.sig = "iiiii";

        function Do(e, r, t, n, a) {
            return V.handleAsync(async () => (f.resumptions == null && (f.resumptions = {}), f.updateStackLimits || (f.updateStackLimits = function(i, o) {
                f._set_stack_limits(i, o), f.___set_stack_limits && f.___set_stack_limits(i, o)
            }), new Promise(i => {
                f.resumptions[e] = [i, f._get_stack_ptr(), f._get_stack_base(), f._get_stack_end()], f.updateStackLimits(r, t), f._set_stack_ptr(r), f._fiber_entry(e, n, a).catch(o => {
                    if (f._pendingFiberDestroys > 0) {
                        f._pendingFiberDestroys--;
                        return
                    }
                    throw o
                })
            })))
        }
        Do.sig = "iiiiii";

        function Mo(e, r) {
            if (e != r) return new Promise(t => {
                e != 0 && (f.resumptions[e] = [t, f._get_stack_ptr(), f._get_stack_base(), f._get_stack_end()]);
                const n = f.resumptions[r];
                delete f.resumptions[r], f.updateStackLimits(n[2], n[3]), f._set_stack_ptr(n[1]), n[0](e)
            })
        }
        Mo.sig = "iii";

        function Oo(e) {
            const r = f.resumptions[e];
            delete f.resumptions[e], f._pendingFiberDestroys = (f._pendingFiberDestroys || 0) + 1, r[0](0)
        }
        Oo.sig = "vi";
        var Ro, Wo, xe, H, z, lp, up, fp, dp, $r, _p, vr, gr, mp, pp, gp, Lo, vp, bp, hp, yp, wp, xp, Cp, Sp, kp, Tp, qr, Xr, Kr, Yr, Qr, Zr, et, jo, rt, tt, Po, Go, nt, at, it, ot, st, ct, Uo, Vo, No, lt, Jo, Ho, Ap, Bp, Ep, ut, Fp, Ip, Dp, Mp, Op, zo, Rp, ft, Wp, Lp, jp, Pp, Gp, $o, Up, Vp, Ce, dt, qo, Xo, Ko, Yo, Qo, _t, Zo, es, rs, ts, ns, as, Np, is, gr, vr;

        function Jp(e) {
            Ro = e.__getTypeName, Wo = e._embind_initialize_bindings, xe = e.pthread_self, gr = f._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, vr = f._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave;
            var r = t => _e ? t : (...n) => {
                gr();
                try {
                    return t(...n)
                } finally {
                    vr()
                }
            };
            H = f._malloc = r(e.malloc), z = f._free = r(e.free), lp = f._rbx_fs_set_base_url = e.rbx_fs_set_base_url, up = f._rbx_fs_add_file = e.rbx_fs_add_file, fp = f._rbx_fs_preload_asset = e.rbx_fs_preload_asset, dp = f._rbx_fs_register_asset = e.rbx_fs_register_asset, $r = r(e.realloc), _p = f._rbx_fs_load_index = e.rbx_fs_load_index, vr = f._rbxJspiJsAllocatorLeave = e.rbxJspiJsAllocatorLeave, gr = f._rbxJspiJsAllocatorEnter = e.rbxJspiJsAllocatorEnter, mp = f._linking_on_prompt_result = e.linking_on_prompt_result, pp = f._main_loop_iteration = e.main_loop_iteration, gp = f._web_client_revoke_telemetry_storage = e.web_client_revoke_telemetry_storage, Lo = f._main = e.__main_argc_argv, vp = f._web_client_record_browser_event = e.web_client_record_browser_event, bp = f._on_virtual_text_changed = e.on_virtual_text_changed, hp = f._on_return_pressed = e.on_return_pressed, yp = f._update_virtual_keyboard_bounds = e.update_virtual_keyboard_bounds, wp = f._webview_on_message = e.webview_on_message, xp = f._webview_on_close = e.webview_on_close, Cp = e.htons, Sp = f._FMOD_JS_MixerSlowpathFunction = e.FMOD_JS_MixerSlowpathFunction, kp = f._FMOD_JS_MixerFastpathFunction = e.FMOD_JS_MixerFastpathFunction, Tp = f._FMOD_JS_MixFunction = e.FMOD_JS_MixFunction, qr = e.wgpuDeviceAddRef, Xr = r(e.emwgpuCreateBindGroup), Kr = r(e.emwgpuCreateBindGroupLayout), Yr = r(e.emwgpuCreateCommandBuffer), Qr = r(e.emwgpuCreateCommandEncoder), Zr = r(e.emwgpuCreateComputePassEncoder), et = r(e.emwgpuCreateComputePipeline), jo = r(e.emwgpuCreateExternalTexture), rt = r(e.emwgpuCreatePipelineLayout), tt = r(e.emwgpuCreateQuerySet), Po = r(e.emwgpuCreateRenderBundle), Go = r(e.emwgpuCreateRenderBundleEncoder), nt = r(e.emwgpuCreateRenderPassEncoder), at = r(e.emwgpuCreateRenderPipeline), it = r(e.emwgpuCreateSampler), ot = r(e.emwgpuCreateSurface), st = r(e.emwgpuCreateTexture), ct = r(e.emwgpuCreateTextureView), Uo = r(e.emwgpuCreateAdapter), Vo = r(e.emwgpuImportBuffer), No = r(e.emwgpuCreateDevice), lt = r(e.emwgpuCreateQueue), Jo = r(e.emwgpuCreateShaderModule), Ho = r(e.emwgpuOnCompilationInfoCompleted), Ap = r(e.emwgpuOnCreateComputePipelineCompleted), Bp = r(e.emwgpuOnCreateRenderPipelineCompleted), Ep = r(e.emwgpuOnDeviceLostCompleted), ut = r(e.emwgpuOnMapAsyncCompleted), Fp = r(e.emwgpuOnPopErrorScopeCompleted), Ip = r(e.emwgpuOnRequestAdapterCompleted), Dp = r(e.emwgpuOnRequestDeviceCompleted), Mp = r(e.emwgpuOnWorkDoneCompleted), Op = r(e.emwgpuOnUncapturedError), zo = e.crash_reporter_prepare_js_report, Rp = f._wasmCrashCallback = e.wasmCrashCallback, ft = e.crash_reporter_can_store_for_next_launch, Wp = f._get_stack_ptr = e.get_stack_ptr, Lp = f._set_stack_ptr = e.set_stack_ptr, jp = f._get_stack_base = e.get_stack_base, Pp = f._get_stack_end = e.get_stack_end, Gp = f._set_stack_limits = e.set_stack_limits, $o = e.emscripten_stack_set_limits, Up = f._fiber_entry = e.fiber_entry, Vp = e._emscripten_tls_init, Ce = e._emscripten_run_callback_on_thread, dt = e._emscripten_thread_init, qo = e.__set_thread_state, Xo = e._emscripten_thread_crashed, Ko = e._emscripten_run_js_on_main_thread_done, Yo = e._emscripten_run_js_on_main_thread, Qo = e._emscripten_thread_free_data, _t = e._emscripten_thread_exit, Zo = e._emscripten_check_mailbox, es = r(e.memalign), rs = e.__trap, ts = e._emscripten_stack_restore, ns = e._emscripten_stack_alloc, as = e.emscripten_stack_get_current, Np = is = e.__indirect_function_table
        }
        var Ge;

        function Hp() {
            Ge = {
                HaveOffsetConverter: Hi,
                RBX_restoreWasmStackTraceLimit: no,
                RBX_setFullWasmStackTrace: ao,
                __assert_fail: Ss,
                __asyncjs__create_suspended_fiber_js: Do,
                __asyncjs__fiber_transfer_js: Mo,
                __asyncjs__rbxFutexWaitMainJspi: ya,
                __asyncjs__rbx_cache_size: uo,
                __asyncjs__rbx_clear_pending_crashes: hi,
                __asyncjs__rbx_opfs_category_list: lo,
                __asyncjs__rbx_opfs_clear: po,
                __asyncjs__rbx_opfs_contains: vo,
                __asyncjs__rbx_opfs_delete_old_cache: ho,
                __asyncjs__rbx_opfs_evict_batch: yo,
                __asyncjs__rbx_opfs_file_size: go,
                __asyncjs__rbx_opfs_get: wo,
                __asyncjs__rbx_opfs_get_buffer: xo,
                __asyncjs__rbx_opfs_get_buffer_offset: fo,
                __asyncjs__rbx_opfs_get_offset: Co,
                __asyncjs__rbx_opfs_list: mo,
                __asyncjs__rbx_opfs_list_names: So,
                __asyncjs__rbx_opfs_list_sized: ko,
                __asyncjs__rbx_opfs_open: To,
                __asyncjs__rbx_opfs_remove: Ao,
                __asyncjs__rbx_opfs_remove_batch: _o,
                __asyncjs__rbx_opfs_set: bo,
                __asyncjs__rbx_take_pending_crashes: yi,
                __call_sighandler: ks,
                __pthread_create_js: Rt,
                __syscall_getegid32: Wt,
                __syscall_geteuid32: Lt,
                __syscall_getgid32: jt,
                __syscall_getuid32: Pt,
                _abort_js: As,
                _embind_register_bigint: Fs,
                _embind_register_bool: Is,
                _embind_register_emval: Ms,
                _embind_register_float: Rs,
                _embind_register_function: Ks,
                _embind_register_integer: Ys,
                _embind_register_memory_view: Qs,
                _embind_register_std_string: ec,
                _embind_register_std_wstring: sc,
                _embind_register_void: cc,
                _emscripten_fetch_get_response_headers: lc,
                _emscripten_fetch_get_response_headers_length: uc,
                _emscripten_init_main_thread_js: fc,
                _emscripten_log_formatted: _c,
                _emscripten_notify_mailbox_postmessage: mc,
                _emscripten_receive_on_main_thread_js: pc,
                _emscripten_runtime_keepalive_clear: gc,
                _emscripten_thread_cleanup: vc,
                _emscripten_thread_mailbox_await: Rr,
                _emscripten_thread_set_strongref: bc,
                _emval_create_invoker: Sc,
                _emval_decref: Dr,
                _emval_get_property: kc,
                _emval_incref: Tc,
                _emval_invoke: Ac,
                _emval_new_array: Bc,
                _emval_new_cstring: Ec,
                _emval_run_destructors: Fc,
                _emval_set_property: Ic,
                _gmtime_js: Dc,
                _localtime_js: Wc,
                _mktime_js: Lc,
                _msync_js: Zt,
                _tzset_js: jc,
                applyPendingBrowserCanvasResize: Yi,
                applyPendingCanvasResize: qi,
                blur_text_input: ci,
                choose_current_text_input: li,
                clear_crash_attribute: Pc,
                client_log_upload_flush_requested: Gc,
                client_log_upload_flush_sent: Uc,
                client_log_upload_send: Hc,
                client_log_upload_start: zc,
                clock_time_get: Xc,
                copy_pending_text: ui,
                emscripten_asm_const_async_on_main_thread: Kc,
                emscripten_asm_const_double: Yc,
                emscripten_asm_const_int: Qc,
                emscripten_asm_const_int_sync_on_main_thread: Zc,
                emscripten_async_call: nl,
                emscripten_check_blocking_allowed: al,
                emscripten_console_error: il,
                emscripten_console_log: ol,
                emscripten_console_warn: sl,
                emscripten_date_now: en,
                emscripten_errn: cl,
                emscripten_exit_pointerlock: an,
                emscripten_exit_with_live_runtime: ul,
                emscripten_fetch_free: fl,
                emscripten_get_canvas_element_size: _l,
                emscripten_get_device_pixel_ratio: cn,
                emscripten_get_element_css_size: ln,
                emscripten_get_gamepad_status: fn,
                emscripten_get_heap_max: pl,
                emscripten_get_now: sr,
                emscripten_get_num_gamepads: dn,
                emscripten_get_visibility_status: mn,
                emscripten_has_asyncify: gl,
                emscripten_num_logical_cores: vl,
                emscripten_outn: bl,
                emscripten_pc_get_function: ur,
                emscripten_performance_now: yl,
                emscripten_request_pointerlock: gn,
                emscripten_resize_heap: wl,
                emscripten_runtime_keepalive_push: xl,
                emscripten_sample_gamepad_data: fr,
                emscripten_set_blur_callback_on_thread: bn,
                emscripten_set_canvas_element_size: Cl,
                emscripten_set_focus_callback_on_thread: wn,
                emscripten_set_gamepadconnected_callback_on_thread: Cn,
                emscripten_set_gamepaddisconnected_callback_on_thread: Sn,
                emscripten_set_keydown_callback_on_thread: Tn,
                emscripten_set_keyup_callback_on_thread: An,
                emscripten_set_mousedown_callback_on_thread: En,
                emscripten_set_mouseenter_callback_on_thread: Fn,
                emscripten_set_mouseleave_callback_on_thread: In,
                emscripten_set_mousemove_callback_on_thread: Dn,
                emscripten_set_mouseup_callback_on_thread: Mn,
                emscripten_set_pointerlockerror_callback_on_thread: On,
                emscripten_set_touchcancel_callback_on_thread: Rn,
                emscripten_set_touchend_callback_on_thread: Wn,
                emscripten_set_touchmove_callback_on_thread: Ln,
                emscripten_set_touchstart_callback_on_thread: jn,
                emscripten_set_visibilitychange_callback_on_thread: Pn,
                emscripten_set_wheel_callback_on_thread: Gn,
                emscripten_stack_snapshot: hl,
                emscripten_stack_unwind_buffer: Al,
                emscripten_start_fetch: Bl,
                emscripten_unwind_to_js_event_loop: El,
                emscripten_webgl_create_context: jl,
                emscripten_webgl_destroy_context: Pl,
                emscripten_webgl_get_context_attributes: Gl,
                emscripten_webgl_make_context_current: Ul,
                emscripten_webgpu_get_device: Vl,
                emscripten_websocket_close: Hn,
                emscripten_websocket_delete: zn,
                emscripten_websocket_new: $n,
                emscripten_websocket_send_binary: qn,
                emscripten_websocket_send_utf8_text: Xn,
                emscripten_websocket_set_onclose_callback_on_thread: Kn,
                emscripten_websocket_set_onerror_callback_on_thread: Yn,
                emscripten_websocket_set_onmessage_callback_on_thread: Qn,
                emscripten_websocket_set_onopen_callback_on_thread: Zn,
                emwgpuBufferGetConstMappedRange: Nl,
                emwgpuBufferMapAsync: Jl,
                emwgpuBufferUnmap: Hl,
                emwgpuDelete: zl,
                emwgpuDeviceCreateBuffer: $l,
                emwgpuDeviceCreateShaderModule: ql,
                emwgpuDeviceDestroy: Xl,
                emwgpuGetPreferredFormat: Yl,
                emwgpuShaderModuleGetCompilationInfo: Zl,
                environ_get: ea,
                environ_sizes_get: ra,
                exit: Fr,
                fd_pread: ta,
                fiber_destroy_js: Oo,
                focus_text_input: fi,
                getWebGpuTimestampInterval: Zi,
                get_effective_device_pixel_ratio: qa,
                get_hardware_concurrency: so,
                glActiveTexture: tu,
                glAttachShader: au,
                glBindAttribLocation: ou,
                glBindBuffer: cu,
                glBindBufferBase: uu,
                glBindBufferRange: du,
                glBindFramebuffer: mu,
                glBindRenderbuffer: gu,
                glBindTexture: bu,
                glBindVertexArray: yu,
                glBlendFunc: xu,
                glBlendFuncSeparate: Su,
                glBlitFramebuffer: Tu,
                glBufferData: Bu,
                glBufferSubData: Fu,
                glCheckFramebufferStatus: Du,
                glClear: Ou,
                glClearBufferfi: Wu,
                glClearBufferfv: ju,
                glClearBufferiv: Gu,
                glClearColor: Vu,
                glClearDepthf: Ju,
                glClearStencil: zu,
                glClientWaitSync: qu,
                glClipControlEXT: Ku,
                glColorMask: Qu,
                glCompileShader: ef,
                glCompressedTexImage2D: tf,
                glCompressedTexImage3D: af,
                glCompressedTexSubImage2D: sf,
                glCompressedTexSubImage3D: lf,
                glCopyTexSubImage2D: ff,
                glCreateProgram: _f,
                glCreateShader: pf,
                glCullFace: vf,
                glDeleteBuffers: hf,
                glDeleteFramebuffers: wf,
                glDeleteProgram: Cf,
                glDeleteRenderbuffers: kf,
                glDeleteShader: Af,
                glDeleteSync: Ef,
                glDeleteTextures: If,
                glDeleteVertexArrays: Mf,
                glDepthFunc: Rf,
                glDepthMask: Lf,
                glDisable: Pf,
                glDisableVertexAttribArray: Uf,
                glDrawArrays: Nf,
                glDrawArraysInstanced: Hf,
                glDrawBuffers: $f,
                glDrawElements: Xf,
                glDrawElementsInstanced: Yf,
                glEnable: Zf,
                glEnableVertexAttribArray: rd,
                glFenceSync: nd,
                glFramebufferRenderbuffer: id,
                glFramebufferTexture2D: sd,
                glFramebufferTextureLayer: ld,
                glGenBuffers: fd,
                glGenFramebuffers: _d,
                glGenRenderbuffers: pd,
                glGenTextures: vd,
                glGenVertexArrays: hd,
                glGenerateMipmap: wd,
                glGetActiveUniform: Sd,
                glGetActiveUniformBlockiv: Td,
                glGetError: Bd,
                glGetIntegerv: Id,
                glGetProgramInfoLog: Md,
                glGetProgramiv: Rd,
                glGetShaderInfoLog: Ld,
                glGetShaderiv: Pd,
                glGetString: Ud,
                glGetUniformBlockIndex: Nd,
                glGetUniformLocation: $d,
                glInvalidateFramebuffer: Xd,
                glLinkProgram: Yd,
                glMapBufferRange: Zd,
                glPixelStorei: r_,
                glPolygonOffset: n_,
                glReadPixels: s_,
                glRenderbufferStorage: l_,
                glRenderbufferStorageMultisample: f_,
                glScissor: __,
                glShaderSource: p_,
                glStencilFunc: v_,
                glStencilMask: h_,
                glStencilOp: w_,
                glTexImage2D: C_,
                glTexImage3D: k_,
                glTexParameterf: A_,
                glTexParameterfv: E_,
                glTexParameteri: I_,
                glTexStorage2D: M_,
                glTexStorage3D: R_,
                glTexSubImage2D: L_,
                glTexSubImage3D: P_,
                glUniform1i: N_,
                glUniformBlockBinding: H_,
                glUnmapBuffer: $_,
                glUseProgram: X_,
                glVertexAttribPointer: Y_,
                glViewport: Z_,
                has_keyboard: Ha,
                has_mouse: za,
                html_text_input_blur: Ba,
                html_text_input_copy_pending_text: La,
                html_text_input_focus: wa,
                html_text_input_hide: Sa,
                html_text_input_set_clip_insets: Oa,
                html_text_input_set_font: Aa,
                html_text_input_set_line_height: Ea,
                html_text_input_set_overlay: Ta,
                html_text_input_set_read_only: Ra,
                html_text_input_set_rect: Fa,
                html_text_input_set_selection: Da,
                html_text_input_set_text: Ia,
                html_text_input_set_text_color: Ma,
                html_text_input_set_x_alignment: Ca,
                html_text_input_set_y_alignment: Wa,
                html_text_input_shift_canvas: ka,
                html_text_input_show: xa,
                install_pointer_source_tracking: Xa,
                install_raf_frame_pacing: Pa,
                is_mobile_browser: Ja,
                is_mouse_sourced_event: $a,
                is_touch_mobile: Ka,
                is_touch_screen_device: Na,
                js_copy_keyboard_layout_key: eo,
                js_external_content_sharing_deliver: ha,
                js_fetch_file: ca,
                js_gamepad_play_dual_rumble: ga,
                js_gamepad_reset_rumble: va,
                js_gamepad_supports_rumble_effect: ba,
                js_keyboard_layout_status: to,
                js_linking_open_url: ja,
                js_request_keyboard_layout: ro,
                js_web_client_ms_since_navigation: ri,
                js_web_client_page_visible: ti,
                js_web_client_start_webtransport_probe: ni,
                js_web_client_take_webtransport_probe_result: ai,
                js_web_client_wasm_cache_state: ii,
                mark_raf_frame_ready: Va,
                memory: Re,
                preallocate_emscripten_key_event_buffer: Ya,
                presentBrowserFrame: Qi,
                proc_exit: Er,
                raf_interval_ms: Qa,
                raf_swap_count: Za,
                random_get: tm,
                rbxCopyWebCodecsFrameToTexture: Xi,
                rbxGetWebCodecsFrameSizeGL: $i,
                rbxGetWebCodecsFrameSizeWgpu: Ki,
                rbxTexSubImage2DWebCodecsFrame: zi,
                rbxWebCodecsBeginConfig: Wi,
                rbxWebCodecsCheckConfigSupport: Li,
                rbxWebCodecsCloseFrame: Oi,
                rbxWebCodecsCreate: ji,
                rbxWebCodecsDecode: Ji,
                rbxWebCodecsDestroy: Ri,
                rbxWebCodecsFlush: Pi,
                rbxWebCodecsReset: Ui,
                rbxWebCodecsSetVideoDecoderConfig: Ni,
                rbxWebCodecsStatus: Gi,
                rbxWebCodecsTakeVideoFrame: Vi,
                rbx_opfs_close: Bo,
                rbx_opfs_free: Eo,
                rbx_opfs_install_helpers: Fo,
                rbx_opfs_read_sync_if_cached: Io,
                rbx_pending_crashes_free: wi,
                rbx_wasm_rna_close_js: xi,
                rbx_wasm_rna_connect_js: Ci,
                rbx_wasm_rna_is_supported_js: Si,
                rbx_wasm_rna_open_stream_js: ki,
                rbx_wasm_rna_pause_stream_read_js: Ti,
                rbx_wasm_rna_receive_ring_consumed_js: Ai,
                rbx_wasm_rna_resume_stream_read_js: Bi,
                rbx_wasm_rna_send_connection_close_js: Ei,
                rbx_wasm_rna_send_datagram_js: Fi,
                rbx_wasm_rna_shutdown_stream_read_js: Ii,
                rbx_wasm_rna_shutdown_stream_write_js: Di,
                rbx_wasm_rna_write_stream_js: Mi,
                read_host_info_int: io,
                read_host_info_string: oo,
                report_crash: sm,
                reset_current_text_input: di,
                schedule_main_loop: Ga,
                set_crash_attribute: cm,
                set_rafs_per_swap: ei,
                set_text_box_horiz_alignment: _i,
                set_text_box_overlay: mi,
                set_text_box_vert_alignment: pi,
                set_text_color: si,
                setup_font: gi,
                shift_canvas: oi,
                store_crash_for_next_launch: lm,
                swap_raf_frame_now: Ua,
                sync_text_and_pos: vi,
                update_text_box_rect: bi,
                webTimeOrigin: co,
                wgpuBufferGetSize: um,
                wgpuCommandEncoderBeginComputePass: fm,
                wgpuCommandEncoderBeginRenderPass: dm,
                wgpuCommandEncoderCopyBufferToBuffer: _m,
                wgpuCommandEncoderCopyTextureToBuffer: mm,
                wgpuCommandEncoderCopyTextureToTexture: pm,
                wgpuCommandEncoderFinish: gm,
                wgpuCommandEncoderPopDebugGroup: vm,
                wgpuCommandEncoderPushDebugGroup: bm,
                wgpuCommandEncoderResolveQuerySet: hm,
                wgpuComputePassEncoderDispatchWorkgroups: ym,
                wgpuComputePassEncoderEnd: wm,
                wgpuComputePassEncoderPopDebugGroup: xm,
                wgpuComputePassEncoderPushDebugGroup: Cm,
                wgpuComputePassEncoderSetBindGroup: Sm,
                wgpuComputePassEncoderSetPipeline: km,
                wgpuDeviceCreateBindGroup: Tm,
                wgpuDeviceCreateBindGroupLayout: Am,
                wgpuDeviceCreateCommandEncoder: Bm,
                wgpuDeviceCreateComputePipeline: Em,
                wgpuDeviceCreatePipelineLayout: Fm,
                wgpuDeviceCreateQuerySet: Im,
                wgpuDeviceCreateRenderPipeline: Dm,
                wgpuDeviceCreateSampler: Mm,
                wgpuDeviceCreateTexture: Om,
                wgpuDeviceGetAdapterInfo: Rm,
                wgpuDeviceGetLimits: Wm,
                wgpuDeviceHasFeature: Lm,
                wgpuInstanceCreateSurface: jm,
                wgpuQueueSubmit: Pm,
                wgpuQueueWriteBuffer: Gm,
                wgpuQueueWriteTexture: Um,
                wgpuRenderPassEncoderDraw: Vm,
                wgpuRenderPassEncoderDrawIndexed: Nm,
                wgpuRenderPassEncoderEnd: Jm,
                wgpuRenderPassEncoderPopDebugGroup: Hm,
                wgpuRenderPassEncoderPushDebugGroup: zm,
                wgpuRenderPassEncoderSetBindGroup: $m,
                wgpuRenderPassEncoderSetIndexBuffer: qm,
                wgpuRenderPassEncoderSetPipeline: Xm,
                wgpuRenderPassEncoderSetScissorRect: Km,
                wgpuRenderPassEncoderSetStencilReference: Ym,
                wgpuRenderPassEncoderSetVertexBuffer: Qm,
                wgpuRenderPassEncoderSetViewport: Zm,
                wgpuSurfaceConfigure: ep,
                wgpuTextureCreateView: rp,
                wgpuTextureGetDepthOrArrayLayers: tp,
                wgpuTextureGetDimension: np,
                wgpuTextureGetUsage: ap
            }
        }

        function zp(e) {
            e = Object.assign({}, e);
            var r = a => i => a(i) >>> 0,
                t = a => () => a() >>> 0,
                n = a => (i, o) => a(i, o) >>> 0;
            return e.__getTypeName = r(e.__getTypeName), e.pthread_self = t(e.pthread_self), e.malloc = r(e.malloc), e.realloc = n(e.realloc), e._emscripten_tls_init = t(e._emscripten_tls_init), e.memalign = n(e.memalign), e._emscripten_stack_alloc = r(e._emscripten_stack_alloc), e.emscripten_stack_get_current = t(e.emscripten_stack_get_current), e
        }
        async function $p(e = []) {
            var r = Lo;
            e.unshift(Ne);
            var t = e.length,
                n = nr((t + 1) * 4),
                a = n;
            for (var i of e) p[a >>> 2 >>> 0] = mr(i), a += 4;
            p[a >>> 2 >>> 0] = 0;
            try {
                var o = r(t, n);
                return o = await o, Ft(o, !0), o
            } catch (s) {
                return ir(s)
            }
        }
        async function os(e = Ve) {
            if (F) {
                wt();
                return
            }
            us();
            var r = f.setStatus;
            if (r && (r("Running..."), await new Promise(n => setTimeout(n, 1)), setTimeout(r, 1, "")), !De) {
                await wt(), f.onRuntimeInitialized?.();
                var t = !1;
                t || await $p(e)
            }
        }
        var be;
        return F || (be = await St(), await os()), f
    }
})();
typeof exports == "object" && typeof module == "object" ? (module.exports = createWebClient, module.exports.default = createWebClient) : typeof define == "function" && define.amd && define([], () => createWebClient);
var isPthread = globalThis.name == "em-pthread";
if (isPthread && createWebClient(), typeof WorkerGlobalScope < "u" && globalThis.name === "rbx-cpu-bench") {
    let ne = null;
    self.onmessage = async ue => {
        const {
            type: f,
            module: Ue,
            durationMs: _e,
            batchSize: xr
        } = ue.data;
        if (f === "init") {
            ne = (await WebAssembly.instantiate(Ue, {})).exports, ne.bench_init(), self.postMessage({
                type: "ready"
            });
            return
        }
        if (f === "run" && ne) {
            const Cr = ne.bench_run,
                F = xr || 100;
            let Ve = 0,
                Ne = 0;
            const Je = performance.now(),
                He = Je + _e;
            for (; performance.now() < He;) Ne += Cr(F), Ve += F;
            const Ze = performance.now() - Je;
            self.postMessage({
                type: "result",
                iterations: Ve,
                elapsedMs: Ze,
                itersPerMs: Ve / Ze,
                checksum: Ne
            })
        }
    }
}

;
! function() {
    try {
        var g = globalThis,
            s = new g.Error().stack;
        s && ((g._sentryDebugIds = g._sentryDebugIds || {})[s] = "b8c2f137-4a6e-5946-b3cf-d8aa6e18f676")
    } catch (e) {}
}();
//# debugId=b8c2f137-4a6e-5946-b3cf-d8aa6e18f676