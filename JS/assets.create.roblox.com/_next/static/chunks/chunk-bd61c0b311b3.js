;
! function() {
    try {
        var e = "undefined" != typeof globalThis ? globalThis : "undefined" != typeof global ? global : "undefined" != typeof window ? window : "undefined" != typeof self ? self : {},
            n = (new e.Error).stack;
        n && ((e._debugIds || (e._debugIds = {}))[n] = "6bf4338b-7c38-1654-84fc-b7b6315b6cb9")
    } catch (e) {}
}();
(() => {
    "use strict";
    (globalThis.TURBOPACK || (globalThis.TURBOPACK = [])).push(["object" == typeof document ? document.currentScript : void 0, 294109, a => {
        var b = a.i(433659),
            c = a.i(179183),
            d = a.i(643766),
            e = a.i(365434),
            f = a.i(677484),
            g = a.i(785517),
            h = a.i(268953);

        function i(a) {
            return (0, b.g)("MuiDialogActions", a)
        }(0, f.g)("MuiDialogActions", ["root", "spacing"]);
        let j = ["className", "disableSpacing"],
            k = (0, e.s)("div", {
                name: "MuiDialogActions",
                slot: "Root",
                overridesResolver: (a, b) => {
                    let {
                        ownerState: c
                    } = a;
                    return [b.root, !c.disableSpacing && b.spacing]
                }
            })(a => {
                let {
                    ownerState: b
                } = a;
                return (0, c._)({
                    display: "flex",
                    alignItems: "center",
                    padding: 8,
                    justifyContent: "flex-end",
                    flex: "0 0 auto"
                }, !b.disableSpacing && {
                    "& > :not(style) ~ :not(style)": {
                        marginLeft: 8
                    }
                })
            }),
            l = d.forwardRef(function(a, d) {
                let f = (0, h.u)({
                        props: a,
                        name: "MuiDialogActions"
                    }),
                    {
                        className: l,
                        disableSpacing: m = !1
                    } = f,
                    n = (0, b._)(f, j),
                    o = (0, c._)({}, f, {
                        disableSpacing: m
                    }),
                    p = (a => {
                        let {
                            classes: b,
                            disableSpacing: c
                        } = a;
                        return (0, e.a)({
                            root: ["root", !c && "spacing"]
                        }, i, b)
                    })(o);
                return (0, g.jsx)(k, (0, c._)({
                    className: (0, e.c)(p.root, l),
                    ownerState: o,
                    ref: d
                }, n))
            });
        a.s(["D", 0, l])
    }, 922471, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(294109);
        a.i(785517);
        var g = (0, d.f)({
                name: "DialogActions"
            })({
                root: {
                    justifyContent: "flex-end",
                    padding: 20
                }
            }),
            h = (0, c.forwardRef)(function(a, d) {
                var h = a.classes,
                    i = a.children,
                    j = a.className,
                    k = (0, b.a)(a, ["classes", "children", "className"]),
                    l = g(void 0, {
                        props: {
                            classes: (0, e.f)(h, j)
                        }
                    });
                return c.default.createElement(f.D, (0, b._)({}, k, {
                    classes: l.classes,
                    ref: d
                }), i)
            });
        a.s(["f", 0, h])
    }, 811314, a => {
        var b = a.i(922471);
        a.s(["f", () => b.f])
    }, 796866, a => {
        var b = a.i(225226),
            c = a.i(643766),
            d = a.i(231543),
            e = a.i(130933),
            f = a.i(179183),
            g = a.i(433659),
            h = a.i(365434),
            i = a.i(197240),
            j = a.i(628520),
            k = a.i(785517),
            l = a.i(422166),
            m = a.i(268953);
        let n = ["className", "id"],
            o = (0, h.s)(l.T, {
                name: "MuiDialogTitle",
                slot: "Root",
                overridesResolver: (a, b) => b.root
            })({
                padding: "16px 24px",
                flex: "0 0 auto"
            }),
            p = c.forwardRef(function(a, b) {
                let d = (0, m.u)({
                        props: a,
                        name: "MuiDialogTitle"
                    }),
                    {
                        className: e,
                        id: l
                    } = d,
                    p = (0, g._)(d, n),
                    q = (a => {
                        let {
                            classes: b
                        } = a;
                        return (0, h.a)({
                            root: ["root"]
                        }, i.g, b)
                    })(d),
                    {
                        titleId: r = l
                    } = c.useContext(j.D);
                return (0, k.jsx)(o, (0, f._)({
                    component: "h2",
                    className: (0, h.c)(q.root, e),
                    ownerState: d,
                    ref: b,
                    variant: "h6",
                    id: null != l ? l : r
                }, p))
            });
        var q = (0, d.f)({
                name: "DialogTitle"
            })(function(a) {
                return {
                    root: (0, b._)((0, b._)({}, a.typography.h4), {
                        textAlign: "left",
                        padding: 20,
                        paddingBottom: 8
                    })
                }
            }),
            r = (0, c.forwardRef)(function(a, d) {
                var f = a.classes,
                    g = a.children,
                    h = a.className,
                    i = (0, b.a)(a, ["classes", "children", "className"]),
                    j = q(void 0, {
                        props: {
                            classes: (0, e.f)(f, h)
                        }
                    });
                return c.default.createElement(p, (0, b._)({}, i, {
                    classes: j.classes,
                    ref: d
                }), g)
            });
        a.s(["f", 0, r])
    }, 402976, a => {
        var b = a.i(796866);
        a.s(["f", () => b.f])
    }, 639102, a => {
        var b, c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function e(a, b) {
            if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

            function c() {
                this.constructor = a
            }
            d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
        }

        function f(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function g(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }
        "function" == typeof SuppressedError && SuppressedError;

        function h(a, b) {
            return null == a ? a : {
                applicationSettings: (0, c.u)(a, "applicationSettings") ? a.applicationSettings : void 0
            }
        }

        function i(a, b) {
            return null == a ? a : {
                version: (0, c.u)(a, "version") ? a.version : void 0,
                clientVersionUpload: (0, c.u)(a, "clientVersionUpload") ? a.clientVersionUpload : void 0,
                bootstrapperVersion: (0, c.u)(a, "bootstrapperVersion") ? a.bootstrapperVersion : void 0,
                nextClientVersionUpload: (0, c.u)(a, "nextClientVersionUpload") ? a.nextClientVersionUpload : void 0,
                nextClientVersion: (0, c.u)(a, "nextClientVersion") ? a.nextClientVersion : void 0
            }
        }

        function j(a) {
            var b;
            return null == (b = a) ? b : {
                name: (0, c.u)(b, "name") ? b.name : void 0,
                version: (0, c.u)(b, "version") ? b.version : void 0,
                downloadUrl: (0, c.u)(b, "downloadUrl") ? b.downloadUrl : void 0,
                isStandalone: (0, c.u)(b, "isStandalone") ? b.isStandalone : void 0,
                assetId: (0, c.u)(b, "assetId") ? b.assetId : void 0,
                assetVersion: (0, c.u)(b, "assetVersion") ? b.assetVersion : void 0,
                maxAppVersion: (0, c.u)(b, "maxAppVersion") ? b.maxAppVersion : void 0,
                tryoutName: (0, c.u)(b, "tryoutName") ? b.tryoutName : void 0,
                localAssetURI: (0, c.u)(b, "localAssetURI") ? b.localAssetURI : void 0,
                isForcedUpdate: (0, c.u)(b, "isForcedUpdate") ? b.isForcedUpdate : void 0,
                appStorageResetId: (0, c.u)(b, "appStorageResetId") ? b.appStorageResetId : void 0,
                isDevelopmentConfig: (0, c.u)(b, "isDevelopmentConfig") ? b.isDevelopmentConfig : void 0,
                assetsManifest: (0, c.u)(b, "assetsManifest") ? b.assetsManifest : void 0,
                versionV2: (0, c.u)(b, "versionV2") ? b.versionV2 : void 0
            }
        }

        function k(a, b) {
            var d;
            return null == a ? a : {
                channelName: (0, c.u)(a, "channelName") ? a.channelName : void 0,
                channelAssignmentType: (0, c.u)(a, "channelAssignmentType") ? a.channelAssignmentType : void 0,
                token: (0, c.u)(a, "token") ? a.token : void 0,
                program: (0, c.u)(a, "program") ? null == (d = a.program) ? d : {
                    name: (0, c.u)(d, "name") ? d.name : void 0,
                    id: (0, c.u)(d, "id") ? d.id : void 0
                } : void 0,
                isFlagOnly: (0, c.u)(a, "isFlagOnly") ? a.isFlagOnly : void 0
            }
        }
        var l = function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            return e(b, a), b.prototype.v2UserChannelGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                return d = {}, void 0 !== a.binaryType && (d.binaryType = a.binaryType), e = {}, [4, this.request({
                                    path: "/v2/user-channel",
                                    schemaPath: "/v2/user-channel",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return k(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UserChannelGet = function() {
                return f(this, arguments, void 0, function(a, b) {
                    return void 0 === a && (a = {}), g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UserChannelGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UserChannelInternalGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new c.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2UserChannelInternalGet.");
                                return d = {}, void 0 !== a.userId && (d.userId = a.userId), void 0 !== a.binaryType && (d.binaryType = a.binaryType), void 0 !== a.isLuobuUser && (d.isLuobuUser = a.isLuobuUser), void 0 !== a.isPcVngUser && (d.isPcVngUser = a.isPcVngUser), e = {}, [4, this.request({
                                    path: "/v2/user-channel-internal",
                                    schemaPath: "/v2/user-channel-internal",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return k(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UserChannelInternalGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UserChannelInternalGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2UserPublicChannelInternalGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.userId || void 0 === a.userId) throw new c.w("userId", "Required parameter requestParameters.userId was null or undefined when calling v2UserPublicChannelInternalGet.");
                                if (null === a.binaryType || void 0 === a.binaryType) throw new c.w("binaryType", "Required parameter requestParameters.binaryType was null or undefined when calling v2UserPublicChannelInternalGet.");
                                return d = {}, void 0 !== a.userId && (d.userId = a.userId), void 0 !== a.binaryType && (d.binaryType = a.binaryType), e = {}, [4, this.request({
                                    path: "/v2/user-public-channel-internal",
                                    schemaPath: "/v2/user-public-channel-internal",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return k(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2UserPublicChannelInternalGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2UserPublicChannelInternalGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b
        }(c._);
        (function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            e(b, a), b.prototype.v2CompressionDictionariesDictionarySha256GetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.dictionarySha256 || void 0 === a.dictionarySha256) throw new c.w("dictionarySha256", "Required parameter requestParameters.dictionarySha256 was null or undefined when calling v2CompressionDictionariesDictionarySha256Get.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/compression-dictionaries/{dictionarySha256}".replace("{".concat("dictionarySha256", "}"), encodeURIComponent(String(a.dictionarySha256))),
                                    schemaPath: "/v2/compression-dictionaries/{dictionarySha256}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v2CompressionDictionariesDictionarySha256Get = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2CompressionDictionariesDictionarySha256GetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2CompressionDictionariesGetRaw = function(a) {
                return f(this, void 0, void 0, function() {
                    var b, d, e;
                    return g(this, function(f) {
                        switch (f.label) {
                            case 0:
                                return b = {}, d = {}, [4, this.request({
                                    path: "/v2/compression-dictionaries",
                                    schemaPath: "/v2/compression-dictionaries",
                                    method: "GET",
                                    headers: d,
                                    query: b
                                }, a)];
                            case 1:
                                return e = f.sent(), [2, new c.V(e)]
                        }
                    })
                })
            }, b.prototype.v2CompressionDictionariesGet = function(a) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(b) {
                        switch (b.label) {
                            case 0:
                                return [4, this.v2CompressionDictionariesGetRaw(a)];
                            case 1:
                                return b.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2SettingsApplicationApplicationNameBucketBucketNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsApplicationApplicationNameBucketBucketNameGet.");
                                if (null === a.bucketName || void 0 === a.bucketName) throw new c.w("bucketName", "Required parameter requestParameters.bucketName was null or undefined when calling v2SettingsApplicationApplicationNameBucketBucketNameGet.");
                                return d = {}, e = {}, void 0 !== a.trueClientIP && null !== a.trueClientIP && (e["True-Client-IP"] = String(a.trueClientIP)), [4, this.request({
                                    path: "/v2/settings/application/{applicationName}/bucket/{bucketName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("bucketName", "}"), encodeURIComponent(String(a.bucketName))),
                                    schemaPath: "/v2/settings/application/{applicationName}/bucket/{bucketName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsApplicationApplicationNameBucketBucketNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsApplicationApplicationNameBucketBucketNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2SettingsApplicationApplicationNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsApplicationApplicationNameGet.");
                                return d = {}, e = {}, void 0 !== a.trueClientIP && null !== a.trueClientIP && (e["True-Client-IP"] = String(a.trueClientIP)), [4, this.request({
                                    path: "/v2/settings/application/{applicationName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))),
                                    schemaPath: "/v2/settings/application/{applicationName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsApplicationApplicationNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsApplicationApplicationNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGet.");
                                if (null === a.dictionarySha256 || void 0 === a.dictionarySha256) throw new c.w("dictionarySha256", "Required parameter requestParameters.dictionarySha256 was null or undefined when calling v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGet.");
                                if (null === a.bucketName || void 0 === a.bucketName) throw new c.w("bucketName", "Required parameter requestParameters.bucketName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/settings-compressed/application/{applicationName}/bucket/{bucketName}/{dictionarySha256}.dcz".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("dictionarySha256", "}"), encodeURIComponent(String(a.dictionarySha256))).replace("{".concat("bucketName", "}"), encodeURIComponent(String(a.bucketName))),
                                    schemaPath: "/v2/settings-compressed/application/{applicationName}/bucket/{bucketName}/{dictionarySha256}.dcz",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsCompressedApplicationApplicationNameBucketBucketNameDictionarySha256DczGetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameBucketBucketNameZstGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameBucketBucketNameZstGet.");
                                if (null === a.bucketName || void 0 === a.bucketName) throw new c.w("bucketName", "Required parameter requestParameters.bucketName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameBucketBucketNameZstGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/settings-compressed/application/{applicationName}/bucket/{bucketName}.zst".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("bucketName", "}"), encodeURIComponent(String(a.bucketName))),
                                    schemaPath: "/v2/settings-compressed/application/{applicationName}/bucket/{bucketName}.zst",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameBucketBucketNameZstGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsCompressedApplicationApplicationNameBucketBucketNameZstGetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameDictionarySha256DczGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameDictionarySha256DczGet.");
                                if (null === a.dictionarySha256 || void 0 === a.dictionarySha256) throw new c.w("dictionarySha256", "Required parameter requestParameters.dictionarySha256 was null or undefined when calling v2SettingsCompressedApplicationApplicationNameDictionarySha256DczGet.");
                                return d = {}, e = {}, void 0 !== a.trueClientIP && null !== a.trueClientIP && (e["True-Client-IP"] = String(a.trueClientIP)), [4, this.request({
                                    path: "/v2/settings-compressed/application/{applicationName}/{dictionarySha256}.dcz".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("dictionarySha256", "}"), encodeURIComponent(String(a.dictionarySha256))),
                                    schemaPath: "/v2/settings-compressed/application/{applicationName}/{dictionarySha256}.dcz",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameDictionarySha256DczGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsCompressedApplicationApplicationNameDictionarySha256DczGetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameZstGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsCompressedApplicationApplicationNameZstGet.");
                                return d = {}, e = {}, void 0 !== a.trueClientIP && null !== a.trueClientIP && (e["True-Client-IP"] = String(a.trueClientIP)), [4, this.request({
                                    path: "/v2/settings-compressed/application/{applicationName}.zst".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))),
                                    schemaPath: "/v2/settings-compressed/application/{applicationName}.zst",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.V(f)]
                        }
                    })
                })
            }, b.prototype.v2SettingsCompressedApplicationApplicationNameZstGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsCompressedApplicationApplicationNameZstGetRaw(a, b)];
                            case 1:
                                return c.sent(), [2]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsApplicationNameBucketBucketNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsSecuredSettingsApplicationNameBucketBucketNameGet.");
                                if (null === a.bucketName || void 0 === a.bucketName) throw new c.w("bucketName", "Required parameter requestParameters.bucketName was null or undefined when calling v2SettingsSecuredSettingsApplicationNameBucketBucketNameGet.");
                                if (null === a.robloxApiKey || void 0 === a.robloxApiKey) throw new c.w("robloxApiKey", "Required parameter requestParameters.robloxApiKey was null or undefined when calling v2SettingsSecuredSettingsApplicationNameBucketBucketNameGet.");
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/settings/secured-settings/{applicationName}/bucket/{bucketName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("bucketName", "}"), encodeURIComponent(String(a.bucketName))),
                                    schemaPath: "/v2/settings/secured-settings/{applicationName}/bucket/{bucketName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsApplicationNameBucketBucketNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsSecuredSettingsApplicationNameBucketBucketNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsApplicationNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsSecuredSettingsApplicationNameGet.");
                                if (null === a.robloxApiKey || void 0 === a.robloxApiKey) throw new c.w("robloxApiKey", "Required parameter requestParameters.robloxApiKey was null or undefined when calling v2SettingsSecuredSettingsApplicationNameGet.");
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/settings/secured-settings/{applicationName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))),
                                    schemaPath: "/v2/settings/secured-settings/{applicationName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsApplicationNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsSecuredSettingsApplicationNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGet.");
                                if (null === a.bucketName || void 0 === a.bucketName) throw new c.w("bucketName", "Required parameter requestParameters.bucketName was null or undefined when calling v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGet.");
                                if (null === a.robloxApiKey || void 0 === a.robloxApiKey) throw new c.w("robloxApiKey", "Required parameter requestParameters.robloxApiKey was null or undefined when calling v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGet.");
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/settings/secured-settings-internal/{applicationName}/bucket/{bucketName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))).replace("{".concat("bucketName", "}"), encodeURIComponent(String(a.bucketName))),
                                    schemaPath: "/v2/settings/secured-settings-internal/{applicationName}/bucket/{bucketName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsSecuredSettingsInternalApplicationNameBucketBucketNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsInternalApplicationNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.applicationName || void 0 === a.applicationName) throw new c.w("applicationName", "Required parameter requestParameters.applicationName was null or undefined when calling v2SettingsSecuredSettingsInternalApplicationNameGet.");
                                if (null === a.robloxApiKey || void 0 === a.robloxApiKey) throw new c.w("robloxApiKey", "Required parameter requestParameters.robloxApiKey was null or undefined when calling v2SettingsSecuredSettingsInternalApplicationNameGet.");
                                return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                    path: "/v2/settings/secured-settings-internal/{applicationName}".replace("{".concat("applicationName", "}"), encodeURIComponent(String(a.applicationName))),
                                    schemaPath: "/v2/settings/secured-settings-internal/{applicationName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return h(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2SettingsSecuredSettingsInternalApplicationNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2SettingsSecuredSettingsInternalApplicationNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        })(c._),
        function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            e(b, a), b.prototype.v2OtaVersionBinaryTypeGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.binaryType || void 0 === a.binaryType) throw new c.w("binaryType", "Required parameter requestParameters.binaryType was null or undefined when calling v2OtaVersionBinaryTypeGet.");
                                return d = {}, void 0 !== a.channel && (d.channel = a.channel), void 0 !== a.version && (d.version = a.version), void 0 !== a.tag && (d.tag = a.tag), void 0 !== a.name && (d.name = a.name), e = {}, [4, this.request({
                                    path: "/v2/ota-version/{binaryType}".replace("{".concat("binaryType", "}"), encodeURIComponent(String(a.binaryType))),
                                    schemaPath: "/v2/ota-version/{binaryType}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return a.map(j)
                                })]
                        }
                    })
                })
            }, b.prototype.v2OtaVersionBinaryTypeGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2OtaVersionBinaryTypeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(c._),
        function(a) {
            function b() {
                return null !== a && a.apply(this, arguments) || this
            }
            e(b, a), b.prototype.v2AndroidBinariesVersionChannelsChannelNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.version || void 0 === a.version) throw new c.w("version", "Required parameter requestParameters.version was null or undefined when calling v2AndroidBinariesVersionChannelsChannelNameGet.");
                                if (null === a.channelName || void 0 === a.channelName) throw new c.w("channelName", "Required parameter requestParameters.channelName was null or undefined when calling v2AndroidBinariesVersionChannelsChannelNameGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/android-binaries/{version}/channels/{channelName}".replace("{".concat("version", "}"), encodeURIComponent(String(a.version))).replace("{".concat("channelName", "}"), encodeURIComponent(String(a.channelName))),
                                    schemaPath: "/v2/android-binaries/{version}/channels/{channelName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    var b;
                                    return null == a ? a : {
                                        moduleName: (0, c.u)(a, "moduleName") ? a.moduleName : void 0,
                                        libraryNames: (0, c.u)(a, "libraryNames") ? null == (b = a.libraryNames) ? b : {
                                            engine: (0, c.u)(b, "engine") ? b.engine : void 0
                                        } : void 0,
                                        supportsAndroidBinaries: (0, c.u)(a, "supportsAndroidBinaries") ? a.supportsAndroidBinaries : void 0
                                    }
                                })]
                        }
                    })
                })
            }, b.prototype.v2AndroidBinariesVersionChannelsChannelNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2AndroidBinariesVersionChannelsChannelNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2ClientVersionBinaryTypeChannelChannelNameGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.binaryType || void 0 === a.binaryType) throw new c.w("binaryType", "Required parameter requestParameters.binaryType was null or undefined when calling v2ClientVersionBinaryTypeChannelChannelNameGet.");
                                if (null === a.channelName || void 0 === a.channelName) throw new c.w("channelName", "Required parameter requestParameters.channelName was null or undefined when calling v2ClientVersionBinaryTypeChannelChannelNameGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/client-version/{binaryType}/channel/{channelName}".replace("{".concat("binaryType", "}"), encodeURIComponent(String(a.binaryType))).replace("{".concat("channelName", "}"), encodeURIComponent(String(a.channelName))),
                                    schemaPath: "/v2/client-version/{binaryType}/channel/{channelName}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2ClientVersionBinaryTypeChannelChannelNameGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2ClientVersionBinaryTypeChannelChannelNameGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }, b.prototype.v2ClientVersionBinaryTypeGetRaw = function(a, b) {
                return f(this, void 0, void 0, function() {
                    var d, e, f;
                    return g(this, function(g) {
                        switch (g.label) {
                            case 0:
                                if (null === a.binaryType || void 0 === a.binaryType) throw new c.w("binaryType", "Required parameter requestParameters.binaryType was null or undefined when calling v2ClientVersionBinaryTypeGet.");
                                return d = {}, e = {}, [4, this.request({
                                    path: "/v2/client-version/{binaryType}".replace("{".concat("binaryType", "}"), encodeURIComponent(String(a.binaryType))),
                                    schemaPath: "/v2/client-version/{binaryType}",
                                    method: "GET",
                                    headers: e,
                                    query: d
                                }, b)];
                            case 1:
                                return f = g.sent(), [2, new c.H(f, function(a) {
                                    return i(a)
                                })]
                        }
                    })
                })
            }, b.prototype.v2ClientVersionBinaryTypeGet = function(a, b) {
                return f(this, void 0, void 0, function() {
                    return g(this, function(c) {
                        switch (c.label) {
                            case 0:
                                return [4, this.v2ClientVersionBinaryTypeGetRaw(a, b)];
                            case 1:
                                return [4, c.sent().value()];
                            case 2:
                                return [2, c.sent()]
                        }
                    })
                })
            }
        }(c._);
        let m = new l((0, a.i(272593).f)("clientsettings", "bedev1"));
        var n = ((b = {}).RCCService = "RCCService", b.WindowsPlayer = "WindowsPlayer", b.WindowsStudio = "WindowsStudio64", b.MacPlayer = "MacPlayer", b.MacStudio = "MacStudio", b.WindowsStudioCJV = "WindowsStudio64CJV", b.MacStudioCJV = "MacStudioCJV", b.WindowsPlayerCJV = "WindowsPlayerCJV", b.MacPlayerCJV = "MacPlayerCJV", b);
        a.s(["b", 0, n, "s", 0, {
            getUserChannel: a => m.v2UserChannelGet({
                binaryType: a
            })
        }], 639102)
    }, 991707, a => {
        var b = a.i(776203),
            c = a.i(415858),
            d = function(a, b) {
                return (d = Object.setPrototypeOf || ({
                    __proto__: []
                }) instanceof Array && function(a, b) {
                    a.__proto__ = b
                } || function(a, b) {
                    for (var c in b) Object.prototype.hasOwnProperty.call(b, c) && (a[c] = b[c])
                })(a, b)
            };

        function e(a, b, c, d) {
            return new(c || (c = Promise))(function(e, f) {
                function g(a) {
                    try {
                        i(d.next(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function h(a) {
                    try {
                        i(d.throw(a))
                    } catch (a) {
                        f(a)
                    }
                }

                function i(a) {
                    var b;
                    a.done ? e(a.value) : ((b = a.value) instanceof c ? b : new c(function(a) {
                        a(b)
                    })).then(g, h)
                }
                i((d = d.apply(a, b || [])).next())
            })
        }

        function f(a, b) {
            var c, d, e, f = {
                    label: 0,
                    sent: function() {
                        if (1 & e[0]) throw e[1];
                        return e[1]
                    },
                    trys: [],
                    ops: []
                },
                g = Object.create(("function" == typeof Iterator ? Iterator : Object).prototype);
            return g.next = h(0), g.throw = h(1), g.return = h(2), "function" == typeof Symbol && (g[Symbol.iterator] = function() {
                return this
            }), g;

            function h(h) {
                return function(i) {
                    var j = [h, i];
                    if (c) throw TypeError("Generator is already executing.");
                    for (; g && (g = 0, j[0] && (f = 0)), f;) try {
                        if (c = 1, d && (e = 2 & j[0] ? d.return : j[0] ? d.throw || ((e = d.return) && e.call(d), 0) : d.next) && !(e = e.call(d, j[1])).done) return e;
                        switch (d = 0, e && (j = [2 & j[0], e.value]), j[0]) {
                            case 0:
                            case 1:
                                e = j;
                                break;
                            case 4:
                                return f.label++, {
                                    value: j[1],
                                    done: !1
                                };
                            case 5:
                                f.label++, d = j[1], j = [0];
                                continue;
                            case 7:
                                j = f.ops.pop(), f.trys.pop();
                                continue;
                            default:
                                if (!(e = (e = f.trys).length > 0 && e[e.length - 1]) && (6 === j[0] || 2 === j[0])) {
                                    f = 0;
                                    continue
                                }
                                if (3 === j[0] && (!e || j[1] > e[0] && j[1] < e[3])) {
                                    f.label = j[1];
                                    break
                                }
                                if (6 === j[0] && f.label < e[1]) {
                                    f.label = e[1], e = j;
                                    break
                                }
                                if (e && f.label < e[2]) {
                                    f.label = e[2], f.ops.push(j);
                                    break
                                }
                                e[2] && f.ops.pop(), f.trys.pop();
                                continue
                        }
                        j = b.call(a, f)
                    } catch (a) {
                        j = [6, a], d = 0
                    } finally {
                        c = e = 0
                    }
                    if (5 & j[0]) throw j[1];
                    return {
                        value: j[0] ? j[1] : void 0,
                        done: !0
                    }
                }
            }
        }
        "function" == typeof SuppressedError && SuppressedError;
        var g = function(a) {
                function b() {
                    return null !== a && a.apply(this, arguments) || this
                }
                return function(a, b) {
                    if ("function" != typeof b && null !== b) throw TypeError("Class extends value " + String(b) + " is not a constructor or null");

                    function c() {
                        this.constructor = a
                    }
                    d(a, b), a.prototype = null === b ? Object.create(b) : (c.prototype = b.prototype, new c)
                }(b, a), b.prototype.v1PlacesAssetIdSafetyStatusGetRaw = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        var d, e, g;
                        return f(this, function(f) {
                            switch (f.label) {
                                case 0:
                                    if (null === a.assetId || void 0 === a.assetId) throw new c.w("assetId", "Required parameter requestParameters.assetId was null or undefined when calling v1PlacesAssetIdSafetyStatusGet.");
                                    return d = {}, e = {}, void 0 !== a.robloxApiKey && null !== a.robloxApiKey && (e["Roblox-Api-Key"] = String(a.robloxApiKey)), [4, this.request({
                                        path: "/v1/places/{assetId}/safety-status".replace("{".concat("assetId", "}"), encodeURIComponent(String(a.assetId))),
                                        schemaPath: "/v1/places/{assetId}/safety-status",
                                        method: "GET",
                                        headers: e,
                                        query: d
                                    }, b)];
                                case 1:
                                    return g = f.sent(), [2, new c.H(g, function(a) {
                                        return null == a ? a : {
                                            placeSafetyStatus: (0, c.u)(a, "placeSafetyStatus") ? a.placeSafetyStatus : void 0
                                        }
                                    })]
                            }
                        })
                    })
                }, b.prototype.v1PlacesAssetIdSafetyStatusGet = function(a, b) {
                    return e(this, void 0, void 0, function() {
                        return f(this, function(c) {
                            switch (c.label) {
                                case 0:
                                    return [4, this.v1PlacesAssetIdSafetyStatusGetRaw(a, b)];
                                case 1:
                                    return [4, c.sent().value()];
                                case 2:
                                    return [2, c.sent()]
                            }
                        })
                    })
                }, b
            }(c._),
            h = a.i(272593);
        let i = new class {
            getPlaceSafetyStatusById(a) {
                return this.placeSafetyStatusApi.v1PlacesAssetIdSafetyStatusGet({
                    assetId: a
                })
            }
            constructor() {
                (0, b._)(this, "placeSafetyStatusApi", void 0);
                let a = (0, h.f)("content-safety", "bedev2");
                this.placeSafetyStatusApi = new g(a)
            }
        };
        a.s(["f", 0, i], 991707)
    }, 413019, 441182, a => {
        var b, c = a.i(521811),
            d = a.i(889311),
            e = ((b = e || {}).LeftNavigation = "LeftNavigation", b.Landing = "Landing", b.LanguageTabSelectedRequest = "LanguageTabSelectedRequest", b.LocalizationAddSupportedLanguage = "LocalizationAddSupportedLanguage", b.LocalizationAutomaticQuotas = "LocalizationAutomaticQuotas", b.LocalizationAutoTranslationInfo = "LocalizationAutoTranslationInfo", b.LocalizationAutoTranslationStrings = "LocalizationAutoTranslationStrings", b.LocalizationAutoTranslationImage = "LocalizationAutoTranslationImage", b.LocalizationContributionReport = "LocalizationContributionReport", b.LocalizationSettingsTab = "LocalizationSettingsTab", b.LocalizationTranslatorTab = "LocalizationTranslatorTab", b.DevStats = "DevStats", b.DevStatsExportTab = "DevStats-Export", b.DocumentationLanguageSetting = "DocumentationLanguageSetting", b.AnalyticsOverview = "AnalyticsOverview", b.TranslationInformationTab = "TranslationInformationTab", b.TranslationProductsTab = "TranslationProductsTab", b.TranslationStringsTab = "TranslationStringsTab", b.NotificationContentOverview = "NotificationContentOverview", b.NotificationContentForm = "NotificationContentForm", b.NotificationAnalyticsOverview = "NotificationAnalyticsOverview", b);
        a.s(["f", 0, e], 441182);
        let f = {
                eventType: d.f.ViewComputeTab,
                context: c.f.Click
            },
            g = {
                eventType: d.f.SelectInviteTranslators,
                context: c.f.Click,
                additionalProperties: {
                    Source: e.LocalizationTranslatorTab
                }
            };
        a.s(["$", 0, (a, b, e) => ({
            eventType: d.f.SwitchOnAutomaticTranslation,
            context: c.f.Click,
            additionalProperties: {
                Source: a,
                LanguageCode: e,
                UniverseId: null != b ? b : ""
            }
        }), "C", 0, (a, b, f, g, h, i) => ({
            eventType: d.f.AddTranslationEntry,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationStringsTab,
                UserResponse: i,
                OriginalString: null != a ? a : "",
                Key: null != b ? b : "",
                Context: null != f ? f : "",
                Example: null != g ? g : "",
                UniverseId: null != h ? h : ""
            }
        }), "E", 0, (a, b, f, g, h) => ({
            eventType: d.f.UpdateUniverseInformation,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationInformationTab,
                Field: a,
                OriginalString: b,
                Translation: f,
                LanguageCode: h,
                UniverseId: null != g ? g : ""
            }
        }), "F", 0, (a, b) => ({
            eventType: d.f.NotificationsSettingsLeftNavClick,
            context: c.f.Click,
            additionalProperties: {
                from: a,
                to: b
            }
        }), "Q", 0, a => ({
            eventType: d.f.NotificationsSettingsCategoryCancelClick,
            context: c.f.Click,
            additionalProperties: {
                category: a
            }
        }), "U", 0, function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "";
            return {
                eventType: d.f.DownloadStudio,
                context: c.f.Click,
                additionalProperties: {
                    logic: "directDownload",
                    referralUrl: document.referrer,
                    downloadCode: a
                }
            }
        }, "V", 0, function() {
            let a = arguments.length > 0 && void 0 !== arguments[0] ? arguments[0] : "";
            return {
                eventType: d.f.DownloadStudio,
                context: c.f.Click,
                additionalProperties: {
                    logic: "openOrDownload",
                    referralUrl: document.referrer,
                    downloadCode: a
                }
            }
        }, "Y", 0, (a, b, f, g) => ({
            eventType: d.f.ManageSupportedLanguage,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LocalizationAddSupportedLanguage,
                LanguageCodes: a.toString(),
                UniverseId: b,
                UserResponse: f,
                IsAddLanguage: g ? "true" : "false"
            }
        }), "Z", 0, (a, b) => ({
            eventType: d.f.FilterTranslationProductList,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationProductsTab,
                ProductType: b,
                UniverseId: null != a ? a : ""
            }
        }), "a", 0, () => ({
            eventType: "loadPage",
            context: c.f.Load,
            additionalProperties: {
                referralUrl: document.referrer
            }
        }), "b", 0, a => ({
            eventType: d.f.NotificationsSettingsCategoryLoad,
            context: c.f.Load,
            additionalProperties: {
                category: a
            }
        }), "c", 0, function(a) {
            let b = arguments.length > 1 && void 0 !== arguments[1] && arguments[1],
                e = arguments.length > 2 && void 0 !== arguments[2] ? arguments[2] : "";
            return {
                eventType: d.f.StudioStartSuccess,
                context: c.f.Click,
                additionalProperties: {
                    task: a.toLowerCase(),
                    referralUrl: document.referrer,
                    hasAuthCode: String(b),
                    authCodeHash: e
                }
            }
        }, "i", 0, (a, b, f, g) => ({
            eventType: d.f.InviteTranslatorsModel,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LocalizationTranslatorTab,
                AssigneeId: null != a ? a : "",
                TranslatorType: null != f ? f : "",
                InviteOptions: g,
                UserResponse: b
            }
        }), "j", 0, g, "k", 0, (a, b, f) => ({
            eventType: d.f.PageTabSelected,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LanguageTabSelectedRequest,
                UniverseId: null != a ? a : "",
                CurrentTab: null != b ? b : "",
                SelectedTab: null != f ? f : ""
            }
        }), "m", 0, (a, b, f, g, h) => ({
            eventType: d.f.UpdateGameProductTranslation,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationProductsTab,
                ProductType: a,
                ProductId: b,
                FieldType: f,
                Translation: null != g ? g : "",
                LanguageCode: h
            }
        }), "n", 0, (a, b, f, g, h, i) => ({
            eventType: d.f.DownloadContributorReport,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LocalizationContributionReport,
                UniverseId: a,
                StartDate: b.toISOString(),
                EndDate: f.toISOString(),
                ReportType: g,
                ReportTargetId: h,
                StatusCode: i
            }
        }), "o", 0, (a, b, d, f) => ({
            eventType: a,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LocalizationSettingsTab,
                UniverseId: b,
                UserResponse: d,
                StatusCode: f
            }
        }), "p", 0, (a, b) => ({
            eventType: d.f.ViewNotifications,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LeftNavigation,
                userId: a ? "".concat(a) : "unknown",
                universeId: b ? "".concat(b) : "unknown"
            }
        }), "q", 0, f, "s", 0, (a, b, f, g) => ({
            eventType: d.f.UpdateGameProductIcon,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationProductsTab,
                ProductType: a,
                ProductId: b,
                UserResponse: f,
                LanguageCode: g
            }
        }), "v", 0, (a, b, f) => ({
            eventType: d.f.ClearAutoCapturedTable,
            context: c.f.Click,
            additionalProperties: {
                Source: e.LocalizationSettingsTab,
                SelectedTimeFrame: null != a ? a : "",
                UniverseId: b,
                StatusCode: f
            }
        }), "x", 0, a => ({
            eventType: d.f.StudioStartAttempt,
            context: c.f.Click,
            additionalProperties: {
                task: a.toLowerCase(),
                referralUrl: document.referrer
            }
        }), "y", 0, (a, b, f, g, h) => ({
            eventType: d.f.UpdateUniverseIconAndThumbnail,
            context: c.f.Click,
            additionalProperties: {
                Source: e.TranslationInformationTab,
                UniverseId: null != a ? a : "",
                Field: b,
                LanguageCode: null != f ? f : "",
                UserResponse: g,
                StatusCode: h
            }
        }), "z", 0, (a, b, e, f) => ({
            eventType: d.f.SwitchOffAutomaticTranslation,
            context: c.f.Click,
            additionalProperties: {
                Source: a,
                LanguageCode: e,
                UniverseId: null != b ? b : "",
                UserResponse: f
            }
        })], 413019)
    }, 521811, a => {
        var b, c = ((b = c || {}).Click = "click", b.Hover = "hover", b.Load = "load", b);
        a.s(["f", 0, c])
    }, 709337, a => {
        var b = a.i(785517),
            c = a.i(643766);
        let d = (0, c.createContext)(null);
        a.s(["e", 0, a => {
            let {
                children: e,
                trackerClient: f
            } = a, g = (0, c.useMemo)(() => ({
                trackerClient: f
            }), [f]);
            return (0, b.jsx)(d.Provider, {
                value: g,
                children: e
            })
        }, "l", 0, function() {
            let a = (0, c.useContext)(d);
            if (null === a) throw Error("useEventTrackerProvider must be used within a EventTrackerProvider");
            return a
        }])
    }, 877051, a => {
        var b = a.i(785517),
            c = a.i(79187),
            d = a.i(148792),
            e = a.i(402976),
            f = a.i(8994),
            g = a.i(811314),
            h = a.i(433285),
            i = a.i(870999),
            j = a.i(446475),
            k = a.i(47277),
            l = a.i(775444),
            m = a.i(215680),
            n = a.i(828200),
            o = a.i(67243);
        let p = "https://www.".concat("roblox.com", "/info/terms"),
            q = (0, o.f)()(() => ({
                closeIcon: {
                    position: "absolute",
                    right: 8,
                    top: 8
                },
                titleWrapper: {
                    position: "relative"
                }
            }));
        a.s(["f", 0, a => {
            let {
                open: o,
                onClose: r
            } = a, {
                translate: s,
                translateHTML: t
            } = (0, c.A)(), {
                classes: u
            } = q();
            return (0, b.jsxs)(d.f, {
                open: o,
                onClose: r,
                maxWidth: "Medium",
                children: [(0, b.jsxs)(e.f, {
                    className: u.titleWrapper,
                    children: [(0, b.jsx)(m.f, {
                        className: u.closeIcon,
                        color: "secondary",
                        "aria-label": s("Action.Close"),
                        onClick: r,
                        size: "large",
                        children: (0, b.jsx)(n.f, {})
                    }), (0, b.jsxs)(i.f, {
                        container: !0,
                        alignItems: "center",
                        gap: 2,
                        children: [(0, b.jsx)(l.f, {
                            color: "warning",
                            fontSize: "large"
                        }), (0, b.jsx)(k.f, {
                            variant: "h4",
                            children: s("Heading.ExperienceLocked")
                        })]
                    })]
                }), (0, b.jsx)(f.f, {
                    children: (0, b.jsx)(k.f, {
                        variant: "body1",
                        component: "div",
                        children: t("Description.ExperienceLockedTermsOfUse", [{
                            opening: "linkStart",
                            closing: "linkEnd",
                            content: a => (0, b.jsx)(j.f, {
                                href: p,
                                target: "_blank",
                                rel: "noopener noreferrer",
                                children: a
                            })
                        }])
                    })
                }), (0, b.jsx)(g.f, {
                    children: (0, b.jsx)(h.f, {
                        variant: "contained",
                        color: "primaryBrand",
                        size: "large",
                        onClick: r,
                        children: s("Action.OK")
                    })
                })]
            })
        }])
    }, 893949, a => {
        var b = a.i(785517),
            c = a.i(643766),
            d = a.i(209754),
            e = a.i(79187),
            f = a.i(921394),
            g = a.i(581577),
            h = a.i(814975),
            i = a.i(639102),
            j = a.i(413019),
            k = a.i(709337),
            l = a.i(877051),
            m = a.i(392782),
            n = a.i(991707),
            o = a.i(694612),
            p = a.i(252842),
            q = a.i(927868);
        let {
            getCurrentPlatform: r
        } = p.E, s = ["roblox-studio-sitetest3", "roblox-studio-sitetest2", "roblox-studio-sitetest1", "roblox-studio", "roblox-studio-qq"], t = {
            light: "https://cdn.foundation.".concat("roblox.com", "/current/StudioLogo-Light.svg"),
            dark: "https://cdn.foundation.".concat("roblox.com", "/current/StudioLogo-Dark.svg")
        };
        a.s(["L", 0, function(a) {
            let {
                children: e
            } = a, {
                themeMode: h
            } = (0, f.g)(), j = (0, c.useMemo)(() => (0, g.q)({
                logoSrc: t[h],
                target: "global",
                environment: "production",
                fetchers: {
                    userChannel: async () => (await i.s.getUserChannel(r() === p.o.macOS ? i.b.MacStudio : i.b.WindowsStudio)).channelName
                },
                errorHandler: a => (0, d.y)(a)
            }), [h]);
            return (0, b.jsx)(g.S, {
                resources: j,
                children: e
            })
        }, "U", 0, (a, d) => {
            let {
                user: f
            } = (0, h.f)(), {
                locale: i
            } = (0, e.z)(), {
                translate: p
            } = (0, e.A)(), {
                trackerClient: t
            } = (0, k.l)(), u = null == d ? void 0 : d.onDialogClose, v = {
                "Action.DownloadStudio": p("Action.DownloadStudio"),
                "Message.CheckingStudio": p("Message.CheckingStudio"),
                "Message.OpenStudioError": p("Message.OpenStudioError"),
                "Message.StartYourCreation": p("Message.DownloadStudioModalBody") || p("Message.StartYourCreation")
            }, {
                isCompatible: w,
                open: x,
                dialog: y,
                getStudioDownloadUrlAsync: z
            } = (0, g.T)(null != a ? a : v, {
                startAttempt: a => t.sendEvent((0, j.x)(a.task)),
                startSuccess: (a, b) => t.sendEvent((0, j.c)(a.task, null == b ? void 0 : b.hasAuthCode, null == b ? void 0 : b.authCodeHash)),
                download: (a, b) => {
                    (null == b ? void 0 : b.getDownloadCode) ? b.getDownloadCode().then(a => {
                        void 0 !== a ? t.sendEvent((0, j.V)(a)) : t.sendEvent((0, j.V)())
                    }).catch(() => {
                        t.sendEvent((0, j.V)())
                    }): t.sendEvent((0, j.V)())
                },
                close: () => null == u ? void 0 : u()
            }), [A, B] = (0, c.useState)(!1), C = (0, c.useCallback)(() => {
                B(!1), null == u || u()
            }, [u]), D = (0, c.useCallback)((a, b) => x(a, b), [x]);
            return {
                isCompatible: w,
                open: (0, c.useCallback)(a => {
                    let b = {
                        userId: null == f ? void 0 : f.id,
                        locale: null != i ? i : e.v.English,
                        protocolScheme: (() => {
                            r();
                            let {
                                studioProtocol: a
                            } = o.default.env;
                            return (0, q.I)(s, a) ? a : "roblox-studio"
                        })(),
                        distributorType: "Global"
                    };
                    (async () => {
                        if (a.task === g.e.EditPlace || a.task === g.e.EditPlaceRevision) try {
                            if (!await async function(a, b) {
                                    var c;
                                    let d = Number(a),
                                        e = Number(b);
                                    if (!Number.isFinite(d) || !Number.isFinite(e)) return !1;
                                    let f = null == (c = (await m.f.getDetails([d])).data) ? void 0 : c[0],
                                        g = null == f ? void 0 : f.rootPlaceId;
                                    if (null == g) return !1;
                                    let h = new Set([e, g]);
                                    return (await Promise.all([...h].map(async a => {
                                        var b;
                                        return (null == (b = (await n.f.getPlaceSafetyStatusById(a)).placeSafetyStatus) ? void 0 : b.userPlayabilityRestrictions) !== "RestrictedForAll"
                                    }))).every(Boolean)
                                }(a.universeId, a.placeId)) return void B(!0)
                        } catch (a) {}
                        D(a, b)
                    })().catch(() => {})
                }, [null == f ? void 0 : f.id, i, D]),
                dialog: (0, b.jsxs)(b.Fragment, {
                    children: [y, (0, b.jsx)(l.f, {
                        open: A,
                        onClose: C
                    })]
                }),
                getStudioDownloadUrlAsync: z
            }
        }], 893949)
    }]);
})()

//# debugId=6bf4338b-7c38-1654-84fc-b7b6315b6cb9
//# sourceMappingURL=0znj44r59pn4m.js.map