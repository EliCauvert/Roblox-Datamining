;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "fedddd69-cc0c-9d7c-c46a-018abc60b0e9")
    } catch (e) {}
}();
(globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 16782, a => {
    "use strict";
    let b;
    var c = a.i(694612),
        d = a.i(643766);
    class e extends Error {
        constructor(a, b) {
            let c = new.target.prototype;
            super("".concat(a, ": Status code '").concat(b, "'")), this.statusCode = b, this.__proto__ = c
        }
    }
    class f extends Error {
        constructor(a = "A timeout occurred.") {
            let b = new.target.prototype;
            super(a), this.__proto__ = b
        }
    }
    class g extends Error {
        constructor(a = "An abort occurred.") {
            let b = new.target.prototype;
            super(a), this.__proto__ = b
        }
    }
    class h extends Error {
        constructor(a, b) {
            let c = new.target.prototype;
            super(a), this.transport = b, this.errorType = "UnsupportedTransportError", this.__proto__ = c
        }
    }
    class i extends Error {
        constructor(a, b) {
            let c = new.target.prototype;
            super(a), this.transport = b, this.errorType = "DisabledTransportError", this.__proto__ = c
        }
    }
    class j extends Error {
        constructor(a, b) {
            let c = new.target.prototype;
            super(a), this.transport = b, this.errorType = "FailedToStartTransportError", this.__proto__ = c
        }
    }
    class k extends Error {
        constructor(a) {
            let b = new.target.prototype;
            super(a), this.errorType = "FailedToNegotiateWithServerError", this.__proto__ = b
        }
    }
    class l extends Error {
        constructor(a, b) {
            let c = new.target.prototype;
            super(a), this.innerErrors = b, this.__proto__ = c
        }
    }
    class m {
        constructor(a, b, c) {
            this.statusCode = a, this.statusText = b, this.content = c
        }
    }
    class n {
        get(a, b) {
            return this.send({
                ...b,
                method: "GET",
                url: a
            })
        }
        post(a, b) {
            return this.send({
                ...b,
                method: "POST",
                url: a
            })
        }
        delete(a, b) {
            return this.send({
                ...b,
                method: "DELETE",
                url: a
            })
        }
        getCookieString(a) {
            return ""
        }
    }(aR = aX || (aX = {}))[aR.Trace = 0] = "Trace", aR[aR.Debug = 1] = "Debug", aR[aR.Information = 2] = "Information", aR[aR.Warning = 3] = "Warning", aR[aR.Error = 4] = "Error", aR[aR.Critical = 5] = "Critical", aR[aR.None = 6] = "None";
    class o {
        log(a, b) {}
    }
    o.instance = new o;
    class p {
        static isRequired(a, b) {
            if (null == a) throw Error("The '".concat(b, "' argument is required."))
        }
        static isNotEmpty(a, b) {
            if (!a || a.match(/^\s*$/)) throw Error("The '".concat(b, "' argument should not be empty."))
        }
        static isIn(a, b, c) {
            if (!(a in b)) throw Error("Unknown ".concat(c, " value: ").concat(a, "."))
        }
    }
    class q {
        static get isBrowser() {
            return !q.isNode && "object" == typeof window.document
        }
        static get isWebWorker() {
            return !q.isNode && "object" == typeof self && "importScripts" in self
        }
        static get isReactNative() {
            return !q.isNode && void 0 === window.document
        }
        static get isNode() {
            return "u" > typeof c.default && c.default.release && "node" === c.default.release.name
        }
    }

    function r(a, b) {
        let c, d, e = "";
        return s(a) ? (e = "Binary data of length ".concat(a.byteLength), b && (e += ". Content: '".concat((c = new Uint8Array(a), d = "", c.forEach(a => {
            let b = a < 16 ? "0" : "";
            d += "0x".concat(b).concat(a.toString(16), " ")
        }), d.substr(0, d.length - 1)), "'"))) : "string" == typeof a && (e = "String data of length ".concat(a.length), b && (e += ". Content: '".concat(a, "'"))), e
    }

    function s(a) {
        return a && "u" > typeof ArrayBuffer && (a instanceof ArrayBuffer || a.constructor && "ArrayBuffer" === a.constructor.name)
    }
    async function t(a, b, c, d, e, f) {
        let g = {},
            [h, i] = w();
        g[h] = i, a.log(aX.Trace, "(".concat(b, " transport) sending data. ").concat(r(e, f.logMessageContent), "."));
        let j = s(e) ? "arraybuffer" : "text",
            k = await c.post(d, {
                content: e,
                headers: {
                    ...g,
                    ...f.headers
                },
                responseType: j,
                timeout: f.timeout,
                withCredentials: f.withCredentials
            });
        a.log(aX.Trace, "(".concat(b, " transport) request complete. Response status: ").concat(k.statusCode, "."))
    }
    class u {
        dispose() {
            let a = this._subject.observers.indexOf(this._observer);
            a > -1 && this._subject.observers.splice(a, 1), 0 === this._subject.observers.length && this._subject.cancelCallback && this._subject.cancelCallback().catch(a => {})
        }
        constructor(a, b) {
            this._subject = a, this._observer = b
        }
    }
    class v {
        log(a, b) {
            if (a >= this._minLevel) {
                let c = "[".concat(new Date().toISOString(), "] ").concat(aX[a], ": ").concat(b);
                switch (a) {
                    case aX.Critical:
                    case aX.Error:
                        this.out.error(c);
                        break;
                    case aX.Warning:
                        this.out.warn(c);
                        break;
                    case aX.Information:
                        this.out.info(c);
                        break;
                    default:
                        this.out.log(c)
                }
            }
        }
        constructor(a) {
            this._minLevel = a, this.out = console
        }
    }

    function w() {
        var a, b, d, e;
        let f, g, h = "X-SignalR-User-Agent";
        return q.isNode && (h = "User-Agent"), [h, (a = "8.0.17", b = function() {
            if (!q.isNode) return "";
            switch (c.default.platform) {
                case "win32":
                    return "Windows NT";
                case "darwin":
                    return "macOS";
                case "linux":
                    return "Linux";
                default:
                    return c.default.platform
            }
        }(), d = q.isNode ? "NodeJS" : "Browser", e = function() {
            if (q.isNode) return c.default.versions.node
        }(), f = "Microsoft SignalR/", g = a.split("."), f += "".concat(g[0], ".").concat(g[1], " (").concat(a, "; "), b && "" !== b ? f += "".concat(b, "; ") : f += "Unknown OS; ", f += "".concat(d), e ? f += "; ".concat(e) : f += "; Unknown Runtime Version", f += ")")]
    }

    function x(a) {
        return a.stack ? a.stack : a.message ? a.message : "".concat(a)
    }
    class y extends n {
        async send(a) {
            let b, c;
            if (a.abortSignal && a.abortSignal.aborted) throw new g;
            if (!a.method) throw Error("No method defined.");
            if (!a.url) throw Error("No url defined.");
            let d = new this._abortControllerType;
            a.abortSignal && (a.abortSignal.onabort = () => {
                d.abort(), b = new g
            });
            let h = null;
            a.timeout && (h = setTimeout(() => {
                d.abort(), this._logger.log(aX.Warning, "Timeout from HTTP request."), b = new f
            }, a.timeout)), "" === a.content && (a.content = void 0), a.content && (a.headers = a.headers || {}, s(a.content) ? a.headers["Content-Type"] = "application/octet-stream" : a.headers["Content-Type"] = "text/plain;charset=UTF-8");
            try {
                c = await this._fetchType(a.url, {
                    body: a.content,
                    cache: "no-cache",
                    credentials: !0 === a.withCredentials ? "include" : "same-origin",
                    headers: {
                        "X-Requested-With": "XMLHttpRequest",
                        ...a.headers
                    },
                    method: a.method,
                    mode: "cors",
                    redirect: "follow",
                    signal: d.signal
                })
            } catch (a) {
                if (b) throw b;
                throw this._logger.log(aX.Warning, "Error from HTTP request. ".concat(a, ".")), a
            } finally {
                h && clearTimeout(h), a.abortSignal && (a.abortSignal.onabort = null)
            }
            if (!c.ok) throw new e(await z(c, "text") || c.statusText, c.status);
            let i = z(c, a.responseType),
                j = await i;
            return new m(c.status, c.statusText, j)
        }
        getCookieString(a) {
            let b = "";
            return q.isNode && this._jar && this._jar.getCookies(a, (a, c) => b = c.join("; ")), b
        }
        constructor(b) {
            if (super(), this._logger = b, "u" < typeof fetch || q.isNode) {
                let b = "function" == typeof __webpack_require__ ? __non_webpack_require__ : a.z;
                this._jar = new(b("tough-cookie")).CookieJar, "u" < typeof fetch ? this._fetchType = b("node-fetch") : this._fetchType = fetch, this._fetchType = b("fetch-cookie")(this._fetchType, this._jar)
            } else this._fetchType = fetch.bind("u" > typeof globalThis ? globalThis : "u" > typeof self ? self : window);
            if ("u" < typeof AbortController) {
                let b = "function" == typeof __webpack_require__ ? __non_webpack_require__ : a.z;
                this._abortControllerType = b("abort-controller")
            } else this._abortControllerType = AbortController
        }
    }

    function z(a, b) {
        let c;
        switch (b) {
            case "arraybuffer":
                c = a.arrayBuffer();
                break;
            case "text":
            default:
                c = a.text();
                break;
            case "blob":
            case "document":
            case "json":
                throw Error("".concat(b, " is not supported."))
        }
        return c
    }
    class A extends n {
        send(a) {
            return a.abortSignal && a.abortSignal.aborted ? Promise.reject(new g) : a.method ? a.url ? new Promise((b, c) => {
                let d = new XMLHttpRequest;
                d.open(a.method, a.url, !0), d.withCredentials = void 0 === a.withCredentials || a.withCredentials, d.setRequestHeader("X-Requested-With", "XMLHttpRequest"), "" === a.content && (a.content = void 0), a.content && (s(a.content) ? d.setRequestHeader("Content-Type", "application/octet-stream") : d.setRequestHeader("Content-Type", "text/plain;charset=UTF-8"));
                let h = a.headers;
                h && Object.keys(h).forEach(a => {
                    d.setRequestHeader(a, h[a])
                }), a.responseType && (d.responseType = a.responseType), a.abortSignal && (a.abortSignal.onabort = () => {
                    d.abort(), c(new g)
                }), a.timeout && (d.timeout = a.timeout), d.onload = () => {
                    a.abortSignal && (a.abortSignal.onabort = null), d.status >= 200 && d.status < 300 ? b(new m(d.status, d.statusText, d.response || d.responseText)) : c(new e(d.response || d.responseText || d.statusText, d.status))
                }, d.onerror = () => {
                    this._logger.log(aX.Warning, "Error from HTTP request. ".concat(d.status, ": ").concat(d.statusText, ".")), c(new e(d.statusText, d.status))
                }, d.ontimeout = () => {
                    this._logger.log(aX.Warning, "Timeout from HTTP request."), c(new f)
                }, d.send(a.content)
            }) : Promise.reject(Error("No url defined.")) : Promise.reject(Error("No method defined."))
        }
        constructor(a) {
            super(), this._logger = a
        }
    }
    class B extends n {
        send(a) {
            return a.abortSignal && a.abortSignal.aborted ? Promise.reject(new g) : a.method ? a.url ? this._httpClient.send(a) : Promise.reject(Error("No url defined.")) : Promise.reject(Error("No method defined."))
        }
        getCookieString(a) {
            return this._httpClient.getCookieString(a)
        }
        constructor(a) {
            if (super(), "u" > typeof fetch || q.isNode) this._httpClient = new y(a);
            else if ("u" > typeof XMLHttpRequest) this._httpClient = new A(a);
            else throw Error("No usable HttpClient found.")
        }
    }
    class C {
        static write(a) {
            return "".concat(a).concat(C.RecordSeparator)
        }
        static parse(a) {
            if (a[a.length - 1] !== C.RecordSeparator) throw Error("Message is incomplete.");
            let b = a.split(C.RecordSeparator);
            return b.pop(), b
        }
    }
    C.RecordSeparatorCode = 30, C.RecordSeparator = String.fromCharCode(C.RecordSeparatorCode);
    class D {
        writeHandshakeRequest(a) {
            return C.write(JSON.stringify(a))
        }
        parseHandshakeResponse(a) {
            let b, c;
            if (s(a)) {
                let d = new Uint8Array(a),
                    e = d.indexOf(C.RecordSeparatorCode);
                if (-1 === e) throw Error("Message is incomplete.");
                let f = e + 1;
                b = String.fromCharCode.apply(null, Array.prototype.slice.call(d.slice(0, f))), c = d.byteLength > f ? d.slice(f).buffer : null
            } else {
                let d = a.indexOf(C.RecordSeparator);
                if (-1 === d) throw Error("Message is incomplete.");
                let e = d + 1;
                b = a.substring(0, e), c = a.length > e ? a.substring(e) : null
            }
            let d = JSON.parse(C.parse(b)[0]);
            if (d.type) throw Error("Expected a handshake response from the server.");
            return [c, d]
        }
    }(aS = aY || (aY = {}))[aS.Invocation = 1] = "Invocation", aS[aS.StreamItem = 2] = "StreamItem", aS[aS.Completion = 3] = "Completion", aS[aS.StreamInvocation = 4] = "StreamInvocation", aS[aS.CancelInvocation = 5] = "CancelInvocation", aS[aS.Ping = 6] = "Ping", aS[aS.Close = 7] = "Close", aS[aS.Ack = 8] = "Ack", aS[aS.Sequence = 9] = "Sequence";
    class E {
        next(a) {
            for (let b of this.observers) b.next(a)
        }
        error(a) {
            for (let b of this.observers) b.error && b.error(a)
        }
        complete() {
            for (let a of this.observers) a.complete && a.complete()
        }
        subscribe(a) {
            return this.observers.push(a), new u(this, a)
        }
        constructor() {
            this.observers = []
        }
    }
    class F {
        async _send(a) {
            let b = this._protocol.writeMessage(a),
                c = Promise.resolve();
            if (this._isInvocationMessage(a)) {
                this._totalMessageCount++;
                let a = () => {},
                    d = () => {};
                s(b) ? this._bufferedByteCount += b.byteLength : this._bufferedByteCount += b.length, this._bufferedByteCount >= this._bufferSize && (c = new Promise((b, c) => {
                    a = b, d = c
                })), this._messages.push(new G(b, this._totalMessageCount, a, d))
            }
            try {
                this._reconnectInProgress || await this._connection.send(b)
            } catch (a) {
                this._disconnected()
            }
            await c
        }
        _ack(a) {
            let b = -1;
            for (let c = 0; c < this._messages.length; c++) {
                let d = this._messages[c];
                if (d._id <= a.sequenceId) b = c, s(d._message) ? this._bufferedByteCount -= d._message.byteLength : this._bufferedByteCount -= d._message.length, d._resolver();
                else if (this._bufferedByteCount < this._bufferSize) d._resolver();
                else break
            } - 1 !== b && (this._messages = this._messages.slice(b + 1))
        }
        _shouldProcessMessage(a) {
            if (this._waitForSequenceMessage)
                if (a.type !== aY.Sequence) return !1;
                else return this._waitForSequenceMessage = !1, !0;
            if (!this._isInvocationMessage(a)) return !0;
            let b = this._nextReceivingSequenceId;
            return (this._nextReceivingSequenceId++, b <= this._latestReceivedSequenceId) ? (b === this._latestReceivedSequenceId && this._ackTimer(), !1) : (this._latestReceivedSequenceId = b, this._ackTimer(), !0)
        }
        _resetSequence(a) {
            a.sequenceId > this._nextReceivingSequenceId ? this._connection.stop(Error("Sequence ID greater than amount of messages we've received.")) : this._nextReceivingSequenceId = a.sequenceId
        }
        _disconnected() {
            this._reconnectInProgress = !0, this._waitForSequenceMessage = !0
        }
        async _resend() {
            let a = 0 !== this._messages.length ? this._messages[0]._id : this._totalMessageCount + 1;
            for (let b of (await this._connection.send(this._protocol.writeMessage({
                    type: aY.Sequence,
                    sequenceId: a
                })), this._messages)) await this._connection.send(b._message);
            this._reconnectInProgress = !1
        }
        _dispose(a) {
            for (let b of (null != a || (a = Error("Unable to reconnect to server.")), this._messages)) b._rejector(a)
        }
        _isInvocationMessage(a) {
            switch (a.type) {
                case aY.Invocation:
                case aY.StreamItem:
                case aY.Completion:
                case aY.StreamInvocation:
                case aY.CancelInvocation:
                    return !0;
                case aY.Close:
                case aY.Sequence:
                case aY.Ping:
                case aY.Ack:
                    return !1
            }
        }
        _ackTimer() {
            void 0 === this._ackTimerHandle && (this._ackTimerHandle = setTimeout(async () => {
                try {
                    this._reconnectInProgress || await this._connection.send(this._protocol.writeMessage({
                        type: aY.Ack,
                        sequenceId: this._latestReceivedSequenceId
                    }))
                } catch (a) {}
                clearTimeout(this._ackTimerHandle), this._ackTimerHandle = void 0
            }, 1e3))
        }
        constructor(a, b, c) {
            this._bufferSize = 1e5, this._messages = [], this._totalMessageCount = 0, this._waitForSequenceMessage = !1, this._nextReceivingSequenceId = 1, this._latestReceivedSequenceId = 0, this._bufferedByteCount = 0, this._reconnectInProgress = !1, this._protocol = a, this._connection = b, this._bufferSize = c
        }
    }
    class G {
        constructor(a, b, c, d) {
            this._message = a, this._id = b, this._resolver = c, this._rejector = d
        }
    }(aT = aZ || (aZ = {})).Disconnected = "Disconnected", aT.Connecting = "Connecting", aT.Connected = "Connected", aT.Disconnecting = "Disconnecting", aT.Reconnecting = "Reconnecting";
    class H {
        static create(a, b, c, d, e, f, g) {
            return new H(a, b, c, d, e, f, g)
        }
        get state() {
            return this._connectionState
        }
        get connectionId() {
            return this.connection && this.connection.connectionId || null
        }
        get baseUrl() {
            return this.connection.baseUrl || ""
        }
        set baseUrl(a) {
            if (this._connectionState !== aZ.Disconnected && this._connectionState !== aZ.Reconnecting) throw Error("The HubConnection must be in the Disconnected or Reconnecting state to change the url.");
            if (!a) throw Error("The HubConnection url must be a valid url.");
            this.connection.baseUrl = a
        }
        start() {
            return this._startPromise = this._startWithStateTransitions(), this._startPromise
        }
        async _startWithStateTransitions() {
            if (this._connectionState !== aZ.Disconnected) return Promise.reject(Error("Cannot start a HubConnection that is not in the 'Disconnected' state."));
            this._connectionState = aZ.Connecting, this._logger.log(aX.Debug, "Starting HubConnection.");
            try {
                await this._startInternal(), q.isBrowser && window.document.addEventListener("freeze", this._freezeEventListener), this._connectionState = aZ.Connected, this._connectionStarted = !0, this._logger.log(aX.Debug, "HubConnection connected successfully.")
            } catch (a) {
                return this._connectionState = aZ.Disconnected, this._logger.log(aX.Debug, "HubConnection failed to start successfully because of error '".concat(a, "'.")), Promise.reject(a)
            }
        }
        async _startInternal() {
            this._stopDuringStartError = void 0, this._receivedHandshakeResponse = !1;
            let a = new Promise((a, b) => {
                this._handshakeResolver = a, this._handshakeRejecter = b
            });
            await this.connection.start(this._protocol.transferFormat);
            try {
                let b = this._protocol.version;
                this.connection.features.reconnect || (b = 1);
                let c = {
                    protocol: this._protocol.name,
                    version: b
                };
                if (this._logger.log(aX.Debug, "Sending handshake request."), await this._sendMessage(this._handshakeProtocol.writeHandshakeRequest(c)), this._logger.log(aX.Information, "Using HubProtocol '".concat(this._protocol.name, "'.")), this._cleanupTimeout(), this._resetTimeoutPeriod(), this._resetKeepAliveInterval(), await a, this._stopDuringStartError) throw this._stopDuringStartError;
                (this.connection.features.reconnect || 0) && (this._messageBuffer = new F(this._protocol, this.connection, this._statefulReconnectBufferSize), this.connection.features.disconnected = this._messageBuffer._disconnected.bind(this._messageBuffer), this.connection.features.resend = () => {
                    if (this._messageBuffer) return this._messageBuffer._resend()
                }), this.connection.features.inherentKeepAlive || await this._sendMessage(this._cachedPingMessage)
            } catch (a) {
                throw this._logger.log(aX.Debug, "Hub handshake failed with error '".concat(a, "' during start(). Stopping HubConnection.")), this._cleanupTimeout(), this._cleanupPingTimer(), await this.connection.stop(a), a
            }
        }
        async stop() {
            let a = this._startPromise;
            this.connection.features.reconnect = !1, this._stopPromise = this._stopInternal(), await this._stopPromise;
            try {
                await a
            } catch (a) {}
        }
        _stopInternal(a) {
            if (this._connectionState === aZ.Disconnected) return this._logger.log(aX.Debug, "Call to HubConnection.stop(".concat(a, ") ignored because it is already in the disconnected state.")), Promise.resolve();
            if (this._connectionState === aZ.Disconnecting) return this._logger.log(aX.Debug, "Call to HttpConnection.stop(".concat(a, ") ignored because the connection is already in the disconnecting state.")), this._stopPromise;
            let b = this._connectionState;
            return (this._connectionState = aZ.Disconnecting, this._logger.log(aX.Debug, "Stopping HubConnection."), this._reconnectDelayHandle) ? (this._logger.log(aX.Debug, "Connection stopped during reconnect delay. Done reconnecting."), clearTimeout(this._reconnectDelayHandle), this._reconnectDelayHandle = void 0, this._completeClose(), Promise.resolve()) : (b === aZ.Connected && this._sendCloseMessage(), this._cleanupTimeout(), this._cleanupPingTimer(), this._stopDuringStartError = a || new g("The connection was stopped before the hub handshake could complete."), this.connection.stop(a))
        }
        async _sendCloseMessage() {
            try {
                await this._sendWithProtocol(this._createCloseMessage())
            } catch (a) {}
        }
        stream(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            let e, [f, g] = this._replaceStreamingParams(c),
                h = this._createStreamInvocation(a, c, g),
                i = new E;
            return i.cancelCallback = () => {
                let a = this._createCancelInvocation(h.invocationId);
                return delete this._callbacks[h.invocationId], e.then(() => this._sendWithProtocol(a))
            }, this._callbacks[h.invocationId] = (a, b) => {
                b ? i.error(b) : a && (a.type === aY.Completion ? a.error ? i.error(Error(a.error)) : i.complete() : i.next(a.item))
            }, e = this._sendWithProtocol(h).catch(a => {
                i.error(a), delete this._callbacks[h.invocationId]
            }), this._launchStreams(f, e), i
        }
        _sendMessage(a) {
            return this._resetKeepAliveInterval(), this.connection.send(a)
        }
        _sendWithProtocol(a) {
            return this._messageBuffer ? this._messageBuffer._send(a) : this._sendMessage(this._protocol.writeMessage(a))
        }
        send(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            let [e, f] = this._replaceStreamingParams(c), g = this._sendWithProtocol(this._createInvocation(a, c, !0, f));
            return this._launchStreams(e, g), g
        }
        invoke(a) {
            for (var b = arguments.length, c = Array(b > 1 ? b - 1 : 0), d = 1; d < b; d++) c[d - 1] = arguments[d];
            let [e, f] = this._replaceStreamingParams(c), g = this._createInvocation(a, c, !1, f);
            return new Promise((a, b) => {
                this._callbacks[g.invocationId] = (c, d) => {
                    d ? b(d) : c && (c.type === aY.Completion ? c.error ? b(Error(c.error)) : a(c.result) : b(Error("Unexpected message type: ".concat(c.type))))
                };
                let c = this._sendWithProtocol(g).catch(a => {
                    b(a), delete this._callbacks[g.invocationId]
                });
                this._launchStreams(e, c)
            })
        }
        on(a, b) {
            a && b && (a = a.toLowerCase(), this._methods[a] || (this._methods[a] = []), -1 === this._methods[a].indexOf(b) && this._methods[a].push(b))
        }
        off(a, b) {
            if (!a) return;
            a = a.toLowerCase();
            let c = this._methods[a];
            if (c)
                if (b) {
                    let d = c.indexOf(b); - 1 !== d && (c.splice(d, 1), 0 === c.length && delete this._methods[a])
                } else delete this._methods[a]
        }
        onclose(a) {
            a && this._closedCallbacks.push(a)
        }
        onreconnecting(a) {
            a && this._reconnectingCallbacks.push(a)
        }
        onreconnected(a) {
            a && this._reconnectedCallbacks.push(a)
        }
        _processIncomingData(a) {
            if (this._cleanupTimeout(), this._receivedHandshakeResponse || (a = this._processHandshakeResponse(a), this._receivedHandshakeResponse = !0), a) {
                for (let b of this._protocol.parseMessages(a, this._logger))
                    if (!this._messageBuffer || this._messageBuffer._shouldProcessMessage(b)) switch (b.type) {
                        case aY.Invocation:
                            this._invokeClientMethod(b).catch(a => {
                                this._logger.log(aX.Error, "Invoke client method threw error: ".concat(x(a)))
                            });
                            break;
                        case aY.StreamItem:
                        case aY.Completion: {
                            let a = this._callbacks[b.invocationId];
                            if (a) {
                                b.type === aY.Completion && delete this._callbacks[b.invocationId];
                                try {
                                    a(b)
                                } catch (a) {
                                    this._logger.log(aX.Error, "Stream callback threw error: ".concat(x(a)))
                                }
                            }
                            break
                        }
                        case aY.Ping:
                            break;
                        case aY.Close: {
                            this._logger.log(aX.Information, "Close message received from server.");
                            let a = b.error ? Error("Server returned an error on close: " + b.error) : void 0;
                            !0 === b.allowReconnect ? this.connection.stop(a) : this._stopPromise = this._stopInternal(a);
                            break
                        }
                        case aY.Ack:
                            this._messageBuffer && this._messageBuffer._ack(b);
                            break;
                        case aY.Sequence:
                            this._messageBuffer && this._messageBuffer._resetSequence(b);
                            break;
                        default:
                            this._logger.log(aX.Warning, "Invalid message type: ".concat(b.type, "."))
                    }
            }
            this._resetTimeoutPeriod()
        }
        _processHandshakeResponse(a) {
            let b, c;
            try {
                [c, b] = this._handshakeProtocol.parseHandshakeResponse(a)
            } catch (c) {
                let a = "Error parsing handshake response: " + c;
                this._logger.log(aX.Error, a);
                let b = Error(a);
                throw this._handshakeRejecter(b), b
            }
            if (b.error) {
                let a = "Server returned handshake error: " + b.error;
                this._logger.log(aX.Error, a);
                let c = Error(a);
                throw this._handshakeRejecter(c), c
            }
            return this._logger.log(aX.Debug, "Server handshake complete."), this._handshakeResolver(), c
        }
        _resetKeepAliveInterval() {
            this.connection.features.inherentKeepAlive || (this._nextKeepAlive = new Date().getTime() + this.keepAliveIntervalInMilliseconds, this._cleanupPingTimer())
        }
        _resetTimeoutPeriod() {
            if ((!this.connection.features || !this.connection.features.inherentKeepAlive) && (this._timeoutHandle = setTimeout(() => this.serverTimeout(), this.serverTimeoutInMilliseconds), void 0 === this._pingServerHandle)) {
                let a = this._nextKeepAlive - new Date().getTime();
                a < 0 && (a = 0), this._pingServerHandle = setTimeout(async () => {
                    if (this._connectionState === aZ.Connected) try {
                        await this._sendMessage(this._cachedPingMessage)
                    } catch (a) {
                        this._cleanupPingTimer()
                    }
                }, a)
            }
        }
        serverTimeout() {
            this.connection.stop(Error("Server timeout elapsed without receiving a message from the server."))
        }
        async _invokeClientMethod(a) {
            let b, c, d, e = a.target.toLowerCase(),
                f = this._methods[e];
            if (!f) {
                this._logger.log(aX.Warning, "No client method with the name '".concat(e, "' found.")), a.invocationId && (this._logger.log(aX.Warning, "No result given for '".concat(e, "' method and invocation ID '").concat(a.invocationId, "'.")), await this._sendWithProtocol(this._createCompletionMessage(a.invocationId, "Client didn't provide a result.", null)));
                return
            }
            let g = f.slice(),
                h = !!a.invocationId;
            for (let f of g) try {
                let g = b;
                b = await f.apply(this, a.arguments), h && b && g && (this._logger.log(aX.Error, "Multiple results provided for '".concat(e, "'. Sending error to server.")), d = this._createCompletionMessage(a.invocationId, "Client provided multiple results.", null)), c = void 0
            } catch (a) {
                c = a, this._logger.log(aX.Error, "A callback for the method '".concat(e, "' threw error '").concat(a, "'."))
            }
            d ? await this._sendWithProtocol(d) : h ? (c ? d = this._createCompletionMessage(a.invocationId, "".concat(c), null) : void 0 !== b ? d = this._createCompletionMessage(a.invocationId, null, b) : (this._logger.log(aX.Warning, "No result given for '".concat(e, "' method and invocation ID '").concat(a.invocationId, "'.")), d = this._createCompletionMessage(a.invocationId, "Client didn't provide a result.", null)), await this._sendWithProtocol(d)) : b && this._logger.log(aX.Error, "Result given for '".concat(e, "' method but server is not expecting a result."))
        }
        _connectionClosed(a) {
            this._logger.log(aX.Debug, "HubConnection.connectionClosed(".concat(a, ") called while in state ").concat(this._connectionState, ".")), this._stopDuringStartError = this._stopDuringStartError || a || new g("The underlying connection was closed before the hub handshake could complete."), this._handshakeResolver && this._handshakeResolver(), this._cancelCallbacksWithError(a || Error("Invocation canceled due to the underlying connection being closed.")), this._cleanupTimeout(), this._cleanupPingTimer(), this._connectionState === aZ.Disconnecting ? this._completeClose(a) : this._connectionState === aZ.Connected && this._reconnectPolicy ? this._reconnect(a) : this._connectionState === aZ.Connected && this._completeClose(a)
        }
        _completeClose(a) {
            if (this._connectionStarted) {
                this._connectionState = aZ.Disconnected, this._connectionStarted = !1, this._messageBuffer && (this._messageBuffer._dispose(null != a ? a : Error("Connection closed.")), this._messageBuffer = void 0), q.isBrowser && window.document.removeEventListener("freeze", this._freezeEventListener);
                try {
                    this._closedCallbacks.forEach(b => b.apply(this, [a]))
                } catch (b) {
                    this._logger.log(aX.Error, "An onclose callback called with error '".concat(a, "' threw error '").concat(b, "'."))
                }
            }
        }
        async _reconnect(a) {
            let b = Date.now(),
                c = 0,
                d = void 0 !== a ? a : Error("Attempting to reconnect due to a unknown error."),
                e = this._getNextRetryDelay(c++, 0, d);
            if (null === e) {
                this._logger.log(aX.Debug, "Connection not reconnecting because the IRetryPolicy returned null on the first reconnect attempt."), this._completeClose(a);
                return
            }
            if (this._connectionState = aZ.Reconnecting, a ? this._logger.log(aX.Information, "Connection reconnecting because of error '".concat(a, "'.")) : this._logger.log(aX.Information, "Connection reconnecting."), 0 !== this._reconnectingCallbacks.length) {
                try {
                    this._reconnectingCallbacks.forEach(b => b.apply(this, [a]))
                } catch (b) {
                    this._logger.log(aX.Error, "An onreconnecting callback called with error '".concat(a, "' threw error '").concat(b, "'."))
                }
                if (this._connectionState !== aZ.Reconnecting) return void this._logger.log(aX.Debug, "Connection left the reconnecting state in onreconnecting callback. Done reconnecting.")
            }
            for (; null !== e;) {
                if (this._logger.log(aX.Information, "Reconnect attempt number ".concat(c, " will start in ").concat(e, " ms.")), await new Promise(a => {
                        this._reconnectDelayHandle = setTimeout(a, e)
                    }), this._reconnectDelayHandle = void 0, this._connectionState !== aZ.Reconnecting) return void this._logger.log(aX.Debug, "Connection left the reconnecting state during reconnect delay. Done reconnecting.");
                try {
                    if (await this._startInternal(), this._connectionState = aZ.Connected, this._logger.log(aX.Information, "HubConnection reconnected successfully."), 0 !== this._reconnectedCallbacks.length) try {
                        this._reconnectedCallbacks.forEach(a => a.apply(this, [this.connection.connectionId]))
                    } catch (a) {
                        this._logger.log(aX.Error, "An onreconnected callback called with connectionId '".concat(this.connection.connectionId, "; threw error '").concat(a, "'."))
                    }
                    return
                } catch (a) {
                    if (this._logger.log(aX.Information, "Reconnect attempt failed because of error '".concat(a, "'.")), this._connectionState !== aZ.Reconnecting) {
                        this._logger.log(aX.Debug, "Connection moved to the '".concat(this._connectionState, "' from the reconnecting state during reconnect attempt. Done reconnecting.")), this._connectionState === aZ.Disconnecting && this._completeClose();
                        return
                    }
                    d = a instanceof Error ? a : Error(a.toString()), e = this._getNextRetryDelay(c++, Date.now() - b, d)
                }
            }
            this._logger.log(aX.Information, "Reconnect retries have been exhausted after ".concat(Date.now() - b, " ms and ").concat(c, " failed attempts. Connection disconnecting.")), this._completeClose()
        }
        _getNextRetryDelay(a, b, c) {
            try {
                return this._reconnectPolicy.nextRetryDelayInMilliseconds({
                    elapsedMilliseconds: b,
                    previousRetryCount: a,
                    retryReason: c
                })
            } catch (c) {
                return this._logger.log(aX.Error, "IRetryPolicy.nextRetryDelayInMilliseconds(".concat(a, ", ").concat(b, ") threw error '").concat(c, "'.")), null
            }
        }
        _cancelCallbacksWithError(a) {
            let b = this._callbacks;
            this._callbacks = {}, Object.keys(b).forEach(c => {
                let d = b[c];
                try {
                    d(null, a)
                } catch (b) {
                    this._logger.log(aX.Error, "Stream 'error' callback called with '".concat(a, "' threw error: ").concat(x(b)))
                }
            })
        }
        _cleanupPingTimer() {
            this._pingServerHandle && (clearTimeout(this._pingServerHandle), this._pingServerHandle = void 0)
        }
        _cleanupTimeout() {
            this._timeoutHandle && clearTimeout(this._timeoutHandle)
        }
        _createInvocation(a, b, c, d) {
            if (c)
                if (0 !== d.length) return {
                    arguments: b,
                    streamIds: d,
                    target: a,
                    type: aY.Invocation
                };
                else return {
                    arguments: b,
                    target: a,
                    type: aY.Invocation
                };
            {
                let c = this._invocationId;
                return (this._invocationId++, 0 !== d.length) ? {
                    arguments: b,
                    invocationId: c.toString(),
                    streamIds: d,
                    target: a,
                    type: aY.Invocation
                } : {
                    arguments: b,
                    invocationId: c.toString(),
                    target: a,
                    type: aY.Invocation
                }
            }
        }
        _launchStreams(a, b) {
            if (0 !== a.length)
                for (let c in b || (b = Promise.resolve()), a) a[c].subscribe({
                    complete: () => {
                        b = b.then(() => this._sendWithProtocol(this._createCompletionMessage(c)))
                    },
                    error: a => {
                        let d;
                        d = a instanceof Error ? a.message : a && a.toString ? a.toString() : "Unknown error", b = b.then(() => this._sendWithProtocol(this._createCompletionMessage(c, d)))
                    },
                    next: a => {
                        b = b.then(() => this._sendWithProtocol(this._createStreamItemMessage(c, a)))
                    }
                })
        }
        _replaceStreamingParams(a) {
            let b = [],
                c = [];
            for (let d = 0; d < a.length; d++) {
                let e = a[d];
                if (this._isObservable(e)) {
                    let f = this._invocationId;
                    this._invocationId++, b[f] = e, c.push(f.toString()), a.splice(d, 1)
                }
            }
            return [b, c]
        }
        _isObservable(a) {
            return a && a.subscribe && "function" == typeof a.subscribe
        }
        _createStreamInvocation(a, b, c) {
            let d = this._invocationId;
            return (this._invocationId++, 0 !== c.length) ? {
                arguments: b,
                invocationId: d.toString(),
                streamIds: c,
                target: a,
                type: aY.StreamInvocation
            } : {
                arguments: b,
                invocationId: d.toString(),
                target: a,
                type: aY.StreamInvocation
            }
        }
        _createCancelInvocation(a) {
            return {
                invocationId: a,
                type: aY.CancelInvocation
            }
        }
        _createStreamItemMessage(a, b) {
            return {
                invocationId: a,
                item: b,
                type: aY.StreamItem
            }
        }
        _createCompletionMessage(a, b, c) {
            return b ? {
                error: b,
                invocationId: a,
                type: aY.Completion
            } : {
                invocationId: a,
                result: c,
                type: aY.Completion
            }
        }
        _createCloseMessage() {
            return {
                type: aY.Close
            }
        }
        constructor(a, b, c, d, e, f, g) {
            this._nextKeepAlive = 0, this._freezeEventListener = () => {
                this._logger.log(aX.Warning, "The page is being frozen, this will likely lead to the connection being closed and messages being lost. For more information see the docs at https://learn.microsoft.com/aspnet/core/signalr/javascript-client#bsleep")
            }, p.isRequired(a, "connection"), p.isRequired(b, "logger"), p.isRequired(c, "protocol"), this.serverTimeoutInMilliseconds = null != e ? e : 3e4, this.keepAliveIntervalInMilliseconds = null != f ? f : 15e3, this._statefulReconnectBufferSize = null != g ? g : 1e5, this._logger = b, this._protocol = c, this.connection = a, this._reconnectPolicy = d, this._handshakeProtocol = new D, this.connection.onreceive = a => this._processIncomingData(a), this.connection.onclose = a => this._connectionClosed(a), this._callbacks = {}, this._methods = {}, this._closedCallbacks = [], this._reconnectingCallbacks = [], this._reconnectedCallbacks = [], this._invocationId = 0, this._receivedHandshakeResponse = !1, this._connectionState = aZ.Disconnected, this._connectionStarted = !1, this._cachedPingMessage = this._protocol.writeMessage({
                type: aY.Ping
            })
        }
    }
    let I = [0, 2e3, 1e4, 3e4, null];
    class J {
        nextRetryDelayInMilliseconds(a) {
            return this._retryDelays[a.previousRetryCount]
        }
        constructor(a) {
            this._retryDelays = void 0 !== a ? [...a, null] : I
        }
    }
    class K {}
    K.Authorization = "Authorization", K.Cookie = "Cookie";
    class L extends n {
        async send(a) {
            let b = !0;
            this._accessTokenFactory && (!this._accessToken || a.url && a.url.indexOf("/negotiate?") > 0) && (b = !1, this._accessToken = await this._accessTokenFactory()), this._setAuthorizationHeader(a);
            let c = await this._innerClient.send(a);
            return b && 401 === c.statusCode && this._accessTokenFactory ? (this._accessToken = await this._accessTokenFactory(), this._setAuthorizationHeader(a), await this._innerClient.send(a)) : c
        }
        _setAuthorizationHeader(a) {
            a.headers || (a.headers = {}), this._accessToken ? a.headers[K.Authorization] = "Bearer ".concat(this._accessToken) : this._accessTokenFactory && a.headers[K.Authorization] && delete a.headers[K.Authorization]
        }
        getCookieString(a) {
            return this._innerClient.getCookieString(a)
        }
        constructor(a, b) {
            super(), this._innerClient = a, this._accessTokenFactory = b
        }
    }(aU = a$ || (a$ = {}))[aU.None = 0] = "None", aU[aU.WebSockets = 1] = "WebSockets", aU[aU.ServerSentEvents = 2] = "ServerSentEvents", aU[aU.LongPolling = 4] = "LongPolling", (aV = a_ || (a_ = {}))[aV.Text = 1] = "Text", aV[aV.Binary = 2] = "Binary";
    let M = class {
        abort() {
            !this._isAborted && (this._isAborted = !0, this.onabort && this.onabort())
        }
        get signal() {
            return this
        }
        get aborted() {
            return this._isAborted
        }
        constructor() {
            this._isAborted = !1, this.onabort = null
        }
    };
    class N {
        get pollAborted() {
            return this._pollAbort.aborted
        }
        async connect(a, b) {
            if (p.isRequired(a, "url"), p.isRequired(b, "transferFormat"), p.isIn(b, a_, "transferFormat"), this._url = a, this._logger.log(aX.Trace, "(LongPolling transport) Connecting."), b === a_.Binary && "u" > typeof XMLHttpRequest && "string" != typeof new XMLHttpRequest().responseType) throw Error("Binary protocols over XmlHttpRequest not implementing advanced features are not supported.");
            let [c, d] = w(), f = {
                [c]: d,
                ...this._options.headers
            }, g = {
                abortSignal: this._pollAbort.signal,
                headers: f,
                timeout: 1e5,
                withCredentials: this._options.withCredentials
            };
            b === a_.Binary && (g.responseType = "arraybuffer");
            let h = "".concat(a, "&_=").concat(Date.now());
            this._logger.log(aX.Trace, "(LongPolling transport) polling: ".concat(h, "."));
            let i = await this._httpClient.get(h, g);
            200 !== i.statusCode ? (this._logger.log(aX.Error, "(LongPolling transport) Unexpected response code: ".concat(i.statusCode, ".")), this._closeError = new e(i.statusText || "", i.statusCode), this._running = !1) : this._running = !0, this._receiving = this._poll(this._url, g)
        }
        async _poll(a, b) {
            try {
                for (; this._running;) try {
                    let c = "".concat(a, "&_=").concat(Date.now());
                    this._logger.log(aX.Trace, "(LongPolling transport) polling: ".concat(c, "."));
                    let d = await this._httpClient.get(c, b);
                    204 === d.statusCode ? (this._logger.log(aX.Information, "(LongPolling transport) Poll terminated by server."), this._running = !1) : 200 !== d.statusCode ? (this._logger.log(aX.Error, "(LongPolling transport) Unexpected response code: ".concat(d.statusCode, ".")), this._closeError = new e(d.statusText || "", d.statusCode), this._running = !1) : d.content ? (this._logger.log(aX.Trace, "(LongPolling transport) data received. ".concat(r(d.content, this._options.logMessageContent), ".")), this.onreceive && this.onreceive(d.content)) : this._logger.log(aX.Trace, "(LongPolling transport) Poll timed out, reissuing.")
                } catch (a) {
                    this._running ? a instanceof f ? this._logger.log(aX.Trace, "(LongPolling transport) Poll timed out, reissuing.") : (this._closeError = a, this._running = !1) : this._logger.log(aX.Trace, "(LongPolling transport) Poll errored after shutdown: ".concat(a.message))
                }
            } finally {
                this._logger.log(aX.Trace, "(LongPolling transport) Polling complete."), this.pollAborted || this._raiseOnClose()
            }
        }
        async send(a) {
            return this._running ? t(this._logger, "LongPolling", this._httpClient, this._url, a, this._options) : Promise.reject(Error("Cannot send until the transport is connected"))
        }
        async stop() {
            this._logger.log(aX.Trace, "(LongPolling transport) Stopping polling."), this._running = !1, this._pollAbort.abort();
            try {
                let a;
                await this._receiving, this._logger.log(aX.Trace, "(LongPolling transport) sending DELETE request to ".concat(this._url, "."));
                let b = {},
                    [c, d] = w();
                b[c] = d;
                let f = {
                    headers: {
                        ...b,
                        ...this._options.headers
                    },
                    timeout: this._options.timeout,
                    withCredentials: this._options.withCredentials
                };
                try {
                    await this._httpClient.delete(this._url, f)
                } catch (b) {
                    a = b
                }
                a ? a instanceof e && (404 === a.statusCode ? this._logger.log(aX.Trace, "(LongPolling transport) A 404 response was returned from sending a DELETE request.") : this._logger.log(aX.Trace, "(LongPolling transport) Error sending a DELETE request: ".concat(a))) : this._logger.log(aX.Trace, "(LongPolling transport) DELETE request accepted.")
            } finally {
                this._logger.log(aX.Trace, "(LongPolling transport) Stop finished."), this._raiseOnClose()
            }
        }
        _raiseOnClose() {
            if (this.onclose) {
                let a = "(LongPolling transport) Firing onclose event.";
                this._closeError && (a += " Error: " + this._closeError), this._logger.log(aX.Trace, a), this.onclose(this._closeError)
            }
        }
        constructor(a, b, c) {
            this._httpClient = a, this._logger = b, this._pollAbort = new M, this._options = c, this._running = !1, this.onreceive = null, this.onclose = null
        }
    }
    class O {
        async connect(a, b) {
            return p.isRequired(a, "url"), p.isRequired(b, "transferFormat"), p.isIn(b, a_, "transferFormat"), this._logger.log(aX.Trace, "(SSE transport) Connecting."), this._url = a, this._accessToken && (a += (0 > a.indexOf("?") ? "?" : "&") + "access_token=".concat(encodeURIComponent(this._accessToken))), new Promise((c, d) => {
                let e, f = !1;
                if (b !== a_.Text) return void d(Error("The Server-Sent Events transport only supports the 'Text' transfer format"));
                if (q.isBrowser || q.isWebWorker) e = new this._options.EventSource(a, {
                    withCredentials: this._options.withCredentials
                });
                else {
                    let b = this._httpClient.getCookieString(a),
                        c = {};
                    c.Cookie = b;
                    let [d, f] = w();
                    c[d] = f, e = new this._options.EventSource(a, {
                        withCredentials: this._options.withCredentials,
                        headers: {
                            ...c,
                            ...this._options.headers
                        }
                    })
                }
                try {
                    e.onmessage = a => {
                        if (this.onreceive) try {
                            this._logger.log(aX.Trace, "(SSE transport) data received. ".concat(r(a.data, this._options.logMessageContent), ".")), this.onreceive(a.data)
                        } catch (a) {
                            this._close(a);
                            return
                        }
                    }, e.onerror = a => {
                        f ? this._close() : d(Error("EventSource failed to connect. The connection could not be found on the server, either the connection ID is not present on the server, or a proxy is refusing/buffering the connection. If you have multiple servers check that sticky sessions are enabled."))
                    }, e.onopen = () => {
                        this._logger.log(aX.Information, "SSE connected to ".concat(this._url)), this._eventSource = e, f = !0, c()
                    }
                } catch (a) {
                    d(a);
                    return
                }
            })
        }
        async send(a) {
            return this._eventSource ? t(this._logger, "SSE", this._httpClient, this._url, a, this._options) : Promise.reject(Error("Cannot send until the transport is connected"))
        }
        stop() {
            return this._close(), Promise.resolve()
        }
        _close(a) {
            this._eventSource && (this._eventSource.close(), this._eventSource = void 0, this.onclose && this.onclose(a))
        }
        constructor(a, b, c, d) {
            this._httpClient = a, this._accessToken = b, this._logger = c, this._options = d, this.onreceive = null, this.onclose = null
        }
    }
    class P {
        async connect(a, b) {
            let c;
            return p.isRequired(a, "url"), p.isRequired(b, "transferFormat"), p.isIn(b, a_, "transferFormat"), this._logger.log(aX.Trace, "(WebSockets transport) Connecting."), this._accessTokenFactory && (c = await this._accessTokenFactory()), new Promise((d, e) => {
                let f;
                a = a.replace(/^http/, "ws");
                let g = this._httpClient.getCookieString(a),
                    h = !1;
                if (q.isNode || q.isReactNative) {
                    let b = {},
                        [d, e] = w();
                    b[d] = e, c && (b[K.Authorization] = "Bearer ".concat(c)), g && (b[K.Cookie] = g), f = new this._webSocketConstructor(a, void 0, {
                        headers: {
                            ...b,
                            ...this._headers
                        }
                    })
                } else c && (a += (0 > a.indexOf("?") ? "?" : "&") + "access_token=".concat(encodeURIComponent(c)));
                f || (f = new this._webSocketConstructor(a)), b === a_.Binary && (f.binaryType = "arraybuffer"), f.onopen = b => {
                    this._logger.log(aX.Information, "WebSocket connected to ".concat(a, ".")), this._webSocket = f, h = !0, d()
                }, f.onerror = a => {
                    let b = null;
                    b = "u" > typeof ErrorEvent && a instanceof ErrorEvent ? a.error : "There was an error with the transport", this._logger.log(aX.Information, "(WebSockets transport) ".concat(b, "."))
                }, f.onmessage = a => {
                    if (this._logger.log(aX.Trace, "(WebSockets transport) data received. ".concat(r(a.data, this._logMessageContent), ".")), this.onreceive) try {
                        this.onreceive(a.data)
                    } catch (a) {
                        this._close(a);
                        return
                    }
                }, f.onclose = a => {
                    h ? this._close(a) : e(Error("u" > typeof ErrorEvent && a instanceof ErrorEvent ? a.error : "WebSocket failed to connect. The connection could not be found on the server, either the endpoint may not be a SignalR endpoint, the connection ID is not present on the server, or there is a proxy blocking WebSockets. If you have multiple servers check that sticky sessions are enabled."))
                }
            })
        }
        send(a) {
            return this._webSocket && this._webSocket.readyState === this._webSocketConstructor.OPEN ? (this._logger.log(aX.Trace, "(WebSockets transport) sending data. ".concat(r(a, this._logMessageContent), ".")), this._webSocket.send(a), Promise.resolve()) : Promise.reject("WebSocket is not in the OPEN state")
        }
        stop() {
            return this._webSocket && this._close(void 0), Promise.resolve()
        }
        _close(a) {
            this._webSocket && (this._webSocket.onclose = () => {}, this._webSocket.onmessage = () => {}, this._webSocket.onerror = () => {}, this._webSocket.close(), this._webSocket = void 0), this._logger.log(aX.Trace, "(WebSockets transport) socket closed."), this.onclose && (this._isCloseEvent(a) && (!1 === a.wasClean || 1e3 !== a.code) ? this.onclose(Error("WebSocket closed with status code: ".concat(a.code, " (").concat(a.reason || "no reason given", ")."))) : a instanceof Error ? this.onclose(a) : this.onclose())
        }
        _isCloseEvent(a) {
            return a && "boolean" == typeof a.wasClean && "number" == typeof a.code
        }
        constructor(a, b, c, d, e, f) {
            this._logger = c, this._accessTokenFactory = b, this._logMessageContent = d, this._webSocketConstructor = e, this._httpClient = a, this.onreceive = null, this.onclose = null, this._headers = f
        }
    }
    class Q {
        async start(a) {
            if (a = a || a_.Binary, p.isIn(a, a_, "transferFormat"), this._logger.log(aX.Debug, "Starting connection with transfer format '".concat(a_[a], "'.")), "Disconnected" !== this._connectionState) return Promise.reject(Error("Cannot start an HttpConnection that is not in the 'Disconnected' state."));
            if (this._connectionState = "Connecting", this._startInternalPromise = this._startInternal(a), await this._startInternalPromise, "Disconnecting" === this._connectionState) {
                let a = "Failed to start the HttpConnection before stop() was called.";
                return this._logger.log(aX.Error, a), await this._stopPromise, Promise.reject(new g(a))
            }
            if ("Connected" !== this._connectionState) {
                let a = "HttpConnection.startInternal completed gracefully but didn't enter the connection into the connected state!";
                return this._logger.log(aX.Error, a), Promise.reject(new g(a))
            }
            this._connectionStarted = !0
        }
        send(a) {
            return "Connected" !== this._connectionState ? Promise.reject(Error("Cannot send data if the connection is not in the 'Connected' State.")) : (this._sendQueue || (this._sendQueue = new R(this.transport)), this._sendQueue.send(a))
        }
        async stop(a) {
            return "Disconnected" === this._connectionState ? (this._logger.log(aX.Debug, "Call to HttpConnection.stop(".concat(a, ") ignored because the connection is already in the disconnected state.")), Promise.resolve()) : "Disconnecting" === this._connectionState ? (this._logger.log(aX.Debug, "Call to HttpConnection.stop(".concat(a, ") ignored because the connection is already in the disconnecting state.")), this._stopPromise) : void(this._connectionState = "Disconnecting", this._stopPromise = new Promise(a => {
                this._stopPromiseResolver = a
            }), await this._stopInternal(a), await this._stopPromise)
        }
        async _stopInternal(a) {
            this._stopError = a;
            try {
                await this._startInternalPromise
            } catch (a) {}
            if (this.transport) {
                try {
                    await this.transport.stop()
                } catch (a) {
                    this._logger.log(aX.Error, "HttpConnection.transport.stop() threw error '".concat(a, "'.")), this._stopConnection()
                }
                this.transport = void 0
            } else this._logger.log(aX.Debug, "HttpConnection.transport is undefined in HttpConnection.stop() because start() failed.")
        }
        async _startInternal(a) {
            let b = this.baseUrl;
            this._accessTokenFactory = this._options.accessTokenFactory, this._httpClient._accessTokenFactory = this._accessTokenFactory;
            try {
                if (this._options.skipNegotiation)
                    if (this._options.transport === a$.WebSockets) this.transport = this._constructTransport(a$.WebSockets), await this._startTransport(b, a);
                    else throw Error("Negotiation can only be skipped when using the WebSocket transport directly.");
                else {
                    let c = null,
                        d = 0;
                    do {
                        if (c = await this._getNegotiationResponse(b), "Disconnecting" === this._connectionState || "Disconnected" === this._connectionState) throw new g("The connection was stopped during negotiation.");
                        if (c.error) throw Error(c.error);
                        if (c.ProtocolVersion) throw Error("Detected a connection attempt to an ASP.NET SignalR Server. This client only supports connecting to an ASP.NET Core SignalR Server. See https://aka.ms/signalr-core-differences for details.");
                        if (c.url && (b = c.url), c.accessToken) {
                            let a = c.accessToken;
                            this._accessTokenFactory = () => a, this._httpClient._accessToken = a, this._httpClient._accessTokenFactory = void 0
                        }
                        d++
                    } while (c.url && d < 100) if (100 === d && c.url) throw Error("Negotiate redirection limit exceeded.");
                    await this._createTransport(b, this._options.transport, c, a)
                }
                this.transport instanceof N && (this.features.inherentKeepAlive = !0), "Connecting" === this._connectionState && (this._logger.log(aX.Debug, "The HttpConnection connected successfully."), this._connectionState = "Connected")
            } catch (a) {
                return this._logger.log(aX.Error, "Failed to start the connection: " + a), this._connectionState = "Disconnected", this.transport = void 0, this._stopPromiseResolver(), Promise.reject(a)
            }
        }
        async _getNegotiationResponse(a) {
            let b = {},
                [c, d] = w();
            b[c] = d;
            let f = this._resolveNegotiateUrl(a);
            this._logger.log(aX.Debug, "Sending negotiation request: ".concat(f, "."));
            try {
                let a = await this._httpClient.post(f, {
                    content: "",
                    headers: {
                        ...b,
                        ...this._options.headers
                    },
                    timeout: this._options.timeout,
                    withCredentials: this._options.withCredentials
                });
                if (200 !== a.statusCode) return Promise.reject(Error("Unexpected status code returned from negotiate '".concat(a.statusCode, "'")));
                let c = JSON.parse(a.content);
                if ((!c.negotiateVersion || c.negotiateVersion < 1) && (c.connectionToken = c.connectionId), c.useStatefulReconnect && !0 !== this._options._useStatefulReconnect) return Promise.reject(new k("Client didn't negotiate Stateful Reconnect but the server did."));
                return c
            } catch (b) {
                let a = "Failed to complete negotiation with the server: " + b;
                return b instanceof e && 404 === b.statusCode && (a += " Either this is not a SignalR endpoint or there is a proxy blocking the connection."), this._logger.log(aX.Error, a), Promise.reject(new k(a))
            }
        }
        _createConnectUrl(a, b) {
            return b ? a + (-1 === a.indexOf("?") ? "?" : "&") + "id=".concat(b) : a
        }
        async _createTransport(a, b, c, d) {
            let e = this._createConnectUrl(a, c.connectionToken);
            if (this._isITransport(b)) {
                this._logger.log(aX.Debug, "Connection was provided an instance of ITransport, using that directly."), this.transport = b, await this._startTransport(e, d), this.connectionId = c.connectionId;
                return
            }
            let f = [],
                h = c.availableTransports || [],
                i = c;
            for (let c of h) {
                let h = this._resolveTransportOrError(c, b, d, (null == i ? void 0 : i.useStatefulReconnect) === !0);
                if (h instanceof Error) f.push("".concat(c.transport, " failed:")), f.push(h);
                else if (this._isITransport(h)) {
                    if (this.transport = h, !i) {
                        try {
                            i = await this._getNegotiationResponse(a)
                        } catch (a) {
                            return Promise.reject(a)
                        }
                        e = this._createConnectUrl(a, i.connectionToken)
                    }
                    try {
                        await this._startTransport(e, d), this.connectionId = i.connectionId;
                        return
                    } catch (a) {
                        if (this._logger.log(aX.Error, "Failed to start the transport '".concat(c.transport, "': ").concat(a)), i = void 0, f.push(new j("".concat(c.transport, " failed: ").concat(a), a$[c.transport])), "Connecting" !== this._connectionState) {
                            let a = "Failed to select transport before stop() was called.";
                            return this._logger.log(aX.Debug, a), Promise.reject(new g(a))
                        }
                    }
                }
            }
            return f.length > 0 ? Promise.reject(new l("Unable to connect to the server with any of the available transports. ".concat(f.join(" ")), f)) : Promise.reject(Error("None of the transports supported by the client are supported by the server."))
        }
        _constructTransport(a) {
            switch (a) {
                case a$.WebSockets:
                    if (!this._options.WebSocket) throw Error("'WebSocket' is not supported in your environment.");
                    return new P(this._httpClient, this._accessTokenFactory, this._logger, this._options.logMessageContent, this._options.WebSocket, this._options.headers || {});
                case a$.ServerSentEvents:
                    if (!this._options.EventSource) throw Error("'EventSource' is not supported in your environment.");
                    return new O(this._httpClient, this._httpClient._accessToken, this._logger, this._options);
                case a$.LongPolling:
                    return new N(this._httpClient, this._logger, this._options);
                default:
                    throw Error("Unknown transport: ".concat(a, "."))
            }
        }
        _startTransport(a, b) {
            return this.transport.onreceive = this.onreceive, this.features.reconnect ? this.transport.onclose = async c => {
                let d = !1;
                if (!this.features.reconnect) return void this._stopConnection(c);
                try {
                    this.features.disconnected(), await this.transport.connect(a, b), await this.features.resend()
                } catch (a) {
                    d = !0
                }
                d && this._stopConnection(c)
            }: this.transport.onclose = a => this._stopConnection(a), this.transport.connect(a, b)
        }
        _resolveTransportOrError(a, b, c, d) {
            let e = a$[a.transport];
            if (null == e) return this._logger.log(aX.Debug, "Skipping transport '".concat(a.transport, "' because it is not supported by this client.")), Error("Skipping transport '".concat(a.transport, "' because it is not supported by this client."));
            if (b && (e & b) == 0) return this._logger.log(aX.Debug, "Skipping transport '".concat(a$[e], "' because it was disabled by the client.")), new i("'".concat(a$[e], "' is disabled by the client."), e);
            if (!(a.transferFormats.map(a => a_[a]).indexOf(c) >= 0)) return this._logger.log(aX.Debug, "Skipping transport '".concat(a$[e], "' because it does not support the requested transfer format '").concat(a_[c], "'.")), Error("'".concat(a$[e], "' does not support ").concat(a_[c], "."));
            if (e === a$.WebSockets && !this._options.WebSocket || e === a$.ServerSentEvents && !this._options.EventSource) return this._logger.log(aX.Debug, "Skipping transport '".concat(a$[e], "' because it is not supported in your environment.'")), new h("'".concat(a$[e], "' is not supported in your environment."), e);
            this._logger.log(aX.Debug, "Selecting transport '".concat(a$[e], "'."));
            try {
                return this.features.reconnect = e === a$.WebSockets ? d : void 0, this._constructTransport(e)
            } catch (a) {
                return a
            }
        }
        _isITransport(a) {
            return a && "object" == typeof a && "connect" in a
        }
        _stopConnection(a) {
            if (this._logger.log(aX.Debug, "HttpConnection.stopConnection(".concat(a, ") called while in state ").concat(this._connectionState, ".")), this.transport = void 0, a = this._stopError || a, this._stopError = void 0, "Disconnected" === this._connectionState) return void this._logger.log(aX.Debug, "Call to HttpConnection.stopConnection(".concat(a, ") was ignored because the connection is already in the disconnected state."));
            if ("Connecting" === this._connectionState) throw this._logger.log(aX.Warning, "Call to HttpConnection.stopConnection(".concat(a, ") was ignored because the connection is still in the connecting state.")), Error("HttpConnection.stopConnection(".concat(a, ") was called while the connection is still in the connecting state."));
            if ("Disconnecting" === this._connectionState && this._stopPromiseResolver(), a ? this._logger.log(aX.Error, "Connection disconnected with error '".concat(a, "'.")) : this._logger.log(aX.Information, "Connection disconnected."), this._sendQueue && (this._sendQueue.stop().catch(a => {
                    this._logger.log(aX.Error, "TransportSendQueue.stop() threw error '".concat(a, "'."))
                }), this._sendQueue = void 0), this.connectionId = void 0, this._connectionState = "Disconnected", this._connectionStarted) {
                this._connectionStarted = !1;
                try {
                    this.onclose && this.onclose(a)
                } catch (b) {
                    this._logger.log(aX.Error, "HttpConnection.onclose(".concat(a, ") threw error '").concat(b, "'."))
                }
            }
        }
        _resolveUrl(a) {
            if (0 === a.lastIndexOf("https://", 0) || 0 === a.lastIndexOf("http://", 0)) return a;
            if (!q.isBrowser) throw Error("Cannot resolve '".concat(a, "'."));
            let b = window.document.createElement("a");
            return b.href = a, this._logger.log(aX.Information, "Normalizing '".concat(a, "' to '").concat(b.href, "'.")), b.href
        }
        _resolveNegotiateUrl(a) {
            let b = new URL(a);
            b.pathname.endsWith("/") ? b.pathname += "negotiate" : b.pathname += "/negotiate";
            let c = new URLSearchParams(b.searchParams);
            return c.has("negotiateVersion") || c.append("negotiateVersion", this._negotiateVersion.toString()), c.has("useStatefulReconnect") ? "true" === c.get("useStatefulReconnect") && (this._options._useStatefulReconnect = !0) : !0 === this._options._useStatefulReconnect && c.append("useStatefulReconnect", "true"), b.search = c.toString(), b.toString()
        }
        constructor(b, c = {}) {
            var d;
            if (this._stopPromiseResolver = () => {}, this.features = {}, this._negotiateVersion = 1, p.isRequired(b, "url"), this._logger = void 0 === (d = c.logger) ? new v(aX.Information) : null === d ? o.instance : void 0 !== d.log ? d : new v(d), this.baseUrl = this._resolveUrl(b), (c = c || {}).logMessageContent = void 0 !== c.logMessageContent && c.logMessageContent, "boolean" == typeof c.withCredentials || void 0 === c.withCredentials) c.withCredentials = void 0 === c.withCredentials || c.withCredentials;
            else throw Error("withCredentials option was not a 'boolean' or 'undefined' value");
            c.timeout = void 0 === c.timeout ? 1e5 : c.timeout;
            let e = null,
                f = null;
            if (q.isNode && 1) {
                let b = "function" == typeof __webpack_require__ ? __non_webpack_require__ : a.z;
                e = b("ws"), f = b("eventsource")
            }!q.isNode && "u" > typeof WebSocket && !c.WebSocket ? c.WebSocket = WebSocket : q.isNode && !c.WebSocket && e && (c.WebSocket = e), !q.isNode && "u" > typeof EventSource && !c.EventSource ? c.EventSource = EventSource : q.isNode && !c.EventSource && void 0 !== f && (c.EventSource = f), this._httpClient = new L(c.httpClient || new B(this._logger), c.accessTokenFactory), this._connectionState = "Disconnected", this._connectionStarted = !1, this._options = c, this.onreceive = null, this.onclose = null
        }
    }
    class R {
        send(a) {
            return this._bufferData(a), this._transportResult || (this._transportResult = new S), this._transportResult.promise
        }
        stop() {
            return this._executing = !1, this._sendBufferedData.resolve(), this._sendLoopPromise
        }
        _bufferData(a) {
            if (this._buffer.length && typeof this._buffer[0] != typeof a) throw Error("Expected data to be of type ".concat(typeof this._buffer, " but was of type ").concat(typeof a));
            this._buffer.push(a), this._sendBufferedData.resolve()
        }
        async _sendLoop() {
            for (;;) {
                if (await this._sendBufferedData.promise, !this._executing) {
                    this._transportResult && this._transportResult.reject("Connection stopped.");
                    break
                }
                this._sendBufferedData = new S;
                let a = this._transportResult;
                this._transportResult = void 0;
                let b = "string" == typeof this._buffer[0] ? this._buffer.join("") : R._concatBuffers(this._buffer);
                this._buffer.length = 0;
                try {
                    await this._transport.send(b), a.resolve()
                } catch (b) {
                    a.reject(b)
                }
            }
        }
        static _concatBuffers(a) {
            let b = new Uint8Array(a.map(a => a.byteLength).reduce((a, b) => a + b)),
                c = 0;
            for (let d of a) b.set(new Uint8Array(d), c), c += d.byteLength;
            return b.buffer
        }
        constructor(a) {
            this._transport = a, this._buffer = [], this._executing = !0, this._sendBufferedData = new S, this._transportResult = new S, this._sendLoopPromise = this._sendLoop()
        }
    }
    class S {
        resolve() {
            this._resolver()
        }
        reject(a) {
            this._rejecter(a)
        }
        constructor() {
            this.promise = new Promise((a, b) => ([this._resolver, this._rejecter] = [a, b]))
        }
    }
    class T {
        parseMessages(a, b) {
            if ("string" != typeof a) throw Error("Invalid input for JSON hub protocol. Expected a string.");
            if (!a) return [];
            null === b && (b = o.instance);
            let c = C.parse(a),
                d = [];
            for (let a of c) {
                let c = JSON.parse(a);
                if ("number" != typeof c.type) throw Error("Invalid payload.");
                switch (c.type) {
                    case aY.Invocation:
                        this._isInvocationMessage(c);
                        break;
                    case aY.StreamItem:
                        this._isStreamItemMessage(c);
                        break;
                    case aY.Completion:
                        this._isCompletionMessage(c);
                        break;
                    case aY.Ping:
                    case aY.Close:
                        break;
                    case aY.Ack:
                        this._isAckMessage(c);
                        break;
                    case aY.Sequence:
                        this._isSequenceMessage(c);
                        break;
                    default:
                        b.log(aX.Information, "Unknown message type '" + c.type + "' ignored.");
                        continue
                }
                d.push(c)
            }
            return d
        }
        writeMessage(a) {
            return C.write(JSON.stringify(a))
        }
        _isInvocationMessage(a) {
            this._assertNotEmptyString(a.target, "Invalid payload for Invocation message."), void 0 !== a.invocationId && this._assertNotEmptyString(a.invocationId, "Invalid payload for Invocation message.")
        }
        _isStreamItemMessage(a) {
            if (this._assertNotEmptyString(a.invocationId, "Invalid payload for StreamItem message."), void 0 === a.item) throw Error("Invalid payload for StreamItem message.")
        }
        _isCompletionMessage(a) {
            if (a.result && a.error) throw Error("Invalid payload for Completion message.");
            !a.result && a.error && this._assertNotEmptyString(a.error, "Invalid payload for Completion message."), this._assertNotEmptyString(a.invocationId, "Invalid payload for Completion message.")
        }
        _isAckMessage(a) {
            if ("number" != typeof a.sequenceId) throw Error("Invalid SequenceId for Ack message.")
        }
        _isSequenceMessage(a) {
            if ("number" != typeof a.sequenceId) throw Error("Invalid SequenceId for Sequence message.")
        }
        _assertNotEmptyString(a, b) {
            if ("string" != typeof a || "" === a) throw Error(b)
        }
        constructor() {
            this.name = "json", this.version = 2, this.transferFormat = a_.Text
        }
    }
    let U = {
        trace: aX.Trace,
        debug: aX.Debug,
        info: aX.Information,
        information: aX.Information,
        warn: aX.Warning,
        warning: aX.Warning,
        error: aX.Error,
        critical: aX.Critical,
        none: aX.None
    };
    class V {
        configureLogging(a) {
            if (p.isRequired(a, "logging"), void 0 !== a.log) this.logger = a;
            else if ("string" == typeof a) {
                let b = function(a) {
                    let b = U[a.toLowerCase()];
                    if (void 0 !== b) return b;
                    throw Error("Unknown log level: ".concat(a))
                }(a);
                this.logger = new v(b)
            } else this.logger = new v(a);
            return this
        }
        withUrl(a, b) {
            return p.isRequired(a, "url"), p.isNotEmpty(a, "url"), this.url = a, "object" == typeof b ? this.httpConnectionOptions = {
                ...this.httpConnectionOptions,
                ...b
            } : this.httpConnectionOptions = {
                ...this.httpConnectionOptions,
                transport: b
            }, this
        }
        withHubProtocol(a) {
            return p.isRequired(a, "protocol"), this.protocol = a, this
        }
        withAutomaticReconnect(a) {
            if (this.reconnectPolicy) throw Error("A reconnectPolicy has already been set.");
            return a ? Array.isArray(a) ? this.reconnectPolicy = new J(a) : this.reconnectPolicy = a : this.reconnectPolicy = new J, this
        }
        withServerTimeout(a) {
            return p.isRequired(a, "milliseconds"), this._serverTimeoutInMilliseconds = a, this
        }
        withKeepAliveInterval(a) {
            return p.isRequired(a, "milliseconds"), this._keepAliveIntervalInMilliseconds = a, this
        }
        withStatefulReconnect(a) {
            return void 0 === this.httpConnectionOptions && (this.httpConnectionOptions = {}), this.httpConnectionOptions._useStatefulReconnect = !0, this._statefulReconnectBufferSize = null == a ? void 0 : a.bufferSize, this
        }
        build() {
            let a = this.httpConnectionOptions || {};
            if (void 0 === a.logger && (a.logger = this.logger), !this.url) throw Error("The 'HubConnectionBuilder.withUrl' method must be called before building the connection.");
            let b = new Q(this.url, a);
            return H.create(b, this.logger || o.instance, this.protocol || new T, this.reconnectPolicy, this._serverTimeoutInMilliseconds, this._keepAliveIntervalInMilliseconds, this._statefulReconnectBufferSize)
        }
    }
    let W = () => (() => {
            let a = "roblox-test";
            try {
                return localStorage.setItem(a, a), localStorage.removeItem(a), !0
            } catch (a) {
                return !1
            }
        })(),
        X = (a, b) => "storage.".concat(a, "_").concat(b),
        Y = new Map,
        Z = (a, b, c) => {
            let d = X(a, b),
                e = Y.get(d);
            e && window.removeEventListener("storage", e);
            let f = b => {
                b.key === a && c(b.newValue)
            };
            Y.set(d, f), window.addEventListener("storage", f)
        },
        $ = (a, b) => {
            localStorage.removeItem(a), localStorage.setItem(a, b)
        },
        _ = () => {
            let a = Date.now();
            return "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx".replaceAll(/[xy]/g, b => {
                let c = (a + 16 * Math.random()) % 16 | 0;
                return a = Math.floor(a / 16), ("x" === b ? c : 3 & c | 8).toString(16)
            })
        },
        aa = "Roblox.CreatorHub.CrossTabCommunication.Kingmaker",
        ab = {
            masterId: "".concat(aa, ".masterId"),
            electionInProgress: "".concat(aa, ".electionInProgress"),
            masterIdRequest: "".concat(aa, ".masterIdRequest"),
            masterIdResponse: "".concat(aa, ".masterIdResponse"),
            masterLastResponseTime: "".concat(aa, ".masterLastResponseTime")
        },
        ac = "",
        ad = null,
        ae = !1,
        af = null,
        ag = Date.now() - 1e4,
        ah = null,
        ai = () => Math.floor(100 * Math.random() + 1),
        aj = _(),
        ak = new Set,
        al = [],
        am = new Set,
        an = a => {
            al.forEach(b => {
                try {
                    b(a)
                } catch (a) {}
            })
        },
        ao = () => {
            an("Master is: ".concat(ad))
        },
        ap = () => Date.now().toString(),
        aq = a => {
            an("Announcing: Is this tab the master? ".concat(a)), ak.forEach(b => {
                try {
                    b(a)
                } catch (a) {
                    an("Error running subscribed election result handler: ".concat(JSON.stringify(a)))
                }
            })
        },
        ar = () => {
            ae && (an("Relinquishing master role (connection unhealthy)"), ae = !1, ad = "", ag = 0, am.clear(), localStorage.getItem(ab.masterId) === aj && (localStorage.removeItem(ab.masterId), localStorage.removeItem(ab.masterLastResponseTime)), aq(!1))
        },
        as = () => {
            an("Declaring myself as the master ".concat(aj)), ad = aj, ae = !0, $(ab.masterId, aj), localStorage.removeItem(ab.electionInProgress), aq(!0), ah && window.removeEventListener("unload", ah), ah = () => {
                let a = localStorage.getItem(ab.masterId);
                a && a === aj && (localStorage.removeItem(ab.masterId), localStorage.removeItem(ab.masterLastResponseTime))
            }, window.addEventListener("unload", ah)
        },
        at = () => {
            let a = localStorage.getItem(ab.electionInProgress);
            ad = "", a ? (an("Election already in progress"), window.setTimeout(() => {
                ad && 0 !== ad.length ? ad !== aj && aq(!1) : as(), ao()
            }, 400 + ai())) : (an("Election not in progress"), localStorage.setItem(ab.electionInProgress, ap()), ad && 0 !== ad.length ? ad !== aj && aq(!1) : as(), ao())
        },
        au = () => {
            an("Checking if Master still active"), ae || Date.now() - ag <= 2500 || (ac = "", $(ab.masterIdRequest, "q"), window.setTimeout(() => {
                if (0 === ac.length) {
                    if (ae || Date.now() - ag <= 2500) return void as();
                    an("Master did not respond. Initiating election"), at()
                } else ad !== ac && (aq(!1), ad = ac, ao())
            }, 1500 + ai()))
        },
        av = () => {
            null !== af && window.clearTimeout(af), af = window.setTimeout(() => {
                ae ? 0 === am.size ? localStorage.setItem(ab.masterLastResponseTime, ap()) : ar() : au(), av()
            }, 2e3 + ai())
        },
        aw = () => {
            let a = localStorage.getItem(ab.electionInProgress);
            if (a) {
                let b = parseInt(a, 10);
                Date.now() - b > 500 && localStorage.removeItem(ab.electionInProgress)
            }
            window.setTimeout(aw, 500)
        },
        ax = () => {
            let a = localStorage.getItem(ab.masterId);
            an("Binding to events"), Z(ab.masterIdRequest, aa, a => {
                ae && 0 === am.size && "q" === a && (an("Query Received - Confirming Still Master"), $(ab.masterIdResponse, aj), localStorage.setItem(ab.masterLastResponseTime, ap()))
            }), Z(ab.masterId, aa, a => {
                if (a) {
                    an("Received Notice Of Master"), ag = Date.now();
                    let b = ae;
                    (ae = (ad = a) === aj) || !b || (aq(!1), av()), ae && !b && as(), localStorage.removeItem(ab.electionInProgress), ao()
                }
            }), Z(ab.masterIdResponse, aa, a => {
                a ? (an("Master Responded to Query"), ag = Date.now(), ac = a, av()) : an("Master Responded to Query - no message")
            });
            let b = localStorage.getItem(ab.masterLastResponseTime);
            ag = b && 0 !== b.length ? parseInt(b, 10) : 0, a ? a === aj ? ae = !0 : ag > 0 && Date.now() - ag > 2e4 ? at() : au() : at(), window.setTimeout(() => {
                aw()
            }, 500), av()
        };
    W() && ("loading" === document.readyState ? document.addEventListener("DOMContentLoaded", ax) : ax());
    let ay = () => ae,
        az = (a, b) => {
            b ? am.delete(a) : am.add(a)
        },
        aA = "Roblox.RealTime.Notification",
        aB = new Map,
        aC = new Map,
        aD = new Map,
        aE = new Map,
        aF = new Map,
        aG = new Map,
        aH = function(a) {
            for (var b, c = arguments.length, d = Array(c > 1 ? c - 1 : 0), e = 1; e < c; e++) d[e - 1] = arguments[e];
            aX.Warning >= (null != (b = aF.get(a)) ? b : aX.None) && console.warn(...d)
        },
        aI = function(a) {
            for (var b, c = arguments.length, d = Array(c > 1 ? c - 1 : 0), e = 1; e < c; e++) d[e - 1] = arguments[e];
            aX.Error >= (null != (b = aF.get(a)) ? b : aX.None) && console.error(...d)
        },
        aJ = function(a, b) {
            var c;
            let d = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
                e = {
                    basePath: a,
                    ...d
                };
            null == (c = aC.get(a)) || c.forEach(c => {
                try {
                    c(b, e)
                } catch (c) {
                    aI(a, "[useSignalR] Error calling connection state callback", b)
                }
            })
        },
        aK = a => a instanceof Error ? a : void 0,
        aL = (a, b) => {
            let c = aG.get(a),
                d = c ? c.then(b, b) : b(),
                e = Promise.resolve(d).then(() => void 0, () => void 0);
            return aG.set(a, e), e.then(() => {
                aG.get(a) === e && aG.delete(a)
            }), d
        },
        aM = (a, b) => aL(b, async () => {
            a.state === aZ.Disconnected && await a.start()
        }),
        aN = (a, b) => aL(b, async () => {
            a.state !== aZ.Disconnected && await a.stop()
        }),
        aO = [500, 1e3, 2e3];
    "u" > typeof c.default && (null == (aQ = c.default) || null == (aP = aQ.env) ? void 0 : aP.NODE_ENV) !== "production" && (window.__rbxSignalR = {
        isMasterTab: ay,
        getTabId: () => aj,
        attachLogger: a => {
            al.push(a)
        },
        getConnectionStates: () => Array.from(aD.entries()).map(a => {
            let [b, c] = a;
            return {
                basePath: b,
                state: c.state
            }
        })
    });
    var aP, aQ, aR, aS, aT, aU, aV, aW, aX, aY, aZ, a$, a_, a0 = ((aW = {}).Production = "https://realtime-signalr.roblox.com/userhub", aW.Staging = "https://snc2-realtime-signalr.sitetest1.robloxlabs.com/userhub", aW.Development = "https://realtime-signalr.sitetest3.robloxlabs.com/userhub", aW);
    let a1 = {
        production: "https://realtime-signalr.roblox.com/userhub",
        staging: "https://snc2-realtime-signalr.sitetest1.robloxlabs.com/userhub",
        development: "https://realtime-signalr.sitetest3.robloxlabs.com/userhub"
    };
    a.s(["A", 0, function(a) {
        return a1[a]
    }, "X", 0, a0, "p", 0, function(a, c) {
        let e = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : {},
            {
                logLevel: f = aX.None,
                crossTab: g,
                onConnectionStateChange: h,
                skipNegotiation: i = !0
            } = e,
            {
                enabled: j = !0,
                isLoading: k = !1
            } = null != g ? g : {},
            l = function() {
                let a = !(arguments.length > 0) || void 0 === arguments[0] || arguments[0],
                    [b, c] = (0, d.useState)(() => !(a && W()) || ay());
                return (0, d.useEffect)(() => {
                    if (!a || !W()) return void c(!0);
                    let b = a => {
                        c(a)
                    };
                    return ak.add(b), c(ay()), () => {
                        ak.delete(b)
                    }
                }, [a]), b
            }(!k && j);
        aF.set(c, f);
        let m = (0, d.useRef)(a);
        (0, d.useEffect)(() => {
            m.current = a
        }, [a]), (0, d.useEffect)(() => {
            k || function(a) {
                if (void 0 !== b && b !== a) throw Error("[useSignalR] Conflicting enableCrossTab config: was ".concat(b, ", now receiving ").concat(a, ". All useSignalR instances on the page must agree on this setting."));
                b = a
            }(j)
        }, [k, j]);
        let n = (0, d.useMemo)(() => "useSignalR.".concat(c, ".").concat(_()), [c]);
        (0, d.useEffect)(() => {
            var b;
            let d = null != (b = aB.get(c)) ? b : new Set;
            return d.add(a), aB.set(c, d), () => {
                var b;
                let d = null != (b = aB.get(c)) ? b : new Set;
                d.delete(a), aB.set(c, d)
            }
        }, [a, c]), (0, d.useEffect)(() => {
            var a;
            if (!h) return;
            let b = null != (a = aC.get(c)) ? a : new Set;
            return b.add(h), aC.set(c, b), () => {
                var a;
                let b = null != (a = aC.get(c)) ? a : new Set;
                b.delete(h), aC.set(c, b)
            }
        }, [h, c]), (0, d.useEffect)(() => {
            let a;
            if (k || !l || aD.has(c) || aE.get(c)) return;
            aE.set(c, !0);
            try {
                a = new V().withUrl(c, {
                    transport: a$.WebSockets,
                    skipNegotiation: i
                }).withAutomaticReconnect().configureLogging(f).build()
            } catch (a) {
                aI(c, "[useSignalR] SignalR Hub constructor failed to initialize", a), aE.set(c, !1);
                return
            }
            aD.set(c, a), a.on("notification", (a, d) => {
                var e;
                null == (e = aB.get(c)) || e.forEach(b => {
                    try {
                        b(a, d)
                    } catch (b) {
                        aI(c, "[useSignalR] Error calling callback", a, d)
                    }
                }), b && W() && $(aA, JSON.stringify({
                    namespace: a,
                    detail: d,
                    basePath: c
                }))
            }), a.on("subscriptionStatus", (b, d) => {
                try {
                    var e;
                    if ("ConnectionLost" === b) {
                        az(c, !1), aJ(c, "reconnecting"), aN(a, c).then(() => aM(a, c)).then(() => {
                            az(c, !0), aJ(c, "connected")
                        }).catch(a => {
                            aI(c, "[useSignalR] Failed to restart after ConnectionLost", a), aD.delete(c), aE.set(c, !1), aJ(c, "disconnected", {
                                error: aK(a),
                                definitive: !0
                            }), ar()
                        });
                        return
                    }
                    e = JSON.parse(d), ("object" != typeof e || null === e || "ConnectionId" in e && "string" != typeof e.ConnectionId || "MillisecondsBeforeHandlingReconnect" in e && "number" != typeof e.MillisecondsBeforeHandlingReconnect || 0) && aH(c, "[useSignalR] Unexpected subscription status data shape", d)
                } catch (a) {
                    aI(c, "[useSignalR] Error parsing subscription status data", d)
                }
            }), a.onreconnecting(() => {
                az(c, !1), aJ(c, "reconnecting")
            }), a.onreconnected(() => {
                az(c, !0), aJ(c, "connected")
            }), a.onclose(a => {
                a && (az(c, !1), aI(c, "[useSignalR] Connection closed unexpectedly, relinquishing master", a), aD.delete(c), aE.set(c, !1), aJ(c, "disconnected", {
                    error: a,
                    definitive: !0
                }), ar())
            });
            let d = new Set;
            return ! function a(b, c, d) {
                let e = arguments.length > 3 && void 0 !== arguments[3] ? arguments[3] : 0;
                0 === e && aJ(c, "connecting"), aM(b, c).then(() => {
                    aE.set(c, !1), az(c, !0), aJ(c, "connected")
                }).catch(f => {
                    if (e < aO.length) {
                        aI(c, "[useSignalR] Connection failed (attempt ".concat(e + 1, "/").concat(aO.length + 1, "), retrying in ").concat(aO[e], "ms"), f);
                        let g = setTimeout(() => {
                            d.delete(g), a(b, c, d, e + 1)
                        }, aO[e]);
                        d.add(g)
                    } else az(c, !1), aD.delete(c), aE.set(c, !1), aI(c, "[useSignalR] Connection failed after ".concat(aO.length + 1, " attempts, giving up"), f), aJ(c, "disconnected", {
                        error: aK(f),
                        definitive: !0
                    }), ar()
                })
            }(a, c, d), () => {
                d.forEach(clearTimeout);
                let a = aD.get(c);
                a && (aN(a, c).catch(() => {
                    aI(c, "[useSignalR] Error stopping connection", c)
                }), aD.delete(c), aE.set(c, !1))
            }
        }, [k, l, c, f, i]), (0, d.useEffect)(() => {
            if (!k && !l && j && W()) return Z(aA, n, a => {
                if (a) try {
                    let b = JSON.parse(a);
                    if ("object" != typeof b || null === b || !("namespace" in b) || "string" != typeof b.namespace || !("detail" in b) || "string" != typeof b.detail || !("basePath" in b) || "string" != typeof b.basePath || b.basePath !== c) return;
                    m.current(b.namespace, b.detail)
                } catch (b) {
                    aI(c, "[useSignalR] Error parsing notification message", a)
                }
            }), () => {
                let a, b;
                a = X(aA, n), (b = Y.get(a)) && (window.removeEventListener("storage", b), Y.delete(a))
            }
        }, [k, l, c, n, j]), (0, d.useEffect)(() => {
            if (k || !l) return;
            let a = async () => {
                az(c, !1), ar();
                try {
                    let a = aD.get(c);
                    a && await aN(a, c)
                } catch (a) {
                    aH(c, "[useSignalR] Connection failed to stop on page hide", a)
                }
            }, b = async () => {
                az(c, !1), ar();
                try {
                    let a = aD.get(c);
                    a && await aN(a, c)
                } catch (a) {
                    aH(c, "[useSignalR] Connection failed to stop on freeze", a)
                }
            }, d = async () => {
                try {
                    let a = aD.get(c);
                    a && await aN(a, c)
                } catch (a) {
                    aH(c, "[useSignalR] Connection failed to stop on unload", a)
                }
            }, e = async () => {
                try {
                    let a = aD.get(c);
                    a && await aM(a, c)
                } catch (a) {
                    aH(c, "[useSignalR] Connection failed to start on page show", a)
                }
            }, f = async () => {
                try {
                    let a = aD.get(c);
                    a && await aM(a, c)
                } catch (a) {
                    aH(c, "[useSignalR] Connection failed to start on resume", a)
                }
            };
            return window.addEventListener("pagehide", a), window.addEventListener("freeze", b), window.addEventListener("beforeunload", d), window.addEventListener("pageshow", e), window.addEventListener("resume", f), () => {
                window.removeEventListener("pagehide", a), window.removeEventListener("freeze", b), window.removeEventListener("beforeunload", d), window.removeEventListener("pageshow", e), window.removeEventListener("resume", f)
            }
        }, [k, l, c])
    }])
}]);

//# debugId=fedddd69-cc0c-9d7c-c46a-018abc60b0e9
//# sourceMappingURL=0m2_9hv4varve.js.map